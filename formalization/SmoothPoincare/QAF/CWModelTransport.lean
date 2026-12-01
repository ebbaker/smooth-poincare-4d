import SmoothPoincare.QAF.CompactFrameTopology

/-! # Universe transport for classical CW models

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
checkout 43da255e. Independent serving metadata is unavailable.
-/

open Metric Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF

universe u v

variable {Y : Type v} [TopologicalSpace Y] [c : CWComplex (univ : Set Y)]

private def liftedCellMap (n : ℕ) (i : ULift.{u} (RelCWComplex.cell (univ : Set Y) n)) :
    PartialEquiv (Fin n → ℝ) (ULift.{u} Y) :=
  (RelCWComplex.map n i.down).transEquiv Homeomorph.ulift.symm.toEquiv

private theorem image_liftedCellMap (n : ℕ)
    (i : ULift.{u} (RelCWComplex.cell (univ : Set Y) n)) (s : Set (Fin n → ℝ)) :
    liftedCellMap n i '' s = Homeomorph.ulift ⁻¹' (RelCWComplex.map n i.down '' s) := by
  ext x
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact ⟨z, hz, rfl⟩
  · rintro ⟨z, hz, heq⟩
    exact ⟨z, hz, congrArg ULift.up heq⟩

/-- Lift the carrier and the indexing types, leaving each parameter ball intact. -/
@[instance_reducible]
def cwComplex_ulift : CWComplex (univ : Set (ULift.{u} Y)) where
  cell n := ULift.{u} (RelCWComplex.cell (univ : Set Y) n)
  map := liftedCellMap
  source_eq n i := RelCWComplex.source_eq n i.down
  continuousOn n i :=
    (Homeomorph.ulift : ULift.{u} Y ≃ₜ Y).symm.continuous.comp_continuousOn
      (RelCWComplex.continuousOn n i.down)
  continuousOn_symm n i := (RelCWComplex.continuousOn_symm n i.down).comp
    (Homeomorph.ulift : ULift.{u} Y ≃ₜ Y).continuous.continuousOn (mapsTo_preimage _ _)
  pairwiseDisjoint' := by
    intro i _ j _ hij
    change Disjoint (liftedCellMap i.1 i.2 '' ball 0 1) (liftedCellMap j.1 j.2 '' ball 0 1)
    rw [image_liftedCellMap, image_liftedCellMap]
    let down : (Σ n, ULift.{u} (RelCWComplex.cell (univ : Set Y) n)) ≃
        (Σ n, RelCWComplex.cell (univ : Set Y) n) :=
      Equiv.sigmaCongrRight fun _ => Equiv.ulift
    exact (CWComplex.disjoint_openCell_of_ne (down.injective.ne hij)).preimage _
  mapsTo' := by
    intro n i
    obtain ⟨J, hJ⟩ := CWComplex.mapsTo n i.down
    refine ⟨fun m => (J m).map Equiv.ulift.symm.toEmbedding, ?_⟩
    intro z hz
    have h := hJ hz
    simp only [mem_iUnion] at h ⊢
    obtain ⟨m, hm, j, hj, hmem⟩ := h
    refine ⟨m, hm, ULift.up j, Finset.mem_map.2 ⟨j, hj, rfl⟩, ?_⟩
    rw [image_liftedCellMap]
    exact hmem
  closed' A _ hA := by
    let e : ULift.{u} Y ≃ₜ Y := Homeomorph.ulift
    have hb : IsClosed (e.symm ⁻¹' A) := c.closed' _ (subset_univ _) fun n j => by
      have h := (hA n (ULift.up j)).preimage e.symm.continuous
      rw [image_liftedCellMap, preimage_inter, preimage_preimage] at h
      exact h
    exact e.symm.isClosed_preimage.mp hb
  union' := by
    apply eq_univ_iff_forall.2
    intro x
    have hx : x.down ∈ ⋃ (n : ℕ) (j : RelCWComplex.cell (univ : Set Y) n),
        RelCWComplex.map n j '' closedBall 0 1 := by
      change x.down ∈ ⋃ (n : ℕ) (j : RelCWComplex.cell (univ : Set Y) n),
        RelCWComplex.closedCell n j
      rw [CWComplex.union]
      exact mem_univ _
    obtain ⟨n, j, h⟩ := mem_iUnion₂.1 hx
    refine mem_iUnion₂.2 ⟨n, ULift.up j, ?_⟩
    rw [image_liftedCellMap]
    exact h

/-- A small Hausdorff classical CW model supplies a model at the universe of the original space. -/
theorem hasCWHomotopyType_of_small_model
    (X : TopCat.{u}) (Y : TopCat.{0}) [T2Space Y] [CWComplex (univ : Set Y)]
    (h : X ≃ₕ Y) : HasCWHomotopyType X := by
  let e : Y ≃ₜ ULift.{u} Y := Homeomorph.ulift.symm
  exact ⟨TopCat.of (ULift.{u} Y), e.t2Space, ⟨cwComplex_ulift⟩,
    ⟨h.trans e.toHomotopyEquiv⟩⟩

end SmoothPoincare.QAF
