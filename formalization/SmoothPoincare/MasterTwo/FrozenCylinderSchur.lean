import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Tactic.Linarith

/-! # Scalar radial integrals for the frozen-cylinder Schur bound

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
The two exponentials correspond to the two ends of the full logarithmic cylinder.
-/

noncomputable section
open MeasureTheory Set

namespace SmoothPoincare.MasterTwo

theorem frozenCylinderSchur_upperTail (δ a : ℝ) (hδ : -3 < δ) :
    IntegrableOn (fun t : ℝ => Real.exp (-(3 + δ) * t)) (Ioi a) ∧
    (∫ t : ℝ in Ioi a, Real.exp (-(3 + δ) * t)) =
      Real.exp (-(3 + δ) * a) / (3 + δ) := by
  have h : -(3 + δ) < 0 := by linarith
  exact ⟨integrableOn_exp_mul_Ioi h a, by
    simpa only [div_neg, neg_div, neg_neg] using integral_exp_mul_Ioi h a⟩

theorem frozenCylinderSchur_lowerTail (δ a : ℝ) (hδ : δ < 0) :
    IntegrableOn (fun t : ℝ => Real.exp (-δ * t)) (Iic (-a)) ∧
    (∫ t : ℝ in Iic (-a), Real.exp (-δ * t)) = Real.exp (δ * a) / (-δ) := by
  have h : 0 < -δ := neg_pos.mpr hδ
  exact ⟨integrableOn_exp_mul_Iic h (-a), by
    simpa only [neg_mul, mul_neg, neg_neg] using integral_exp_mul_Iic h (-a)⟩

end SmoothPoincare.MasterTwo
