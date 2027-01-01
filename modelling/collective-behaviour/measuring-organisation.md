---
layout: default
title: Measuring Collective Organisation
breadcrumb: Measuring Collective Organisation
description: Quantifying alignment, rotation, local spacing, spatial spread and movement
series: collective_behaviour_foundations
chapter: 5
assets: "/images/modelling/collective-behaviour/"
timesteps_vs_samples:
  name: "simulation-timesteps-and-recorded-samples.svg"
  alt: "Two aligned timelines showing simulation updates every 0.05 seconds and recorded samples every 0.25 seconds, illustrating how a transient event can occur between recorded observations"
  caption: "The distinction between simulation timesteps and recorded samples. In this illustrative example, the model updates every 0.05 seconds but observations are recorded every 0.25 seconds. Short-lived behavioural or structural events occurring between recorded samples may not be directly captured in the recording"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
rotational_order:
  name: "rotational-order.svg"
  alt: "Relationship between the radial direction, tangential direction and individual fish heading relative to the population centre"
  caption: "Relationship between the radial direction, tangential direction and individual fish heading relative to the population centre"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
radius_of_gyration:
  name: "radius-of-gyration.svg"
  alt: "Relationship between individual distances from the population centre and the radius of gyration"
  caption: "Relationship between individual distances from the population centre and the radius of gyration"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
course_angle:
  name: "course-angle.svg"
  alt: "Vector diagram showing the horizontal and vertical components of centroid displacement and the resulting course angle"
  caption: "The course angle describes the direction of displacement of the cohort centroid between two successive recorded positions, measured relative to the positive horizontal axis"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
course_interval_midpoints:
  name: "course-interval-midpoints.svg"
  alt: "Timeline showing recorded centroid positions at half-second intervals and calculated course angles assigned to the intervening temporal midpoints"
  caption: "Course angles calculated from successive centroid positions are assigned to the temporal midpoints of their respective sampling intervals. Successive course angles are therefore separated by the original sampling interval of 0.5 seconds"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
---

# Measuring Collective Organisation

Six behavioural metrics are calculated, describing the movement, spatial organisation and collective behaviour of simulated fish at a given time step. Comparing successive samples helps examine the emergence, persistence and breakdown of collective organisation and transitions between behavioural states:

| Metric                          | Units          | Purpose                                                 |
| ------------------------------- | -------------- | ------------------------------------------------------- |
| Polarisation                    | Unitless (0–1) | Measures directional agreement                          |
| Rotational order                | Unitless (0–1) | Measures net tangential alignment                       |
| Mean nearest-neighbour distance | BL             | Measures local spacing between individuals              |
| Radius of gyration              | BL             | Measures the spatial spread of the population           |
| Mean speed                      | BL/s           | Describes the average speed of individuals              |
| Close encounters                | Pairs          | Measures the number of closely positioned pairs of fish |

Distances are expressed in body lengths (BL), with speeds expressed in body lengths per second (BL/s).

Distance-based metrics respect the simulation boundaries. When using enclosed boundaries, pair distances are ordinary straight-line distances and the centre is the arithmetic mean of fish positions. If periodic boundaries are selected, pair distances use the shortest separation across the wraparound edges.

If there is no unique periodic centre, rotational order and radius of gyration are unavailable.

Group measurements apply these same conventions to each group's members.

## Scientific Provenance

Couzin et al. used polarisation and angular momentum about the group centre to distinguish swarming, milling and coordinated directional movement in a simulation. In their angular momentum equation, each fish's contribution depends on its distance from the centre as well as its heading. For two fish with the same tangential alignment, a fish twice as far from the centre contributes twice as much. <sup>[1]</sup>

Tunstrøm et al. tracked golden shiners in a tank and used polarisation and rotational order to examine transitions between collective states. Their rotational order calculation scales the vector from the centre to each fish to unit length so fish with the same tangential alignment contribute equally wherever a tangent can be defined. They calculated both measures for each step and smoothed the resulting time series with a one-second moving average. <sup>[2]</sup>

The current model uses simulated headings to measure polarisation and follows Tunstrøm et al.'s unit-vector formulation for rotational order.

Lopez et al. reviewed how observations of fish movement inform schooling models, including models that use fixed or variable swimming speeds. Xue et al. tracked rummy-nose tetras under different light levels and compared experimental measurements with model simulations. Their measurements included swimming speed and nearest-neighbour distance. _ShoalSim_ uses mean nearest-neighbour distance to describe local spacing at each sample. Mean speed equals the configured swimming speed in constant-speed runs and reflects changes in individual swimming speeds during predator escape and subsequent recovery.<sup>[3],[4]</sup>

The current model uses radius of gyration to describe how far the fish are spread around their centre. The standard definition weights each squared distance by mass, giving heavier objects more influence. _ShoalSim_ gives every fish equal weight, then takes the square root of the average squared distance. <sup>[5]</sup>

_Close encounters_ is a _ShoalSim_ metric. At each sample it counts distinct pairs of fish whose separation is below a configurable threshold. A pair that stays close across several samples can contribute to the count at each one.

It should also be noted that group membership arises from the choice of analytical parameters so the resulting measurements characterise emergent collective organisation under a specified analytical parameter set, rather than establishing an objectively unique partitioning of the population or a biologically validated definition of a shoal.

## Spatial Coordinate Representation

If the simulation settings specify a periodic boundary, individuals near opposite edges of the arena may be physically close to one another, despite having very different recorded coordinates. This affects both inter-fish distance and centroid position calculations.

To address the issue, the positions can be expressed as _locally unwrapped_ coordinates. For example, if the arena is 100 BL wide and two individuals are at horizontal coordinates of 98 BL and 2 BL, then their shortest separation across the boundary is actually 4 BL, despite a subtraction of their positions yielding a separation of 96 BL. Instead, the second individual's coordinate can be represented as 102 BL, giving the correct separation of 4 BL and a mean position of 100 BL, positioning their centroid at the periodic boundary (equivalent to 0 BL).

This process, referred to as spatial unwrapping, doesn't alter the physical positions of the individuals but adjusts their coordinates to preserve the correct distances and directions between them.

Applying spatial unwrapping to examine movement across successive recorded samples is referred to, here, as _temporal unwrapping_. For example, a centroid moving from 99 BL to 1 BL across a periodic boundary can be represented as moving from 99 BL to 101 BL, assuming the movement follows the shorter path. Without unwrapping, crossing a periodic boundary could appear to produce a sudden, substantial change in position even though the actual movement is relatively small.

Where the arena is enclosed, or the individuals occupy a common local region of a periodic arena throughout the observation window without crossing or straddling its boundaries, unwrapping isn't necessary.

## Simulation Timesteps and Recorded Samples

A distinction should be made between a simulation timestep, during which the model updates the state of the simulated population, and a recorded sample, which represents an observation of that population at a particular point in simulated time:

{% include fullwidth-image.html assets=page.assets img=page.timesteps_vs_samples %}

The analytical measurements described in this page are calculated from recorded samples. Comparing successive samples allows changes in collective organisation to be investigated. It should be noted that the resolution of the recording has an impact on the ability of the analysis to detect short-lived behavioural and structural changes.

## Polarisation

_Polarisation_ measures directional agreement at a single sample. It is the magnitude of the mean unit heading vector across the population or group, with values in the range 0.0 to 1.0.

The model averages the whole-population polarisation scores across all recorded samples. Each score is calculated before averaging across samples, so a school that stays aligned while changing direction can still have a high mean polarisation.


| Value        | Interpretation                          |
| ------------ | --------------------------------------- |
| Close to 0   | Little overall directional agreement    |
| Intermediate | Partial directional agreement           |
| Close to 1   | Strong directional alignment            |
| 1            | All individuals have identical headings |

High polarisation is characteristic of coordinated directional schooling but low polarisation does not necessarily indicate an absence of collective organisation. For instance:

- A coherently rotating shoal may exhibit very low polarisation because individuals may move in different directions around the group centre
- Multiple internally aligned schools moving in different directions may produce a low whole-population polarisation value

### Polarisation of Two Fish

For a pair of fish, given headings $\theta_1$ and $\theta_2$ and corresponding unit heading vectors $\mathbf{u}_1$ and $\mathbf{u}_2$, the length of their mean heading vector is related directly to the smaller angle between their headings, $\Delta\theta$:

$$
P = \left\lVert\frac{\mathbf{u}_1 + \mathbf{u}_2}{2}\right\rVert = \cos\left(\frac{\Delta\theta}{2}\right)
$$

The double vertical bars denote the length, or magnitude, of the vector. The cosine relationship follows from the geometry of averaging two equal-length vectors, with the mean pointing halfway between the two headings unless they are directly opposed, and its length decreasing as the angle between them increases.

The relationship can be rearranged to recover the angular difference directly from polarisation:

$$
\Delta\theta = 2\cos^{-1}(P)
$$

Expressing the result in degrees allows a value of polarisation very close to one to be translated into a more readily interpretable measure of the difference between the fish's headings.

For example, a polarisation of 0.999868 corresponds to an angular difference of approximately 1.86°. This relationship applies specifically to two individuals; the polarisation of a larger group doesn't, in general, identify the angular difference between any particular pair of fish.

## Rotational Order

Rotational order measures how consistently fish headings align with circulation about the population or group centre at a single sample. For each fish away from the centre, two directions can be established:

| Direction            | Description                                                                                             |
| -------------------- | ------------------------------------------------------------------------------------------------------- |
| Radial direction     | The direction extending directly outwards from the population centre through the position of the fish   |
| Tangential direction | The direction perpendicular to the radial direction, representing movement around the population centre |

{% include fullwidth-image.html assets=page.assets img=page.rotational_order %}

The tangential component of the fish's unit heading vector measures how closely its heading aligns with the tangent about the centre.

Each fish for which a tangential direction can be established contributes a signed value between −1.0 and +1.0.

| Individual fish heading                  | Signed contribution from one fish |
| ---------------------------------------- | --------------------------------: |
| Perfectly tangential, anticlockwise      |                              +1.0 |
| Partially tangential, anticlockwise      |              Between 0.0 and +1.0 |
| Directly towards or away from the centre |                               0.0 |
| Partially tangential, clockwise          |              Between −1.0 and 0.0 |
| Perfectly tangential, clockwise          |                              −1.0 |

The signed contributions are averaged over all fish in the measured population or group. Fish at or numerically indistinguishable from the centre contribute zero and are included in the denominator. ShoalSim takes the absolute value only after averaging the signed contributions. This produces the rotational order score for the population or group at that sample, on a scale from 0 to 1.

| Rotational order | Interpretation                                                                 |
| ---------------- | ------------------------------------------------------------------------------ |
| Close to 0.0     | Weak net tangential alignment about the centre                                 |
| Intermediate     | Partial rotational organisation                                                |
| Close to 1.0     | Strong tangential alignment in a common rotational direction                   |
| 1.0              | Every fish has a perfectly tangential heading in the same rotational direction |

A low value for rotational order does not necessarily indicate an absence of rotational movement. If approximately half the population is rotating clockwise and the other half anticlockwise, their signed contributions may cancel one another.

High rotational order combined with low polarisation is _consistent_ with milling <sup>[2]</sup> but successive samples should be examined to establish whether the fish actually circulate and, if so, whether the pattern persists.

Rotational order is unavailable if the centre is ambiguous or if every fish is at or numerically indistinguishable from the centre. For coincident fish, rotational order is unavailable and the radius of gyration is zero.

_ShoalSim_ averages the whole-population rotational order scores across all recorded samples where rotational order is available. Within a sample, _ShoalSim_ averages the signed contributions before taking the absolute value, so two fish contributing +1 and −1 give a sample score of 0. If two separate samples have signed averages of +1 and −1, each sample score is 1 and their Summary mean is 1.

## Mean Nearest-Neighbour Distance and Close Encounters

Mean nearest-neighbour distance, expressed in body lengths (BL), measures the average distance between each individual fish and its closest neighbouring fish and provides an indication of the local spacing of individuals within the population:

- Lower values indicate that individuals are positioned close to their neighbours
- Higher values indicate greater local separation between individuals

This metric describes local spacing rather than the overall extent of the population. For example, several compact but widely separated groups of fish may produce a low mean nearest-neighbour distance despite the population as a whole occupying a large area.

The related close encounters metric counts distinct pairs of fish whose separation is strictly below the configured threshold at the sample.

## Radius of Gyration

Radius of gyration measures the spatial spread of a population or group around its own centre. Each fish contributes equally to the _root mean square (RMS)_ of the distances to that centre <sup>[5]</sup>.

{% include fullwidth-image.html assets=page.assets img=page.radius_of_gyration %}

The calculation involves four steps:

1. Calculate the distance of each fish from the population centre
2. Square each of these distances
3. Calculate the arithmetic mean of the squared distances
4. Take the square root of the resulting mean

Squaring the distances gives greater influence to individuals located further from the population centre and taking the square root returns the measurement to its original units of distance, in this case body lengths (BL). It should be noted that the resulting radius does _not_ define a boundary enclosing the whole population and some individuals may be located outside it.

As a general rule, a lower radius of gyration indicates a more spatially concentrated population while higher values indicate a more dispersed population.

Radius of gyration differs from mean nearest-neighbour distance as its focus is the spatial organisation of the population as a whole rather than the local spacing of individuals. A large, coherent milling formation may have a relatively high radius of gyration despite exhibiting strong collective organisation while a population of several compact but widely separated groups may exhibit a high radius of gyration combined with a low mean nearest-neighbour distance.

As with rotational order, radius of gyration requires a population centre and will be unavailable where such a centre can't be determined.

### Spatial Measurements for Two Fish

For a cohort of only two fish, each is necessarily the other's nearest neighbour and their centroid lies exactly halfway between them. Their mean nearest-neighbour distance is simply the distance separating them, whilst their radius of gyration is half that distance.

If the separation of the two fish is $d$, their mean nearest-neighbour distance $\bar{d}_{\mathrm{NN}}$ and radius of gyration $R_g$ are therefore:

$$
\bar{d}_{\mathrm{NN}} = d
$$

$$
R_g = \sqrt{\frac{(d/2)^2 + (d/2)^2}{2}} = \frac{d}{2}
$$

The two measures therefore describe the same spatial property in this instance. For example, two fish separated by 1.2 BL have a mean nearest-neighbour distance of 1.2 BL and a radius of gyration of 0.6 BL, assuming a unique centre.

For groups containing more than two fish, the two measures generally provide different information about spatial organisation.

## Mean Speed

Mean speed is the average swimming speed of all fish at a recorded sample, expressed in body lengths per second (BL/s). It equals the configured swimming speed in constant-speed runs and reflects changes in individual swimming speeds during predator escape and subsequent recovery.

## Centroid Trajectory

The behavioural metrics described above characterise the movement and organisation of the individuals at a recorded sample. Following the position of the population, group or cohort centre (centroid) across successive samples provides an additional means of examining how it moves as a whole.

The centroid of a set of $N$ fish is the arithmetic mean of their positions, expressed as a position vector:

$$
\mathbf{c}(t_i) = \frac{1}{N}\sum_{j=1}^{N}\mathbf{r}_j(t_i)
$$

Here, $\mathbf{r}_j(t_i)$ is the position vector of fish $j$ at sample time $t_i$. For two fish, the centroid is simply the point halfway between them. Successive centroid positions describe the trajectory of the group or cohort, rather than the trajectories of the individuals about its centre.

When examining collective movement through a sequence of recorded samples, care should be taken to distinguish changes in the centroid arising from the movement of the individuals from changes arising from the membership of the group. Following a fixed set of individuals removes changes in membership from the calculation.

### Course Angle

The change in the horizontal and vertical coordinates of the centroid between two successive samples gives its _displacement_, a vector describing both the distance and direction of movement over that interval.

{% include fullwidth-image.html assets=page.assets img=page.course_angle %}

The direction of this displacement, referred to here as the _course angle_, can be calculated as follows:

$$
\phi_i = \operatorname{atan2}(y_{i+1}-y_i,\,x_{i+1}-x_i)
$$

Here, $(x_i,y_i)$ is the centroid position at sample $i$, and $(x_{i+1},y_{i+1})$ is its position at the next sample. The angle $\phi_i$ describes the direction of the displacement between those positions, not necessarily the instantaneous heading of any individual fish. If the recorded centroid positions are identical, the course angle is undefined; very small displacements can also make the course angle sensitive to small changes in position.

The course angle is measured from the positive horizontal axis, with anticlockwise angles positive in the coordinate convention used here. The result of the $\operatorname{atan2}$ function is normally expressed in radians and can be converted into degrees by multiplying by $180/\pi$.

### Angular Unwrapping

In this coordinate convention, course angles can be expressed between -180° and +180°, so a gradual turn crossing this boundary can produce an apparent large jump in the recorded angle even though very little has changed physically. For example, successive clockwise course angles of -170° and +155° represent a turn of -35°, not +325°.

The course angles can therefore be _unwrapped_: Multiples of 360° are added or subtracted where necessary to remove these artificial jumps. In the example, +155° can be represented equivalently as -205°, giving the correct change of -35°. 

### Estimating the Rate of Turning

Since each calculated course angle describes the displacement between two successive recorded times, rather than the direction of movement at a particular instant in time, its value is assigned to the midpoint of the sampling interval.

If the centroid positions are recorded at times $t_i$ and $t_{i+1}$, the corresponding course angle is assigned to:

$$
\tau_i = \frac{t_i+t_{i+1}}{2}
$$

For example, the course calculated from positions recorded at 6.5 and 7.0 seconds is assigned to 6.75 seconds:

{% include fullwidth-image.html assets=page.assets img=page.course_interval_midpoints %}

Successive course angles can then be compared by dividing their angular difference by the elapsed time between those midpoints, giving an estimate of the angular rate of change of course:

$$
\omega_i = \frac{\tilde{\phi}_{i+1}-\tilde{\phi}_i}{\tau_{i+1}-\tau_i}
$$

Here, $$\tilde{\phi}_i$$ and $$\tilde{\phi}_{i+1}$$ are the unwrapped course angles. The estimated rate can be assigned to the midpoint between $\tau_i$ and $\tau_{i+1}$. For regularly spaced samples, the denominator is simply the original sampling interval.

Negative rates denote clockwise turns and positive rates denote anticlockwise turns in the convention used here. Where the course angles are expressed in degrees and elapsed time in seconds, the rate is expressed in degrees per second.

For example, if successive unwrapped course angles change by -35° and the sampling interval is 0.5 seconds, the signed rate is -70°/s and the magnitude of the turning rate is:

$$
\lvert\omega\rvert = \frac{35^\circ}{0.5\,\mathrm{s}} = 70^\circ/\mathrm{s}
$$

The estimated turning rate provides a useful means of assessing observed movement given the model's configured maximum turning rate. For example, a highly aligned group exhibiting a similar rate of turning may suggest that its members are turning at or close to their maximum permitted rate. However, this can't be established from the movement of the centroid alone, since individual fish can change their headings at different rates whilst collectively producing the same curved trajectory.

### Theoretical Turning Radius

Given the turning-rate constraint and a constant swimming speed, an individual travelling at a constant speed and continuously turning at a constant angular rate would describe a circle. A faster turn produces a tighter circle whilst a slower turn produces a wider one.

The radius $r$ of this circular path is the swimming speed $v$ divided by the magnitude of the angular velocity $\omega$, the latter being expressed in radians per second:

$$
r = \frac{v}{\lvert\omega\rvert}
$$

Since 180° is equivalent to $\pi$ radians, a turning rate of 70°/s is converted by multiplying by $\pi/180$. At a configured swimming speed of 3 BL/s and maximum turning rate of 70°/s, this gives:

$$
r = \frac{3}{70\pi/180} \simeq 2.46\,\mathrm{BL}
$$

At a constant swimming speed, the maximum turning rate gives the smallest theoretical turning radius. This provides a useful reference when examining the curvature of an observed trajectory.

The calculation assumes that the fish turns continuously, whereas the model updates its heading at discrete timesteps. The calculated radius is therefore an approximation rather than an exact prediction of the fish's trajectory.

## Interpreting the Metrics

The table illustrates how combinations of measurements can support interpretations of collective behaviour. Spatial context from observation of the simulation and examination of successive samples help distinguish between different behaviours that produce similar readings at a given instant:

| Behaviour             | Polarisation                       | Rotational order        | Spatial characteristics                                       |
| --------------------- | ---------------------------------- | ----------------------- | ------------------------------------------------------------- |
| Dispersed population  | Generally low with random headings | Low or unavailable      | Greater individual separation and spatial spread              |
| Disordered shoaling   | Low                                | Low                     | Individuals aggregate without strong directional coordination |
| Coordinated schooling | High                               | Generally low           | Individuals aggregate and move in a common direction          |
| Coherent milling      | Low                                | High                    | Individuals rotate around a common centre                     |
| Fragmented population | Variable                           | Variable or unavailable | Multiple spatially separated groups                           |

These measurements provide a means of characterising collective organisation, but population-level measurements can conceal the presence of smaller, differently organised groups. To investigate the behaviour of those groups, we need to define how individual groups are identified and followed throughout a simulation.

## References

1. Couzin, I. D., Krause, J., James, R., Ruxton, G. D. & Franks, N. R. (2002). _Collective memory and spatial sorting in animal groups._ Journal of Theoretical Biology, 218(1), 1–11. [https://doi.org/10.1006/jtbi.2002.3065](https://doi.org/10.1006/jtbi.2002.3065)
2. Tunstrøm, K., Katz, Y., Ioannou, C. C., Huepe, C., Lutz, M. J. & Couzin, I. D. (2013). _Collective states, multistability and transitional behavior in schooling fish._ PLOS Computational Biology, 9(2), e1002915. [https://doi.org/10.1371/journal.pcbi.1002915](https://doi.org/10.1371/journal.pcbi.1002915)
3. Lopez, U., Gautrais, J., Couzin, I. D. & Theraulaz, G. (2012). _From behavioural analyses to models of collective motion in fish schools._ Interface Focus, 2(6), 693–707. [https://doi.org/10.1098/rsfs.2012.0033](https://doi.org/10.1098/rsfs.2012.0033)
4. Xue, T., Li, X., Lin, G., Escobedo, R., Han, Z., Chen, X. et al. (2023). _Tuning social interactions' strength drives collective response to light intensity in schooling fish._ PLOS Computational Biology, 19(11), e1011636. [https://doi.org/10.1371/journal.pcbi.1011636](https://doi.org/10.1371/journal.pcbi.1011636)
5. International Union of Pure and Applied Chemistry (IUPAC). _Radius of gyration._ Compendium of Chemical Terminology (the Gold Book). [https://doi.org/10.1351/goldbook.R05121](https://doi.org/10.1351/goldbook.R05121)

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
