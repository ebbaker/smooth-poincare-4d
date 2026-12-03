import SmoothPoincare.MasterTwo.HandleExcess
import Mathlib.Logic.Relation

/-! # Induction on the excess of a returned presentation

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
A geometric application chooses its state space and return relation on one marked
problem. The induction uses their complete incidence diagrams at the two returns.
-/

namespace SmoothPoincare.MasterTwo

/-- The finite incidence data at one level. The carrier and rank can change at a return. -/
structure HandleIncidenceLevel where
  rank : ℕ
  carrier : Type u
  belt : Fin rank → Set carrier
  upper : Fin rank → Set carrier
  positive : (i j : Fin rank) → ↥(belt i ∩ upper j) → Bool
  diagram : SignedIncidence belt upper positive

/-- A strictly improving successor is required only for positive states reachable from
the given start. Geometry supplies the interpretation of the states and returns. -/
theorem existsZeroExcess_of_returnDescent {S : Type*} (level : S → HandleIncidenceLevel)
    (R : S → S → Prop) (start : S)
    (successor : ∀ s, Relation.ReflTransGen R start s → 0 < (level s).diagram.excess →
      ∃ t, R s t ∧ (level t).diagram.excess < (level s).diagram.excess) :
    ∃ t, Relation.ReflTransGen R start t ∧ (level t).diagram.excess = 0 := by
  suffices descend : ∀ n s, (level s).diagram.excess = n → Relation.ReflTransGen R start s →
      ∃ t, Relation.ReflTransGen R start t ∧ (level t).diagram.excess = 0 from
    descend _ start rfl .refl
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro s hs reached
    by_cases zero : (level s).diagram.excess = 0
    · exact ⟨s, reached, zero⟩
    obtain ⟨t, step, lower⟩ := successor s reached (Nat.pos_of_ne_zero zero)
    exact ih _ (hs ▸ lower) t rfl (reached.tail step)

end SmoothPoincare.MasterTwo
