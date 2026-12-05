import SmoothPoincare

/-! F3-MS-M5 public audit for Edward B. Baker III, 5 December 2026.
OpenAI Codex lead gpt-6.2-astra / ultra. Bounded gpt-6.2-sol / ultra packets
from the M4 freeze at 7ec81814aea7. Run with the pinned Lake environment. -/

/- ConformalEulerComparison -/
#check SmoothPoincare.Master3.HasConformalEulerDivergence
#print axioms SmoothPoincare.Master3.HasConformalEulerDivergence
#check SmoothPoincare.Master3.continuous_intrinsicEulerDensity
#print axioms SmoothPoincare.Master3.continuous_intrinsicEulerDensity
#check SmoothPoincare.Master3.integral_intrinsicEulerDensity_conformal_of_divergence
#print axioms SmoothPoincare.Master3.integral_intrinsicEulerDensity_conformal_of_divergence
#check SmoothPoincare.Master3.conformalRicciCostDifference_log_of_divergence
#print axioms SmoothPoincare.Master3.conformalRicciCostDifference_log_of_divergence
#check SmoothPoincare.Master3.conformalRicciCostDifference_of_divergence
#print axioms SmoothPoincare.Master3.conformalRicciCostDifference_of_divergence

/- ConformalEulerPolynomial -/
#check SmoothPoincare.Master3.intrinsicEulerDensity_conformal_eq_framePolynomial
#print axioms SmoothPoincare.Master3.intrinsicEulerDensity_conformal_eq_framePolynomial

/- ConformalEulerContractions -/
#check SmoothPoincare.Master3.intrinsicEulerDensity_conformal_eq_polynomial
#print axioms SmoothPoincare.Master3.intrinsicEulerDensity_conformal_eq_polynomial

/- ConformalEulerEinstein -/
#check SmoothPoincare.Master3.integrable_conformalEuler_einsteinHessian
#print axioms SmoothPoincare.Master3.integrable_conformalEuler_einsteinHessian
#check SmoothPoincare.Master3.integral_conformalEuler_einsteinHessian_eq_zero
#print axioms SmoothPoincare.Master3.integral_conformalEuler_einsteinHessian_eq_zero

/- ConformalEulerBochner -/
#check SmoothPoincare.Master3.conformalEulerQuadratic
#print axioms SmoothPoincare.Master3.conformalEulerQuadratic
#check SmoothPoincare.Master3.conformalEulerCubic
#print axioms SmoothPoincare.Master3.conformalEulerCubic
#check SmoothPoincare.Master3.conformalEulerQuadratic_eq_bochner
#print axioms SmoothPoincare.Master3.conformalEulerQuadratic_eq_bochner
#check SmoothPoincare.Master3.conformalEulerQuadratic_continuous
#print axioms SmoothPoincare.Master3.conformalEulerQuadratic_continuous
#check SmoothPoincare.Master3.integrable_conformalEulerQuadratic
#print axioms SmoothPoincare.Master3.integrable_conformalEulerQuadratic
#check SmoothPoincare.Master3.integral_conformalEulerQuadratic_eq_zero
#print axioms SmoothPoincare.Master3.integral_conformalEulerQuadratic_eq_zero
#check SmoothPoincare.Master3.conformalEulerCubic_eq_divergence
#print axioms SmoothPoincare.Master3.conformalEulerCubic_eq_divergence
#check SmoothPoincare.Master3.conformalEulerCubic_continuous
#print axioms SmoothPoincare.Master3.conformalEulerCubic_continuous
#check SmoothPoincare.Master3.integrable_conformalEulerCubic
#print axioms SmoothPoincare.Master3.integrable_conformalEulerCubic
#check SmoothPoincare.Master3.integral_conformalEulerCubic_eq_zero
#print axioms SmoothPoincare.Master3.integral_conformalEulerCubic_eq_zero

/- ClosedConformalRicciCost -/
#check SmoothPoincare.Master3.integral_intrinsicEulerDensity_conformal
#print axioms SmoothPoincare.Master3.integral_intrinsicEulerDensity_conformal
#check SmoothPoincare.Master3.conformalRicciCostDifference_log_closed
#print axioms SmoothPoincare.Master3.conformalRicciCostDifference_log_closed
#check SmoothPoincare.Master3.conformalRicciCostDifference_scalarIntegrals
#print axioms SmoothPoincare.Master3.conformalRicciCostDifference_scalarIntegrals
#check SmoothPoincare.Master3.conformalRicciCostDifference_closed
#print axioms SmoothPoincare.Master3.conformalRicciCostDifference_closed
#check SmoothPoincare.Master3.normalChartTrialMetric_costDifference
#print axioms SmoothPoincare.Master3.normalChartTrialMetric_costDifference

/- NormalChartTrialFactor -/
#check SmoothPoincare.Master3.normalChartTrialRadius
#print axioms SmoothPoincare.Master3.normalChartTrialRadius
#check SmoothPoincare.Master3.normalChartTrialRadius_pos
#print axioms SmoothPoincare.Master3.normalChartTrialRadius_pos
#check SmoothPoincare.Master3.normalChartTrialRadius_buffer
#print axioms SmoothPoincare.Master3.normalChartTrialRadius_buffer
#check SmoothPoincare.Master3.normalChart_radialDist_eq_norm
#print axioms SmoothPoincare.Master3.normalChart_radialDist_eq_norm
#check SmoothPoincare.Master3.normalChart_radialDist_eq_norm_chart
#print axioms SmoothPoincare.Master3.normalChart_radialDist_eq_norm_chart
#check SmoothPoincare.Master3.normalChartTrialFactor
#print axioms SmoothPoincare.Master3.normalChartTrialFactor
#check SmoothPoincare.Master3.normalChartTrialFactor_in_chart
#print axioms SmoothPoincare.Master3.normalChartTrialFactor_in_chart
#check SmoothPoincare.Master3.normalChartTrialFactor_ge_one
#print axioms SmoothPoincare.Master3.normalChartTrialFactor_ge_one
#check SmoothPoincare.Master3.normalChartTrialFactor_on_core
#print axioms SmoothPoincare.Master3.normalChartTrialFactor_on_core
#check SmoothPoincare.Master3.normalChartTrialFactor_outside
#print axioms SmoothPoincare.Master3.normalChartTrialFactor_outside
#check SmoothPoincare.Master3.normalChartTrialFactor_smooth
#print axioms SmoothPoincare.Master3.normalChartTrialFactor_smooth

/- NormalizedConformalTrial -/
#check SmoothPoincare.Master3.conformalTrialNormalizer
#print axioms SmoothPoincare.Master3.conformalTrialNormalizer
#check SmoothPoincare.Master3.conformalTrialNormalizer_pos
#print axioms SmoothPoincare.Master3.conformalTrialNormalizer_pos
#check SmoothPoincare.Master3.conformalTrialNormalizer_fourth
#print axioms SmoothPoincare.Master3.conformalTrialNormalizer_fourth
#check SmoothPoincare.Master3.conformalTrialLog
#print axioms SmoothPoincare.Master3.conformalTrialLog
#check SmoothPoincare.Master3.exp_conformalTrialLog
#print axioms SmoothPoincare.Master3.exp_conformalTrialLog
#check SmoothPoincare.Master3.normalizedConformalTrial
#print axioms SmoothPoincare.Master3.normalizedConformalTrial
#check SmoothPoincare.Master3.normalizedConformalTrial_inner
#print axioms SmoothPoincare.Master3.normalizedConformalTrial_inner
#check SmoothPoincare.Master3.normalizedConformalTrial_volume
#print axioms SmoothPoincare.Master3.normalizedConformalTrial_volume
#check SmoothPoincare.Master3.smoothNormalChartTrialFactor
#print axioms SmoothPoincare.Master3.smoothNormalChartTrialFactor
#check SmoothPoincare.Master3.normalChartTrialMetric
#print axioms SmoothPoincare.Master3.normalChartTrialMetric
#check SmoothPoincare.Master3.normalChartTrialMetric_inner
#print axioms SmoothPoincare.Master3.normalChartTrialMetric_inner

/- NormalChartTrialDensity -/
#check SmoothPoincare.Master3.normalChartTrialJacobian
#print axioms SmoothPoincare.Master3.normalChartTrialJacobian
#check SmoothPoincare.Master3.normalChartTrialJacobian_bounds
#print axioms SmoothPoincare.Master3.normalChartTrialJacobian_bounds
#check SmoothPoincare.Master3.normalChartTrial_polarLogDerivative
#print axioms SmoothPoincare.Master3.normalChartTrial_polarLogDerivative

/- PhysicalCutoffProjection -/
#check SmoothPoincare.Master3.positiveTwistorProjection_rankOne_normSq_eq_frame
#print axioms SmoothPoincare.Master3.positiveTwistorProjection_rankOne_normSq_eq_frame
#check SmoothPoincare.Master3.positiveTwistorProjection_rankOne_normSq
#print axioms SmoothPoincare.Master3.positiveTwistorProjection_rankOne_normSq
#check SmoothPoincare.Master3.positiveTwistorProjection_rankOne_normSq_of_unit
#print axioms SmoothPoincare.Master3.positiveTwistorProjection_rankOne_normSq_of_unit

/- NormalChartBubbleMass -/
#check SmoothPoincare.Master3.integrable_normalChartBubbleUnit
#print axioms SmoothPoincare.Master3.integrable_normalChartBubbleUnit
#check SmoothPoincare.Master3.integral_normalChartBubbleUnit_four
#print axioms SmoothPoincare.Master3.integral_normalChartBubbleUnit_four
#check SmoothPoincare.Master3.integral_normalChartBubbleUnit_five
#print axioms SmoothPoincare.Master3.integral_normalChartBubbleUnit_five
#check SmoothPoincare.Master3.normalChartBubble
#print axioms SmoothPoincare.Master3.normalChartBubble
#check SmoothPoincare.Master3.integral_normalChartBubble_four
#print axioms SmoothPoincare.Master3.integral_normalChartBubble_four
#check SmoothPoincare.Master3.integral_normalChartBubble_five
#print axioms SmoothPoincare.Master3.integral_normalChartBubble_five

/- NormalChartRadialLaplacian -/
#check SmoothPoincare.Master3.normalChart_laplacian_halfSqDist_eq
#print axioms SmoothPoincare.Master3.normalChart_laplacian_halfSqDist_eq

#check SmoothPoincare.Master3.normalChart_laplacian_dist_eq_polarLogDerivative
#print axioms SmoothPoincare.Master3.normalChart_laplacian_dist_eq_polarLogDerivative
#check SmoothPoincare.Master3.normalChart_laplacian_dist_sub_three_div_bound
#print axioms SmoothPoincare.Master3.normalChart_laplacian_dist_sub_three_div_bound

open DifferentialGeometry DifferentialGeometry.Topology DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Geometry.Riemannian
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  Filter FirstOrderTwistor MeasureTheory SmoothPoincare SmoothPoincare.Master3
  SmoothPoincare.Master3.RealTime
open scoped ContDiff Manifold Topology

noncomputable section
variable {M : ConnectedClosedOrientedManifold.{0} 4}
private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩
local notation "I₄" => 𝓡 4
local notation "dV" => riemannianVolumeMeasure I₄ M.Carrier

/- The physical Euler measures at the endpoints; volumes may differ. -/
example (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    (∫ x, intrinsicEulerDensity (conformalMetric b u) x ∂dV (conformalMetric b u)) =
      ∫ x, intrinsicEulerDensity b x ∂dV b :=
  integral_intrinsicEulerDensity_conformal b u

/- The cost subtraction on physical normalized metrics, without an Euler premise. -/
example (b g : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯) (hf : ∀ x, 0 < f x)
    (A : ℝ) (hA : 0 < A)
    (hg : ∀ x (v w : TangentSpace I₄ x), g.val.inner x v w = (A * f x) ^ 2 * b.val.inner x v w) :
    12 * (traceFreeRicciCost g - traceFreeRicciCost b) =
      ∫ x, ((metricScalarAt b.val x - 6 * laplacian (LeviCivita b.val) b.val f x / f x) ^ 2 -
        metricScalarAt b.val x ^ 2) ∂dV b.val :=
  conformalRicciCostDifference_closed b g f hf hA hg

/- The same carrier and the prescribed measure of the actual wide-neck metric. -/
example (b : NormalizedMetric M) (p : M.Carrier) (r : ℝ) (hr : 0 < r) :
    (dV (normalChartTrialMetric b p hr).val) Set.univ = ENNReal.ofReal (8 * Real.pi ^ 2 / 3) :=
  (normalChartTrialMetric b p hr).property

/- The actual trial factor takes its core value at the center. -/
example (b : NormalizedMetric M) (p : M.Carrier) (r : ℝ) (hr : 0 < r) :
    normalChartTrialFactor b p r p = 1 + 1 / r := by
  have h0 := normalChartTrialFactor_in_chart b p r
    (z := 0) (by simpa using metricCoerciveExpRadius_pos b.val p)
  have hd := normalChartTrialRadius_pos b p
  have hcut : Real.smoothTransition ((0 - normalChartTrialRadius b p) / normalChartTrialRadius b p) = 0 :=
    Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (by linarith) hd.le)
  simp only [norm_zero, zero_pow (by decide : 2 ≠ 0), add_zero, hcut, sub_zero, one_mul] at h0
  rw [framedExpMap_apply, map_zero, DifferentialGeometry.Geometry.Riemannian.Exponential.expMap_zero] at h0
  rw [h0]
  field_simp

/- The cutoff contribution for a unit spinor on the same marked bundle. -/
example (s : SpinLift M) (b : NormalizedMetric M) (x : M.Carrier)
    (α : TangentSpace I₄ x →ₗ[ℝ] ℝ) (ξ : PositiveMetricHalfSpinFiber s b x) (hξ : ‖ξ‖ = 1) :
    positiveSpinorFormNormSq s b x (positiveTwistorProjection s b.val x (α.smulRight ξ)) =
      (3 / 4 : ℝ) * b.val.inner x (metricSharp b.val x α) (metricSharp b.val x α) :=
  positiveTwistorProjection_rankOne_normSq_of_unit s b x α ξ hξ

/- The physical-scale Euclidean moments use the full Lebesgue measure. -/
example {r : ℝ} (hr : 0 < r) :
    (∫ z : EuclideanSpace ℝ (Fin 4), normalChartBubble r z ^ 4) = Real.pi ^ 2 / 6 ∧
    (∫ z : EuclideanSpace ℝ (Fin 4), normalChartBubble r z ^ 5) = Real.pi ^ 2 / (12 * r) :=
  ⟨integral_normalChartBubble_four hr, integral_normalChartBubble_five hr⟩
