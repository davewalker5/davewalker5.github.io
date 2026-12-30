---
layout: default
title: Introduction to Collective Behaviour
breadcrumb: Introduction to Collective Behaviour
description: Introducing the forms of collective organisation and the principles of investigating emergent behaviour through computational modelling
series: collective_behaviour_foundations
chapter: 1
assets: "/images/modelling/collective-behaviour/"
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

# Introduction to Collective Behaviour

Watch a school of fish moving through the water and it is difficult not to be struck by the apparent coordination of its members. Individuals change direction, adjust their speed and respond to their neighbours, sometimes producing the impression that the entire group is moving as a single organism.

One of the fascinating characteristics of collective animal behaviour is that the behaviour of a group may not be explicitly prescribed. An individual fish may respond to the proximity, position and movement of its neighbours with each of those neighbours making similar adjustments, responding in turn to the movements of other individuals. Through these continuing interactions, patterns of behaviour can emerge at the level of the group.

This is an example of _emergence_ — the appearance of properties or patterns at the level of a system arising from interactions between its constituent parts. Exploring how such patterns emerge provides the motivation for this investigation and for the development of _ShoalSim_, a computational modelling and analysis environment designed to explore the emergence of collective behaviour through interactions between simulated fish.

The model is a simplified abstraction of collective animal behaviour and is not an attempt to reproduce the full complexity of fish biology, sensory systems or decision-making. An experiment may demonstrate that a particular combination of rules is sufficient to produce a particular pattern of simulated collective behaviour but it doesn't establish that real fish employ those same rules.

The _ShoalSim_ model defines how individuals behave and interact but does not define the behaviour that the group as a whole should exhibit. The resulting collective behaviour is something to be observed and investigated.

## Forms of Collective Organisation

Although the terms _shoaling_ and _schooling_ are sometimes used interchangeably, they describe related but distinct forms of collective behaviour.

- A _shoal_ is a group of fish that associate with one another for social reasons
- A _school_ is a more coordinated form of shoal in which individuals swim together with a degree of synchronisation and alignment
- _Milling_ is a form of collective behaviour in which individuals swim in a coordinated circular pattern around a common centre, maintaining group cohesion without travelling in a common direction

These forms of organisation are not mutually exclusive categories - schooling and milling both involve cohesive groups of fish but differ in the nature of their coordinated movement, with schooling characterised by directional alignment and milling by rotational order.

{% assign assets_path = site.assets_url | append: page.assets %}
{% include image-block.html images=page.behavioural_patterns assets=assets_path %}

## Questions for Investigation

Among the questions that _ShoalSim_ provides an opportunity to explore are:

- Under what conditions do individuals form cohesive groups?
- What influences the degree of alignment between individuals?
- How stable are the resulting groups?
- Under what circumstances might groups fragment or subsequently come together?
- How does changing the behaviour of individuals influence the behaviour of the group?
- To what extent are the outcomes consistent across repeated simulations?

## From Observation to Understanding

Watching collective behaviour emerge is fascinating but visual observation alone has its limitations. For instance, one group may appear more cohesive than another, its movement may seem more coordinated, or a particular configuration may appear to produce more stable behaviour. Observing the behaviour emerge may prompt interesting questions but, on its own, it doesn't provide the quantitative evidence needed to characterise that behaviour, compare it with other observations or investigate the factors that may have contributed to its emergence.

{% assign assets_path = site.assets_url | append: page.assets %}
{% include image-block.html images=page.observed_and_measured assets=assets_path %}

To help with this, _ShoalSim_ includes the ability to record, measure, compare and provisionally interpret the behaviour. Each stage of analysis builds upon the information produced by the preceding stage, progressively transforming a potentially substantial volume of simulation data into a more manageable body of evidence.

It should be noted that the interpretation is not intended to replace examination of the original behaviour. Recorded simulations should be revisited to investigate particular events, examine unexpected results and assess whether the quantitative findings are consistent with the recorded behaviour. The analytical stages are described in detail in [The ShoalSim Workflow]({% link modelling/collective-behaviour/workflow.md %}).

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

The findings of an experiment may challenge existing assumptions, expose limitations in the model or suggest alternative explanations that warrant further investigation. The process is therefore iterative, with the findings of one experiment informing the questions and design of the next.

The following chapter, [Emergent Collective Behaviour]({% link modelling/collective-behaviour/emergent-behaviour.md %}), considers how local interactions between individuals can give rise to collective organisation without central control, drawing on the history of computational modelling of collective behaviour.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
