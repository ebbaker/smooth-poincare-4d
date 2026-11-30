import SmoothPoincare

-- Display implicit parameters and typeclass assumptions from the public root.
set_option pp.maxSteps 1000000

-- WeightedPoleOperator

#check @SmoothPoincare.MasterTwo.poleEndMetric
#print axioms SmoothPoincare.MasterTwo.poleEndMetric

#check @SmoothPoincare.MasterTwo.polePotentialSharp
#print axioms SmoothPoincare.MasterTwo.polePotentialSharp

#check @SmoothPoincare.MasterTwo.poleGaugeCodifferential
#print axioms SmoothPoincare.MasterTwo.poleGaugeCodifferential

#check @SmoothPoincare.MasterTwo.PoleFibreScale.normalizedNegativePart
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.normalizedNegativePart

#check @SmoothPoincare.MasterTwo.poleGaugeOperator
#print axioms SmoothPoincare.MasterTwo.poleGaugeOperator

#check @SmoothPoincare.MasterTwo.poleGaugeOperator_snd_conformal
#print axioms SmoothPoincare.MasterTwo.poleGaugeOperator_snd_conformal

#check @SmoothPoincare.MasterTwo.poleGaugeOperator_snd_negative
#print axioms SmoothPoincare.MasterTwo.poleGaugeOperator_snd_negative

#check @SmoothPoincare.MasterTwo.poleGaugeOperator_eq_zero_iff
#print axioms SmoothPoincare.MasterTwo.poleGaugeOperator_eq_zero_iff

-- WeightedPunctureDomains

#check @SmoothPoincare.MasterTwo.MarkedEndRadius
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.logFactor
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.logFactor

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.smooth_logFactor
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.smooth_logFactor

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.metric_inner
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.metric_inner

#check @SmoothPoincare.MasterTwo.HasFinitePoleGaugeSobolevNorm
#print axioms SmoothPoincare.MasterTwo.HasFinitePoleGaugeSobolevNorm

#check @SmoothPoincare.MasterTwo.IsPoleGaugeWeakAdjointNull
#print axioms SmoothPoincare.MasterTwo.IsPoleGaugeWeakAdjointNull

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.mk
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.mk

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.radius
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.radius

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.positive
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.positive

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.smooth
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.smooth

#check @SmoothPoincare.MasterTwo.MarkedEndRadius.at_pole
#print axioms SmoothPoincare.MasterTwo.MarkedEndRadius.at_pole

-- MarkedEndRadius

#check @SmoothPoincare.MasterTwo.SmoothPoleChart.exists_markedEndRadius
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart.exists_markedEndRadius

-- WeightedFlatSymbol

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol

#check @SmoothPoincare.MasterTwo.flatWeightedNormSq
#print axioms SmoothPoincare.MasterTwo.flatWeightedNormSq

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol_mulVec
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol_mulVec

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol_transpose_mul
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol_transpose_mul

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol_mul_transpose
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol_mul_transpose

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol_isUnit
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol_isUnit

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol_det_ne_zero
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol_det_ne_zero

#check @SmoothPoincare.MasterTwo.flatWeightedD0
#print axioms SmoothPoincare.MasterTwo.flatWeightedD0

#check @SmoothPoincare.MasterTwo.flatWeightedD0_apply
#print axioms SmoothPoincare.MasterTwo.flatWeightedD0_apply

-- WeightedFlatProjection

#check @SmoothPoincare.MasterTwo.flatCoordinateTopWedge
#print axioms SmoothPoincare.MasterTwo.flatCoordinateTopWedge

#check @SmoothPoincare.MasterTwo.flatCoordinateStar
#print axioms SmoothPoincare.MasterTwo.flatCoordinateStar

#check @SmoothPoincare.MasterTwo.flatCoordinateStar_wedge
#print axioms SmoothPoincare.MasterTwo.flatCoordinateStar_wedge

#check @SmoothPoincare.MasterTwo.flatCoordinateStar_star
#print axioms SmoothPoincare.MasterTwo.flatCoordinateStar_star

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection_positive
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection_positive

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection_of_positive
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection_of_positive

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection_of_negative
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveProjection_of_negative

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis_positive
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis_positive

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis_orthonormal
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis_orthonormal

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis_spans
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveBasis_spans

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveComponents
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveComponents

#check @SmoothPoincare.MasterTwo.flatCoordinatePositiveComponents_project
#print axioms SmoothPoincare.MasterTwo.flatCoordinatePositiveComponents_project

#check @SmoothPoincare.MasterTwo.flatCoordinateWedgeCoefficients
#print axioms SmoothPoincare.MasterTwo.flatCoordinateWedgeCoefficients

#check @SmoothPoincare.MasterTwo.flatCoordinateCovector
#print axioms SmoothPoincare.MasterTwo.flatCoordinateCovector

#check @SmoothPoincare.MasterTwo.flatCoordinateExteriorTensor
#print axioms SmoothPoincare.MasterTwo.flatCoordinateExteriorTensor

#check @SmoothPoincare.MasterTwo.flatCoordinateTopWedge_eq_exterior
#print axioms SmoothPoincare.MasterTwo.flatCoordinateTopWedge_eq_exterior

#check @SmoothPoincare.MasterTwo.flatCoordinateFormCoefficients
#print axioms SmoothPoincare.MasterTwo.flatCoordinateFormCoefficients

#check @SmoothPoincare.MasterTwo.flatCoordinateFormCoefficients_wedge
#print axioms SmoothPoincare.MasterTwo.flatCoordinateFormCoefficients_wedge

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol_chiralSlots
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol_chiralSlots

#check @SmoothPoincare.MasterTwo.flatWeightedSymbol_chiralSlots_of_negative
#print axioms SmoothPoincare.MasterTwo.flatWeightedSymbol_chiralSlots_of_negative

-- WeightedFlatLaplacian

#check @SmoothPoincare.MasterTwo.flatWeightedD0Adjoint
#print axioms SmoothPoincare.MasterTwo.flatWeightedD0Adjoint

#check @SmoothPoincare.MasterTwo.flatWeightedLaplacian
#print axioms SmoothPoincare.MasterTwo.flatWeightedLaplacian

#check @SmoothPoincare.MasterTwo.flatWeightedLaplacian_eq_neg_laplacian
#print axioms SmoothPoincare.MasterTwo.flatWeightedLaplacian_eq_neg_laplacian

#check @SmoothPoincare.MasterTwo.flatWeightedD0Adjoint_D0
#print axioms SmoothPoincare.MasterTwo.flatWeightedD0Adjoint_D0

#check @SmoothPoincare.MasterTwo.flatWeightedD0_D0Adjoint
#print axioms SmoothPoincare.MasterTwo.flatWeightedD0_D0Adjoint

#check @SmoothPoincare.MasterTwo.flatWeightedLaplacian_eq_zero_of_D0_eventuallyEq_zero
#print axioms SmoothPoincare.MasterTwo.flatWeightedLaplacian_eq_zero_of_D0_eventuallyEq_zero

#check @SmoothPoincare.MasterTwo.flatWeightedHarmonicAt_of_D0_eventuallyEq_zero
#print axioms SmoothPoincare.MasterTwo.flatWeightedHarmonicAt_of_D0_eventuallyEq_zero

#check @SmoothPoincare.MasterTwo.flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero
#print axioms SmoothPoincare.MasterTwo.flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero

-- WeightedIndicialModes

#check @SmoothPoincare.MasterTwo.flatWeightedD0_const
#print axioms SmoothPoincare.MasterTwo.flatWeightedD0_const

#check @SmoothPoincare.MasterTwo.flatMinusTwoProfile
#print axioms SmoothPoincare.MasterTwo.flatMinusTwoProfile

#check @SmoothPoincare.MasterTwo.flatMinusTwoProfile_kernel_iff
#print axioms SmoothPoincare.MasterTwo.flatMinusTwoProfile_kernel_iff

#check @SmoothPoincare.MasterTwo.flatMinusThreeMode
#print axioms SmoothPoincare.MasterTwo.flatMinusThreeMode

#check @SmoothPoincare.MasterTwo.flatWeightedD0_minusThree
#print axioms SmoothPoincare.MasterTwo.flatWeightedD0_minusThree

#check @SmoothPoincare.MasterTwo.flatMinusThreeMode_homogeneous
#print axioms SmoothPoincare.MasterTwo.flatMinusThreeMode_homogeneous

#check @SmoothPoincare.MasterTwo.flatMinusThreeMode_nonzero
#print axioms SmoothPoincare.MasterTwo.flatMinusThreeMode_nonzero

#check @SmoothPoincare.MasterTwo.flatScalarIndicial_openStrip
#print axioms SmoothPoincare.MasterTwo.flatScalarIndicial_openStrip

-- WeightedIndicialStrip

#check @SmoothPoincare.MasterTwo.FlatScalarHomogeneous
#print axioms SmoothPoincare.MasterTwo.FlatScalarHomogeneous

#check @SmoothPoincare.MasterTwo.FlatScalarSphericalResolution
#print axioms SmoothPoincare.MasterTwo.FlatScalarSphericalResolution

#check @SmoothPoincare.MasterTwo.flatIndicial_openStrip_of_scalarResolution
#print axioms SmoothPoincare.MasterTwo.flatIndicial_openStrip_of_scalarResolution

-- WeightedEndDomains

#check @SmoothPoincare.MasterTwo.physicalEndMeasure
#print axioms SmoothPoincare.MasterTwo.physicalEndMeasure

#check @SmoothPoincare.MasterTwo.cylindricalEndDensity
#print axioms SmoothPoincare.MasterTwo.cylindricalEndDensity

#check @SmoothPoincare.MasterTwo.cylindricalEndMeasure
#print axioms SmoothPoincare.MasterTwo.cylindricalEndMeasure

#check @SmoothPoincare.MasterTwo.weightedEndCoefficient
#print axioms SmoothPoincare.MasterTwo.weightedEndCoefficient

#check @SmoothPoincare.MasterTwo.WeightedEndL2
#print axioms SmoothPoincare.MasterTwo.WeightedEndL2

#check @SmoothPoincare.MasterTwo.weightedEndL2_radius_smul_iff
#print axioms SmoothPoincare.MasterTwo.weightedEndL2_radius_smul_iff

#check @SmoothPoincare.MasterTwo.endAdjointWeight
#print axioms SmoothPoincare.MasterTwo.endAdjointWeight

#check @SmoothPoincare.MasterTwo.endAdjointWeight_involutive
#print axioms SmoothPoincare.MasterTwo.endAdjointWeight_involutive

#check @SmoothPoincare.MasterTwo.endAdjointWeight_eq_self_iff
#print axioms SmoothPoincare.MasterTwo.endAdjointWeight_eq_self_iff

#check @SmoothPoincare.MasterTwo.endAdjointWeight_mem_Ioo_iff
#print axioms SmoothPoincare.MasterTwo.endAdjointWeight_mem_Ioo_iff

#check @SmoothPoincare.MasterTwo.endTargetWeight_mem_Ioo_iff
#print axioms SmoothPoincare.MasterTwo.endTargetWeight_mem_Ioo_iff

#check @SmoothPoincare.MasterTwo.endAdjointWeight_density_product
#print axioms SmoothPoincare.MasterTwo.endAdjointWeight_density_product

#check @SmoothPoincare.MasterTwo.weightedEnd_integrable_physical_inner
#print axioms SmoothPoincare.MasterTwo.weightedEnd_integrable_physical_inner

#check @SmoothPoincare.MasterTwo.weightedEnd_physical_inner_eq
#print axioms SmoothPoincare.MasterTwo.weightedEnd_physical_inner_eq

#check @SmoothPoincare.MasterTwo.weightedEnd_abs_physical_inner_le
#print axioms SmoothPoincare.MasterTwo.weightedEnd_abs_physical_inner_le

#check @SmoothPoincare.MasterTwo.cylindricalHomogeneous_memLp_iff
#print axioms SmoothPoincare.MasterTwo.cylindricalHomogeneous_memLp_iff

-- WeightedEndDual

#check @SmoothPoincare.MasterTwo.weightedEndToLp
#print axioms SmoothPoincare.MasterTwo.weightedEndToLp

#check @SmoothPoincare.MasterTwo.weightedEndToLp_coe_ae
#print axioms SmoothPoincare.MasterTwo.weightedEndToLp_coe_ae

#check @SmoothPoincare.MasterTwo.weightedEndDeweight
#print axioms SmoothPoincare.MasterTwo.weightedEndDeweight

#check @SmoothPoincare.MasterTwo.weightedEndL2_deweight
#print axioms SmoothPoincare.MasterTwo.weightedEndL2_deweight

#check @SmoothPoincare.MasterTwo.weightedEndToLp_deweight
#print axioms SmoothPoincare.MasterTwo.weightedEndToLp_deweight

#check @SmoothPoincare.MasterTwo.weightedEndToLp_eq_iff
#print axioms SmoothPoincare.MasterTwo.weightedEndToLp_eq_iff

#check @SmoothPoincare.MasterTwo.weightedEndDualFunctional
#print axioms SmoothPoincare.MasterTwo.weightedEndDualFunctional

#check @SmoothPoincare.MasterTwo.weightedEndDualFunctional_apply
#print axioms SmoothPoincare.MasterTwo.weightedEndDualFunctional_apply

#check @SmoothPoincare.MasterTwo.norm_weightedEndDualFunctional
#print axioms SmoothPoincare.MasterTwo.norm_weightedEndDualFunctional

#check @SmoothPoincare.MasterTwo.weightedEndDualFunctional_surjective
#print axioms SmoothPoincare.MasterTwo.weightedEndDualFunctional_surjective

#check @SmoothPoincare.MasterTwo.weightedEndDualFunctional_eq_iff
#print axioms SmoothPoincare.MasterTwo.weightedEndDualFunctional_eq_iff

#check @SmoothPoincare.MasterTwo.exists_weightedEndDualPairing
#print axioms SmoothPoincare.MasterTwo.exists_weightedEndDualPairing

-- WeightedFlatRemovability

#check @SmoothPoincare.MasterTwo.flatCutoffAnnulus
#print axioms SmoothPoincare.MasterTwo.flatCutoffAnnulus

#check @SmoothPoincare.MasterTwo.measurableSet_flatCutoffAnnulus
#print axioms SmoothPoincare.MasterTwo.measurableSet_flatCutoffAnnulus

#check @SmoothPoincare.MasterTwo.volume_real_closedBall_poleModel
#print axioms SmoothPoincare.MasterTwo.volume_real_closedBall_poleModel

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds

#check @SmoothPoincare.MasterTwo.flatCutoffErrorMass
#print axioms SmoothPoincare.MasterTwo.flatCutoffErrorMass

#check @SmoothPoincare.MasterTwo.flatCutoffErrorMass_le
#print axioms SmoothPoincare.MasterTwo.flatCutoffErrorMass_le

#check @SmoothPoincare.MasterTwo.flatCutoffErrorMass_isBigO
#print axioms SmoothPoincare.MasterTwo.flatCutoffErrorMass_isBigO

#check @SmoothPoincare.MasterTwo.flatCutoffErrorMass_tendsto_zero
#print axioms SmoothPoincare.MasterTwo.flatCutoffErrorMass_tendsto_zero

#check @SmoothPoincare.MasterTwo.flatCutoff_weak_test
#print axioms SmoothPoincare.MasterTwo.flatCutoff_weak_test

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.mk
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.mk

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.C_nonneg
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.C_nonneg

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.K_nonneg
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.K_nonneg

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.radius_pos
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.radius_pos

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.growth
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.growth

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.measurable_error
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.measurable_error

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.derivative_bound
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.derivative_bound

#check @SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.error_bound
#print axioms SmoothPoincare.MasterTwo.FlatCutoffErrorBounds.error_bound

-- WeightedFredholmCriterion

#check @SmoothPoincare.MasterTwo.weightedInverse_of_fredholm_and_weakNull
#print axioms SmoothPoincare.MasterTwo.weightedInverse_of_fredholm_and_weakNull

-- MarkedShellStraightening

#check @SmoothPoincare.MasterTwo.dimH_range_contMDiff_euclidean
#print axioms SmoothPoincare.MasterTwo.dimH_range_contMDiff_euclidean

#check @SmoothPoincare.MasterTwo.standardBall_exists_missed_point
#print axioms SmoothPoincare.MasterTwo.standardBall_exists_missed_point

#check @SmoothPoincare.MasterTwo.exists_centeringDiffeomorph
#print axioms SmoothPoincare.MasterTwo.exists_centeringDiffeomorph

#check @SmoothPoincare.MasterTwo.standardBallSurface_exists_radialClearance
#print axioms SmoothPoincare.MasterTwo.standardBallSurface_exists_radialClearance

#check @SmoothPoincare.MasterTwo.standardBallSurface_transport
#print axioms SmoothPoincare.MasterTwo.standardBallSurface_transport

#check @SmoothPoincare.MasterTwo.standardBallSurface_transport_of_collarRestriction
#print axioms SmoothPoincare.MasterTwo.standardBallSurface_transport_of_collarRestriction
