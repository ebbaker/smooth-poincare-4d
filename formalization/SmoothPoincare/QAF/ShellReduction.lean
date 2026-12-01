import SmoothPoincare.QAF.MarkedFilling
import SmoothPoincare.QAF.ShellEstimate
import SmoothPoincare.MasterTwo.SignedClosedChart

/-! # The forward marked shell reduction
For Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF thm:reduction, forward direction, at the fixed ordinary chart.
-/

noncomputable section

open DifferentialGeometry Filter Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut
variable (C : OrdinaryCut T q)

omit [I.Boundaryless] in
theorem zero_in_target : (0 : PoleModel) ∈ C.chart.chart.target :=
  C.chart.pole_eq_zero ▸ C.chart.chart.map_source C.chart.pole_mem

omit [I.Boundaryless] in
theorem inv_zero : C.chart.chart.symm 0 = ⟨q, C.distinct⟩ :=
  C.chart.pole_eq_zero ▸ C.chart.chart.left_inv C.chart.pole_mem

/-- The ball must stay inside this fixed chart and away from the enlarged held end. -/
def freeChart : Set PoleModel :=
  C.chart.chart.target ∩ (fun z => (C.chart.chart.symm z).val) ⁻¹' (closure (T.neighborhood : Set M))ᶜ

omit [I.Boundaryless] in
theorem freeChart_mem : C.freeChart ∈ 𝓝 0 := by
  apply inter_mem (C.chart.chart.open_target.mem_nhds C.zero_in_target)
  have h := C.chart.chart.symm.contMDiffOn.contMDiffAt
    (C.chart.chart.open_target.mem_nhds C.zero_in_target)
  apply (continuous_subtype_val.continuousAt.comp h.continuousAt).preimage_mem_nhds
  apply isClosed_closure.isOpen_compl.mem_nhds
  change (C.chart.chart.symm 0).val ∉ closure (T.neighborhood : Set M)
  rw [C.inv_zero]
  exact C.clear

/-- The inverse-chart point of the twice-punctured exterior, whenever the
angular or shell measurement has nonzero radius. -/
def exteriorPoint {z : PoleModel} (hz : z ∈ C.chart.chart.target) (hne : z ≠ 0) :
    twicePunctured p q :=
  ⟨(C.chart.chart.symm z).val, (C.chart.chart.symm z).property, fun h => hne <| by
    have hq : C.chart.chart.symm z = ⟨q, C.distinct⟩ := Subtype.ext h
    exact (C.chart.chart.right_inv hz).symm.trans
      ((congrArg C.chart.chart hq).trans C.chart.pole_eq_zero)⟩

/-- Inherited tangent spaces of open subsets identify by the identity
differential. All values here are evaluated on the given exterior form. -/
def exteriorCurvature (E : MarkedPrimitive T (twicePunctured p q))
    {z : PoleModel} (hz : z ∈ C.chart.chart.target) (hne : z ≠ 0) : PoleTwoForm :=
  (E.form.exteriorDerivative (C.exteriorPoint hz hne)).compContinuousLinearMap
    (mfderiv 𝓘₄ I C.chart.chart.symm z)

/-- The coordinate curvature of the original smooth filling, including at the center. -/
def fillingCurvature (A : MarkedPrimitive T (poleOpen p)) (z : PoleModel) : PoleTwoForm :=
  signedChartPullback C.chart.chart A.form.exteriorDerivative z

@[simp] theorem exteriorCurvature_restrict (A : MarkedPrimitive T (poleOpen p))
    {z : PoleModel} (hz : z ∈ C.chart.chart.target) (hne : z ≠ 0) :
    C.exteriorCurvature (restrictMarkedFilling C A) hz hne = C.fillingCurvature A z := by
  rw [exteriorCurvature, restrictMarkedFilling_curvature, restrictSmoothFormOfLE_apply]
  rfl

theorem fillingCurvature_positive (A : MarkedPrimitive T (poleOpen p)) :
    0 < orientedSquare (C.fillingCurvature A 0) := by
  let x := C.chart.chart.symm 0
  let L := mfderiv 𝓘₄ I C.chart.chart.symm 0
  let B := A.form.exteriorDerivative x
  have hv := C.positive 0 C.zero_in_target
  rw [restrictSmoothForm_apply] at hv
  have h := A.positive x _ hv
  change 0 < ContinuousAlternatingMap.wedgeProduct (B.compContinuousLinearMap L)
    (B.compContinuousLinearMap L) (ContinuousLinearMap.mul ℝ ℝ) (EuclideanSpace.basisFun (Fin 4) ℝ)
  rw [← DifferentialForm.wedge_product_compContinuousLinearMap]
  exact h

end OrdinaryCut

/-- A uniform bound on the full closed shell with strict singular-value margin.
The constant and the measured form are separate arguments for the reverse direction. -/
def QualifyingShell (C : OrdinaryCut T q) (E : MarkedPrimitive T (twicePunctured p q))
    (F₀ : PoleTwoForm) (s : ℝ) : Prop :=
  0 < s ∧ 0 < orientedSquare F₀ ∧ Metric.closedBall 0 (2*s) ⊆ C.freeChart ∧
    ∃ ε ≥ 0, (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀ ∧
      ∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
        s ≤ ‖z‖ → ‖z‖ ≤ 2*s → ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε

theorem existsQualifyingShell_of_markedFilling (C : OrdinaryCut T q)
    (A : MarkedPrimitive T (poleOpen p)) :
    ∃ s, QualifyingShell C (restrictMarkedFilling C A) (C.fillingCurvature A 0) s := by
  have h := (contDiffAt_inverseChartTwoForm C.chart.chart A.form.exteriorDerivative C.zero_in_target).continuousAt
  obtain ⟨s, hs, hball, ε, he, hbound, hstrict⟩ := exists_dyadicShell_estimate
    (C.fillingCurvature A) h (C.fillingCurvature_positive A) C.freeChart_mem
  refine ⟨s, hs, C.fillingCurvature_positive A, hball, ε, he, hstrict, ?_⟩
  intro z hz hn h1 h2
  rw [C.exteriorCurvature_restrict A hz hn]
  exact hbound z h1 h2

end SmoothPoincare.QAF
