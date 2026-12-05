import SmoothPoincare

/-! Public F3-MS-M3 audit for Edward B. Baker III, 5 December 2026.
OpenAI Codex gpt-6.2-astra / ultra. Source checkout efd244b627af and pinned
set 03 edition d47e08f55576. Run from formalization with lake env lean. -/

/- MarkedLeviCivita -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentBasis
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentBasis
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentColumn
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentColumn
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentColumn_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentColumn_apply
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiffOn_tangentColumn
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiffOn_tangentColumn
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentBasis_orthonormal
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.tangentBasis_orthonormal
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrix
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrix
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrixForm
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrixForm
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrixForm_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrixForm_apply
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_leviCivitaMatrixForm
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_leviCivitaMatrixForm
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrixDerivative
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrixDerivative
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix_apply
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrix_skew
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaMatrix_skew
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrixDerivative_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrixDerivative_apply
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix_mul_leviCivitaMatrix
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix_mul_leviCivitaMatrix

/- QuaternionConnectionLift -/
#check SmoothPoincare.Master3.RealTime.quaternionConnectionLift
#print axioms SmoothPoincare.Master3.RealTime.quaternionConnectionLift
#check SmoothPoincare.Master3.RealTime.quaternionConnectionLift_fst
#print axioms SmoothPoincare.Master3.RealTime.quaternionConnectionLift_fst
#check SmoothPoincare.Master3.RealTime.quaternionConnectionLift_snd
#print axioms SmoothPoincare.Master3.RealTime.quaternionConnectionLift_snd
#check SmoothPoincare.Master3.RealTime.quaternionConnectionLift_imaginary
#print axioms SmoothPoincare.Master3.RealTime.quaternionConnectionLift_imaginary
#check SmoothPoincare.Master3.RealTime.quaternionConnectionLift_action
#print axioms SmoothPoincare.Master3.RealTime.quaternionConnectionLift_action
#check SmoothPoincare.Master3.RealTime.quaternionInfinitesimalAction_injective
#print axioms SmoothPoincare.Master3.RealTime.quaternionInfinitesimalAction_injective

/- SpinRotationDerivative -/
#check SmoothPoincare.Master3.RealTime.spinLeftLogDerivative
#print axioms SmoothPoincare.Master3.RealTime.spinLeftLogDerivative
#check SmoothPoincare.Master3.RealTime.spinRightLogDerivative
#print axioms SmoothPoincare.Master3.RealTime.spinRightLogDerivative
#check SmoothPoincare.Master3.RealTime.spinLogDerivatives_imaginary
#print axioms SmoothPoincare.Master3.RealTime.spinLogDerivatives_imaginary
#check SmoothPoincare.Master3.RealTime.mfderiv_spinAction
#print axioms SmoothPoincare.Master3.RealTime.mfderiv_spinAction
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_logDerivatives_imaginary
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_logDerivatives_imaginary
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.mfderiv_transition_spinAction
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.mfderiv_transition_spinAction

/- SpinGaugeAlgebra -/
#check SmoothPoincare.Master3.RealTime.quaternionConnectionLift_gauge
#print axioms SmoothPoincare.Master3.RealTime.quaternionConnectionLift_gauge

/- MarkedSpinConnection -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix_spinAction
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrix_spinAction
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrixDerivative_spinAction
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.rotationMatrixDerivative_spinAction
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaLift
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaLift
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaLift_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.leviCivitaLift_transition

/- NativeSpinConnectionLaw -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeSectionDivision
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeSectionDivision
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeSectionDivision_eq_inv
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeSectionDivision_eq_inv
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_nativeSectionDivision
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_nativeSectionDivision
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeDivisionLogDerivatives
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeDivisionLogDerivatives
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeDivisionLogDerivatives_eq_neg
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeDivisionLogDerivatives_eq_neg
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeLeviCivitaPotential
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeLeviCivitaPotential
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeLeviCivitaPotential_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.nativeLeviCivitaPotential_transition

/- MarkedHalfSpinCoordinates -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorValue
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorValue
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorValue_positive_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorValue_positive_transition
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorValue_negative_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorValue_negative_transition
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.mdifferentiableAt_spinorValue
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.mdifferentiableAt_spinorValue

/- MarkedSpinorDifferential -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorDifferential_positive_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorDifferential_positive_transition
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorDifferential_negative_transition
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorDifferential_negative_transition

/- AssociatedChartDerivative -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.spinorEvaluation_apply
#check SmoothPoincare.Master3.RealTime.associatedChartDerivative
#print axioms SmoothPoincare.Master3.RealTime.associatedChartDerivative
#check SmoothPoincare.Master3.RealTime.associatedChartDerivative_eval
#print axioms SmoothPoincare.Master3.RealTime.associatedChartDerivative_eval

/- SpinFormRegularity -/
#check SmoothPoincare.Master3.RealTime.contMDiff_openOneForm_postcomp
#print axioms SmoothPoincare.Master3.RealTime.contMDiff_openOneForm_postcomp

/- AssociatedDerivativeRegularity -/
#check SmoothPoincare.Master3.RealTime.associatedDerivative_contMDiff
#print axioms SmoothPoincare.Master3.RealTime.associatedDerivative_contMDiff

/- MetricHalfSpinConnection -/
#check SmoothPoincare.Master3.RealTime.HalfSpinSide
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.representation
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.representation
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.smoothRepresentation
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.smoothRepresentation
#check SmoothPoincare.Master3.RealTime.HalfSpinSide.component
#print axioms SmoothPoincare.Master3.RealTime.HalfSpinSide.component
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.halfSpinForm
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.halfSpinForm
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.halfSpinForm_apply
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.halfSpinForm_apply
#check SmoothPoincare.Master3.RealTime.metricHalfSpinConnection
#print axioms SmoothPoincare.Master3.RealTime.metricHalfSpinConnection
#check SmoothPoincare.Master3.RealTime.metricHalfSpinConnection_eval
#print axioms SmoothPoincare.Master3.RealTime.metricHalfSpinConnection_eval
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_halfSpinForm
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.contMDiff_halfSpinForm
#check SmoothPoincare.Master3.RealTime.metricHalfSpinConnection_smooth
#print axioms SmoothPoincare.Master3.RealTime.metricHalfSpinConnection_smooth
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.covariantDerivative
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.covariantDerivative
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.covariantDerivative_eval
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.covariantDerivative_eval
#check SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiff_covariantDerivative
#print axioms SmoothPoincare.Master3.NormalizedMetricSpinorPair.contMDiff_covariantDerivative

/- M2 inputs used by the public connection comparisons. -/
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_projection
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.transition_projection
#check SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalSection_sdiv
#print axioms SmoothPoincare.Master3.RealTime.MarkedMetricSection.principalSection_sdiv
#check SmoothPoincare.Master3.RealTime.gradedSpinClifford_intertwines_halfSpinAction
#print axioms SmoothPoincare.Master3.RealTime.gradedSpinClifford_intertwines_halfSpinAction
#check SmoothPoincare.Master3.normalizedMetricSpinorPair_fst_surjective
#print axioms SmoothPoincare.Master3.normalizedMetricSpinorPair_fst_surjective

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open DifferentialGeometry.Integral.Measure MeasureTheory
open SmoothPoincare SmoothPoincare.Master3 SmoothPoincare.Master3.RealTime
open scoped Manifold ContDiff Quaternion
noncomputable section
variable {M : ConnectedClosedOrientedManifold.{0} 4} (s : SpinLift M)
variable (g : SmoothRiemannianMetric (𝓡 4) M.Carrier)
local notation "F" => EuclideanSpace ℂ (Fin 2)

example :
    letI := metricSpinAssociatedTopology s g positiveComplexHalfSpinRepresentation
      contMDiff_positiveComplexHalfSpinRepresentation
    letI := metricSpinAssociatedFiberBundle s g positiveComplexHalfSpinRepresentation
      contMDiff_positiveComplexHalfSpinRepresentation
    CovariantDerivative (𝓡 4) F (metricSpinAssociatedFiber s g positiveComplexHalfSpinRepresentation) :=
  metricHalfSpinConnection s g .positive

example :
    letI := metricSpinAssociatedTopology s g negativeComplexHalfSpinRepresentation
      contMDiff_negativeComplexHalfSpinRepresentation
    letI := metricSpinAssociatedFiberBundle s g negativeComplexHalfSpinRepresentation
      contMDiff_negativeComplexHalfSpinRepresentation
    letI := metricSpinAssociatedVectorBundle s g negativeComplexHalfSpinRepresentation
      contMDiff_negativeComplexHalfSpinRepresentation
    CovariantDerivative.ContMDiffCovariantDerivative
      (show CovariantDerivative (𝓡 4) F (metricSpinAssociatedFiber s g negativeComplexHalfSpinRepresentation)
       from metricHalfSpinConnection s g .negative) ∞ :=
  metricHalfSpinConnection_smooth s g .negative

example {U : Opens M.Carrier} (a : MarkedMetricSection s g U)
    (σ : ∀ y, metricSpinAssociatedFiber s g negativeComplexHalfSpinRepresentation y)
    (x : U) (X : TangentSpace (𝓡 4) x.val) :
    letI := metricSpinAssociatedTopology s g negativeComplexHalfSpinRepresentation
      contMDiff_negativeComplexHalfSpinRepresentation
    letI := metricSpinAssociatedFiberBundle s g negativeComplexHalfSpinRepresentation
      contMDiff_negativeComplexHalfSpinRepresentation
    letI := metricSpinAssociatedVectorBundle s g negativeComplexHalfSpinRepresentation
      contMDiff_negativeComplexHalfSpinRepresentation
    MDifferentiableAt (𝓡 4) ((𝓡 4).prod 𝓘(ℝ,F))
      (fun y => (⟨y,σ y⟩ : TotalSpace F
        (metricSpinAssociatedFiber s g negativeComplexHalfSpinRepresentation))) x.val →
    a.spinorEvaluation x.val (metricHalfSpinConnection s g .negative σ x.val X) =
      mvfderiv (𝓡 4) (a.spinorValue σ) x.val X +
        (a.leviCivitaLift x X).2 * a.spinorValue σ x.val := by
  intro hσ
  exact (metricHalfSpinConnection_eval .negative a σ x X hσ).trans
    (congrArg (fun q : ℍ => mvfderiv (𝓡 4) (a.spinorValue σ) x.val X +
      q * a.spinorValue σ x.val) (a.halfSpinForm_apply .negative x X))

example (H : OrientedHomotopyFourSphere.{0}) (t : SpinLift H.toConnectedClosedOrientedManifold)
    (p : NormalizedMetricSpinorPair t) (x : H.Carrier) :
    TangentSpace (𝓡 4) x →L[ℝ] PositiveMetricHalfSpinFiber t p.1 x := p.covariantDerivative x

example (p : NormalizedMetricSpinorPair s) {U : Opens M.Carrier}
    (a : MarkedMetricSection s p.1.val U) (x : U) (X : TangentSpace (𝓡 4) x.val) :
    a.spinorEvaluation x.val (p.covariantDerivative x.val X) =
      mvfderiv (𝓡 4) (a.spinorValue p.2.val) x.val X +
        (a.leviCivitaLift x X).1 * a.spinorValue p.2.val x.val := by
  rw [p.covariantDerivative_eval a x X, a.halfSpinForm_apply .positive x X]
  rfl

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

example (p : NormalizedMetricSpinorPair s) :
    ∫ x, ‖p.2.val x‖ ^ 2 ∂(riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val) = 1 := p.2.property
