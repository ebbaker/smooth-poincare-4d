import SmoothPoincare.MasterTwo.SmoothCornerExtension
import SmoothPoincare.MasterTwo.SmoothBoundaryNeighborhood

/-! # Extending face data at every point of the closed simplex boundary

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
-/

noncomputable section

open Set
open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo

/-- Boundary in the reduced coordinates of the actual simplex, including its slanted face. -/
def closedSimplexFaces (n : ℕ) : Set (Fin n → ℝ) :=
  reducedBarycentricSimplex n ∩ {x | ∃ i, barycentricWeights x i = 0}

private theorem continuous_barycentricWeight {n : ℕ} (i : Fin (n+1)) :
    Continuous (fun x : Fin n → ℝ => barycentricWeights x i) :=
  (continuous_apply i).comp (contMDiff_barycentricWeights n).continuous

theorem isClosed_closedSimplexFaces (n : ℕ) : IsClosed (closedSimplexFaces n) := by
  have hc : IsClosed (reducedBarycentricSimplex n) := by
    change IsClosed ({x : Fin n → ℝ | ∀ i, 0 ≤ x i} ∩ {x | ∑ i, x i ≤ 1})
    have h : {x : Fin n → ℝ | ∀ i, 0 ≤ x i} = ⋂ i : Fin n, {x : Fin n → ℝ | 0 ≤ x i} := by
      ext; simp
    rw [h]
    exact (isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)).inter
      (isClosed_le (by fun_prop) continuous_const)
  have hb : {x : Fin n → ℝ | ∃ i, barycentricWeights x i = 0} =
      ⋃ i : Fin (n+1), {x | barycentricWeights x i = 0} := by ext; simp
  exact hc.inter (hb ▸ isClosed_iUnion_of_finite (fun i =>
    isClosed_eq (continuous_barycentricWeight i) continuous_const))

/-- A map specified on the boundary needs only a local ambient smooth representative on
each face separately. Near every boundary point there is one smooth representative for
all the faces there, including every higher intersection. -/
theorem closedSimplexFaces_has_local_extension {n : ℕ} {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] (f : (Fin n → ℝ) → F)
    (hfaces : ∀ (c : Fin n → ℝ) (i : Fin (n+1)), c ∈ reducedBarycentricSimplex n →
      barycentricWeights c i = 0 → ∃ (U : Set (Fin n → ℝ)) (g : (Fin n → ℝ) → F),
        IsOpen U ∧ c ∈ U ∧ ContDiffOn ℝ ∞ g U ∧
        EqOn g f ((U ∩ reducedBarycentricSimplex n) ∩ {x | barycentricWeights x i = 0}))
    {c : Fin n → ℝ} (hc : c ∈ closedSimplexFaces n) :
    ∃ (V : Set (Fin n → ℝ)) (g : (Fin n → ℝ) → F),
      IsOpen V ∧ c ∈ V ∧ ContDiffOn ℝ ∞ g V ∧ EqOn g f (V ∩ closedSimplexFaces n) := by
  classical
  let s := Finset.univ.filter (fun i => barycentricWeights c i = 0)
  have in_s (i : Fin (n+1)) : i ∈ s ↔ barycentricWeights c i = 0 := by simp [s]
  have perFace (i : Fin (n+1)) : ∃ (U : Set (Fin n → ℝ)) (g : (Fin n → ℝ) → F),
      IsOpen U ∧ c ∈ U ∧ ContDiffOn ℝ ∞ g U ∧ (i ∈ s →
        EqOn g f ((U ∩ reducedBarycentricSimplex n) ∩ {x | barycentricWeights x i = 0})) := by
    by_cases hi : i ∈ s
    · obtain ⟨U,g,ho,hcU,hg,heq⟩ := hfaces c i hc.1 ((in_s i).mp hi)
      exact ⟨U,g,ho,hcU,hg, fun _ => heq⟩
    · exact ⟨univ,fun _ => 0,isOpen_univ,mem_univ _,contDiffOn_const,fun h => (hi h).elim⟩
  choose U g ho hmem hg heq using perFace
  obtain ⟨r,hr⟩ := exists_pos_barycentricWeight c
  obtain ⟨W,G,hW,hcW,hG,hsub,htrace⟩ :=
    exists_contDiffOn_eqOn_reducedSimplexFaces c r s U g hr (fun i hi => (in_s i).mp hi)
      (fun i _ => ho i) (fun i _ => hmem i) (fun i _ => hg i) (by
        intro i hi j hj x hx
        exact (heq i hi ⟨⟨hx.1.1.1,hx.1.2⟩,hx.2.1⟩).trans
          (heq j hj ⟨⟨hx.1.1.2,hx.1.2⟩,hx.2.2⟩).symm)
  let V := ⋂ i : {i : Fin (n+1) // i ∉ s}, {x : Fin n → ℝ | barycentricWeights x i.val ≠ 0}
  have hV : IsOpen V := isOpen_iInter_of_finite fun i =>
    (isClosed_eq (continuous_barycentricWeight i.val) continuous_const).isOpen_compl
  refine ⟨W ∩ V,G,hW.inter hV,⟨hcW,mem_iInter.mpr (fun i hi => i.property ((in_s _).mpr hi))⟩,
    hG.mono inter_subset_left, ?_⟩
  rintro x ⟨⟨hxW,hxV⟩,hxD,i,hi⟩
  have his : i ∈ s := by
    by_contra h
    exact (mem_iInter.mp hxV ⟨i,h⟩) hi
  exact (htrace i his ⟨⟨hxW,hxD⟩,hi⟩).trans (heq i his ⟨⟨hsub i his hxW,hxD⟩,hi⟩)

/-- Facewise local smoothness on the genuine closed faces suffices to extend their
values by one smooth ambient vector field in the full reduced-coordinate space. -/
theorem exists_smooth_extension_of_closedSimplexFaces {n : ℕ} {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] (f : (Fin n → ℝ) → F)
    (hfaces : ∀ (c : Fin n → ℝ) (i : Fin (n+1)), c ∈ reducedBarycentricSimplex n →
      barycentricWeights c i = 0 → ∃ (U : Set (Fin n → ℝ)) (g : (Fin n → ℝ) → F),
        IsOpen U ∧ c ∈ U ∧ ContDiffOn ℝ ∞ g U ∧
        EqOn g f ((U ∩ reducedBarycentricSimplex n) ∩ {x | barycentricWeights x i = 0}))
    : ∃ g : (Fin n → ℝ) → F, ContDiff ℝ ∞ g ∧ EqOn g f (closedSimplexFaces n) := by
  apply exists_smoothVectorExtension_of_local (isClosed_closedSimplexFaces n)
  intro c hc
  obtain ⟨U,g,hU,hcU,hg,heq⟩ := closedSimplexFaces_has_local_extension f hfaces hc
  exact ⟨U,hU.mem_nhds hcU,g,hg,heq⟩

end SmoothPoincare.MasterTwo
