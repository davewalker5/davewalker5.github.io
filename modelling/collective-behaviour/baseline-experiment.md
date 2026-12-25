---
layout: default
title: The Baseline Experiment
breadcrumb: The Baseline Experiment
description: A reference configuration and experimental protocol for investigating collective behaviour
series: collective_behaviour_investigation
chapter: 1
---

# The Baseline Experiment

The purpose of the baseline experiment is to establish what collective behaviour emerges under a fixed reference configuration, how consistently it emerges and how it varies between independently seeded runs. The results provide a point of comparison for subsequent _"One Factor At a Time"_ (OFAT) experiments, in which individual model parameters can be varied while the rest of the simulation parameters remain fixed.

The aim is to characterise the range of behaviours observed under the selected conditions. The observed behavioural states, the way in which they develop, their persistence and any transitions between states are all part of that characterisation.

## Reference Configuration

The following configuration is used, describing a population of 100 fish interacting in a two-dimensional environment, with a relatively small repulsion zone, a larger orientation zone and a substantially larger attraction zone:

| Parameter             |                   Value |
| --------------------- | ----------------------: |
| Population            |                     100 |
| Repulsion radius      | 1.0 Body Lengths (_BL_) |
| Orientation radius    |                  2.0 BL |
| Attraction radius     |                 15.0 BL |
| Speed                 |                3.0 BL/s |
| Turn rate             |                 70.0°/s |
| Field of view         |                  270.0° |
| Noise                 |                     1.0 |
| Environment width     |                100.0 BL |
| Environment height    |                 65.0 BL |
| Boundary              |                Periodic |
| Initial headings      |                  Random |
| Simulation time step  |                  0.05 s |
| Predator enabled      |                      No |
| Social escape enabled |                      No |

The periodic boundary allows fish to cross an edge of the environment and reappear at the corresponding opposite edge, rather than introducing a physical wall around which behaviour might organise. Predation is not enabled as the purpose is to investigate collective behaviour arising from the basic interaction rules, without an imposed threat.

The corresponding analysis configuration used in the analysis and interpretation is as follows:

| Parameter                                  | Value |
| ------------------------------------------ | ----: |
| Encounter threshold                        |   100 |
| Group distance                             |  5 BL |
| Rotational order establishment threshold   |   0.7 |
| Rotational order loss threshold            |   0.5 |
| Rotational order establishment persistence | 2.0 s |
| Rotational order loss persistence          | 2.0 s |

## Replication

A single simulation run can illustrate a particular outcome but cannot establish how representative that outcome is so five independent runs are used, each with the same configuration but a different predetermined random seed:

| Run | Random seed | Simulated duration |
| --- | ----------: | -----------------: |
| 01  |          42 |              300 s |
| 02  |         123 |              300 s |
| 03  |         456 |              300 s |
| 04  |         789 |              300 s |
| 05  |        2026 |              300 s |

The simulation and its random number generator are reset before each run. The seeds are arbitrary replicate identifiers rather than parameters selected to produce particular outcomes and the same set should be reused in any subsequent OFAT experiments to support seed-matched comparisons with the baseline.

Each run continues for the full 300 seconds of simulated time, irrespective of the behaviour that emerges, as ending a run as soon as a recognisable collective state appears would prevent observation of its subsequent persistence or disappearance and could bias the characterisation of the baseline.

With a time step of 0.05 seconds, each run comprises 6,000 simulation steps and fish positions and headings are added to the run recording every ten steps, corresponding to an interval of 0.5 seconds in simulated time.

## Observation and Analysis Windows

The first 120 seconds are treated as a settling period and the remaining 180 seconds as the primary analysis window, though it should be noted that these durations are provisional experimental choices and don't assume that the system will necessarily reach a steady state within the first two minutes. If behaviour has not settled by that point, that in itself is a useful finding.

The window should not be adjusted to capture a more convenient or representative-looking portion of an individual run. Rather, should longer runs prove necessary, the baseline protocol can be repeated consistently with a revised duration and analysis window.

## Measuring Collective Behaviour

The principal measures are as follows:

| Measure                               | Interpretation                                                                                                                        |
| ------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| Polarisation (P)                      | The extent to which fish share a common heading, with values near one indicating strong directional alignment                         |
| Rotational order (R)                  | The extent to which fish circulate coherently around the relevant centre, with values near one indicating strong rotational alignment |
| Mean nearest-neighbour distance (NND) | The mean distance from each fish to its nearest neighbour, describing local spacing in body lengths                                   |

Polarisation and rotational order are most informative when considered together:

| Collective behaviour               | Polarisation | Rotational order | Visual characteristics                                                        |
| ---------------------------------- | ------------ | ---------------- | ----------------------------------------------------------------------------- |
| Disordered shoal                   | Low          | Low              | Aggregation with little directional or rotational alignment                   |
| Milling                            | Usually low  | High             | Coherent circulation around a common centre                                   |
| Polarised school                   | High         | Usually low      | Coordinated motion in a common direction                                      |
| Transitional or mixed state        | Variable     | Variable         | Changing or coexisting forms of organisation                                  |
| Dispersed or fragmented population | Variable     | Variable         | Isolated fish or multiple distinct groups rather than a single cohesive shoal |

These are qualitative descriptions rather than an exhaustive classification and, in particular, low population-wide order does not necessarily imply that the fish are disorganised as several groups may each exhibit strong internal organisation without corresponding organisation across the population as a whole. The group-aware measures developed earlier in this series allow that distinction to be investigated.

Spatial aggregation, the size of the largest group and the different measurement bases for polarisation and rotational order provide additional context for the three measures.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
