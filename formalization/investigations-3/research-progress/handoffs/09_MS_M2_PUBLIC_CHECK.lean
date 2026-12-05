import SmoothPoincare

/-! Set 03, F3-MS-M2. Public audit for Edward B. Baker III, 4 December 2026.
OpenAI Codex gpt-6.2-astra / ultra. Master §7.2 at d47e08f55576, checkout
4181028aab6d with M1. Run in formalization with lake env lean. -/

/- Ordinary frames for the actual metric -/
#check SmoothPoincare.Master3.RealTime.changeFrame_spin_mem
#print axioms SmoothPoincare.Master3.RealTime.changeFrame_spin_mem
#check SmoothPoincare.Master3.RealTime.exists_changeFrame_spin_eq
#print axioms SmoothPoincare.Master3.RealTime.exists_changeFrame_spin_eq
#check SmoothPoincare.Master3.RealTime.exists_smoothLocalMetricFrame
#print axioms SmoothPoincare.Master3.RealTime.exists_smoothLocalMetricFrame
#check SmoothPoincare.Master3.RealTime.metricRotation_coefficient
#print axioms SmoothPoincare.Master3.RealTime.metricRotation_coefficient
#check SmoothPoincare.Master3.RealTime.contMDiff_spinAction_of_metricFrames
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_spinAction_of_metricFrames

/- Rotations and division in the specified cover -/
#check SmoothPoincare.Master3.Cap.changeFrame_identity
#print axioms SmoothPoincare.Master3.Cap.changeFrame_identity
#check SmoothPoincare.Master3.Cap.changeFrame_fullTurn
#print axioms SmoothPoincare.Master3.Cap.changeFrame_fullTurn
#check SmoothPoincare.Master3.RealTime.markedSpinRotation
#print axioms SmoothPoincare.Master3.RealTime.markedSpinRotation
#check SmoothPoincare.Master3.RealTime.markedSpinRotation_one
#print axioms SmoothPoincare.Master3.RealTime.markedSpinRotation_one
#check SmoothPoincare.Master3.RealTime.markedSpinRotation_projection
#print axioms SmoothPoincare.Master3.RealTime.markedSpinRotation_projection
#check SmoothPoincare.Master3.RealTime.markedSpinRotation_mul
#print axioms SmoothPoincare.Master3.RealTime.markedSpinRotation_mul
#check SmoothPoincare.Master3.RealTime.continuous_markedSpinRotation
#print axioms SmoothPoincare.Master3.RealTime.continuous_markedSpinRotation
#check SmoothPoincare.Master3.RealTime.markedSpinRotation_central_ne
#print axioms SmoothPoincare.Master3.RealTime.markedSpinRotation_central_ne
#check SmoothPoincare.Master3.RealTime.metricSpinRotate
#print axioms SmoothPoincare.Master3.RealTime.metricSpinRotate
#check SmoothPoincare.Master3.RealTime.metricSpinRotate_projection
#print axioms SmoothPoincare.Master3.RealTime.metricSpinRotate_projection
#check SmoothPoincare.Master3.RealTime.metricSpinRotate_one
#print axioms SmoothPoincare.Master3.RealTime.metricSpinRotate_one
#check SmoothPoincare.Master3.RealTime.metricSpinRotate_mul
#print axioms SmoothPoincare.Master3.RealTime.metricSpinRotate_mul
#check SmoothPoincare.Master3.RealTime.continuous_metricSpinRotate
#print axioms SmoothPoincare.Master3.RealTime.continuous_metricSpinRotate
#check SmoothPoincare.Master3.RealTime.metricSpinRotate_injective
#print axioms SmoothPoincare.Master3.RealTime.metricSpinRotate_injective
#check SmoothPoincare.Master3.RealTime.existsUnique_metricSpinRotate
#print axioms SmoothPoincare.Master3.RealTime.existsUnique_metricSpinRotate
#check SmoothPoincare.Master3.RealTime.markedSpinTransition
#print axioms SmoothPoincare.Master3.RealTime.markedSpinTransition
#check SmoothPoincare.Master3.RealTime.markedSpinTransition_spec
#print axioms SmoothPoincare.Master3.RealTime.markedSpinTransition_spec
#check SmoothPoincare.Master3.RealTime.markedSpinTransition_cocycle
#print axioms SmoothPoincare.Master3.RealTime.markedSpinTransition_cocycle

/- Marked sections, smooth rotation coefficients and overlap -/
#check SmoothPoincare.Master3.RealTime.contMDiffAt_spinPair_components
#print axioms SmoothPoincare.Master3.RealTime.contMDiffAt_spinPair_components
#check SmoothPoincare.Master3.RealTime.unitQuaternionFinrank
#print axioms SmoothPoincare.Master3.RealTime.unitQuaternionFinrank
#check SmoothPoincare.Master3.RealTime.spinPairModel
#print axioms SmoothPoincare.Master3.RealTime.spinPairModel
#check SmoothPoincare.Master3.RealTime.contMDiff_unitQuaternion_of_coe
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_unitQuaternion_of_coe
#check SmoothPoincare.Master3.RealTime.contMDiff_spinPair_of_components
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_spinPair_of_components
#check SmoothPoincare.Master3.RealTime.unitQuaternionLieGroup
#print axioms SmoothPoincare.Master3.RealTime.unitQuaternionLieGroup
#check SmoothPoincare.Master3.RealTime.contMDiff_spinPair_mul
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_spinPair_mul
#check SmoothPoincare.Master3.RealTime.contMDiff_spinPair_inv
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_spinPair_inv
#check SmoothPoincare.Master3.RealTime.metricSpinBase
#print axioms SmoothPoincare.Master3.RealTime.metricSpinBase
#check SmoothPoincare.Master3.RealTime.metricSpinBase_rotate
#print axioms SmoothPoincare.Master3.RealTime.metricSpinBase_rotate
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection
#check SmoothPoincare.Master3.RealTime.exists_markedMetricSection_through
#print axioms SmoothPoincare.Master3.RealTime.exists_markedMetricSection_through
#check SmoothPoincare.Master3.RealTime.exists_markedMetricSection
#print axioms SmoothPoincare.Master3.RealTime.exists_markedMetricSection
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.chart
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.chart
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.chart_symm_val
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.chart_symm_val
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.restrict
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.restrict
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_spec
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_spec
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_projection
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_projection
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_transition
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.chart_change
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.chart_change
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_chart_change
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_chart_change
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_cocycle
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_cocycle
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_self
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_self
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_reverse
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_reverse
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_clifford
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_clifford

/- Principal bundle on the actual marked fibers -/
#check SmoothPoincare.Master3.RealTime.MetricSpinFiber
#print axioms SmoothPoincare.Master3.RealTime.MetricSpinFiber
#check SmoothPoincare.Master3.RealTime.metricSpinFiberTorsor
#print axioms SmoothPoincare.Master3.RealTime.metricSpinFiberTorsor
#check SmoothPoincare.Master3.RealTime.metricSpinFiber_smul_val
#print axioms SmoothPoincare.Master3.RealTime.metricSpinFiber_smul_val
#check SmoothPoincare.Master3.RealTime.metricSpinFiberTotalTopology
#print axioms SmoothPoincare.Master3.RealTime.metricSpinFiberTotalTopology
#check SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph
#print axioms SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph
#check SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph_apply
#print axioms SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph_apply
#check SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph_base
#print axioms SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph_base
#check SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph_symm_proj
#print axioms SmoothPoincare.Master3.RealTime.metricSpinTotalHomeomorph_symm_proj
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart_fst
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart_fst
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart_snd
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart_snd
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart_symm_val
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalChart_symm_val
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_baseSet
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_baseSet
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_apply
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_symm_actual
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_symm_actual
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_smul
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.trivialization_smul
#check SmoothPoincare.Master3.RealTime.metricSpinFiberBundle
#print axioms SmoothPoincare.Master3.RealTime.metricSpinFiberBundle
#check SmoothPoincare.Master3.RealTime.metricSpin_mem_trivializationAtlas_iff
#print axioms SmoothPoincare.Master3.RealTime.metricSpin_mem_trivializationAtlas_iff
#check SmoothPoincare.Master3.RealTime.metricSpinIsPrincipalBundle
#print axioms SmoothPoincare.Master3.RealTime.metricSpinIsPrincipalBundle
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.mem_trivializationAtlas
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.mem_trivializationAtlas

/- Associated bundles and their complex models -/
#check SmoothPoincare.Master3.RealTime.positiveHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.positiveHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.negativeHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.negativeHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.positiveHalfSpinRepresentation_apply
#print axioms SmoothPoincare.Master3.RealTime.positiveHalfSpinRepresentation_apply
#check SmoothPoincare.Master3.RealTime.negativeHalfSpinRepresentation_apply
#print axioms SmoothPoincare.Master3.RealTime.negativeHalfSpinRepresentation_apply
#check SmoothPoincare.Master3.RealTime.contMDiff_positiveHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_positiveHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.contMDiff_negativeHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_negativeHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.positiveHalfSpinRepresentation_inner
#print axioms SmoothPoincare.Master3.RealTime.positiveHalfSpinRepresentation_inner
#check SmoothPoincare.Master3.RealTime.negativeHalfSpinRepresentation_inner
#print axioms SmoothPoincare.Master3.RealTime.negativeHalfSpinRepresentation_inner
#check SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates
#print axioms SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates
#check SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_apply
#print axioms SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_apply
#check SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_symm_apply
#print axioms SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_symm_apply
#check SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_right_axisI
#print axioms SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_right_axisI
#check SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_apply
#print axioms SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_apply
#check SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_apply
#print axioms SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_apply
#check SmoothPoincare.Master3.RealTime.contMDiff_positiveComplexHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_positiveComplexHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.contMDiff_negativeComplexHalfSpinRepresentation
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_negativeComplexHalfSpinRepresentation
#check SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_inner
#print axioms SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_inner
#check SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_inner
#print axioms SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_inner
#check SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_complex_smul
#print axioms SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_complex_smul
#check SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_complex_smul
#print axioms SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_complex_smul
#check SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_complex_inner
#print axioms SmoothPoincare.Master3.RealTime.positiveComplexHalfSpinRepresentation_complex_inner
#check SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_complex_inner
#print axioms SmoothPoincare.Master3.RealTime.negativeComplexHalfSpinRepresentation_complex_inner
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalSection_val
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalSection_val
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalSection_sdiv
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalSection_sdiv
#check SmoothPoincare.Master3.RealTime.metricSpinAtlas_smooth_sdiv
#print axioms SmoothPoincare.Master3.RealTime.metricSpinAtlas_smooth_sdiv
#check SmoothPoincare.Master3.RealTime.metricSpinAssociatedFiber
#print axioms SmoothPoincare.Master3.RealTime.metricSpinAssociatedFiber
#check SmoothPoincare.Master3.RealTime.metricSpinAssociatedTopology
#print axioms SmoothPoincare.Master3.RealTime.metricSpinAssociatedTopology
#check SmoothPoincare.Master3.RealTime.metricSpinAssociatedFiberBundle
#print axioms SmoothPoincare.Master3.RealTime.metricSpinAssociatedFiberBundle
#check SmoothPoincare.Master3.RealTime.metricSpinAssociatedVectorBundle
#print axioms SmoothPoincare.Master3.RealTime.metricSpinAssociatedVectorBundle
#check SmoothPoincare.Master3.RealTime.metricSpinAssociatedSmooth
#print axioms SmoothPoincare.Master3.RealTime.metricSpinAssociatedSmooth
#check SmoothPoincare.Master3.RealTime.metricSpinAssociatedMetric
#print axioms SmoothPoincare.Master3.RealTime.metricSpinAssociatedMetric

/- The normalized metric and physical positive half-spinor -/
#check SmoothPoincare.Master3.PositiveMetricHalfSpinFiber
#print axioms SmoothPoincare.Master3.PositiveMetricHalfSpinFiber
#check SmoothPoincare.Master3.positiveMetricHalfSpinTopology
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpinTopology
#check SmoothPoincare.Master3.positiveMetricHalfSpinFiberBundle
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpinFiberBundle
#check SmoothPoincare.Master3.positiveMetricHalfSpinVectorBundle
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpinVectorBundle
#check SmoothPoincare.Master3.positiveMetricHalfSpinSmooth
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpinSmooth
#check SmoothPoincare.Master3.positiveMetricHalfSpinMetric
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpinMetric
#check SmoothPoincare.Master3.positiveMetricHalfSpinNormedAddCommGroup
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpinNormedAddCommGroup
#check SmoothPoincare.Master3.positiveMetricHalfSpinNormedSpace
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpinNormedSpace
#check SmoothPoincare.Master3.positiveMetricHalfSpin_norm_eq
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpin_norm_eq
#check SmoothPoincare.Master3.positiveMetricHalfSpin_norm_eq_evaluation
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpin_norm_eq_evaluation
#check SmoothPoincare.Master3.continuous_positiveMetricHalfSpin_norm
#print axioms SmoothPoincare.Master3.continuous_positiveMetricHalfSpin_norm
#check SmoothPoincare.Master3.exists_unitPositiveMetricHalfSpinSection_tsupport_subset
#print axioms SmoothPoincare.Master3.exists_unitPositiveMetricHalfSpinSection_tsupport_subset
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair
#check SmoothPoincare.Master3.normalizedMetricSpinorPair_fst_surjective
#print axioms SmoothPoincare.Master3.normalizedMetricSpinorPair_fst_surjective
#check SmoothPoincare.Master3.exists_normalizedPair_over_metric
#print axioms SmoothPoincare.Master3.exists_normalizedPair_over_metric
#check SmoothPoincare.Master3.normalizedMetricSpinorPair_curvatureCostInf
#print axioms SmoothPoincare.Master3.normalizedMetricSpinorPair_curvatureCostInf

/- Inherited comparisons with the M1 domain and both Clifford actions -/
#check SmoothPoincare.Master3.RealTime.metricSpinFrameProjection_covering
#print axioms SmoothPoincare.Master3.RealTime.metricSpinFrameProjection_covering
#check SmoothPoincare.Master3.RealTime.metricSpinFrameProjection_twoSheets
#print axioms SmoothPoincare.Master3.RealTime.metricSpinFrameProjection_twoSheets
#check SmoothPoincare.Master3.RealTime.gradedSpinClifford_intertwines_halfSpinAction
#print axioms SmoothPoincare.Master3.RealTime.gradedSpinClifford_intertwines_halfSpinAction
#check SmoothPoincare.Master3.exists_metricUnitSection_tsupport_subset
#print axioms SmoothPoincare.Master3.exists_metricUnitSection_tsupport_subset
#check SmoothPoincare.Master3.traceFreeRicciCost
#print axioms SmoothPoincare.Master3.traceFreeRicciCost

/- Source comparisons at the literal carrier, two chiralities and metric volume. -/
open DifferentialGeometry DifferentialGeometry.Topology DifferentialGeometry.Integral.Measure
open SmoothPoincare SmoothPoincare.Master3 SmoothPoincare.Master3.RealTime MeasureTheory Bundle
open scoped Manifold ContDiff Topology
noncomputable section
variable {M : ConnectedClosedOrientedManifold.{0} 4}

example (s : SpinLift M) (g : NormalizedMetric M) :
    Bundle.IsPrincipalBundle (MetricSpinFiber s g.val) := inferInstance

example : LieGroup spinPairModel ∞ SpinFour.SpinPair := inferInstance

example (s : SpinLift M) (g : NormalizedMetric M) :
    let ρ := negativeComplexHalfSpinRepresentation
    let hρ := contMDiff_negativeComplexHalfSpinRepresentation (n := ∞)
    letI := metricSpinAssociatedTopology s g.val ρ hρ
    letI := metricSpinAssociatedFiberBundle s g.val ρ hρ
    letI := metricSpinAssociatedVectorBundle s g.val ρ hρ
    ContMDiffVectorBundle ∞ (EuclideanSpace ℂ (Fin 2))
      (metricSpinAssociatedFiber s g.val ρ) (𝓡 4) :=
  metricSpinAssociatedSmooth s g.val _ _

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

example (s : SpinLift M) (q : NormalizedMetricSpinorPair s) :
    ∫ x, ‖q.2.val x‖ ^ 2 ∂(riemannianVolumeMeasure (𝓡 4) M.Carrier q.1.val) = 1 :=
  q.2.property

example (H : OrientedHomotopyFourSphere.{0}) (s : SpinLift H.toConnectedClosedOrientedManifold)
    (g : NormalizedMetric H.toConnectedClosedOrientedManifold) :
    ∃ p : NormalizedMetricSpinorPair s, p.1 = g := exists_normalizedPair_over_metric s g
