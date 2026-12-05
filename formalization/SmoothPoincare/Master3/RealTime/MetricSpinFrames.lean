import SmoothPoincare.Master3.SpinHost
import DifferentialGeometry.Geometry.Metric.Basic

/-! # Metric spin frame covers (F3-RTS-B02.frames)

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. The frame
comparison preceding `eq:transport` of `inertial_twistor_energy.tex`
(SHA-256 prefix `8cddb6a89115`, checkout `1c7c4dc8b301`) uses the spin
lift of an orthonormal frame family. This module checks the covering and
continuous lifting steps for a supplied family of frames.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Set
open scoped Manifold ContinuousMap

namespace SmoothPoincare.Master3.RealTime

variable {V : ConnectedClosedOrientedManifold.{0} 4}

/-- Positive orthonormal frames for the metric, represented by their tangent
bases dual to the corresponding orthonormal coframes. -/
def orthonormalPositiveFrames (g : SmoothRiemannianMetric (𝓡 4) V.Carrier) :
    Set (PositiveFrame V) :=
  {a | ∀ i j, g.inner a.point (a.basis i) (a.basis j) = if i = j then 1 else 0}

/-- Spin frames over the metric's positive orthonormal frames. -/
def metricSpinFrames (s : SpinLift V) (g : SmoothRiemannianMetric (𝓡 4) V.Carrier) :
    Set s.Total :=
  s.projection ⁻¹' orthonormalPositiveFrames g

/-- The spin cover restricted to positive orthonormal frames. -/
def metricSpinFrameProjection (s : SpinLift V)
    (g : SmoothRiemannianMetric (𝓡 4) V.Carrier) :
    metricSpinFrames s g → orthonormalPositiveFrames g :=
  (orthonormalPositiveFrames g).restrictPreimage s.projection

theorem metricSpinFrameProjection_covering (s : SpinLift V)
    (g : SmoothRiemannianMetric (𝓡 4) V.Carrier) :
    IsCoveringMap (metricSpinFrameProjection s g) :=
  s.covering.restrictPreimage (orthonormalPositiveFrames g)

/-- Restriction preserves the two sheets over every positive orthonormal frame. -/
theorem metricSpinFrameProjection_twoSheets (s : SpinLift V)
    (g : SmoothRiemannianMetric (𝓡 4) V.Carrier) (a : orthonormalPositiveFrames g) :
    Nat.card (metricSpinFrameProjection s g ⁻¹' {a}) = 2 := by
  have restrictFiber (u : s.Total) (hu : s.projection u = a.val) :
      u ∈ metricSpinFrames s g := by
    change s.projection u ∈ orthonormalPositiveFrames g
    rw [hu]
    exact a.property
  let e : (metricSpinFrameProjection s g ⁻¹' {a}) ≃ (s.projection ⁻¹' {a.val}) :=
    { toFun := fun u => ⟨u.val.val, congrArg Subtype.val
        (show metricSpinFrameProjection s g u.val = a from u.property)⟩
      invFun := fun u => ⟨⟨u.val, restrictFiber u.val u.property⟩, Subtype.ext u.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  exact (Nat.card_congr e).trans (s.twoSheets a)

section Family

variable (s : SpinLift V) (gpath : unitInterval → SmoothRiemannianMetric (𝓡 4) V.Carrier)
variable (b : C(unitInterval × metricSpinFrames s (gpath 0), PositiveFrame V))
variable (hzero : ∀ u, b (0, u) = s.projection u.val)

/-- Lift the continuous frame family from the inclusion of the initial
metric spin frames. -/
def liftMetricSpinFrameFamily : C(unitInterval × metricSpinFrames s (gpath 0), s.Total) :=
  s.covering.liftHomotopy b (ContinuousMap.subtypeVal _) hzero

/-- The lift projects to the given family, agrees with the initial frames,
and preserves their metric and basepoint constraints at every time. -/
theorem liftMetricSpinFrameFamily_spec
    (horth : ∀ t u, b (t, u) ∈ orthonormalPositiveFrames (gpath t))
    (hpoint : ∀ t u, (b (t, u)).point = (s.projection u.val).point) :
    let B := liftMetricSpinFrameFamily s gpath b hzero
    (∀ t u, s.projection (B (t, u)) = b (t, u)) ∧
      (∀ u, B (0, u) = u.val) ∧
      (∀ t u, B (t, u) ∈ metricSpinFrames s (gpath t)) ∧
      (∀ t u, (s.projection (B (t, u))).point = (s.projection u.val).point) := by
  let incl := ContinuousMap.subtypeVal (metricSpinFrames s (gpath 0))
  have hprojection (t : unitInterval) (u : metricSpinFrames s (gpath 0)) :
      s.projection (liftMetricSpinFrameFamily s gpath b hzero (t, u)) = b (t, u) :=
    congr_fun (s.covering.liftHomotopy_lifts b incl hzero) (t, u)
  refine ⟨hprojection, s.covering.liftHomotopy_zero b incl hzero, ?_, ?_⟩
  · intro t u
    change s.projection (liftMetricSpinFrameFamily s gpath b hzero (t, u)) ∈
      orthonormalPositiveFrames (gpath t)
    rw [hprojection]
    exact horth t u
  · intro t u
    exact (congrArg PositiveFrame.point (hprojection t u)).trans (hpoint t u)

end Family

end SmoothPoincare.Master3.RealTime
