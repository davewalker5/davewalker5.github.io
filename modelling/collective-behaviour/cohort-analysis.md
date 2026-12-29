---
layout: default
title: Cohort Analysis
breadcrumb: Cohort Analysis
description: Methods for analysing individual cohorts and comparing their organisation and movement
series: collective_behaviour_framework
chapter: 5
---

# Cohort Analysis

One of the limitations of examining the behaviour of groups alone is that their membership can change over time, so comparing the properties of a group before and after fragmentation may involve comparing different sets of fish.

Cohort analysis allows the properties and behaviour of a fixed set of individuals to be examined independently of changes in their group membership. The same individuals are followed throughout a defined observation window, regardless of which group they belong to at each sample.

The collective organisation measurements described in [Measuring Organisation]({% link modelling/collective-behaviour/measuring-organisation.md %}) provide the basis for analysing individual cohorts and comparing their movement and organisation.

## Method for Cohort Analysis

The starting point is to identify the individuals of interest and define the observation window. When investigating an event, such as fragmentation or reintegration, the window should ideally include samples before, during and after the event so that the development and persistence of the observed behaviour can be examined.

| Step | Method                                                                                        | What it reveals                                                                                                   |
| ---- | --------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| 1    | Identify the members of the cohort and define the observation window                          | Establishes a consistent set of individuals whose behaviour can be examined over time                             |
| 2    | Examine group membership                                                                      | Establishes when individuals remain together, separate from other individuals or rejoin a group                   |
| 3    | Examine spatial organisation using mean nearest-neighbour distance and radius of gyration     | Reveals changes in local spacing, spatial extent and cohesion                                                     |
| 4    | Examine behavioural organisation using polarisation, rotational order and mean swimming speed | Reveals changes in directional alignment, rotational organisation and swimming activity                           |
| 5    | Track the position of the cohort centroid                                                     | Reveals the overall trajectory of the cohort independently of its internal organisation                           |
| 6    | Calculate course angles and their rates of change                                             | Identifies changes in direction and the extent and rate of turning                                                |
| 7    | Compare observed behaviour with the parameters and constraints of the underlying model        | Assesses whether the observed behaviour is consistent with particular behavioural mechanisms or model constraints |

Together, these steps provide a description of how a cohort is organised, how its organisation changes over time and how it moves through the simulation arena.

## Method for Cohort Comparison

Whilst individual cohort _analysis_ examines the properties of a single set of individuals, cohort _comparison_ examines the relationships between two cohorts over a common observation window:

| Step | Method                                                                                             | What it reveals                                                                                            |
| ---- | -------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| 1    | Establish fixed membership for both cohorts over a common observation window                       | Provides a consistent basis for comparison, independent of changes in group membership                     |
| 2    | Compare measures of spatial and behavioural organisation                                           | Identifies similarities and differences in the collective behaviour of the cohorts                         |
| 3    | Examine centroid trajectories on common spatial axes                                               | Reveals how the cohorts move relative to one another                                                       |
| 4    | Calculate inter-centroid distance over time                                                        | Identifies periods of increasing separation (divergence) and decreasing separation (convergence)           |
| 5    | Decompose the change in inter-centroid distance into the signed contributions of each cohort       | Quantifies the extent to which the movement of each cohort contributes to divergence or convergence        |
| 6    | Examine the direction of movement of one cohort relative to the position of the other              | Establishes whether a cohort is moving towards, away from or across the direction towards the other cohort |
| 7    | Examine inter-centroid separation and spatial extent relative to behavioural interaction distances | Assesses the potential for continued behavioural interaction between individuals in the two cohorts        |

Together, these steps provide a description of how the cohorts move relative to one another and the potential for behavioural interaction between their members.

## Interpreting the Results

The methods are complementary: Cohort analysis establishes how each cohort behaves, whilst cohort comparison establishes how their behaviour relates to one another. Neither method necessarily establishes the individual behavioural mechanisms responsible for the observed collective behaviour but, together, they can identify plausible mechanisms.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
