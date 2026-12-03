import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sum
import SmoothPoincare.MasterTwo.HandleExcess

/-! # Change of handle excess under a signed point census

M2F-17-E04 for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The census compares two supplied signed incidences and tracks all their surviving slots.
-/

namespace SmoothPoincare.MasterTwo

variable {k k' : ℕ} {X : Type*} {X' : Type*}
  {A B : Fin k → Set X} {A' B' : Fin k' → Set X'}
  {positive : (i j : Fin k) → ↥(A i ∩ B j) → Bool}
  {positive' : (i j : Fin k') → ↥(A' i ∩ B' j) → Bool}
  {D : SignedIncidence A B positive} {D' : SignedIncidence A' B' positive'}

/-- A row, a column, and an index in the corresponding signed intersection cell. -/
abbrev SignedIncidence.Slot (D : SignedIncidence A B positive) :=
  Σ i : Fin k, Σ j : Fin k, Fin (D.pos i j) ⊕ Fin (D.neg i j)

/-- The sign recorded by the slot. The incidence laws identify it with the supplied local test. -/
def SignedIncidence.Slot.sign (p : D.Slot) : Bool :=
  p.2.2.elim (fun _ => true) (fun _ => false)

/-- A complete census before and after a change, with a common labelling of the survivors. -/
structure SignedPointTransport (D : SignedIncidence A B positive)
    (D' : SignedIncidence A' B' positive') (Row Column : Type*)
    (Survivor Removed Added : Type*) where
  oldRow : Fin k ↪ Row
  newRow : Fin k' ↪ Row
  oldColumn : Fin k ↪ Column
  newColumn : Fin k' ↪ Column
  before : Survivor ⊕ Removed ≃ D.Slot
  after : Survivor ⊕ Added ≃ D'.Slot
  row_agree : ∀ s, oldRow (before (.inl s)).1 = newRow (after (.inl s)).1
  column_agree : ∀ s, oldColumn (before (.inl s)).2.1 = newColumn (after (.inl s)).2.1
  sign_agree : ∀ s,
    SignedIncidence.Slot.sign (before (.inl s)) = SignedIncidence.Slot.sign (after (.inl s))

private theorem card_slot (D : SignedIncidence A B positive) :
    Fintype.card D.Slot = D.total := by
  simp [SignedIncidence.Slot, SignedIncidence.total]

/-- The integer change in excess counts added points minus removed points and adjusts for
the change of rank. -/
theorem excessChange_of_signedPointTransport
    {Row Column Survivor Removed Added : Type*} [Fintype Survivor] [Fintype Removed]
    [Fintype Added] (T : SignedPointTransport D D' Row Column Survivor Removed Added) :
    (D'.excess : ℤ) - (D.excess : ℤ) =
      (Fintype.card Added : ℤ) - (Fintype.card Removed : ℤ) + (k : ℤ) - (k' : ℤ) := by
  have oldTotal : Fintype.card Survivor + Fintype.card Removed = D.total := by
    simpa only [Fintype.card_sum, card_slot] using Fintype.card_congr T.before
  have newTotal : Fintype.card Survivor + Fintype.card Added = D'.total := by
    simpa only [Fintype.card_sum, card_slot] using Fintype.card_congr T.after
  have oldRank := total_eq_rank_add_twiceNeg D
  have newRank := total_eq_rank_add_twiceNeg D'
  unfold SignedIncidence.excess
  omega

end SmoothPoincare.MasterTwo
