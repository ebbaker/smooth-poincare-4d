# M2F-01 E03-P2 · Finite smooth marked cover

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on the revision 2 E03-P2 request. Actual helper
serving model and effort are unavailable. Input checkout
`bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113`, the pinned Lean
`v4.35.0-rc3` package, the reviewed marked modules and the checked E03-P
partition module. [Request](REQUEST_M2F_01_PARTITION_WEAK_20261130.md) ·
[E03-P return](RETURN_M2F_01_PARTITION_SOBOLEV_20261130.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedPartitionCover.lean)

## Checked cover and bounds

`exists_finiteChartPartition` takes a compact subset of a Hausdorff,
sigma-compact, finite-dimensional smooth manifold. The returned
`FiniteChartPartition I K` has a finite set of chart centers and a smooth
partition on $K$ indexed by that finite type. Each cutoff's topological
support lies in its chart domain. The proof first takes the finite
subcover and then invokes Mathlib's
`SmoothPartitionOfUnity.exists_isSubordinate` on those domains.
`exists_finiteSphereChartPartition` specializes this to
$\operatorname{sphere}(0,1)$ in the original four-dimensional Cartesian
model, with the smooth three-sphere model. The compact-coordinate
derivative bound `exists_chartCutoff_fderiv_bound` applies to any compact
part of a boundaryless chart domain. The checked sphere specialization
`FiniteChartPartition.sphere_supportDerivative_bound` uses the entire
topological support of each angular cutoff.

`MarkedCartesianAtlas.exists_finiteSmoothCover` works for every
$L\ge A.R$ on the original puncture, assuming it is sigma-compact.
It supplies a transition $t>L$, a finite chart partition on the compact
core

$$
K=\big(A.\mathrm{param}\,{''}\{x:t+1<|x|\}\big)^c,
$$

a finite sphere chart partition, and the global
`SmoothPartitionOfUnity (P.centers ⊕ Q.centers) I (poleOpen p) univ`.
The core pieces have compact support in their original chart domains.
The cylinder pieces have support inside the actual exterior $|x|>L$
and the angular chart domain. The pullback of each cylinder piece by
the actual marked parameter at $x=e^z\theta$ has the following formula
for every $e^z>L$.

$$
\operatorname{smoothTransition}(e^z-t)\,Q_i(\theta)
$$

This follows from smoothness of the radial projection of the inverse
marked chart where used, its equality to $\theta$ along the full ray and
the original radius equality. For $e^z\ge t+1$ the product pieces are
independent of $z$.

`exists_radialTransition_logDerivative_bound` produces a finite bound
on the logarithmic derivative of $\operatorname{smoothTransition}(e^z-t)$
over all of $\mathbb R$, for $t>0$. Outside
$[\log t,\log(t+1)]$ the derivative is zero because the cutoff is locally
constant. `productCutoff_fderiv_le` bounds the product derivative in
direction $(w_z,w_y)$ by $B_z\lVert w_z\rVert+B_y\lVert w_y\rVert$
when the factor derivatives have norm bounds $B_z,B_y$ and both factors
are bounded in absolute value by one. These estimates apply on the compact
supports with the core, radial and sphere bounds above.

## Reconstruction of the original first jet

The global cutoff sum is one. `sum_mfderiv_partition_zero` and the
last clause of `MarkedCartesianAtlas.exists_finiteSmoothCover` give
$\sum_i d\chi_i=0$ at every point, including the transition.
`MarkedCartesianAtlas.sum_scaledCutoffDerivative_zero` proves the
following identity for every direction $w$ on the original Cartesian tail.

$$
\sum_i |x|\, d(\chi_i\circ A.\mathrm{param})_x(w)=0
$$

For any smooth one-form $a$ on the puncture,
`MarkedCartesianAtlas.sum_localizedPotentialJet` proves the following
identity using the actual Cartesian coefficient $v_j(a)$, the E03-P
product rule and the cutoff derivative cancellation.

$$
\sum_i |x|\partial_k
  \big((\chi_i\circ A.\mathrm{param})\,v_j(a)\big)(x)
  = A.\mathrm{potentialJet}(a,x)_{kj}
$$

For a challenge, take an angular patch on the overlap where
$t<e^z<t+1$. Its cylinder cutoff is $\operatorname{smoothTransition}(e^z-t)Q_i$.
Stationarity in $z$ holds beyond the transition. On the overlap the
global sum is one because the core sum has the complementary factor.
The differentiated identity adds all core and cylinder contributions.

## Remaining identification

The cover supplies the smooth cutoffs, their supports, the core and
product derivative bounds, and reconstruction of the actual marked
Cartesian jet. Application to the E03-P `PartitionSobolevData` still
requires constructing the common-to-local weighted first-jet transforms
and proving their uniform frame and density comparisons on this cover.
The core and cylinder scalar pairings must then be checked to be
continuous, compactly supported on each test and equal to the chart
integrals. This is the remaining geometric identification with
Lockhart–McOwen's weighted partition spaces. [Lockhart–McOwen, §1,
pp. 414–415](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=7)

`lake build SmoothPoincare.MasterTwo.WeightedPartitionCover` passed.
A public-interface check verified the signatures above and the saturated
radial-factor example for $e^z\ge t+1$. The axiom audit of the public
cover, derivative and reconstruction declarations reported only
`propext`, `Classical.choice` and `Quot.sound`.
