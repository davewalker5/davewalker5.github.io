---
layout: default
title: Baseline Interpretation
breadcrumb: Baseline Interpretation
description: Interpreting the five baseline runs to characterise aggregation, rotational organisation and variability in their developmental histories
series: collective_behaviour
chapter: 12
---

# Baseline Interpretation

The baseline experiment described in the previous chapter provides an opportunity to bring together the different stages of the _ShoalSim_ workflow: simulation, recording, quantitative analysis, experiment-level analysis and rule-based interpretation.

Five runs were completed using the reference *Milling* configuration, with random seeds 42, 123, 456, 789 and 2026. The recorded configurations differ only in the seed. All five runs cover the full 300 seconds of simulated time at a sampling interval of 0.5 seconds, and none is excluded from the analysis.

The resulting interpretation report identifies features common to the runs, differences in their developmental histories and questions that warrant closer investigation using the original recordings.

## Spatial Aggregation

One of the most consistent features of the baseline is the speed with which fish aggregate. In all five runs, the fraction of fish belonging to groups reaches the sustained entry criterion of 0.9 within the first few seconds, and remains established through to the end of the recording.

The formation of a dominant group, however, is considerably less consistent.

| Milestone                              | Runs Established | Range of Establishment Times |
| -------------------------------------- | ---------------: | ---------------------------: |
| Grouped fraction of at least 0.9       |              5/5 |                    2.5–3.5 s |
| Largest-group fraction of at least 0.5 |              5/5 |                     11–243 s |

The establishment time is the first time at which a measure meets its entry criterion and subsequently satisfies the required persistence criterion. The difference between the values ranges from 7.5 to 239.5 seconds and runs 02 and 03 are particularly noteworthy with delays of 239.5 and 60 seconds, respectively.

All five runs end with aggregation and a dominant group established but, clearly, the rapid aggregation of fish into groups does not necessarily imply rapid emergence of that dominant group. These are distinct aspects of the development of spatial organisation.

Run 05 nonetheless experiences a confirmed loss and subsequent recovery of dominance during the recording. A dominant group need not contain all the fish, nor does dominance alone establish how that group is behaving.

## Collective Behaviour

The baseline configuration favours rotational behaviour, and the results are consistent with that expectation with group-weighted rotational order reaching the entry criterion in all five runs and group-weighted polarisation failing to establish in any of them.

| Milestone                       | Runs Established | Range of Establishment Times |
| ------------------------------- | ---------------: | ---------------------------: |
| Group-weighted rotational order |              5/5 |                      14–96 s |
| Group-weighted polarisation     |              0/5 |                            — |

Low polarisation paired with high rotational order was the most frequent joint state in each of the five runs, a pattern that's consistent with milling being the predominant form of collective organisation within groups.

The absence of sustained polarisation does not imply that directional alignment never occurs. For example, run 04 crosses the entry threshold without meeting the persistence criterion, and brief or local polarisation can occur without the establishment of a sustained group-weighted state.

In all five runs, rotational order established in at least one individual group before it established in the group-weighted measure, 

In all five runs, sustained rotation was detected in at least one group before it was detected in the group-weighted measure. Reviewing the replay alongside the group-level measurements could help determine whether rotation subsequently strengthened within groups, spread to more groups, or whether the set of groups contributing to the measure changed.

## Window Effects

The experimental design allows 120 seconds for initialisation and transient behaviour and, based on this, the generated interpretation report compares the full recording and the post-settling window, defined as observations strictly after 120 seconds through to the end of the recording.

| Group-Weighted Measure | Full-Run Mean | Full-Run SD | Post-Settling Mean | Post-Settling SD |
| ---------------------- | ------------: | ----------: | -----------------: | ---------------: |
| Polarisation           |       0.20234 |     0.03483 |            0.14864 |          0.03121 |
| Rotational order       |       0.69739 |     0.06428 |            0.77705 |          0.04160 |

The means are means of the five individual run means and the standard deviations describe variation between those run means, not fluctuations within individual runs.

Later in the recording, the collective behaviour is characterised by stronger mean rotational order and weaker mean polarisation, and between-run variation in both mean measures also decreases. This is evidence of greater similarity in the _average_ later behaviour of the five runs, but it does not establish that every run has settled by 120 seconds. In particular, later changes in spatial structure and interruptions in rotational organisation remain important features of the baseline.

## Organisation at Different Spatial Scales

The interpretation report compares the different _measurement bases_ developed earlier in this series. The _group-weighted_ measure gives equal weight to each group while the _individual-weighted_ measure weights the group measures according to group size. The population-wide measure considers all fish together, using a common population centre for rotational order.

Run 05 provides an illustration of why the distinction matters:

| Rotational Order | Group-Weighted | Individual-Weighted | Whole Population |
| ---------------- | -------------: | ------------------: | ---------------: |
| Full run         |        0.78624 |             0.78483 |          0.09971 |
| Post-settling    |        0.82839 |             0.82870 |          0.09479 |

Run 02 showed the same pattern as run 05, with higher rotational order within groups than across the whole population in both the full-run and post-settling windows. That run also exhibits a distinction in the values for polarisation:

| Polarisation | Group-Weighted | Individual-Weighted | Whole Population |
| ------------ | -------------: | ------------------: | ---------------: |
| Full run     |        0.20131 |             0.17256 |          0.09544 |

In contrast to runs 05 and 02, the full-run rotational order in run 03 is as follows:

| Rotational Order | Group-Weighted | Individual-Weighted | Whole Population |
| ---------------- | -------------: | ------------------: | ---------------: |
| Full run         |        0.69192 |             0.69511 |          0.51730 |

There is appreciably more population-wide rotational order in that run, although its internal and population-wide organisation still differ.

These observations suggest that low population-wide order should not be interpreted as an absence of organised behaviour, since a population may contain several independently organised groups, each circulating about its own centre or moving in its own direction.

## Development Histories

The mean values of the order parameters are useful descriptors of a run, but can conceal differences in how its collective behaviour develops. For example:

| Group-weighted rotation      |  Run 01 |  Run 03 |
| ---------------------------- | ------: | ------: |
| Full-run mean                | 0.68002 | 0.69192 |
| First establishment          |    84 s |    14 s |
| Confirmed interruption       |      No |     Yes |
| Recovery                     |       — | 136.5 s |
| Established at recording end |     Yes |     Yes |

Despite full-run rotational means differing by only about 0.012, run 03 establishes rotational order much earlier and subsequently loses and recovers it while run 01 establishes it later and retains its established span to the end.

Run 04 also experiences a confirmed interruption and recovery and in both Runs 03 and 04 the final recovered span is longer and has lower rotational-order standard deviation than the preceding established span.

A description of the baseline therefore needs to encompass different developmental trajectories, even where the temporal averages are broadly similar.

## Group Dynamics

The spatial and behavioural measures are underpinned by a changing population of groups. Groups form, fragment, merge and exchange members, and these changes can themselves affect group-weighted measures of collective organisation. The event analysis identifies between 9.2 and 13.2 confirmed structural candidates per simulated minute in the five runs. Across the experiment, there are 316 confirmed, 110 transient and two unverified candidates, including rotation-only candidates. The inventory also identifies 42 linked reintegrations.

These are candidate episodes identified using the analysis rules, rather than verified accounts of every physical interaction in the recording so multiple related timeline observations may contribute to a single episode.

One example identified in the report is a potential fragmentation and reintegration involving groups G3 and G37 in run 01 between 7 and 10 seconds. Examining the recording around the event would help establish the circumstances and membership changes underlying the linked timeline entries.

## Questions for Further Investigation

The interpretation report does not attempt to infer the physical circumstances or causes of events from aggregate measures alone. Instead, it identifies observations that warrant closer examination and directs attention to the appropriate portions of the run recordings. The baseline report recommends six investigations:

| Run       | Review interval | Question                                                                                                    |
| --------- | --------------- | ----------------------------------------------------------------------------------------------------------- |
| 02        | 3.5–243 s       | How does the group structure develop during the prolonged interval between aggregation and dominance?       |
| 03        | 92.5–138.5 s    | What changes in group composition and order accompany the loss and recovery of rotation?                    |
| 04        | 132.5–173 s     | What changes in group composition and order accompany the loss and recovery of rotation?                    |
| 01        | 6.5–10.5 s      | What happens to G3 and G37 during the fragmentation and reintegration candidate?                            |
| 05        | 120.5–300 s     | How does spatial organisation relate to the contrast between internal and population-wide rotational order? |
| 01 and 03 | 0–300 s         | How do their developmental trajectories differ despite their similar mean rotational order?                 |

These questions provide the starting point for a further stage of analysis in which the numerical findings can be related to observable behaviour in the replay.

## Characterisation

Within the tested set of five seeds and the recorded duration, the reference configuration produces rapid aggregation and consistently establishes predominantly rotational rather than polarised collective behaviour within groups. The form and timing of that organisation are less uniform:

- Aggregation can be followed by prolonged multi-group organisation
- Rotational behaviour can establish at markedly different times
- The establishment of rotational order does not preclude subsequent interruption and recovery

As a result, the baseline is best understood as a reference range of spatial structures, forms of behavioural organisation and developmental histories. For subsequent OFAT experiments, the results provide a basis for comparison at the following levels:

- The emergence and persistence of aggregation and dominance
- The strength of internal and population-wide order
- The timing and stability of established behaviour
- The changes in group structure that accompany those trajectories

The five runs are a descriptive reference rather than an exhaustive account of all outcomes possible under this configuration.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
