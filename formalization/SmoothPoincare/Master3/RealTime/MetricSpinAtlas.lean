import SmoothPoincare.Master3.RealTime.MarkedMetricCharts
import SmoothPoincare.Master3.RealTime.MetricRotationCoefficients
import SmoothPoincare.Master3.RealTime.SmoothSpinOverlap
import SmoothPoincare.Master3.RealTime.SpinPairManifold
import SmoothPoincare.Master3.RealTime.HalfSpinFrameAction

/-! # The smooth right principal atlas on the given metric spin cover

For Edward B. Baker III with OpenAI Codex gpt-6.2-astra / ultra, 4 December 2026
(America/New_York). F3-RTS-B02, checkout 4181028aab6d with M1. The changes
of chart below act on the stereographic product model of Spin(4). The projected
columns are vectors in the actual tangent bundle on the fixed carrier.
-/

noncomputable section
set_option autoImplicit false
open DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff ContinuousMap Quaternion
namespace SmoothPoincare.Master3.RealTime

open SpinFour FirstOrderTwistor
variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric (𝓡 4) V.Carrier}
variable {U W D : Opens V.Carrier}

namespace MarkedMetricSection

/-- Restriction uses the same points of the original marked cover. -/
def restrict (a : MarkedMetricSection s g U) (h : D ≤ U) : MarkedMetricSection s g D where
  lift := a.lift.comp ⟨Set.inclusion h, continuous_inclusion h⟩
  base_lift x := a.base_lift (Set.inclusion h x)
  columns i := (a.columns i).comp (contMDiff_inclusion h)

/-- The group element taking the first marked section to the second on the overlap. -/
def transition (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W) :
    C(↥(U ⊓ W),SpinPair) :=
  markedSpinTransition s g (a.restrict inf_le_left).lift (b.restrict inf_le_right).lift
    (fun x => ((b.restrict inf_le_right).base_lift x).trans ((a.restrict inf_le_left).base_lift x).symm)

theorem transition_spec (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) :
    metricSpinRotate s g (a.lift (Set.inclusion inf_le_left x)) (a.transition b x) =
      b.lift (Set.inclusion inf_le_right x) := by
  exact markedSpinTransition_spec s g (a.restrict inf_le_left).lift (b.restrict inf_le_right).lift
    (fun y => ((b.restrict inf_le_right).base_lift y).trans ((a.restrict inf_le_left).base_lift y).symm) x

/-- The transition's covered quaternion action changes the actual positive orthonormal bases. -/
theorem transition_projection (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) :
    Cap.changeFrame (s.projection (a.lift (Set.inclusion inf_le_left x)).val)
      (inCoordinates (rotationProjection (a.transition b x))) =
      s.projection (b.lift (Set.inclusion inf_le_right x)).val :=
  (metricSpinRotate_projection s g _ _).symm.trans
    (congrArg (fun u => s.projection (u : metricSpinFrames s g).val) (a.transition_spec b x))

theorem contMDiff_transition (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W) :
    ContMDiff (𝓡 4) spinPairModel ∞ (a.transition b) := by
  let A := a.restrict (D := U ⊓ W) inf_le_left
  let B := b.restrict (D := U ⊓ W) inf_le_right
  have hcol := contMDiff_spinAction_of_metricFrames g
    (fun x => metricSpinFrameProjection s g (A.lift x))
    (fun x => metricSpinFrameProjection s g (B.lift x))
    A.base_lift B.base_lift A.columns B.columns (a.transition b) (a.transition_projection b)
  have h (x : ↥(U ⊓ W)) := contMDiffAt_spinPair_components (a.transition b).continuous.continuousAt
    (hcol 1 x) (hcol axisI x) (hcol axisJ x) (hcol axisK x)
  exact contMDiff_spinPair_of_components (fun x => (h x).1) (fun x => (h x).2)

/-- The change from b-coordinates to a-coordinates is left multiplication by the transition.
Both sides here evaluate in the original restricted spin cover. -/
theorem chart_change (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) (p : SpinPair) :
    (a.chart.symm (Set.inclusion inf_le_left x, a.transition b x * p)).val =
      (b.chart.symm (Set.inclusion inf_le_right x,p)).val := by
  rw [chart_symm_val, chart_symm_val, ← metricSpinRotate_mul, transition_spec]

theorem contMDiff_chart_change (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W) :
    ContMDiff ((𝓡 4).prod spinPairModel) ((𝓡 4).prod spinPairModel) ∞
      (fun z : ↥(U ⊓ W) × SpinPair => (z.1,a.transition b z.1 * z.2)) :=
  contMDiff_fst.prodMk (((a.contMDiff_transition b).comp contMDiff_fst).mul contMDiff_snd)

/-- The sign cocycle holds pointwise on the whole triple overlap. -/
theorem transition_cocycle (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (c : MarkedMetricSection s g D) (x : V.Carrier) (hu : x ∈ U) (hw : x ∈ W) (hd : x ∈ D) :
    a.transition b ⟨x,hu,hw⟩ * b.transition c ⟨x,hw,hd⟩ = a.transition c ⟨x,hu,hd⟩ := by
  apply metricSpinRotate_injective s g (a.lift ⟨x,hu⟩)
  rw [← metricSpinRotate_mul]
  exact (congrArg (fun u => metricSpinRotate s g u (b.transition c ⟨x,hw,hd⟩))
    (a.transition_spec b ⟨x,hu,hw⟩)).trans
      ((b.transition_spec c ⟨x,hw,hd⟩).trans (a.transition_spec c ⟨x,hu,hd⟩).symm)

theorem transition_self (a : MarkedMetricSection s g U) (x : ↥(U ⊓ U)) :
    a.transition a x = 1 := by
  apply metricSpinRotate_injective s g (a.lift (Set.inclusion inf_le_left x))
  rw [metricSpinRotate_one, transition_spec]

theorem transition_reverse (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : V.Carrier) (hu : x ∈ U) (hw : x ∈ W) :
    b.transition a ⟨x,hw,hu⟩ = (a.transition b ⟨x,hu,hw⟩)⁻¹ := by
  have h := a.transition_cocycle b a x hu hw hu
  rw [transition_self] at h
  exact eq_inv_of_mul_eq_one_right h

/-- The two half-spin transformations glue the graded Clifford action on this overlap. -/
theorem transition_clifford (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) (v : Fin 4 → ℝ) (ψ : GradedSpinFiber) :
    gradedSpinClifford ((inCoordinates (rotationProjection (a.transition b x))).1
        (WithLp.toLp 2 v)).ofLp (gradedHalfSpinAction (a.transition b x) ψ) =
      gradedHalfSpinAction (a.transition b x) (gradedSpinClifford v ψ) :=
  gradedSpinClifford_intertwines_halfSpinAction _ _ _

end MarkedMetricSection
end SmoothPoincare.Master3.RealTime
