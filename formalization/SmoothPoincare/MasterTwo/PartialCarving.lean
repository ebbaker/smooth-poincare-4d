import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Tauto

/-! # Finite slot bookkeeping for partial carving

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
M2F-19-E01, checkout `d1485f68828f`. Exact serving settings are unavailable.
The finite inputs are the ordered pairs and carved subcollection of the master
partial carving criterion. Each slot retains its upper or lower label.
-/

namespace SmoothPoincare.MasterTwo

/-- The two positions in an ordered pair of cocore products. -/
inductive PartialCarveSide
  | upper
  | lower
  deriving DecidableEq

namespace PartialCarveSide

instance : Fintype PartialCarveSide where
  elems := {.upper, .lower}
  complete := by
    intro s
    cases s <;> simp

/-- The other labelled slot in the same pair. -/
def other : PartialCarveSide → PartialCarveSide
  | .upper => .lower
  | .lower => .upper

end PartialCarveSide

section Counts

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The pairs with zero carved slots. -/
def partialCarveIntactPairs (carved : Finset (ι × PartialCarveSide)) : Finset ι :=
  Finset.univ.filter fun i => (i, .upper) ∉ carved ∧ (i, .lower) ∉ carved

/-- The pairs with exactly one carved slot. -/
def partialCarveSinglePairs (carved : Finset (ι × PartialCarveSide)) : Finset ι :=
  Finset.univ.filter fun i => ((i, .upper) ∈ carved ∧ (i, .lower) ∉ carved) ∨
    ((i, .upper) ∉ carved ∧ (i, .lower) ∈ carved)

/-- The pairs with both slots carved. -/
def partialCarveFullPairs (carved : Finset (ι × PartialCarveSide)) : Finset ι :=
  Finset.univ.filter fun i => (i, .upper) ∈ carved ∧ (i, .lower) ∈ carved

/-- The surviving labelled slots in the fixed family. -/
def partialCarveSurvivors (carved : Finset (ι × PartialCarveSide)) : Finset (ι × PartialCarveSide) :=
  Finset.univ \ carved

/-- Every pair lies in exactly one of the three classes. -/
theorem partialCarve_pairPartition (carved : Finset (ι × PartialCarveSide)) :
    Disjoint (partialCarveIntactPairs carved) (partialCarveSinglePairs carved) ∧
    Disjoint (partialCarveIntactPairs carved) (partialCarveFullPairs carved) ∧
    Disjoint (partialCarveSinglePairs carved) (partialCarveFullPairs carved) ∧
    partialCarveIntactPairs carved ∪ partialCarveSinglePairs carved ∪
      partialCarveFullPairs carved = Finset.univ := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [partialCarveIntactPairs, partialCarveSinglePairs, Finset.disjoint_left,
      Finset.mem_filter, Finset.mem_univ, true_and]
    tauto
  · simp only [partialCarveIntactPairs, partialCarveFullPairs, Finset.disjoint_left,
      Finset.mem_filter, Finset.mem_univ, true_and]
    tauto
  · simp only [partialCarveSinglePairs, partialCarveFullPairs, Finset.disjoint_left,
      Finset.mem_filter, Finset.mem_univ, true_and]
    tauto
  · ext i
    by_cases hu : (i, .upper) ∈ carved <;> by_cases hl : (i, .lower) ∈ carved <;>
      simp [partialCarveIntactPairs, partialCarveSinglePairs, partialCarveFullPairs, hu, hl]

/-- The three pair counts add up to the size of the original family. -/
theorem partialCarve_pairCounts (carved : Finset (ι × PartialCarveSide)) :
    (partialCarveIntactPairs carved).card + (partialCarveSinglePairs carved).card +
      (partialCarveFullPairs carved).card = Fintype.card ι := by
  obtain ⟨his, hif, hsf, hcover⟩ := partialCarve_pairPartition carved
  have h := congrArg Finset.card hcover
  rwa [Finset.card_union_of_disjoint (Finset.disjoint_union_left.mpr ⟨hif, hsf⟩),
    Finset.card_union_of_disjoint his, Finset.card_univ] at h

private theorem card_survivorFiber (carved : Finset (ι × PartialCarveSide)) (i : ι) :
    ((partialCarveSurvivors carved).filter fun slot => slot.1 = i).card =
      2 * (if i ∈ partialCarveIntactPairs carved then 1 else 0) +
        (if i ∈ partialCarveSinglePairs carved then 1 else 0) := by
  have hfiber : (partialCarveSurvivors carved).filter (fun slot => slot.1 = i) =
      ({(i, .upper), (i, .lower)} : Finset (ι × PartialCarveSide)).filter (· ∉ carved) := by
    ext ⟨j, side⟩
    cases side <;> simp [partialCarveSurvivors, and_comm]
  rw [hfiber]
  by_cases hu : (i, .upper) ∈ carved <;> by_cases hl : (i, .lower) ∈ carved <;>
    simp [Finset.filter_insert, Finset.filter_singleton, partialCarveIntactPairs,
      partialCarveSinglePairs, hu, hl]

/-- The surviving handle count is twice the intact count plus the single count. -/
theorem partialCarve_survivorCount (carved : Finset (ι × PartialCarveSide)) :
    (partialCarveSurvivors carved).card =
      2 * (partialCarveIntactPairs carved).card + (partialCarveSinglePairs carved).card := by
  rw [Finset.card_eq_sum_card_fiberwise (f := Prod.fst) (t := Finset.univ)
    (fun _ _ => Finset.mem_univ _)]
  simp_rw [card_survivorFiber]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.card_eq_sum_ite (Finset.subset_univ (partialCarveIntactPairs carved)),
    ← Finset.card_eq_sum_ite (Finset.subset_univ (partialCarveSinglePairs carved))]

end Counts

section Swap

variable {ι : Type*} [DecidableEq ι]

/-- Replace the selected carved slot by the other slot in that same pair. -/
def partialCarveSwapSide (carved : Finset (ι × PartialCarveSide)) (i : ι)
    (side : PartialCarveSide) : Finset (ι × PartialCarveSide) :=
  insert (i, side.other) (carved.erase (i, side))

variable [Fintype ι]

/-- A swap changes the survivor set by erasing the old label and inserting the new one. -/
theorem partialCarve_swapSide_survivors (carved : Finset (ι × PartialCarveSide))
    (i : ι) (side : PartialCarveSide) :
    partialCarveSurvivors (partialCarveSwapSide carved i side) =
      insert (i, side) ((partialCarveSurvivors carved).erase (i, side.other)) := by
  have hne : (i, side) ≠ (i, side.other) := by cases side <;> simp [PartialCarveSide.other]
  ext slot
  by_cases hslot : slot = (i, side)
  · subst slot
    simp [partialCarveSurvivors, partialCarveSwapSide, hne]
  · simp [partialCarveSurvivors, partialCarveSwapSide, hslot, not_or]

/-- Swapping the carved side of a single pair preserves the pair classes and all their
counts. The surviving side in that pair changes from `side.other` to `side`. -/
theorem partialCarve_swapSinglePair (carved : Finset (ι × PartialCarveSide))
    (i : ι) (side : PartialCarveSide) (hcarved : (i, side) ∈ carved)
    (hlive : (i, side.other) ∉ carved) :
    let swapped := partialCarveSwapSide carved i side
    partialCarveIntactPairs swapped = partialCarveIntactPairs carved ∧
    partialCarveSinglePairs swapped = partialCarveSinglePairs carved ∧
    partialCarveFullPairs swapped = partialCarveFullPairs carved ∧
    (partialCarveSurvivors swapped).card = (partialCarveSurvivors carved).card ∧
    (i, side.other) ∈ partialCarveSurvivors carved ∧ (i, side) ∉ partialCarveSurvivors carved ∧
    (i, side) ∈ partialCarveSurvivors swapped ∧ (i, side.other) ∉ partialCarveSurvivors swapped := by
  let swapped := partialCarveSwapSide carved i side
  have hnewcarved : (i, side.other) ∈ swapped := Finset.mem_insert_self _ _
  have hnewlive : (i, side) ∉ swapped := by
    cases side <;> simp [swapped, partialCarveSwapSide, PartialCarveSide.other]
  have hother (j : ι) (hj : j ≠ i) (s : PartialCarveSide) :
      (j, s) ∈ swapped ↔ (j, s) ∈ carved := by
    simp [swapped, partialCarveSwapSide, hj]
  have hclasses (j : ι) :
      (j ∈ partialCarveIntactPairs swapped ↔ j ∈ partialCarveIntactPairs carved) ∧
      (j ∈ partialCarveSinglePairs swapped ↔ j ∈ partialCarveSinglePairs carved) ∧
      (j ∈ partialCarveFullPairs swapped ↔ j ∈ partialCarveFullPairs carved) := by
    by_cases hj : j = i
    · subst j
      cases side <;>
        simp only [PartialCarveSide.other] at hlive hnewcarved <;>
        simp [partialCarveIntactPairs, partialCarveSinglePairs, partialCarveFullPairs,
          hcarved, hlive, hnewcarved, hnewlive]
    · simp [partialCarveIntactPairs, partialCarveSinglePairs, partialCarveFullPairs, hother j hj]
  have hintact := Finset.ext (fun j => (hclasses j).1)
  have hsingle := Finset.ext (fun j => (hclasses j).2.1)
  have hfull := Finset.ext (fun j => (hclasses j).2.2)
  change partialCarveIntactPairs swapped = _ ∧ _
  refine ⟨hintact, hsingle, hfull, ?_, ?_⟩
  · rw [partialCarve_survivorCount, partialCarve_survivorCount, hintact, hsingle]
  · simpa only [partialCarveSurvivors, Finset.mem_sdiff, Finset.mem_univ, true_and, not_not] using
      (show (i, side.other) ∉ carved ∧ (i, side) ∈ carved ∧
        (i, side) ∉ swapped ∧ (i, side.other) ∈ swapped from
        ⟨hlive, hcarved, hnewlive, hnewcarved⟩)

end Swap

section Controls

open PartialCarveSide

theorem partialCarve_control_emptyFamily :
    let carved : Finset (Fin 0 × PartialCarveSide) := ∅
    (partialCarveIntactPairs carved).card = 0 ∧ (partialCarveSinglePairs carved).card = 0 ∧
    (partialCarveFullPairs carved).card = 0 ∧ partialCarveSurvivors carved = ∅ := by decide

theorem partialCarve_control_onePair_neither :
    let carved : Finset (Fin 1 × PartialCarveSide) := ∅
    (partialCarveIntactPairs carved).card = 1 ∧ (partialCarveSinglePairs carved).card = 0 ∧
    (partialCarveFullPairs carved).card = 0 ∧ partialCarveSurvivors carved = {(0, upper), (0, lower)} := by
  decide

theorem partialCarve_control_onePair_upper :
    let carved : Finset (Fin 1 × PartialCarveSide) := {(0, upper)}
    (partialCarveIntactPairs carved).card = 0 ∧ (partialCarveSinglePairs carved).card = 1 ∧
    (partialCarveFullPairs carved).card = 0 ∧ partialCarveSurvivors carved = {(0, lower)} := by decide

theorem partialCarve_control_onePair_lower :
    let carved : Finset (Fin 1 × PartialCarveSide) := {(0, lower)}
    (partialCarveIntactPairs carved).card = 0 ∧ (partialCarveSinglePairs carved).card = 1 ∧
    (partialCarveFullPairs carved).card = 0 ∧ partialCarveSurvivors carved = {(0, upper)} := by decide

theorem partialCarve_control_onePair_both :
    let carved : Finset (Fin 1 × PartialCarveSide) := {(0, upper), (0, lower)}
    (partialCarveIntactPairs carved).card = 0 ∧ (partialCarveSinglePairs carved).card = 0 ∧
    (partialCarveFullPairs carved).card = 1 ∧ partialCarveSurvivors carved = ∅ := by decide

end Controls

end SmoothPoincare.MasterTwo
