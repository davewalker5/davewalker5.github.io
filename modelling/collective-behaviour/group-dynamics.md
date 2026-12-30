---
layout: default
title: Group Dynamics
breadcrumb: Group Dynamics
description: Characterising the behaviour of groups and how their properties change over time
series: collective_behaviour_foundations
chapter: 7
assets: "/images/modelling/collective-behaviour/"
group_dynamics:
  name: "group-dynamics-and-spatial-relationships.svg"
  alt: "Spatial and behavioural relationships between two groups, illustrating centre separation, minimum inter-group distance, collective headings, relative bearing and heading offset. The collective movement of the groups in this example results in a positive closing speed"
  caption: "Spatial and behavioural relationships between two groups, illustrating centre separation, minimum inter-group distance, collective headings, relative bearing and heading offset. The collective movement of the groups in this example results in a positive closing speed"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Group Dynamics

Group dynamics is the analysis of how groups of fish form, move, interact, change their membership and develop collective behaviour over the course of a simulation.

Population-level measurements provide a useful overall picture of collective behaviour, but can conceal significant differences between individual groups. For example, two simulations with similar overall rotational order may contain a single large rotating group or several smaller groups exhibiting quite different patterns of movement and organisation.

These differences can be investigated by tracking individual groups throughout a simulation, measuring their characteristics and relationships, and automatically identifying changes in their structure and behaviour.

## Group Geometry

The position and spatial footprint of a group within the arena is described using the following properties:

| Measurement | Description                               | Unit              |
| ----------- | ----------------------------------------- | ----------------- |
| Centre X    | Horizontal coordinate of the group centre | Body Lengths (BL) |
| Centre Y    | Vertical coordinate of the group centre   | BL                |
| X extent    | Overall horizontal width of the group     | BL                |
| Y extent    | Overall vertical height of the group      | BL                |

When calculating the centre position of a group, the aim is to identify a position that is representative of the group as a whole, taking account of the positions of all its constituent fish, and minimising the sum of squared distances provides a mathematically well-defined way of doing this:

- Every fish contributes equally to the calculation
- Squaring distances prevents positive and negative displacements from cancelling each other out
- Fish further from the proposed centre contribute more to the total, drawing the calculated centre towards them

With enclosed boundaries, the position that minimises the sum of squared distances is simply the arithmetic mean of the fish positions. With periodic boundaries, the calculation minimises squared distances using the shortest distance around the periodic boundary.

## Collective Group Motion

Groups may travel across the arena, in which case their motion is characterised by the following metrics:

| Measurement       | Description                                                                   | Unit    |
| ----------------- | ----------------------------------------------------------------------------- | ------- |
| Centre velocity X | Horizontal component of collective movement                                   | BL/s    |
| Centre velocity Y | Vertical component of collective movement                                     | BL/s    |
| Centre speed      | Speed at which the group as a whole is travelling                             | BL/s    |
| Relative speed    | Group speed as a percentage of the current mean swimming speed of its members | %       |
| Heading           | Direction in which the group as a whole is travelling                         | Degrees |

Changes in the position of a group's geometric centre can result from both collective movement and changes in group membership. For example, fish joining one side of a stationary group may shift its calculated centre even though the existing members have not moved.

To isolate collective movement from the effects of membership changes, the application calculates the displacement of each group member relative to its own position at the previous recorded observation, with fish joining or leaving the group excluded from the calculation. These displacements are averaged along each axis to estimate the collective displacement of the group within the arena. Dividing the result by the elapsed simulation time then gives the group's velocity.

The calculation requires at least two fish to have the same group identifier at both recorded observations. If fewer than two fish meet this condition, the group’s motion measurements are unavailable.

In a periodic arena, movement is calculated using the shortest displacement across the connected boundaries. This assumes that fish travel less than half the length of each arena axis between observations. Where two opposite displacements are equally short, the affected motion measurement is unavailable.

## Group and Relative Speed

_Relative speed_ expresses the speed at which a group moves across the arena as a percentage of the average swimming speed of its members.

_Group speed_ or _Centre speed_ is calculated by measuring how far and in which direction each fish has moved between consecutive recorded steps, including only fish that belong to the group at both steps and thereby eliminating apparent movement caused by changes in group membership. The individual displacements along each axis are averaged to determine how far and in which direction the group as a whole has moved. Dividing the average displacement along each axis by the elapsed simulation time gives the two components of the group’s centre velocity. The centre speed is the magnitude of that velocity, expressed in body lengths per second (BL/s).

This group speed is then expressed as a percentage of the average swimming speed of all current members of the group. For example, if the fish within a group swim at an average speed of 4 BL/s and the group as a whole moves at 1 BL/s, its relative speed is 25%.

A group milling in place may have a relative speed close to zero despite its members swimming continuously, because their movements in different directions largely cancel each other out.

Expressing group speed in this way allows comparisons to be made between simulations in which individual fish swim at different speeds.

## Heading

_Heading_ is the direction in which the group as a whole moves between two consecutive recorded steps. It is calculated from the same average movement used to calculate centre speed, using only fish that retained the same group identifier at both steps.

The average movements along the X and Y axes are combined and expressed as a compass bearing in degrees with North at 0°, east at 90°, south at 180° and west at 270°. For example, if the group moves equally far north and east, its heading is 45°.

Heading is unavailable when centre speed cannot be calculated or is below 0.01 BL/s so, for example, a group milling in place may have no reported heading even while its members are actively swimming.

## Relationships Between Groups

The application describes each relationship from the point of view of a reference group, measuring how close another group is, where it lies, and whether the two groups’ movements are bringing them closer together. These measurements help answer different questions. For example, two groups can have fish close to one another even when their centres are far apart.

{% include fullwidth-image.html assets=page.assets img=page.group_dynamics %}

| Measurement                  | Description                                                                                                                                                                                                                     | Unit    |
| ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------- |
| Centre separation            | How far apart the groups are when measured from centre to centre                                                                                                                                                                | BL      |
| Minimum inter-group distance | How close the groups come at their nearest points, measured between the closest pair of fish, one from each group                                                                                                               | BL      |
| Relative bearing             | Where the other group lies, expressed as a compass bearing from the reference group’s centre to the other group’s centre                                                                                                        | Degrees |
| Heading offset               | How far the other group lies off the reference group’s direction of travel. For example, if the reference group is heading at 90° and the other group lies at a bearing of 110°, the heading offset is 20°                      | Degrees |
| Closing speed                | How quickly the groups’ collective movements are bringing them together or taking them apart along the line joining their current centres, with a positive value indicating approach and a negative value indicating separation | BL/s    |

## Selecting Neighbouring Groups

| Relationship                     | Question                                                           | Selection Criteria                                                                                                                                   |
| -------------------------------- | ------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| Nearest group                    | Which group has a fish closest to any fish in the reference group? | The group with the smallest minimum inter-group distance is selected                                                                                 |
| Group in the direction of travel | Which group is closest ahead?                                      | Considers groups whose centres lie within 30° either side of the reference group’s heading, then selects the one with the smallest centre separation |
| Group with decreasing separation | Which group is closest among those drawing nearer?                 | Considers groups with a positive closing speed, then selects the one with the smallest centre separation                                             |

For example, a travelling group might pass close to the trailing edge of a large group behind it. That group could be its _nearest group_ because of the short distance between individual fish. A second group could be _in the direction of travel_ even if it is moving away, while a third group approaching from the side could be the _group with decreasing separation_. Closing speed determines which groups are approaching while centre separation determines which of those groups is selected, so a more distant group can be closing faster than the one shown.

## Closing Speed

_Closing speed_ describes how quickly the estimated centre velocity of two groups brings them closer together or takes them further apart along the line joining their centres. A positive closing speed means the groups are approaching one another while a negative value means they are moving apart, with zero meaning their movements aren't changing their separation along that line.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
