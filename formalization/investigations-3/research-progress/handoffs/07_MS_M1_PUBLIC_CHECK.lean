import SmoothPoincare

/-! Public replay for Edward B. Baker III, 4 December 2026. Codex gpt-6.2-astra / ultra.
Master §7.2 and NMS at d47e08f55576, implementation baseline 288c32d8244f.
All new declarations are checked through the umbrella import. -/

/- Metric domain and curvature integral -/
#check SmoothPoincare.OrientedHomotopyFourSphere.toConnectedClosedOrientedManifold
#print axioms SmoothPoincare.OrientedHomotopyFourSphere.toConnectedClosedOrientedManifold
#check SmoothPoincare.Master3.NormalizedMetric
#print axioms SmoothPoincare.Master3.NormalizedMetric
#check SmoothPoincare.Master3.exists_normalizedMetric_homothety
#print axioms SmoothPoincare.Master3.exists_normalizedMetric_homothety
#check SmoothPoincare.Master3.normalizedMetric_nonempty
#print axioms SmoothPoincare.Master3.normalizedMetric_nonempty
#check SmoothPoincare.Master3.traceFreeRicciCost
#print axioms SmoothPoincare.Master3.traceFreeRicciCost
#check SmoothPoincare.Master3.integrable_intrinsicTraceFreeRicciSq
#print axioms SmoothPoincare.Master3.integrable_intrinsicTraceFreeRicciSq
#check SmoothPoincare.Master3.integrable_frameRicciCharge
#print axioms SmoothPoincare.Master3.integrable_frameRicciCharge
#check SmoothPoincare.Master3.traceFreeRicciCost_eq_frameIntegral
#print axioms SmoothPoincare.Master3.traceFreeRicciCost_eq_frameIntegral
#check SmoothPoincare.Master3.traceFreeRicciCost_nonneg
#print axioms SmoothPoincare.Master3.traceFreeRicciCost_nonneg

/- Smooth unit sections given a bundle -/
#check SmoothPoincare.Master3.MetricUnitSection
#print axioms SmoothPoincare.Master3.MetricUnitSection
#check SmoothPoincare.Master3.exists_metricUnitSection_tsupport_subset
#print axioms SmoothPoincare.Master3.exists_metricUnitSection_tsupport_subset
#check SmoothPoincare.Master3.metricUnitSection_fst_surjective
#print axioms SmoothPoincare.Master3.metricUnitSection_fst_surjective

/- Half-spin action on the quaternion fibers -/
#check SmoothPoincare.Master3.RealTime.positiveHalfSpinAction
#print axioms SmoothPoincare.Master3.RealTime.positiveHalfSpinAction
#check SmoothPoincare.Master3.RealTime.negativeHalfSpinAction
#print axioms SmoothPoincare.Master3.RealTime.negativeHalfSpinAction
#check SmoothPoincare.Master3.RealTime.gradedHalfSpinAction
#print axioms SmoothPoincare.Master3.RealTime.gradedHalfSpinAction
#check SmoothPoincare.Master3.RealTime.positiveHalfSpinAction_norm
#print axioms SmoothPoincare.Master3.RealTime.positiveHalfSpinAction_norm
#check SmoothPoincare.Master3.RealTime.negativeHalfSpinAction_norm
#print axioms SmoothPoincare.Master3.RealTime.negativeHalfSpinAction_norm
#check SmoothPoincare.Master3.RealTime.positiveHalfSpinAction_right_mul
#print axioms SmoothPoincare.Master3.RealTime.positiveHalfSpinAction_right_mul
#check SmoothPoincare.Master3.RealTime.negativeHalfSpinAction_right_mul
#print axioms SmoothPoincare.Master3.RealTime.negativeHalfSpinAction_right_mul
#check SmoothPoincare.Master3.RealTime.gradedHalfSpinAction_one
#print axioms SmoothPoincare.Master3.RealTime.gradedHalfSpinAction_one
#check SmoothPoincare.Master3.RealTime.gradedHalfSpinAction_mul
#print axioms SmoothPoincare.Master3.RealTime.gradedHalfSpinAction_mul
#check SmoothPoincare.Master3.RealTime.gradedHalfSpinAction_neg_pair
#print axioms SmoothPoincare.Master3.RealTime.gradedHalfSpinAction_neg_pair
#check SmoothPoincare.Master3.RealTime.negativeFrameClifford_eq_quaternion
#print axioms SmoothPoincare.Master3.RealTime.negativeFrameClifford_eq_quaternion
#check SmoothPoincare.Master3.RealTime.positiveFrameClifford_eq_neg_star_quaternion
#print axioms SmoothPoincare.Master3.RealTime.positiveFrameClifford_eq_neg_star_quaternion
#check SmoothPoincare.Master3.RealTime.gradedSpinClifford_intertwines_halfSpinAction
#print axioms SmoothPoincare.Master3.RealTime.gradedSpinClifford_intertwines_halfSpinAction

/- Abstract cost and specialization to a projection -/
#check SmoothPoincare.Master3.curvatureCostInf
#print axioms SmoothPoincare.Master3.curvatureCostInf
#check SmoothPoincare.Master3.sublevelCostValues
#print axioms SmoothPoincare.Master3.sublevelCostValues
#check SmoothPoincare.Master3.sublevelCost
#print axioms SmoothPoincare.Master3.sublevelCost
#check SmoothPoincare.Master3.smallDefectCost
#print axioms SmoothPoincare.Master3.smallDefectCost
#check SmoothPoincare.Master3.penalizedInf
#print axioms SmoothPoincare.Master3.penalizedInf
#check SmoothPoincare.Master3.SmallDefectRecovery
#print axioms SmoothPoincare.Master3.SmallDefectRecovery
#check SmoothPoincare.Master3.curvatureCostInf_comp_of_surjective
#print axioms SmoothPoincare.Master3.curvatureCostInf_comp_of_surjective
#check SmoothPoincare.Master3.smallDefectRecovery_of_background_trials
#print axioms SmoothPoincare.Master3.smallDefectRecovery_of_background_trials
#check SmoothPoincare.Master3.sublevelCostValues_nonempty
#print axioms SmoothPoincare.Master3.sublevelCostValues_nonempty
#check SmoothPoincare.Master3.sublevelCostValues_bddBelow
#print axioms SmoothPoincare.Master3.sublevelCostValues_bddBelow
#check SmoothPoincare.Master3.penalizedCostValues_bddBelow
#print axioms SmoothPoincare.Master3.penalizedCostValues_bddBelow
#check SmoothPoincare.Master3.sublevelCost_antitoneOn
#print axioms SmoothPoincare.Master3.sublevelCost_antitoneOn
#check SmoothPoincare.Master3.curvatureCostInf_le_sublevelCost
#print axioms SmoothPoincare.Master3.curvatureCostInf_le_sublevelCost
#check SmoothPoincare.Master3.sublevelCost_le_recoveryCost
#print axioms SmoothPoincare.Master3.sublevelCost_le_recoveryCost
#check SmoothPoincare.Master3.sublevelCost_le_curvatureCostInf_add
#print axioms SmoothPoincare.Master3.sublevelCost_le_curvatureCostInf_add
#check SmoothPoincare.Master3.smallDefectCostValues_bddAbove
#print axioms SmoothPoincare.Master3.smallDefectCostValues_bddAbove
#check SmoothPoincare.Master3.sublevelCost_le_smallDefectCost
#print axioms SmoothPoincare.Master3.sublevelCost_le_smallDefectCost
#check SmoothPoincare.Master3.sublevelCost_tendsto
#print axioms SmoothPoincare.Master3.sublevelCost_tendsto
#check SmoothPoincare.Master3.smallDefectCost_bounds
#print axioms SmoothPoincare.Master3.smallDefectCost_bounds
#check SmoothPoincare.Master3.exists_penalizedApproximation
#print axioms SmoothPoincare.Master3.exists_penalizedApproximation
#check SmoothPoincare.Master3.curvatureCost_and_scaledDefect_tendsto
#print axioms SmoothPoincare.Master3.curvatureCost_and_scaledDefect_tendsto
#check SmoothPoincare.Master3.penalizedInf_div_tendsto
#print axioms SmoothPoincare.Master3.penalizedInf_div_tendsto

/- Conditional conformal subtraction -/
#check SmoothPoincare.Master3.conformalRicciCostDifference_log
#print axioms SmoothPoincare.Master3.conformalRicciCostDifference_log
#check SmoothPoincare.Master3.conformalRicciCostDifference
#print axioms SmoothPoincare.Master3.conformalRicciCostDifference

/- Scope of the inherited spin comparison. -/
#check SmoothPoincare.Master3.SpinFour.isCoveringMap_rotationProjection
#print axioms SmoothPoincare.Master3.SpinFour.isCoveringMap_rotationProjection
#check SmoothPoincare.Master3.RealTime.metricSpinFrameProjection_covering
#print axioms SmoothPoincare.Master3.RealTime.metricSpinFrameProjection_covering
#check SmoothPoincare.Master3.RealTime.liftMetricSpinFrameFamily_spec
#print axioms SmoothPoincare.Master3.RealTime.liftMetricSpinFrameFamily_spec
#check SmoothPoincare.Master3.RealTime.integral_normSq_roundHalfDensitySection
#print axioms SmoothPoincare.Master3.RealTime.integral_normSq_roundHalfDensitySection

open DifferentialGeometry DifferentialGeometry.Topology DifferentialGeometry.Integral.Measure
open MeasureTheory Filter Function Set SmoothPoincare SmoothPoincare.Master3
open scoped Manifold ContDiff ENNReal Topology

example (H : OrientedHomotopyFourSphere) :
    H.toConnectedClosedOrientedManifold.Carrier = H.Carrier := rfl

example (H : OrientedHomotopyFourSphere) :
    H.toConnectedClosedOrientedManifold.orientation = H.orientation := rfl

example (M : ConnectedClosedOrientedManifold 4) : Nonempty (NormalizedMetric M) :=
  normalizedMetric_nonempty M

example (M : ConnectedClosedOrientedManifold 4) (g : NormalizedMetric M) :
    riemannianVolumeMeasure (𝓡 4) M.Carrier g.val univ = ENNReal.ofReal (8 * Real.pi^2 / 3) :=
  g.property

example {A : Type*} [Nonempty A] (F C : A → ℝ)
    (hF : ∀ a, 0 ≤ F a) (hC : ∀ a, 0 ≤ C a)
    (trial : ∀ a s η, 0 < s → 0 < η → ∃ q, F q ≤ s ∧ C q ≤ C a + 32 * Real.pi^2 + η)
    (ε : ℕ → ℝ) (q : ℕ → A) (e : ℕ → ℝ)
    (hp : ∀ j, 0 < ε j) (hz : Tendsto ε atTop (𝓝 0))
    (he : Tendsto (fun j => e j / ε j) atTop (𝓝 0))
    (hnear : ∀ᶠ j in atTop, F (q j) + ε j * C (q j) ≤ penalizedInf F C (ε j) + e j) :
    Tendsto (fun j => C (q j)) atTop (𝓝 (smallDefectCost F C)) ∧
      Tendsto (fun j => F (q j) / ε j) atTop (𝓝 0) :=
  curvatureCost_and_scaledDefect_tendsto hF hC trial ε q e hp hz he hnear
