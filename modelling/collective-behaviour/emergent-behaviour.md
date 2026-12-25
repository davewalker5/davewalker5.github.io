---
layout: default
title: Emergent Collective Behaviour
breadcrumb: Emergent Collective Behaviour
description: How local interactions can give rise to collective organisation without central control
series: collective_behaviour_foundations
chapter: 2
---

# Emergent Collective Behaviour

A school of fish can turn, divide and come together again without any obvious leader coordinating their movements. So how can a population of independently moving animals produce such coordinated behaviour?

One way to investigate this question is to build a model of the individuals rather than a model of the school. In such a model, each simulated fish is an _agent_, with a position and direction of movement, that responds to other nearby fish. The collective behaviour is the outcome of those local interactions, not an instruction given to the population.

## Historical Background

The computational modelling of collective animal behaviour has a long history. Aoki (1982) <sup>[1]</sup> developed an early simulation of fish schooling based on interactions between neighbouring individuals, demonstrating how individual behavioural responses could contribute to the formation and maintenance of schools. Reynolds (1987) <sup>[2]</sup> subsequently introduced the influential *Boids* model, which simulated collective movement using three principal behavioural mechanisms:

| Mechanism   | Description                                              |
| ----------- | -------------------------------------------------------- |
| Repulsion   | Avoiding excessive proximity to neighbouring individuals |
| Orientation | Adjusting direction to match neighbouring individuals    |
| Attraction  | Moving towards neighbouring individuals                  |

Although originally developed in the context of computer graphics and animation, the approach illustrated how apparently complex collective movement could arise without centralised control.

Couzin et al. (2002) <sup>[3]</sup> developed a biologically motivated model in which individual animals respond differently to neighbours depending on their distance and relative position. Their model demonstrated the emergence of several forms of collective organisation, including disordered aggregation, rotational movement and highly polarised collective motion and considered a three-dimensional environment.

## Emergent States

Noting that a _cohesive_ group is not necessarily an _aligned_ group and that several locally coordinated groups may coexist without coherent population-wide movement, a number of emergent states are possible:

| Organisation         | Description                                          |
| -------------------- | ---------------------------------------------------- |
| Dispersed population | Fish remain relatively isolated or associate briefly |
| Disordered shoaling  | Fish aggregate without strong directional agreement  |
| Schooling            | Fish move together with strong directional alignment |
| Milling              | Fish exhibit coordinated rotation around a centre    |

Further, collective organisation is not necessarily stable and groups may form, grow, fragment, merge or dissolve, and undergo transitions between different forms of collective behaviour:

| Process                   | Description                                               |
| ------------------------- | --------------------------------------------------------- |
| Fragmentation and merging | Groups divide or combine                                  |
| Transitions               | Collective organisation changes from one state to another |

As a result, understanding collective behaviour needs an understanding of both the forms of organisation that emerge _and_ how that organisation develops and changes over time.

## References

1. Aoki, I. (1982). [A simulation study on the schooling mechanism in fish](https://doi.org/10.2331/suisan.48.1081)
2. Reynolds, C. W. (1987). [Flocks, herds and schools: A distributed behavioral model](https://doi.org/10.1145/37401.37406)
3. Couzin et al. (2002). [Collective memory and spatial sorting in animal groups](https://doi.org/10.1006/jtbi.2002.3065)

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
