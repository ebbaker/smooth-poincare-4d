# QAF-F08-B01/E01 north-axis curvature bridge

Prepared for Edward B. Baker III on 1 December 2026 (America/New_York) with
OpenAI Codex assistance. The execution helper was routed to `gpt-6.2-sol`
at ultra effort. The input checkout was `d3a456c`, together with the current
QAF-F07 normalized model and QAF-F08 north-axis returns. The pinned Lean
toolchain is `leanprover/lean4:v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Module](../../../../SmoothPoincare/QAF/NativeCurvature.lean) ·
[North-axis return](RETURN_NORTH_AXIS_20261201.md) ·
[Normalized model return](../../../07_quaternionic_transport/research-progress/handoffs/RETURN_RAW_MODEL_20261201.md)

## Checked declarations

The north overlap uses the ordered receiving frame \((X,Y,\xi,\eta)\)
and its Euclidean Hodge star. The native transport input has SHA-256
`0a1dfee351fd94025e76c83dd2e179c7e0159c066a17186c6a2c2daf12768589`.
[Native transport, the north overlap](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/native_transport.tex)

- `rawBeta_toLp_eq_nativeNorthRawBeta` gives
  `rawBeta ![WithLp.toLp 2 a, WithLp.toLp 2 b] = nativeNorthRawBeta a b`
  for every pair of real four-component vectors. It evaluates the determinant
  pairing for the two terms of the normalized form.
- `nativeNorthPulledBackBeta D` is the actual continuous alternating pullback
  through `D` with Euclidean coordinate identifications.
  `nativeNorthPulledBackBeta_projection` supplies
  `D = fderiv ℝ nativeNorthMap (nativeNorthAxis h)`. For every `0 < h < 1`
  the entire negative projection, transported back from the six coefficients
  by `flatCoordinateFormEquiv.symm`, equals
  `nativeNorthAxisCoefficient h • rawBeta` in the receiving coordinates.
  The coefficient is strictly negative. The proof uses the checked diagonal
  derivative and scalar sign from `nativeNorthStarDefect`.

## Replay

From `formalization/`, `lake env lean SmoothPoincare/QAF/NativeCurvature.lean`
exited zero and `lake build +SmoothPoincare.QAF.NativeCurvature` succeeded.
A temporary Lean file imported the built module and checked the three
declarations above. Each `#print axioms` reports exactly
`[propext, Classical.choice, Quot.sound]`.

The calculation identifies the projected tensor for the north-axis chart
formula. Physical overlap at the held tail uses the separate radius
witness. The open-box square bound, the full marked atlas and the other
native overlaps remain separate obligations.
