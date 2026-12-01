import DifferentialGeometry.Geometry.Metric.NeighborhoodRetraction
import SmoothPoincare.MasterTwo.MarkedPoleSpace

/-! # A Euclidean neighborhood retract of the original puncture

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `e4ed83968571`, mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.
Actual serving metadata unavailable.
-/

open Set Topology SmoothPoincare.MasterTwo
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

/-- The original puncture embeds as a closed subspace of an open Euclidean set and has
a continuous retraction there. The left inverse returns points of `poleOpen p` itself. -/
theorem poleOpen_exists_euclidean_neighborhood_retract
    {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
    [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
    [IsManifold I ∞ M] [I.Boundaryless] (p : M) :
    ∃ (n : ℕ) (V : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin n)))
      (i : C(poleOpen p, V)) (r : C(V, poleOpen p)),
      IsClosedEmbedding i ∧ r.comp i = ContinuousMap.id (poleOpen p) := by
  let : Nonempty M := ⟨p⟩
  obtain ⟨n, e, he, hemb, hderiv⟩ := exists_embedding_euclidean_of_compact (I := I) (M := M)
  obtain ⟨r, U, hU, heU, hr, hleft⟩ :=
    DifferentialGeometry.Geometry.exists_smooth_neighborhood_retraction he hemb.isEmbedding hderiv
  let V : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin n)) :=
    ⟨U ∩ r ⁻¹' (poleOpen p : Set M), hr.continuousOn.isOpen_inter_preimage hU (poleOpen p).isOpen⟩
  have hi_mem (x : poleOpen p) : e x ∈ V := by
    refine ⟨heU (mem_range_self (x : M)), ?_⟩
    change r (e x) ∈ poleOpen p
    rw [hleft]
    exact x.property
  let i : C(poleOpen p, V) :=
    ⟨fun x => ⟨e x, hi_mem x⟩, (he.continuous.comp continuous_subtype_val).subtype_mk _⟩
  have hrV : Continuous (fun z : V => r z) :=
    continuousOn_iff_continuous_domRestrict.mp (hr.continuousOn.mono inter_subset_left)
  let rV : C(V, poleOpen p) := ⟨fun z => ⟨r z, z.property.2⟩, hrV.subtype_mk _⟩
  have hsplit (x : poleOpen p) : rV (i x) = x := Subtype.ext (hleft x)
  have hrange : range i = (Subtype.val : V → EuclideanSpace ℝ (Fin n)) ⁻¹' range e := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      exact mem_range_self (x : M)
    · rintro ⟨x, hx⟩
      have hxopen : x ∈ poleOpen p := (hleft x).symm ▸ hx ▸ z.property.2
      exact ⟨⟨x, hxopen⟩, Subtype.ext hx⟩
  refine ⟨n, V, i, rV, ⟨?_, ?_⟩, ContinuousMap.ext hsplit⟩
  · exact (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp
      (hemb.isEmbedding.comp IsEmbedding.subtypeVal)
  · rw [hrange]
    exact hemb.isClosed_range.preimage continuous_subtype_val

end SmoothPoincare.QAF
