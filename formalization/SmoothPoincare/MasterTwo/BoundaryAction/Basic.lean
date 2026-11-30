import DifferentialGeometry.Analysis.ODE.Flow.IntegralCurveTransport
import DifferentialGeometry.Tensor.Exterior.Basic
import Mathlib.Dynamics.Flow
import Mathlib.Geometry.Manifold.ContMDiffMap
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.LinearAlgebra.Orientation
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.MeasureTheory.Measure.Prokhorov

/-! # Physical time on one enclosing boundary

M2F-06-B01, prepared for Edward B. Baker III on 30 November 2026 with OpenAI Codex
assistance. The geometric supplier restricts the ambient primitive and supplies the
orientation of the actual compact inside. The variational formula and common-time criterion below specify the
analytic conclusions proved in the public BoundaryAction module.
-/

noncomputable section

open DifferentialGeometry Filter MeasureTheory Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo.BoundaryAction

variable {H : Type*} [TopologicalSpace H]

/-- The fixed-point conditions for pushforward in every real time slice. -/
def invariantProbabilities [MeasurableSpace H] (φ : Flow ℝ H) : Set (ProbabilityMeasure H) :=
  {μ | ∀ s : ℝ, μ.map (φ s) = μ}

theorem isClosed_invariantProbabilities [MeasurableSpace H] [BorelSpace H]
    [T2Space (ProbabilityMeasure H)] (φ : Flow ℝ H) :
    IsClosed (invariantProbabilities φ) := by
  change IsClosed {μ : ProbabilityMeasure H | ∀ s : ℝ, μ.map (φ s) = μ}
  rw [Set.ofPred_forall]
  exact isClosed_iInter fun s =>
    isClosed_eq (ProbabilityMeasure.continuous_map (φ.continuous_toFun s)) continuous_id

theorem isCompact_invariantProbabilities [CompactSpace H] [T2Space H]
    [MeasurableSpace H] [BorelSpace H] [T2Space (ProbabilityMeasure H)] (φ : Flow ℝ H) :
    IsCompact (invariantProbabilities φ) :=
  (isClosed_invariantProbabilities φ).isCompact

/-- Uniform elapsed time on (0,T], pushed along the orbit through x. -/
def occupation [MeasurableSpace H] (φ : Flow ℝ H) (T : {r : ℝ // 0 < r}) (x : H) :
    ProbabilityMeasure H :=
  let time : FiniteMeasure ℝ := ⟨volume.restrict (Ioc 0 T.val), inferInstance⟩
  time.normalize.map (fun t => φ t x)

/-- Signed integral from x to φ T x. Division by T is done only for the mean. -/
def segmentAction (φ : Flow ℝ H) (g : H → ℝ) (T : ℝ) (x : H) : ℝ :=
  ∫ t in 0..T, g (φ t x)

theorem segmentAction_const (φ : Flow ℝ H) (c T : ℝ) (x : H) :
    segmentAction φ (fun _ => c) T x = T * c := by
  simp [segmentAction]

/-- The time weight vanishes at the terminal endpoint. -/
def weightedGauge (φ : Flow ℝ H) (g : H → ℝ) (T : ℝ) (x : H) : ℝ :=
  (∫ t in 0..T, (T - t) * g (φ t x)) / T

variable (H) [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]

/-- Boundary data after pullback to the given H. At application, `outward` is the
boundary orientation, `primitive` is the pullback of the ambient primitive, and the
exterior derivative is the pullback of the original two-form. -/
structure PhysicalBoundary where
  outward : (x : H) → Orientation ℝ (TangentSpace (𝓡 3) x) (Fin 3)
  vol : DifferentialForm (𝓡 3) H 3
  vol_pos : ∀ x (e : Module.Basis (Fin 3) ℝ (TangentSpace (𝓡 3) x)),
    e.orientation = outward x → 0 < vol x e
  primitive : DifferentialForm (𝓡 3) H 1
  field : ContMDiffSection (𝓡 3) (EuclideanSpace ℝ (Fin 3)) ∞ (TangentSpace (𝓡 3) : H → Type _)
  field_ne_zero : ∀ x, field x ≠ 0
  clock : ∀ x (u w : TangentSpace (𝓡 3) x),
    vol x ![field x, u, w] = DifferentialForm.exteriorDerivative primitive x ![u, w]
  flow : Flow ℝ H
  smooth_flow : ContMDiff (𝓘(ℝ, ℝ).prod (𝓡 3)) (𝓡 3) ∞ (fun p : ℝ × H => flow p.1 p.2)
  orbit : ∀ x : H, IsMIntegralCurve (I := 𝓡 3) (fun t => flow t x) field

variable {H} (D : PhysicalBoundary H)

/-- Evaluation of the specified primitive in physical time. -/
def observable (x : H) : ℝ := D.primitive x (fun _ => D.field x)

/-- The derivative of a smooth scalar along the same field that generates the flow. -/
def generator (f : H → ℝ) (x : H) : ℝ :=
  mfderiv (𝓡 3) 𝓘(ℝ, ℝ) f x (D.field x)

/-- This chain rule identifies the clock used by the gauge and by the orbit integral. -/
theorem hasDerivAt_orbit (f : C^∞⟮𝓡 3, H; ℝ⟯) (x : H) (t : ℝ) :
    HasDerivAt (fun r => f (D.flow r x)) (generator D f (D.flow t x)) t :=
  Analysis.ODE.hasDerivAt_df_comp_integralCurve f f.contMDiff D.field (D.orbit x) t

/-- Exact-gauge contribution to an open segment, in its original time orientation. -/
theorem segmentAction_generator (f : C^∞⟮𝓡 3, H; ℝ⟯) (T : ℝ) (x : H) :
    segmentAction D.flow (generator D f) T x = f (D.flow T x) - f x := by
  have hs : ContDiff ℝ ∞ (fun t : ℝ => f (D.flow t x)) :=
    (f.contMDiff.comp (D.smooth_flow.comp
      (contMDiff_id.prodMk (contMDiff_const (c := x))))).contDiff
  have hc : Continuous (fun t => generator D f (D.flow t x)) := by
    have heq : deriv (fun t => f (D.flow t x)) = (fun t => generator D f (D.flow t x)) :=
      funext fun t => (hasDerivAt_orbit D f x t).deriv
    rw [← heq]
    exact hs.continuous_deriv (by simp)
  simpa [segmentAction] using intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => hasDerivAt_orbit D f x t) (hc.intervalIntegrable 0 T)

variable [MeasurableSpace H]

/-- First E01 statement. Both conjuncts use the flow of the supplied outward clock. -/
def CommonTimeAndGauge : Prop :=
  ((∀ μ : invariantProbabilities D.flow, 0 < ∫ x, observable D x ∂(μ.val : Measure H)) ↔
    ∃ T : ℝ, 0 < T ∧ ∀ x, 0 < segmentAction D.flow (observable D) T x) ∧
  (∀ T : ℝ, 0 < T →
    let f := weightedGauge D.flow (observable D) T
    ContMDiff (𝓡 3) 𝓘(ℝ, ℝ) ∞ f ∧
      ∀ x, observable D x + generator D f x = segmentAction D.flow (observable D) T x / T)

/-- The infimum used by E01. Attainment is part of its target. -/
def leastAction : ℝ :=
  ⨅ μ : invariantProbabilities D.flow, ∫ x, observable D x ∂(μ.val : Measure H)

/-- Target of E01 on a nonempty compact metrizable Borel boundary. -/
def VariationalFormula : Prop :=
  (∃ μ : invariantProbabilities D.flow, (∫ x, observable D x ∂(μ.val : Measure H)) = leastAction D) ∧
  Tendsto (fun T : ℝ => ⨅ x : H, segmentAction D.flow (observable D) T x / T)
    atTop (𝓝 (leastAction D)) ∧
  (⨆ f : C^∞⟮𝓡 3, H; ℝ⟯, ⨅ x : H, observable D x + generator D f x) = leastAction D

end SmoothPoincare.MasterTwo.BoundaryAction
