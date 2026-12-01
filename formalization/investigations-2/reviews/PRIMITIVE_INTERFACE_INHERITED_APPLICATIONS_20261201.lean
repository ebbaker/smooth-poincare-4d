import SmoothPoincare

/-! Independent owner controls for Edward B. Baker III with OpenAI Codex,
1 December 2026 (America/New_York). Baseline `6945e9e9` and the prior
relative-boundary working tree. Exact serving settings unavailable. -/

open scoped BigOperators

namespace SmoothPoincare.MasterTwo.PrimitiveInterfaceReplay

/-- Reversing the selected remainder's meridional orientation preserves
the absolute period, with one component and one positive multiplicity. -/
theorem negative_meridian_has_one_weight_and_positive_area {ι : Type*}
    {components : Finset ι} {weight degree : ι → ℤ} {P : ℝ}
    (hweight : ∀ i ∈ components, 0 < weight i)
    (harea : ∀ i ∈ components, 0 < (degree i : ℝ) * P)
    (hdegree : ∑ i ∈ components, weight i * degree i = -1) :
    P < 0 ∧ ∃ i, components = {i} ∧ weight i = 1 ∧ degree i = -1 ∧
      (degree i : ℝ) * P = -P := by
  obtain ⟨hp, hcount, hcomponent⟩ :=
    chamberWeights_of_positive_component_area hweight harea hdegree (Or.inr rfl)
  have hP : P < 0 := by simpa using hp
  obtain ⟨i, hi⟩ := Finset.card_eq_one.mp hcount
  obtain ⟨hw, hd, ha⟩ := hcomponent i (by simp [hi])
  exact ⟨hP, i, hi, hw, hd, ha.trans (abs_of_neg hP)⟩

/-- Two tubes and two compressions cannot account for this rank change
between equal genera. The path already takes the relative trace maps as input. -/
theorem no_two_move_pairs_for_rank_three_to_zero (g : ℕ) :
    ¬ BranchedRankPath g 3 g 0 2 2 := by
  intro h
  have hr := (branchedRank_moveDistance h).2.1
  norm_num [Nat.dist] at hr

/-- A one-pair path can realize a numerical unit rank decrease. This
numeric control carries no pictured curve, disk or framing. -/
theorem one_move_pair_for_rank_three_to_two (g : ℕ) :
    BranchedRankPath g 3 g 2 1 1 := by
  exact BranchedRankPath.tube (r' := 2) (by decide) (by decide)
    (BranchedRankPath.compression (r' := 2) (by decide) (by decide) (.nil g 2))

/-- The common terminal object is required on both addition-only paths. -/
theorem common_stabilization_of_rank_three_and_zero_has_genus_at_least_five
    {q t a b : ℕ} (left : BranchedRankPath 2 3 q t a 0)
    (right : BranchedRankPath 2 0 q t b 0) : 5 ≤ q := by
  simpa [Nat.dist] using branchedRank_commonStabilization left right

#print axioms negative_meridian_has_one_weight_and_positive_area
#print axioms no_two_move_pairs_for_rank_three_to_zero
#print axioms one_move_pair_for_rank_three_to_two
#print axioms common_stabilization_of_rank_three_and_zero_has_genus_at_least_five

end SmoothPoincare.MasterTwo.PrimitiveInterfaceReplay
