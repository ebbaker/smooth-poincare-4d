# QAF-F07-B01/E01 normalized real curvature return

Prepared for Edward B. Baker III on 1 December 2026 (America/New_York) with
OpenAI Codex assistance. The bounded execution helper was routed to
`gpt-6.2-sol` at ultra effort. The input checkout was `d3a456c`.
The Lean toolchain is `leanprover/lean4:v4.35.0-rc3`, with mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Module](../../../../SmoothPoincare/QAF/RealCurvature.lean) ·
[Plan](../../research-plan/02_PLAN.md) · [Register](../02_REGISTER.md)

## Checked declarations

Equation `eq:end` specifies `(12 − 34)/√2` in one-based raw inverted
coordinates. Lean uses `Fin 4` and the standard Euclidean basis in increasing
order, so the pairs are `01` and `23`. The checked manuscript digest is
`5f055ec9db1f9be3fcf29da75bc5a99f22000d3fdcfcdde86873a16dc8cea2e7`.
The corresponding transport paragraph records the reflection and constant
normalization relative to its positive chart. Its digest is
`7d03afb38ea153b0f099abb906ad9e3caae583aabfb24cd8bf7708f521d3b553`.
[Marked model, eq. end](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) ·
[Transport, flat equation](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_transport.tex)

- `rawBeta` is a real continuous alternating two-form on `PoleModel`.
  `rawBeta_coefficients` evaluates it on the six pairs `01,02,03,12,13,23`
  and returns `![1/√2, 0, 0, 0, 0, -(1/√2)]`.
- `rawLambda` is a smooth `DifferentialForm 𝓘(ℝ, PoleModel) PoleModel 1`.
  For every `x v : PoleModel`, `rawLambda_apply` gives
  `rawLambda x ![v] = rawBeta ![x, v] / 2`. For every `x`,
  `rawLambda_exteriorDerivative` gives `rawLambda.exteriorDerivative x = rawBeta`.
  The proof uses the exterior derivative adapter for smooth model forms and
  alternatization of the curried two-form, which multiplies by two.
  [Adapter](../../../../SmoothPoincare/MasterTwo/CompactHodgeChartDescent.lean) ·
  [Existing alternatization calculation](../../../../SmoothPoincare/MasterTwo/LocalTwoFormPrimitive.lean)
- `rawBeta_wedge_self` evaluates the continuous shuffle wedge
  `rawBeta ∧ rawBeta` on the increasing Euclidean basis and gives `-1`.
  `rawLambda_curvature_wedge_self` gives the same evaluation for the wedge of
  the actual differential-form exterior derivatives at every point.
  [Determinant bridge and wedge normalization](../../../../SmoothPoincare/MasterTwo/GeometricWedgePairing.lean) ·
  [Cartesian top coefficient](../../../../SmoothPoincare/MasterTwo/WeightedFlatProjection.lean)
- `rawBeta_wedge_self_inversion` evaluates that wedge on the images of the same
  basis vectors under the actual `fderiv ℝ poleInversion y) and gives
  `-(LinearMap.det (fderiv ℝ poleInversion y).toLinearMap)`.
  `rawBeta_wedge_self_inversion_pos` gives strict positivity for every
  `y ≠ 0` by the inherited determinant inequality. This is the sign in the
  original positive coordinates.
  [Inversion determinant](../../../../SmoothPoincare/MasterTwo/PoleInversion.lean)

## Replay

From `formalization/`, `lake env lean SmoothPoincare/QAF/RealCurvature.lean`
exited zero and `lake build +SmoothPoincare.QAF.RealCurvature` succeeded.
A separate temporary Lean file imported the built module and ran `#check`
on both definitions and the seven theorems above. Each theorem's
`#print axioms` reports exactly `[propext, Classical.choice, Quot.sound]`.

The return covers the normalized local end model. The overlap gauge
equivalence, differentiated cutoff, global marked primitive and curvature
extension remain with their separate packets. Independent replay and
shared package integration remain with the lead.
