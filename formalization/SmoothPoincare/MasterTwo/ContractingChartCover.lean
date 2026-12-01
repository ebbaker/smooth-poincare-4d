import SmoothPoincare.MasterTwo.SmoothContractionPrism
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary

/-! # A finite cover by contracting chart patches for local primitives

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and the checked smooth supported contraction prism.
Actual serving model and effort unavailable.
-/

noncomputable section

open DifferentialGeometry Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

/-- Every open neighborhood of a point contains an open patch admitting the smooth
straight-line contraction used for supported chains on the original manifold. -/
theorem exists_open_smoothLocalContraction_subset (x : M) {V : Set M}
    (hV : IsOpen V) (hx : x ∈ V) :
    ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ U ⊆ V ∧ Nonempty (SmoothLocalContraction I U) := by
  let e := extChartAt I x
  have hcenter : e x ∈ interior e.target :=
    I.isInteriorPoint_iff.mp BoundarylessManifold.isInteriorPoint
  have hW : interior e.target ∩ e.symm ⁻¹' V ∈ 𝓝 (e x) :=
    inter_mem (isOpen_interior.mem_nhds hcenter) (extChartAt_preimage_mem_nhds (I := I) (hV.mem_nhds hx))
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp hW
  let B := Metric.ball (e x) r
  let U := e.source ∩ e ⁻¹' B
  have hBT : B ⊆ e.target := fun _ hz => interior_subset (hball hz).1
  have hxU : x ∈ U := ⟨mem_extChartAt_source x, Metric.mem_ball_self hr⟩
  have himage : e '' U = B := by
    refine subset_antisymm (fun _ ⟨y, hy, ey⟩ => ey ▸ hy.2) ?_
    intro z hz
    exact ⟨e.symm z, ⟨e.map_target (hBT hz), show e (e.symm z) ∈ B by rwa [e.right_inv (hBT hz)]⟩,
      e.right_inv (hBT hz)⟩
  refine ⟨U, isOpen_extChartAt_preimage' x Metric.isOpen_ball, hxU, ?_, ⟨?_⟩⟩
  · intro y hy
    have h := (hball hy.2).2
    change e.symm (e y) ∈ V at h
    rwa [e.left_inv hy.1] at h
  · exact SmoothLocalContraction.ofConvexCoordinates e e.symm x hxU
      (isOpen_extChartAt_source x) Metric.isOpen_ball inter_subset_left himage.le
      (by simpa only [e, extChartAt_source] using (contMDiffOn_extChartAt (I := I) (x := x) (n := ∞)))
      ((contMDiffOn_extChartAt_symm x).mono hBT)
      (fun _ hy => e.left_inv hy.1) (himage ▸ convex_ball _ _)

/-- On a compact manifold, ambient smooth primitive germs can be restricted to a finite
cover by open sets with smooth contractions. Each primitive is the original ambient form
chosen for its patch, so simplex Stokes can be applied to it on the whole chain complex. -/
theorem exists_finite_contracting_chart_primitive_cover [CompactSpace M]
    (b : DifferentialForm I M 2)
    (hgerm : ∀ x : M, ∃ V : Set M, IsOpen V ∧ x ∈ V ∧
      ∃ a : DifferentialForm I M 1, ∀ y ∈ V, a.exteriorDerivative y = b y) :
    ∃ (n : ℕ) (U : Fin n → Set M) (a : Fin n → DifferentialForm I M 1),
      (∀ i, IsOpen (U i)) ∧ (∀ y, ∃ i, y ∈ U i) ∧
      (∀ i, Nonempty (SmoothLocalContraction I (U i))) ∧
      (∀ i, ∀ y ∈ U i, (a i).exteriorDerivative y = b y) := by
  classical
  have hlocal (x : M) : ∃ (U : Set M) (a : DifferentialForm I M 1), IsOpen U ∧ x ∈ U ∧
      Nonempty (SmoothLocalContraction I U) ∧ ∀ y ∈ U, a.exteriorDerivative y = b y := by
    obtain ⟨V, hV, hx, a, ha⟩ := hgerm x
    obtain ⟨U, hU, hxU, hUV, hc⟩ := exists_open_smoothLocalContraction_subset (I := I) x hV hx
    exact ⟨U, a, hU, hxU, hc, fun y hy => ha y (hUV hy)⟩
  choose U a hU hmem hc ha using hlocal
  obtain ⟨indices, hcover⟩ := isCompact_univ.elim_finite_subcover U hU
    (fun x _ => mem_iUnion.mpr ⟨x, hmem x⟩)
  let e := indices.equivFin.symm
  refine ⟨indices.card, fun i => U (e i), fun i => a (e i), fun i => hU (e i), ?_,
    fun i => hc (e i), fun i => ha (e i)⟩
  intro y
  obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp (hcover (mem_univ y))
  refine ⟨indices.equivFin ⟨x, hx⟩, ?_⟩
  simpa only [e, Equiv.symm_apply_apply] using hy

end SmoothPoincare.MasterTwo
