# E03-V return · Physical values of completed potentials

30 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. The [frozen request](REQUEST_M2F_01_PARTITION_WEAK_20261130.md)
specifies GPT-6.2 Sol at ultra effort. Actual serving model and effort are
unavailable. Input checkout `bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113`,
the reviewed marked Sobolev test completion, and the frozen
[primal transposition interface](../../../../SmoothPoincare/MasterTwo/WeightedPrimalDistribution.lean)
(SHA-256 prefix `fc6d0dcc5c91`).

## Result

[WeightedPotentialRepresentative.lean](../../../../SmoothPoincare/MasterTwo/WeightedPotentialRepresentative.lean)
uses the original compact smooth potential tests and their original real
weighted Sobolev completion. Over the original sigma-compact puncture with
metric and positive marked radius as in the frozen module, the declaration
is the following, with `g` and `e` explicit in the compiled declaration.

```lean
exists_representsMarkedValue (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ A : (x : poleOpen p) → TangentSpace I x, RepresentsMarkedValue e δ z A
```

A geometric-rate approximation to `z` has summable Sobolev increments.
The scalar physical $L^2(dV_h)$ norm of a weighted value increment is
bounded by its Sobolev norm. The full norm has an additional nonnegative
covariant first-derivative term. Summing the scalar weighted lengths gives
an $L^2$ majorant and an almost-everywhere convergent series in each tangent
fibre. The proof uses the physical orthonormal identification pointwise and
uses continuity of the original smooth sections' physical inner products for
scalar measurability.

For one compact smooth covector test, the reciprocal-weighted physical
length of its raised field is continuous and compactly supported. Its
product with the majorant is integrable by Hölder. The physical pairing
against that test therefore converges by dominated convergence, with the
same approximating sequence for all covector tests. The resulting
`RepresentsMarkedValue` is the value hypothesis of the existing
transposition theorem.

## Challenge and remaining suppliers

At the midpoint $\delta=-3/2$, the normalization of the physical value
length against $dV_h$ is $r^{-1/2}$, whose square is $r^{-1}$. In the unweighted
test integral the reciprocal $r^{1/2}$ multiplies the compact test length.
This distinguishes the value slot from the first-derivative slot, whose
squared density at the midpoint is $r$. The original test integrals use no
cylindrical volume substitution. Smooth compact transposes for all negative
target tests, identification of the weak first derivative, and elliptic
regularity remain separate suppliers for the primal geometric midpoint
argument. [Scientific conventions, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility)

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedPotentialRepresentative`
completed successfully with 9,396 jobs under Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Module SHA-256 prefix
`8c5093264042`. A clean importing file replayed `#check` and
`#print axioms` and derived the zero physical integral for every supplied
compact transpose of a midpoint kernel vector via `RepresentsMarkedValue.transpose`.
Lean reported `propext`, `Classical.choice` and `Quot.sound`.
