import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Fintype.Pi
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.Instances.Real.Lemmas

/-! # Finite lattice-cube neighborhoods of Euclidean compact sets

QAF-F09-E02, bounded component B, prepared for Edward B. Baker III with OpenAI Codex
assistance on 1 December 2026. Input checkout `e4ed8396` with its locked Lean and mathlib
versions. Configured GPT-6.2 Sol / ultra. Independent serving metadata unavailable.
The checked scope is the finite compact neighborhood in Euclidean coordinates.
-/

open Metric Set

namespace SmoothPoincare.QAF

variable {n : ℕ}

/-- The closed coordinate cube with lower corner `mesh * k` and side length `mesh`
when the mesh is positive. Its vertices belong to the same scaled integer lattice. -/
def closedLatticeCube (mesh : ℝ) (k : Fin n → ℤ) : Set (EuclideanSpace ℝ (Fin n)) :=
  {x | ∀ i, mesh * (k i : ℝ) ≤ x i ∧ x i ≤ mesh * ((k i : ℝ) + 1)}

/-- The union of the cubes having the given lattice indices. -/
def cubicalCarrier (mesh : ℝ) (K : Finset (Fin n → ℤ)) : Set (EuclideanSpace ℝ (Fin n)) :=
  ⋃ k ∈ K, closedLatticeCube mesh k

private def coordinates : EuclideanSpace ℝ (Fin n) ≃ₜ (Fin n → ℝ) :=
  PiLp.homeomorph 2 (fun _ => ℝ)

/-- Every closed lattice cube is compact. -/
theorem isCompact_closedLatticeCube (mesh : ℝ) (k : Fin n → ℤ) :
    IsCompact (closedLatticeCube mesh k) :=
  coordinates.isCompact_preimage.mpr <| isCompact_pi_infinite fun _ => isCompact_Icc

/-- Every finite lattice-cube carrier is compact. -/
theorem isCompact_cubicalCarrier (mesh : ℝ) (K : Finset (Fin n → ℤ)) :
    IsCompact (cubicalCarrier mesh K) :=
  K.isCompact_biUnion fun k _ => isCompact_closedLatticeCube mesh k

private theorem mem_closedLatticeCube_floor {mesh : ℝ} (hmesh : 0 < mesh)
    (x : EuclideanSpace ℝ (Fin n)) :
    x ∈ closedLatticeCube mesh (fun i => ⌊x i / mesh⌋) := by
  intro i
  constructor
  · simpa only [mul_comm mesh] using (le_div_iff₀ hmesh).mp (Int.floor_le (x i / mesh))
  · simpa only [mul_comm mesh] using
      ((div_lt_iff₀ hmesh).mp (Int.lt_floor_add_one (x i / mesh))).le

private theorem dist_coordinates_le_mesh {mesh : ℝ} (hmesh : 0 ≤ mesh) {k : Fin n → ℤ}
    {x y : EuclideanSpace ℝ (Fin n)} (hx : x ∈ closedLatticeCube mesh k)
    (hy : y ∈ closedLatticeCube mesh k) : dist (coordinates x) (coordinates y) ≤ mesh := by
  refine (dist_pi_le_iff hmesh).mpr fun i => ?_
  change dist (x i) (y i) ≤ mesh
  rw [Real.dist_eq, abs_le]
  obtain ⟨hxl, hxu⟩ := hx i
  obtain ⟨hyl, hyu⟩ := hy i
  simp only [mul_add, mul_one] at hxu hyu
  constructor <;> linarith

/-- A compact subset of an open Euclidean set lies in the interior of a compact
carrier formed by finitely many closed cubes on one scaled integer lattice. -/
theorem exists_finite_cubical_neighborhood {S U : Set (EuclideanSpace ℝ (Fin n))}
    (hS : IsCompact S) (hU : IsOpen U) (hSU : S ⊆ U) :
    ∃ (mesh : ℝ) (K : Finset (Fin n → ℤ)), 0 < mesh ∧
      IsCompact (cubicalCarrier mesh K) ∧ S ⊆ interior (cubicalCarrier mesh K) ∧
      cubicalCarrier mesh K ⊆ U := by
  classical
  let S' := coordinates '' S
  have hS' : IsCompact S' := hS.image coordinates.continuous
  obtain ⟨ε, hε, hεU⟩ := hS'.exists_thickening_subset_open
    (coordinates.isOpen_image.mpr hU) (image_mono hSU)
  let mesh := ε / 2
  have hmesh : 0 < mesh := half_pos hε
  let V := thickening mesh S'
  have hVbounded : Bornology.IsBounded V := hS'.isBounded.thickening
  obtain ⟨R, hR⟩ := (isBounded_iff_subset_closedBall (0 : Fin n → ℝ)).mp hVbounded
  let bounds := Fintype.piFinset (fun _ : Fin n => Finset.Icc ⌊-R / mesh⌋ ⌊R / mesh⌋)
  let K := bounds.filter (fun k => closedLatticeCube mesh k ⊆ U)
  refine ⟨mesh, K, hmesh, isCompact_cubicalCarrier mesh K, ?_, ?_⟩
  · have hcover : coordinates ⁻¹' V ⊆ cubicalCarrier mesh K := by
      intro x hx
      have hxV : coordinates x ∈ V := hx
      let k : Fin n → ℤ := fun i => ⌊x i / mesh⌋
      have hxk : x ∈ closedLatticeCube mesh k := mem_closedLatticeCube_floor hmesh x
      have hkBounds : k ∈ bounds := by
        apply Fintype.mem_piFinset.mpr
        intro i
        have habs : |x i| ≤ R := by
          have hdist := (dist_le_pi_dist (coordinates x) 0 i).trans (hR hxV)
          change dist (x i) 0 ≤ R at hdist
          simpa only [Real.dist_eq, sub_zero] using hdist
        obtain ⟨hl, hu⟩ := abs_le.mp habs
        exact Finset.mem_Icc.mpr ⟨Int.floor_mono (div_le_div_of_nonneg_right hl hmesh.le),
          Int.floor_mono (div_le_div_of_nonneg_right hu hmesh.le)⟩
      have hkU : closedLatticeCube mesh k ⊆ U := by
        intro y hy
        obtain ⟨z, hz, hxz⟩ := mem_thickening_iff.mp hxV
        have hyz : dist (coordinates y) z < ε := calc
          dist (coordinates y) z ≤ dist (coordinates y) (coordinates x) +
              dist (coordinates x) z := dist_triangle _ _ _
          _ ≤ mesh + dist (coordinates x) z :=
            add_le_add (dist_coordinates_le_mesh hmesh.le hy hxk) le_rfl
          _ < ε := by dsimp [mesh] at hxz ⊢; linarith
        obtain ⟨w, hw, hwy⟩ := hεU (mem_thickening_iff.mpr ⟨z, hz, hyz⟩)
        exact coordinates.injective hwy ▸ hw
      exact mem_iUnion₂.mpr ⟨k, Finset.mem_filter.mpr ⟨hkBounds, hkU⟩, hxk⟩
    have hSpre : S ⊆ coordinates ⁻¹' V := fun x hx =>
      self_subset_thickening hmesh S' (mem_image_of_mem coordinates hx)
    exact hSpre.trans (interior_maximal hcover (isOpen_thickening.preimage coordinates.continuous))
  · intro x hx
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
    exact (Finset.mem_filter.mp hk).2 hxk

end SmoothPoincare.QAF
