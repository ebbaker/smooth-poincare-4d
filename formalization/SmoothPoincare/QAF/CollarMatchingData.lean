import SmoothPoincare.QAF.CollarBand
import SmoothPoincare.QAF.CollarTraceAlgebra

/-! # Uniform positivity from the full trace of the given marked exterior
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- Equality of the two pullbacks in both slots at every point of the physical cut. -/
def EqualCollarTrace (s : ℝ) (F G : PoleModel → PoleTwoForm) : Prop :=
  ∀ n : S³, (F (shellSphereParameter s n)).compContinuousLinearMap
    (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) =
    (G (shellSphereParameter s n)).compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n)

private theorem norm_parameter {s : ℝ} (hs : 0 < s) (n : S³) :
    ‖shellSphereParameter s n‖ = s := by
  simp [shellSphereParameter, norm_smul, Real.norm_of_nonneg hs.le, mem_sphere_zero_iff_norm.mp n.property]

/-- Endpoint positivity on the cut and equality of the actual angular restrictions
suffice. The entire closed band lies in the supplied common neighborhood. -/
theorem exists_positiveCollar_of_trace_eq {s : ℝ} (hs : 0 < s)
    {F G : PoleModel → PoleTwoForm} {U : Set PoleModel} (hU : IsOpen U)
    (hcut : sphere 0 s ⊆ U) (hF : ContinuousOn F U) (hG : ContinuousOn G U)
    (hpos : ∀ x ∈ sphere 0 s, 0 < orientedSquare (F x) ∧ 0 < orientedSquare (G x))
    (htrace : EqualCollarTrace s F G) :
    ∃ d > 0, 2*d < s ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ x : PoleModel, |‖x‖-s| ≤ 2*d →
      x ∈ U ∧ 0 < orientedSquare (collarInterpolation F G (t,x)) := by
  apply exists_closedRadialBand hs (P := {z | z.2 ∈ U ∧ 0 < orientedSquare (collarInterpolation F G z)})
  intro t ht n
  let x := shellSphereParameter s n
  have hx : x ∈ sphere 0 s := mem_sphere_zero_iff_norm.mpr (norm_parameter hs n)
  have hxU := hU.mem_nhds (hcut hx)
  have hcs : ContinuousAt (Prod.snd : ℝ × PoleModel → PoleModel) (t,x) := continuousAt_snd
  have hcf : ContinuousAt (Prod.fst : ℝ × PoleModel → ℝ) (t,x) := continuousAt_fst
  have hc : ContinuousAt (collarInterpolation F G) (t,x) :=
    ((continuousAt_const.sub hcf).smul ((hF.continuousAt hxU).comp (f := Prod.snd) (x := (t,x)) hcs)).add
      (hcf.smul ((hG.continuousAt hxU).comp (f := Prod.snd) (x := (t,x)) hcs))
  obtain ⟨h₀,h₁⟩ := hpos x hx
  have hp : 0 < orientedSquare (collarInterpolation F G (t,x)) := by
    rw [collarInterpolation, orientedSquare_interpolation_of_trace_eq hs n (F x) (G x) (htrace n)]
    rcases eq_or_lt_of_le ht.1 with h | h
    · simp [← h, h₀]
    · exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr ht.2) h₀.le) (mul_pos h h₁)
  exact inter_mem (continuousAt_snd.preimage_mem_nhds hxU)
    ((continuous_orientedSquare.continuousAt.comp hc).eventually_const_lt hp)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

omit [I.Boundaryless] in
theorem isOpen_freeChart (C : OrdinaryCut T q) : IsOpen C.freeChart :=
  (continuous_subtype_val.comp_continuousOn C.chart.chart.symm.contMDiffOn.continuousOn).isOpen_inter_preimage
    C.chart.chart.open_target isClosed_closure.isOpen_compl

theorem exteriorCoordinateCurvature_positive (C : OrdinaryCut T q)
    (E : MarkedPrimitive T (twicePunctured p q)) {x : PoleModel}
    (hx : x ∈ C.chart.chart.target) (hne : x ≠ 0) :
    0 < orientedSquare (C.exteriorCoordinateCurvature E x) := by
  rw [C.exteriorCoordinateCurvature_apply E hx hne]
  have hv := C.positive x hx
  rw [restrictSmoothForm_apply] at hv
  have h := E.positive (C.exteriorPoint hx hne) _ hv
  let B := E.form.exteriorDerivative (C.exteriorPoint hx hne)
  let L := mfderiv 𝓘₄ I C.chart.chart.symm x
  change 0 < wedgeProduct (B.compContinuousLinearMap L) (B.compContinuousLinearMap L)
    (ContinuousLinearMap.mul ℝ ℝ) (EuclideanSpace.basisFun (Fin 4) ℝ)
  rw [← DifferentialForm.wedge_product_compContinuousLinearMap]
  exact h

/-- A positive cap on its own neighborhood of the closed ball. Its Cartesian
coefficient may be arbitrary off that neighborhood. -/
theorem exists_positiveCollar_of_tangential_eq (C : OrdinaryCut T q)
    (E : MarkedPrimitive T (twicePunctured p q)) {s : ℝ} (hs : 0 < s)
    {U : Set PoleModel} (hU : IsOpen U) (hball : closedBall 0 s ⊆ U ∩ C.freeChart)
    (A : PoleModel → OneForm) (hA : ContDiffOn ℝ ∞ A U)
    (hpos : ∀ x ∈ U, 0 < orientedSquare (extDeriv A x))
    (htrace : EqualCollarTrace s (extDeriv A) (C.exteriorCoordinateCurvature E)) :
    ∃ d > 0, 2*d < s ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ x : PoleModel, |‖x‖-s| ≤ 2*d →
      x ∈ U ∩ C.freeChart ∧ x ≠ 0 ∧
      0 < orientedSquare (collarInterpolation (extDeriv A) (C.exteriorCoordinateCurvature E) (t,x)) := by
  let W := (U ∩ C.freeChart) ∩ ({0} : Set PoleModel)ᶜ
  have hW : IsOpen W := (hU.inter C.isOpen_freeChart).inter isClosed_singleton.isOpen_compl
  have hcut : sphere 0 s ⊆ W := fun x hx => ⟨hball (sphere_subset_closedBall hx),
    norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp hx).trans_ne hs.ne')⟩
  have hF := (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn
  obtain ⟨d,hd,hds,h⟩ := exists_positiveCollar_of_trace_eq hs hW hcut
    (hF.mono (fun _ h => h.1.1))
    (fun x hx => (C.exteriorCoordinateCurvature_germ E hx.1.2.1 hx.2).1.continuousAt.continuousWithinAt)
    (fun x hx => ⟨hpos x (hcut hx).1.1, C.exteriorCoordinateCurvature_positive E
      (hcut hx).1.2.1 (hcut hx).2⟩) htrace
  exact ⟨d,hd,hds,fun t ht x hx => ⟨(h t ht x hx).1.1,(h t ht x hx).1.2,(h t ht x hx).2⟩⟩

end OrdinaryCut
end SmoothPoincare.QAF
