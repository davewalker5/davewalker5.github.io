---
layout: default
title: Collective Behaviour
breadcrumb: Collective Behaviour
description: Exploring how collective animal behaviour emerges from individual interactions through computational simulation, behavioural analysis, comparative experiments and the interpretation of quantitative evidence
permalink: /modelling/collective-behaviour/
assets: "/images/modelling/shoaling/"
movies: "/movies/modelling/shoaling/"
shoal_sim:
  name: "shoal-sim.mp4"
  caption: "The emergence of collective behaviour in ShoalSim. Starting from a dispersed population, individuals form small groups that progressively merge into larger, more cohesive aggregations, ultimately forming a single shoal. This behaviour emerges entirely from local interactions between individuals, without central coordination. Coloured boundaries and group identifiers, added during analysis, allow the development of individual groups to be followed over time"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
behavioural_patterns:
  - name: "shoaling.png"
    alt: "Shoaling — individuals form cohesive social groups without necessarily adopting a common direction of movement"
    caption: "Shoaling — individuals form cohesive social groups without necessarily adopting a common direction of movement"
    credit: "David Walker, Field Notes Journal"
    license: "CC BY 4.0"
    license_link: "https://creativecommons.org/licenses/by/4.0"
  - name: "schooling.png"
    alt: "Schooling — individuals exhibit both spatial cohesion and directional alignment, producing coordinated collective movement"
    caption: "Schooling — individuals exhibit both spatial cohesion and directional alignment, producing coordinated collective movement"
    credit: "David Walker, Field Notes Journal"
    license: "CC BY 4.0"
    license_link: "https://creativecommons.org/licenses/by/4.0"
  - name: "milling.png"
    alt: "Milling — individuals exhibit coordinated rotational movement around a common centre, maintaining group cohesion without necessarily travelling in a common direction"
    caption: "Milling — individuals exhibit coordinated rotational movement around a common centre, maintaining group cohesion without necessarily travelling in a common direction"
    credit: "David Walker, Field Notes Journal"
    license: "CC BY 4.0"
    license_link: "https://creativecommons.org/licenses/by/4.0"
observed_and_measured:
  - name: "observed-behaviour.png"
    alt: "Observed behaviour as two groups approach the point of merging"
    caption: "Observed behaviour as two groups approach the point of merging"
    credit: "David Walker, Field Notes Journal"
    license: "CC BY 4.0"
    license_link: "https://creativecommons.org/licenses/by/4.0"
  - name: "measured-behaviour.png"
    alt: "Corresponding quantitative analysis at the same point in the simulation"
    caption: "Corresponding quantitative analysis at the same point in the simulation"
    credit: "David Walker, Field Notes Journal"
    license: "CC BY 4.0"
    license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Exploring Collective Behaviour

Watch a school of fish moving through the water and it is difficult not to be struck by the apparent coordination of its members. Individuals change direction, adjust their speed and respond to their neighbours, sometimes producing the impression that the entire group is moving as a single organism:

- How does such coordination emerge?
- What influences the formation, stability and movement of a group?
- How can we move beyond simply watching these behaviours to understanding them?

These questions provide the motivation for this investigation and for the development of _ShoalSim_, a computational modelling and analysis environment designed to explore the emergence of collective behaviour through interactions between simulated fish.

The model is a simplified abstraction of collective animal behaviour and is not an attempt to reproduce the full complexity of fish biology, sensory systems or decision-making. An experiment may demonstrate that a particular combination of rules is sufficient to produce a particular pattern of simulated collective behaviour but it doesn't establish that real fish employ those same rules.

Nevertheless, the application provides a means of investigating the following question:

> How does the behaviour of a group emerge from the rules governing its individual members, and how can that behaviour be systematically investigated and understood?

## Emergent Collective Behaviour

One of the fascinating characteristics of collective animal behaviour is that the behaviour of a group may not be explicitly prescribed. An individual fish may respond to the proximity, position and movement of its neighbours with each of those neighbours making similar adjustments, responding in turn to the movements of other individuals. Through these continuing interactions, patterns of behaviour can emerge at the level of the group.

{% include fullwidth-movie.html assets=page.movies img=page.shoal_sim %}

This is an example of _emergence_ — the appearance of properties or patterns at the level of a system arising from interactions between its constituent parts. With this in mind, the _ShoalSim_ model defines how individuals behave and interact but does not define the behaviour that the group as a whole should exhibit. The resulting collective behaviour is something to be observed and investigated.

## Forms of Collective Organisation

Although the terms _shoaling_ and _schooling_ are sometimes used interchangeably, they describe related but distinct forms of collective behaviour.

- A _shoal_ is a group of fish that associate with one another for social reasons
- A _school_ is a more coordinated form of shoal in which individuals swim together with a degree of synchronisation and alignment
- _Milling_ is a form of collective behaviour in which individuals swim in a coordinated circular pattern around a common centre, maintaining group cohesion without travelling in a common direction

These forms of organisation are not mutually exclusive categories - schooling and milling both involve cohesive groups of fish but differ in the nature of their coordinated movement, with schooling characterised by directional alignment and milling by rotational order.

{% assign assets_path = site.assets_url | append: page.assets %}
{% include image-block.html images=page.behavioural_patterns assets=assets_path %}

Among the questions that _ShoalSim_ provides an opportunity to explore are:

- Under what conditions do individuals form cohesive groups?
- What influences the degree of alignment between individuals?
- How stable are the resulting groups?
- Under what circumstances might groups fragment or subsequently come together?
- How does changing the behaviour of individuals influence the behaviour of the group?
- To what extent are the outcomes consistent across repeated simulations?

## Analysis and Interpretation

Watching collective behaviour emerge is fascinating but visual observation alone has its limitations. For instance, one group may appear more cohesive than another, its movement may seem more coordinated, or a particular configuration may appear to produce more stable behaviour. Observing the behaviour emerge may prompt interesting questions but, on its own, it doesn't provide the quantitative evidence needed to characterise that behaviour, compare it with other observations or investigate the factors that may have contributed to its emergence.

{% assign assets_path = site.assets_url | append: page.assets %}
{% include image-block.html images=page.observed_and_measured assets=assets_path %}

To help with this, _ShoalSim_ includes the ability to record, measure, compare and provisionally interpret the behaviour:

| Stage                     | Responsibility                                                                                                | Output                              |
| ------------------------- | ------------------------------------------------------------------------------------------------------------- | ----------------------------------- |
| Simulation                | Generate and record the behaviour of individuals and groups                                                   | Recorded behaviour                  |
| Run Analysis              | Examine the behaviour exhibited during an individual simulation run                                           | Measurements and behavioural events |
| Experiment Analysis       | Compare and consolidate the results of multiple simulation runs                                               | Comparative quantitative evidence   |
| Experiment Interpretation | Synthesise the analytical results and identify patterns, findings and opportunities for further investigation | Synthesised findings                |

Each stage builds upon the information produced by the preceding stage, progressively transforming a potentially substantial volume of simulation data into a more manageable body of evidence.

It should be noted that the interpretation is not intended to replace examination of the original behaviour and recorded simulations should be revisited to investigate particular events, examine unexpected results and assess whether the quantitative findings are consistent with the actual behaviour.

## Investigating Collective Behaviour

Simulations provide an opportunity to investigate collective behaviour under controlled conditions, exploring the relationship between the behaviour of individuals and the patterns of behaviour that emerge at the level of the group. An investigation might begin with a question such as this:

> What happens to the collective behaviour of a group when the way in which its individual members respond to their neighbours is changed?

Answering that question involves more than observing two simulations and deciding which looks more convincing! It requires a systematic approach to running the simulations:

- Establishing a baseline against which subsequent observations can be compared
- Deciding on the simulation parameters that govern the experimental conditions
- Conducting repeated simulations to account for variability in the outcomes of the model
- Recording the resulting behaviour and examining appropriate quantitative measurements
- Identifying consistent patterns, differences and unexpected outcomes
- Interpreting the evidence and considering its implications

_ShoalSim_ has been developed to support this approach, providing an integrated environment in which behaviour can be generated, recorded, measured, compared and provisionally interpreted.

The findings of an experiment may challenge existing assumptions, expose limitations in the model or suggest alternative explanations that warrant further investigation. The process is therefore iterative, with the findings of one experiment informing the questions and design of the next.

## Interactive ShoalSim Explorer

The collective behaviour described here can also be explored interactively in a web browser using the _ShoalSim Explorer_.

A good place to begin is with the default simulation settings - click _Play_ and watch how an initially dispersed population begins to organise itself. Then try changing the orientation radius whilst keeping the other parameters unchanged. How does this influence the formation of groups, the degree of directional alignment and the emergence of rotational behaviour?

Simulation settings can be saved and loaded as presets, allowing interesting configurations to be revisited and shared.

The explorer is intended to support interactive exploration and the development of an intuitive understanding of collective behaviour. The full _ShoalSim_ desktop application includes simulation recording, detailed behavioural analysis, comparative experiments and automated interpretation.

<p class="feature-invite-action">
<a href="/modelling/collective-behaviour/explorer/">Launch the ShoalSim Explorer</a>
</p>

## Contents

> _ⓘ Note — Under Construction_
>
> This section is being published progressively. The chapters currently available describe the scientific foundations, computational model, quantitative measurement of collective behaviour and the analytical workflow, including run-level and experiment-level analysis and interpretation.
>
> Further chapters exploring an initial baseline experiment are currently in preparation.
{: .note}

The following pages document an ongoing investigation, progressing from the biological principles of collective behaviour through the computational model, the analysis of simulated behaviour and the design, findings and interpretation of successive experiments.

<table class="data-table">
    <thead>
        <tr>
            <th>Chapter</th>
            <th>Title</th>
            <th>Description</th>
        </tr>
    </thead>
    <tbody>
        {% for chapter in site.data.collective_behaviour.chapters %}
            <tr>
                <td>{{ forloop.index }}</td>
                <td><a href="{{ chapter.url }}">{{ chapter.title }}</a></td>
                <td>{{ chapter.description }}</td>
            </tr>
        {% endfor %}
    </tbody>
</table>

## Scientific Foundations and References

_ShoalSim_ draws on published scientific research into collective animal behaviour, with particular emphasis on the mechanisms underlying shoaling, schooling, milling and collective responses to predators.

The development of the simulation's behavioural rules, its quantitative measurements and its analytical methods has been informed by the publications and reference materials listed below. These provide a scientific foundation for the project and offer a starting point for readers interested in exploring the biological and theoretical principles in greater depth.

### Collective Behaviour and Quantitative Analysis

These references provide the theoretical and empirical foundations for modelling interactions between individuals, understanding emergent collective states and quantifying the resulting spatial and behavioural organisation of groups.

1. Couzin, I. D., Krause, J., James, R., Ruxton, G. D. & Franks, N. R. (2002). _Collective memory and spatial sorting in animal groups._ Journal of Theoretical Biology, 218(1), 1–11. [https://doi.org/10.1006/jtbi.2002.3065](https://doi.org/10.1006/jtbi.2002.3065)
2. Tunstrøm, K., Katz, Y., Ioannou, C. C., Huepe, C., Lutz, M. J. & Couzin, I. D. (2013). _Collective states, multistability and transitional behavior in schooling fish._ PLOS Computational Biology, 9(2), e1002915. [https://doi.org/10.1371/journal.pcbi.1002915](https://doi.org/10.1371/journal.pcbi.1002915)
3. Lopez, U., Gautrais, J., Couzin, I. D. & Theraulaz, G. (2012). _From behavioural analyses to models of collective motion in fish schools._ Interface Focus, 2(6), 693–707. [https://doi.org/10.1098/rsfs.2012.0033](https://doi.org/10.1098/rsfs.2012.0033)
4. Xue, T., Li, X., Lin, G., Escobedo, R., Han, Z., Chen, X. et al. (2023). _Tuning social interactions' strength drives collective response to light intensity in schooling fish._ PLOS Computational Biology, 19(11), e1011636. [https://doi.org/10.1371/journal.pcbi.1011636](https://doi.org/10.1371/journal.pcbi.1011636)
5. International Union of Pure and Applied Chemistry (IUPAC). _Radius of gyration._ Compendium of Chemical Terminology (the Gold Book). [https://doi.org/10.1351/goldbook.R05121](https://doi.org/10.1351/goldbook.R05121)

### Predator Avoidance and Collective Response

These references explore how individual responses to perceived threats can give rise to coordinated collective behaviour, including predator evasion and the propagation of escape responses through groups of fish.

6. Vabø, R. & Nøttestad, L. (1997). An individual based model of fish school reactions: predicting antipredator behaviour as observed in nature. *Fisheries Oceanography*, _6_(3), 155–171. [https://doi.org/10.1046/j.1365-2419.1997.00037.x](https://doi.org/10.1046/j.1365-2419.1997.00037.x), [https://www.researchgate.net/publication/227815062_An_individual_based_model_of_fish_school_reactions_Predicting_antipredator_behaviour_as_observed_in_nature](https://www.researchgate.net/publication/227815062_An_individual_based_model_of_fish_school_reactions_Predicting_antipredator_behaviour_as_observed_in_nature)
7. Zheng, M., Kashimori, Y., Hoshino, O., Fujita, K. & Kambara, T. (2005). Behavior pattern (innate action) of individuals in fish schools generating efficient collective evasion from predation. *Journal of Theoretical Biology*, _235_(2), 153–167. [https://doi.org/10.1016/j.jtbi.2004.12.025](https://doi.org/10.1016/j.jtbi.2004.12.025), [https://pubmed.ncbi.nlm.nih.gov/15862586/](https://pubmed.ncbi.nlm.nih.gov/15862586/)
8. Herbert-Read, J. E., Buhl, J., Hu, F., Ward, A. J. W. & Sumpter, D. J. T. (2015). Initiation and spread of escape waves within animal groups. *Royal Society Open Science*, _2_, 140355. [https://doi.org/10.1098/rsos.140355](https://doi.org/10.1098/rsos.140355), [https://pmc.ncbi.nlm.nih.gov/articles/PMC4448869/](https://pmc.ncbi.nlm.nih.gov/articles/PMC4448869/)
9.  Pertzelan, A., Ariel, G. & Kiflawi, M. (2023). Schooling of light reflecting fish. *PLOS ONE*, _18_(7), e0289026. [https://doi.org/10.1371/journal.pone.0289026](https://doi.org/10.1371/journal.pone.0289026)

{% include shoalsim-invitation.html %}
