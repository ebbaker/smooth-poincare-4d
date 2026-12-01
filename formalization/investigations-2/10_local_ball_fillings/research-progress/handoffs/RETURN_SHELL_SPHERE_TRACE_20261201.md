# QAF-F10-E01b/E02 · The inner trace of the measured shell

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This fixed E packet was routed as GPT-6.2 Sol/ultra.
Actual serving settings are unavailable. Checkout
`d3fa7e63d60ac67cf512656853734559a4a3b49c`. The manuscript input
`ball_filling.tex` matches the series SHA-256
`089ddc9541a3f53bdc51e43c071a80da7e3a2e41a159db921784aeb7ef478936`.
The relevant source is the first step of Proposition `prop:shell` and its
input to Lemma `lem:ball-average`. [Manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex#L45) · [Plan](../../research-plan/02_PLAN.md)

For the specified ordinary chart $C$, twice-punctured primitive $E$ and
constant Cartesian two-form $F_0$, `OrdinaryCut.shellSphereError` is the
smooth angular two-form $j_s^*(F_e-F_0)$ on the entire unit sphere. The
exterior term is exactly `C.wholeTrace hs hball E`. The comparison term
pulls back the constant Euclidean section using $j_s(n)=s n$.
The pullback of the constant section is closed, and the actual exterior
trace is the exterior derivative of the pulled-back primitive.
`OrdinaryCut.shellSphereError_closed` gives the exterior derivative of
the difference as zero. [ShellSphereTrace.lean](../../../../SmoothPoincare/QAF/ShellSphereTrace.lean)

`OrdinaryCut.mfderiv_sphereMap` differentiates the actual sphere map as
the inverse-chart derivative at $s n$ composed with $d j_s$. It uses the
identity differential for inclusions of the original open submanifolds.
`mfderiv_shellSphereParameter` gives $d j_s=sJ$ where $J$ is the derivative
of the Euclidean unit-sphere inclusion. Thus
`OrdinaryCut.shellSphereError_apply` evaluates the difference as
$s^2(F_e(s n)-F_0)(J u,J v)$ for every angular point and pair of tangent
vectors. `OrdinaryCut.shellSphereError_bound` applies the Cartesian
alternating-map operator norm and gives
$|\omega(n)(u,v)|\le s^2\varepsilon\|Ju\|\|Jv\|$.
[ShellSphereTrace.lean](../../../../SmoothPoincare/QAF/ShellSphereTrace.lean)

`OrdinaryCut.exists_shellSphereError_bound_of_qualifyingShell` uses the
original $s$, ball inclusion, $E$, $F_0$, nonnegative tolerance and strict
margin $(1+2\pi)\varepsilon< s_{\min}(F_0)$. The point $s n$ has radius
exactly $s$, so the measurement on the closed shell applies there. This
packet supplies the closed angular input and its bound. The
norm-controlled primitive, radial integration and positive replacement
remain separate suppliers. [ShellSphereTrace.lean](../../../../SmoothPoincare/QAF/ShellSphereTrace.lean)

From `formalization/`, the direct module check and
`lake build +SmoothPoincare.QAF.ShellSphereTrace` succeeded. Public import
replay with `lake env lean --stdin` checked the parameter, derivative and
closedness declarations, the four error declarations, and the qualifying
shell implication. All nine audited declarations use exactly
`[propext, Classical.choice, Quot.sound]`. Pins are Lean `v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Manifest](../../../../lake-manifest.json)
