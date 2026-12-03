import SmoothPoincare

/-! Formal 03 R14 public audit, 3 December 2026, for Edward B. Baker III
with OpenAI Codex assistance. At `8d67e6684994`, inputs are the R13 B46 replay
(B44 digest `dddc5892c991`) and E81 slope argument. Actual serving model and
effort unavailable. Run from `formalization/`
with `lake env lean -DwarningAsError=true` on this file. The quotient example
uses explicit algebraic marks and demonstrates both filling checks and the
inverse meridian branch.
-/

open SmoothPoincare.MasterTwo.CarveMeridianPullback
open SmoothPoincare.MasterTwo.MarkedMeridianWitness

namespace M2FCMeridianPullbackAudit

#check meridianWitness_pullback
#print axioms meridianWitness_pullback
#check filledExteriorHom
#print axioms filledExteriorHom
#check filledExteriorHom_mk
#print axioms filledExteriorHom_mk
#check filledMeridianWitness_pullback
#print axioms filledMeridianWitness_pullback
#check primitiveSlope_meridional
#print axioms primitiveSlope_meridional
#check primitiveSlope_ne_one
#print axioms primitiveSlope_ne_one
#check primitiveSlope_ne_one_of_pullback
#print axioms primitiveSlope_ne_one_of_pullback
#check b46_meridianWitness_pullback
#print axioms b46_meridianWitness_pullback

private abbrev FiniteTarget := alternatingGroup (Fin 5)
private abbrev Cyclic := Multiplicative ℤ
private abbrev Drilled := (FiniteTarget × Cyclic) × (Cyclic × Cyclic)
private def generator : Cyclic := Multiplicative.ofAdd 1

private def drilledComparison : Drilled →* FiniteTarget :=
  MonoidHom.fst _ _ |>.comp (MonoidHom.fst _ _)

private def drilledAmbient : Drilled →* Cyclic :=
  MonoidHom.snd _ _ |>.comp (MonoidHom.fst _ _)

private def fillings : Set Drilled := {(1, (generator, 1)), (1, (1, generator))}

private theorem comparison_kills (s : Drilled) (hs : s ∈ fillings) : drilledComparison s = 1 := by
  simp only [fillings, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl <;> rfl

private theorem ambient_kills (s : Drilled) (hs : s ∈ fillings) : drilledAmbient s = 1 := by
  simp only [fillings, Set.mem_insert_iff, Set.mem_singleton_iff] at hs
  rcases hs with rfl | rfl <;> rfl

private def drilledMeridian : Drilled := ((b46PositiveMeridian⁻¹, 1), 1)
private def drilledLongitude : Drilled := ((1, generator), 1)
private abbrev fill := QuotientGroup.mk' (Subgroup.normalClosure fillings)

example : fill drilledMeridian ≠ 1 :=
  (filledMeridianWitness_pullback fillings drilledComparison comparison_kills
    (MonoidHom.id FiniteTarget) (μDrilled := drilledMeridian)
    (Or.inr (IsConj.refl b46PositiveMeridian⁻¹)) b46PositiveMeridian_ne_one).2

example {p q : ℤ} (hprimitive : IsCoprime p q) :
    fill drilledMeridian ^ p * fill drilledLongitude ^ q ≠ 1 := by
  apply primitiveSlope_ne_one_of_pullback (filledExteriorHom fillings drilledComparison comparison_kills)
    (MonoidHom.id FiniteTarget) ?_ b46PositiveMeridian_ne_one
    (filledExteriorHom fillings drilledAmbient ambient_kills) ?_ ?_ hprimitive
  · rw [filledExteriorHom_mk]
    exact Or.inr (IsConj.refl _)
  · rw [filledExteriorHom_mk]
    rfl
  · rw [filledExteriorHom_mk]
    change orderOf generator = 0
    rw [orderOf_eq_zero_iff']
    intro n hn hnPower
    have hzero : (n : ℤ) = 0 := by
      simpa [generator] using congrArg Multiplicative.toAdd hnPower
    exact hn.ne' (Int.natCast_eq_zero.mp hzero)

end M2FCMeridianPullbackAudit
