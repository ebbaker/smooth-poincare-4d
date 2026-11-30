import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The normalized saddle quadratic form

The scalar estimate is the algebraic input to the regular-endpoint calculation
in the master-2 manuscript's theorem `thm:last`.
-/

namespace SmoothPoincare.MasterTwo

/-- Completing the square in the first and third coordinates of the normal form. -/
theorem saddleNormalForm_completeSquare (a b x y z : ℝ) :
    x ^ 2 + y ^ 2 + (1 + b) * z ^ 2 + 2 * a * x * z =
      (x + a * z) ^ 2 + y ^ 2 + (1 + b - a ^ 2) * z ^ 2 := by
  ring

/-- The remaining coefficient is uniformly bounded below after completing the square. -/
theorem saddleNormalForm_coefficient_ge (a b : ℝ)
    (ha : |a| ≤ 1 / 4) (hb : |b| ≤ 1 / 4) :
    (11 : ℝ) / 16 ≤ 1 + b - a ^ 2 := by
  obtain ⟨ha_lower, ha_upper⟩ := abs_le.mp ha
  have hb_lower := (abs_le.mp hb).1
  have left_nonneg : 0 ≤ 1 / 4 - a := sub_nonneg.mpr ha_upper
  have right_nonneg : 0 ≤ 1 / 4 + a := by linarith only [ha_lower]
  have product_nonneg := mul_nonneg left_nonneg right_nonneg
  nlinarith only [hb_lower, product_nonneg]

/-- The saddle quadratic form is strictly positive on every nonzero real triple. -/
theorem saddleNormalForm_pos (a b x y z : ℝ)
    (ha : |a| ≤ 1 / 4) (hb : |b| ≤ 1 / 4)
    (hne : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    0 < x ^ 2 + y ^ 2 + (1 + b) * z ^ 2 + 2 * a * x * z := by
  rw [saddleNormalForm_completeSquare]
  rcases eq_or_ne z 0 with rfl | hz
  · simp at hne ⊢
    rcases hne with hx | hy
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hx) (sq_nonneg y)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg x) (sq_pos_of_ne_zero hy)
  · have hcoef : 0 < 1 + b - a ^ 2 :=
      lt_of_lt_of_le (by norm_num) (saddleNormalForm_coefficient_ge a b ha hb)
    exact add_pos_of_nonneg_of_pos (add_nonneg (sq_nonneg _) (sq_nonneg y))
      (mul_pos hcoef (sq_pos_of_ne_zero hz))

end SmoothPoincare.MasterTwo
