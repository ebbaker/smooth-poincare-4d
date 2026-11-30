import SmoothPoincare.MasterTwo.WeightedCompactPoleTests
import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram
import DifferentialGeometry.Analysis.Integration.Measure.ModelHaar

/-! # The orientation and volume factor of the original compact chart
Prepared for Edward B. Baker III with OpenAI assistance, 30 November 2026.
The normalized top form selects the sign, including on reversed charts. -/
noncomputable section
open Module DifferentialGeometry DifferentialGeometry.Integral.Measure DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Tensor.Coordinates MeasureTheory Metric Set Filter
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 800000
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p z : M}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
  {s : PoleFibreScale}
local notation "bᵢ" => (EuclideanSpace.basisFun (Fin 4) ℝ)
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

/-- The compact-chart Jacobian is exactly the absolute signed top coefficient
in the marked orthonormal coordinates. This includes the model Haar conversion. -/
theorem compactHodgeJacobian_eq_abs_top (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) {x : PoleModel} (hx : x ∈ C.chart.target) :
    compactPoleJacobian g C x = |compactTopCoefficient C ν x| := by
  let q := C.chart.symm x
  let D := (C.chart.symm.isLocalDiffeomorphAt 𝓘(ℝ, PoleModel) I ∞ hx).mfderivToContinuousLinearEquiv (by simp)
  let L := D.toContinuousLinearMap
  let B := (g.inner q).toBilinForm.comp L.toLinearMap L.toLinearMap
  let Q : PoleCartesianGram := fun i j => g.inner q (D (bᵢ i)) (D (bᵢ j))
  have ht := volume_cartesian_top_sq (d.scale q) D (metricFlatMap g q)
    (fun a b => by rw [d.dualMetric_eq, inner_metricSharp]; rfl) Q
    (fun i j => by change g.inner q _ _ = g.inner q _ _; exact g.symm ..)
  rw [d.unitVolume_eq] at ht
  change (compactTopCoefficient C ν x)^2 = (Matrix.of Q).det at ht
  have hc : LinearMap.BilinForm.toMatrix (chartModelBasis PoleModel) B = paramGramMatrix g C.chart.symm x := by
    ext i j
    rw [LinearMap.BilinForm.toMatrix_apply]
    rfl
  have ho : LinearMap.BilinForm.toMatrix (bᵢ).toBasis B = Matrix.of Q := by
    ext i j
    rw [LinearMap.BilinForm.toMatrix_apply]
    rfl
  let : MeasurableSpace PoleModel := borel _
  let : BorelSpace PoleModel := ⟨rfl⟩
  have hh := modelHaarScalarFactor_mul_sqrt_det_toMatrix B bᵢ
  rw [hc, ho, ← ht, Real.sqrt_sq_eq_abs] at hh
  exact hh

/-- Each point in the chart has a neighborhood with a constant orientation sign. -/
theorem compactHodge_chart_sign (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {x : PoleModel} (hx : x ∈ C.chart.target) :
    ∃ ε : ℝ, ε ^ 2 = 1 ∧ ∀ᶠ y in 𝓝 x, compactPoleJacobian g C y = ε * compactTopCoefficient C ν y := by
  have hj : 0 < compactPoleJacobian g C x := by
    apply mul_pos _ (paramDensity_pos g (C.chart.symm.ofLE (m := 1) (by simp)) hx)
    let : MeasurableSpace PoleModel := borel _
    let : BorelSpace PoleModel := ⟨rfl⟩
    exact_mod_cast Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure (modelHaar (E := PoleModel)) volume
  rw [compactHodgeJacobian_eq_abs_top d C hx] at hj
  have hct := (compactTopCoefficient_contDiffAt C ν hx).continuousAt
  rcases (abs_pos.mp hj).lt_or_gt with hn | hp
  · refine ⟨-1, by norm_num, ?_⟩
    filter_upwards [C.chart.open_target.mem_nhds hx, hct.eventually ((isOpen_gt' (0 : ℝ)).mem_nhds hn)] with y hy h
    rw [compactHodgeJacobian_eq_abs_top d C hy, abs_of_neg h, neg_one_mul]
  · refine ⟨1, by norm_num, ?_⟩
    filter_upwards [C.chart.open_target.mem_nhds hx, hct.eventually ((isOpen_lt' (0 : ℝ)).mem_nhds hp)] with y hy h
    rw [compactHodgeJacobian_eq_abs_top d C hy, abs_of_pos h, one_mul]

/-- Smoothness of the actual Jacobian throughout the chart. -/
theorem compactHodgeJacobian_contDiffAt (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {x : PoleModel} (hx : x ∈ C.chart.target) : ContDiffAt ℝ ∞ (compactPoleJacobian g C) x := by
  obtain ⟨ε, _, he⟩ := compactHodge_chart_sign d C hx
  exact (contDiffAt_const.mul (compactTopCoefficient_contDiffAt C ν hx)).congr_of_eventuallyEq he

end SmoothPoincare.MasterTwo
