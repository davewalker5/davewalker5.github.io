---
layout: default
title: Cohort Analysis
breadcrumb: Cohort Analysis
description: Methods for analysing individual cohorts and comparing their organisation and movement
series: collective_behaviour_framework
chapter: 5
assets: "/images/modelling/collective-behaviour/"
inter_centroid_distance:
  name: "inter-centroid-distance.svg"
  alt: "Two centroid position vectors extending from a common coordinate origin, with their vector difference connecting the two centroids"
  caption: "Subtracting one centroid position vector from the other produces a relative position vector connecting the two centroids. Its magnitude is the straight-line distance between them"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
relative_position_vectors:
  name: "relative-position-vectors.svg"
  alt: "Vector diagram illustrating how the average of two successive relative position vectors defines a common reference direction"
  caption: "The initial and final relative position vectors shown from a common origin. Their average provides a reference direction against which the movement of both cohorts can be assessed over the sampling interval"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
directional_weighting_vector:
  name: "directional-weighting-vector.svg"
  alt: "Three-stage vector diagram illustrating changing relative centroid positions, averaging the corresponding relative position vectors, and scaling the result to produce a dimensionless directional weighting vector"
  caption: "Construction of the directional weighting vector from the relative positions of the two cohorts at successive samples. Averaging the relative position vectors establishes a common reference direction, whilst dividing by the average inter-centroid distance produces a dimensionless vector without altering that direction"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
rate_to_distance:
  name: "rate-to-distance.svg"
  alt: "Two shaded rectangles on rate-versus-time axes illustrating how multiplying signed separation rates by the sampling interval gives changes in distance attributable to the two cohorts"
  caption: "Illustration of the conversion of signed separation rates into changes in separation. The signed area of each rectangle represents the contribution of the corresponding cohort to the change in inter-centroid distance over the sampling interval"
  credit: "David Walker, Field Notes Journal"
  license: "CC BY 4.0"
  license_link: "https://creativecommons.org/licenses/by/4.0"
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

## Measuring Cohort Interactions

The following methods examine the relative movement of two cohorts, A and B, over a common observation window and the potential for behavioural interaction between their members.

### Relative Trajectories

Plotting the centroid trajectories together allows the movements of the two cohorts to be examined relative to one another. Where necessary, the positions of both cohorts must be unwrapped together using the conventions described in [Measuring Organisation]({% link modelling/collective-behaviour/measuring-organisation.md %}).

{% include fullwidth-image.html assets=page.assets img=page.inter_centroid_distance %}

If $$\mathbf{c}_{A,i}$$ and $$\mathbf{c}_{B,i}$$ are the positions of the two centroids at sample $i$, subtracting the former from the latter produces the _relative position vector_, pointing from A towards B:

$$
\mathbf{r}_i = \mathbf{c}_{B,i}-\mathbf{c}_{A,i}
$$

The magnitude of this vector is the straight-line distance between the centroids:

$$
D_i = \left\lVert\mathbf{r}_i\right\rVert
$$

An increase in inter-centroid distance indicates divergence, whilst a decrease indicates convergence.

### Contributions to Separation and Convergence

The change in inter-centroid distance doesn't indicate how much the movement of each cohort contributes to that change, as increasing separation, for example, might result from one cohort moving away from the other, both cohorts moving in opposite directions, or some combination of their respective movements.

#### Establishing a Common Reference Direction

At any given instant, movement directly along the line connecting the centroids has the greatest effect on their separation, whereas movement perpendicular to it has no instantaneous effect on their separation.

{% include fullwidth-image.html assets=page.assets img=page.relative_position_vectors %}

As both cohorts may be moving, the direction of the line connecting their centroids may change between successive samples. The analysis therefore uses a common reference direction that accounts for their relative positions at both the beginning and end of each sampling interval.

{% include fullwidth-image.html assets=page.assets img=page.directional_weighting_vector %}

For two successive samples, a dimensionless _directional weighting vector_ is constructed:

$$
\mathbf{w}_i = \frac{\mathbf{r}_{i+1}+\mathbf{r}_i}{D_{i+1}+D_i}
$$

This vector is obtained by dividing the average of the two relative position vectors by the average of the two inter-centroid distances. Where the average vector is non-zero, it provides a common reference direction against which the movement of both cohorts can be assessed.

Dividing by the average separation removes the units of distance and scales the magnitude such that the contributions calculated below sum to the actual observed change in separation. Unlike a unit direction vector, its magnitude may be less than one.

#### Measuring Movement Relative to the Reference Direction

The average velocity of each centroid over the sampling interval, $\Delta t$, is calculated by dividing its displacement by the elapsed time:

$$
\mathbf{v}_{k,i} = \frac{\mathbf{c}_{k,i+1}-\mathbf{c}_{k,i}}{\Delta t}, \qquad k\in\{A,B\}
$$

Here, $k$ identifies the cohort and $i$ identifies the sample at the beginning of the interval.

The mathematical operation used to relate these velocities to the direction of separation is the _dot product_: The product of the lengths of the two vectors and the cosine of the angle between them. It produces a single signed value:

- If the vectors point in the same direction, their dot product is positive
- If they point in opposite directions, it is negative
- If they are perpendicular, it is zero

For a unit reference vector, the dot product gives the component of the velocity along that direction. The length of the weighting vector used here additionally scales that component to account for changes in the relative centroid positions over the interval.

Provided the sum of the two inter-centroid distances is non-zero, the rate of change in separation over the interval can be expressed exactly as:

$$
\frac{D_{i+1}-D_i}{\Delta t} = \mathbf{w}_i\cdot(\mathbf{v}_{B,i}-\mathbf{v}_{A,i})
$$

The reason this relationship is exact, rather than an approximation, lies in an algebraic identity known as the _difference of two squares_:

$$
(a+b)(a-b)=a^2-b^2
$$

An equivalent relationship exists for vectors. Taking the dot product of the sum and difference of the two successive relative position vectors gives the difference between their squared lengths:

$$
(\mathbf{r}_{i+1}+\mathbf{r}_i)\cdot(\mathbf{r}_{i+1}-\mathbf{r}_i)=D_{i+1}^2-D_i^2
$$

The analysis requires the change in separation itself, rather than the change in its square. Dividing by the sum of the two inter-centroid distances gives:

$$
\frac{D_{i+1}^2-D_i^2}{D_{i+1}+D_i}=D_{i+1}-D_i
$$

This explains the scaling used to construct the directional weighting vector. Dividing by the elapsed time then gives the rate of change of separation.

By separating the two velocity terms, the individual contributions of A and B to the rate of change in separation can be calculated:

$$
C_{A,i}=-\mathbf{w}_i\cdot\mathbf{v}_{A,i}, \qquad C_{B,i}=\mathbf{w}_i\cdot\mathbf{v}_{B,i}
$$

The negative sign in the expression for A reflects the fact that the relative position vector points from A towards B. Movement by A in this direction contributes to convergence, whereas movement by B in the same direction contributes to divergence.

The contributions, expressed in BL/s, can be interpreted as follows:

- A positive value indicates that the movement of the cohort contributes to increasing separation
- A negative value indicates that its movement contributes to decreasing separation
- A value close to zero indicates that its movement contributes little to the change in separation, although the cohort itself may still be moving

If the centroids coincide at both samples, there is no net change in separation, but separate contributions can't be calculated using this method. If the weighting vector is zero whilst the distances are non-zero, both calculated contributions are zero and there is no common reference direction.

#### Accumulating Contributions

{% include fullwidth-image.html assets=page.assets img=page.rate_to_distance %}

Multiplying the signed contribution of each cohort by the duration of the sampling interval gives its contribution to the change in distance. Summing these over successive intervals gives the total contribution of each cohort:

$$
\Delta D_k = \sum_i C_{k,i}\,\Delta t_i
$$

Where there is a non-zero overall change in separation, the contribution of each cohort can also be expressed as a percentage of that change:

$$
P_k = 100\,\frac{\Delta D_k}{\Delta D_A+\Delta D_B}
$$

For example, if A contributes a reduction of 1 BL and B contributes a reduction of 4 BL, then B accounts for 80% of the overall reduction. Where the cohorts' contributions oppose one another, percentages may be negative or exceed 100%.

These calculations describe the contributions of centroid movements in the simulation arena to the observed change in separation. They don't establish the behavioural mechanisms responsible for those movements or describe changes between recorded samples.

### Relative Direction of Movement

The preceding calculation establishes the contribution of each cohort's movement to convergence or divergence but doesn't quantify how closely its direction of movement is aligned with the direction towards the other cohort. For example, a cohort moving at an oblique angle towards another may still be approaching it without heading directly towards it.

For cohort B, the angle between its direction of movement and the direction towards A can be calculated using its average centroid velocity and the negative of the directional weighting vector, which points towards A.

For two non-zero vectors, dividing their dot product by the product of their lengths gives the cosine of the angle between them. Taking the inverse cosine gives the angle itself:

$$
\alpha_{B,i} = \cos^{-1}\left(\frac{\mathbf{v}_{B,i}\cdot(-\mathbf{w}_i)}{\lVert\mathbf{v}_{B,i}\rVert\,\lVert\mathbf{w}_i\rVert}\right)
$$

For cohort A, the corresponding calculation uses its own velocity and the positive weighting vector.

Expressed in degrees, the resulting angle can be interpreted as follows:

- 0° corresponds to movement directly towards the other cohort in the common reference direction for the interval
- 90° corresponds to movement at right angles to that direction
- 180° corresponds to movement directly away from the other cohort

This measure describes the direction of the centroid displacement, not the headings or fields of view of individual fish. It isn't itself a measure of the change in separation, since the other cohort may also be moving.

### Potential for Behavioural Interaction

A loss of structural connectivity doesn't necessarily imply a loss of behavioural interaction. By comparing the distances between individuals in different cohorts with the configured behavioural interaction distances, the potential for continued interaction during separation can be examined.

Where individual distances aren't directly available, the inter-centroid distance and the spatial extent of the cohorts can be used to establish an upper bound on the distance to the nearest potential neighbour.

#### Root Mean Square Distance

For a fish at position $\mathbf{p}$, the root mean square (RMS) distance to the members of cohort A can be expressed using the centroid and radius of gyration described in [Measuring Organisation]({% link modelling/collective-behaviour/measuring-organisation.md %}):

$$
d_{\mathrm{RMS}}^2 = \left\lVert\mathbf{c}_A-\mathbf{p}\right\rVert^2 + R_{g,A}^{\,2}
$$

Here, the RMS is taken over the distances from the fish to the members of A, rather than their distances from their own centroid. The first term is the squared distance from the fish to the centroid of A and the second describes the spread of the members of A around their own centroid. The identity applies to positions expressed in a common local coordinate representation.

The key property of the RMS distance is that the distance to the nearest member of a set can never exceed it. For example, if the RMS distance is below an attraction radius of 15 BL, at least one member must lie within that radius, even if other members are considerably further away.

#### Establishing an Upper Bound

If the inter-centroid distance is $D$ and the greatest distance of any member of B from its own centroid is $R_{\max,B}$, the furthest a member of B can be from the centroid of A is bounded by $D+R_{\max,B}$. This corresponds to a fish on the far side of its own centroid, directly along the line connecting the two centres.

Substituting this maximum possible distance into the RMS relationship and taking the square root gives:

$$
d_{\mathrm{RMS}} \leq \sqrt{(D+R_{\max,B})^2+R_{g,A}^{\,2}}
$$

For a two-fish cohort B, both members lie at a distance equal to the radius of gyration from their own centroid. In this instance, the calculation simplifies to:

$$
d_{\mathrm{RMS}} \leq \sqrt{(D+R_{g,B})^2+R_{g,A}^{\,2}}
$$

The argument therefore involves two successive bounds:

- The nearest member of A cannot be further away than the RMS distance
- The RMS distance cannot be greater than the upper bound calculated above

If the upper bound lies below the outer attraction radius, at least one member of A must lie within that radial distance of each member of B. This doesn't imply that every member of A is within range, that the same neighbour is within range of each fish, or that the converse is true. A bound exceeding the attraction radius doesn't establish that the fish are out of range.

The calculation establishes the potential for interaction at the recorded samples. Whether a neighbour actually contributes to attraction or another behavioural response depends on its individual distance and bearing and the rules of the underlying model.

<footer class="notebook-entry-footer">
  {% include journal-nav.html %}
</footer>

{% include shoalsim-invitation.html %}
