import Mathlib.Analysis.Calculus.ContDiff.Defs
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Real.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.Prod
import SmoothPoincare.QAF.RoundCoordinateSplit

/-! # Scalar integration along a coordinate of a round four-ball

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
Coordinate insertion uses the Euclidean volume on each factor.
-/

open MeasureTheory Set Metric

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "V" => EuclideanSpace ℝ (Fin 3)

/-- The partial derivative along coordinate `i` integrates over the four-ball to the
upper endpoint minus the lower endpoint on each fiber over the three-ball. -/
theorem integral_ball_fderiv_coord (i : Fin 4) (f : E → ℝ) (hf : ContDiff ℝ 1 f) (R : ℝ) :
    (∫ x in ball (0 : E) R, fderiv ℝ f x (EuclideanSpace.single i 1)) =
      ∫ y in ball (0 : V) R, f (roundCoordInsert i (Real.sqrt (R ^ 2 - ‖y‖ ^ 2)) y) -
        f (roundCoordInsert i (-Real.sqrt (R ^ 2 - ‖y‖ ^ 2)) y) := by
  by_cases hR : 0 < R
  · let ins := roundCoordInsert i
    let g : E → ℝ := fun x => fderiv ℝ f x (EuclideanSpace.single i 1)
    have hvol := roundCoordInsert_measurePreserving i
    have hemb : MeasurableEmbedding (fun p : V × ℝ => ins p.2 p.1) :=
      (roundCoordSplit i).measurableEmbedding
    let b : Set E := ball 0 R
    let c : Set V := ball 0 R
    let cap : V → ℝ := fun y => Real.sqrt (R ^ 2 - ‖y‖ ^ 2)
    have hg : Continuous g := (hf.continuous_fderiv one_ne_zero).clm_apply continuous_const
    have hint : Integrable (b.indicator g) volume := by
      apply (integrable_indicator_iff measurableSet_ball).mpr
      exact (hg.continuousOn.integrableOn_compact (isCompact_closedBall 0 R)).mono_set
        ball_subset_closedBall
    have hp : Integrable (fun p : V × ℝ => b.indicator g (ins p.2 p.1))
        ((volume : Measure V).prod (volume : Measure ℝ)) :=
      (hvol.integrable_comp_emb hemb).mpr hint
    have hnorm (y : V) (t : ℝ) : ins t y ∈ b ↔ t ^ 2 + ‖y‖ ^ 2 < R ^ 2 := by
      change roundCoordInsert i t y ∈ ball 0 R ↔ _
      rw [mem_ball_zero_iff, ← sq_lt_sq₀ (norm_nonneg _) hR.le, roundCoordInsert_norm_sq]
    change (∫ x in b, g x) = ∫ y in c, f (ins (cap y) y) - f (ins (-cap y) y)
    rw [← integral_indicator measurableSet_ball, ← hvol.integral_comp hemb (b.indicator g)]
    change (∫ p : V × ℝ, b.indicator g (ins p.2 p.1)
        ∂(volume : Measure V).prod (volume : Measure ℝ)) = _
    rw [integral_prod _ hp, ← integral_indicator measurableSet_ball]
    apply integral_congr_ae
    filter_upwards with y
    have hc : y ∈ c ↔ ‖y‖ < R := mem_ball_zero_iff
    by_cases hy : y ∈ c
    · have hySq : ‖y‖ ^ 2 < R ^ 2 := (sq_lt_sq₀ (norm_nonneg y) hR.le).mpr (hc.mp hy)
      have rad : 0 ≤ R ^ 2 - ‖y‖ ^ 2 := sub_nonneg.mpr hySq.le
      have capNonneg : 0 ≤ cap y := Real.sqrt_nonneg _
      have capSq : cap y ^ 2 = R ^ 2 - ‖y‖ ^ 2 := Real.sq_sqrt rad
      have hmem (t : ℝ) : ins t y ∈ b ↔ t ∈ Ioo (-cap y) (cap y) := by
        rw [hnorm, mem_Ioo, ← abs_lt, ← sq_lt_sq₀ (abs_nonneg t) capNonneg, sq_abs, capSq]
        constructor <;> intro h <;> linarith
      have hfiber : (fun t => b.indicator g (ins t y)) =
          (Ioo (-cap y) (cap y)).indicator (fun t => g (ins t y)) := by
        funext t
        simp only [indicator, hmem]
      have hline (t : ℝ) : HasDerivAt (fun s => f (ins s y)) (g (ins t y)) t :=
        (hf.differentiable one_ne_zero (ins t y)).hasFDerivAt.comp_hasDerivAt t
          (hasDerivAt_roundCoordInsert i y t)
      have hgc : Continuous (fun t => g (ins t y)) :=
        hg.comp (continuous_iff_continuousAt.mpr fun t =>
          (hasDerivAt_roundCoordInsert i y t).continuousAt)
      rw [hfiber, integral_indicator measurableSet_Ioo, indicator_of_mem hy,
        ← integral_Ioc_eq_integral_Ioo,
        ← intervalIntegral.integral_of_le (show -cap y ≤ cap y by linarith)]
      exact intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hline t)
        (hgc.intervalIntegrable _ _)
    · have hysq : R ^ 2 ≤ ‖y‖ ^ 2 :=
        le_of_not_gt fun h => hy (hc.mpr ((sq_lt_sq₀ (norm_nonneg y) hR.le).mp h))
      have hfiber : (fun t => b.indicator g (ins t y)) = 0 := by
        funext t
        have hnot : ins t y ∉ b := fun h => by
          have ht := (hnorm y t).mp h
          nlinarith [sq_nonneg t]
        exact indicator_of_notMem hnot _
      rw [hfiber, indicator_of_notMem hy]
      exact integral_zero ℝ ℝ
  · simp [ball_eq_empty.mpr (le_of_not_gt hR)]

end SmoothPoincare.QAF
