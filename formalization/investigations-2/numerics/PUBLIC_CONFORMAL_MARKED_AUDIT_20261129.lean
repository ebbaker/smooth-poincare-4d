import SmoothPoincare

-- Pinned public import. @ exposes implicit binders and typeclass assumptions.
set_option pp.maxSteps 1000000

-- ConformalFibreScale

#check @SmoothPoincare.MasterTwo.exteriorPower_bilinForm_smul
#print axioms SmoothPoincare.MasterTwo.exteriorPower_bilinForm_smul

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_dualMetric
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_dualMetric

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_volume
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_volume

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_unitVolume
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_unitVolume

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_exteriorMetric
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_exteriorMetric

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_wedgePairing
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_wedgePairing

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_star
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_star

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_negativeResidue
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_negativeResidue

-- ConformalHodgeContract

#check @SmoothPoincare.MasterTwo.conformalTopForm
#print axioms SmoothPoincare.MasterTwo.conformalTopForm

#check @SmoothPoincare.MasterTwo.conformalTopForm_apply
#print axioms SmoothPoincare.MasterTwo.conformalTopForm_apply

#check @SmoothPoincare.MasterTwo.riemannianCometric_conformal
#print axioms SmoothPoincare.MasterTwo.riemannianCometric_conformal

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_scale
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_scale

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_isUnit
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_isUnit

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_nonempty_iff
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_nonempty_iff

#check @SmoothPoincare.MasterTwo.PoleFibreScale.conformal_formStar
#print axioms SmoothPoincare.MasterTwo.PoleFibreScale.conformal_formStar

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_star
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_star

-- PositiveNormalPoleChart

#check @SmoothPoincare.MasterTwo.framedNormalPoleChart
#print axioms SmoothPoincare.MasterTwo.framedNormalPoleChart

#check @SmoothPoincare.MasterTwo.framedNormalPoleChart_apply
#print axioms SmoothPoincare.MasterTwo.framedNormalPoleChart_apply

#check @SmoothPoincare.MasterTwo.framedNormalPoleChart_symm_zero
#print axioms SmoothPoincare.MasterTwo.framedNormalPoleChart_symm_zero

#check @SmoothPoincare.MasterTwo.framedNormalPoleChart_symm_apply
#print axioms SmoothPoincare.MasterTwo.framedNormalPoleChart_symm_apply

#check @SmoothPoincare.MasterTwo.mfderiv_framedNormalPoleChart_symm_zero
#print axioms SmoothPoincare.MasterTwo.mfderiv_framedNormalPoleChart_symm_zero

#check @SmoothPoincare.MasterTwo.mfderiv_framedNormalPoleChart_self
#print axioms SmoothPoincare.MasterTwo.mfderiv_framedNormalPoleChart_self

#check @SmoothPoincare.MasterTwo.SmoothPoleChart.inverse_germ_of_germ_eq
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart.inverse_germ_of_germ_eq

#check @SmoothPoincare.MasterTwo.mfderiv_smoothPoleChart_symm_zero_of_normal_germ
#print axioms SmoothPoincare.MasterTwo.mfderiv_smoothPoleChart_symm_zero_of_normal_germ

#check @SmoothPoincare.MasterTwo.poleFrameBasis
#print axioms SmoothPoincare.MasterTwo.poleFrameBasis

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopOrientation
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopOrientation

#check @SmoothPoincare.MasterTwo.poleTopFrameValue
#print axioms SmoothPoincare.MasterTwo.poleTopFrameValue

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopOrientation_eq_iff
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopOrientation_eq_iff

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleVolume_pullback
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleVolume_pullback

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopFrameValue_sq
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopFrameValue_sq

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopFrameValue_eq_one_iff
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopFrameValue_eq_one_iff

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.framedNormalPoleChart_volume_pullback
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.framedNormalPoleChart_volume_pullback

-- PositivePoleFrame

#check @SmoothPoincare.MasterTwo.positivePoleFrame
#print axioms SmoothPoincare.MasterTwo.positivePoleFrame

#check @SmoothPoincare.MasterTwo.positivePoleFrame_orientation
#print axioms SmoothPoincare.MasterTwo.positivePoleFrame_orientation

#check @SmoothPoincare.MasterTwo.positivePoleFrame_inner
#print axioms SmoothPoincare.MasterTwo.positivePoleFrame_inner

#check @SmoothPoincare.MasterTwo.exists_positivePoleFrame
#print axioms SmoothPoincare.MasterTwo.exists_positivePoleFrame

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopFrameValue_positivePoleFrame_eq_one_iff
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.poleTopFrameValue_positivePoleFrame_eq_one_iff

-- MarkedPoleSpace

#check @SmoothPoincare.MasterTwo.poleOpen
#print axioms SmoothPoincare.MasterTwo.poleOpen

#check @SmoothPoincare.MasterTwo.poleFormComponents
#print axioms SmoothPoincare.MasterTwo.poleFormComponents

#check @SmoothPoincare.MasterTwo.HasQuarticPoleGrowth
#print axioms SmoothPoincare.MasterTwo.HasQuarticPoleGrowth

#check @SmoothPoincare.MasterTwo.poleSpace
#print axioms SmoothPoincare.MasterTwo.poleSpace

#check @SmoothPoincare.MasterTwo.mem_poleSpace
#print axioms SmoothPoincare.MasterTwo.mem_poleSpace

-- ConformalPoleSpace

#check @SmoothPoincare.MasterTwo.poleFormComponents_smul_frame
#print axioms SmoothPoincare.MasterTwo.poleFormComponents_smul_frame

#check @SmoothPoincare.MasterTwo.hasQuarticPoleGrowth_conformal_iff
#print axioms SmoothPoincare.MasterTwo.hasQuarticPoleGrowth_conformal_iff

#check @SmoothPoincare.MasterTwo.poleSpace_conformal
#print axioms SmoothPoincare.MasterTwo.poleSpace_conformal

#check @SmoothPoincare.MasterTwo.poleSpace_conformal_of_compatible
#print axioms SmoothPoincare.MasterTwo.poleSpace_conformal_of_compatible

-- PolePrincipalPart

#check @SmoothPoincare.MasterTwo.HasPolePrincipalPart
#print axioms SmoothPoincare.MasterTwo.HasPolePrincipalPart

#check @SmoothPoincare.MasterTwo.polePrincipalPart_changeChart
#print axioms SmoothPoincare.MasterTwo.polePrincipalPart_changeChart

-- PolePrincipalRemainder

#check @SmoothPoincare.MasterTwo.hasPolePrincipalPart_of_bigO
#print axioms SmoothPoincare.MasterTwo.hasPolePrincipalPart_of_bigO

#check @SmoothPoincare.MasterTwo.PoleRemainderBounds.zero_order
#print axioms SmoothPoincare.MasterTwo.PoleRemainderBounds.zero_order

#check @SmoothPoincare.MasterTwo.hasPolePrincipalPart_of_remainder
#print axioms SmoothPoincare.MasterTwo.hasPolePrincipalPart_of_remainder

#check @SmoothPoincare.MasterTwo.HasPolePrincipalPart.unique
#print axioms SmoothPoincare.MasterTwo.HasPolePrincipalPart.unique

-- MarkedConformalComparison

#check @SmoothPoincare.MasterTwo.conformalPoleFrame
#print axioms SmoothPoincare.MasterTwo.conformalPoleFrame

#check @SmoothPoincare.MasterTwo.conformalPoleFrame_apply
#print axioms SmoothPoincare.MasterTwo.conformalPoleFrame_apply

#check @SmoothPoincare.MasterTwo.conformalPoleFrame_symm_apply
#print axioms SmoothPoincare.MasterTwo.conformalPoleFrame_symm_apply

#check @SmoothPoincare.MasterTwo.conformalPoleFrame_orthonormal
#print axioms SmoothPoincare.MasterTwo.conformalPoleFrame_orthonormal

#check @SmoothPoincare.MasterTwo.conformalPoleFrame_orientation
#print axioms SmoothPoincare.MasterTwo.conformalPoleFrame_orientation

#check @SmoothPoincare.MasterTwo.conformalPoleFrame_volume
#print axioms SmoothPoincare.MasterTwo.conformalPoleFrame_volume

#check @SmoothPoincare.MasterTwo.conformalNormalTransition
#print axioms SmoothPoincare.MasterTwo.conformalNormalTransition

#check @SmoothPoincare.MasterTwo.fderiv_conformalNormalTransition
#print axioms SmoothPoincare.MasterTwo.fderiv_conformalNormalTransition

#check @SmoothPoincare.MasterTwo.SmoothPoleChart.formCoordinates
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart.formCoordinates

#check @SmoothPoincare.MasterTwo.SmoothPoleChart.formCoordinates_transition
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart.formCoordinates_transition

#check @SmoothPoincare.MasterTwo.SmoothPoleChart.HasMarkedPrincipalPart
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart.HasMarkedPrincipalPart

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.markedPrincipalPart_conformal
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.markedPrincipalPart_conformal

#check @SmoothPoincare.MasterTwo.SmoothPoleChart.hasMarkedPrincipalPart_congr
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart.hasMarkedPrincipalPart_congr

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.markedPrincipalPart_conformal_of_germs
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.markedPrincipalPart_conformal_of_germs

-- MarkedShellTransport

#check @SmoothPoincare.MasterTwo.markedShellSurface_transport
#print axioms SmoothPoincare.MasterTwo.markedShellSurface_transport

#check @SmoothPoincare.MasterTwo.markedShellSurface_boundary_value
#print axioms SmoothPoincare.MasterTwo.markedShellSurface_boundary_value

#check @SmoothPoincare.MasterTwo.standardBallRadialShell
#print axioms SmoothPoincare.MasterTwo.standardBallRadialShell

#check @SmoothPoincare.MasterTwo.standardBallShellParameters
#print axioms SmoothPoincare.MasterTwo.standardBallShellParameters

#check @SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph
#print axioms SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph

#check @SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph_val
#print axioms SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph_val

#check @SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph_symm_parameter
#print axioms SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph_symm_parameter

#check @SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph_symm_direction
#print axioms SmoothPoincare.MasterTwo.standardBallShellPolarDiffeomorph_symm_direction

#check @SmoothPoincare.MasterTwo.standardBallSurface_transport_of_radialClearance
#print axioms SmoothPoincare.MasterTwo.standardBallSurface_transport_of_radialClearance

-- OrientedHodgeVolume

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation_at_pole
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation_at_pole

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation_eq_iff_of_frame
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation_eq_iff_of_frame

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation_eq_iff
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.volumeOrientation_eq_iff

#check @SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_volumeOrientation
#print axioms SmoothPoincare.MasterTwo.RiemannianHodgeContract.conformal_volumeOrientation
