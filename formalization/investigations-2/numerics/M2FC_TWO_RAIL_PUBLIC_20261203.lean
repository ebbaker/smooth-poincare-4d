import SmoothPoincare

/-! R16, 3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Actual serving variant and realized effort unavailable. B49 positive fourth strip. -/

open SmoothPoincare.MasterTwo.TwoRailTwist
open SmoothPoincare.MasterTwo.MarkedMeridianWitness

#check turn_one
#print turn_one
#print axioms turn_one
#check turn_add
#print axioms turn_add
#check diskWord_turn
#print axioms diskWord_turn
#check positiveCrossings_fixed_iff
#print axioms positiveCrossings_fixed_iff
#check restoration_iff
#print restoration_iff
#print axioms restoration_iff
#check paired_peripheral_kernel
#print paired_peripheral_kernel
#print axioms paired_peripheral_kernel
#check parity_peripheral_kernel
#print axioms parity_peripheral_kernel
#check detects_all_five
#print detects_all_five
#print axioms detects_all_five

example (a : alternatingGroup (Fin 5)) :
    positiveCrossings a a⁻¹ = (a, a⁻¹) :=
  (positiveCrossings_fixed_iff _ _).mpr (Commute.refl a).inv_right

example : positiveCrossings b46PositiveMeridian b46PositiveMeridian =
    (b46PositiveMeridian, b46PositiveMeridian) ∧
    b46PositiveMeridian * b46PositiveMeridian ≠ 1 := by
  refine ⟨(positiveCrossings_fixed_iff _ _).mpr (Commute.refl _), ?_⟩
  intro he
  have h := orderOf_dvd_of_pow_eq_one (show b46PositiveMeridian ^ 2 = 1 by simpa [pow_two] using he)
  rw [b46PositiveMeridian_order] at h
  norm_num at h
