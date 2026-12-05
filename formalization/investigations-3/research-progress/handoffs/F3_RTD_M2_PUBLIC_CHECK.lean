import SmoothPoincare

/-! F3-RTD-M2 and child 09. Public declarations and axiom audit.
Prepared for Edward B. Baker III, 4 December 2026, with OpenAI Codex. -/

open SmoothPoincare.Master3.RealTime

/- TwistorCritical -/
#check zeroDefect_of_trace_at_zero
#check residual_eq_zero_of_conformalTrace
#print axioms zeroDefect_of_trace_at_zero
#print axioms residual_eq_zero_of_conformalTrace

/- SmoothMeanTrace -/
#check eq_mean_of_smooth_meanZero_tests
#print axioms eq_mean_of_smooth_meanZero_tests

/- ConformalStationarity -/
#check residual_eq_zero_of_smooth_conformal_tests
#print axioms residual_eq_zero_of_smooth_conformal_tests

/- OutwardRoundHost -/
#check outwardRoundHost
#check outwardRoundHost_orientation
#check outwardRoundHost_orientation_characterization
#print axioms outwardRoundHost
#print axioms outwardRoundHost_orientation
#print axioms outwardRoundHost_orientation_characterization

/- SymmetricFrameMatrix -/
#check symmetricFrameMatrix
#check symmetricFrameMatrix_spec
#check symmetricFrameMatrix_one
#print axioms symmetricFrameMatrix
#print axioms symmetricFrameMatrix_spec
#print axioms symmetricFrameMatrix_one

/- SymmetricFrameEquivariance -/
#check symmetricFrameMatrix_orthogonal_conj
#print axioms symmetricFrameMatrix_orthogonal_conj

/- Infinitesimal frame change in the initial orthonormal basis. -/
#check hasDerivAt_symmetricFrameMatrix
#print axioms hasDerivAt_symmetricFrameMatrix

/- SymmetricFrameContinuity -/
#check symmetricFrameMatrix_continuousOn
#print axioms symmetricFrameMatrix_continuousOn

/- MetricSpinFrames -/
#check orthonormalPositiveFrames
#check metricSpinFrames
#check metricSpinFrameProjection
#check metricSpinFrameProjection_covering
#check metricSpinFrameProjection_twoSheets
#check liftMetricSpinFrameFamily
#check liftMetricSpinFrameFamily_spec
#print axioms orthonormalPositiveFrames
#print axioms metricSpinFrames
#print axioms metricSpinFrameProjection
#print axioms metricSpinFrameProjection_covering
#print axioms metricSpinFrameProjection_twoSheets
#print axioms liftMetricSpinFrameFamily
#print axioms liftMetricSpinFrameFamily_spec

/- SymmetricMetricFrame -/
#check metricFrameGram
#check metricFrameGram_apply
#check metricFrameGram_posDef
#check symmetricMetricFrame
#check symmetricMetricFrame_point
#check symmetricMetricFrame_basis_apply
#check symmetricMetricFrame_eq_of_mem
#print axioms metricFrameGram
#print axioms metricFrameGram_apply
#print axioms metricFrameGram_posDef
#print axioms symmetricMetricFrame
#print axioms symmetricMetricFrame_point
#print axioms symmetricMetricFrame_basis_apply
#print axioms symmetricMetricFrame_eq_of_mem

/- ContinuousMetricFrame -/
#check continuous_symmetricMetricFrame
#print axioms continuous_symmetricMetricFrame

/- RoundFrameLift -/
#check liftRoundSymmetricFrames
#check liftRoundSymmetricFrames_projection
#check liftRoundSymmetricFrames_zero
#check liftRoundSymmetricFrames_mem
#check liftRoundSymmetricFrames_point
#print axioms liftRoundSymmetricFrames
#print axioms liftRoundSymmetricFrames_projection
#print axioms liftRoundSymmetricFrames_zero
#print axioms liftRoundSymmetricFrames_mem
#print axioms liftRoundSymmetricFrames_point

/- SpinHalfDensity -/
#check halfDensitySpinPullback
#check hasDerivAt_halfDensitySpinPullback
#print axioms halfDensitySpinPullback
#print axioms hasDerivAt_halfDensitySpinPullback

/- RoundSpinSection -/
#check SmoothSpinPullbackAt
#check framePullbackSection
#check roundHalfDensitySection
#check normSq_roundHalfDensitySection
#check integral_normSq_roundHalfDensitySection
#check hasDerivAt_roundHalfDensitySection
#print axioms SmoothSpinPullbackAt
#print axioms framePullbackSection
#print axioms roundHalfDensitySection
#print axioms normSq_roundHalfDensitySection
#print axioms integral_normSq_roundHalfDensitySection
#print axioms hasDerivAt_roundHalfDensitySection

/- The sphere is the original carrier. At a zero the trace term vanishes. -/
example : outwardRoundHost.Carrier = FirstOrderTwistor.StandardFourSphere := rfl

section
variable {S : ℝ → Type*} [∀ t, NormedAddCommGroup (S t)] [∀ t, NormedSpace ℂ (S t)]
example (β : ∀ t, S 0 ≃ₗᵢ[ℂ] S t) (ρ : ℝ → ℝ) (ψ : ∀ t, S t)
    {τ : ℝ} {ζ : S 0} (hβ : β 0 = LinearIsometryEquiv.refl ℂ (S 0))
    (hρ : ρ 0 = 1) (hdρ : HasDerivAt ρ (τ / 2) 0)
    (hζ : HasDerivAt (fun t => (β t).symm (ψ t)) ζ 0) (hzero : ψ 0 = 0) :
    HasDerivAt (halfDensitySpinPullback β ρ ψ) ζ 0 := by
  simpa only [hzero, smul_zero, add_zero] using
    hasDerivAt_halfDensitySpinPullback β ρ ψ hβ hρ hdρ hζ
end
