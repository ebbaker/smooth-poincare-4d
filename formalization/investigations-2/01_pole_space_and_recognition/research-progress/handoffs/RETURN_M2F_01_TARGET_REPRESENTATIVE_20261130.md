# E03-Y return · Physical representatives for completed target vectors

30 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. This is the bounded execution packet in the
[frozen request](REQUEST_M2F_01_PARTITION_WEAK_20261130.md). The request
specifies GPT-6.2 Sol at ultra effort. Actual serving model and effort are
unavailable. Input checkout `bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113`,
with frozen Lean inputs `WeightedMarkedWeakDomain` (SHA-256 prefix
`978407c7012e`), `WeightedPunctureCompletionTarget` (`98a14ce288ab`)
and `WeightedEndDual` (`5ba3bf14bacc`).

## Result

[WeightedTargetRepresentative.lean](../../../../SmoothPoincare/MasterTwo/WeightedTargetRepresentative.lean)
uses the existing marked physical measure, real scalar and negative
two-form tests, and the original Hilbert completion. With the manifold,
Hodge contract, positive marked radius and sigma-compact puncture implicit
as in the frozen modules, the declarations have these types. The midpoint
application also carries the existing `I.Boundaryless` hypothesis.

```lean
exists_poleGaugeWeakRepresentative (δ : ℝ)
    (y : PoleGaugeL2Completion I d e δ) :
    ∃ (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm),
      PoleGaugeWeakRepresentative d e δ y f β

markedGauge_midpoint_adjoint_of_physical_weak
    (vanish : ∀ f β, IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
      ∀ᵐ x ∂poleGaugeVolume I e g, f x = 0 ∧ β x = 0) :
    (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥
```

For each vector, choose a geometric-rate approximation by original tests.
The ordinary scalar `L²(dμ)` norm of each increment's fibre length
multiplied by $r^{-\delta-1}$ equals the original Hilbert norm of that
increment. The sum of these lengths is in `L²` and is finite pointwise
almost everywhere. At each such point positivity and finite-dimensionality
bound the coordinate norm by a pointwise multiple of the physical fibre
norm, which makes the increment series converge in the fibre. The negative star
condition passes to the limit at the same point. Limits of scalar slots
and of the physical pairings against smooth two-forms give the required
a.e. measurability.

Multiplying the limiting scalar and form by $r^{-2\delta-2}$ gives the
physical-volume representative. The complementary weight is
`endAdjointWeight δ = -3 - δ`. Its cylindrical coefficient length equals
$r^2$ times the original $r^{-\delta-1}$-normalized length, so squaring
and multiplying by the cylindrical density $r^{-4}$ gives the proved
physical $L^2$ mass. The $L^2$ majorant and fibre Cauchy–Schwarz give
integrability and dominated convergence against every original target
test. This pairs on the same orientation, metric and puncture as the
scientific adjoint in [E01_A1 §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility).

## Challenge and remaining suppliers

At `δ = 0`, the Hilbert target integrand has physical density $r^{-2}$.
A raw limiting Hilbert field must therefore be multiplied by $r^{-2}$ in
each slot before pairing against physical volume. The smooth bridge in
`WeightedMarkedWeakDomain` goes in the other direction and multiplies
physical tests by $r^2$. The constructions therefore cancel. At
`δ = -3/2`, the corresponding factors are $r$ and $r^{-1}$.
For the geometric argument, instantiate the second theorem with weak
midpoint vanishing for the original physical tests and measure. Weak
regularity, the geometric midpoint vanishing, and the separate Fredholm and
stability inputs remain suppliers.

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedTargetRepresentative` completed
successfully with 4,240 jobs under Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Module SHA-256 prefix
`e005e5a8531e`. A clean importing file replayed `#check` and
`#print axioms` for both declarations. Lean reported `propext`,
`Classical.choice` and `Quot.sound` for each.
