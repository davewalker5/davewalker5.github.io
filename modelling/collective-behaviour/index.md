---
layout: default
title: Collective Behaviour
breadcrumb: Collective Behaviour
description: Exploring how collective animal behaviour emerges from individual interactions through computational simulation, behavioural analysis, comparative experiments and the interpretation of quantitative evidence
permalink: /modelling/collective-behaviour/
assets: "/images/modelling/collective-behaviour/"
movies: "/movies/modelling/shoaling/"
shoal_sim:
  name: "shoal-sim.mp4"
  caption: "The emergence of collective behaviour in ShoalSim. Starting from a dispersed population, individuals form small groups that progressively merge into larger, more cohesive aggregations, ultimately forming a single shoal. This behaviour emerges entirely from local interactions between individuals, without central coordination. Coloured boundaries and group identifiers, added during analysis, allow the development of individual groups to be followed over time"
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

The model is a simplified abstraction of collective animal behaviour rather than an attempt to reproduce the full complexity of fish biology, sensory systems or decision-making.

Nevertheless, the application provides a means of investigating the following question:

> How does the behaviour of a group emerge from the rules governing its individual members, and how can that behaviour be systematically investigated and understood?

{% include fullwidth-movie.html assets=page.movies img=page.shoal_sim %}

The _ShoalSim_ model defines how individuals behave and interact but does not prescribe the behaviour of the group as a whole. The resulting collective behaviour is something to be observed and investigated.

## Interactive ShoalSim Explorer

The collective behaviour described here can also be explored interactively in a web browser using the _ShoalSim Explorer_.

A good place to begin is with the default simulation settings - click _Play_ and watch how an initially dispersed population begins to organise itself. Then try changing the orientation radius whilst keeping the other parameters unchanged. How does this influence the formation of groups, the degree of directional alignment and the emergence of rotational behaviour?

Simulation settings can be saved and loaded as presets, allowing interesting configurations to be revisited and shared.

The explorer is intended to support interactive exploration and the development of an intuitive understanding of collective behaviour. The full _ShoalSim_ desktop application includes simulation recording, detailed behavioural analysis, comparative experiments and automated interpretation.

<p class="feature-invite-action">
<a href="/modelling/collective-behaviour/explorer/">Launch the ShoalSim Explorer</a>
</p>

## Foundations of Collective Behaviour

Introducing the principles of collective behaviour, the mathematical model and the methods used to characterise emergent organisation.

<table class="data-table">
    <thead>
        <tr>
            <th>Chapter</th>
            <th>Title</th>
            <th>Description</th>
        </tr>
    </thead>
    <tbody>
        {% for chapter in site.data.collective_behaviour_foundations.chapters %}
            <tr>
                <td>{{ forloop.index }}</td>
                <td><a href="{{ chapter.url }}">{{ chapter.title }}</a></td>
                <td>{{ chapter.description }}</td>
            </tr>
        {% endfor %}
    </tbody>
</table>

## The ShoalSim Analytical Framework

Describing how recorded simulation data are progressively transformed into quantitative evidence, comparative findings and opportunities for further investigation.

<table class="data-table">
    <thead>
        <tr>
            <th>Chapter</th>
            <th>Title</th>
            <th>Description</th>
        </tr>
    </thead>
    <tbody>
        {% for chapter in site.data.collective_behaviour_framework.chapters %}
            <tr>
                <td>{{ forloop.index }}</td>
                <td><a href="{{ chapter.url }}">{{ chapter.title }}</a></td>
                <td>{{ chapter.description }}</td>
            </tr>
        {% endfor %}
    </tbody>
</table>

## Investigating Collective Behaviour

Applying the model and analytical framework to systematic experiments, examining the resulting behaviour and interpreting the evidence.

<table class="data-table">
    <thead>
        <tr>
            <th>Chapter</th>
            <th>Title</th>
            <th>Description</th>
        </tr>
    </thead>
    <tbody>
        {% for chapter in site.data.collective_behaviour_investigation.chapters %}
            <tr>
                <td>{{ forloop.index }}</td>
                <td><a href="{{ chapter.url }}">{{ chapter.title }}</a></td>
                <td>{{ chapter.description }}</td>
            </tr>
        {% endfor %}
    </tbody>
</table>

# Scientific Foundations and References

_ShoalSim_ draws on published scientific research into collective animal behaviour, with particular emphasis on the mechanisms underlying shoaling, schooling, milling and collective responses to predators.

The development of the simulation's behavioural rules, its quantitative measurements and its analytical methods has been informed by the publications and reference materials listed below. These provide a scientific foundation for the project and offer a starting point for readers interested in exploring the biological and theoretical principles in greater depth.

## Collective Behaviour and Quantitative Analysis

These references provide the theoretical and empirical foundations for modelling interactions between individuals, understanding emergent collective states and quantifying the resulting spatial and behavioural organisation of groups.

1. Couzin, I. D., Krause, J., James, R., Ruxton, G. D. & Franks, N. R. (2002). _Collective memory and spatial sorting in animal groups._ Journal of Theoretical Biology, 218(1), 1–11. [https://doi.org/10.1006/jtbi.2002.3065](https://doi.org/10.1006/jtbi.2002.3065)
2. Tunstrøm, K., Katz, Y., Ioannou, C. C., Huepe, C., Lutz, M. J. & Couzin, I. D. (2013). _Collective states, multistability and transitional behavior in schooling fish._ PLOS Computational Biology, 9(2), e1002915. [https://doi.org/10.1371/journal.pcbi.1002915](https://doi.org/10.1371/journal.pcbi.1002915)
3. Lopez, U., Gautrais, J., Couzin, I. D. & Theraulaz, G. (2012). _From behavioural analyses to models of collective motion in fish schools._ Interface Focus, 2(6), 693–707. [https://doi.org/10.1098/rsfs.2012.0033](https://doi.org/10.1098/rsfs.2012.0033)
4. Xue, T., Li, X., Lin, G., Escobedo, R., Han, Z., Chen, X. et al. (2023). _Tuning social interactions' strength drives collective response to light intensity in schooling fish._ PLOS Computational Biology, 19(11), e1011636. [https://doi.org/10.1371/journal.pcbi.1011636](https://doi.org/10.1371/journal.pcbi.1011636)
5. International Union of Pure and Applied Chemistry (IUPAC). _Radius of gyration._ Compendium of Chemical Terminology (the Gold Book). [https://doi.org/10.1351/goldbook.R05121](https://doi.org/10.1351/goldbook.R05121)

## Predator Avoidance and Collective Response

These references explore how individual responses to perceived threats can give rise to coordinated collective behaviour, including predator evasion and the propagation of escape responses through groups of fish.

6. Vabø, R. & Nøttestad, L. (1997). An individual based model of fish school reactions: predicting antipredator behaviour as observed in nature. *Fisheries Oceanography*, _6_(3), 155–171. [https://doi.org/10.1046/j.1365-2419.1997.00037.x](https://doi.org/10.1046/j.1365-2419.1997.00037.x), [https://www.researchgate.net/publication/227815062_An_individual_based_model_of_fish_school_reactions_Predicting_antipredator_behaviour_as_observed_in_nature](https://www.researchgate.net/publication/227815062_An_individual_based_model_of_fish_school_reactions_Predicting_antipredator_behaviour_as_observed_in_nature)
7. Zheng, M., Kashimori, Y., Hoshino, O., Fujita, K. & Kambara, T. (2005). Behavior pattern (innate action) of individuals in fish schools generating efficient collective evasion from predation. *Journal of Theoretical Biology*, _235_(2), 153–167. [https://doi.org/10.1016/j.jtbi.2004.12.025](https://doi.org/10.1016/j.jtbi.2004.12.025), [https://pubmed.ncbi.nlm.nih.gov/15862586/](https://pubmed.ncbi.nlm.nih.gov/15862586/)
8. Herbert-Read, J. E., Buhl, J., Hu, F., Ward, A. J. W. & Sumpter, D. J. T. (2015). Initiation and spread of escape waves within animal groups. *Royal Society Open Science*, _2_, 140355. [https://doi.org/10.1098/rsos.140355](https://doi.org/10.1098/rsos.140355), [https://pmc.ncbi.nlm.nih.gov/articles/PMC4448869/](https://pmc.ncbi.nlm.nih.gov/articles/PMC4448869/)
9. Pertzelan, A., Ariel, G. & Kiflawi, M. (2023). Schooling of light reflecting fish. *PLOS ONE*, _18_(7), e0289026. [https://doi.org/10.1371/journal.pone.0289026](https://doi.org/10.1371/journal.pone.0289026)

