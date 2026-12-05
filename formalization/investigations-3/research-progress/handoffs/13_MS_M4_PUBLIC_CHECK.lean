import SmoothPoincare

/-! F3-MS-M4 public audit for Edward B. Baker III, 5 December 2026.
Lead OpenAI Codex gpt-6.2-astra / ultra. Issue baseline 2e38be1099cb with M3.
Use lake env lean from formalization with the pinned project. -/

/- RealTime/MarkedTangentQuaternion -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_coord
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_coord
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_basis
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_basis
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_inner
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_inner
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_norm_sq
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_norm_sq
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentQuaternion_transition
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiffAt_tangentQuaternion
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiffAt_tangentQuaternion
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_tangentQuaternion_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_tangentQuaternion_apply
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_tangentQuaternion
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_tangentQuaternion

/- RealTime/MarkedFrameContraction -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.sum_diagonal_eq
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.sum_diagonal_eq
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.sum_norm_sq_eq
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.sum_norm_sq_eq

/- RealTime/MarkedSpinorRegularity -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiffAt_spinorValue_iff
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiffAt_spinorValue_iff
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiffAt_covariantDerivative_spinorValue
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiffAt_covariantDerivative_spinorValue
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiffAt_covariantDerivative_tangentColumn
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiffAt_covariantDerivative_tangentColumn

/- RealTime/AssociatedCliffordModel -/
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.opposite
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.opposite
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.spinFactor
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.spinFactor
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.cliffordSymbol
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.cliffordSymbol
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.cliffordSymbol_frame
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.cliffordSymbol_frame
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.cliffordSymbol_equivariant
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.cliffordSymbol_equivariant
#check SmoothPoincare.Master3.RealTime.MarkedChartAt
#print axioms SmoothPoincare.Master3.RealTime.MarkedChartAt
#check SmoothPoincare.Master3.RealTime.markedChartAt
#print axioms SmoothPoincare.Master3.RealTime.markedChartAt
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation_transition

/- RealTime/MetricCliffordAction -/
#check SmoothPoincare.Master3.RealTime.MetricHalfSpinFiber
#print axioms SmoothPoincare.Master3.RealTime.MetricHalfSpinFiber
#check SmoothPoincare.Master3.RealTime.metricClifford
#print axioms SmoothPoincare.Master3.RealTime.metricClifford
#check SmoothPoincare.Master3.RealTime.metricClifford_eval
#print axioms SmoothPoincare.Master3.RealTime.metricClifford_eval
#check SmoothPoincare.Master3.RealTime.contMDiffAt_metricClifford
#print axioms SmoothPoincare.Master3.RealTime.contMDiffAt_metricClifford

/- RealTime/MetricCliffordIdentities -/
#check SmoothPoincare.Master3.RealTime.metricClifford_square_positive
#print axioms SmoothPoincare.Master3.RealTime.metricClifford_square_positive
#check SmoothPoincare.Master3.RealTime.metricClifford_square_negative
#print axioms SmoothPoincare.Master3.RealTime.metricClifford_square_negative
#check SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_right_complex
#print axioms SmoothPoincare.Master3.RealTime.complexHalfSpinCoordinates_right_complex
#check SmoothPoincare.Master3.RealTime.metricHalfSpinComplexSMul
#print axioms SmoothPoincare.Master3.RealTime.metricHalfSpinComplexSMul
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation_complexSMul
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation_complexSMul
#check SmoothPoincare.Master3.RealTime.metricClifford_complexSMul
#print axioms SmoothPoincare.Master3.RealTime.metricClifford_complexSMul

/- RealTime/MetricCliffordChirality -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_volume_positive
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_volume_positive
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_volume_negative
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_volume_negative
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_selfDual01_positive_eval
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_selfDual01_positive_eval
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_selfDual01_negative_eval
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.metricClifford_selfDual01_negative_eval

/- PhysicalDiracTrace -/
#check SmoothPoincare.Master3.positiveCliffordTrace
#print axioms SmoothPoincare.Master3.positiveCliffordTrace
#check SmoothPoincare.Master3.positiveCliffordTrace_eq_frame
#print axioms SmoothPoincare.Master3.positiveCliffordTrace_eq_frame
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.positiveDirac
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.positiveDirac
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.positiveDirac_eq_frame
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.positiveDirac_eq_frame
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.positiveDirac_eq_tangentColumns
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.positiveDirac_eq_tangentColumns
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiff_positiveDirac
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiff_positiveDirac

/- PhysicalSpinorFormNorm -/
#check SmoothPoincare.Master3.positiveMetricHalfSpin_norm_eq_spinorEvaluation
#print axioms SmoothPoincare.Master3.positiveMetricHalfSpin_norm_eq_spinorEvaluation
#check SmoothPoincare.Master3.positiveSpinorFormNormSq
#print axioms SmoothPoincare.Master3.positiveSpinorFormNormSq
#check SmoothPoincare.Master3.positiveSpinorFormNormSq_eq_sum
#print axioms SmoothPoincare.Master3.positiveSpinorFormNormSq_eq_sum
#check SmoothPoincare.Master3.positiveSpinorFormNormSq_eq_sum_quaternion
#print axioms SmoothPoincare.Master3.positiveSpinorFormNormSq_eq_sum_quaternion
#check SmoothPoincare.Master3.positiveSpinorFormNormSq_nonneg
#print axioms SmoothPoincare.Master3.positiveSpinorFormNormSq_nonneg
#check SmoothPoincare.Master3.continuous_positiveSpinorFormNormSq
#print axioms SmoothPoincare.Master3.continuous_positiveSpinorFormNormSq
#check SmoothPoincare.Master3.continuous_positiveSpinorFormNormSq_of_sections
#print axioms SmoothPoincare.Master3.continuous_positiveSpinorFormNormSq_of_sections

/- PhysicalTwistorProjection -/
#check SmoothPoincare.Master3.positiveMetricClifford
#print axioms SmoothPoincare.Master3.positiveMetricClifford
#check SmoothPoincare.Master3.negativeMetricClifford
#print axioms SmoothPoincare.Master3.negativeMetricClifford
#check SmoothPoincare.Master3.positiveTwistorProjection
#print axioms SmoothPoincare.Master3.positiveTwistorProjection
#check SmoothPoincare.Master3.positiveTwistorProjection_apply
#print axioms SmoothPoincare.Master3.positiveTwistorProjection_apply
#check SmoothPoincare.Master3.positiveCliffordTrace_twistorProjection
#print axioms SmoothPoincare.Master3.positiveCliffordTrace_twistorProjection
#check SmoothPoincare.Master3.positiveTwistorProjection_idempotent
#print axioms SmoothPoincare.Master3.positiveTwistorProjection_idempotent
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorForm
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorForm
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorForm_apply
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorForm_apply
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorForm_eval
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorForm_eval
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiffAt_twistorForm_apply
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiffAt_twistorForm_apply
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiff_twistorForm
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiff_twistorForm

/- PhysicalTwistorDefect -/
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefectDensity
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefectDensity
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefectDensity_eq_frame
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefectDensity_eq_frame
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.continuous_twistorDefectDensity
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.continuous_twistorDefectDensity
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefectDensity_nonneg
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefectDensity_nonneg
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.integrable_twistorDefectDensity
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.integrable_twistorDefectDensity
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefect
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefect
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefect_nonneg
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefect_nonneg
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefect_eq_frameIntegral
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.twistorDefect_eq_frameIntegral

/- Inherited physical inputs -/
#check SmoothPoincare.Master3.RealTime.metricHalfSpinConnection_eval
#print axioms SmoothPoincare.Master3.RealTime.metricHalfSpinConnection_eval
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.covariantDerivative_eval
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.covariantDerivative_eval
#check SmoothPoincare.Master3.normalizedMetricSpinorPair_fst_surjective
#print axioms SmoothPoincare.Master3.normalizedMetricSpinorPair_fst_surjective
#check SmoothPoincare.Master3.traceFreeRicciCost_nonneg
#print axioms SmoothPoincare.Master3.traceFreeRicciCost_nonneg

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open DifferentialGeometry.Integral.Measure MeasureTheory Filter
open SmoothPoincare SmoothPoincare.Master3 SmoothPoincare.Master3.RealTime
open scoped Manifold ContDiff Quaternion Topology
noncomputable section
attribute [local irreducible] metricClifford positiveCliffordTrace NormalizedMetricSpinorPair.covariantDerivative

variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}
private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/- The symbols on the literal two associated bundles have opposite conjugation conventions. -/
example (g : SmoothRiemannianMetric (𝓡 4) M.Carrier) {U : Opens M.Carrier}
    (a : MarkedMetricSection s g U) (x : U) (X : TangentSpace (𝓡 4) x.val)
    (ψ : metricSpinAssociatedFiber s g positiveComplexHalfSpinRepresentation x.val) :
    a.spinorEvaluation x.val (metricClifford s g .positive x.val X ψ) =
      -star (a.tangentQuaternion x X) * a.spinorEvaluation x.val ψ :=
  metricClifford_eval .positive a x X ψ

example (g : SmoothRiemannianMetric (𝓡 4) M.Carrier) {U : Opens M.Carrier}
    (a : MarkedMetricSection s g U) (x : U) (X : TangentSpace (𝓡 4) x.val)
    (ψ : metricSpinAssociatedFiber s g negativeComplexHalfSpinRepresentation x.val) :
    a.spinorEvaluation x.val (metricClifford s g .negative x.val X ψ) =
      a.tangentQuaternion x X * a.spinorEvaluation x.val ψ :=
  metricClifford_eval .negative a x X ψ

/- The negative trace and the positive one-form live on the specified homotopy sphere. -/
example (H : OrientedHomotopyFourSphere.{0}) (t : SpinLift H.toConnectedClosedOrientedManifold)
    (p : NormalizedMetricSpinorPair t) (x : H.Carrier) :
    metricSpinAssociatedFiber t p.1.val negativeComplexHalfSpinRepresentation x := p.positiveDirac x

example (H : OrientedHomotopyFourSphere.{0}) (t : SpinLift H.toConnectedClosedOrientedManifold)
    (p : NormalizedMetricSpinorPair t) (x : H.Carrier) :
    TangentSpace (𝓡 4) x →L[ℝ] PositiveMetricHalfSpinFiber t p.1 x := p.twistorForm x

example (p : NormalizedMetricSpinorPair s) (x : M.Carrier) :
    positiveCliffordTrace s p.1.val x (p.twistorForm x).toLinearMap = 0 :=
  positiveCliffordTrace_twistorProjection s p.1.val x (p.covariantDerivative x).toLinearMap

example (p : NormalizedMetricSpinorPair s) :
    (∫ x, ‖p.2.val x‖ ^ 2 ∂riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val) = 1 ∧
      Integrable p.twistorDefectDensity (riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val) ∧
      0 ≤ p.twistorDefect :=
  ⟨p.2.property, p.integrable_twistorDefectDensity, p.twistorDefect_nonneg⟩

example (p : NormalizedMetricSpinorPair s) (b : ∀ x, MarkedChartAt s p.1.val x) :
    p.twistorDefect = (1/2 : ℝ) * ∫ x,
      (∑ j, ‖p.twistorForm x ((b x).frame.tangentBasis ⟨x,(b x).mem⟩ j)‖ ^ 2)
        ∂riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val :=
  p.twistorDefect_eq_frameIntegral b

/- Conditional application of 11's scalar theorem at the physical costs. The geometric
trial is required at every normalized background and at every positive threshold and tolerance. -/
example (p : NormalizedMetricSpinorPair s)
    (h : ∀ (b : NormalizedMetric M) (t η : ℝ), 0 < t → 0 < η →
      ∃ q : NormalizedMetricSpinorPair s, q.twistorDefect ≤ t ∧
        traceFreeRicciCost q.1 ≤ traceFreeRicciCost b + 32 * Real.pi ^ 2 + η) :
    let F := fun q : NormalizedMetricSpinorPair s => q.twistorDefect
    let C := fun q : NormalizedMetricSpinorPair s => traceFreeRicciCost q.1
    Tendsto (fun ε => penalizedInf F C ε / ε) (𝓝[>] 0) (𝓝 (smallDefectCost F C)) := by
  let : Nonempty (NormalizedMetricSpinorPair s) := ⟨p⟩
  exact penalizedInf_div_tendsto (fun q => q.twistorDefect_nonneg)
    (fun q => traceFreeRicciCost_nonneg q.1)
    (D := 32 * Real.pi ^ 2) (fun q => h q.1)
