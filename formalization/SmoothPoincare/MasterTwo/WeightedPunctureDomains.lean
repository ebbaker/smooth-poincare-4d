import SmoothPoincare.MasterTwo.WeightedPoleOperator
import SmoothPoincare.MasterTwo.WeightedEndDomains
import SmoothPoincare.MasterTwo.PositiveNormalPoleChart
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.Frame
import DifferentialGeometry.Analysis.Integration.Measure.Riemannian.Invariance

/-! # Weighted smooth data and the weak adjoint equation on the original puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
The end radius agrees with inverse coordinate radius in a deleted neighborhood.
The metric is constructed from this one radius. The adjoint null equation tests
compactly supported smooth one-forms against physical Riemannian volume. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Metric
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Integral.Measure MeasureTheory Set Filter
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

/-- One positive smooth global radius on the puncture matching the original marked chart. -/
structure MarkedEndRadius (C : SmoothPoleChart I M p) where
  radius : poleOpen p → ℝ
  positive : ∀ x, 0 < radius x
  smooth : ContMDiff I 𝓘(ℝ) ∞ radius
  at_pole : ∀ᶠ x in comap (fun x : poleOpen p => (x : M)) (𝓝 p),
    radius x = ‖C.chart x.val‖⁻¹

variable {I} {C : SmoothPoleChart I M p}

/-- The conformal log factor gives h = r⁴g everywhere for this extension of r. -/
def MarkedEndRadius.logFactor (e : MarkedEndRadius I C) (x : poleOpen p) : ℝ :=
  2 * Real.log (e.radius x)

omit [IsManifold I ∞ M] [I.Boundaryless] in
theorem MarkedEndRadius.smooth_logFactor (e : MarkedEndRadius I C) :
    ContMDiff I 𝓘(ℝ) ∞ e.logFactor := by
  intro x
  exact contMDiffAt_const.mul ((Real.contDiffAt_log.mpr (e.positive x).ne').contMDiffAt.comp x (e.smooth x))

omit [I.Boundaryless] in
theorem MarkedEndRadius.metric_inner (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (x : poleOpen p) (v w : TangentSpace I x) :
    (poleEndMetric I g p e.logFactor e.smooth_logFactor).inner x v w =
      e.radius x ^ 4 * (g.restrictOpen (poleOpen p)).inner x v w := by
  rw [poleEndMetric, conformalMetricOfContDiff_inner]
  congr 1
  rw [MarkedEndRadius.logFactor, show 2 * (2 * Real.log (e.radius x)) =
    (4 : ℕ) * Real.log (e.radius x) by ring, Real.exp_nat_mul, Real.exp_log (e.positive x)]

variable (I)

private local instance : MeasurableSpace (poleOpen p) := borel _
variable [SigmaCompactSpace (poleOpen p)]

/-- Finite W¹,²δ norm of a given smooth potential, using its Levi-Civita derivative.
The Sobolev space in the Fredholm statement completes compactly supported potentials. -/
def HasFinitePoleGaugeSobolevNorm (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1) : Prop :=
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let μ := riemannianVolumeMeasure I (poleOpen p) h
  let v := polePotentialSharp I h a
  let cov := leviCivitaConnectionOfMetric (I := I) h
  WeightedEndL2 μ e.radius 0 δ (fun x => Real.sqrt (h.inner x (v x) (v x))) ∧
    WeightedEndL2 μ e.radius 0 (δ - 1) (fun x => Real.sqrt
      (∑ j, let w := cov v x (normalBasis h x j); h.inner x w w))

/-- An h-volume-pairing representative of the weak adjoint kernel. It has the
dual target weight, negative chirality, and annihilates the differential expression
on every smooth compactly supported potential. No derivative of the representative
or unproved adjoint regularity enters the definition. -/
def IsPoleGaugeWeakAdjointNull (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm) : Prop :=
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let μ := riemannianVolumeMeasure I (poleOpen p) h
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  (∀ᵐ x ∂μ, (t x).formStar (β x) = -β x) ∧
  AEStronglyMeasurable f μ ∧
  (∀ b : DifferentialForm I (poleOpen p) 2, AEStronglyMeasurable
    (fun x => (t x).formMetric (β x) (b x)) μ) ∧
  WeightedEndL2 μ e.radius 0 (endAdjointWeight δ)
    (fun x => Real.sqrt (f x ^ 2 + (t x).formMetric (β x) (β x))) ∧
  ∀ a : DifferentialForm I (poleOpen p) 1, IsCompact (closure {x | a x ≠ 0}) →
    let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a
    let pairing := fun x => (u x).1 * f x + (t x).formMetric (u x).2 (β x)
    Integrable pairing μ ∧ ∫ x, pairing x ∂μ = 0

end SmoothPoincare.MasterTwo
