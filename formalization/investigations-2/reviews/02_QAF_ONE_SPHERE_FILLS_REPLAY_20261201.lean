import SmoothPoincare.QAF.HopfBallFilling
import SmoothPoincare.QAF.HopfReebTest
import SmoothPoincare.QAF.TangentialPinchFilling

/-! Type and axiom replay for Edward B. Baker III, 1 December 2026.
R01–R09 positive chart, preliminary caps, and same-exterior marked fillings.
-/
open SmoothPoincare.QAF SmoothPoincare.QAF.OrdinaryCut

-- HopfSphere
#check hopfSigma
#print axioms hopfSigma
#check orientedSquare_hopfSigma
#print axioms orientedSquare_hopfSigma
#check hopfSigma_apply
#print axioms hopfSigma_apply
#check hopfAlpha
#print axioms hopfAlpha
#check hopfProfile
#print axioms hopfProfile
#check hopfAlpha_curvature
#print axioms hopfAlpha_curvature
#check eulerPrimitive_sphere_scale
#print axioms eulerPrimitive_sphere_scale

-- HopfFrame
#check hopfFrame
#print axioms hopfFrame
#check hopfFrame_orthonormal
#print axioms hopfFrame_orthonormal
#check hopfInclusionD
#print axioms hopfInclusionD
#check hopfAngular
#print axioms hopfAngular
#check hopfInclusionD_angular
#print axioms hopfInclusionD_angular
#check hopfAngularBasis
#print axioms hopfAngularBasis
#check hopfAngularBasis_apply
#print axioms hopfAngularBasis_apply
#check hopfSigma_frame
#print axioms hopfSigma_frame
#check hopfAlpha_angular
#print axioms hopfAlpha_angular
#check hopfAlpha_curvature_angular
#print axioms hopfAlpha_curvature_angular

-- HopfRayScale
#check exists_hopfRayScale_with_outer_plateau
#print axioms exists_hopfRayScale_with_outer_plateau
#check exists_hopfRayScale
#print axioms exists_hopfRayScale

-- HopfRayDensity
#check hopfRayMap
#print axioms hopfRayMap
#check hopfRayCap
#print axioms hopfRayCap
#check contDiff_hopfRayMap
#print axioms contDiff_hopfRayMap
#check contDiff_hopfRayCap
#print axioms contDiff_hopfRayCap
#check fderiv_hopfRayMap
#print axioms fderiv_hopfRayMap
#check hopfRayCap_eq_pullback
#print axioms hopfRayCap_eq_pullback
#check extDeriv_hopfRayCap
#print axioms extDeriv_hopfRayCap
#check det_fderiv_hopfRayMap
#print axioms det_fderiv_hopfRayMap
#check orientedSquare_hopfRayCap
#print axioms orientedSquare_hopfRayCap

-- HopfRayEmbedding
#check hasDerivAt_hopfRayRadius
#print axioms hasDerivAt_hopfRayRadius
#check isOpenEmbedding_hopfRayMap
#print axioms isOpenEmbedding_hopfRayMap

-- SingleSphereFilling
#check singleSphereChart
#print axioms singleSphereChart
#check singleSphereChart_smooth
#print axioms singleSphereChart_smooth
#check singleSpherePrimitive
#print axioms singleSpherePrimitive
#check singleSphereTrace
#print axioms singleSphereTrace
#check singleSphereTrace_apply
#print axioms singleSphereTrace_apply
#check singleSphereTrace_eq_wholeTrace
#print axioms singleSphereTrace_eq_wholeTrace
#check HasEulerGermFilling
#print axioms HasEulerGermFilling
#check hasEulerGermFilling_of_preliminary
#print axioms hasEulerGermFilling_of_preliminary

-- HopfBallFilling
#check hopfRayCap_trace
#print axioms hopfRayCap_trace
#check exists_preliminaryHopfRayCap
#print axioms exists_preliminaryHopfRayCap
#check exists_positiveFilling_of_exactHopfTrace
#print axioms exists_positiveFilling_of_exactHopfTrace
#check exists_positiveFilling_of_hopfReebTest
#print axioms exists_positiveFilling_of_hopfReebTest

-- HopfReebTest
#check hopfProfile_exteriorDerivative_apply
#print axioms hopfProfile_exteriorDerivative_apply
#check hopfFrame_cartesian_det
#print axioms hopfFrame_cartesian_det
#check hopfAlpha_wedge_angular
#print axioms hopfAlpha_wedge_angular
#check hopfTraceQuotient
#print axioms hopfTraceQuotient
#check hopfTraceQuotient_eq_horizontal
#print axioms hopfTraceQuotient_eq_horizontal
#check hopfAlpha_wedge_curvature_angular
#print axioms hopfAlpha_wedge_curvature_angular
#check contMDiff_hopfTraceQuotient
#print axioms contMDiff_hopfTraceQuotient
#check hopfReeb
#print axioms hopfReeb
#check hopfProfile_curvature_iff
#print axioms hopfProfile_curvature_iff
#check exists_positive_hopfProfile_iff
#print axioms exists_positive_hopfProfile_iff

-- PinchErrorPrimitive
#check pinchError
#print axioms pinchError
#check pinchError_closed
#print axioms pinchError_closed
#check pinchError_bound_of_comass
#print axioms pinchError_bound_of_comass
#check exists_pinchErrorPrimitive
#print axioms exists_pinchErrorPrimitive
#check pinchError_bound_of_wholeTracePinch
#print axioms pinchError_bound_of_wholeTracePinch

-- PinchRamp
#check pinchRamp
#print axioms pinchRamp
#check pinchRamp_contDiff
#print axioms pinchRamp_contDiff
#check pinchRamp_inner
#print axioms pinchRamp_inner
#check pinchRamp_outer
#print axioms pinchRamp_outer
#check pinchRamp_range
#print axioms pinchRamp_range
#check pinchRamp_deriv
#print axioms pinchRamp_deriv

-- PinchRadialCap
#check pinchEulerTrace
#print axioms pinchEulerTrace
#check pinchEulerTrace_curvature
#print axioms pinchEulerTrace_curvature
#check pinchPuncturedPrimitive
#print axioms pinchPuncturedPrimitive
#check pinchPuncturedPrimitive_smooth
#print axioms pinchPuncturedPrimitive_smooth
#check pinchPuncturedPrimitive_curvature
#print axioms pinchPuncturedPrimitive_curvature
#check pinchPuncturedPrimitive_outer_trace
#print axioms pinchPuncturedPrimitive_outer_trace
#check pinchPuncturedPrimitive_curvature_mixed
#print axioms pinchPuncturedPrimitive_curvature_mixed
#check pinchPuncturedPrimitive_curvature_angular
#print axioms pinchPuncturedPrimitive_curvature_angular
#check pinchRadialCapCoefficients
#print axioms pinchRadialCapCoefficients
#check pinchRadialCapCoefficients_eq_punctured
#print axioms pinchRadialCapCoefficients_eq_punctured
#check pinchRadialCapCoefficients_center
#print axioms pinchRadialCapCoefficients_center
#check pinchRadialCapCoefficients_smooth
#print axioms pinchRadialCapCoefficients_smooth
#check pinchRadialCap
#print axioms pinchRadialCap
#check pinchRadialCap_center
#print axioms pinchRadialCap_center
#check pinchRadialCap_primitive_trace
#print axioms pinchRadialCap_primitive_trace
#check pinchRadialCap_curvature_coefficients
#print axioms pinchRadialCap_curvature_coefficients
#check pinchRadialCap_curvature_eq_punctured
#print axioms pinchRadialCap_curvature_eq_punctured
#check pinchRadialCap_curvature_center
#print axioms pinchRadialCap_curvature_center
#check pinchRadialCap_curvature_mixed
#print axioms pinchRadialCap_curvature_mixed
#check pinchRadialCap_curvature_angular
#print axioms pinchRadialCap_curvature_angular
#check pinchRadialCap_curvature_trace
#print axioms pinchRadialCap_curvature_trace

-- HopfContactBounds
#check hopfContactCoefficient
#print axioms hopfContactCoefficient
#check abs_hopfContactCoefficient_le
#print axioms abs_hopfContactCoefficient_le
#check hopfContactBounds
#print axioms hopfContactBounds

-- HopfFrameDensity
#check orientedSquare_hopfFrame
#print axioms orientedSquare_hopfFrame

-- PinchCapDensity
#check pinchEulerTrace_hopf
#print axioms pinchEulerTrace_hopf
#check pinchRadialCap_density
#print axioms pinchRadialCap_density
#check pinchRadialCap_density_gt
#print axioms pinchRadialCap_density_gt

-- TangentialPinchFilling
#check exists_preliminaryPinchCap
#print axioms exists_preliminaryPinchCap
#check exists_positiveFilling_of_tangentialPinch
#print axioms exists_positiveFilling_of_tangentialPinch
#check hasEulerGermFilling_of_wholeTracePinch
#print axioms hasEulerGermFilling_of_wholeTracePinch
#check hasEulerGermFilling_of_diskBound
#print axioms hasEulerGermFilling_of_diskBound

#check orientedSquare_eq_coordinates
#print axioms orientedSquare_eq_coordinates

#print HasEulerGermFilling
#print exists_positive_hopfProfile_iff
#print exists_positiveFilling_of_hopfReebTest
#print hopfProfile_curvature_iff
#print hopfRayCap_trace
#print exists_preliminaryHopfRayCap
#print exists_positiveFilling_of_exactHopfTrace
#print hopfContactBounds
#print pinchRadialCap_density_gt
#print exists_preliminaryPinchCap
#print exists_positiveFilling_of_tangentialPinch
#print hasEulerGermFilling_of_diskBound
