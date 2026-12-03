import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card

/-! # Signed intersections and normalized handle excess

M2F-17-E01 for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The geometric input supplies the two families of images on one middle level and the
local sign test on their intersections.
-/

open scoped BigOperators

namespace SmoothPoincare.MasterTwo

/-- A finite signed enumeration of every intersection between the two indexed families.
The supplied test returns `true` on positive points. -/
structure SignedIncidence {k : ℕ} {X : Type*} (A B : Fin k → Set X)
    (positive : (i j : Fin k) → ↥(A i ∩ B j) → Bool) where
  pos : Fin k → Fin k → ℕ
  neg : Fin k → Fin k → ℕ
  points : ∀ i j, (Fin (pos i j) ⊕ Fin (neg i j)) ≃ ↥(A i ∩ B j)
  sign_pos : ∀ i j t, positive i j (points i j (.inl t)) = true
  sign_neg : ∀ i j t, positive i j (points i j (.inr t)) = false
  normalized : ∀ i j, (pos i j : ℤ) - (neg i j : ℤ) = if i = j then 1 else 0

variable {k : ℕ} {X : Type*} {A B : Fin k → Set X}
  {positive : (i j : Fin k) → ↥(A i ∩ B j) → Bool}

/-- The number of points over all indexed intersections. -/
def SignedIncidence.total (D : SignedIncidence A B positive) : ℕ :=
  ∑ i, ∑ j, (D.pos i j + D.neg i j)

/-- The number of negatively signed points. -/
def SignedIncidence.negativeCount (D : SignedIncidence A B positive) : ℕ :=
  ∑ i, ∑ j, D.neg i j

/-- The total unsigned count minus the rank. -/
def SignedIncidence.excess (D : SignedIncidence A B positive) : ℕ :=
  D.total - k

private theorem pos_eq_diagonal_add_neg (D : SignedIncidence A B positive) (i j : Fin k) :
    D.pos i j = (if i = j then 1 else 0) + D.neg i j := by
  have h := D.normalized i j
  by_cases hij : i = j <;> simp [hij] at h ⊢ <;> omega

/-- Normalization leaves one point per diagonal cell in addition to the opposite-sign pairs. -/
theorem total_eq_rank_add_twiceNeg (D : SignedIncidence A B positive) :
    D.total = k + 2 * D.negativeCount := by
  have cellTotal (i j : Fin k) :
      D.pos i j + D.neg i j = (if i = j then 1 else 0) + 2 * D.neg i j := by
    rw [pos_eq_diagonal_add_neg D i j]
    omega
  simp [SignedIncidence.total, SignedIncidence.negativeCount, cellTotal,
    Finset.sum_add_distrib, Finset.mul_sum]

/-- The unsigned excess is twice the number of negative points. -/
theorem normalizedExcess_eq_twiceNeg (D : SignedIncidence A B positive) :
    D.excess = 2 * D.negativeCount := by
  rw [SignedIncidence.excess, total_eq_rank_add_twiceNeg]
  simp

/-- Zero excess requires a single positive point on each diagonal and all other cells empty. -/
theorem normalizedExcess_eq_zero_iff (D : SignedIncidence A B positive) :
    D.excess = 0 ↔ ∀ i j, D.pos i j = (if i = j then 1 else 0) ∧ D.neg i j = 0 := by
  rw [normalizedExcess_eq_twiceNeg]
  constructor
  · intro h i j
    have hNeg : D.negativeCount = 0 := by omega
    have rowZero := (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp hNeg
    have cellZero :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp
        (rowZero i (Finset.mem_univ i)) j (Finset.mem_univ j)
    exact ⟨by simpa [cellZero] using pos_eq_diagonal_add_neg D i j, cellZero⟩
  · intro h
    simp [SignedIncidence.negativeCount, fun i j => (h i j).2]

/-- Zero excess is equivalent to a positive singleton in each actual diagonal intersection
and emptiness of every off-diagonal intersection. -/
theorem normalizedExcess_eq_zero_iff_points (D : SignedIncidence A B positive) :
    D.excess = 0 ↔
      (∀ i, ∃ x : ↥(A i ∩ B i), positive i i x = true ∧ ∀ y, y = x) ∧
      (∀ i j, i ≠ j → IsEmpty ↥(A i ∩ B j)) := by
  rw [normalizedExcess_eq_zero_iff]
  constructor
  · intro h
    constructor
    · intro i
      have hp : D.pos i i = 1 := by simpa using (h i i).1
      have hn := (h i i).2
      let p0 : Fin (D.pos i i) := ⟨0, by omega⟩
      refine ⟨D.points i i (.inl p0), D.sign_pos i i p0, ?_⟩
      intro y
      apply (D.points i i).symm.injective
      rw [(D.points i i).symm_apply_apply]
      cases (D.points i i).symm y with
      | inl t =>
        have ht := t.isLt
        have htp : t = p0 := by
          apply Fin.ext
          change (t : ℕ) = 0
          omega
        rw [htp]
      | inr t =>
        have ht := t.isLt
        omega
    · intro i j hij
      have hp : D.pos i j = 0 := by simpa [hij] using (h i j).1
      have hn := (h i j).2
      refine ⟨fun y => ?_⟩
      rcases (D.points i j).symm y with t | t <;> have ht := t.isLt <;> omega
  · rintro ⟨diag, offDiag⟩ i j
    have hn : D.neg i j = 0 := by
      by_contra h
      let t : Fin (D.neg i j) := ⟨0, Nat.pos_of_ne_zero h⟩
      by_cases hij : i = j
      · subst j
        obtain ⟨x, sign, unique⟩ := diag i
        have negative := D.sign_neg i i t
        rw [unique (D.points i i (.inr t)), sign] at negative
        contradiction
      · exact (offDiag i j hij).false (D.points i j (.inr t))
    exact ⟨by simpa [hn] using pos_eq_diagonal_add_neg D i j, hn⟩

end SmoothPoincare.MasterTwo
