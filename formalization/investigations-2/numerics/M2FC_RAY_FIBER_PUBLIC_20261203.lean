import SmoothPoincare

/-! Public replay of the 19-E02 scalar ray comparison, 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. Owner R05 and the
19-E02 split-rim request at base 28f3f69e6ee6 supply the prescribed cutoff
and comparison. The lead requested bounded Sol 6.2/ultra execution. The helper
inherited the lead's settings; serving model and effective effort are unavailable.
This checks real fibers and the regularity of their parameter-dependent maps. -/

open SmoothPoincare.MasterTwo.OneSurvivor

namespace M2FCRayFiberReplay

#check rayCutoff
#print axioms rayCutoff
#check rayCutoff_contDiff
#print axioms rayCutoff_contDiff
#check rayCutoff_antitone
#print axioms rayCutoff_antitone
#check rayCutoff_nonneg
#print axioms rayCutoff_nonneg
#check rayCutoff_le_one
#print axioms rayCutoff_le_one
#check rayCutoff_eq_one
#print axioms rayCutoff_eq_one
#check rayCutoff_eq_zero
#print axioms rayCutoff_eq_zero
#check rayStep
#print axioms rayStep
#check rayStep_contDiff
#print axioms rayStep_contDiff
#check rayStep_contDiffAt
#print axioms rayStep_contDiffAt
#check rayStep_abs_displacement_le
#print axioms rayStep_abs_displacement_le
#check rayStep_abs_sub_le
#print axioms rayStep_abs_sub_le
#check rayStep_le_self
#print axioms rayStep_le_self
#check sub_le_rayStep
#print axioms sub_le_rayStep
#check rayStep_sub_ge
#print axioms rayStep_sub_ge
#check rayStep_strictMono
#print axioms rayStep_strictMono
#check rayStep_deriv_ge_one
#print axioms rayStep_deriv_ge_one
#check rayStep_surjective
#print axioms rayStep_surjective
#check rayStep_bijective
#print axioms rayStep_bijective
#check rayStep_abs_sub_ge
#print axioms rayStep_abs_sub_ge
#check rayUndo
#print axioms rayUndo
#check rayStep_rayUndo
#print axioms rayStep_rayUndo
#check rayUndo_rayStep
#print axioms rayUndo_rayStep
#check rayUndo_abs_sub_le
#print axioms rayUndo_abs_sub_le
#check rayUndo_abs_displacement_le
#print axioms rayUndo_abs_displacement_le
#check rayStep_at_base
#print axioms rayStep_at_base
#check rayUndo_at_zero
#print axioms rayUndo_at_zero
#check rayStep_nonneg_iff
#print axioms rayStep_nonneg_iff
#check rayUndo_ge_base_iff
#print axioms rayUndo_ge_base_iff
#check rayStep_zero_base
#print axioms rayStep_zero_base
#check rayUndo_zero_base
#print axioms rayUndo_zero_base
#check rayStep_eq_sub
#print axioms rayStep_eq_sub
#check rayUndo_eq_add
#print axioms rayUndo_eq_add
#check rayStep_eq_self
#print axioms rayStep_eq_self
#check rayUndo_eq_self
#print axioms rayUndo_eq_self
#check rayStep_continuousAt_zero_base
#print axioms rayStep_continuousAt_zero_base
#check rayUndo_continuousAt_zero_base
#print axioms rayUndo_continuousAt_zero_base
#check rayUndo_contDiffAt
#print axioms rayUndo_contDiffAt

example (a δ t : ℝ) : rayStep a δ t = t - a * (1 - Real.smoothTransition (2 * ((t - a) / δ) - 1)) :=
  rfl

example : rayStep 1 (1 / 4) 1 = 0 := rayStep_at_base _ _

example : rayUndo 1 (1 / 4) 0 = 1 := rayUndo_at_zero (by norm_num) (by norm_num)

example : rayStep 1 (1 / 4) (9 / 8) = 1 / 8 := by
  rw [rayStep_eq_sub (by norm_num) (by norm_num)]
  norm_num

example : rayUndo 1 (1 / 4) (1 / 8) = 9 / 8 := by
  rw [rayUndo_eq_add (by norm_num) (by norm_num) (by norm_num)]
  norm_num

example : rayStep 1 (1 / 4) (5 / 4) = 5 / 4 := rayStep_eq_self (by norm_num) (by norm_num)

example : rayUndo 1 (1 / 4) (5 / 4) = 5 / 4 :=
  rayUndo_eq_self (by norm_num) (by norm_num) (by norm_num)

example (t : ℝ) : rayStep 0 0 t = t := rayStep_zero_base _ _

example (s : ℝ) : rayUndo 0 0 s = s := rayUndo_zero_base le_rfl _

end M2FCRayFiberReplay
