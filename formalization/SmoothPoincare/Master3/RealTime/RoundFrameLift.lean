import SmoothPoincare.Master3.RealTime.ContinuousMetricFrame
import SmoothPoincare.Master3.RealTime.OutwardRoundHost
import SmoothPoincare.Variational.AttainedRecognition

/-! # Continuous lift of the round symmetric frame comparison

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. At checkout
`1c7c4dc8b301`, this is the continuous covering lift used in the frame
comparison preceding `eq:transport` in `inertial_twistor_energy.tex`
(SHA-256 prefix `8cddb6a89115`). The metric family starts at the unit round
metric and its Gram matrices are assumed jointly continuous on the initial
spin frames.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry
open scoped Manifold ContinuousMap

namespace SmoothPoincare.Master3.RealTime

variable (s : SpinLift outwardRoundHost)
variable (gpath : unitInterval → SmoothRiemannianMetric (𝓡 4) outwardRoundHost.Carrier)
variable (hround : gpath 0 = standardRoundFourMetric)
variable (hGram : Continuous (fun p : unitInterval × metricSpinFrames s standardRoundFourMetric =>
  metricFrameGram (gpath p.1) (s.projection p.2.val)))

private def roundSymmetricFrames :
    C(unitInterval × metricSpinFrames s standardRoundFourMetric, PositiveFrame outwardRoundHost) where
  toFun p := (symmetricMetricFrame (gpath p.1) (s.projection p.2.val)).val
  continuous_toFun := by
    have hproject : Continuous
        (fun p : unitInterval × metricSpinFrames s standardRoundFourMetric =>
          s.projection p.2.val) :=
      s.covering.continuous.comp (continuous_subtype_val.comp continuous_snd)
    exact continuous_symmetricMetricFrame
      (X := unitInterval × metricSpinFrames s standardRoundFourMetric) (V := outwardRoundHost)
      (fun p => gpath p.1) (fun p => s.projection p.2.val) hproject hGram

include hround in
private theorem roundSymmetricFrames_zero (u : metricSpinFrames s standardRoundFourMetric) :
    roundSymmetricFrames s gpath hGram (0, u) = s.projection u.val := by
  change (symmetricMetricFrame (gpath 0) (s.projection u.val)).val = s.projection u.val
  apply symmetricMetricFrame_eq_of_mem
  rw [hround]
  exact u.property

/-- Lift the actual symmetric frame family from the inclusion of the round
metric spin frames into the specified spin cover. -/
def liftRoundSymmetricFrames :
    C(unitInterval × metricSpinFrames s standardRoundFourMetric, s.Total) :=
  s.covering.liftHomotopy (roundSymmetricFrames s gpath hGram) (ContinuousMap.subtypeVal _)
    (roundSymmetricFrames_zero s gpath hround hGram)

variable (t : unitInterval) (u : metricSpinFrames s standardRoundFourMetric)

theorem liftRoundSymmetricFrames_projection :
    s.projection (liftRoundSymmetricFrames s gpath hround hGram (t, u)) =
      (symmetricMetricFrame (gpath t) (s.projection u.val)).val :=
  congr_fun (s.covering.liftHomotopy_lifts (roundSymmetricFrames s gpath hGram)
    (ContinuousMap.subtypeVal _) (roundSymmetricFrames_zero s gpath hround hGram)) (t, u)

@[simp]
theorem liftRoundSymmetricFrames_zero :
    liftRoundSymmetricFrames s gpath hround hGram (0, u) = u.val :=
  s.covering.liftHomotopy_zero (roundSymmetricFrames s gpath hGram)
    (ContinuousMap.subtypeVal _) (roundSymmetricFrames_zero s gpath hround hGram) u

theorem liftRoundSymmetricFrames_mem :
    liftRoundSymmetricFrames s gpath hround hGram (t, u) ∈ metricSpinFrames s (gpath t) := by
  change s.projection (liftRoundSymmetricFrames s gpath hround hGram (t, u)) ∈
    orthonormalPositiveFrames (gpath t)
  rw [liftRoundSymmetricFrames_projection]
  exact (symmetricMetricFrame (gpath t) (s.projection u.val)).property

theorem liftRoundSymmetricFrames_point :
    (s.projection (liftRoundSymmetricFrames s gpath hround hGram (t, u))).point =
      (s.projection u.val).point :=
  (congrArg PositiveFrame.point (liftRoundSymmetricFrames_projection s gpath hround hGram t u)).trans
    (symmetricMetricFrame_point (gpath t) (s.projection u.val))

end SmoothPoincare.Master3.RealTime
