---
layout: default
title: The ShoalSim Workflow
breadcrumb: The ShoalSim Workflow
description: "An overview of the ShoalSim analytical workflow, illustrating how progressive data reduction transforms raw simulation recordings into quantitative evidence, experiment-level findings and concise, evidence-based interpretation"
series: collective_behaviour
chapter: 7
assets: "/images/modelling/shoaling/"
workflow:
  name: "shoalsim-workflow.svg"
  alt: "A four-stage funnel illustrating progressive data reduction through simulation, run analysis, experiment-level analysis and interpretation, with a return pathway for targeted evidence review."
  caption: "The ShoalSim workflow: progressive data reduction transforms simulation recordings into manageable experimental findings whilst retaining the underlying evidence for targeted investigation."
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# The ShoalSim Workflow

A _ShoalSim_ experiment typically comprises multiple simulation runs, each generating a substantial volume of recorded data. To make this data accessible and useful, a four-stage workflow is used that progressively transforms raw simulation recordings into a concise, evidence-based interpretation of the experiment:

{% include fullwidth-image.html assets=page.assets img=page.workflow %}

Each successive stage reduces the volume and complexity of information for examination, whilst increasing its analytical relevance. This does not mean discarding the underlying evidence, however, as the recordings, per-run data files and detailed experiment-level analysis remain available, allowing findings to be investigated at progressively finer levels of detail.

The interpretation report therefore represents both the culmination of the automated analytical workflow and the starting point for informed manual investigation.

## 1. Simulation and Recording

The simulation is run one or more times according to the experimental design, with each run producing a recording containing the simulation configuration and evolving state of the population. These recordings constitute the primary experimental data, retaining the detail necessary to replay individual runs and examine the behaviour of the simulated fish at particular points in time and providing the context within which the resulting behaviour should be interpreted.

Although rich in information, the recordings are not amenable to direct quantitative comparison or interpretation.

## 2. Run Analysis

Each run recording is analysed independently to produce an analysis workbook and companion JSON-format analysis data file. This is the first level of data reduction, transforming recorded simulation state into meaningful quantitative measures and behavioural descriptors, including:

- Spatial aggregation and group structure
- Polarisation and rotational order
- Changes in behaviour over time
- Group formation, fragmentation and other structural events
- Summary statistics and event timelines

Rather than examining the state of every individual fish at every recorded instant, the investigator can examine measurable characteristics of the developing collective behaviour.

The analytical results are conditional on the analytical parameters used, including those governing group identification and the detection of behavioural and structural events. Comparisons between runs should therefore take account of both the simulation conditions and the analytical parameters applied.

## 3. Experiment-Level Analysis

The per-run analysis data files are subsequently analysed together to produce a single experiment-level analysis, in the form of a human-readable report and companion structured JSON file. This stage moves the focus from individual simulation runs to the experiment as a whole, examining:

- Recurring behavioural patterns
- Consistency and variability between runs
- The emergence, establishment and stability of collective behaviour
- Differences in developmental trajectories
- Noteworthy events and departures from recurring patterns

This represents a further level of data reduction, consolidating multiple independent analyses into a single body of experimental evidence.

## 4. Interpretation

The final stage synthesises the structured experiment-level analysis JSON using a rule-based interpretation engine. The resulting interpretation report presents the principal findings in a concise and manageable form, highlighting recurring behaviours, significant differences between runs, noteworthy developmental histories and recommended further investigations.

The report retains references to its supporting analytical evidence and identifies specific runs and time intervals that warrant closer examination through simulation replay.

Its purpose is to guide attention towards the most informative aspects of the experiment, rather than requiring exhaustive manual examination of every analytical output.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
