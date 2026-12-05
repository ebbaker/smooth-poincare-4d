import SmoothPoincare.Master3.RealTime.SmoothMeanTrace
import SmoothPoincare.Master3.RealTime.TwistorCritical

/-! # Residual vanishing from smooth conformal tests

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026,
using the bounded `gpt-6.2-sol` / ultra configuration at `1c7c4dc8b301`.

In Theorem `thm:critical` of `inertial_twistor_energy.tex` (SHA-256 prefix
`8cddb6a89115`), the centered tests in `eq:conf-diff` give the normalized
trace in `eq:intro-trace`. At a zero of the spinor density this trace forces
the residual density to vanish. The argument uses continuity of both
densities, as at the spatial `C¹` limit in Theorem `thm:windows`.
-/

open MeasureTheory
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.RealTime

/-- Smooth conformal stationarity tests and a zero of the normalized spinor
density force a nonnegative residual density to vanish everywhere. -/
theorem residual_eq_zero_of_smooth_conformal_tests
    {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]
    (d s : M → ℝ) (hd : Continuous d) (hs : Continuous s)
    (hV : 0 < μ.real Set.univ) (hd0 : ∀ x, 0 ≤ d x)
    (hsunit : (∫ x, s x ∂μ) = 1) (hzero : ∃ x, s x = 0)
    (htest : ∀ f : M → ℝ, ContMDiff I 𝓘(ℝ, ℝ) ∞ f →
      (∫ x, (f x - (∫ y, f y ∂μ) / μ.real Set.univ) *
        (3 * d x - 5 * (∫ y, d y ∂μ) * s x) ∂μ) = 0) :
    ∀ x, d x = 0 := by
  let lam := ∫ y, d y ∂μ
  let q : M → ℝ := fun x => 3 * d x - 5 * lam * s x
  have hq : Continuous q := (continuous_const.mul hd).sub (continuous_const.mul hs)
  have hIntegral : (∫ x, q x ∂μ) = -2 * lam := by
    have hd3 : Integrable (fun x => 3 * d x) μ :=
      (continuous_const.mul hd).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    have hs5 : Integrable (fun x => 5 * lam * s x) μ :=
      (continuous_const.mul hs).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    change (∫ x, 3 * d x - 5 * lam * s x ∂μ) = -2 * lam
    rw [integral_sub hd3 hs5]
    simp only [integral_const_mul, hsunit, mul_one]
    change 3 * lam - 5 * lam = -2 * lam
    ring
  have hmean := eq_mean_of_smooth_meanZero_tests I μ q hq htest
  apply residual_eq_zero_of_conformalTrace μ d s hV hd0 _ hzero
  intro x
  have hx := hmean x
  rw [hIntegral] at hx
  change 3 * d x - 5 * lam * s x = -2 * lam / μ.real Set.univ at hx
  change 3 * d x = lam * (5 * s x - 2 / μ.real Set.univ)
  calc
    3 * d x = -2 * lam / μ.real Set.univ + 5 * lam * s x := sub_eq_iff_eq_add.mp hx
    _ = lam * (5 * s x - 2 / μ.real Set.univ) := by ring

end SmoothPoincare.Master3.RealTime
