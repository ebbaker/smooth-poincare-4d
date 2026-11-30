# E03-T return · Cartesian target pairing on the marked exterior

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested for the bounded
packet. Actual serving model and effort are unavailable. Input checkout
`4e46d2c58e5fdded6d50076cd8091a3a7510e998`.
[Request](REQUEST_M2F_01_MARKED_NORMS_20261130.md) ·
[B02 derivation](../../notes/B02_PHYSICAL_REALIZATION_20261130.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedMarkedTargetNorm.lean)

Let `A` be the actual Cartesian atlas into the marked puncture and
`u=(u₀,u₂)` a global smooth compactly supported scalar and negative
two-form test. `markedTargetForm` pulls `u₂` back by the atlas
differential. Pullback smoothness on the open subtype and identity
tangent coordinates there give continuity of the actual six Cartesian
coefficients. The target domain retains its original signed chirality
and the physical fibre metric uses the same conformal end representative.

`markedTargetForm_pairing` identifies the full physical bilinear pairing
with the six-by-six matrix of minors of the inverse Cartesian Gram.
The identity uses all entries, including the off-diagonal ones. The
generic finite-dimensional expansion
`formPairing_eq_exteriorContraction` is now public in
`WeightedNegativeTargetEnergy.lean`.

Write `r = ‖x‖` and `ρ = sqrt(det G)`. The Cartesian product pairing
uses the scalar `r u₀(A.param x)` and all six coefficients of the
pulled-back form multiplied by `r`. It pairs them by the ordinary
Euclidean product and multiplies by `r⁻⁴ (r⁻ᵟ)² / ρ` against physical
volume. Thus the density cancels in the change of variables to the
cylinder measure. The exponent identity
`(r⁻ᵟ)² r² = (r⁻⁽ᵟ⁻¹⁾)²` matches the physical target weight.

`markedTargetEndPairing_exists_exterior` supplies continuity and both
factor-four squared-norm comparisons on one full exterior for every weight and
all target tests. The Gram-minor contraction and density each admit
factor-two comparisons uniformly there. The target overlap and
transport through the dense test inclusions are separate integration
steps.

As a separate rational matrix check, setting `G₀₁=G₁₀=1/2` and all
diagonal entries to one, with the other off-diagonal entries zero, gives
the `(02,12)` two-form Gram entry `-2/3`. The check detects treating the
physical two-form pairing as diagonal in the raw Cartesian coefficients.

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedMarkedTargetNorm` completed
4,342 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A scratch import checked the
nine new public declarations and the newly exposed expansion, and printed
only `propext`, `Classical.choice`, and `Quot.sound` for each.
