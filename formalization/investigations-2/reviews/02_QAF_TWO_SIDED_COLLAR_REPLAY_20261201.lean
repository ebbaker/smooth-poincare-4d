import SmoothPoincare.QAF.CollarMoserFilling

/-! Public type and axiom replay for Edward B. Baker III, 1 December 2026.
The cap, trace, inverse-time flow, full curvature and marked restrictions
are inspected on the R01–R09 edition in the pinned package.
-/
open Manifold SmoothPoincare.QAF SmoothPoincare.QAF.OrdinaryCut

-- CollarTraceAlgebra
#check orientedSquare_interpolation_of_trace_eq
#print axioms orientedSquare_interpolation_of_trace_eq

-- CollarBand
#check exists_closedRadialBand
#print axioms exists_closedRadialBand
#check collarInterpolation
#print axioms collarInterpolation
#check collarInterpolation_contDiffAt
#print axioms collarInterpolation_contDiffAt

-- CollarMatchingData
#check EqualCollarTrace
#print axioms EqualCollarTrace
#check exists_positiveCollar_of_trace_eq
#print axioms exists_positiveCollar_of_trace_eq
#check isOpen_freeChart
#print axioms isOpen_freeChart
#check exteriorCoordinateCurvature_positive
#print axioms exteriorCoordinateCurvature_positive
#check exists_positiveCollar_of_tangential_eq
#print axioms exists_positiveCollar_of_tangential_eq

-- CollarExterior
#check puncturedChartOpen
#print axioms puncturedChartOpen
#check chartExteriorMap
#print axioms chartExteriorMap
#check chartExteriorMap_smooth
#print axioms chartExteriorMap_smooth
#check mfderiv_chartExteriorMap
#print axioms mfderiv_chartExteriorMap
#check chartExteriorPrimitive
#print axioms chartExteriorPrimitive
#check chartExteriorPrimitive_apply
#print axioms chartExteriorPrimitive_apply
#check chartExteriorPrimitive_curvature
#print axioms chartExteriorPrimitive_curvature
#check wholeTrace_eq_coordinateTrace
#print axioms wholeTrace_eq_coordinateTrace

-- CollarRadialPrimitive
#check cartesianAnnulus
#print axioms cartesianAnnulus
#check isOpen_cartesianAnnulus
#print axioms isOpen_cartesianAnnulus
#check collarRadialPrimitive
#print axioms collarRadialPrimitive
#check contDiffOn_collarRadialPrimitive
#print axioms contDiffOn_collarRadialPrimitive
#check extDeriv_collarRadialPrimitive
#print axioms extDeriv_collarRadialPrimitive
#check collarRadialPrimitive_zero_on_cut
#print axioms collarRadialPrimitive_zero_on_cut
#check collarRadialPrimitive_apply
#print axioms collarRadialPrimitive_apply
#check collarRadialPrimitive_euler_zero
#print axioms collarRadialPrimitive_euler_zero
#check exists_collarRadialPrimitive
#print axioms exists_collarRadialPrimitive

-- CollarMoserFlow
#check contraction_isInvertible_of_positive
#print axioms contraction_isInvertible_of_positive
#check collarMoserVelocity
#print axioms collarMoserVelocity
#check collarMoserVelocity_contraction
#print axioms collarMoserVelocity_contraction
#check collarMoserVelocity_contDiffAt
#print axioms collarMoserVelocity_contDiffAt
#check exists_supportedCollarVelocity
#print axioms exists_supportedCollarVelocity

-- CollarFlowEstimate
#check exists_backwardCollarEstimate
#print axioms exists_backwardCollarEstimate
#check exists_trappedTerminalCollar
#print axioms exists_trappedTerminalCollar

-- CollarMoserPath
#check CollarMoserPath
#print axioms CollarMoserPath
#check nonempty_collarMoserPath
#print axioms nonempty_collarMoserPath

-- CollarCurvatureTransport
#check curvature_eq_pullback_timeDependentFlow
#print axioms curvature_eq_pullback_timeDependentFlow

-- CollarInverseCap
#check orientedSquare_compContinuousLinearMap
#print axioms orientedSquare_compContinuousLinearMap
#check collarInverseCap
#print axioms collarInverseCap
#check collarInverseCap_spec
#print axioms collarInverseCap_spec

-- CollarGauge
#check collarOpen
#print axioms collarOpen
#check collarOpen_mono
#print axioms collarOpen_mono
#check collarOpen_simplyConnected
#print axioms collarOpen_simplyConnected
#check exists_twoSidedCollarGauge
#print axioms exists_twoSidedCollarGauge
#check exists_twoSidedCollarGaugeReplacement
#print axioms exists_twoSidedCollarGaugeReplacement

-- CollarMoserFilling
#check exists_matchedCartesianCap_of_tangential_eq
#print axioms exists_matchedCartesianCap_of_tangential_eq
#check exists_positiveFilling_of_tangential_eq
#print axioms exists_positiveFilling_of_tangential_eq
#check nonempty_localBallReplacement_of_tangential_eq
#print axioms nonempty_localBallReplacement_of_tangential_eq

-- Cartesian cap assembly
#check cartesianCapBall
#print axioms cartesianCapBall
#check exists_localBallReplacement_of_cartesianCap
#print axioms exists_localBallReplacement_of_cartesianCap
#check DyadicCartesianCap.toLocalBallReplacement
#print axioms DyadicCartesianCap.toLocalBallReplacement

-- Shared inputs
#check continuous_orientedSquare
#print axioms continuous_orientedSquare
#check Diffeomorph.timeDependentFlow
#print axioms Diffeomorph.timeDependentFlow
#check Diffeomorph.isIntegralCurve_timeDependentFlow
#print axioms Diffeomorph.isIntegralCurve_timeDependentFlow
#check LocalBallReplacement.paste
#print axioms LocalBallReplacement.paste
#check fillFromDiskBound_of_localReplacement
#print axioms fillFromDiskBound_of_localReplacement

#print EqualCollarTrace
#print collarInterpolation
#print collarRadialPrimitive
#print collarMoserVelocity
#print CollarMoserPath
#print collarInverseCap
#print exists_matchedCartesianCap_of_tangential_eq
#print exists_positiveFilling_of_tangential_eq
