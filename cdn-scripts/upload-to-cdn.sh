#!/usr/bin/env bash
set -euo pipefail

usage() {
    scriptname=$(basename -- "$0")
    echo "Usage:"
    echo "  $scriptname --source SOURCE_FOLDER --bucket BUCKET --target TARGET_FOLDER [--force] [--dry-run] [--rclone-remote REMOTE] [--prune]"
    echo "  --prune    Remove missing source files from the local manifest only"
    exit 1
}

SOURCE_FOLDER=""
BUCKET=""
TARGET_FOLDER=""
FORCE_UPLOAD=false
DRY_RUN=false
PRUNE=false
RCLONE_REMOTE="${RCLONE_REMOTE:-r2}"

# Conservative cutoff: Files up to 300 Mb are uploaded using wrangler. Above that
# they're uploaded using rclone
WRANGLER_MAX_BYTES=300000000

while [[ $# -gt 0 ]]; do
    case "$1" in
        --source)
            SOURCE_FOLDER="${2:-}"
            shift 2
            ;;
        --bucket)
            BUCKET="${2:-}"
            shift 2
            ;;
        --target)
            TARGET_FOLDER="${2:-}"
            shift 2
            ;;
        --rclone-remote)
            RCLONE_REMOTE="${2:?Missing rclone remote name}"
            shift 2
            ;;
        --force)
            FORCE_UPLOAD=true
            shift
            ;;
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --prune)
            PRUNE=true
            shift
            ;;
        -h|--help)
            usage
            ;;
        *)
            echo "Unknown argument: $1"
            usage
            ;;
    esac
done

if [[ -z "$SOURCE_FOLDER" || -z "$BUCKET" || -z "$TARGET_FOLDER" ]]; then
    usage
fi

RCLONE_REMOTE="${RCLONE_REMOTE%:}"
SOURCE_FOLDER="${SOURCE_FOLDER%/}"
SOURCE_FOLDER="${SOURCE_FOLDER:-/}"
TARGET_FOLDER="${TARGET_FOLDER%/}"
TARGET_FOLDER="${TARGET_FOLDER#/}"
TARGET_FOLDER="${TARGET_FOLDER%/}"

MANIFEST="${SOURCE_FOLDER%/}/.cdn-upload-manifest.tsv"

prune_manifest() (
    local entry relative_path updated_manifest
    local removed=false

    if [[ ! -d "$SOURCE_FOLDER" ]]; then
        printf 'Source folder does not exist: %s\n' "$SOURCE_FOLDER" >&2
        exit 1
    fi

    if [[ ! -f "$MANIFEST" ]]; then
        printf 'No manifest to prune: %s\n' "$MANIFEST"
        return
    fi

    if [[ "$DRY_RUN" == false ]]; then
        updated_manifest="$(mktemp "${MANIFEST}.updated.XXXXXX")"
        trap 'rm -f -- "$updated_manifest"' EXIT
    fi

    while IFS= read -r entry || [[ -n "$entry" ]]; do
        relative_path="${entry%%$'\t'*}"
        if [[ -f "${SOURCE_FOLDER%/}/$relative_path" ]]; then
            if [[ "$DRY_RUN" == false ]]; then
                printf '%s\n' "$entry" >> "$updated_manifest"
            fi
        elif [[ "$DRY_RUN" == true ]]; then
            printf 'Would remove from manifest: %s\n' "$relative_path"
        else
            printf 'Removing from manifest: %s\n' "$relative_path"
            removed=true
        fi
    done < "$MANIFEST"

    if [[ "$DRY_RUN" == true ]]; then
        printf 'Dry run complete; manifest unchanged: %s\n' "$MANIFEST"
    elif [[ "$removed" == true ]]; then
        mv -- "$updated_manifest" "$MANIFEST"
        printf 'Manifest updated: %s\n' "$MANIFEST"
    else
        printf 'No missing source files in manifest: %s\n' "$MANIFEST"
    fi
)

if [[ "$PRUNE" == true ]]; then
    prune_manifest
    exit 0
fi

CURRENT_MANIFEST="$(mktemp)"
FILE_LIST="$(mktemp)"
UPLOAD_ERROR_LOG="$(mktemp)"

cleanup() {
    rm -f "$CURRENT_MANIFEST" "$FILE_LIST" "$UPLOAD_ERROR_LOG"
}

trap cleanup EXIT

record_manifest_entry() {
    local relative_path="$1"
    local hash="$2"
    local updated_manifest

    # Keep each checkpoint on the same filesystem as the manifest so the
    # replacement is atomic. If the run is interrupted, every completed upload
    # remains recorded and will be skipped when the command is run again.
    updated_manifest="$(mktemp "${MANIFEST}.updated.XXXXXX")"

    if [[ -f "$MANIFEST" ]]; then
        awk -F '\t' -v p="$relative_path" '$1 != p' "$MANIFEST" > "$updated_manifest"
    fi

    printf '%s\t%s\n' "$relative_path" "$hash" >> "$updated_manifest"
    mv "$updated_manifest" "$MANIFEST"
}

# Files with these extensions should be served as downloads rather than opened inline.
# Extend this list as needed, using lowercase extensions without the leading dot.
declare -a ATTACHMENT_EXTENSIONS=(
    "pdf"
    "mp4"
)

declare -a EXCLUDED_FILES=(
    ".DS_Store"
)

is_excluded() {
    local filename="$1"

    for excluded in "${EXCLUDED_FILES[@]}"; do
        [[ "$filename" == "$excluded" ]] && return 0
    done

    return 1
}

file_extension() {
    local filename="$1"
    local basename

    basename="$(basename "$filename")"

    if [[ "$basename" == *.* ]]; then
        printf '%s\n' "${basename##*.}" | tr '[:upper:]' '[:lower:]'
    else
        printf '\n'
    fi
}

needs_attachment_disposition() {
    local ext="$1"

    for attachment_ext in "${ATTACHMENT_EXTENSIONS[@]}"; do
        [[ "$ext" == "$attachment_ext" ]] && return 0
    done

    return 1
}

content_type_for_file() {
    local file="$1"
    local ext

    ext="$(file_extension "$file")"

    case "$ext" in
        css)       printf 'text/css; charset=utf-8\n' ;;
        csv)       printf 'text/csv; charset=utf-8\n' ;;
        gif)       printf 'image/gif\n' ;;
        html|htm)  printf 'text/html; charset=utf-8\n' ;;
        ico)       printf 'image/x-icon\n' ;;
        jpg|jpeg)  printf 'image/jpeg\n' ;;
        js|mjs)    printf 'text/javascript; charset=utf-8\n' ;;
        json)      printf 'application/json; charset=utf-8\n' ;;
        mp4)       printf 'video/mp4\n' ;;
        pdf)       printf 'application/pdf\n' ;;
        png)       printf 'image/png\n' ;;
        svg)       printf 'image/svg+xml\n' ;;
        txt)       printf 'text/plain; charset=utf-8\n' ;;
        webp)      printf 'image/webp\n' ;;
        xml)       printf 'application/xml; charset=utf-8\n' ;;
        zip)       printf 'application/zip\n' ;;
        *)
            file --brief --mime-type "$file" 2>/dev/null || printf 'application/octet-stream\n'
            ;;
    esac
}

upload_object() {
    local object_path="$1"
    local attempt=1
    local max_attempts=3
    local exit_status
    local recoverable_status
    local removed_stale_object=false

    while (( attempt <= max_attempts )); do
        : > "$UPLOAD_ERROR_LOG"

        if wrangler "${WRANGLER_ARGS[@]}" 2>&1 | tee "$UPLOAD_ERROR_LOG"; then
            return 0
        else
            exit_status=$?
        fi

        # R2 occasionally returns a Cloudflare 52x error while replacing an object.
        # Removing that object before retrying clears the bad remote state.
        recoverable_status="$(grep -Eo '(^|[^0-9])52[0-9]([^0-9]|$)' "$UPLOAD_ERROR_LOG" \
            | grep -Eo '52[0-9]' \
            | head -n 1 || true)"

        if [[ -z "$recoverable_status" ]]; then
            return "$exit_status"
        fi

        if (( attempt == max_attempts )); then
            echo "Upload still failing with HTTP $recoverable_status after $max_attempts attempts: $object_path" >&2
            return "$exit_status"
        fi

        if [[ "$removed_stale_object" == false ]]; then
            echo "Received HTTP $recoverable_status; removing the destination object before retrying: $object_path" >&2
            if ! wrangler r2 object delete "$object_path" --remote; then
                echo "Could not remove the destination object: $object_path" >&2
                return "$exit_status"
            fi
            removed_stale_object=true
        else
            echo "Received HTTP $recoverable_status again; retrying upload: $object_path" >&2
        fi

        sleep $(( attempt * 2 ))
        ((attempt += 1))
    done
}

# rclone handles multipart uploads and its own retries. Do not delete an
# existing remote object on failure, or let rclone skip a manifest-selected file.
upload_large_object() {
    local object_path="$1"
    local source_file="$2"
    local content_type="$3"
    local filename="$4"
    local ext="$5"
    local -a args

    if ! command -v rclone >/dev/null 2>&1; then
        echo "Large file requires rclone. Install with: brew install rclone" >&2
        return 1
    fi

    args=(copyto "$source_file" "$RCLONE_REMOTE:$object_path"
        --ignore-times --s3-upload-cutoff 64Mi --progress
        --metadata-set "content-type=$content_type")

    if needs_attachment_disposition "$ext"; then
        args+=(--metadata-set "content-disposition=attachment; filename=\"$filename\"")
    else
        args+=(--metadata-set "content-disposition=inline")
    fi

    rclone "${args[@]}"
}

# Snapshot the source tree before uploads begin. Checkpointing replaces the
# manifest inside SOURCE_FOLDER, and mutating a directory while find is walking
# it can cause entries to be skipped on some platforms.
find "$SOURCE_FOLDER" -type f \
    ! -name ".cdn-upload-manifest.tsv" \
    ! -name ".cdn-upload-manifest.tsv.*" \
    -print0 > "$FILE_LIST"

while IFS= read -r -d '' FILE; do

    RELATIVE_PATH="${FILE#${SOURCE_FOLDER%/}/}"
    FILENAME="$(basename "$FILE")"

    if is_excluded "$FILENAME"; then
        echo "Excluded: $RELATIVE_PATH"
        continue
    fi

    HASH="$(sha256sum "$FILE" | awk '{print $1}')"

    OLD_HASH="$(awk -F '\t' -v p="$RELATIVE_PATH" '$1 == p { print $2 }' "$MANIFEST" 2>/dev/null || true)"

    SHOULD_UPLOAD=false

    if [[ "$FORCE_UPLOAD" == true ]]; then
        SHOULD_UPLOAD=true
        echo "Force upload: $RELATIVE_PATH"
    elif [[ "$HASH" != "$OLD_HASH" ]]; then
        SHOULD_UPLOAD=true
    fi

    if [[ "$SHOULD_UPLOAD" == false ]]; then
        echo "Unchanged: $RELATIVE_PATH"
    else
        if [[ -n "$TARGET_FOLDER" ]]; then
            OBJECT_KEY="$TARGET_FOLDER/$RELATIVE_PATH"
        else
            OBJECT_KEY="$RELATIVE_PATH"
        fi

        EXT="$(file_extension "$FILE")"
        CONTENT_TYPE="$(content_type_for_file "$FILE")"

        WRANGLER_ARGS=(
            r2 object put
            "$BUCKET/$OBJECT_KEY"
            --file "$FILE"
            --content-type "$CONTENT_TYPE"
            --remote
        )

        if needs_attachment_disposition "$EXT"; then
            WRANGLER_ARGS+=(
                --content-disposition "attachment; filename=\"$FILENAME\""
            )
        fi

        # macOS BSD stat and GNU stat use different syntax.
        if ! FILE_SIZE=$(stat -f '%z' "$FILE" 2>/dev/null) || [[ ! "$FILE_SIZE" =~ ^[0-9]+$ ]]; then
            FILE_SIZE=$(stat -c '%s' "$FILE")
        fi
        UPLOAD_TOOL=wrangler
        if (( FILE_SIZE > WRANGLER_MAX_BYTES )); then
            UPLOAD_TOOL=rclone
        fi
        echo "Uploading: $RELATIVE_PATH [$CONTENT_TYPE] via $UPLOAD_TOOL ($FILE_SIZE bytes)"
        if needs_attachment_disposition "$EXT"; then
            echo "  Content-Disposition: attachment; filename=\"$FILENAME\""
        fi

        if [[ "$DRY_RUN" == false ]]; then
            if [[ "$UPLOAD_TOOL" == rclone ]]; then
                upload_large_object "$BUCKET/$OBJECT_KEY" "$FILE" "$CONTENT_TYPE" "$FILENAME" "$EXT"
            else
                upload_object "$BUCKET/$OBJECT_KEY"
            fi
        else
            echo "Would upload via $UPLOAD_TOOL: $OBJECT_KEY"
        fi
    fi

    if [[ "$DRY_RUN" == false ]]; then
        if [[ "$SHOULD_UPLOAD" == true ]]; then
            record_manifest_entry "$RELATIVE_PATH" "$HASH"
            echo "Manifest checkpointed: $RELATIVE_PATH"
        fi

        printf '%s\t%s\n' "$RELATIVE_PATH" "$HASH" >> "$CURRENT_MANIFEST"
    fi
done < "$FILE_LIST"

# Remove the wrangler cache folder
if [[ "$DRY_RUN" == false ]]; then
    rm -fr .wrangler
fi

if [[ "$DRY_RUN" == false ]]; then
    # Replace the checkpointed manifest with the complete current file list.
    # This removes entries for source files that have since been deleted.
    mv "$CURRENT_MANIFEST" "$MANIFEST"
    echo "Manifest updated: $MANIFEST"
else
    echo "Dry run complete; manifest unchanged: $MANIFEST"
fi
