---
layout: default
title: Further Investigation of Baseline Run 02
breadcrumb: Further Investigation of Baseline Run 02
description: Following the development of group structure in run 02 and examining its relationship to rotational order at different spatial scales
series: collective_behaviour_investigation
chapter: 3
assets: "/images/modelling/collective-behaviour/baseline-run-02/"
fraction_in_groups_7_5:
  name: "baseline-02-fraction-in-groups-7.5.png"
  alt: "Fraction of fish in groups"
  caption: "Fraction of fish in groups, with the chart cursor at 7.5 s"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
largest_group_size_7_5:
  name: "baseline-02-largest-group-size-7.5.png"
  alt: "Size of the largest group"
  caption: "Size of the largest group, with the chart cursor at 7.5 seconds"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
replay_7_5:
  name: "baseline-02-replay-7.5.png"
  alt: "Simulation replay at 7.5 seconds, illustrating the early development of group structure"
  caption: "Simulation replay at 7.5 seconds, illustrating the early development of group structure"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
replay_17:
  name: "baseline-02-replay-17.png"
  alt: "Simulation replay showing the group structure at 17 seconds"
  caption: "Simulation replay showing the group structure at 17 seconds"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
replay_184:
  name: "baseline-02-replay-184.png"
  alt: "Simulation replay showing the group structure at 184 seconds"
  caption: "Simulation replay showing the group structure at 184 seconds"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
replay_250:
  name: "baseline-02-replay-250.png"
  alt: "Simulation replay showing the group structure at 250 seconds, following the merger of G1 and G3"
  caption: "Simulation replay showing the group structure at 250 seconds, following the merger of G1 and G3"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
group_behaviour_250:
  name: "baseline-02-group-behaviour-250.png"
  alt: "Polarisation and rotational order of the two groups and population at 250 seconds"
  caption: "Polarisation and rotational order of the two groups and population at 250 seconds"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
replay_260:
  name: "baseline-02-replay-260.png"
  alt: "Simulation replay showing the group structure at 260 seconds"
  caption: "Simulation replay showing the group structure at 260 seconds"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
group_behaviour_260:
  name: "baseline-02-group-behaviour-260.png"
  alt: "Polarisation and rotational order of the two groups and population at 260 seconds"
  caption: "Polarisation and rotational order of the two groups and population at 260 seconds"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Baseline Run 02

The first of the further investigations recommended by the baseline interpretation report concerns the development of spatial organisation in run 02 (random seed 123). The sustained aggregation span began at 3.5 seconds and was confirmed at 5.5 seconds. The sustained dominance span began at 243 seconds and was confirmed at 245 seconds. The gap between the two onsets was 239.5 seconds.

But this begs the question:

> Why is there such a considerable difference between the timing of aggregation and that of dominance, and how does the changing group structure relate to the collective behaviour observed in the run?

The original recording allows the quantitative measures to be examined alongside the spatial arrangement and movement of the fish. The review also extends beyond the interval identified in the report to examine the merger that follows the establishment of dominance and the behaviour of the remaining groups.

## Aggregation and Dominance

The rapid aggregation of fish is evident in the time series of the fraction of fish belonging to groups:

{% include fullwidth-image.html assets=page.assets img=page.fraction_in_groups_7_5 %}

Almost all the fish belong to groups within the first few seconds and this remains the case throughout most of the recording, with only occasional small departures from a grouped fraction of one. The time series of the size of the largest group illustrates the evolution of the groups:

{% include fullwidth-image.html assets=page.assets img=page.largest_group_size_7_5 %}

There is an initial rapid increase in the size of the largest group, followed by a considerable period during which it contains fewer than half the fish in the population. The prolonged plateau is followed by a series of smaller increases and a much more substantial increase at around 250 seconds.

The following observations from the replay illustrate the development of the group structure:

| Time (s) | Group count | Largest group (fish) | Fish in groups (%) |
| -------: | ----------: | -------------------: | -----------------: |
|      7.5 |           6 |                   32 |                100 |
|       17 |           4 |                   45 |                 99 |
|      184 |           3 |                   47 |                100 |
|      250 |           2 |                   75 |                100 |

The distinction between aggregation and dominance is evident here. The vast majority of fish belong to groups quite early in the recording, but those fish are distributed between several groups rather than being brought together into a single large group.

## Development of Group Structure

The replay at around seven seconds shows six spatially distinct groups:

{% include fullwidth-image.html assets=page.assets img=page.replay_7_5 %}

By 17 seconds, the number of groups has decreased to four, with G1, G2, G3 and G16 identifiable in the replay. The largest group now contains 45 fish:

{% include fullwidth-image.html assets=page.assets img=page.replay_17 %}

The next stage of development is considerably slower. G2 merged into G1 at 34 seconds. At 184 seconds there are three groups, G1, G3 and G16, and G3 is the largest with 47 fish. All of the fish belong to groups, but none of those groups yet contains half the population:

{% include fullwidth-image.html assets=page.assets img=page.replay_184 %}

One feature of the replay worth bearing in mind is the periodic boundary of the simulation environment. A group can be represented on opposite edges of the replay without being physically fragmented, as the two portions are adjacent across the boundary.

At 243 seconds, one previously ungrouped fish joined G3, bringing it to 50 fish and starting the sustained dominance span. At 250 seconds, all 25 fish from G1 joined G3, bringing it to 75 fish:

{% include fullwidth-image.html assets=page.assets img=page.replay_250 %}

The resulting group contains approximately three-quarters of the population, with the remaining fish in G16. Both groups persist to the end of the recording.

The merger increased the dominant group's share from half to three-quarters of the population. Two distinct shoals remained after the merger.

## Rotational Behaviour

As well as illustrating the changing spatial organisation of the population, the replay provides an opportunity to investigate the relationship between group structure and rotational order.

Immediately before the merger, at 249.5 seconds, G3 was circulating clockwise and G1 anticlockwise about their respective centres. Their rotational order was approximately 0.89 and 0.78, respectively. G16 was also circulating clockwise.

The group behaviour chart at 250 seconds illustrates that difference. The filled circles describe the behaviour of the individual groups, with the larger marker representing the larger group, and the outlined diamond describes the behaviour of the population as a whole.

{% include fullwidth-image.html assets=page.assets img=page.group_behaviour_250 %}

Both groups exhibit low polarisation, but there is a considerable difference between their values of rotational order. The smaller group, G16, has a rotational order of approximately 0.85 and is milling clockwise. The newly merged G3 has a rotational order of about 0.15, indicating weak net clockwise alignment about its centre.

Ten seconds later the spatial structure remains essentially the same, but the behaviour of the larger group has changed:

{% include fullwidth-image.html assets=page.assets img=page.replay_260 %}
{% include fullwidth-image.html assets=page.assets img=page.group_behaviour_260 %}

G16 has high rotational order (approximately 0.88), while that of G3 has increased to approximately 0.74. Both groups are now circulating clockwise about their own centres, with low polarisation and high rotational order consistent with milling.

The visually apparent milling is, however, less well defined than that observed in run 01, for example, with less pronounced central vacuoles (the relatively unoccupied spaces around which the fish circulate). Strong rotational order describes alignment of movement around a centre rather than the geometry of a mill, and need not be accompanied by a well defined ring-like structure.

G3's rotational order fell to approximately 0.09 at 250.5 seconds and then rebuilt. Its next sustained rotational-order span began at 259.5 seconds and was confirmed at 261.5 seconds. The merger brought together fish with opposing directions of circulation and changed the centre used to measure their rotational order. The scores alone cannot show how much of the drop came from opposing headings.

## Organisation at Different Spatial Scales

The charts also illustrate the distinction between rotational order within groups and rotational order in the population as a whole, highlighted in the baseline interpretation.

At 260 seconds there is relatively strong rotational order in both groups but almost no population-wide rotational order. This is perhaps not immediately intuitive given that both groups are rotating in the same direction.

Group rotational order, however, measures the rotational alignment of the fish about the centre of their respective group while the population-wide measure considers the rotational alignment of all the fish about a common population centre. Clockwise circulation about two spatially distinct centres doesn't necessarily correspond to clockwise circulation about that common centre.

The low population-wide rotational order therefore doesn't indicate an absence of milling but reflects the fact that the milling behaviour in this run is organised locally, in two groups, and not as a single population-wide structure.

## Summary

The review provides some context for the prolonged interval of 239.5 seconds identified in the baseline interpretation report. Aggregation occurs rapidly, but the development of a dominant group proceeds much more slowly as the fish remain organised into several distinct groups for much of the recording.

This particular run illustrates three aspects of collective behaviour that it is useful to consider separately:

- The aggregation of fish into groups
- The development of dominance through changes in the group structure
- The development of rotational organisation within those groups

The establishment of a dominant group is followed by a substantial merger and a strengthening of rotational order in the resulting group but the population remains divided into two groups, each exhibiting its own milling behaviour.

Whilst the interpretation report draws attention to the prolonged development of dominance and the difference in rotational order between the measurement bases, the replay provides a much clearer picture of the spatial and behavioural organisation that underlies those observations.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
