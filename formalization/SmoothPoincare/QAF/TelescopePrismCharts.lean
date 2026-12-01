import SmoothPoincare.QAF.TelescopeCellEmbedding
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.PartialHomeomorph.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Characteristic maps for level and prism cells of the telescope

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input checkout `71ed31c1c44c`, mathlib `c55e6e786f49`. Independent serving
metadata is unavailable. The supremum norm separates one coordinate for time.
The prism interior uses the open-strip embedding, and the upper rim uses the seam.
See Hatcher, *Algebraic Topology*, §3.F, p. 312 and Appendix, Theorem A.6.
-/

noncomputable section

open Metric Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

universe u

private theorem prism_mem_ball_iff {k : ℕ} {z : Fin (k + 1) → ℝ} :
    z ∈ ball 0 1 ↔ z 0 ∈ Ioo (-1 : ℝ) 1 ∧ Fin.tail z ∈ ball 0 1 := by
  simp only [mem_ball, dist_pi_lt_iff zero_lt_one, Pi.zero_apply, Real.dist_eq, sub_zero,
    abs_lt, mem_Ioo]
  rw [Fin.forall_fin_succ]
  rfl

private theorem prism_mem_closedBall_iff {k : ℕ} {z : Fin (k + 1) → ℝ} :
    z ∈ closedBall 0 1 ↔ z 0 ∈ Icc (-1 : ℝ) 1 ∧ Fin.tail z ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_pi_le_iff zero_le_one, Pi.zero_apply, Real.dist_eq, sub_zero,
    abs_le, mem_Icc]
  rw [Fin.forall_fin_succ]
  rfl

private def prismTime (s : ℝ) : unitInterval :=
  projIcc 0 1 zero_le_one ((s + 1) / 2)

private theorem continuous_prismTime : Continuous prismTime :=
  continuous_projIcc.comp ((continuous_id.add continuous_const).div_const 2)

private theorem prismTime_val {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) :
    (prismTime s : ℝ) = (s + 1) / 2 := by
  rw [prismTime, projIcc_of_mem zero_le_one ⟨by linarith [hs.1], by linarith [hs.2]⟩]

private theorem prismTime_mem_Ioo {s : ℝ} (hs : s ∈ Ioo (-1 : ℝ) 1) :
    prismTime s ∈ Ioo (0 : unitInterval) 1 := by
  change 0 < (prismTime s : ℝ) ∧ (prismTime s : ℝ) < 1
  rw [prismTime_val ⟨hs.1.le, hs.2.le⟩]
  exact ⟨by linarith [hs.1], by linarith [hs.2]⟩

private theorem mem_Ioo_of_prismTime_mem_Ioo {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1)
    (ht : prismTime s ∈ Ioo (0 : unitInterval) 1) : s ∈ Ioo (-1 : ℝ) 1 := by
  change 0 < (prismTime s : ℝ) ∧ (prismTime s : ℝ) < 1 at ht
  rw [prismTime_val hs] at ht
  exact ⟨by linarith [ht.1], by linarith [ht.2]⟩

private def prismParameters {k : ℕ} (z : Fin k → ℝ) (t : unitInterval) :
    Fin (k + 1) → ℝ :=
  Fin.cons (2 * (t : ℝ) - 1) z

private theorem continuous_prismParameters {k : ℕ} :
    Continuous (fun z : (Fin k → ℝ) × unitInterval => prismParameters z.1 z.2) := by
  apply continuous_pi
  intro j
  cases j using Fin.cases with
  | zero =>
    change Continuous (fun z : (Fin k → ℝ) × unitInterval => 2 * (z.2 : ℝ) - 1)
    exact (continuous_const.mul (continuous_subtype_val.comp continuous_snd)).sub continuous_const
  | succ j =>
    change Continuous (fun z : (Fin k → ℝ) × unitInterval => z.1 j)
    exact (continuous_apply j).comp continuous_fst

private theorem prismParameters_mem_ball {k : ℕ} {z : Fin k → ℝ} (hz : z ∈ ball 0 1)
    {t : unitInterval} (ht : t ∈ Ioo (0 : unitInterval) 1) :
    prismParameters z t ∈ ball 0 1 := by
  rw [prism_mem_ball_iff]
  change (-(1 : ℝ) < 2 * (t : ℝ) - 1 ∧ 2 * (t : ℝ) - 1 < 1) ∧ z ∈ ball 0 1
  change 0 < (t : ℝ) ∧ (t : ℝ) < 1 at ht
  exact ⟨⟨by linarith only [ht.1], by linarith only [ht.2]⟩, hz⟩

private theorem prismParameters_mem_closedBall {k : ℕ} {z : Fin k → ℝ}
    (hz : z ∈ closedBall 0 1) (t : unitInterval) :
    prismParameters z t ∈ closedBall 0 1 := by
  rw [prism_mem_closedBall_iff]
  change (-(1 : ℝ) ≤ 2 * (t : ℝ) - 1 ∧ 2 * (t : ℝ) - 1 ≤ 1) ∧ z ∈ closedBall 0 1
  exact ⟨⟨by linarith [t.2.1], by linarith [t.2.2]⟩, hz⟩

private theorem prismTime_prismParameters {k : ℕ} (z : Fin k → ℝ) (t : unitInterval) :
    prismTime (prismParameters z t 0) = t := by
  apply Subtype.ext
  change (prismTime (2 * (t : ℝ) - 1) : ℝ) = t
  rw [prismTime_val ⟨by linarith [t.2.1], by linarith [t.2.2]⟩]
  ring

private def prismInteriorCoordinates {k : ℕ}
    (z : (ball 0 1 : Set (Fin (k + 1) → ℝ))) :
    (ball 0 1 : Set (Fin k → ℝ)) × Ioo (0 : unitInterval) 1 :=
  (⟨Fin.tail z.val, (prism_mem_ball_iff.mp z.property).2⟩,
    ⟨prismTime (z.val 0), prismTime_mem_Ioo (prism_mem_ball_iff.mp z.property).1⟩)

private theorem isEmbedding_prismInteriorCoordinates (k : ℕ) :
    IsEmbedding (prismInteriorCoordinates (k := k)) := by
  let inv (z : (ball 0 1 : Set (Fin k → ℝ)) × Ioo (0 : unitInterval) 1) :=
    prismParameters z.1.val z.2.val
  have hinv : Continuous inv :=
    continuous_prismParameters.comp
      ((continuous_subtype_val.comp continuous_fst).prodMk
        (continuous_subtype_val.comp continuous_snd))
  have hcoord : Continuous (prismInteriorCoordinates (k := k)) :=
    (((continuous_pi fun j => (continuous_apply j.succ).comp continuous_subtype_val).subtype_mk
      _).prodMk ((continuous_prismTime.comp ((continuous_apply 0).comp
        continuous_subtype_val)).subtype_mk _))
  apply IsEmbedding.of_comp hcoord hinv
  convert (IsEmbedding.subtypeVal :
    IsEmbedding (Subtype.val : (ball 0 1 : Set (Fin (k + 1) → ℝ)) → _)) using 1
  funext z
  change Fin.cons (2 * (prismTime (z.val 0) : ℝ) - 1) (Fin.tail z.val) = z.val
  rw [prismTime_val ⟨(prism_mem_ball_iff.mp z.property).1.1.le,
    (prism_mem_ball_iff.mp z.property).1.2.le⟩]
  rw [show 2 * ((z.val 0 + 1) / 2) - 1 = z.val 0 by ring, Fin.cons_self_tail]

private def chartOfEmbedding {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [Nonempty A] (F : A → B) (s : Set A) (h : IsEmbedding (s.domRestrict F)) :
    PartialEquiv A B :=
  (show InjOn F s from fun x hx y hy he =>
    congrArg Subtype.val (h.injective (show F x = F y from he) :
      (⟨x, hx⟩ : s) = ⟨y, hy⟩)).toPartialEquiv F s

private theorem continuousOn_chartOfEmbedding_symm {A B : Type*}
    [TopologicalSpace A] [TopologicalSpace B] [Nonempty A] (F : A → B) (s : Set A)
    (h : IsEmbedding (s.domRestrict F)) :
    ContinuousOn (chartOfEmbedding F s h).symm (chartOfEmbedding F s h).target := by
  let e := chartOfEmbedding F s h
  rw [continuousOn_iff_continuous_domRestrict]
  let g (y : e.target) : s := ⟨e.symm y, e.map_target y.property⟩
  have hg : Continuous g := h.continuous_iff.mpr
    (continuous_subtype_val.congr fun y => (e.right_inv y.property).symm)
  exact continuous_subtype_val.comp hg

variable {P : Type u} [TopologicalSpace P] [CWComplex (univ : Set P)]

local notation "cellMap" => RelCWComplex.map (D := (∅ : Set P)) (C := (univ : Set P))
local notation "openCell" => RelCWComplex.openCell (D := (∅ : Set P)) (C := (univ : Set P))
local notation "closedCell" => RelCWComplex.closedCell (D := (∅ : Set P)) (C := (univ : Set P))
local notation "cellFrontier" => RelCWComplex.cellFrontier (D := (∅ : Set P)) (C := (univ : Set P))

private theorem isEmbedding_cellMap (k : ℕ) (i : RelCWComplex.cell (D := (∅ : Set P)) (univ : Set P) k) :
    IsEmbedding ((ball 0 1 : Set (Fin k → ℝ)).domRestrict (cellMap k i)) := by
  let e : PartialHomeomorph _ _ :=
    { toPartialEquiv := cellMap k i
      continuousOn_toFun := by
        rw [RelCWComplex.source_eq (D := (∅ : Set P))]
        exact (RelCWComplex.continuousOn (D := (∅ : Set P)) k i).mono ball_subset_closedBall
      continuousOn_invFun := RelCWComplex.continuousOn_symm (D := (∅ : Set P)) k i }
  have h : e.source = ball 0 1 := RelCWComplex.source_eq (D := (∅ : Set P)) k i
  have hm := e.isEmbedding_restrict
  change IsEmbedding (e.source.domRestrict (cellMap k i)) at hm
  rw [h] at hm
  exact hm

variable (f : C(P, P)) (l k : ℕ) (i : RelCWComplex.cell (D := (∅ : Set P)) (univ : Set P) k)

section Level

variable [CompactSpace P] [T2Space P]

/-- The characteristic map of a stage cell placed on the labelled bottom. -/
def levelCellMap : PartialEquiv (Fin k → ℝ) (MappingTelescope f) :=
  chartOfEmbedding (fun z => level f l (cellMap k i z)) (ball 0 1)
    ((isEmbedding_level f l).comp (isEmbedding_cellMap k i))

theorem levelCellMap_source : (levelCellMap f l k i).source = ball 0 1 :=
  rfl

theorem continuousOn_levelCellMap : ContinuousOn (levelCellMap f l k i) (closedBall 0 1) :=
  (level f l).continuous.comp_continuousOn (RelCWComplex.continuousOn (D := (∅ : Set P)) k i)

theorem continuousOn_levelCellMap_symm :
    ContinuousOn (levelCellMap f l k i).symm (levelCellMap f l k i).target :=
  continuousOn_chartOfEmbedding_symm _ _ _

theorem levelCellMap_image_ball :
    levelCellMap f l k i '' ball 0 1 = level f l '' openCell k i :=
  (image_image (level f l) (cellMap k i) _).symm

theorem levelCellMap_image_closedBall :
    levelCellMap f l k i '' closedBall 0 1 = level f l '' closedCell k i :=
  (image_image (level f l) (cellMap k i) _).symm

theorem levelCellMap_image_sphere :
    levelCellMap f l k i '' sphere 0 1 = level f l '' cellFrontier k i :=
  (image_image (level f l) (cellMap k i) _).symm

end Level

private theorem isEmbedding_prismCharacteristic :
    IsEmbedding ((ball 0 1 : Set (Fin (k + 1) → ℝ)).domRestrict
      (fun z => stage f l (cellMap k i (Fin.tail z), prismTime (z 0)))) :=
  (isEmbedding_interiorStage f l).comp
    (((isEmbedding_cellMap k i).prodMap IsEmbedding.id).comp
      (isEmbedding_prismInteriorCoordinates k))

/-- The characteristic map of a prism over a stage cell. The first coordinate is time. -/
def prismCellMap : PartialEquiv (Fin (k + 1) → ℝ) (MappingTelescope f) :=
  chartOfEmbedding (fun z => stage f l (cellMap k i (Fin.tail z), prismTime (z 0)))
    (ball 0 1) (isEmbedding_prismCharacteristic f l k i)

theorem prismCellMap_source : (prismCellMap f l k i).source = ball 0 1 :=
  rfl

theorem continuousOn_prismCellMap : ContinuousOn (prismCellMap f l k i) (closedBall 0 1) := by
  have htail : Continuous (Fin.tail : (Fin (k + 1) → ℝ) → Fin k → ℝ) :=
    continuous_pi fun j => continuous_apply j.succ
  have hcell : ContinuousOn (fun z : Fin (k + 1) → ℝ => cellMap k i (Fin.tail z))
      (closedBall 0 1) :=
    (RelCWComplex.continuousOn (D := (∅ : Set P)) k i).comp htail.continuousOn
      (fun _ hz => (prism_mem_closedBall_iff.mp hz).2)
  exact (stage f l).continuous.comp_continuousOn
    (hcell.prodMk ((continuous_prismTime.comp (continuous_apply 0)).continuousOn))

theorem continuousOn_prismCellMap_symm :
    ContinuousOn (prismCellMap f l k i).symm (prismCellMap f l k i).target :=
  continuousOn_chartOfEmbedding_symm _ _ _

theorem prismCellMap_image_ball :
    prismCellMap f l k i '' ball 0 1 =
      stage f l '' (openCell k i ×ˢ Ioo (0 : unitInterval) 1) := by
  ext y
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨htime, htail⟩ := prism_mem_ball_iff.mp hz
    exact ⟨_, ⟨mem_image_of_mem _ htail, prismTime_mem_Ioo htime⟩, rfl⟩
  · rintro ⟨⟨x, t⟩, ⟨⟨z, hz, rfl⟩, ht⟩, rfl⟩
    refine ⟨prismParameters z t, prismParameters_mem_ball hz ht, ?_⟩
    change stage f l (cellMap k i (Fin.tail (prismParameters z t)),
      prismTime (prismParameters z t 0)) = stage f l (cellMap k i z, t)
    rw [prismTime_prismParameters]
    rfl

theorem prismCellMap_image_closedBall :
    prismCellMap f l k i '' closedBall 0 1 =
      stage f l '' (closedCell k i ×ˢ (univ : Set unitInterval)) := by
  ext y
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact ⟨_, ⟨mem_image_of_mem _ (prism_mem_closedBall_iff.mp hz).2, mem_univ _⟩, rfl⟩
  · rintro ⟨⟨x, t⟩, ⟨⟨z, hz, rfl⟩, _⟩, rfl⟩
    refine ⟨prismParameters z t, prismParameters_mem_closedBall hz t, ?_⟩
    change stage f l (cellMap k i (Fin.tail (prismParameters z t)),
      prismTime (prismParameters z t 0)) = stage f l (cellMap k i z, t)
    rw [prismTime_prismParameters]
    rfl

theorem prismCellMap_image_sphere_subset :
    prismCellMap f l k i '' sphere 0 1 ⊆
      (level f l '' closedCell k i ∪ level f (l + 1) '' (f '' closedCell k i)) ∪
        stage f l '' (cellFrontier k i ×ˢ (univ : Set unitInterval)) := by
  rintro y ⟨z, hz, rfl⟩
  let t := prismTime (z 0)
  change stage f l (cellMap k i (Fin.tail z), t) ∈ _
  obtain ⟨htime, htail⟩ := prism_mem_closedBall_iff.mp (sphere_subset_closedBall hz)
  have hx : cellMap k i (Fin.tail z) ∈ closedCell k i := mem_image_of_mem _ htail
  by_cases h0 : t = 0
  · rw [h0]
    exact Or.inl (Or.inl (mem_image_of_mem _ hx))
  by_cases h1 : t = 1
  · rw [h1, stage_seam]
    exact Or.inl (Or.inr (mem_image_of_mem _ (mem_image_of_mem f hx)))
  have ht : t ∈ Ioo (0 : unitInterval) 1 :=
    ⟨(show 0 ≤ t from t.2.1).lt_of_ne (Ne.symm h0), (show t ≤ 1 from t.2.2).lt_of_ne h1⟩
  have hs : Fin.tail z ∈ sphere 0 1 := by
    rw [← closedBall_sdiff_ball]
    refine ⟨htail, fun hin => ?_⟩
    rw [← closedBall_sdiff_ball] at hz
    exact hz.2 (prism_mem_ball_iff.mpr ⟨mem_Ioo_of_prismTime_mem_Ioo htime ht, hin⟩)
  exact Or.inr ⟨_, ⟨mem_image_of_mem _ hs, mem_univ _⟩, rfl⟩

end SmoothPoincare.QAF.MappingTelescope
