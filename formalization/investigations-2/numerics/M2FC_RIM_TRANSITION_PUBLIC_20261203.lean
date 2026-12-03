import SmoothPoincare

/-! 3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Formal 03 R14, 19-E02. Input `8d67e6684994`. Actual serving variant and effort unavailable. -/

open SmoothPoincare.MasterTwo.OneSurvivor
open scoped RealInnerProductSpace

#check no_differentiable_flattenRay_transition_at_rim
#print axioms no_differentiable_flattenRay_transition_at_rim
#check no_differentiable_restoreRay_transition_at_rim
#print axioms no_differentiable_restoreRay_transition_at_rim
#check flattenRay_height_jet_error_bound
#print axioms flattenRay_height_jet_error_bound
#check restoreRay_height_jet_error_bound
#print axioms restoreRay_height_jet_error_bound

example (x : Horizontal) (hx : ‖x‖ = 1) :
    ∃ D : Point →L[ℝ] ℝ, |D (x, 0)| = 1 / 3 ∧ |1 - D (x, 1)| = 1 / 3 ∧
      |D (0, 1)| = 1 / 3 := by
  let H := (innerSL ℝ x).comp (ContinuousLinearMap.fst ℝ Horizontal ℝ)
  let S := ContinuousLinearMap.snd ℝ Horizontal ℝ
  refine ⟨(1 / 3 : ℝ) • (H + S), ?_⟩
  norm_num [H, S, innerSL_apply_apply, real_inner_self_eq_norm_sq, hx]

example (x : Horizontal) (hx : ‖x‖ = 1) :
    ∃ D : Point →L[ℝ] ℝ, |D (x, 0)| = 1 / 2 ∧ |1 - D (-x, 0)| = 1 / 2 := by
  let H := (innerSL ℝ x).comp (ContinuousLinearMap.fst ℝ Horizontal ℝ)
  refine ⟨(-1 / 2 : ℝ) • H, ?_⟩
  norm_num [H, innerSL_apply_apply, real_inner_self_eq_norm_sq, hx]
