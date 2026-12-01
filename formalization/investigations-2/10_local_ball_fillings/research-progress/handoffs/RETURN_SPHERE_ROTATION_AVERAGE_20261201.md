# QAF-F10-E01 · The endpoint Haar average

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This fixed E packet was routed as GPT-6.2 Sol/ultra.
Actual serving settings are unavailable. Checkout
`d3fa7e63d60ac67cf512656853734559a4a3b49c`. The manuscript input SHA-256
is `089ddc9541a3f53bdc51e43c071a80da7e3a2e41a159db921784aeb7ef478936`.
The spin input was the working `SpinRotation.lean` with SHA-256
`548bffeb2b36a9595249e6ef04316085fa7ac769733959bdfe2d6d647d5eb974`.
[Manuscript, lem:ball-average](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex#L19) · [Spin rotation input](../../../../SmoothPoincare/QAF/SpinRotation.lean)

`RoundRotation.endpointAverage_eq_zero_of_evaluation` proves vanishing
of an alternating map whose evaluations are the scalar integrals of the
actual pullbacks by $y\mapsto p_1yp_2$ in `pairHaar`. Given $x\ne0$ and
a unit quaternion $h$, the pair $(xh^{-1}x^{-1},h)$ fixes $x$. The
translation used in the integral is right translation in the left factor
and left translation in the right factor. The corresponding measures are
`unitHaar.inv` and `unitHaar`. The resulting integral invariance is
proved using the product of the two measure-preserving translations.
[SphereRotationAverage.lean](../../../../SmoothPoincare/QAF/SphereRotationAverage.lean)

Left multiplication by $x$ transports the basis $(1,i,j,k)$ to a basis
at $x$. The two stabilizers corresponding to $i$ and $j$ act on it
by the signs $(+,+,-,-)$ and $(+,-,+,-)$. For any two distinct basis
vectors at least one of these two pairs of signs is opposite. Invariance
and alternation then force every basis evaluation to vanish, including
the repeated-index evaluations. `Module.Basis.ext_multilinear`
extends this to the full alternating map.
[SphereRotationAverage.lean](../../../../SmoothPoincare/QAF/SphereRotationAverage.lean)

`RoundRotation.endpointAverage_eq_zero_of_integrable` applies this
argument to the Bochner integral of `endpointPullback`. Evaluation in
each tuple commutes with integration by a continuous linear map.
`RoundRotation.endpointAverage_eq_zero` supplies integrability from
continuity of the coefficient field along the orbit
$p\mapsto B(p_1xp_2)$ of the specified point. This continuity requirement
allows a field defined smoothly away from the origin to be used at every
nonzero base point. The proof uses the operator-norm topology of the
alternating maps and the compact product of the two unit groups.
This packet supplies the endpoint vanishing in the averaging argument.
The construction and differentiated bound for the homotopy integral have
their own dependencies. [SphereRotationAverage.lean](../../../../SmoothPoincare/QAF/SphereRotationAverage.lean)

From `formalization/`, `lake build +SmoothPoincare.QAF.SphereRotationAverage`
and the public import via `lake env lean --stdin` passed. The audit checked
`endpointLinear_apply`, `endpointPullback`, `endpointAverage_eq_zero_of_evaluation`,
`endpointAverage_eq_zero_of_integrable` and `endpointAverage_eq_zero`.
All five report exactly `[propext, Classical.choice, Quot.sound]`.
Pins are Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Manifest](../../../../lake-manifest.json)
