---
layout: post
title: "ShoalSim - A Progressive Data Reduction Pipeline and Interpreting the Evidence"
date: 2026-12-22 00:00:01
categories: [field-notes]
tags: [shoalsim, collective-behaviour, shoaling, schooling, milling, marine-life, computational-modelling, data-analysis, experimentation, observation, curiosity, field-notes-practice]
excerpt: "Moving beyond observation and single-run analysis to investigate emergent collective behaviour through repeated experiments, progressive data reduction and the interpretation of evidence"
series: collective_behaviour
series_order: 2
assets: "/images/modelling/collective-behaviour/"
run02_assets: "/images/modelling/collective-behaviour/baseline-run-02/"
movies: "/movies/modelling/shoaling/"
workflow:
  name: "shoalsim-workflow.svg"
  alt: "A four-stage funnel illustrating progressive data reduction through simulation, run analysis, experiment-level analysis and interpretation, with a return pathway for targeted evidence review."
  caption: "The ShoalSim workflow: progressive data reduction transforms simulation recordings into manageable experimental findings whilst retaining the underlying evidence for targeted investigation."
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
baseline_02_grouped_fish_fraction:
  name: "baseline-02-grouped-fish-fraction.png"
  alt: "Time series showing the fraction of the fish population belonging to groups during baseline run 02"
  caption: "The grouped-fish fraction indicates the extent to which the population remains aggregated, irrespective of how fish are distributed between groups"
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
replay_184:
  name: "baseline-02-replay-184.png"
  alt: "Simulation replay showing the group structure at 184 seconds"
  caption: "Simulation replay showing the group structure at 184 seconds"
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

Well, it seems that the simulated fish have been keeping me rather busy since my last post!

Earlier this month I wrote about _ShoalSim_, an agent-based simulation prompted by watching the shoals and schools of fish on the reefs around Moofushi in the Maldives. At the time, much of my interest was in how collective behaviour could emerge from a relatively simple set of rules governing individual fish, and how that behaviour might be measured. I had begun to explore a limitation of the analysis, though — measurements relating to the population as a whole can conceal some rather interesting behaviour occurring within it.

The intervening weeks have taken the project in a slightly different direction, from building a simulation and its associated analysis facilities to developing a methodology for conducting and interpreting experiments. Having now completed a first experiment, I thought it worth reflecting on where the project has got to.

## A Population of Groups

One of the things touched upon in the previous post was the possibility that a population of fish might organise itself into several groups, each exhibiting a different form of collective behaviour.

Consider two groups of fish, each of which is milling — the individuals circulating around the centre of their respective group. Both may exhibit a high degree of rotational organisation and yet, if we measure rotational order across the population as a whole, we may obtain a very low value. The individuals are circulating around two different centres, not a common one.

This has prompted quite a bit of development work. The analysis can now identify groups based on spatial connectivity, track their identities through the course of a simulation, examine the behaviour of individual groups and identify changes in their membership and structure.

{% include fullwidth-image.html assets=page.assets img=page.group_detail %}

As a consequence, polarisation and rotational order can now be examined from three perspectives:

| Perspective         | What it describes                                                                           |
| ------------------- | ------------------------------------------------------------------------------------------- |
| Whole population    | Collective organisation measured across all the fish                                        |
| Group-weighted      | Collective organisation within groups, giving each contributing group equal weight          |
| Individual-weighted | Collective organisation within groups, giving greater weight to groups containing more fish |

The interesting thing is that the three perspectives can tell rather different stories and there's also a temporal aspect to all of this. The mean value of a measurement over the course of a simulation may tell us something about the prevailing behaviour but very little about how that behaviour developed, whether it was interrupted or whether it subsequently recovered.

## Experiments

A single simulation can illustrate a particular form of collective behaviour but, given the stochastic element of the model, it doesn't tell us how representative that behaviour is. If a particular configuration results in the fish forming a single large shoal, for instance, would the same thing happen if we were to start with a different random distribution of the fish?

To investigate that question we need to run the simulation repeatedly under the same conditions and examine the extent to which the resulting behaviour is consistent and identify wich features recur across the runs and which are more dependent on the particular course of events in an individual run.

There's a practical problem here, though! A five-minute simulated run involving 100 fish, with an observation recorded every half-second, produces around 60,000 individual fish-state observations. Conduct five such runs and there's a considerable amount of data to examine before we even begin changing the simulation parameters.

This brings me to another very important aspect of the project — _data reduction_.

## Making Sense of the Data

The objective here isn't to discard data but to progressively transform it into something more manageable, retaining the original recordings so that interesting findings can subsequently be investigated, and with this in mind the application implements a four-stage workflow:

{% include fullwidth-image.html assets=page.assets img=page.workflow %}

The simulation and recording is the starting point, generating the run recording that is the input for single-run analysis, that calculates quantitative measurements, statistics and a record of behavioural and structural events. Experiment-level analysis compares results across runs, identifying recurring patterns and differences in the development of collective behaviour. Finally, the interpretation step creates a summary of the principal findings, the supporting evidence and questions that warrant further investigation.

Interpretation uses a set of deterministic rules to examine the results of the experiment-level analysis. It can, for instance, identify runs in which collective behaviour develops differently despite very similar mean values of a particular measurement, or draw attention to the timing of changes in group structure associated with changes in behavioural order.

The intention isn't that the interpretation report should say _why_ something happened but, rather, that it should help identify _what_ happened and where to look in the original recordings to investigate it further.

## The Baseline Experiment

The first application of that workflow has been to establish a baseline against which the results of subsequent experiments can be compared

The chosen configuration favours milling behaviour and five runs have been conducted, each involving 100 fish and lasting 300 seconds of simulated time. The simulation parameters were identical across the runs with the exception of the random seed. The first 120 seconds of each run were treated as a settling period, though the behaviour was also analysed over the full duration of the recording.

In all five runs the fish were very quick to aggregate, but the appearance of a dominant group and the establishment of rotational organisation within groups took rather more variable amounts of time:

| Behaviour                                       | Runs in which it became established | Range of establishment times |
| ----------------------------------------------- | ----------------------------------: | ---------------------------: |
| At least 90% of the fish belonging to groups    |                          5 out of 5 |                    2.5–3.5 s |
| At least 50% of the fish belonging to one group |                          5 out of 5 |                     11–243 s |
| Group-weighted rotational order                 |                          5 out of 5 |                      14–96 s |

These establishment times refer to sustained behaviour under the respective analysis criteria, rather than to the first occasion on which a measurement happened to cross a threshold.

The disparity between the timing of aggregation and the development of a dominant group in one particular run (number 02) was striking enough for the interpretation report to recommend further investigation.

## What Happened in Run 02?

In that run, aggregation became established at 3.5 seconds but it wasn't until 243 seconds that a group containing at least half the population became established. That's a gap of almost four minutes of simulated time despite the overwhelming majority of the fish belonging to groups very early in the run.

{% include fullwidth-image.html assets=page.assets img=page.baseline_02_grouped_fish_fraction %}
{% include fullwidth-image.html assets=page.assets img=page.baseline_02_largest_group_size %}

Revisiting the recording reveals why those two measures tell such different stories. The fish come together very quickly but form several distinct groups, three of which can still be identified at 184 seconds, well beyond the two minutes allocated as the settling period.

{% include fullwidth-image.html assets=page.run02_assets img=page.replay_184 %}

At 250 seconds, two of the remaining groups merge, forming a group of 75 fish. The groups that merged had been rotating in opposite directions about their respective centres and immediately following the merger the rotational order of the resulting group was very low. Over the next few seconds it recovered and by 260 seconds both remaining groups were milling clockwise, each around its own centre.

{% include fullwidth-image.html assets=page.run02_assets img=page.replay_260 %}
{% include fullwidth-image.html assets=page.run02_assets img=page.group_behaviour_260 %}

What's particularly interesting about that last chart is the position of the outlined diamond, representing the population as a whole. Both groups exhibit considerable rotational order but the population as a whole has almost none.

The hypothetical example described earlier in this post has actually arisen in the course of a simulation!

It illustrates rather nicely the distinction between the degree to which the fish are aggregated, the distribution of those fish between groups and the nature of the collective organisation within them. Much of that interesting behaviour might have been missed had the analysis been confined to the population as a whole.

The interpretation report identified the disparity in the timing of aggregation and dominance, but returning to the recording revealed the spatial organisation and movements of the fish that lay behind the measurements. To me, that's a rather satisfying demonstration of what the workflow has been developed to do.

## Exploring Collective Behaviour

Alongside the software development I've been documenting the work in a new section of Field Notes, [Exploring Collective Behaviour](/modelling/collective-behaviour/). The intention is to provide an account of the investigation, from the biological and mathematical ideas that underpin the model through to the analysis and interpretation of the experiments.

That section also includes a browser-based version of the simulator, the [Interactive ShoalSim Explorer](/modelling/collective-behaviour/explorer/), for anyone who fancies spending a little time watching their own simulated fish. A good starting point is to change the radius of the orientation zone whilst leaving the other settings unchanged and see what happens to the behaviour that emerges. Be warned, though — it can be quite addictive!

While the full desktop application provides the recording and detailed analytical facilities described here, the explorer is intended to encourage experimentation and help develop an intuitive understanding of the model.

## Reflections

It's worth reiterating that these experiments tell us about the behaviour of a simplified mathematical model rather than directly establishing how real fish behave yet, even given that caveat, the richness and variability of the behaviour that can emerge from a relatively small number of rules is fascinating.

Thinking back to the source of all of this, it's quite amusing that a holiday spent watching fish on the reefs of the Maldives has brought me back to mathematical modelling and the design and analysis of computational experiments.

One question has led to another, and in the process the questions themselves have changed. Having started by asking whether it's possible for collective behaviour to emerge from local interactions between individuals, I'm now interested in how the characteristics of that collective behaviour can be investigated systematically, at different spatial scales and over time.

And, of course, every experiment seems to generate yet more questions!

Probably something to pick up again after Christmas ... unless I get bored on the plane tomorrow 🤣

{% include shoalsim-invitation.html %}
