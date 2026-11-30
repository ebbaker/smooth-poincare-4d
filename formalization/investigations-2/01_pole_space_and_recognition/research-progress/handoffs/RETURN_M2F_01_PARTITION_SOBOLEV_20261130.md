# M2F-01 E03-P · Finite partition Sobolev norms

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on the frozen E03-P request. Actual helper serving
model and effort are unavailable. Input checkout
`bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113` and the reviewed working-tree
modules named in the request. Pinned dependencies were Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Request](REQUEST_M2F_01_PARTITION_WEAK_20261130.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedPartitionSobolev.lean)

## Checked statements

The construction uses the original global real compactly supported tests.
For each point $x$, let $J_x a$ be the uncut weighted jet of the test $a$
and let $v_x a$ be its value. For patch $i$, the localized jet is

$$
j_{i,x}a=\chi_i(x)J_xa+B_{i,x}v_xa.
$$

Here $B_{i,x}$ acts by the derivative of the cutoff at order one. Its
order-zero value is zero. The sum of the cutoff terms is zero. The local
coefficient map is $L_{i,x}a=R_{i,x}j_{i,x}a$, with reconstruction on
these images by $S_{i,x}$. `exists_patch_mem`,
`localized_eq_zero_off_patch`, `localizedJet_sum` and `reconstruct_sum`
prove coverage, the support property and the reconstruction of the original
jet. In an ordinary coordinate chart, `sum_fderiv_partition_zero` derives
cutoff derivative cancellation from the partition sum locally equal to one.

In `PartitionSobolevData.energy_bounds`, write $n=|\iota|$.
The constants $C_b$, $C_r$ and $C_s$ are `cutoffConstant`, `readConstant`
and `reconstructConstant`, respectively. For every point and every global
test the checked inequalities are

$$
\sum_i\lVert L_{i,x}a\rVert^2
  \le n[C_r(1+C_b)]^2 P_x(a,a),\qquad
P_x(a,a)\le n C_s^2\sum_i\lVert L_{i,x}a\rVert^2 .
$$

The forward proof uses $0\le\chi_i\le1$, the pointwise bound
$\lVert v_xa\rVert\le\lVert J_xa\rVert$, and the bounds on $B$ and $R$.
The reverse proof sums the reconstructed jets and uses the triangle
inequality and finite Cauchy–Schwarz. `norm_sq_test` identifies the squared
test norm with $\sum_i\int \lVert L_{i,x}a\rVert^2\,d\mu$.
`norm_sq_bounds` proves both estimates for the integrated norms with the
same constants. `completionEquiv` and its inverse satisfy
`completionEquiv_test` and `completionEquiv_symm_test` on all original
tests. `completedOperator_commutes` gives the square for any bounded
realization between two given integrated test completions.

The marked specialization uses `poleGaugePotentialPairing I e g δ`,
`poleGaugeTargetPairing I d e δ` and `poleGaugeVolume I e g`.
For source and target partition data $L,N$, the result has the following
type with `μ := poleGaugeVolume I e g`.

```lean
markedPartitionGaugeRealization d δ L N :
  L.Completion μ →L[ℝ] N.Completion μ
```

`markedPartitionGaugeRealization_commutes` proves that this map composed
with the source equivalence equals the target equivalence composed with
`markedGaugeRealization d e δ`. `markedPartitionGaugeRealization_test`
and `existsUnique_markedPartitionGaugeRealization` establish its unique
test action. Every source test $a$ is sent to the partition inclusion of
`poleGaugeDifferential I d e a`, including tests crossing the compact-core
overlap.

`MarkedCartesianAtlas.localizedPotentialJet` proves the Cartesian tail
Leibniz identity for the original marked potential coefficients.

$$
r\partial_i(\chi v_j)=\chi(r\partial_i v_j)+(r\partial_i\chi)v_j
$$

In `MarkedCartesianAtlas.eventually_localizedNegativeOutput`, one full
exterior works for every compact gauge test $a$ and real cutoff value
$c$. The signed three-coordinate readout of $cr$ times the actual negative
component of `poleGaugeDifferential I d e a` equals $c$ times the
established chiral rows on the uncut jet. This uses the positive normal germ
and the physical negative frame of the inverted chart.
[Marked realization](../../../../SmoothPoincare/MasterTwo/WeightedMarkedRealization.lean) ·
[Signed frame](../../../../SmoothPoincare/MasterTwo/WeightedSmoothNegativeFrame.lean)

## Evidence boundary and challenge

Concrete patch selection, smooth subordinate cutoffs, bounded derivatives,
common-to-local jet transforms with uniform bounds and patch pullback
densities are geometric inputs to `PartitionSobolevData`. Its readouts can
absorb the square-root density factors. Continuity and compact support of
local scalar pairings are also input. The Lean equivalence follows from
these data. Identifying a particular compact-core and cylinder atlas with
these data and the precise analytic spaces from Lockhart–McOwen (1.1) and
(1.3) is a separate step. The scientific exponent is $\sigma=-\delta$
and the end target uses the radius-scaled output. Complexification, the
analytic Fredholm import and midpoint arguments remain with their own
packets. [Lockhart–McOwen, §1, pp. 414–415](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=7) ·
[Scientific A1, weighted realization](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md)

For a local challenge at $x=1/2$, work in $(0,1)$ with the cutoffs $x$
and $1-x$ and the constant coefficient $3$. The original derivative
vanishes. The localized derivatives are $3$ and $-3$, so reconstruction
cancels them while the squared derivative energy adds $18$.
Weighting the uncut derivative by the partition factors gives zero
derivative energy in this example.

`lake build SmoothPoincare.MasterTwo.WeightedPartitionSobolev` passed.
`#check` reported the signatures above and `#print axioms` on the public
bounds, derivative identities, commutation and marked existence and
uniqueness reported only `propext`, `Classical.choice` and `Quot.sound`.
