import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-! # Scalar Weyl shear coefficient (F3-RTW-E01)

Appendix A (`eq:coefficient`) of the inertial chiral Weyl manuscript
(`f1baccbe866f`) supplies the coefficient in the prescribed shear.
The theorem checks the scalar calculation in that formula.
-/

namespace SmoothPoincare.Master3.RealTime

/-- Scalar coefficient for the positive gradient in the prescribed shear. -/
noncomputable def weylShearCoefficient (t : ℝ) : ℝ :=
  Real.sqrt (1 - t ^ 2) / (8 * (1 + t) ^ 2)

/-- The round value and derivative, and the strict decrease at the fixed test input. -/
theorem weylShearCoefficient_spec :
    weylShearCoefficient 0 = 1 / 8 ∧
      HasDerivAt weylShearCoefficient (-(1 / 4 : ℝ)) 0 ∧
      0 < weylShearCoefficient (1 / 1000) ∧
      weylShearCoefficient (1 / 1000) < weylShearCoefficient 0 := by
  have hzero : weylShearCoefficient 0 = 1 / 8 := by
    norm_num [weylShearCoefficient]
  have hradicand : 0 < 1 - (1 / 1000 : ℝ) ^ 2 := by norm_num
  have hdenominator : 0 < 8 * (1 + (1 / 1000 : ℝ)) ^ 2 := by norm_num
  refine ⟨hzero, ?_, div_pos (Real.sqrt_pos.2 hradicand) hdenominator, ?_⟩
  · have hnum : HasDerivAt (fun t : ℝ => 1 - t ^ 2) 0 0 := by
      simpa using HasDerivAt.const_sub 1 ((hasDerivAt_id' (0 : ℝ)).pow 2)
    have hsqrt : HasDerivAt (fun t : ℝ => Real.sqrt (1 - t ^ 2)) 0 0 := by
      simpa using hnum.sqrt (by norm_num)
    have hshift : HasDerivAt (fun t : ℝ => 1 + t) 1 0 :=
      HasDerivAt.const_add 1 (hasDerivAt_id' (0 : ℝ))
    have hden : HasDerivAt (fun t : ℝ => 8 * (1 + t) ^ 2) 16 0 := by
      have h := HasDerivAt.const_mul 8 (hshift.pow 2)
      norm_num at h
      exact h
    have h := hsqrt.fun_div hden (by norm_num)
    norm_num [weylShearCoefficient] at h ⊢
    exact h
  · rw [hzero]
    unfold weylShearCoefficient
    apply (div_lt_iff₀ hdenominator).2
    calc
      Real.sqrt (1 - (1 / 1000 : ℝ) ^ 2) < Real.sqrt 1 :=
        Real.sqrt_lt_sqrt hradicand.le (by norm_num)
      _ = 1 := Real.sqrt_one
      _ < (1 / 8 : ℝ) * (8 * (1 + 1 / 1000) ^ 2) := by norm_num

end SmoothPoincare.Master3.RealTime
