# E return · Marked exponential chart and orientation

Prepared for Edward B. Baker III on 29 November 2026 (America/New_York) with
OpenAI Codex assistance. The serving model and effort are unavailable to the
packet worker. Input baseline is `be008c4eaaf8a5f3951d28c637f783f69ef3fef0`
and the [frozen B01 conventions](../../brainstorm/notes/B01_CONFORMAL_MARKED_CHART_20261129.md).
The target is the oriented orthonormal normal coordinate in the pole-space
proposition of [Master 2](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex).

## Smooth chart on the original manifold

[PositiveNormalPoleChart.lean](../../../../SmoothPoincare/MasterTwo/PositiveNormalPoleChart.lean)
constructs `framedNormalPoleChart g p F : SmoothPoleChart I M p` for the
boundaryless smooth real four-manifold model with a Hausdorff tangent bundle,
the same smooth metric `g`, the original `p`, and a continuous linear frame
`F : PoleModel ≃L[ℝ] TangentSpace I p`. Orthonormality and positivity are
needed for the signed unit normalization below. The chart construction and
derivative formula hold for any invertible real frame.

The pinned `normalChartAt` is a C¹ partial diffeomorphism. The construction
uses its actual exponential branch on the open ball of radius
`expMapC2Radius g p` in the reference model norm, and precomposes by `F`
before taking the inverse. The pinned
`expMap_contMDiffAt_infty_of_norm_lt_radius` and
`normal_chart_at_cont_mdiff_at_infty` give smoothness on that ball and its
exponential image. `NormalBallChart.restrictBall` packages these two
estimates as a smooth partial diffeomorphism. The private helper uses the
same forward and inverse functions as the C¹ branch with restricted domains.

- `framedNormalPoleChart_apply` gives `F.symm (normalChartAt g p q)`.
- `framedNormalPoleChart_symm_apply` gives `expMap g p (F z)` on the
  chart's target. `framedNormalPoleChart_symm_zero` gives its value `p`.
- `mfderiv_framedNormalPoleChart_symm_zero` gives the actual inverse
  differential `F.toContinuousLinearMap`.
  `mfderiv_framedNormalPoleChart_self` gives the forward differential
  `F.symm.toContinuousLinearMap`.
- `SmoothPoleChart.inverse_germ_of_germ_eq` transports agreement near
  `p` to agreement of the inverse maps near zero.
  `mfderiv_smoothPoleChart_symm_zero_of_normal_germ` transports the
  inverse differential to any separately marked smooth chart satisfying
  that full forward germ agreement.

## Original top tensor and sign

Write `d : RiemannianHodgeContract I g ν p s` for the contract on the
specified top form `ν` and original scale `s`. An independently given
`O : ManifoldOrientation I M 4` enters through its orientation in the
actual tangent space at the same `p`. `poleFrameBasis F` is the image of
the standard Euclidean basis in that space. `poleTopFrameValue ν F`
evaluates `ν p` on this frame in the degree indexing of the existing
covariant top tensor.

- `RiemannianHodgeContract.poleTopOrientation` constructs the oriented ray
  from the specified nonzero top form, independently of `O` and `F`.
  `RiemannianHodgeContract.poleTopOrientation_eq_iff` proves that its
  equality with `O.orientation p` is equivalent to strictly positive
  evaluation of `ν p` on any supplied `O`-positive frame. The proof
  compares the ray of `ν p` with the ray of the basis determinant.
- `RiemannianHodgeContract.poleTopFrameValue_sq` uses the hypothesis
  `g.inner p (F u) (F v) = inner ℝ u v` for every pair of model vectors.
  The sharp map sends the dual frame to the original frame. The
  determinant of the dual Gram matrix is one, so the square of the
  signed coefficient is one by `s.volume_unit`.
  `RiemannianHodgeContract.poleTopFrameValue_eq_one_iff` combines that
  unit law with the orientation test. The coefficient is +1 exactly
  when the specified top form induces `O.orientation p` on this
  positive orthonormal frame.
- `RiemannianHodgeContract.poleVolume_pullback` identifies the continuous
  alternating pullback of the bridge of `s.volume.symm 1` with the
  pullback of `ν p` along `F`.
  `RiemannianHodgeContract.framedNormalPoleChart_volume_pullback` makes
  that comparison using the actual inverse differential of the
  exponential chart at zero.

This packet checks a local result at the marked pole for the supplied
frame. Positive frame existence, transition between conformal normal
charts, and the fixed solution's asymptotic coefficient are separate
statements.

## Checks

`lake build +SmoothPoincare.MasterTwo.PositiveNormalPoleChart` passed with
4,132 jobs under Lean `4.35.0-rc3), mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A separate file importing
only this module ran `#check` and `#print axioms` on all 16 declarations
above. Each depends only on `propext`, `Classical.choice` and
`Quot.sound`. Independent acceptance belongs to the lead review.
