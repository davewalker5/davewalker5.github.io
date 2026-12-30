---
layout: default
title: Single Run Analysis
breadcrumb: Single Run Analysis
description: Using replay, behavioural measurements and spatial maps to reveal what happened during a single run
series: collective_behaviour_framework
chapter: 2
assets: "/images/modelling/collective-behaviour/"
movies: "/movies/modelling/shoaling/"
population_polarisation_rotation_chart:
  name: "population-polarisation-rotation-chart.png"
  alt: "Time series chart showing polarisation and rotational order over the course of a recorded simulation"
  caption: "Time series chart showing polarisation and rotational order over the course of a recorded simulation"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
group_detail:
  name: "group-detail.png"
  alt: "Simulation replay showing individual fish, group outlines, persistent group identifiers, neighbour links and indicators of collective movement"
  caption: "Examining the internal structure and collective movement of groups at an individual recorded sample. Neighbour links reveal aspects of group connectivity that may not be apparent from the group outlines alone"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
group_polarisation_rotation_chart:
  name: "group-polarisation-rotation-chart.png"
  alt: "Scatter chart comparing polarisation and rotational order for individual groups and the population as a whole, with group markers scaled according to membership size"
  caption: "Collective organisation at different spatial scales. Comparing individual groups with the population as a whole can reveal local patterns of directional agreement and rotational behaviour that are concealed by population-level measurements"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
occupation_density_chart:
  name: "occupation-density-chart.png"
  alt: "Two spatial heatmaps of the simulation arena showing percentage occupancy and time-weighted mean fish density"
  caption: "Complementary perspectives on the use of space within the simulation arena. Occupancy describes how consistently different regions are visited, whilst mean density describes the concentration of fish within those regions over the analysis interval"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
timesteps_vs_samples:
  name: "simulation-timesteps-and-recorded-samples.svg"
  alt: "Two aligned timelines showing simulation updates every 0.05 seconds and recorded samples every 0.25 seconds, illustrating how a transient event can occur between recorded observations"
  caption: "The distinction between simulation timesteps and recorded samples. In this illustrative example, the model updates every 0.05 seconds but observations are recorded every 0.25 seconds. Short-lived behavioural or structural events occurring between recorded samples may not be directly captured in the recording"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
synchronised_replay:
  name: "synchronised-replay.mp4"
  caption: "Demonstration of synchronised replay and time series navigation"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Single Run Analysis

The first stage of analysis in [The ShoalSim Workflow]({% link modelling/collective-behaviour/workflow.md %}) examines the behaviour observed during an individual simulation run. The aim is to establish whether collective organisation emerged, how it developed, how it was distributed across the population and how it changed over the course of the simulation.

No single measurement can fully characterise this behaviour. For example:

- A population exhibiting little overall directional agreement may comprise several internally well-organised schools travelling in different directions
- A population that appears highly organised at one point in time may subsequently fragment and reorganise

Understanding these patterns requires evidence at different spatial and temporal scales and to provide that evidence, the analysis brings together quantitative measurements, visual replay, spatial summaries and records of behavioural and structural events.

It should be noted that the results of the analysis depend on two sets of parameters:

| Parameter Set | Impact                                                                                                                                                |
| ------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| Simulation    | Determine the conditions under which behaviour emerges, including the initial configuration, boundary conditions, random seed and simulation timestep |
| Analysis      | Determine how the behaviour captured in a run recording is characterised, including thresholds and persistence times                                  |

## Run Recordings

The starting point for the analysis is a run recording, a JSON file generated during the simulation and containing both the simulation configuration and a record of the evolving state of the population (see [The ShoalSim Workflow]({% link modelling/collective-behaviour/workflow.md %})). 

In addition to the simulation settings, the recording identifies the recording schema and model versions, the range of simulation steps covered, the interval at which samples were recorded and whether recording was interrupted. The principal section contains a series of observations of the population at successive recorded steps, including the position and heading of every fish.

The same recording can be analysed using different analytical parameters without repeating the simulation.

## Changing Behaviour Over Time

At each recorded sample, the six metrics described in [Measuring Collective Organisation]({% link modelling/collective-behaviour/measuring-organisation.md %}) are calculated for the population as a whole:

- Polarisation
- Rotational order
- Mean nearest-neighbour distance
- Radius of gyration
- Mean speed
- The number of close-encounter pairs

Plotting these measurements against simulation time reveals how collective behaviour emerges, persists and breaks down.

Changes in polarisation and rotational order can be examined alongside changes in spacing and spatial spread, helping to establish whether changes in collective movement are accompanied by changes in the physical organisation of the population.

{% include fullwidth-image.html assets=page.assets img=page.population_polarisation_rotation_chart %}

An equivalent analysis is performed for group structure, covering the number of groups and isolated fish, the percentage of the population belonging to groups, the mean group size and the size of the largest group and, together, these measurements describe different aspects of aggregation. A gradual increase in the proportion of fish belonging to groups, for example, may reflect the formation of several small aggregations or the development of a single increasingly dominant group, so examining these measurements together helps distinguish between the two possibilities.

## Examining Individual Observations

The relationship between a quantitative measurement and the behaviour it describes can be investigated through _replay_. Both the replay and the time series refer to the same recorded samples, allowing a feature of the time series to be examined alongside the spatial arrangement and movement of the fish at the corresponding point in simulated time.

{% include fullwidth-movie.html assets=page.movies img=page.synchronised_replay %}

Group outlines and persistent group identifiers reveal the composition and identity of groups. However, the geometry of an outline alone may obscure some aspects of their structure. Direct links between neighbouring fish can reveal, for instance, a narrow connection through which two otherwise distinct aggregations are identified as a single group. Recent individual trajectories provide further context, whilst group centres and mean-heading arrows describe the location and directional agreement of groups.

{% include fullwidth-image.html assets=page.assets img=page.group_detail %}

The replay is complemented by a quantitative description of each identified group at the selected sample, encompassing its membership size, behavioural measurements, geometry, collective movement and spatial relationships with other groups. Centre-based measurements are calculated relative to the group's own centre and pairwise measurements consider fish within the group.

A group's direction of travel is estimated from the movement of members retained between successive samples. This provides a different perspective from the mean heading, which describes the prevailing orientation of the fish belonging to the group at the selected sample, and polarisation, which describes the degree of directional agreement between them. Considered together, these measurements help distinguish the orientation of individuals from the actual displacement of the group.

The principles underlying these observations are described in [Identifying and Tracking Groups]({% link modelling/collective-behaviour/group-identity.md %}) and [Group Dynamics]({% link modelling/collective-behaviour/group-dynamics.md %}).

## Organisation at Different Scales

Collective organisation can exist at several scales simultaneously so while a whole-population measurement characterises the population as a single entity, including any isolated individuals, it may conceal patterns of organisation within its constituent groups.

One way to investigate this distinction is to compare whole-population measurements with aggregated group measurements. Where an average of group measurements is meaningful, two different approaches are used:

| Aggregation              | Interpretation                                                                                                        |
| ------------------------ | --------------------------------------------------------------------------------------------------------------------- |
| Group-weighted mean      | Gives equal weight to each group, irrespective of its size, describing collective organisation averaged across groups |
| Individual-weighted mean | Weights each group measurement by its membership, giving greater influence to groups containing more fish             |

Both means are calculated from groups of two or more fish for which the measurement is available and neither is necessarily equivalent to the corresponding measurement calculated for the population as a whole. A small number of highly polarised groups moving in different directions, for example, may have high group-weighted and individual-weighted means whilst exhibiting low whole-population polarisation.

Plotting rotational order versus polarisation for individual groups and the population as a whole, with group markers scaled according to membership size, provides a picture of how collective organisation is distributed across the population. High polarisation and low rotational order indicate strong directional agreement with little rotational alignment, whereas high rotational order and relatively low polarisation are consistent with milling. Differences between the positions of groups and that of the whole population may reveal that an aggregate measurement conceals several distinct patterns of behaviour.

{% include fullwidth-image.html assets=page.assets img=page.group_polarisation_rotation_chart %}

## Occupancy and Density

Whilst replay reveals where fish are located at individual samples, it is also useful to investigate how the population uses the simulation arena over an extended period. The analysis generates two spatial maps, each constructed by dividing the arena into a grid of equal-area cells and providing different perspectives on this behaviour:

| Measurement  | Description                                                                                                   |
| ------------ | ------------------------------------------------------------------------------------------------------------- |
| Occupancy    | The percentage of the analysis time window during which a cell contained at least one fish                    |
| Mean density | The time-weighted mean number of fish in a cell divided by its area, expressed in fish per square body length |

A region occupied by solitary fish for much of the interval under analysis may exhibit high occupancy but relatively low mean density, whilst a region occupied briefly by a large aggregation may exhibit greater mean density despite being occupied for a smaller proportion of the interval.

{% include fullwidth-image.html assets=page.assets img=page.occupation_density_chart %}

If required, the analysis can be constrained to specific intervals to allow the spatial behaviour associated with different stages in the development of collective organisation to be investigated.

## Event Timeline

The structural events identified through group tracking (see [Identifying and Tracking Groups]({% link modelling/collective-behaviour/group-identity.md %})) provide a record of changes in the organisation of the population through the simulation.

In addition to these structural changes, the analysis identifies the establishment and loss of rotational order within individual groups. These behavioural events are detected using configurable thresholds and persistence times, allowing sustained rotational behaviour to be distinguished from short-term fluctuations in the measurements.

Bringing structural and behavioural events together in an event timeline helps identify periods of particular interest. A reduction in the number of groups might coincide with one or more mergers, for example, whilst an increase in rotational order might accompany the establishment of milling within a particular group:

| Time (s) | Step | Event Type                   | Event description                                |
| -------- | ---- | ---------------------------- | ------------------------------------------------ |
| 13.5     | 270  | Group formation              | G40 : 2 fish : Confirmed                         |
| 13.5     | 270  | Group split                  | G3 → G3, G40 : 31 fish : Confirmed               |
| 13.5     | 270  | Individual transfer          | G3 → G40 : 2 fish, 2 persisted : Confirmed       |
| 13.5     | 270  | Rotational Order Established | G1 · Confirmed at 15.5 s (step 310)              |
| 14       | 280  | Individual arrival           | Ungrouped → G3 : 1 fish, 1 persisted : Confirmed |
| 14.5     | 290  | Group formation              | G41 : 3 fish : Confirmed                         |
| 14.5     | 290  | Group formation              | G42 : 2 fish : Confirmed                         |
| 14.5     | 290  | Group split                  | G4 → G4, G41, G42 : 13 fish : Confirmed          |
| 14.5     | 290  | Individual transfer          | G4 → G41 : 3 fish, 3 persisted : Confirmed       |

These events are inferred from the observations present in the run recording and, depending on the sampling resolution, short-lived changes may occur between recorded observations without being detected. Similarly, a recording that ends shortly after an observed change may not provide enough evidence to establish persistence of an identified event.

{% include fullwidth-image.html assets=page.assets img=page.timesteps_vs_samples %}

As a result, the recording interval places a limit on the resolution of both structural and behavioural analysis.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
