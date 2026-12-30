---
layout: default
title: Identifying and Tracking Groups
breadcrumb: Identifying and Tracking Groups
description: Identifying spatial groups and tracking their evolution through the simulation
series: collective_behaviour_foundations
chapter: 6
assets: "/images/modelling/collective-behaviour/"
membership_links:
  name: "group-identity-and-membership-links.svg"
  alt: "Tracking group identity across successive recorded samples. Individual fish retain their original colours, illustrating how membership links and the continuity of individual membership allow group identities to be maintained and mergers and splits to be identified"
  caption: "Tracking group identity across successive recorded samples. Individual fish retain their original colours, illustrating how membership links and the continuity of individual membership allow group identities to be maintained and mergers and splits to be identified"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Identifying and Tracking Groups

Before investigating a group, we must decide what constitutes one! In the current model, group membership is based on connectivity, using the following rules:

- A group must contain at least two fish
- Two fish are considered connected if the distance between them is less than or equal to the configured group distance parameter
- If an individual is connected to a second individual, which is itself connected to a third, all three individuals belong to the same group, even if the first and third individuals are separated by more than the configured group distance

In a simulation with periodic boundaries, the shortest wrapped distance between individuals is used, allowing fish on opposite edges of the arena to belong to the same group.

The connectivity-based definition of group membership arises from the choice of analytical parameters so the resulting measurements characterise emergent collective organisation under a specified analytical parameter set, rather than establishing an objectively unique partitioning of the population or a biologically validated definition of a shoal.

## Group Identity

Group identification based on connectivity and spatial separation determines which groups exist at a particular point in time. Group identity allows those groups to be tracked throughout a simulation.

Each fish has its own persistent identity, allowing the application to track its group membership throughout a recording. At each recorded sample, the application:

- Identifies the groups existing at that time, based on the current positions of the fish and the configured group distance
- Examines the membership of each newly identified group to determine which groups its constituent fish belonged to at the previous recorded sample
- Uses this information to establish relationships between the previous and current groups
- Determines which existing group identifiers should be retained, which should be retired and where new identifiers are required

A group at the current recorded sample is a _successor group_ of any group from the previous recorded sample with which it shares at least one fish. A previous group may have multiple successor groups, and a successor group may contain fish from multiple previous groups. This allows the model to account for mergers, splits and other changes in group membership occurring simultaneously.

It is the continuity of group membership, rather than the continuity of the group's spatial position, geometry or collective behaviour, that provides the basis for persistent group identity.

## Group Evolution

Over time, groups may undergo changes in both their structure and individual membership, giving rise to a number of identifiable evolutionary, or _structural_, events:

| Event                | Description                                                            |
| -------------------- | ---------------------------------------------------------------------- |
| Group formation      | A newly identified group appears.                                      |
| Group dissolution    | An existing group ceases to be identified                              |
| Group merger         | Two or more groups combine into one group, meeting the merger criteria |
| Group split          | One group divides into two or more groups, meeting the split criteria  |
| Individual arrival   | A previously ungrouped fish joins a group                              |
| Individual departure | A fish leaves a group and becomes ungrouped                            |
| Individual transfer  | A fish moves from one group to another                                 |

These events are identified by comparing persistent group IDs and individual fish membership at consecutive recorded samples.

### Membership Links

_Membership links_ show which groups at consecutive recorded samples share one or more of the same fish, and how many they share. The analysis compares the groups at the two steps and if a group at the earlier step and a group at the later step have at least one fish in common, a membership link is recorded from the earlier group to the later one. Each link records the two group identifiers and how many of the same individual fish the groups share.

{% include fullwidth-image.html assets=page.assets img=page.membership_links %}

The identifiers on either end of a link can be the same. For example, if fish 10 and 20 belonged to `G1` at both steps, there is one link from the earlier `G1` to the later `G1`, with two shared fish. If three other fish from the earlier `G1` are now in `G2`, there is a separate link from `G1` to `G2`, with three shared fish.

The group at the earlier step can have links to several groups at the later step, and a group at the later step can have links from several earlier groups.

A link is _outgoing_ when viewed from the earlier group and _incoming_ when viewed from the later group. Together, the links show how many fish the groups share and how membership changed between the two observations.

### Identifying Mergers

Membership links _into_ each group at the current recorded step are used to identify a possible merger when at least two different groups from the previous recorded step have links into the same group and those links meet the criteria below:

- Each link must represent at least two shared fish
- The receiving group must also meet one of these conditions for that link to count:
  - It retained the contributing group’s identifier and the shared fish are members that stayed in the group
  - The contributing group’s identifier disappeared at the current recorded sample, and the receiving group now contains at least half of that group’s former members

For example, suppose `G2` keeps its identifier and still contains three of its former members. That gives it one link that counts towards a merger. If `G1` disappears and four of its six former members are now in `G2`, that gives it a second and the analysis records a possible merger into `G2`.

At the next recorded sample, the analysis checks whether the merger persisted. For each of the links that counted towards the merger, at least two of the shared fish, and at least half of those originally shared, must still be in the receiving group. If every link passes this check, the merger is confirmed but if any link fails it, the merger is marked transient. If the recording ends before the check can be made, the merger remains unverified.

### Identifying Splits

Membership links _out of_ each group at the previous recorded sample are used to identify possible splits when that group has links to at least two different groups at the current recorded sample that meet the criteria below:

- Each link must represent at least two shared fish
- The resulting group must also meet one of these conditions for that link to count:
  - It kept the original group’s identifier and the shared fish are members that stayed in the group
  - It has a newly assigned identifier, and at least half of its current members came from the original group

For example, suppose four fish from `G1` stay in `G1`, while two others join a newly identified group, `G3`, which has four members in total. The link from `G1` to itself counts because four fish kept the original identifier. The link from `G1` to `G3` also counts because two of `G3`’s four members came from `G1`. The analysis therefore records a possible split of `G1`.

At the next recorded sample, the analysis checks whether the split persisted. For each link that counted towards the split, at least two of the shared fish, and at least half of those originally shared, must still belong to that link’s resulting group. If every link passes this check, the split is confirmed. If any link fails, the split is marked transient. If the recording ends before the check can be made, the split remains unverified.

### The Rule of Half

As described above, a membership link shows that some of the same fish were present in two groups at consecutive recorded steps. The _rule of half_ helps the analysis decide whether that overlap is large enough to count as evidence of a merger or split. Two fish might make up an entire group or only a small part of one. The rule considers both the number of shared fish and the proportion they represent.

For a merger, the question is:

> Where did the fish from the group that disappeared go?

At least half of that group’s former members must now be in the receiving group so, for example, if three of `G1`’s six fish join `G2` and `G1` disappears, the link passes the rule of half. The size of `G2` is irrelevant here. Using the former size of `G1` lets the analysis recognise a small group merging into a much larger one.

For a split, the question is:

> Where did the fish in the new group come from?

At least half of the new group’s members must have come from the original group. Two fish breaking away from a group of 100 can pass the rule because they make up all of their new group. If those same two fish are part of a new group of ten, they account for only a fifth of its membership, so the link falls below the threshold.

Half is a practical threshold for interpreting changes between observations. It requires a disappearing group to have sent at least half its fish to one destination for that link to support a merger, or a new group to have drawn at least half its fish from one source for that link to support a split. In both cases, the link must still involve at least two shared fish, and identifying a possible merger or split requires at least two links that meet the relevant criteria.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
