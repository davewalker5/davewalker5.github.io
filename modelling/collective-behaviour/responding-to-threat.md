---
layout: default
title: Responding to a Threat
breadcrumb: Responding to a Threat
description: How local detection, escape responses and social information can produce collective responses to predators
series: collective_behaviour
chapter: 3
assets: "/images/modelling/shoaling/"
predator_detection:
  name: "predator-detection.svg"
  alt: "Local detection and the direction of an individual escape response"
  caption: "Local detection and the direction of an individual escape response"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
avoidance_weight:
  name: "avoidance-weight.svg"
  alt: "Illustrative response curves, normalised by the maximum weight"
  caption: "Illustrative response curves, normalised by the maximum weight"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
escape_wave:
  name: "escape-wave.svg"
  alt: "Conceptual sequence of local information transfer with the response propagating through the school"
  caption: "Conceptual sequence of local information transfer with the response propagating through the school"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
escape_recovery:
  name: "escape-recovery.svg"
  alt: "Illustrative speed profile showing acceleration, escape and recovery"
  caption: "Illustrative speed profile showing acceleration, escape and recovery"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Responding to a Threat

Introducing a predator provides a way to investigate how a school responds to a threat without prescribing a coordinated response for the school as a whole. The rules, below, draw on research into fish schooling and antipredator behaviour:

| Rule | Behaviour                               | References                                                                                 |
| ---- | --------------------------------------- | ------------------------------------------------------------------------------------------ |
| P1   | Local predator detection                | Vabø & Nøttestad <sup><sup>[1]</sup></sup>                                                 |
| P2   | Directional predator avoidance          | Vabø & Nøttestad <sup><sup>[1]</sup></sup>; Pertzelan et al. <sup><sup>[4]</sup></sup>     |
| P3   | Distance-dependent avoidance strength   | Vabø & Nøttestad <sup><sup>[1]</sup></sup>; Zheng et al. <sup><sup>[2]</sup></sup>         |
| P4   | Temporary increase in swimming speed    | Herbert-Read et al. <sup><sup>[3]</sup></sup>                                              |
| P5   | Social transmission of escape behaviour | Herbert-Read et al. <sup><sup>[3]</sup></sup> ; Pertzelan et al. <sup><sup>[4]</sup></sup> |
| P6   | Reaction latency                        | Pertzelan et al. <sup><sup>[4]</sup></sup>                                                 |
| P7   | Recovery and return to schooling        | Herbert-Read et al. <sup><sup>[3]</sup></sup> ; Pertzelan et al. <sup><sup>[4]</sup></sup> |

It should be noted that no freely accessible full-text version of Zheng et al. <sup><sup>[2]</sup></sup> has been found so its contribution to the rules is based solely on the publicly available abstract and introduction.

## Scientific Background

Vabø and Nøttestad <sup>[1]</sup> provide the starting point for individual predator avoidance. Their cellular automaton model of herring explores the balance between attraction to other fish and escape from predators, distinguishing perception length from panic distance and producing collective patterns including school splitting and joining.

Zheng et al. <sup>[2]</sup> explores switching between ordinary schooling, cooperative escape and individual escape behaviour. Herbert-Read et al. <sup>[3]</sup> combine experimental observations of Pacific blue-eyes (_Pseudomugil signifer_) responding to a simulated attack with modelling of escape-wave propagation. Pertzelan et al. <sup>[4]</sup> investigate how direct and socially transmitted escape responses can generate shimmering waves in simulated schools.

The current model draws on these mechanisms without attempting to reproduce any one published model in its entirety.

## P1 — Local Predator Detection

An individual fish responds directly to a predator only when the predator is within its detection radius, measured from the individual fish rather than the centre of the school. At and beyond the radius the direct contribution is zero. Out-of-range fish can still respond to changes in nearby fish through ordinary schooling.

Vabø and Nøttestad <sup>[1]</sup> distinguish the distance over which herring perceive their surroundings from the distance at which a predator triggers a panic reaction. _ShoalSim_ implements a circular detection region as a simplified version of that principle.

{% include fullwidth-image.html assets=page.assets img=page.predator_detection %}

## P2 — Directional Predator Avoidance

Vabø et al <sup><sup>[1]</sup></sup> describe an escape/attraction trade-off and Pertzelan et al. <sup><sup>[4]</sup></sup> describe a direct predator-response mechanism. Taken together, the support an individual escape preference such that on detecting a predator a fish develops a steering preference away from it, acting alongside its existing schooling behaviours.

The current model implements this as the unit vector `P` pointing from _p_ towards _f_, where _f_ is the position of the fish and _p_ that of the predator. The strength of the steering preference is controlled by P3.

## P3 — Distance-Dependent Avoidance Strength

Vabø et al. <sup><sup>[1]</sup></sup> proposed that detecting a predator and experiencing an urgent need to escape are distinct aspects of behaviour while Zheng et al. <sup><sup>[2]</sup></sup> proposed that the relative importance of schooling and predator avoidance changes in response to a threat.

In the absence of a predator, the model gives repulsion priority whenever a neighbour is in the repulsion zone, otherwise, it normalises the alignment and cohesion vectors individually and adds them, giving them equal weight when both are present:

$$
\mathbf{F}_{\text{school}} =
\begin{cases}
\mathbf{R} & \text{if repulsion is required}\\
\hat{\mathbf{A}}+\hat{\mathbf{C}} & \text{otherwise}
\end{cases}
$$

Predator avoidance adds a weighted unit vector to the schooling preference:

$$
F = \mathbf{F}_{\text{school}} + w_{\text{d}} × \hat{\mathbf{P}}
$$

Here $\hat{\mathbf{P}}$ is the unit vector for the escape direction and $w_d$ is the distance-dependent weight:

$$
w(d) = k \times \left[\max\left(0, 1-\frac{d}{R}\right)\right]^n
$$

where:

- `d` is the distance between fish and predator
- `R` is the detection radius
- `k` is the maximum avoidance weight
- `n` controls the shape of the response

$\frac{d}{R}$ normalises the predator distance and subtracting this from 1 therefore gives a weight that increases as the predator approaches. Taking $\max\left(\right)$ addresses the issue of the result being negative if `d` > `R`. The exponent, `n`, controls how rapidly the avoidance response strengthens as a predator approaches with a value of 1 giving a linear response.

{% include fullwidth-image.html assets=page.assets img=page.avoidance_weight %}

## P4 — Escape Speed

In the experiments described by Herbert-Read et al. <sup><sup>[3]</sup></sup>, early responders accelerated and changed direction, initiating collective escape and the direct-response model due to Pertzelan et al. <sup><sup>[4]</sup></sup> also incorporates accelerated swimming.

The model implements escape speed multiplier and acceleration parameters to support this concept. At the start of each step, a fish inside the detection radius from a predator accelerates by at most the configured acceleration times the time step with its speed capped at normal speed times the multiplier. At or beyond the radius, direct acceleration stops. The fish can still respond to a social cue under P5 or retain a declining speed boost under P7.

## P5 — Social Transmission of Escape Behaviour

A fish need not detect the predator itself to respond to a threat but may react to nearby fish displaying conspicuous changes in movement. Herbert-Read et al. <sup><sup>[3]</sup></sup> reported that the movements of a small initial group of responders generated a travelling density disturbance and collective turning while Pertzelan et al <sup><sup>[4]</sup></sup> noted that copying the velocity of an informed neighbour enabled the escape response to spread through the simulated school.

The current model provides _social response_ parameters to support this copied behaviour. A neighbour qualifies as an escape cue if, in the last completed simulation step, it swam faster than normal, met the configured speed threshold and turned at or above the configured turn-rate threshold. Turn rate is measured by taking the smaller angle between the fish’s starting and ending headings and dividing it by the length of the step. This gives the turn rate in degrees per second.

If social response is enabled, the application applies these rules in three steps:

| Step                            | Description                                                                                                                                                                                                                                                                                |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Look for a cue                  | A fish considers neighbours it can see within its outer attraction radius, the outer edge of its usual interaction range. A neighbour qualifies only if it meets both the speed and turn conditions we just discussed                                                                      |
| Pick one neighbour              | The fish selects the nearest qualifying neighbour, then uses the lower fish index if distances are equal, so ties are resolved consistently                                                                                                                                                |
| Copy its direction and speed up | The fish takes the direction the neighbour is swimming in, adds it to its usual schooling preferences, and turns within its normal turn limit. The Social steering weight controls how strongly that copied direction pulls. The fish also accelerates towards its own P4 escape-speed cap |

The _fish index_ is a unique identifier assigned to each fish at the start of the simulation.

For example, suppose ordinary schooling would steer a fish north, but the neighbour it copies is swimming east. Adding that cue pulls the fish’s preferred direction eastward. A higher weight pulls it further towards east.

{% include fullwidth-image.html assets=page.assets img=page.escape_wave %}

## P6 — Reaction Latency

Pertzelan et al's <sup><sup>[4]</sup></sup> copy-response mechanism includes a reaction delay, and the study's sensitivity analysis linked longer delays to slower propagation in that model. The current model implements a reaction latency to support this, applying it to both the copied heading and the speed boost:

- A fish starts waiting as soon as it selects a neighbour whose movement meets the speed and turn-rate thresholds
- The same neighbour must remain selected and meet both thresholds at every step throughout the wait
- If the neighbour stops qualifying or the fish selects a different neighbour, the fish discards the original cue and resets its timer
- If a lost cue returns, the fish starts the full wait again, even if the cue comes from the same neighbour
- If the selected neighbour changes direction while still qualifying, the fish copies the direction the neighbour is swimming in when the wait ends
- If the fish detects the predator directly, it responds immediately and clears any pending social cue
- If the fish has neither detected the predator nor finished waiting for a qualifying social cue, its swimming speed returns to normal according to the recovery rule described in P7

## P7 — Recovery and Return to Schooling

The experiments reported by Herbert-Read et al. <sup><sup>[3]</sup></sup> describe initial acceleration followed by slowing while Pertzelan et al's model <sup><sup>[4]</sup></sup> includes an evasive state followed by a gradual return to schooling.

When a fish has neither direct detection nor a social cue ready to copy under P6, its speed boost decays linearly from the speed it actually reached, each step without a response subtracting one time step's share of that original boost. The speed reaches normal on the first step at or beyond the recovery time though direct detection or a social cue ready to copy will interrup recovery and reapply escape acceleration from the current speed.

Note that a fish that is still slowing down can provide a social cue if its observed speed and turn rate both qualify.

If recovery latency is 0, the fish return to normal speed immediately.

{% include fullwidth-image.html assets=page.assets img=page.escape_recovery %}

## Chase Modes

Once a predator detects fish in any direction at or within its search radius, its behaviour is controlled by another model parameter, the _pursuit mode_:

| Mode                | Description                                                                                                   |
| ------------------- | ------------------------------------------------------------------------------------------------------------- |
| Chase nearest group | Pursues the closest detected fish                                                                             |
| Chase largest group | Pursue the nearest member of the group with the most detected fish, with a lone fish counting as a group of 1 |

The model selects the closer candidate and, if this results in a tie between multiple fish, it choses the lowest fish index. The shortest distance across periodic boundaries is used to establish the distance.

No capture rule has been implemented in the current model.

## References

1. Vabø, R. & Nøttestad, L. (1997). An individual based model of fish school reactions: predicting antipredator behaviour as observed in nature. *Fisheries Oceanography*, _6_(3), 155–171. <sup>[https://doi.org/10.1046/j.1365-2419.1997.00037.x]</sup>(https://doi.org/10.1046/j.1365-2419.1997.00037.x), <sup>[https://www.researchgate.net/publication/227815062_An_individual_based_model_of_fish_school_reactions_Predicting_antipredator_behaviour_as_observed_in_nature]</sup>(https://www.researchgate.net/publication/227815062_An_individual_based_model_of_fish_school_reactions_Predicting_antipredator_behaviour_as_observed_in_nature)
2. Zheng, M., Kashimori, Y., Hoshino, O., Fujita, K. & Kambara, T. (2005). Behavior pattern (innate action) of individuals in fish schools generating efficient collective evasion from predation. *Journal of Theoretical Biology*, _235_(2), 153–167. <sup>[https://doi.org/10.1016/j.jtbi.2004.12.025]</sup>(https://doi.org/10.1016/j.jtbi.2004.12.025), <sup>[https://pubmed.ncbi.nlm.nih.gov/15862586/]</sup>(https://pubmed.ncbi.nlm.nih.gov/15862586/)
3. Herbert-Read, J. E., Buhl, J., Hu, F., Ward, A. J. W. & Sumpter, D. J. T. (2015). Initiation and spread of escape waves within animal groups. *Royal Society Open Science*, _2_, 140355. <sup>[https://doi.org/10.1098/rsos.140355]</sup>(https://doi.org/10.1098/rsos.140355), <sup>[https://pmc.ncbi.nlm.nih.gov/articles/PMC4448869/]</sup>(https://pmc.ncbi.nlm.nih.gov/articles/PMC4448869/)
4. Pertzelan, A., Ariel, G. & Kiflawi, M. (2023). Schooling of light reflecting fish. *PLOS ONE*, _18_(7), e0289026. <sup>[https://doi.org/10.1371/journal.pone.0289026]</sup>(https://doi.org/10.1371/journal.pone.0289026)

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
