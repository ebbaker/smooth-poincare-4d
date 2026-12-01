# QAF-F10-E03b · Signed radial primitive

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The request selected GPT-6.2 Astra/ultra as lead
and GPT-6.2 Sol/ultra for this E packet. Actual serving model and reasoning
effort are unavailable. Starting checkout `e44375e3bdc378bc534a2daac6aba6292cf1b181`.
The source is `lem:ball-match`, Git blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Frozen request](REQUEST_TWO_SIDED_COLLAR_20261201.md) · [Manuscript section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

## Checked declaration

`SmoothPoincare.QAF.exists_collarRadialPrimitive` takes `0 < lo < s < hi`,
a smooth closed Cartesian two-form `B` on `cartesianAnnulus lo hi`, and
zero pullback along `shellSphereParameter s` on the entire unit sphere.
It returns the particular covector field `Θ = collarRadialPrimitive B s`.
The field is smooth and has `extDeriv Θ x = B x` at every point of the open
annulus. At every point of `‖x‖ = s` the full covector is zero. Throughout
the annulus it annihilates the Euler vector `x`, which spans the normal to
the radius level set. The theorem `collarRadialPrimitive_apply` identifies
evaluation on any Cartesian vector with the signed physical ray integral.
[Checked source](../../../../SmoothPoincare/QAF/CollarRadialPrimitive.lean)

The proof pulls `B` to the cylinder by `(x,t) ↦ t • cartesianDirection x`.
The spatial restriction at `s` vanishes by the full angular pullback
hypothesis. For any evaluation radius `r`, it chooses an auxiliary radius
in `(lo,r)` and uses interval additivity to rebase the signed integral.
The existing horizontal derivative identity computes the rebased initial
value's derivative, so the cylinder primitive theorem recovers both mixed
and spatial slots. Pullback by `x ↦ (x,‖x‖)` recovers `B` by the chain
rule. The added radial evaluation proof uses invariance of the direction
under positive scaling. [Polar calculus](../../../../SmoothPoincare/QAF/CartesianRadialPrimitive.lean) · [Cylinder calculus](../../../../SmoothPoincare/QAF/DyadicRadialPrimitive.lean)

## Replay

From `formalization/`, `lake build SmoothPoincare.QAF.CollarRadialPrimitive`
and `lake env lean /tmp/qaf_e03b_replay.lean` succeeded under Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The second
command imports only the public module and runs `#check` and `#print axioms`
on all nine public declarations, plus `#print` on `collarRadialPrimitive`
and `exists_collarRadialPrimitive`. Each axiom audit reports
`[propext, Classical.choice, Quot.sound]`.

The radial implication is complete. The matching theorem consumes this
primitive in the supported time-dependent Moser flow and then applies the
collar gauge to the transported cap. [Owner register](../02_REGISTER.md)
