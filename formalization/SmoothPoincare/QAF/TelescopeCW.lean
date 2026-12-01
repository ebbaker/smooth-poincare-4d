import SmoothPoincare.QAF.TelescopePrismCharts
import SmoothPoincare.QAF.TelescopeWeakTopology
import Mathlib.Topology.CWComplex.Classical.Finite
import Mathlib.Basic.Countable.Basic

/-! # Classical CW structure of a cellular mapping telescope

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `71ed31c1c44c`, mathlib `c55e6e786f49`. Actual serving metadata unavailable.
The cells of the quotient are the level cells and the interiors of the prisms.
The attaching family for each cell uses the cells at the two adjacent labels.
-/

open Metric Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

universe u

variable {P : Type u} [TopologicalSpace P] [CWComplex (univ : Set P)]

private abbrev StageCell (P : Type u) [TopologicalSpace P] [CWComplex (univ : Set P)] :=
  RelCWComplex.cell (univ : Set P)

private inductive Cell (P : Type u) [TopologicalSpace P] [CWComplex (univ : Set P)] :
    ℕ → Type u
  | level {k : ℕ} (l : ℕ) (i : StageCell P k) : Cell P k
  | prism {k : ℕ} (l : ℕ) (i : StageCell P k) : Cell P (k + 1)

private theorem eq_stageCell_of_mem_openCell {n m : ℕ} {i : StageCell P n}
    {j : StageCell P m} {x : P} (hi : x ∈ CWComplex.openCell n i)
    (hj : x ∈ CWComplex.openCell m j) : (⟨n, i⟩ : Σ k, StageCell P k) = ⟨m, j⟩ := by
  by_contra h
  exact (disjoint_left.mp (CWComplex.disjoint_openCell_of_ne h)) hi hj

private def cellCode : (Σ k, Cell P k) → Bool × ℕ × (Σ k, StageCell P k)
  | ⟨k, .level l i⟩ => (false, l, ⟨k, i⟩)
  | ⟨_, @Cell.prism _ _ _ k l i⟩ => (true, l, ⟨k, i⟩)

private theorem injective_cellCode : Function.Injective (cellCode (P := P)) := by
  rintro ⟨n, i⟩ ⟨m, j⟩ h
  cases i <;> cases j <;> simp only [cellCode, Prod.mk.injEq, Bool.false_eq_true,
    Bool.true_eq_false, false_and, true_and] at h
  all_goals
    obtain ⟨rfl, h⟩ := h
    cases h
    rfl

section

variable [CWComplex.Finite (univ : Set P)]

private noncomputable def stageFinset (k : ℕ) : Finset (StageCell P k) :=
  letI : Finite (StageCell P k) := CWComplex.FiniteType.finite_cell (C := (univ : Set P)) k
  (finite_univ (α := StageCell P k)).toFinset

private theorem mem_stageFinset (k : ℕ) (i : StageCell P k) : i ∈ stageFinset k := by
  classical
  simp [stageFinset]

private noncomputable def cellsAt (l : ℕ) : (k : ℕ) → Finset (Cell P k)
  | 0 => by
    classical
    exact (stageFinset 0).image (Cell.level l)
  | k + 1 => by
    classical
    exact (stageFinset (k + 1)).image (Cell.level l) ∪ (stageFinset k).image (Cell.prism l)

private theorem level_mem_cellsAt (l k : ℕ) (i : StageCell P k) :
    Cell.level l i ∈ cellsAt l k := by
  classical
  cases k with
  | zero => exact Finset.mem_image_of_mem _ (mem_stageFinset _ i)
  | succ k => exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ (mem_stageFinset _ i))

private theorem prism_mem_cellsAt (l k : ℕ) (i : StageCell P k) :
    Cell.prism l i ∈ cellsAt l (k + 1) := by
  classical
  exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ (mem_stageFinset _ i))

private noncomputable def attachingCells (l k : ℕ) : Finset (Cell P k) := by
  classical
  exact cellsAt l k ∪ cellsAt (l + 1) k

end

variable [CompactSpace P] [T2Space P] (f : C(P, P))

private noncomputable def cellMap : {k : ℕ} → Cell P k →
    PartialEquiv (Fin k → ℝ) (MappingTelescope f)
  | _, .level l i => levelCellMap f l _ i
  | _, .prism l i => prismCellMap f l _ i

private theorem pairwiseDisjoint_cells : (univ : Set (Σ k, Cell P k)).PairwiseDisjoint
    (fun i => cellMap f i.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hij
  have h0 : (0 : unitInterval) < 1 := zero_lt_one
  cases i with
  | @level n l i =>
    cases j with
    | @level m r j =>
      change Disjoint (levelCellMap f l n i '' ball 0 1) (levelCellMap f r m j '' ball 0 1)
      rw [levelCellMap_image_ball, levelCellMap_image_ball, disjoint_left]
      rintro z ⟨x, hx, rfl⟩ ⟨y, hy, heq⟩
      obtain ⟨rfl, rfl, _⟩ := (stage_eq_stage_iff f h0 h0).mp heq.symm
      exact hij (congrArg (fun p : Σ k, StageCell P k => (⟨p.1, Cell.level l p.2⟩ : Σ k, Cell P k))
        (eq_stageCell_of_mem_openCell hx hy))
    | @prism m r j =>
      change Disjoint (levelCellMap f l n i '' ball 0 1) (prismCellMap f r m j '' ball 0 1)
      rw [levelCellMap_image_ball, prismCellMap_image_ball, disjoint_left]
      rintro z ⟨x, _, rfl⟩ ⟨⟨y, t⟩, ⟨_, ht⟩, heq⟩
      exact ht.1.ne ((stage_eq_stage_iff f h0 ht.2).mp heq.symm).2.2
  | @prism n l i =>
    cases j with
    | @level m r j =>
      change Disjoint (prismCellMap f l n i '' ball 0 1) (levelCellMap f r m j '' ball 0 1)
      rw [prismCellMap_image_ball, levelCellMap_image_ball, disjoint_left]
      rintro z ⟨⟨x, t⟩, ⟨_, ht⟩, rfl⟩ ⟨y, _, heq⟩
      exact ht.1.ne ((stage_eq_stage_iff f h0 ht.2).mp heq).2.2
    | @prism m r j =>
      change Disjoint (prismCellMap f l n i '' ball 0 1) (prismCellMap f r m j '' ball 0 1)
      rw [prismCellMap_image_ball, prismCellMap_image_ball, disjoint_left]
      rintro z ⟨⟨x, s⟩, ⟨hx, hs⟩, rfl⟩ ⟨⟨y, t⟩, ⟨hy, ht⟩, heq⟩
      obtain ⟨rfl, rfl, _⟩ := (stage_eq_stage_iff f hs.2 ht.2).mp heq.symm
      exact hij (congrArg (fun p : Σ k, StageCell P k =>
        (⟨p.1 + 1, Cell.prism l p.2⟩ : Σ k, Cell P k)) (eq_stageCell_of_mem_openCell hx hy))

variable [CWComplex.Finite (univ : Set P)]

private def attachingUnion (l n : ℕ) : Set (MappingTelescope f) :=
  ⋃ (k < n) (i ∈ attachingCells l k), cellMap f i '' closedBall 0 1

private theorem level_mem_attachingUnion {l r k n : ℕ} {i : StageCell P k} {x : P}
    (hi : Cell.level r i ∈ attachingCells l k) (hk : k < n) (hx : x ∈ CWComplex.closedCell k i) :
    level f r x ∈ attachingUnion f l n := by
  refine mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨hk, mem_iUnion.2 ⟨Cell.level r i,
    mem_iUnion.2 ⟨hi, ?_⟩⟩⟩⟩
  change level f r x ∈ levelCellMap f r k i '' closedBall 0 1
  rw [levelCellMap_image_closedBall]
  exact ⟨x, hx, rfl⟩

private theorem prism_mem_attachingUnion {l r k n : ℕ} {i : StageCell P k} {x : P}
    (t : unitInterval) (hi : Cell.prism r i ∈ attachingCells l (k + 1)) (hk : k + 1 < n)
    (hx : x ∈ CWComplex.closedCell k i) : stage f r (x, t) ∈ attachingUnion f l n := by
  refine mem_iUnion.2 ⟨k + 1, mem_iUnion.2 ⟨hk, mem_iUnion.2 ⟨Cell.prism r i,
    mem_iUnion.2 ⟨hi, ?_⟩⟩⟩⟩
  change stage f r (x, t) ∈ prismCellMap f r k i '' closedBall 0 1
  rw [prismCellMap_image_closedBall]
  exact ⟨(x, t), ⟨hx, mem_univ t⟩, rfl⟩

private theorem level_boundary_subset (l k : ℕ) (i : StageCell P k) :
    levelCellMap f l k i '' sphere 0 1 ⊆ attachingUnion f l k := by
  classical
  rw [levelCellMap_image_sphere]
  rintro z ⟨x, hx, rfl⟩
  obtain ⟨m, hm, j, hj⟩ := CWComplex.mem_skeletonLT_iff.mp
    (CWComplex.cellFrontier_subset_skeletonLT k i hx)
  exact level_mem_attachingUnion f (Finset.mem_union_left _ (level_mem_cellsAt l m j))
    (by exact_mod_cast hm) (CWComplex.openCell_subset_closedCell m j hj)

private theorem prism_boundary_subset
    (hf : ∀ k : ℕ, MapsTo f (CWComplex.skeleton (univ : Set P) k)
      (CWComplex.skeleton (univ : Set P) k)) (l k : ℕ) (i : StageCell P k) :
    prismCellMap f l k i '' sphere 0 1 ⊆ attachingUnion f l (k + 1) := by
  classical
  refine (prismCellMap_image_sphere_subset f l k i).trans ?_
  rintro z ((⟨x, hx, rfl⟩ | ⟨y, ⟨x, hx, rfl⟩, rfl⟩) | ⟨⟨x, t⟩, ⟨hx, _⟩, rfl⟩)
  · exact level_mem_attachingUnion f (Finset.mem_union_left _ (level_mem_cellsAt l k i))
      (Nat.lt_succ_self k) hx
  · have hx' := hf k (CWComplex.closedCell_subset_skeleton k i hx)
    obtain ⟨m, hm, j, hj⟩ := CWComplex.mem_skeleton_iff.mp hx'
    have hmk : m ≤ k := by exact_mod_cast hm
    exact level_mem_attachingUnion f (Finset.mem_union_right _ (level_mem_cellsAt (l + 1) m j))
      (Nat.lt_succ_of_le hmk) (CWComplex.openCell_subset_closedCell m j hj)
  · obtain ⟨m, hm, j, hj⟩ := CWComplex.mem_skeletonLT_iff.mp
      (CWComplex.cellFrontier_subset_skeletonLT k i hx)
    have hmk : m < k := by exact_mod_cast hm
    exact prism_mem_attachingUnion f t (Finset.mem_union_left _ (prism_mem_cellsAt l m j))
      (Nat.succ_lt_succ hmk) (CWComplex.openCell_subset_closedCell m j hj)

/-- The actual quotient of a compact Hausdorff finite CW stage by a cellular self-map
has the classical CW structure with one level cell and one prism per stage cell and label. -/
@[instance_reducible]
noncomputable def cwComplex
    (hf : ∀ k : ℕ, MapsTo f (CWComplex.skeleton (univ : Set P) k)
      (CWComplex.skeleton (univ : Set P) k)) : CWComplex (univ : Set (MappingTelescope f)) where
  cell := Cell P
  map _ := cellMap f
  source_eq _ i := by
    cases i with
    | level l i => exact levelCellMap_source f l _ i
    | prism l i => exact prismCellMap_source f l _ i
  continuousOn _ i := by
    cases i with
    | level l i => exact continuousOn_levelCellMap f l _ i
    | prism l i => exact continuousOn_prismCellMap f l _ i
  continuousOn_symm _ i := by
    cases i with
    | level l i => exact continuousOn_levelCellMap_symm f l _ i
    | prism l i => exact continuousOn_prismCellMap_symm f l _ i
  pairwiseDisjoint' := pairwiseDisjoint_cells f
  mapsTo' _ i := by
    cases i with
    | level l i =>
      exact ⟨attachingCells l, mapsTo_iff_image_subset.mpr (level_boundary_subset f l _ i)⟩
    | prism l i =>
      exact ⟨attachingCells l, mapsTo_iff_image_subset.mpr (prism_boundary_subset f hf l _ i)⟩
  closed' S _ hS := isClosed_of_isClosed_inter_prisms f S fun l k i => by
    have h := hS (k + 1) (Cell.prism l i)
    change IsClosed (S ∩ prismCellMap f l k i '' closedBall 0 1) at h
    rwa [prismCellMap_image_closedBall] at h
  union' := by
    apply eq_univ_iff_forall.mpr
    intro z
    obtain ⟨l, ⟨x, t⟩, rfl⟩ := exists_stage f z
    have hx : x ∈ ⋃ (k : ℕ) (i : StageCell P k), CWComplex.closedCell k i := by
      rw [CWComplex.union]
      exact mem_univ x
    obtain ⟨k, i, hi⟩ := mem_iUnion₂.mp hx
    refine mem_iUnion₂.mpr ⟨k + 1, Cell.prism l i, ?_⟩
    change stage f l (x, t) ∈ prismCellMap f l k i '' closedBall 0 1
    rw [prismCellMap_image_closedBall]
    exact ⟨(x, t), ⟨hi, mem_univ t⟩, rfl⟩

/-- The cells in the constructed CW structure, over all dimensions, form a countable type. -/
theorem countable_cells
    (hf : ∀ k : ℕ, MapsTo f (CWComplex.skeleton (univ : Set P) k)
      (CWComplex.skeleton (univ : Set P) k)) :
    letI := cwComplex f hf
    Countable (Σ k, RelCWComplex.cell (univ : Set (MappingTelescope f)) k) := by
  let : Finite (Σ k, StageCell P k) :=
    (RelCWComplex.finite_iff_finite_cells (C := (univ : Set P))).mp inferInstance
  change Countable (Σ k, Cell P k)
  exact (injective_cellCode (P := P)).countable

end SmoothPoincare.QAF.MappingTelescope
