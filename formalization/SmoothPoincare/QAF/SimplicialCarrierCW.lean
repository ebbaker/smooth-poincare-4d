import SmoothPoincare.QAF.SimplexFaceCharts
import DifferentialGeometry.Topology.SimplicialComplex.Weights.DualSkeleton
import Mathlib.Topology.CWComplex.Classical.Finite

/-! # Classical CW structure and skeleta of a finite geometric simplicial complex

For Edward B. Baker III with OpenAI Codex, 1 December 2026, QAF-F09-E02.
Input checkout `c273fe950b431077c1b51db2d06f3f54d5f303ce` and the same-packet face charts.
Independent serving metadata is unavailable. Each cell is an actual geometric face
of the specified carrier. The skeleton comparison uses the pinned
`DifferentialGeometry.Topology.Engulfing.skeleton`.
-/

noncomputable section

open Geometry Metric Set
open DifferentialGeometry.Topology.SimplicialComplex (geometricFaceCostar)

namespace SmoothPoincare.QAF

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private def SimplicialCell (L : SimplicialComplex ℝ E) (k : ℕ) :=
  {s : Finset E // s ∈ L.faces ∧ s.card = k + 1}

private theorem finite_simplicialCell (L : SimplicialComplex ℝ E) [Finite L.faces] (k : ℕ) :
    Finite (SimplicialCell L k) := by
  refine Finite.of_injective (fun s : SimplicialCell L k => (⟨s.val, s.property.1⟩ : L.faces)) ?_
  intro s t h
  exact Subtype.ext (congrArg (fun s : L.faces => s.val) h)

private theorem eventually_empty_simplicialCell (L : SimplicialComplex ℝ E) [Finite L.faces] :
    ∀ᶠ k in Filter.atTop, IsEmpty (SimplicialCell L k) := by
  obtain ⟨N, hN⟩ := Finite.bddAbove_range (fun s : L.faces => s.val.card)
  refine Filter.eventually_atTop.2 ⟨N, fun k hk => ⟨fun s => ?_⟩⟩
  have hcard : s.val.card ≤ N := hN (mem_range_self (⟨s.val, s.property.1⟩ : L.faces))
  have hd := s.property.2
  omega

private def simplicialCellMap (L : SimplicialComplex ℝ E) (k : ℕ) (s : SimplicialCell L k) :
    PartialEquiv (Fin k → ℝ) L.space :=
  simplexFaceChart L s.val s.property.1 s.property.2

private theorem image_simplicialCellMap_closedBall (L : SimplicialComplex ℝ E) (k : ℕ)
    (s : SimplicialCell L k) :
    simplicialCellMap L k s '' closedBall 0 1 = Subtype.val ⁻¹' convexHull ℝ (s.val : Set E) :=
  simplexFaceChart_image_closedBall L s.val s.property.1 s.property.2

private theorem face_subset_of_mem_hull_outside_costar (L : SimplicialComplex ℝ E)
    {s t : Finset E} (ht : t ∈ L.faces) {x : E} (hxt : x ∈ convexHull ℝ (t : Set E))
    (hxs : x ∉ (geometricFaceCostar L s).space) : s ⊆ t := by
  by_contra h
  exact hxs (SimplicialComplex.mem_space_iff.2 ⟨t, ⟨ht, h⟩, hxt⟩)

private theorem pairwiseDisjoint_simplicialCellMap (L : SimplicialComplex ℝ E) :
    (univ : Set (Σ k, SimplicialCell L k)).PairwiseDisjoint
      (fun i => simplicialCellMap L i.1 i.2 '' ball 0 1) := by
  intro i _ j _ hij
  refine disjoint_left.2 ?_
  intro x hi hj
  change x ∈ simplicialCellMap L i.1 i.2 '' ball 0 1 at hi
  change x ∈ simplicialCellMap L j.1 j.2 '' ball 0 1 at hj
  rw [simplicialCellMap, simplexFaceChart_image_ball] at hi hj
  have hi' : x.val ∈ convexHull ℝ (i.2.val : Set E) \ (geometricFaceCostar L i.2.val).space := hi
  have hj' : x.val ∈ convexHull ℝ (j.2.val : Set E) \ (geometricFaceCostar L j.2.val).space := hj
  have hface : i.2.val = j.2.val := Finset.Subset.antisymm
    (face_subset_of_mem_hull_outside_costar L j.2.property.1 hj'.1 hi'.2)
    (face_subset_of_mem_hull_outside_costar L i.2.property.1 hi'.1 hj'.2)
  apply hij
  rcases i with ⟨a, i⟩
  rcases j with ⟨b, j⟩
  have hcard := congrArg Finset.card hface
  change i.val.card = j.val.card at hcard
  have ha := i.property.2
  have hb := j.property.2
  have hab : a = b := by omega
  subst b
  exact congrArg (Sigma.mk a) (Subtype.ext hface)

private theorem mapsTo_simplicialCellMap_boundary (L : SimplicialComplex ℝ E)
    (k : ℕ) (s : SimplicialCell L k) :
    MapsTo (simplicialCellMap L k s) (sphere 0 1)
      (⋃ (m < k) (t : SimplicialCell L m), simplicialCellMap L m t '' closedBall 0 1) := by
  classical
  intro z hz
  let x := simplicialCellMap L k s z
  have hx : x ∈ simplexFaceChart L s.val s.property.1 s.property.2 '' sphere 0 1 :=
    mem_image_of_mem _ hz
  rw [simplexFaceChart_image_sphere] at hx
  change x.val ∈ convexHull ℝ (s.val : Set E) ∩ (geometricFaceCostar L s.val).space at hx
  obtain ⟨t, ht, hxt⟩ := SimplicialComplex.mem_space_iff.1 hx.2
  have ht' : t ∈ L.faces ∧ ¬s.val ⊆ t := ht
  let u := s.val ∩ t
  have hxu : x.val ∈ convexHull ℝ (u : Set E) := by
    rw [Finset.coe_inter, ← L.convexHull_inter_convexHull s.property.1 ht'.1]
    exact ⟨hx.1, hxt⟩
  have hu : u.Nonempty := Finset.coe_nonempty.1 (convexHull_nonempty_iff.1 ⟨_, hxu⟩)
  have hsub : u ⊆ s.val := Finset.inter_subset_left
  have huFace := L.down_closed s.property.1 hsub hu
  have hproper : u ⊂ s.val := Finset.ssubset_iff_subset_ne.2 ⟨hsub, fun he =>
    ht'.2 (he ▸ (Finset.inter_subset_right : u ⊆ t))⟩
  let m := u.card - 1
  have hcard : u.card = m + 1 := (Nat.sub_add_cancel (Finset.card_pos.2 hu)).symm
  have hlt : m < k := by
    have h := Finset.card_lt_card hproper
    have hs := s.property.2
    omega
  let cell : SimplicialCell L m := ⟨u, huFace, hcard⟩
  refine mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨hlt, mem_iUnion.2 ⟨cell, ?_⟩⟩⟩
  rw [image_simplicialCellMap_closedBall]
  exact hxu

private theorem iUnion_simplicialCellMap_closedBall (L : SimplicialComplex ℝ E) :
    (⋃ (k : ℕ) (s : SimplicialCell L k), simplicialCellMap L k s '' closedBall 0 1) = univ := by
  apply eq_univ_iff_forall.2
  intro x
  obtain ⟨s, hs, hx⟩ := SimplicialComplex.mem_space_iff.1 x.property
  let k := s.card - 1
  have hcard : s.card = k + 1 :=
    (Nat.sub_add_cancel (Finset.card_pos.2 (L.nonempty_of_mem_faces hs))).symm
  let cell : SimplicialCell L k := ⟨s, hs, hcard⟩
  refine mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨cell, ?_⟩⟩
  rw [image_simplicialCellMap_closedBall]
  exact hx

/-- A finite geometric simplicial complex gives a classical CW structure on its actual carrier. -/
@[instance_reducible]
def cwComplex_simplicialCarrier (L : SimplicialComplex ℝ E) [Finite L.faces] :
    Topology.CWComplex (univ : Set L.space) :=
  Topology.CWComplex.mkFinite univ (SimplicialCell L) (simplicialCellMap L)
    (eventually_empty_simplicialCell L) (finite_simplicialCell L)
    (fun _ s => simplexFaceChart_source L s.val s.property.1 s.property.2)
    (fun _ s => continuousOn_simplexFaceChart L s.val s.property.1 s.property.2)
    (fun _ s => continuousOn_simplexFaceChart_symm L s.val s.property.1 s.property.2)
    (pairwiseDisjoint_simplicialCellMap L) (mapsTo_simplicialCellMap_boundary L)
    (iUnion_simplicialCellMap_closedBall L)

theorem finite_cwComplex_simplicialCarrier (L : SimplicialComplex ℝ E) [Finite L.faces] :
    letI := cwComplex_simplicialCarrier L
    Topology.CWComplex.Finite (univ : Set L.space) := by
  let : Topology.CWComplex (univ : Set L.space) := cwComplex_simplicialCarrier L
  exact {
    eventually_isEmpty_cell := eventually_empty_simplicialCell L
    finite_cell := finite_simplicialCell L }

/-- The classical and geometric skeleta agree as subsets of the same carrier in every dimension. -/
theorem cwComplex_simplicialCarrier_skeleton (L : SimplicialComplex ℝ E) [Finite L.faces] (k : ℕ) :
    letI := cwComplex_simplicialCarrier L
    (Topology.CWComplex.skeleton (univ : Set L.space) k : Set L.space) =
      Subtype.val ⁻¹' (DifferentialGeometry.Topology.Engulfing.skeleton L k).space := by
  let : Topology.CWComplex (univ : Set L.space) := cwComplex_simplicialCarrier L
  rw [Topology.CWComplex.coe_skeletonLT, empty_union]
  ext x
  simp only [mem_iUnion, exists_prop, mem_preimage]
  constructor
  · rintro ⟨m, hm, f, hx⟩
    change x ∈ simplicialCellMap L m f '' closedBall 0 1 at hx
    rw [image_simplicialCellMap_closedBall] at hx
    have hm' : m < k + 1 := by exact_mod_cast hm
    have hcard := f.property.2
    exact SimplicialComplex.mem_space_iff.2 ⟨f.val, ⟨f.property.1, by omega⟩, hx⟩
  · intro hx
    obtain ⟨s, hs, hxs⟩ := SimplicialComplex.mem_space_iff.1 hx
    have hs' : s ∈ L.faces ∧ s.card ≤ k + 1 := hs
    let m := s.card - 1
    have hcard : s.card = m + 1 :=
      (Nat.sub_add_cancel (Finset.card_pos.2 (L.nonempty_of_mem_faces hs'.1))).symm
    have hm : m < k + 1 := by omega
    let cell : SimplicialCell L m := ⟨s, hs'.1, hcard⟩
    refine ⟨m, by exact_mod_cast hm, cell, ?_⟩
    change x ∈ simplicialCellMap L m cell '' closedBall 0 1
    rw [image_simplicialCellMap_closedBall]
    exact hxs

end SmoothPoincare.QAF
