import SmoothPoincare

/-! Formal 03 R15 public audit, 3 December 2026, for Edward B. Baker III
with OpenAI Codex assistance. Inputs at `2bf2fe8f26d5` are the B48 signed
freeze and the R14 crossing-circle read of B46. Actual serving model and
effort unavailable. Run in `formalization/` with
`lake env lean -DwarningAsError=true` on this file.
-/

open SmoothPoincare.MasterTwo.BandCompanionColors (firstRoot)
open SmoothPoincare.MasterTwo.CrossingCircleFilling
open SmoothPoincare.MasterTwo.MarkedMeridianWitness (b46PositiveMeridian)

namespace M2FCCrossingCircleAudit

#check signedSlope
#print axioms signedSlope
#check SignedFilling
#print axioms SignedFilling
#check fillingProjection
#print axioms fillingProjection
#check fillingProjection_eq_one
#print axioms fillingProjection_eq_one
#check factorization_iff
#print axioms factorization_iff
#check factorization_iff_of_meridian_eq_one
#print axioms factorization_iff_of_meridian_eq_one
#check b46_factorization_iff
#print axioms b46_factorization_iff
#check restoration_extension_requires_three_dvd
#print axioms restoration_extension_requires_three_dvd
#check map_peripheralWord_shear
#print axioms map_peripheralWord_shear

private abbrev A5 := alternatingGroup (Fin 5)

private def axis : A5 := b46PositiveMeridian * firstRoot⁻¹

private theorem axis_order : orderOf axis = 3 := by
  let : Fact (Nat.Prime 3) := ⟨by decide⟩
  exact orderOf_eq_prime (by decide +kernel) (by decide +kernel)

example : ∃! F : SignedFilling (∅ : Set A5) 1 axis (-3) →* A5,
    F.comp (fillingProjection ∅ 1 axis (-3)) = MonoidHom.id A5 := by
  apply (b46_factorization_iff ∅ 1 axis (-3) (MonoidHom.id A5) (by simp) rfl axis_order).2
  decide

example : ¬ ∃! F : SignedFilling (∅ : Set A5) 1 axis 1 →* A5,
    F.comp (fillingProjection ∅ 1 axis 1) = MonoidHom.id A5 := by
  rw [b46_factorization_iff ∅ 1 axis 1 (MonoidHom.id A5) (by simp) rfl axis_order]
  decide

example : axis⁻¹ ≠ 1 ∧ ∃! F : SignedFilling (∅ : Set A5) axis⁻¹ axis 1 →* A5,
    F.comp (fillingProjection ∅ axis⁻¹ axis 1) = MonoidHom.id A5 := by
  refine ⟨by decide +kernel, (factorization_iff ∅ axis⁻¹ axis 1 (MonoidHom.id A5)).2 ?_⟩
  simp

example {G H : Type*} [Group G] [Group H] (f : G →* H) {m l : G} {m' l' : H}
    (hcommute : Commute m' l') (hm : f m = m' * l'⁻¹) (hl : f l = l') :
    f (signedSlope m l 1) = m' := by
  simpa [signedSlope] using map_peripheralWord_shear f 1 1 1 hcommute (by simpa using hm) hl

end M2FCCrossingCircleAudit
