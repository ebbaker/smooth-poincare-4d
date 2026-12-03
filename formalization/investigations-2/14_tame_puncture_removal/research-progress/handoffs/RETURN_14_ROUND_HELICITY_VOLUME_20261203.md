# 14-E08 · Physical curvature-square volume and outward helicity

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded worker was configured for GPT-6.2 Sol at ultra effort. Effective service telemetry is unavailable. Input checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`. SHA-256 prefixes are round Stokes request `7a5d6a395b2d`, Cartesian density module `891c4b4e9dde`, abstract shell budget module `9f2f5ed6de76`, and master R04 derivation `0f371b2609f1`. [Round Stokes request](REQUEST_14_ROUND_STOKES_20261203.md) · [Abstract shell budget](RETURN_14_E08_ROUND_SHELL_BUDGET_20261203.md) · [Master R04](../../../../../papers/master-2/notes/M2C_FINITE_VOLUME_AT_A_TAME_PUNCTURE_20261203.md)

## Actual measure and signed shell identity

`cartesianCurvatureSquareDensity a` evaluates the unhalved `d a ∧ d a` on the standard positively oriented orthonormal Cartesian frame of Euclidean four-space. `cartesianCurvatureSquareMeasure a` is Lebesgue measure with this density passed through `ENNReal.ofReal`. On each compact closed shell in the smooth open domain of the primitive, the density is continuous because it is the exterior derivative of the smooth helicity form evaluated on the fixed frame. Its restriction is integrable on the open shell. The signed real identity gives the actual square integral as outer minus inner outward helicity. When the density is nonnegative on the shell, this gives the shell mass using the same measure at every radius. [RoundHelicityVolume.lean](../../../../SmoothPoincare/QAF/RoundHelicityVolume.lean) · [RoundShellStokes.lean](../../../../SmoothPoincare/QAF/RoundShellStokes.lean)

For a fixed wall `R > 0`, `finiteCurvatureSquareVolume_iff_outwardFlux_lowerBound` requires a smooth primitive on one open set containing `{x | 0 < ‖x‖ ∧ ‖x‖ ≤ R}` and a nonnegative square there. It equates finite curvature-square mass of `roundShell 0 R` with one real lower bound for `outwardRoundFlux (cartesianHelicityForm a) r` at all `0 < r < R`. The measure is defined by the extended nonnegative integral and its mass on a shell uses values there. The local smoothness hypothesis also allows arbitrary values of the primitive at the puncture.

## Lower bounds at radii approaching zero

`outwardRoundFlux_cartesianHelicityForm_mono` gives the comparison at every `0 < r ≤ s ≤ R`. For distinct radii the real, signed shell identity shows that the difference is nonnegative. By this comparison, `finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound` equates finite mass with

```lean
∃ b : ℝ, ∀ r, 0 < r → r < R →
  ∃ s, 0 < s ∧ s ≤ r ∧ b ≤ outwardRoundFlux (cartesianHelicityForm a) s
```

The witness at `s ≤ r` transfers the same `b` to `r`. An all-radius bound supplies the converse by choosing `s = r`. The sparse-shell scaled gauge estimate supplies a separate mathematical task of obtaining such a uniform bound at some radii approaching the puncture.

## Verification

`lake build +SmoothPoincare.QAF.RoundHelicityVolume` passed after the sparse extension. Separate `lake env lean` audits via the module import and `import SmoothPoincare` printed all six exact theorem types and axiom lists. All six theorem proofs depend only on `propext`, `Classical.choice` and `Quot.sound`. The control chooses a primitive that is zero off the puncture and assigns an arbitrary one-form value at the puncture. With witnesses `s = r / 2` and lower bound zero the sparse theorem proves finite volume. Checked SHA-256 prefixes are `899da05d0441` for `RoundHelicityVolume.lean` and `04221436ac15` for `RoundShellStokes.lean`. Lean `v4.35.0-rc3` is pinned at commit `470d5ce1400764999581fd26d5d72b00d990b0f4` and mathlib at `c55e6e786f49471c72fbddbec5415808896aec1e`.
