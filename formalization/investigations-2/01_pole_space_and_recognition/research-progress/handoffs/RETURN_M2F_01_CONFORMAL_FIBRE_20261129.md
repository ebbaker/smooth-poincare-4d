# M2F-01-E01 · Conformal change of the covariant fibre

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This is the bounded E packet with its input, method
and statements fixed by the lead decision. The frozen packet specifies
Sol 6.2 at ultra effort. Actual serving model and effort are unavailable.
Baseline `be008c4eaaf8a5f3951d28c637f783f69ef3fef0`. Pinned Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`,
and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Frozen conventions](../../brainstorm/notes/B01_CONFORMAL_MARKED_CHART_20261129.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/ConformalFibreScale.lean)

## Fibre calculation

For a bilinear form `B` over a commutative ring, equality of the degree-`n`
forms reduces to their values on decomposable wedges in both slots. The
pinned `exteriorPower.pairingDual_ιMulti_ιMulti` evaluates that pairing by
the determinant of the `n`-by-`n` matrix of entries of `B`. By
`Matrix.det_smul`, multiplying `B` by `c` multiplies the determinant by
`c ^ n`, including degree zero. This gives the equality of bilinear maps
without finite-dimensionality, symmetry or nondegeneracy assumptions.

For any real `t` and original `PoleFibreScale s`, `s.conformal t` has
cometric `exp (-(2*t)) • s.dualMetric` on the same real covector space.
The factor is positive and nonzero, so the cometric is positive symmetric
and nonsingular. The inverse volume applies `s.volume.symm` after
multiplying the scalar by `exp (4*t)`. In particular the signed unit top
tensor is `exp (4*t) • s.volume.symm 1`. Its squared norm is one because
the new top metric contributes `exp (-8*t)` and the two arguments
contribute `exp (8*t)` together. The volume functional itself acquires
the reciprocal factor.

The degree-two metric and the signed wedge functional both acquire
`exp (-(4*t))`. The defining star equation expresses the wedge
functional as the exterior metric applied to the star. Cancelling the
positive exponential in this equation and using injectivity of the
original exterior metric identifies the two linear equivalences. This
also identifies the negative residue submodules as kernels. The packet
is fibrewise. It supplies the exact scale equations for the comparison
between actual smooth representatives and their top tensors. The
fixed-solution asymptotic residue transformation requires the marked
asymptotic comparison in the manuscript. [Pole proposition and proof](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

## Public interface

All names are in `SmoothPoincare.MasterTwo`.

| Declaration | Checked statement |
| --- | --- |
| `exteriorPower_bilinForm_smul` | `(c • B).exteriorPower n = c ^ n • B.exteriorPower n` for every module over a commutative ring |
| `PoleFibreScale.conformal` | `(s : PoleFibreScale) → (t : ℝ) → PoleFibreScale` |
| `PoleFibreScale.conformal_dualMetric` | `(s.conformal t).dualMetric = Real.exp (-(2 * t)) • s.dualMetric` |
| `PoleFibreScale.conformal_volume` | `(s.conformal t).volume x = Real.exp (-(4 * t)) * s.volume x` for every top tensor `x` |
| `PoleFibreScale.conformal_unitVolume` | `(s.conformal t).volume.symm 1 = Real.exp (4 * t) • s.volume.symm 1` |
| `PoleFibreScale.conformal_exteriorMetric` | `(s.conformal t).dualMetric.exteriorPower n = Real.exp (-(2 * (n : ℝ) * t)) • s.dualMetric.exteriorPower n` |
| `PoleFibreScale.conformal_wedgePairing` | `wedgePairing (s.conformal t).volume h x y = Real.exp (-(4 * t)) * wedgePairing s.volume h x y` for degree-two tensors `x`, `y` and the rank identity `h` |
| `PoleFibreScale.conformal_star` | `(s.conformal t).star = s.star` |
| `PoleFibreScale.conformal_negativeResidue` | `(s.conformal t).negativeResidue = s.negativeResidue` |

## Verification

`lake build SmoothPoincare.MasterTwo.ConformalFibreScale` succeeded in
2,566 jobs. A scratch module imported the target and ran `#check` and
`#print axioms` on all nine names. Each reported `propext`,
`Classical.choice`, and `Quot.sound`. The module SHA-256 is
`eac08b23e7b5aa30dea62460f820a996e42cd4acfe831185c49539d07200fa27`.
