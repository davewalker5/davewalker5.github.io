---
layout: default
title: Interpretation
breadcrumb: Interpretation
description: Using rule-based interpretation to identify recurring behaviour, differences between runs and questions for further investigation
series: collective_behaviour_framework
chapter: 4
assets: "/images/modelling/collective-behaviour/"
baseline_01_rotational_order:
  name: "baseline-01-rotational-order.png"
  alt: "Time series showing the development of rotational order during baseline run 01"
  caption: "In baseline run 01, sustained rotational order became established within the settling period and persisted through the remainder of the simulation"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
baseline_02_largest_group_size:
  name: "baseline-02-largest-group-size.png"
  alt: "Time series showing the changing size of the largest group during baseline run 02"
  caption: "Changes in the size of the largest group provide an indication of the development and persistence of a dominant group"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
baseline_02_grouped_fish_fraction:
  name: "baseline-02-grouped-fish-fraction.png"
  alt: "Time series showing the fraction of the fish population belonging to groups during baseline run 02"
  caption: "The grouped-fish fraction indicates the extent to which the population remains aggregated, irrespective of how fish are distributed between groups"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
baseline_03_group_weighted_polarisation:
  name: "baseline-03-group-weighted-polarisation.png"
  alt: "Time series of group-weighted polarisation during baseline run 03, showing variation in the degree of directional alignment"
  caption: "Although directional alignment can occur within groups, sustained group-weighted polarisation did not become established"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
baseline_05_group_weighted_rotational_order:
  name: "baseline-05-group-weighted-rotational-order.png"
  alt: "Time series of group-weighted rotational order during baseline run 05, with a post-settling mean of 0.82839"
  caption: "Giving each contributing group equal weight reveals a high degree of internal rotational order"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
baseline_05_individual_weighted_rotational_order:
  name: "baseline-05-individual-weighted-rotational-order.png"
  alt: "Time series of individual-weighted rotational order during baseline run 05, with a post-settling mean of 0.82870"
  caption: "Weighting groups by their membership produces a similar level of rotational order, suggesting that the strong group-level order is also representative of the experience of individual fish in contributing groups"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
baseline_05_rotational_order:
  name: "baseline-05-rotational-order.png"
  alt: "Time series of whole-population rotational order during baseline run 05, with a post-settling mean of 0.09479"
  caption: "In contrast to the group-based measurements, rotational order measured across the population as a whole is low, illustrating the distinction between internal group organisation and population-wide collective behaviour"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Interpreting Experiment Results

[Experiment-Level Analysis]({% link modelling/collective-behaviour/experiment-analysis.md %}) brings together the measurements, milestones and group histories from repeated runs. Interpretation uses that evidence to ask which behaviours recur, how they develop and which differences between runs deserve closer inspection.

## The Baseline Experiment

The sections below make use of a _baseline experiment_ to explain how the automated interpretation answers the above questions. That experiment has the following characteristics:

- 5 simulation runs of 300 s length and a simulation step size of 0.05 s
- A recording interval of every 10 steps, giving a sampling interval of 0.5 s
- A 120 s settling period
- Identical simulation parameters per run, with only the random seed varying between runs

The experiment is intended to establish characteristic emergent collective behaviour under a fixed reference configuration, determine the impact of random events on the outcome and establish a reference against which subsequent experiments can be compared.

## Automated Interpretation

The interpretation checks that the results are internally consistent and contain the evidence needed for interpretation and then applies a fixed set of deterministic rules in the examination of the recorded conditions, evaluation of the evidence from individual runs and synthesis of the findings across all the available runs. The rules use the thresholds, persistence duration and settling threshold recorded with the analysis such that, given the same evidence and rules, the interpretation is reproducible.

## Checking the Basis for Comparison

Included and excluded runs, validation warnings, recording coverage, sampling intervals, measurement definitions and differences in simulation or analysis settings are reviewed to establish that runs are comparable. It is the responsibility of the investigator to ensure that:

- The included runs match the planned experiment
- Any differences in settings were intentional

In the baseline experiment, all five runs have the same simulation parameters and have no recorded validation warnings. Only the random seed differs, so this provides a common basis for describing variation across the five runs under the specified conditions.

## Spatial Aggregation

The grouped-fish fraction describes how much of the population belongs to groups while the largest-group fraction indicates how much of the population belongs to the largest group at each recorded step. The interpretation considers their levels, when they become established and whether that state persists:

| Observation                                                                                                                  | Interpretation                                                                                                       |
| ---------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| At the final sample, the grouped-fish fraction is below the aggregation threshold                                            | The aggregation criterion is unmet. If more than half the fish are ungrouped, the population is relatively dispersed |
| The grouped-fish fraction meets the aggregation threshold, while the largest-group fraction is below the dominance threshold | Fish are aggregated across several groups, with no group large enough to meet the dominance criterion                |
| Both fractions meet their respective thresholds                                                                              | Much of the population is concentrated in one dominant group                                                         |
| The drop that led to a confirmed loss of dominance began during an established aggregation span                              | The largest group began to lose its dominance while much of the population was still grouped.                        |

In the baseline, grouping became established in all five runs early in the simulation, while the onset of sustained dominance, concentration of much of the population in one group, varied from early to quite late in the simulation. 

Examining the time-series charts for the spatial measurements such as grouped-fish fraction and largest group fraction can help investigate group structure:

{% include fullwidth-image.html assets=page.assets img=page.baseline_02_largest_group_size %}
{% include fullwidth-image.html assets=page.assets img=page.baseline_02_grouped_fish_fraction %}

Examining group identities and membership through the simulation can also show which group remained dominant and whether the same fish stayed together.

### Emergence, Establishment and Stability

The rules use group-weighted polarisation and rotational order for each recorded step where both values are available to classify the behaviour at that step, establishing the prevailing forms of order:

| Polarisation | Rotational order | Interpretation                                                 |
| ------------ | ---------------- | -------------------------------------------------------------- |
| High         | Low              | Predominantly aligned movement                                 |
| Low          | High             | Predominantly rotational movement, consistent with milling     |
| Low          | Low              | Limited evidence of either form of order                       |
| High         | High             | Mixed or more complex behaviour worth examining at group level |

If either measure is at or above the loss threshold but below the establishment threshold then the behaviour at that point in the simulation is classified as "intermediate".

[Experiment-Level analysis]({% link modelling/collective-behaviour/experiment-analysis.md %}) applies the thresholds and persistence duration to calculate milestones that the interpretation then uses to establish _when_ different forms of order were established and lost.

In baseline run 01, rotational order was sustained and confirmed well-within the settling period and across the experiment group-weighted rotational order became established in all five runs and group-weighted polarisation in none of them.

{% include fullwidth-image.html assets=page.assets img=page.baseline_01_rotational_order %}
{% include fullwidth-image.html assets=page.assets img=page.baseline_03_group_weighted_polarisation %}

Brief alignment and strong alignment in individual groups can still occur under those conditions. Comparing the onsets of order, grouping and dominance helps show the sequence in which each developed.

Stability is assessed from the number, duration and variability of established spans, together with confirmed losses and recoveries. A span can also end at the recording boundary or be interrupted by a gap in the measurements.

### Group Dynamics

As described in [Experiment-Level Analysis]({% link modelling/collective-behaviour/experiment-analysis.md %}), the analysis groups related timeline entries into episodes such that, for example, a group split, the resulting transfers of fish and a later reunion can all form a single episode. The analysis classifies each episode as confirmed, transient or unverified.

The interpretation compares how often confirmed changes in group structure occur across runs, measured in episodes per minute of recorded simulation time. It also looks for cases where a group splits and two or more of the resulting groups later merge. Comparing the timing of these episodes with nearby changes in aggregation, polarisation or rotational order helps identify periods to examine more closely.

In baseline run 01, for example, six timeline entries contribute to one fragmentation and reintegration candidate between 7 and 10 s. Group G3 fell from 19 to 17 fish as the two-fish group G37 appeared. G3 returned to 19 fish as G37 disappeared:

| Time (s) | Step | Event Type          | Event description                          |
| -------- | ---- | ------------------- | ------------------------------------------ |
| 7        | 140  | Group formation     | G37 : 2 fish : Confirmed                   |
| 7        | 140  | Group split         | G3 → G3, G37 : 19 fish : Confirmed         |
| 7        | 140  | Individual transfer | G3 → G37 : 2 fish, 2 persisted : Confirmed |
| 9.5      | 190  | Group dissolution   | G37 : 2 fish : Confirmed                   |
| 9.5      | 190  | Group merger        | G3, G37 → G3 : 19 fish : Confirmed         |
| 9.5      | 190  | Individual transfer | G37 → G3 : 2 fish, 2 persisted : Confirmed |

This is consistent with a temporary split followed by a reunion and inspecting the recording from 6.5 to 10.5 s can clarify which fish moved and the circumstances of their return.

### Behavioural Characteristics and Measurement Bases

Full-run statistics summarise polarisation, rotational order and mean nearest-neighbour distance across the full recorded analysis window while post-settling statistics summarise the same measures using only observations after the settling period. Both sets of statistics describe typical values, extremes and variability.

Within each run, the standard deviation describes how much a measure varies over time while across runs, the range and standard deviation of the run means describe how much the typical value differs from one run to another. Each contributing run carries equal weight and for each time window the comparison checks which runs contribute and how many valid observations are available.

The interpretation also compares three ways of measuring polarisation and rotational order:

- _Group-weighted order_ gives each contributing group equal weight
- _Individual-weighted order_ weights each contributing group by the number of fish it contains
- _Whole-population order_ calculates order directly from all fish taken together

Comparing the three measures can help show whether order within groups extends across the population and whether larger or smaller groups tend to move more coherently:

| Observation                                                            | Interpretation                                                        |
| ---------------------------------------------------------------------- | --------------------------------------------------------------------- |
| High group-weighted order and low whole-population order               | Groups move coherently internally while population-wide order is weak |
| Individual-weighted order appreciably higher than group-weighted order | Larger groups may contribute stronger order                           |
| Group-weighted order appreciably higher than individual-weighted order | Smaller groups may contribute stronger order                          |
| Similar order across all three measures                                | Order may be more consistent across the population                    |

For run 05 after the settling threshold, mean rotational order was 0.82839 group-weighted, 0.82870 individual-weighted and 0.09479 across the whole population:

{% include fullwidth-image.html assets=page.assets img=page.baseline_05_group_weighted_rotational_order %}
{% include fullwidth-image.html assets=page.assets img=page.baseline_05_individual_weighted_rotational_order %}
{% include fullwidth-image.html assets=page.assets img=page.baseline_05_rotational_order %}

The group-based measures point to strong internal rotation and reviewing group locations and movements can help explain why rotation measured across all fish was weak.

### Developmental Trajectories

A recorded _trajectory_ shows how a measure changes through time so the interpretation looks for runs with similar full-run mean order and different establishment histories, including differences in onset, loss and recovery. The trajectories let us follow these changes alongside the spatial measures to see whether the runs converge on similar behaviour by the end.

For example, baseline runs 01 and 03 had similar mean group-weighted rotational order (0.68002 and 0.69192 respectively), with run 01 establishing rotation relatively early and sustaining it to the end and run 03 establishing it very early, losing it and subsequently recovering it again. Comparing their spatial and rotational trajectories around those milestones is a way to investigate how group organisation changed along each path.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
