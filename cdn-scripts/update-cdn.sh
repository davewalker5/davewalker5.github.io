#!/usr/bin/env bash
set -euo pipefail

# Record start time (epoch seconds)
STARTED=$(date +%s)
echo "Build started at: $(date '+%Y-%m-%d %H:%M:%S')"

# Get the project root folder
export PROJECT_ROOT=$( cd "$( dirname "$0" )/.." && pwd )
export SCRIPT_DIR="$PROJECT_ROOT/cdn-scripts"

UPLOAD_ARGS=(
    --source "$CDN_ROOT"
    --bucket "$CDN_BUCKET"
    --target /
)

for arg in "$@"; do
    case "$arg" in
        --prune|--dry-run) ;;
        *)
            echo "Usage: $(basename -- "$0") [--prune] [--dry-run]"
            exit 1
            ;;
    esac
done

"$SCRIPT_DIR/upload-to-cdn.sh" "${UPLOAD_ARGS[@]}" "$@"
