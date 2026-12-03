# 14-E08 · Scalar slicing on a round four-ball

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded worker was configured for GPT-6.2 Sol at ultra effort. Effective serving variant, effort and tier are unavailable. Input checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`. SHA-256 prefixes are request `7a5d6a395b2d`, coordinate split `9e7b2aae35a6`, and master R04 derivation `0f371b2609f1`. [Frozen request](REQUEST_14_ROUND_STOKES_20261203.md) · [Coordinate split return](RETURN_14_ROUND_COORDINATE_SPLIT_20261203.md) · [Master R04 proof](../../../../../papers/master-2/notes/M2C_FINITE_VOLUME_AT_A_TAME_PUNCTURE_20261203.md)

`SmoothPoincare.QAF.integral_ball_fderiv_coord` quantifies over `i : Fin 4`, `f : EuclideanSpace ℝ (Fin 4) → ℝ`, `hf : ContDiff ℝ 1 f` and `R : ℝ`. In the checked type, the integral of `fderiv ℝ f x (EuclideanSpace.single i 1)` over the open four-ball equals the integral over the open Euclidean three-ball of

```lean
f (roundCoordInsert i (Real.sqrt (R ^ 2 - ‖y‖ ^ 2)) y) -
  f (roundCoordInsert i (-Real.sqrt (R ^ 2 - ‖y‖ ^ 2)) y)
```

The measures are the standard Euclidean Lebesgue measures on both balls. The derivative restricted to the compact closed ball is integrable by continuity. The open-ball indicator pulls back through the measure-preserving insertion, so Fubini applies for product three-dimensional and one-dimensional Lebesgue measure. The norm-square identity identifies each fiber over the projected open ball as the interval with the displayed endpoints, and the fibers outside that projection are empty. One-dimensional Lebesgue measure ignores the endpoints. The interval fundamental theorem with the derivative along the inserted coordinate gives the upper value minus the lower value. Both open balls are empty for nonpositive radius. [RoundBallSlicing.lean](../../../../SmoothPoincare/QAF/RoundBallSlicing.lean)

`lake env lean SmoothPoincare/QAF/RoundBallSlicing.lean` and `lake build +SmoothPoincare.QAF.RoundBallSlicing` passed. An importing file printed the exact theorem type and reported axioms `[propext, Classical.choice, Quot.sound]`. Its sign and normalization control takes the scalar to be coordinate projection at `i`. Lean obtains the four-ball volume as the integral of twice the nonnegative endpoint over the projected ball. Lean `v4.35.0-rc3` reports commit `470d5ce1400764999581fd26d5d72b00d990b0f4` and mathlib is pinned at `c55e6e786f49471c72fbddbec5415808896aec1e`.
