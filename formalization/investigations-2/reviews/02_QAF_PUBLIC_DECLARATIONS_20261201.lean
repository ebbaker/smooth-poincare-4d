import SmoothPoincare

/-! QAF-F public type and axiom inventory for Edward B. Baker III,
1 December 2026. OpenAI Codex, configured gpt-6.2-astra/ultra.
R01–R09 manuscript and package inputs recorded in 02_QAF_MARKED_SHELL_20261201.md.
The two companion replay files apply the results on their geometric inputs.
-/
set_option pp.universes false
#check SmoothPoincare.QAF.CollarReplacement
#print axioms SmoothPoincare.QAF.CollarReplacement
#check SmoothPoincare.QAF.existsMarkedFilling_of_collarReplacement
#print axioms SmoothPoincare.QAF.existsMarkedFilling_of_collarReplacement
#check SmoothPoincare.QAF.OutsideCut
#print axioms SmoothPoincare.QAF.OutsideCut
#check SmoothPoincare.QAF.LocalBallReplacement
#print axioms SmoothPoincare.QAF.LocalBallReplacement
#check SmoothPoincare.QAF.LocalBallReplacement.paste
#print axioms SmoothPoincare.QAF.LocalBallReplacement.paste
#check SmoothPoincare.QAF.markedFilling_iff_qualifyingShell_of_localReplacement
#print axioms SmoothPoincare.QAF.markedFilling_iff_qualifyingShell_of_localReplacement
#check SmoothPoincare.QAF.fillFromDiskBound_of_localReplacement
#print axioms SmoothPoincare.QAF.fillFromDiskBound_of_localReplacement
#check SmoothPoincare.QAF.curvature_pullback_gauge
#print axioms SmoothPoincare.QAF.curvature_pullback_gauge
#check SmoothPoincare.QAF.cutoffPrimitive
#print axioms SmoothPoincare.QAF.cutoffPrimitive
#check SmoothPoincare.QAF.cutoffCurvature
#print axioms SmoothPoincare.QAF.cutoffCurvature
#check SmoothPoincare.QAF.cutoffPrimitive_apply_of_zero
#print axioms SmoothPoincare.QAF.cutoffPrimitive_apply_of_zero
#check SmoothPoincare.QAF.cutoffPrimitive_apply_of_one
#print axioms SmoothPoincare.QAF.cutoffPrimitive_apply_of_one
#check SmoothPoincare.QAF.PositiveChart
#print axioms SmoothPoincare.QAF.PositiveChart
#check SmoothPoincare.QAF.MarkedEnd
#print axioms SmoothPoincare.QAF.MarkedEnd
#check SmoothPoincare.QAF.MarkedEnd.neighborhood
#print axioms SmoothPoincare.QAF.MarkedEnd.neighborhood
#check SmoothPoincare.QAF.MarkedEnd.heldTail
#print axioms SmoothPoincare.QAF.MarkedEnd.heldTail
#check SmoothPoincare.QAF.MarkedEnd.inverted_tail_cuts
#print axioms SmoothPoincare.QAF.MarkedEnd.inverted_tail_cuts
#check SmoothPoincare.QAF.MarkedEnd.heldTail_subset
#print axioms SmoothPoincare.QAF.MarkedEnd.heldTail_subset
#check SmoothPoincare.QAF.MarkedEnd.invertedCoord
#print axioms SmoothPoincare.QAF.MarkedEnd.invertedCoord
#check SmoothPoincare.QAF.MarkedEnd.invertedCoord_smooth
#print axioms SmoothPoincare.QAF.MarkedEnd.invertedCoord_smooth
#check SmoothPoincare.QAF.MarkedEnd.endPrimitive
#print axioms SmoothPoincare.QAF.MarkedEnd.endPrimitive
#check SmoothPoincare.QAF.MarkedEnd.endPrimitive_curvature
#print axioms SmoothPoincare.QAF.MarkedEnd.endPrimitive_curvature
#check SmoothPoincare.QAF.twicePunctured
#print axioms SmoothPoincare.QAF.twicePunctured
#check SmoothPoincare.QAF.OrdinaryCut
#print axioms SmoothPoincare.QAF.OrdinaryCut
#check SmoothPoincare.QAF.OrdinaryCut.end_le
#print axioms SmoothPoincare.QAF.OrdinaryCut.end_le
#check SmoothPoincare.QAF.MarkedPrimitive
#print axioms SmoothPoincare.QAF.MarkedPrimitive
#check SmoothPoincare.QAF.curvature_restrict
#print axioms SmoothPoincare.QAF.curvature_restrict
#check SmoothPoincare.QAF.restrict_agreement_on
#print axioms SmoothPoincare.QAF.restrict_agreement_on
#check SmoothPoincare.QAF.restrictMarkedFilling
#print axioms SmoothPoincare.QAF.restrictMarkedFilling
#check SmoothPoincare.QAF.restrictMarkedFilling_curvature
#print axioms SmoothPoincare.QAF.restrictMarkedFilling_curvature
#check SmoothPoincare.QAF.rawBeta_toLp_eq_nativeNorthRawBeta
#print axioms SmoothPoincare.QAF.rawBeta_toLp_eq_nativeNorthRawBeta
#check SmoothPoincare.QAF.nativeNorthPulledBackBeta
#print axioms SmoothPoincare.QAF.nativeNorthPulledBackBeta
#check SmoothPoincare.QAF.nativeNorthPulledBackBeta_projection
#print axioms SmoothPoincare.QAF.nativeNorthPulledBackBeta_projection
#check SmoothPoincare.QAF.nativeNorthAxisCoefficient
#print axioms SmoothPoincare.QAF.nativeNorthAxisCoefficient
#check SmoothPoincare.QAF.nativeNorthAxisCoefficient_neg
#print axioms SmoothPoincare.QAF.nativeNorthAxisCoefficient_neg
#check SmoothPoincare.QAF.nativeNorthAxisCoefficient_end
#print axioms SmoothPoincare.QAF.nativeNorthAxisCoefficient_end
#check SmoothPoincare.QAF.nativeNorthAxisEndRadius_lt
#print axioms SmoothPoincare.QAF.nativeNorthAxisEndRadius_lt
#check SmoothPoincare.QAF.nativeNorthAxisCoefficient_one_eighth
#print axioms SmoothPoincare.QAF.nativeNorthAxisCoefficient_one_eighth
#check SmoothPoincare.QAF.NativeNorthCoordinates
#print axioms SmoothPoincare.QAF.NativeNorthCoordinates
#check SmoothPoincare.QAF.nativeNorthAxis
#print axioms SmoothPoincare.QAF.nativeNorthAxis
#check SmoothPoincare.QAF.nativeNorthHeight
#print axioms SmoothPoincare.QAF.nativeNorthHeight
#check SmoothPoincare.QAF.nativeNorthLog
#print axioms SmoothPoincare.QAF.nativeNorthLog
#check SmoothPoincare.QAF.nativeNorthRadiusSq
#print axioms SmoothPoincare.QAF.nativeNorthRadiusSq
#check SmoothPoincare.QAF.nativeNorthMap
#print axioms SmoothPoincare.QAF.nativeNorthMap
#check SmoothPoincare.QAF.nativeNorthRadiusSq_eq
#print axioms SmoothPoincare.QAF.nativeNorthRadiusSq_eq
#check SmoothPoincare.QAF.nativeNorthRadiusSq_axis
#print axioms SmoothPoincare.QAF.nativeNorthRadiusSq_axis
#check SmoothPoincare.QAF.nativeNorthDiagonal
#print axioms SmoothPoincare.QAF.nativeNorthDiagonal
#check SmoothPoincare.QAF.nativeNorthDiagonal_apply
#print axioms SmoothPoincare.QAF.nativeNorthDiagonal_apply
#check SmoothPoincare.QAF.hasFDerivAt_nativeNorthMap_axis
#print axioms SmoothPoincare.QAF.hasFDerivAt_nativeNorthMap_axis
#check SmoothPoincare.QAF.nativeNorthRawBeta
#print axioms SmoothPoincare.QAF.nativeNorthRawBeta
#check SmoothPoincare.QAF.nativeNorthProjectedCoefficient
#print axioms SmoothPoincare.QAF.nativeNorthProjectedCoefficient
#check SmoothPoincare.QAF.nativeNorthProjectedCoefficient_diagonal
#print axioms SmoothPoincare.QAF.nativeNorthProjectedCoefficient_diagonal
#check SmoothPoincare.QAF.nativeNorthStarDefect
#print axioms SmoothPoincare.QAF.nativeNorthStarDefect
#check SmoothPoincare.QAF.nativeNorthEndAxisWitness
#print axioms SmoothPoincare.QAF.nativeNorthEndAxisWitness
#check SmoothPoincare.QAF.nativeNorthOneEighthAxisWitness
#print axioms SmoothPoincare.QAF.nativeNorthOneEighthAxisWitness
#check SmoothPoincare.QAF.OrdinaryCut.sphereMap
#print axioms SmoothPoincare.QAF.OrdinaryCut.sphereMap
#check SmoothPoincare.QAF.OrdinaryCut.sphereMap_smooth
#print axioms SmoothPoincare.QAF.OrdinaryCut.sphereMap_smooth
#check SmoothPoincare.QAF.OrdinaryCut.tracePrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.tracePrimitive
#check SmoothPoincare.QAF.OrdinaryCut.wholeTrace
#print axioms SmoothPoincare.QAF.OrdinaryCut.wholeTrace
#check SmoothPoincare.QAF.OrdinaryCut.tracePrimitive_curvature
#print axioms SmoothPoincare.QAF.OrdinaryCut.tracePrimitive_curvature
#check SmoothPoincare.QAF.OrdinaryCut.traceError
#print axioms SmoothPoincare.QAF.OrdinaryCut.traceError
#check SmoothPoincare.QAF.OrdinaryCut.TracePinchAt
#print axioms SmoothPoincare.QAF.OrdinaryCut.TracePinchAt
#check SmoothPoincare.QAF.OrdinaryCut.WholeTracePinch
#print axioms SmoothPoincare.QAF.OrdinaryCut.WholeTracePinch
#check SmoothPoincare.QAF.OrdinaryCut.wholeTracePinch_of_disk_bound
#print axioms SmoothPoincare.QAF.OrdinaryCut.wholeTracePinch_of_disk_bound
#check SmoothPoincare.QAF.rawBeta
#print axioms SmoothPoincare.QAF.rawBeta
#check SmoothPoincare.QAF.rawBeta_coefficients
#print axioms SmoothPoincare.QAF.rawBeta_coefficients
#check SmoothPoincare.QAF.rawLambda
#print axioms SmoothPoincare.QAF.rawLambda
#check SmoothPoincare.QAF.rawLambda_apply
#print axioms SmoothPoincare.QAF.rawLambda_apply
#check SmoothPoincare.QAF.rawLambda_exteriorDerivative
#print axioms SmoothPoincare.QAF.rawLambda_exteriorDerivative
#check SmoothPoincare.QAF.rawBeta_wedge_self
#print axioms SmoothPoincare.QAF.rawBeta_wedge_self
#check SmoothPoincare.QAF.rawLambda_curvature_wedge_self
#print axioms SmoothPoincare.QAF.rawLambda_curvature_wedge_self
#check SmoothPoincare.QAF.rawBeta_wedge_self_inversion
#print axioms SmoothPoincare.QAF.rawBeta_wedge_self_inversion
#check SmoothPoincare.QAF.rawBeta_wedge_self_inversion_pos
#print axioms SmoothPoincare.QAF.rawBeta_wedge_self_inversion_pos
#check SmoothPoincare.QAF.clutchQuaternionK
#print axioms SmoothPoincare.QAF.clutchQuaternionK
#check SmoothPoincare.QAF.quaternionReflection
#print axioms SmoothPoincare.QAF.quaternionReflection
#check SmoothPoincare.QAF.reflectedLastCoordinate
#print axioms SmoothPoincare.QAF.reflectedLastCoordinate
#check SmoothPoincare.QAF.reflectedLastCoordinate_apply
#print axioms SmoothPoincare.QAF.reflectedLastCoordinate_apply
#check SmoothPoincare.QAF.reflectedLastCoordinate_basis
#print axioms SmoothPoincare.QAF.reflectedLastCoordinate_basis
#check SmoothPoincare.QAF.quaternionReflection_eq_householder
#print axioms SmoothPoincare.QAF.quaternionReflection_eq_householder
#check SmoothPoincare.QAF.reflectedClutch_spinLift
#print axioms SmoothPoincare.QAF.reflectedClutch_spinLift
#check SmoothPoincare.QAF.reflectedClutch_spinLift_unit
#print axioms SmoothPoincare.QAF.reflectedClutch_spinLift_unit
#check SmoothPoincare.QAF.fderiv_poleInversion_quaternion
#print axioms SmoothPoincare.QAF.fderiv_poleInversion_quaternion
#check SmoothPoincare.QAF.reflectedTangent_eq_fderiv_poleInversion
#print axioms SmoothPoincare.QAF.reflectedTangent_eq_fderiv_poleInversion
#check SmoothPoincare.QAF.reflectedCoframe_eq_fderiv_poleInversion
#print axioms SmoothPoincare.QAF.reflectedCoframe_eq_fderiv_poleInversion
#check SmoothPoincare.QAF.reflectedTangent_coframe_inverses
#print axioms SmoothPoincare.QAF.reflectedTangent_coframe_inverses
#check SmoothPoincare.QAF.orientedSquare
#print axioms SmoothPoincare.QAF.orientedSquare
#check SmoothPoincare.QAF.minSkewSingularValue
#print axioms SmoothPoincare.QAF.minSkewSingularValue
#check SmoothPoincare.QAF.minSkewSingularValue_attained
#print axioms SmoothPoincare.QAF.minSkewSingularValue_attained
#check SmoothPoincare.QAF.contraction_ne_zero_of_orientedSquare_pos
#print axioms SmoothPoincare.QAF.contraction_ne_zero_of_orientedSquare_pos
#check SmoothPoincare.QAF.minSkewSingularValue_pos
#print axioms SmoothPoincare.QAF.minSkewSingularValue_pos
#check SmoothPoincare.QAF.exists_dyadicShell_estimate
#print axioms SmoothPoincare.QAF.exists_dyadicShell_estimate
#check SmoothPoincare.QAF.OrdinaryCut.zero_in_target
#print axioms SmoothPoincare.QAF.OrdinaryCut.zero_in_target
#check SmoothPoincare.QAF.OrdinaryCut.inv_zero
#print axioms SmoothPoincare.QAF.OrdinaryCut.inv_zero
#check SmoothPoincare.QAF.OrdinaryCut.freeChart
#print axioms SmoothPoincare.QAF.OrdinaryCut.freeChart
#check SmoothPoincare.QAF.OrdinaryCut.freeChart_mem
#print axioms SmoothPoincare.QAF.OrdinaryCut.freeChart_mem
#check SmoothPoincare.QAF.OrdinaryCut.exteriorPoint
#print axioms SmoothPoincare.QAF.OrdinaryCut.exteriorPoint
#check SmoothPoincare.QAF.OrdinaryCut.exteriorCurvature
#print axioms SmoothPoincare.QAF.OrdinaryCut.exteriorCurvature
#check SmoothPoincare.QAF.OrdinaryCut.fillingCurvature
#print axioms SmoothPoincare.QAF.OrdinaryCut.fillingCurvature
#check SmoothPoincare.QAF.OrdinaryCut.exteriorCurvature_restrict
#print axioms SmoothPoincare.QAF.OrdinaryCut.exteriorCurvature_restrict
#check SmoothPoincare.QAF.OrdinaryCut.fillingCurvature_positive
#print axioms SmoothPoincare.QAF.OrdinaryCut.fillingCurvature_positive
#check SmoothPoincare.QAF.QualifyingShell
#print axioms SmoothPoincare.QAF.QualifyingShell
#check SmoothPoincare.QAF.existsQualifyingShell_of_markedFilling
#print axioms SmoothPoincare.QAF.existsQualifyingShell_of_markedFilling
#check SmoothPoincare.QAF.apertureDistortionLowerBound
#print axioms SmoothPoincare.QAF.apertureDistortionLowerBound
#check SmoothPoincare.QAF.exteriorDerivative_helicity
#print axioms SmoothPoincare.QAF.exteriorDerivative_helicity
#check SmoothPoincare.QAF.helicity_eq_outerFlux_sub_volume_of_signedStokes
#print axioms SmoothPoincare.QAF.helicity_eq_outerFlux_sub_volume_of_signedStokes
#check SmoothPoincare.MasterTwo.signedChartPullback
#print axioms SmoothPoincare.MasterTwo.signedChartPullback
#check SmoothPoincare.MasterTwo.contDiffAt_inverseChartTwoForm
#print axioms SmoothPoincare.MasterTwo.contDiffAt_inverseChartTwoForm
#check SmoothPoincare.MasterTwo.SmoothPoleChart
#print axioms SmoothPoincare.MasterTwo.SmoothPoleChart
#check SmoothPoincare.MasterTwo.poleInversion_similarity
#print axioms SmoothPoincare.MasterTwo.poleInversion_similarity
#check SmoothPoincare.MasterTwo.poleSimilarityExtension_agrees
#print axioms SmoothPoincare.MasterTwo.poleSimilarityExtension_agrees
#check SmoothPoincare.MasterTwo.existsSmoothPunctureExtension
#print axioms SmoothPoincare.MasterTwo.existsSmoothPunctureExtension
#check SmoothPoincare.MasterTwo.integral_extDeriv_coordinateBox
#print axioms SmoothPoincare.MasterTwo.integral_extDeriv_coordinateBox
#check SmoothPoincare.MasterTwo.poleOpen_simplyConnected_of_homotopySphere
#print axioms SmoothPoincare.MasterTwo.poleOpen_simplyConnected_of_homotopySphere
#check SmoothPoincare.MasterTwo.exists_smoothForm_of_open_cover
#print axioms SmoothPoincare.MasterTwo.exists_smoothForm_of_open_cover
#print SmoothPoincare.QAF.MarkedPrimitive
#print SmoothPoincare.QAF.LocalBallReplacement
#print SmoothPoincare.QAF.QualifyingShell
#print SmoothPoincare.QAF.OrdinaryCut.WholeTracePinch
