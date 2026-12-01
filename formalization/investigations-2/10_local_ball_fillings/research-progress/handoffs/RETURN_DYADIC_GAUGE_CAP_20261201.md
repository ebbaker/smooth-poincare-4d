# QAF-F10-E02 gauge and Cartesian cap return

Prepared for Edward B. Baker III on 1 December 2026 (America/New_York) with
OpenAI Codex assistance. The helper was routed to `gpt-6.2-sol` at ultra
effort. Input checkout `a87852fc`, Lean `leanprover/lean4:v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The manuscript source is
`prop:shell` of `ball_filling.tex`, Git blob
`4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) ·
[Sole register](../02_REGISTER.md)

## Gauged shell

`OrdinaryCut.exists_dyadicCutoffPrimitive` takes the prescribed marked
exterior on the actual open dyadic shell, its cutoff-independent
curvature oscillation bound, and a smooth primitive of its curvature
error with the physical \(\pi s\varepsilon\) norm bound. Given the
strict \((1+2\pi)\varepsilon<m(F_0)\) margin, it constructs
\(\lambda_0+\chi a+d(\chi f)\), where \(f\) is the global shell gauge on
the simply connected annulus. The curvature retains the signed
\(d\chi\wedge a\) term. The norm of the actual differential of the
radial cutoff is at most \(2/s\), using the derivative of the Euclidean
norm away from zero. The positive square is measured in the ordinary
chart's ordered Euclidean frame. The primitive equals \(\lambda_0\) for
\(r<9s/8\) and equals the prescribed exterior primitive for \(15s/8<r\)
on the shell. Equality follows on both bands from equality of the
scalar gauge germs used for differentiation.
[Gauged shell](../../../../SmoothPoincare/QAF/DyadicGaugeCutoff.lean) ·
[Single-valued gauge](../../../../SmoothPoincare/QAF/DyadicGauge.lean) ·
[Cutoff and perturbation return](RETURN_DYADIC_PERTURBATION_20261201.md)

## Cartesian cap

`OrdinaryCut.exists_dyadicCoordinateCap` consumes the same exterior,
the full bound on its curvature in the ordinary chart, and the same
bundled shell primitive with its derivative and norm hypotheses. It
uses the coefficient equality for the actual exterior pullback to
apply the gauged shell result. It glues the inner Euler primitive and
gauged shell on two open subsets of the Cartesian ball at their
literal overlap. The returned `DyadicCartesianCap` is a smooth positive
primitive throughout the open ball of radius \(2s\), with literal
agreement with the specified exterior on \(15s/8<r<2s\). The theorem
also returns agreement with the Euler primitive throughout
\(r<9s/8\), including at zero. The shell primitive and its differential
and physical norm bound remain inputs to this return. The quantitative
lower density bound and the marked exterior application have separate
owners.
[Cartesian cap](../../../../SmoothPoincare/QAF/DyadicCoordinateCap.lean) ·
[Actual exterior coefficient](../../../../SmoothPoincare/QAF/DyadicAnnulusForms.lean) ·
[Marked cap interface](../../../../SmoothPoincare/QAF/DyadicMarkedCap.lean)

## Replay

From `formalization/`, `lake build +SmoothPoincare.QAF.DyadicCoordinateCap`
built both new modules. A separate `lake env lean` audit imported the cap
and checked its public type, the cutoff theorem, and the Cartesian
fiber adapter `OrdinaryCut.dyadicFormCurvature`. Each `#print axioms` reports
exactly `[propext, Classical.choice, Quot.sound]`.
