# QAF-F10-E03f · Inverse pullback of the original cap

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The request selected GPT-6.2 Astra/ultra as lead
and GPT-6.2 Sol/ultra for this E packet. Actual serving model and reasoning
effort are unavailable. Starting checkout `e44375e3bdc378bc534a2daac6aba6292cf1b181`.
The source is `lem:ball-match`, Git blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Frozen request](REQUEST_INVERSE_COLLAR_CAP_20261201.md) · [Manuscript section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

## Checked declarations

`SmoothPoincare.QAF.collarInverseCap A φ` is the Cartesian coefficient field
`x ↦ (A (φ x)).compContinuousLinearMap (fderiv ℝ φ x)`.
`collarInverseCap_spec` takes the open cap domain `U`, smoothness and
positive curvature of `A` there, and a supplied smooth Euclidean
diffeomorphism `φ` fixed off a compact set `K` inside the open band
`|‖x‖ − s| < 2*d ⊆ U`, with `2*d < s`. It proves `MapsTo φ U U`,
smoothness of the pullback on `U`, equality of its full derivative with
the pullback of `extDeriv A`, and positive square everywhere on `U`.
The full Cartesian covectors agree throughout `‖x‖ < s − 2*d`, yielding
the germ at zero. The band containment and strict center bound suffice
for these conclusions. [Checked source](../../../../SmoothPoincare/QAF/CollarInverseCap.lean)

`orientedSquare_compContinuousLinearMap` gives the exact signed density
factor `L.toLinearMap.det` for the pullback by `L`. It combines wedge
naturality with the alternating top-form formula in the existing positive
Euclidean basis. The positivity proof applies the pinned
`Diffeomorph.det_fderiv_pos_of_eqOn_compl_isCompact` to the supplied
diffeomorphism. Injectivity prevents a point of `U` from mapping into
its fixed complement. On the inner ball the diffeomorphism and its
derivative agree locally with the identity. [Square conventions](../../../../SmoothPoincare/QAF/ShellEstimate.lean)

## Replay

From `formalization/`, `lake build SmoothPoincare.QAF.CollarInverseCap`
and `lake env lean /tmp/qaf_e03f_replay.lean` succeeded under Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The replay
runs `#check` and `#print axioms` on the three declarations above and
`#print` on the coefficient field and its specification. All three
axiom audits report `[propext, Classical.choice, Quot.sound]`. A separate
example in the replay bundles the transported field using
`openCartesianForm` and checks its exact coefficients and positive
curvature on the original open domain. [Bundling API](../../../../SmoothPoincare/QAF/DyadicAnnulusForms.lean)

The inverse cap implication is complete for the supplied diffeomorphism.
The matching theorem obtains that diffeomorphism from the supported Moser
flow and checks curvature agreement with the same exterior on the working
collar. [Owner register](../02_REGISTER.md)
