import SmoothPoincare

/-! Public replay of the 19-E02 one-survivor ray geometry on 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. Input: split-rim request
at `28f3f69e6ee6` and the R05 coordinate exchange. Actual serving model and
effort unavailable. -/

open SmoothPoincare.MasterTwo.OneSurvivor
open scoped ContDiff

namespace M2FCRayGeometryReplay

#check rayPoint
#print axioms rayPoint
#check rayBase
#print axioms rayBase
#check rayHeight
#print axioms rayHeight
#check rayOuterTime
#print axioms rayOuterTime
#check rayWidth
#print axioms rayWidth
#check rayPoint_height
#print axioms rayPoint_height
#check rayPoint_zero
#print axioms rayPoint_zero
#check rayBase_rayPoint
#print axioms rayBase_rayPoint
#check rayPoint_rayBase
#print axioms rayPoint_rayBase
#check contDiff_rayPoint
#print axioms contDiff_rayPoint
#check contDiffAt_rayBase
#print axioms contDiffAt_rayBase
#check square_rayPoint
#print axioms square_rayPoint
#check square_rayPoint_strictMonoOn
#print axioms square_rayPoint_strictMonoOn
#check rayHeight_nonneg
#print axioms rayHeight_nonneg
#check rayHeight_eq_zero
#print axioms rayHeight_eq_zero
#check rayHeight_eq_div
#print axioms rayHeight_eq_div
#check rayHeight_pos
#print axioms rayHeight_pos
#check rayHeight_le_iff_square_ge
#print axioms rayHeight_le_iff_square_ge
#check rayPoint_height_eq_hemisphere
#print axioms rayPoint_height_eq_hemisphere
#check square_rayPoint_rayHeight
#print axioms square_rayPoint_rayHeight
#check rayOuterTime_pos
#print axioms rayOuterTime_pos
#check square_rayPoint_rayOuterTime
#print axioms square_rayPoint_rayOuterTime
#check rayHeight_lt_outerTime
#print axioms rayHeight_lt_outerTime
#check rayWidth_eq_zero
#print axioms rayWidth_eq_zero
#check rayWidth_pos
#print axioms rayWidth_pos
#check rayWidth_nonneg
#print axioms rayWidth_nonneg
#check rayWidth_le_height
#print axioms rayWidth_le_height
#check rayHeight_add_width_lt_outerTime
#print axioms rayHeight_add_width_lt_outerTime
#check rayOuterTime_le_of_square_ge
#print axioms rayOuterTime_le_of_square_ge
#check rayHeight_add_width_le_of_square_ge
#print axioms rayHeight_add_width_le_of_square_ge
#check continuous_rayHeight
#print axioms continuous_rayHeight
#check contDiffAt_rayHeight
#print axioms contDiffAt_rayHeight
#check contDiff_rayOuterTime
#print axioms contDiff_rayOuterTime
#check continuous_rayWidth
#print axioms continuous_rayWidth
#check contDiffAt_rayWidth
#print axioms contDiffAt_rayWidth

-- The center label lands at the pole, with a positive width that stops
-- strictly inside the sphere of radius 6/5.
example :
    rayPoint 0 (rayHeight 0) = (0, 1) ∧
      rayOuterTime (6 / 5) 0 = 6 / 5 ∧
      rayWidth (6 / 5) 0 = 1 / 18 := by
  have hL : (1 : ℝ) < 6 / 5 := by norm_num
  have hq : ‖(0 : Horizontal)‖ ≤ 1 := by simp
  have hTpos := rayOuterTime_pos hL hq
  have hT := square_rayPoint_rayOuterTime hL (0 : Horizontal)
  simp only [square_rayPoint, norm_zero, zero_pow (by decide : (2 : ℕ) ≠ 0), mul_zero,
    zero_add] at hT
  have htime : rayOuterTime (6 / 5) 0 = 6 / 5 :=
    (sq_eq_sq₀ hTpos.le (by norm_num)).mp hT
  have hheight : rayHeight (0 : Horizontal) = 1 := by norm_num [rayHeight]
  refine ⟨?_, htime, ?_⟩
  · simp [rayPoint, hheight]
  · norm_num [rayWidth, hheight, htime]

-- The entire rim has width and height zero and keeps its original label.
example (x : Horizontal) (hx : ‖x‖ = 1) (L : ℝ) :
    rayPoint x (rayHeight x) = (x, 0) ∧
      rayWidth L x = 0 ∧ rayBase (rayPoint x (rayHeight x)) = x := by
  rw [rayHeight_eq_zero hx.ge, rayPoint_zero, rayWidth_eq_zero L hx.ge]
  simp [rayBase]

-- Every point at or beyond the outer radius on a modified ray has passed
-- the upper endpoint of the width and retains its ray coordinates.
example (L : ℝ) (hL : 1 < L) (p : Point) (hp : 0 ≤ p.2)
    (hx : ‖rayBase p‖ < 1) (hR : L ^ 2 ≤ square p) :
    rayHeight (rayBase p) + rayWidth L (rayBase p) ≤ p.2 ∧ rayPoint (rayBase p) p.2 = p := by
  refine ⟨rayHeight_add_width_le_of_square_ge hL hx hp ?_, rayPoint_rayBase p hp⟩
  simpa only [rayPoint_rayBase p hp] using hR

end M2FCRayGeometryReplay
