import DifferentialGeometry.Topology.Simplex.BallHomeomorphism
import DifferentialGeometry.Topology.Simplex.Reindex
import DifferentialGeometry.Topology.SimplicialComplex.GeometricFaceHomeomorphism
import Mathlib.Logic.Equiv.PartialEquiv

/-! # Characteristic charts of geometric simplicial faces

QAF-F09-E02, prepared for Edward B. Baker III with OpenAI Codex assistance
on 1 December 2026. Configured GPT-6.2 Sol / ultra. Independent serving
metadata unavailable. Input checkout `c273fe950b431077c1b51db2d06f3f54d5f303ce`
with the pinned Lean, Mathlib and DifferentialGeometry dependencies.

The closed ball is the unit ball for the sup norm on `Fin k → ℝ`. The pinned
simplex homeomorphism identifies its sphere with the barycentric boundary,
which the geometric face homeomorphism identifies by membership in the costar.
-/

open Set Metric DifferentialGeometry.Simplex
open DifferentialGeometry.Topology.SimplicialComplex

namespace SmoothPoincare.QAF

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (L : Geometry.SimplicialComplex ℝ E) {k : ℕ} (s : Finset E)
  (hs : s ∈ L.faces) (hcard : s.card = k + 1)

private noncomputable def simplexFaceClosedBallHomeomorph :
    closedBall (0 : Fin k → ℝ) 1 ≃ₜ convexHull ℝ (s : Set E) :=
  (stdSimplexBallHomeomorph k).symm.trans
    ((reindexHomeomorph (Finset.equivFinOfCardEq hcard).symm).trans
      (geometricFaceHomeomorphism L hs))

private theorem simplexFaceClosedBallHomeomorph_mem_costar_iff
    (x : closedBall (0 : Fin k → ℝ) 1) :
    (simplexFaceClosedBallHomeomorph L s hs hcard x : E) ∈ (geometricFaceCostar L s).space ↔
      x.val ∈ sphere 0 1 := by
  let y := (stdSimplexBallHomeomorph k).symm x
  let e := (Finset.equivFinOfCardEq hcard).symm
  change (geometricFaceHomeomorphism L hs (reindexHomeomorph e y) : E) ∈
    (geometricFaceCostar L s).space ↔ x.val ∈ sphere 0 1
  rw [geometricFaceHomeomorphism_apply, vertexMap_mem_geometricFaceCostar_iff L hs,
    reindexHomeomorph_mem_boundary, ← stdSimplexBallHomeomorph_mem_sphere_iff]
  simp [y]

private noncomputable def simplexFaceClosedChart : PartialEquiv (Fin k → ℝ) L.space := by
  classical
  let e := simplexFaceClosedBallHomeomorph L s hs hcard
  let f (x : closedBall (0 : Fin k → ℝ) 1) : L.space :=
    ⟨(e x).val, L.convexHull_subset_space hs (e x).property⟩
  refine
    { toFun := fun x => if hx : x ∈ closedBall 0 1 then f ⟨x, hx⟩ else
        f ⟨0, mem_closedBall_self zero_le_one⟩
      invFun := fun y => if hy : y.val ∈ convexHull ℝ (s : Set E) then
        (e.symm ⟨y.val, hy⟩).val else 0
      source := closedBall 0 1
      target := Subtype.val ⁻¹' convexHull ℝ (s : Set E)
      map_source' := ?_
      map_target' := ?_
      left_inv' := ?_
      right_inv' := ?_ }
  · intro x hx
    rw [dite_eq_left hx]
    exact (e ⟨x, hx⟩).property
  · intro y hy
    change y.val ∈ convexHull ℝ (s : Set E) at hy
    rw [dite_eq_left hy]
    exact (e.symm ⟨y.val, hy⟩).property
  · intro x hx
    rw [dite_eq_left hx, dite_eq_left (e ⟨x, hx⟩).property]
    exact congrArg Subtype.val (e.symm_apply_apply ⟨x, hx⟩)
  · intro y hy
    change y.val ∈ convexHull ℝ (s : Set E) at hy
    rw [dite_eq_left hy, dite_eq_left (e.symm ⟨y.val, hy⟩).property]
    apply Subtype.ext
    exact congrArg (fun z : convexHull ℝ (s : Set E) => z.val)
      (e.apply_symm_apply ⟨y.val, hy⟩)

private theorem simplexFaceClosedChart_apply (x : closedBall (0 : Fin k → ℝ) 1) :
    (simplexFaceClosedChart L s hs hcard x.val : E) =
      (simplexFaceClosedBallHomeomorph L s hs hcard x : E) := by
  unfold simplexFaceClosedChart
  rw [PartialEquiv.coe_mk, dite_eq_left x.property]

/-- The characteristic map of a face, with the open unit ball as its partial equivalence source. -/
noncomputable def simplexFaceChart : PartialEquiv (Fin k → ℝ) L.space :=
  (simplexFaceClosedChart L s hs hcard).restr (ball 0 1)

theorem simplexFaceChart_source : (simplexFaceChart L s hs hcard).source = ball 0 1 :=
  inter_eq_right.mpr ball_subset_closedBall

theorem continuousOn_simplexFaceChart :
    ContinuousOn (simplexFaceChart L s hs hcard) (closedBall 0 1) := by
  rw [continuousOn_iff_continuous_domRestrict]
  refine ((continuous_subtype_val.comp
    (simplexFaceClosedBallHomeomorph L s hs hcard).continuous).subtype_mk
      (fun x => L.convexHull_subset_space hs
        (simplexFaceClosedBallHomeomorph L s hs hcard x).property)).congr ?_
  intro x
  exact Subtype.ext (simplexFaceClosedChart_apply L s hs hcard x).symm

theorem continuousOn_simplexFaceChart_symm :
    ContinuousOn (simplexFaceChart L s hs hcard).symm (simplexFaceChart L s hs hcard).target := by
  let e := simplexFaceClosedChart L s hs hcard
  suffices h : ContinuousOn e.symm e.target from h.mono inter_subset_left
  rw [continuousOn_iff_continuous_domRestrict]
  have hval : Continuous (fun y : e.target =>
      (⟨y.val.val, y.property⟩ : convexHull ℝ (s : Set E))) :=
    (continuous_subtype_val.comp continuous_subtype_val).subtype_mk _
  refine (continuous_subtype_val.comp
    ((simplexFaceClosedBallHomeomorph L s hs hcard).symm.continuous.comp hval)).congr ?_
  intro y
  have hy : y.val.val ∈ convexHull ℝ (s : Set E) := y.property
  change ((simplexFaceClosedBallHomeomorph L s hs hcard).symm ⟨y.val.val, hy⟩).val = e.symm y.val
  unfold e simplexFaceClosedChart
  rw [PartialEquiv.coe_symm_mk, dite_eq_left hy]

theorem simplexFaceChart_image_closedBall :
    (simplexFaceChart L s hs hcard) '' closedBall 0 1 =
      Subtype.val ⁻¹' convexHull ℝ (s : Set E) :=
  (simplexFaceClosedChart L s hs hcard).image_source_eq_target

theorem simplexFaceChart_image_sphere :
    (simplexFaceChart L s hs hcard) '' sphere 0 1 =
      Subtype.val ⁻¹' (convexHull ℝ (s : Set E) ∩ (geometricFaceCostar L s).space) := by
  let e := simplexFaceClosedChart L s hs hcard
  change e '' sphere 0 1 = _
  have h (x : e.source) : (e x.val : E) ∈ (geometricFaceCostar L s).space ↔
      x.val ∈ sphere 0 1 := by
    rw [simplexFaceClosedChart_apply L s hs hcard x]
    exact simplexFaceClosedBallHomeomorph_mem_costar_iff L s hs hcard x
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    have hx' : x ∈ e.source := sphere_subset_closedBall hx
    exact ⟨e.map_source hx', (h ⟨x, hx'⟩).mpr hx⟩
  · intro hy
    have hy' : y ∈ e.target := hy.1
    exact ⟨e.symm y, (h ⟨e.symm y, e.map_target hy'⟩).mp
      (by rw [e.right_inv hy']; exact hy.2), e.right_inv hy'⟩

theorem simplexFaceChart_image_ball :
    (simplexFaceChart L s hs hcard) '' ball 0 1 =
      Subtype.val ⁻¹' (convexHull ℝ (s : Set E) \ (geometricFaceCostar L s).space) := by
  have hi : InjOn (simplexFaceChart L s hs hcard) (closedBall 0 1) :=
    (simplexFaceClosedChart L s hs hcard).injOn
  rw [← closedBall_sdiff_sphere, hi.image_sdiff_subset sphere_subset_closedBall,
    simplexFaceChart_image_closedBall, simplexFaceChart_image_sphere]
  ext y
  simp only [mem_sdiff, mem_preimage, mem_inter_iff]
  tauto

end SmoothPoincare.QAF
