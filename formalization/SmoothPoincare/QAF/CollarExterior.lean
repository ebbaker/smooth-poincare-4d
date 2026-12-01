import SmoothPoincare.QAF.CollarMatchingData

/-! # The original exterior primitive in the punctured Cartesian chart
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.QAF.OrdinaryCut
set_option backward.isDefEq.respectTransparency false

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}
variable (C : OrdinaryCut T q)

def puncturedChartOpen : Opens PoleModel :=
  ⟨C.chart.chart.target ∩ ({0} : Set PoleModel)ᶜ,
    C.chart.chart.open_target.inter isClosed_singleton.isOpen_compl⟩

def chartExteriorMap (x : C.puncturedChartOpen) : twicePunctured p q :=
  C.exteriorPoint x.property.1 x.property.2

omit [I.Boundaryless] in
theorem chartExteriorMap_smooth : ContMDiff 𝓘₄ I ∞ C.chartExteriorMap := by
  apply (ContMDiff.subtypeVal_comp_iff _ _).mp
  intro x
  have h := C.chart.chart.symm.contMDiffOn.contMDiffAt
    (C.chart.chart.open_target.mem_nhds x.property.1)
  exact (contMDiff_subtype_val (I := I) (U := poleOpen p)).contMDiffAt.comp x
    (h.comp x (contMDiff_subtype_val (I := 𝓘₄) (U := C.puncturedChartOpen) x))

omit [I.Boundaryless] in
theorem mfderiv_chartExteriorMap (x : C.puncturedChartOpen) :
    mfderiv 𝓘₄ I C.chartExteriorMap x = mfderiv 𝓘₄ I C.chart.chart.symm x.val := by
  let g := C.chart.chart.symm ∘ (Subtype.val : C.puncturedChartOpen → PoleModel)
  have h₀ := DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓘₄) (J := I) C.chartExteriorMap x
  have h₂ := DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓘₄) (J := I) g x
  have hc := mfderiv_comp (I := 𝓘₄) (I' := 𝓘₄) (I'' := I) x
    ((C.chart.chart.symm.contMDiffOn.contMDiffAt
      (C.chart.chart.open_target.mem_nhds x.property.1)).mdifferentiableAt (by simp))
    (hasMFDerivAt_subtype_val (I := 𝓘₄) C.puncturedChartOpen x).mdifferentiableAt
  rw [mfderiv_subtype_val] at hc
  exact h₀.symm.trans (h₂.trans (hc.trans (by ext; rfl)))

def chartExteriorPrimitive (E : MarkedPrimitive T (twicePunctured p q)) :
    DifferentialForm 𝓘₄ C.puncturedChartOpen 1 :=
  E.form.pullback C.chartExteriorMap C.chartExteriorMap_smooth

theorem chartExteriorPrimitive_apply (E : MarkedPrimitive T (twicePunctured p q))
    (x : C.puncturedChartOpen) :
    C.chartExteriorPrimitive E x = (E.form (C.exteriorPoint x.property.1 x.property.2)).compContinuousLinearMap
      (mfderiv 𝓘₄ I C.chart.chart.symm x.val) := by
  rw [chartExteriorPrimitive, DifferentialForm.pullback_apply, C.mfderiv_chartExteriorMap]
  rfl

theorem chartExteriorPrimitive_curvature (E : MarkedPrimitive T (twicePunctured p q))
    (x : C.puncturedChartOpen) :
    (C.chartExteriorPrimitive E).exteriorDerivative x = C.exteriorCoordinateCurvature E x.val := by
  rw [chartExteriorPrimitive, ← DifferentialForm.exteriorDerivative_pullback,
    DifferentialForm.pullback_apply, C.mfderiv_chartExteriorMap,
    C.exteriorCoordinateCurvature_apply E x.property.1 x.property.2]
  rfl

/-- In the existing ordinary-cut measurement, the pulled-back chart coefficient
is precisely the whole trace of this same member. -/
theorem wholeTrace_eq_coordinateTrace {s : ℝ} (hs : 0 < s) (hb : closedBall 0 (2*s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (n : S³) :
    C.wholeTrace hs hb E n = (C.exteriorCoordinateCurvature E (shellSphereParameter s n)).compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) := by
  rw [wholeTrace, DifferentialForm.pullback_apply, C.mfderiv_sphereMap,
    C.exteriorCoordinateCurvature_apply E (C.shellSphereParameter_mem_chart hs hb n)
      (shellSphereParameter_ne_zero hs n)]
  rfl

end SmoothPoincare.QAF.OrdinaryCut
