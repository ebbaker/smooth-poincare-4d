import SmoothPoincare.QAF.DyadicShellReduction

/-! Public type and axiom replay for the positive dyadic replacement.
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
The companion review records versions, execution settings and proof scope.
-/

-- CartesianRadialPrimitive
#check SmoothPoincare.QAF.cartesianDirection
#print axioms SmoothPoincare.QAF.cartesianDirection
#check SmoothPoincare.QAF.cartesianDirection_val
#print axioms SmoothPoincare.QAF.cartesianDirection_val
#check SmoothPoincare.QAF.cartesianDirection_contMDiffOn
#print axioms SmoothPoincare.QAF.cartesianDirection_contMDiffOn
#check SmoothPoincare.QAF.polarCartesian
#print axioms SmoothPoincare.QAF.polarCartesian
#check SmoothPoincare.QAF.polarCartesian_contDiffOn
#print axioms SmoothPoincare.QAF.polarCartesian_contDiffOn
#check SmoothPoincare.QAF.cartesianRadialSection
#print axioms SmoothPoincare.QAF.cartesianRadialSection
#check SmoothPoincare.QAF.cartesianRadialSection_contDiffOn
#print axioms SmoothPoincare.QAF.cartesianRadialSection_contDiffOn
#check SmoothPoincare.QAF.polarCartesian_radialSection
#print axioms SmoothPoincare.QAF.polarCartesian_radialSection
#check SmoothPoincare.QAF.fderiv_polarCartesian_space
#print axioms SmoothPoincare.QAF.fderiv_polarCartesian_space
#check SmoothPoincare.QAF.fderiv_polarCartesian_radial
#print axioms SmoothPoincare.QAF.fderiv_polarCartesian_radial
#check SmoothPoincare.QAF.fderiv_polarCartesian_apply
#print axioms SmoothPoincare.QAF.fderiv_polarCartesian_apply
#check SmoothPoincare.QAF.fderiv_cartesianRadialSection_fst
#print axioms SmoothPoincare.QAF.fderiv_cartesianRadialSection_fst
#check SmoothPoincare.QAF.cartesianInnerLift
#print axioms SmoothPoincare.QAF.cartesianInnerLift
#check SmoothPoincare.QAF.cartesianInnerLift_smooth
#print axioms SmoothPoincare.QAF.cartesianInnerLift_smooth
#check SmoothPoincare.QAF.OrdinaryCut.cartesianPolarError
#print axioms SmoothPoincare.QAF.OrdinaryCut.cartesianPolarError
#check SmoothPoincare.QAF.OrdinaryCut.cartesianRadialPrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.cartesianRadialPrimitive
#check SmoothPoincare.QAF.OrdinaryCut.cartesianPolarError_smooth
#print axioms SmoothPoincare.QAF.OrdinaryCut.cartesianPolarError_smooth
#check SmoothPoincare.QAF.OrdinaryCut.cartesianPolarError_closed
#print axioms SmoothPoincare.QAF.OrdinaryCut.cartesianPolarError_closed
#check SmoothPoincare.QAF.OrdinaryCut.cartesianInnerLift_derivative
#print axioms SmoothPoincare.QAF.OrdinaryCut.cartesianInnerLift_derivative
#check SmoothPoincare.QAF.OrdinaryCut.contDiffOn_cartesianRadialPrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.contDiffOn_cartesianRadialPrimitive
#check SmoothPoincare.QAF.OrdinaryCut.extDeriv_cartesianRadialPrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.extDeriv_cartesianRadialPrimitive

-- DyadicAnnulusForms
#check SmoothPoincare.QAF.openCartesianForm
#print axioms SmoothPoincare.QAF.openCartesianForm
#check SmoothPoincare.QAF.openCartesianForm_exteriorDerivative
#print axioms SmoothPoincare.QAF.openCartesianForm_exteriorDerivative
#check SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorPrimitive_curvature_apply
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorPrimitive_curvature_apply

-- CartesianRadialEstimate
#check SmoothPoincare.QAF.cartesianDirection_mfderiv_norm_le
#print axioms SmoothPoincare.QAF.cartesianDirection_mfderiv_norm_le
#check SmoothPoincare.QAF.OrdinaryCut.cartesianRadialPrimitive_apply
#print axioms SmoothPoincare.QAF.OrdinaryCut.cartesianRadialPrimitive_apply
#check SmoothPoincare.QAF.OrdinaryCut.exists_boundedDyadicRadialForm
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_boundedDyadicRadialForm

-- DyadicGaugeCutoff
#check SmoothPoincare.QAF.OrdinaryCut.dyadicFormCurvature
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicFormCurvature
#check SmoothPoincare.QAF.OrdinaryCut.exists_dyadicCutoffPrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_dyadicCutoffPrimitive

-- DyadicMarkedCap
#check SmoothPoincare.QAF.dyadicCapBall
#print axioms SmoothPoincare.QAF.dyadicCapBall
#check SmoothPoincare.QAF.dyadicOpen_le_dyadicCapBall
#print axioms SmoothPoincare.QAF.dyadicOpen_le_dyadicCapBall
#check SmoothPoincare.QAF.dyadicCapShellPoint
#print axioms SmoothPoincare.QAF.dyadicCapShellPoint
#check SmoothPoincare.QAF.DyadicCartesianCap
#print axioms SmoothPoincare.QAF.DyadicCartesianCap
#check SmoothPoincare.QAF.DyadicCartesianCap.toLocalBallReplacement
#print axioms SmoothPoincare.QAF.DyadicCartesianCap.toLocalBallReplacement

-- DyadicCoordinateCap
#check SmoothPoincare.QAF.OrdinaryCut.exists_dyadicCoordinateCap
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_dyadicCoordinateCap

-- DyadicReplacement
#check SmoothPoincare.QAF.OrdinaryCut.exists_qualifyingDyadicCap
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_qualifyingDyadicCap

-- DyadicShellReduction
#check SmoothPoincare.QAF.OrdinaryCut.exists_localBallReplacement_of_qualifyingShell
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_localBallReplacement_of_qualifyingShell
#check SmoothPoincare.QAF.OrdinaryCut.exists_positiveFilling_of_dyadicShell
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_positiveFilling_of_dyadicShell
#check SmoothPoincare.QAF.markedFilling_iff_qualifyingShell
#print axioms SmoothPoincare.QAF.markedFilling_iff_qualifyingShell
#check SmoothPoincare.QAF.DyadicCartesianCap.form
#print axioms SmoothPoincare.QAF.DyadicCartesianCap.form
#check SmoothPoincare.QAF.DyadicCartesianCap.positive
#print axioms SmoothPoincare.QAF.DyadicCartesianCap.positive
#check SmoothPoincare.QAF.DyadicCartesianCap.agrees
#print axioms SmoothPoincare.QAF.DyadicCartesianCap.agrees
#check SmoothPoincare.QAF.QualifyingShell
#print axioms SmoothPoincare.QAF.QualifyingShell
#check SmoothPoincare.QAF.LocalBallReplacement.paste
#print axioms SmoothPoincare.QAF.LocalBallReplacement.paste
#check SmoothPoincare.QAF.OrdinaryCut.exists_dyadicGauge
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_dyadicGauge
#check SmoothPoincare.QAF.existsQualifyingShell_of_markedFilling
#print axioms SmoothPoincare.QAF.existsQualifyingShell_of_markedFilling

-- Inspect the geometric obligations and the proof terms joining the witnesses.
#print SmoothPoincare.QAF.QualifyingShell
#print SmoothPoincare.QAF.DyadicCartesianCap
#print SmoothPoincare.QAF.OrdinaryCut.cartesianRadialPrimitive
#print SmoothPoincare.QAF.OrdinaryCut.extDeriv_cartesianRadialPrimitive
#print SmoothPoincare.QAF.OrdinaryCut.exists_boundedDyadicRadialForm
#print SmoothPoincare.QAF.OrdinaryCut.exists_dyadicCutoffPrimitive
#print SmoothPoincare.QAF.DyadicCartesianCap.toLocalBallReplacement
#print SmoothPoincare.QAF.OrdinaryCut.exists_qualifyingDyadicCap
#print SmoothPoincare.QAF.OrdinaryCut.exists_positiveFilling_of_dyadicShell
#print SmoothPoincare.QAF.markedFilling_iff_qualifyingShell
