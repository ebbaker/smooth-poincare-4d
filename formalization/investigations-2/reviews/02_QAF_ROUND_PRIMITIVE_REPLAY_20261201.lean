import SmoothPoincare.QAF.DyadicShellFilling
import SmoothPoincare.QAF.DyadicGauge
import SmoothPoincare.QAF.DyadicCutoff

/-! Public replay of QAF-F10 for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
See the companion integration review for the R01–R09 source, pins, run settings
and evidence boundary. Each named mathematical declaration is checked through
its public import, including the two shared coordinate pullback declarations.
-/


-- SpinRotation
#check SmoothPoincare.QAF.RoundRotation.UnitQuat
#print axioms SmoothPoincare.QAF.RoundRotation.UnitQuat
#check SmoothPoincare.QAF.RoundRotation.angle
#print axioms SmoothPoincare.QAF.RoundRotation.angle
#check SmoothPoincare.QAF.RoundRotation.spinLog
#print axioms SmoothPoincare.QAF.RoundRotation.spinLog
#check SmoothPoincare.QAF.RoundRotation.spinLog_re
#print axioms SmoothPoincare.QAF.RoundRotation.spinLog_re
#check SmoothPoincare.QAF.RoundRotation.norm_spinLog
#print axioms SmoothPoincare.QAF.RoundRotation.norm_spinLog
#check SmoothPoincare.QAF.RoundRotation.measurable_spinLog
#print axioms SmoothPoincare.QAF.RoundRotation.measurable_spinLog
#check SmoothPoincare.QAF.RoundRotation.exp_spinLog
#print axioms SmoothPoincare.QAF.RoundRotation.exp_spinLog
#check SmoothPoincare.QAF.RoundRotation.shortPair
#print axioms SmoothPoincare.QAF.RoundRotation.shortPair
#check SmoothPoincare.QAF.RoundRotation.measurable_shortPair
#print axioms SmoothPoincare.QAF.RoundRotation.measurable_shortPair
#check SmoothPoincare.QAF.RoundRotation.shortPair_length
#print axioms SmoothPoincare.QAF.RoundRotation.shortPair_length
#check SmoothPoincare.QAF.RoundRotation.path
#print axioms SmoothPoincare.QAF.RoundRotation.path
#check SmoothPoincare.QAF.RoundRotation.path_zero
#print axioms SmoothPoincare.QAF.RoundRotation.path_zero
#check SmoothPoincare.QAF.RoundRotation.path_one_shortPair
#print axioms SmoothPoincare.QAF.RoundRotation.path_one_shortPair
#check SmoothPoincare.QAF.RoundRotation.path_norm
#print axioms SmoothPoincare.QAF.RoundRotation.path_norm
#check SmoothPoincare.QAF.RoundRotation.path_speed
#print axioms SmoothPoincare.QAF.RoundRotation.path_speed
#check SmoothPoincare.QAF.RoundRotation.unitHaar
#print axioms SmoothPoincare.QAF.RoundRotation.unitHaar
#check SmoothPoincare.QAF.RoundRotation.pairHaar
#print axioms SmoothPoincare.QAF.RoundRotation.pairHaar
#check SmoothPoincare.QAF.RoundRotation.generators
#print axioms SmoothPoincare.QAF.RoundRotation.generators
#check SmoothPoincare.QAF.RoundRotation.generators_compact
#print axioms SmoothPoincare.QAF.RoundRotation.generators_compact
#check SmoothPoincare.QAF.RoundRotation.logs
#print axioms SmoothPoincare.QAF.RoundRotation.logs
#check SmoothPoincare.QAF.RoundRotation.measurable_logs
#print axioms SmoothPoincare.QAF.RoundRotation.measurable_logs
#check SmoothPoincare.QAF.RoundRotation.logLaw
#print axioms SmoothPoincare.QAF.RoundRotation.logLaw

-- RotationSweep
#check SmoothPoincare.QAF.RoundRotation.Cylinder
#print axioms SmoothPoincare.QAF.RoundRotation.Cylinder
#check SmoothPoincare.QAF.RoundRotation.Parameters
#print axioms SmoothPoincare.QAF.RoundRotation.Parameters
#check SmoothPoincare.QAF.RoundRotation.Alt
#print axioms SmoothPoincare.QAF.RoundRotation.Alt
#check SmoothPoincare.QAF.RoundRotation.sweep
#print axioms SmoothPoincare.QAF.RoundRotation.sweep
#check SmoothPoincare.QAF.RoundRotation.sweepAll
#print axioms SmoothPoincare.QAF.RoundRotation.sweepAll
#check SmoothPoincare.QAF.RoundRotation.sweepAll_smooth
#print axioms SmoothPoincare.QAF.RoundRotation.sweepAll_smooth
#check SmoothPoincare.QAF.RoundRotation.sweep_smooth
#print axioms SmoothPoincare.QAF.RoundRotation.sweep_smooth
#check SmoothPoincare.QAF.RoundRotation.sweep_ne_zero
#print axioms SmoothPoincare.QAF.RoundRotation.sweep_ne_zero
#check SmoothPoincare.QAF.RoundRotation.sweepD
#print axioms SmoothPoincare.QAF.RoundRotation.sweepD
#check SmoothPoincare.QAF.RoundRotation.sweepD_eq
#print axioms SmoothPoincare.QAF.RoundRotation.sweepD_eq
#check SmoothPoincare.QAF.RoundRotation.sweepForm
#print axioms SmoothPoincare.QAF.RoundRotation.sweepForm
#check SmoothPoincare.QAF.RoundRotation.offZero
#print axioms SmoothPoincare.QAF.RoundRotation.offZero
#check SmoothPoincare.QAF.RoundRotation.cylinderDomain
#print axioms SmoothPoincare.QAF.RoundRotation.cylinderDomain
#check SmoothPoincare.QAF.RoundRotation.sweepForm_smooth
#print axioms SmoothPoincare.QAF.RoundRotation.sweepForm_smooth
#check SmoothPoincare.QAF.RoundRotation.sweepForm_closed
#print axioms SmoothPoincare.QAF.RoundRotation.sweepForm_closed
#check SmoothPoincare.QAF.RoundRotation.sweepD_space
#print axioms SmoothPoincare.QAF.RoundRotation.sweepD_space
#check SmoothPoincare.QAF.RoundRotation.sweepD_time
#print axioms SmoothPoincare.QAF.RoundRotation.sweepD_time
#check SmoothPoincare.QAF.RoundRotation.sweepForm_mixed_bound
#print axioms SmoothPoincare.QAF.RoundRotation.sweepForm_mixed_bound

-- SphereParameterIntegral
#check SmoothPoincare.QAF.averageModelForm
#print axioms SmoothPoincare.QAF.averageModelForm
#check SmoothPoincare.QAF.contDiffOn_averageModelForm
#print axioms SmoothPoincare.QAF.contDiffOn_averageModelForm
#check SmoothPoincare.QAF.extDeriv_averageModelForm_eq_integral
#print axioms SmoothPoincare.QAF.extDeriv_averageModelForm_eq_integral
#check SmoothPoincare.QAF.extDeriv_averageModelForm_eq_zero
#print axioms SmoothPoincare.QAF.extDeriv_averageModelForm_eq_zero

-- SphereHomotopy
#check SmoothPoincare.QAF.contractCylinderTime
#print axioms SmoothPoincare.QAF.contractCylinderTime
#check SmoothPoincare.QAF.contractCylinderTime_apply
#print axioms SmoothPoincare.QAF.contractCylinderTime_apply
#check SmoothPoincare.QAF.cylinderHomotopyIntegral
#print axioms SmoothPoincare.QAF.cylinderHomotopyIntegral
#check SmoothPoincare.QAF.contDiffOn_cylinderHomotopyIntegral
#print axioms SmoothPoincare.QAF.contDiffOn_cylinderHomotopyIntegral
#check SmoothPoincare.QAF.cylinderHorizontal
#print axioms SmoothPoincare.QAF.cylinderHorizontal
#check SmoothPoincare.QAF.hasDerivAt_cylinderHorizontal_of_closed
#print axioms SmoothPoincare.QAF.hasDerivAt_cylinderHorizontal_of_closed
#check SmoothPoincare.QAF.extDeriv_cylinderHomotopyIntegral
#print axioms SmoothPoincare.QAF.extDeriv_cylinderHomotopyIntegral

-- SpinHomotopyIntegral
#check SmoothPoincare.QAF.RoundRotation.averagedSweep
#print axioms SmoothPoincare.QAF.RoundRotation.averagedSweep
#check SmoothPoincare.QAF.RoundRotation.averagedSweep_smooth
#print axioms SmoothPoincare.QAF.RoundRotation.averagedSweep_smooth
#check SmoothPoincare.QAF.RoundRotation.averagedSweep_closed
#print axioms SmoothPoincare.QAF.RoundRotation.averagedSweep_closed
#check SmoothPoincare.QAF.RoundRotation.averagedSweep_eval
#print axioms SmoothPoincare.QAF.RoundRotation.averagedSweep_eval
#check SmoothPoincare.QAF.RoundRotation.horizontal_zero
#print axioms SmoothPoincare.QAF.RoundRotation.horizontal_zero
#check SmoothPoincare.QAF.RoundRotation.horizontal_one_eval
#print axioms SmoothPoincare.QAF.RoundRotation.horizontal_one_eval
#check SmoothPoincare.QAF.RoundRotation.primitive
#print axioms SmoothPoincare.QAF.RoundRotation.primitive
#check SmoothPoincare.QAF.RoundRotation.primitive_smooth
#print axioms SmoothPoincare.QAF.RoundRotation.primitive_smooth
#check SmoothPoincare.QAF.RoundRotation.primitive_derivative
#print axioms SmoothPoincare.QAF.RoundRotation.primitive_derivative
#check SmoothPoincare.QAF.RoundRotation.primitive_bound
#print axioms SmoothPoincare.QAF.RoundRotation.primitive_bound

-- SphereRotationAverage
#check SmoothPoincare.QAF.RoundRotation.QuaternionTwoForm
#print axioms SmoothPoincare.QAF.RoundRotation.QuaternionTwoForm
#check SmoothPoincare.QAF.RoundRotation.endpointAverage_eq_zero_of_evaluation
#print axioms SmoothPoincare.QAF.RoundRotation.endpointAverage_eq_zero_of_evaluation
#check SmoothPoincare.QAF.RoundRotation.endpointLinear
#print axioms SmoothPoincare.QAF.RoundRotation.endpointLinear
#check SmoothPoincare.QAF.RoundRotation.endpointLinear_apply
#print axioms SmoothPoincare.QAF.RoundRotation.endpointLinear_apply
#check SmoothPoincare.QAF.RoundRotation.endpointPullback
#print axioms SmoothPoincare.QAF.RoundRotation.endpointPullback
#check SmoothPoincare.QAF.RoundRotation.endpointAverage_eq_zero_of_integrable
#print axioms SmoothPoincare.QAF.RoundRotation.endpointAverage_eq_zero_of_integrable
#check SmoothPoincare.QAF.RoundRotation.endpointAverage_eq_zero
#print axioms SmoothPoincare.QAF.RoundRotation.endpointAverage_eq_zero

-- SphereAmbientRestriction
#check SmoothPoincare.QAF.quatInclusion
#print axioms SmoothPoincare.QAF.quatInclusion
#check SmoothPoincare.QAF.quatInclusion_contMDiff
#print axioms SmoothPoincare.QAF.quatInclusion_contMDiff
#check SmoothPoincare.QAF.quatInclusion_norm
#print axioms SmoothPoincare.QAF.quatInclusion_norm
#check SmoothPoincare.QAF.quatInclusion_ne_zero
#print axioms SmoothPoincare.QAF.quatInclusion_ne_zero
#check SmoothPoincare.QAF.quatInclusion_mfderiv
#print axioms SmoothPoincare.QAF.quatInclusion_mfderiv
#check SmoothPoincare.QAF.quatInclusion_mfderiv_norm
#print axioms SmoothPoincare.QAF.quatInclusion_mfderiv_norm
#check SmoothPoincare.QAF.quatDirection
#print axioms SmoothPoincare.QAF.quatDirection
#check SmoothPoincare.QAF.quatDirection_val
#print axioms SmoothPoincare.QAF.quatDirection_val
#check SmoothPoincare.QAF.quatDirection_quatInclusion
#print axioms SmoothPoincare.QAF.quatDirection_quatInclusion
#check SmoothPoincare.QAF.quatDirection_contMDiffOn
#print axioms SmoothPoincare.QAF.quatDirection_contMDiffOn
#check SmoothPoincare.QAF.quatDirection_quatInclusion_mfderiv
#print axioms SmoothPoincare.QAF.quatDirection_quatInclusion_mfderiv
#check SmoothPoincare.QAF.quatDirection_mfderiv_norm_le
#print axioms SmoothPoincare.QAF.quatDirection_mfderiv_norm_le
#check SmoothPoincare.QAF.sphereAmbientRestriction
#print axioms SmoothPoincare.QAF.sphereAmbientRestriction
#check SmoothPoincare.QAF.sphereAmbientRestriction_apply
#print axioms SmoothPoincare.QAF.sphereAmbientRestriction_apply
#check SmoothPoincare.QAF.sphereAmbientRestriction_exteriorDerivative_apply
#print axioms SmoothPoincare.QAF.sphereAmbientRestriction_exteriorDerivative_apply
#check SmoothPoincare.QAF.sphereAmbientRestriction_exteriorDerivative_eq_of_unit
#print axioms SmoothPoincare.QAF.sphereAmbientRestriction_exteriorDerivative_eq_of_unit

-- ShellSphereTrace
#check SmoothPoincare.QAF.shellSphereParameter
#print axioms SmoothPoincare.QAF.shellSphereParameter
#check SmoothPoincare.QAF.shellSphereParameter_smooth
#print axioms SmoothPoincare.QAF.shellSphereParameter_smooth
#check SmoothPoincare.QAF.mfderiv_shellSphereParameter
#print axioms SmoothPoincare.QAF.mfderiv_shellSphereParameter
#check SmoothPoincare.QAF.shellSphereConstantTrace
#print axioms SmoothPoincare.QAF.shellSphereConstantTrace
#check SmoothPoincare.QAF.shellSphereConstantTrace_closed
#print axioms SmoothPoincare.QAF.shellSphereConstantTrace_closed
#check SmoothPoincare.QAF.OrdinaryCut.shellSphereParameter_mem_chart
#print axioms SmoothPoincare.QAF.OrdinaryCut.shellSphereParameter_mem_chart
#check SmoothPoincare.QAF.OrdinaryCut.shellSphereParameter_ne_zero
#print axioms SmoothPoincare.QAF.OrdinaryCut.shellSphereParameter_ne_zero
#check SmoothPoincare.QAF.OrdinaryCut.mfderiv_sphereMap
#print axioms SmoothPoincare.QAF.OrdinaryCut.mfderiv_sphereMap
#check SmoothPoincare.QAF.OrdinaryCut.shellSphereError
#print axioms SmoothPoincare.QAF.OrdinaryCut.shellSphereError
#check SmoothPoincare.QAF.OrdinaryCut.shellSphereError_closed
#print axioms SmoothPoincare.QAF.OrdinaryCut.shellSphereError_closed
#check SmoothPoincare.QAF.OrdinaryCut.shellSphereError_apply
#print axioms SmoothPoincare.QAF.OrdinaryCut.shellSphereError_apply
#check SmoothPoincare.QAF.OrdinaryCut.shellSphereError_bound
#print axioms SmoothPoincare.QAF.OrdinaryCut.shellSphereError_bound
#check SmoothPoincare.QAF.OrdinaryCut.exists_shellSphereError_bound_of_qualifyingShell
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_shellSphereError_bound_of_qualifyingShell

-- RoundComass
#check SmoothPoincare.QAF.RoundLink
#print axioms SmoothPoincare.QAF.RoundLink
#check SmoothPoincare.QAF.roundSphereParam
#print axioms SmoothPoincare.QAF.roundSphereParam
#check SmoothPoincare.QAF.roundSphereParam_coe
#print axioms SmoothPoincare.QAF.roundSphereParam_coe
#check SmoothPoincare.QAF.roundLength
#print axioms SmoothPoincare.QAF.roundLength
#check SmoothPoincare.QAF.roundLength_eq
#print axioms SmoothPoincare.QAF.roundLength_eq
#check SmoothPoincare.QAF.roundBounds
#print axioms SmoothPoincare.QAF.roundBounds
#check SmoothPoincare.QAF.roundComass
#print axioms SmoothPoincare.QAF.roundComass
#check SmoothPoincare.QAF.roundBounds_closed
#print axioms SmoothPoincare.QAF.roundBounds_closed
#check SmoothPoincare.QAF.roundComass_isLeast
#print axioms SmoothPoincare.QAF.roundComass_isLeast
#check SmoothPoincare.QAF.roundComass_le_of_bound
#print axioms SmoothPoincare.QAF.roundComass_le_of_bound

-- RoundSpherePrimitive
#check SmoothPoincare.QAF.exists_roundSphere_primitive_of_bound
#print axioms SmoothPoincare.QAF.exists_roundSphere_primitive_of_bound
#check SmoothPoincare.QAF.roundBounds_nonempty
#print axioms SmoothPoincare.QAF.roundBounds_nonempty
#check SmoothPoincare.QAF.exists_roundSphere_primitive_le_pi_mul
#print axioms SmoothPoincare.QAF.exists_roundSphere_primitive_le_pi_mul

-- DyadicRadialPrimitive
#check SmoothPoincare.QAF.radialIncrement
#print axioms SmoothPoincare.QAF.radialIncrement
#check SmoothPoincare.QAF.contDiffOn_radialIncrement
#print axioms SmoothPoincare.QAF.contDiffOn_radialIncrement
#check SmoothPoincare.QAF.hasDerivAt_radialIncrement
#print axioms SmoothPoincare.QAF.hasDerivAt_radialIncrement
#check SmoothPoincare.QAF.extDeriv_radialIncrement_horizontal
#print axioms SmoothPoincare.QAF.extDeriv_radialIncrement_horizontal
#check SmoothPoincare.QAF.radialCylinderPrimitive
#print axioms SmoothPoincare.QAF.radialCylinderPrimitive
#check SmoothPoincare.QAF.contDiffOn_radialCylinderPrimitive
#print axioms SmoothPoincare.QAF.contDiffOn_radialCylinderPrimitive
#check SmoothPoincare.QAF.extDeriv_radialCylinderPrimitive
#print axioms SmoothPoincare.QAF.extDeriv_radialCylinderPrimitive
#check SmoothPoincare.QAF.dyadicRadial_primitive_norm_bound
#print axioms SmoothPoincare.QAF.dyadicRadial_primitive_norm_bound

-- DyadicPerturbation
#check SmoothPoincare.QAF.dyadicAngularRadial_bound
#print axioms SmoothPoincare.QAF.dyadicAngularRadial_bound
#check SmoothPoincare.QAF.minSkewSingularValue_sub_le
#print axioms SmoothPoincare.QAF.minSkewSingularValue_sub_le
#check SmoothPoincare.QAF.orientedSquare_pos_of_norm_sub_lt
#print axioms SmoothPoincare.QAF.orientedSquare_pos_of_norm_sub_lt
#check SmoothPoincare.QAF.oneFormWedge_norm_le
#print axioms SmoothPoincare.QAF.oneFormWedge_norm_le
#check SmoothPoincare.QAF.orientedSquare_pos_of_dyadicCutoff
#print axioms SmoothPoincare.QAF.orientedSquare_pos_of_dyadicCutoff

-- DyadicCutoff
#check SmoothPoincare.QAF.dyadicCutoff
#print axioms SmoothPoincare.QAF.dyadicCutoff
#check SmoothPoincare.QAF.dyadicCutoff_contDiff
#print axioms SmoothPoincare.QAF.dyadicCutoff_contDiff
#check SmoothPoincare.QAF.dyadicCutoff_eq_zero
#print axioms SmoothPoincare.QAF.dyadicCutoff_eq_zero
#check SmoothPoincare.QAF.dyadicCutoff_eq_one
#print axioms SmoothPoincare.QAF.dyadicCutoff_eq_one
#check SmoothPoincare.QAF.dyadicCutoff_monotone
#print axioms SmoothPoincare.QAF.dyadicCutoff_monotone
#check SmoothPoincare.QAF.dyadicCutoff_mem_Icc
#print axioms SmoothPoincare.QAF.dyadicCutoff_mem_Icc
#check SmoothPoincare.QAF.dyadicCutoff_abs_deriv_le
#print axioms SmoothPoincare.QAF.dyadicCutoff_abs_deriv_le

-- DyadicGauge
#check SmoothPoincare.QAF.dyadicOpen
#print axioms SmoothPoincare.QAF.dyadicOpen
#check SmoothPoincare.QAF.dyadicOpen_simplyConnected
#print axioms SmoothPoincare.QAF.dyadicOpen_simplyConnected
#check SmoothPoincare.QAF.constantEulerPrimitive
#print axioms SmoothPoincare.QAF.constantEulerPrimitive
#check SmoothPoincare.QAF.constantEulerPrimitive_curvature
#print axioms SmoothPoincare.QAF.constantEulerPrimitive_curvature
#check SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorMap
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorMap
#check SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorMap_smooth
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorMap_smooth
#check SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorPrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicExteriorPrimitive
#check SmoothPoincare.QAF.OrdinaryCut.exists_dyadicGauge
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_dyadicGauge

-- DyadicPolarTrace
#check SmoothPoincare.QAF.fderiv_shellSphereParameter_radial
#print axioms SmoothPoincare.QAF.fderiv_shellSphereParameter_radial
#check SmoothPoincare.QAF.OrdinaryCut.exteriorCoordinateCurvature
#print axioms SmoothPoincare.QAF.OrdinaryCut.exteriorCoordinateCurvature
#check SmoothPoincare.QAF.OrdinaryCut.exteriorCoordinateCurvature_apply
#print axioms SmoothPoincare.QAF.OrdinaryCut.exteriorCoordinateCurvature_apply
#check SmoothPoincare.QAF.OrdinaryCut.exteriorCoordinateCurvature_germ
#print axioms SmoothPoincare.QAF.OrdinaryCut.exteriorCoordinateCurvature_germ
#check SmoothPoincare.QAF.OrdinaryCut.dyadicPolarPoint_mem_chart
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicPolarPoint_mem_chart
#check SmoothPoincare.QAF.OrdinaryCut.dyadicPolarMixedTrace
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicPolarMixedTrace
#check SmoothPoincare.QAF.OrdinaryCut.dyadicPolarAngularTrace
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicPolarAngularTrace
#check SmoothPoincare.QAF.OrdinaryCut.dyadicPolarMixedTrace_continuousOn
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicPolarMixedTrace_continuousOn
#check SmoothPoincare.QAF.OrdinaryCut.dyadicPolarMixedTrace_intervalIntegrable
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicPolarMixedTrace_intervalIntegrable
#check SmoothPoincare.QAF.OrdinaryCut.dyadicPolarTrace_bounds
#print axioms SmoothPoincare.QAF.OrdinaryCut.dyadicPolarTrace_bounds
#check SmoothPoincare.QAF.OrdinaryCut.exists_dyadicPolarTrace_bounds_of_qualifyingShell
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_dyadicPolarTrace_bounds_of_qualifyingShell

-- DyadicShellFilling
#check SmoothPoincare.QAF.OrdinaryCut.exists_dyadicInnerPrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_dyadicInnerPrimitive
#check SmoothPoincare.QAF.OrdinaryCut.exists_dyadicRadialTracePrimitive
#print axioms SmoothPoincare.QAF.OrdinaryCut.exists_dyadicRadialTracePrimitive

-- Reuse
#check SmoothPoincare.MasterTwo.coordinatePullback
#print axioms SmoothPoincare.MasterTwo.coordinatePullback
#check SmoothPoincare.MasterTwo.coordinatePullback_germ
#print axioms SmoothPoincare.MasterTwo.coordinatePullback_germ

-- Defining expressions and final proof terms.
#print SmoothPoincare.QAF.roundBounds
#print SmoothPoincare.QAF.roundComass
#print SmoothPoincare.QAF.exists_roundSphere_primitive_le_pi_mul
#print SmoothPoincare.QAF.OrdinaryCut.exists_dyadicRadialTracePrimitive
#print SmoothPoincare.QAF.OrdinaryCut.exists_dyadicGauge
