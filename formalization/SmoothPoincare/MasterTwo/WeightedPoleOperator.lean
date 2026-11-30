import SmoothPoincare.MasterTwo.MarkedPoleSpace
import SmoothPoincare.MasterTwo.ConformalHodgeContract
import DifferentialGeometry.Geometry.Operator.Scalar.Calculus
import DifferentialGeometry.Geometry.Connection.LeviCivita.Koszul.Formula
import DifferentialGeometry.Geometry.Metric.Pullback.PartialDiffeomorph.OpenSubtype

/-! # The Coulomb and chiral differential expression on the marked puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
The input is an actual smooth one-form on the original puncture. The punctured
logarithmic conformal factor may grow at the missing point. Weighted completion
and the Fredholm assertion are separate from this differential expression. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Metric
  DifferentialGeometry.Geometry.Operator DifferentialGeometry.Geometry.Connection
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

/-- On the open puncture, an arbitrary smooth log factor defines the end representative. -/
def poleEndMetric (g : SmoothRiemannianMetric I M) (p : M) (φ : poleOpen p → ℝ)
    (hφ : ContMDiff I 𝓘(ℝ) ∞ φ) : SmoothRiemannianMetric I (poleOpen p) :=
  conformalMetricOfContDiff (g.restrictOpen (poleOpen p)) φ hφ

/-- Raise the actual one covector using the metric on the puncture. -/
def polePotentialSharp (h : SmoothRiemannianMetric I (poleOpen p))
    (a : DifferentialForm I (poleOpen p) 1) (z : poleOpen p) : TangentSpace I z :=
  metricSharp h z (((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ)
    (E := TangentSpace I z) (F := ℝ) (0 : Fin 1)).symm (a z)).toLinearMap)

/-- The genuine negative metric divergence of the vector dual to the input one-form. -/
def poleGaugeCodifferential (h : SmoothRiemannianMetric I (poleOpen p))
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  -divergence (I := I) (leviCivitaConnectionOfMetric (I := I) h)
    (polePotentialSharp I h a) x

/-- The normalized negative projection on the real covariant two-form fibre. -/
def PoleFibreScale.normalizedNegativePart (t : PoleFibreScale) (b : PoleTwoForm) : PoleTwoForm :=
  (Real.sqrt 2 / 2) • (b - t.formStar b)

private theorem normalizedNegativePart_negative (t : PoleFibreScale) (b : PoleTwoForm) :
    t.formStar (t.normalizedNegativePart b) = -t.normalizedNegativePart b := by
  unfold PoleFibreScale.normalizedNegativePart
  rw [map_smul, map_sub, t.formStar_formStar]
  simp only [smul_sub]
  abel

private theorem normalizedNegativePart_eq_zero (t : PoleFibreScale) (b : PoleTwoForm) :
    t.normalizedNegativePart b = 0 ↔ t.formStar b = b := by
  have hn : Real.sqrt 2 / 2 ≠ 0 := by positivity
  rw [PoleFibreScale.normalizedNegativePart, smul_eq_zero, or_iff_right hn, sub_eq_zero, eq_comm]

/-- The physical first-order expression. The second slot is √2 times the negative
projection of the actual exterior derivative in the original orientation. -/
def poleGaugeOperator (d : RiemannianHodgeContract I g ν p s) (φ : poleOpen p → ℝ)
    (hφ : ContMDiff I 𝓘(ℝ) ∞ φ) (a : DifferentialForm I (poleOpen p) 1)
    (x : poleOpen p) : ℝ × PoleTwoForm :=
  let b : PoleTwoForm := DifferentialForm.exteriorDerivative a x
  (poleGaugeCodifferential I (poleEndMetric I g p φ hφ) a x,
    (d.scale x.val).normalizedNegativePart b)

/-- At any point the independently conformally rescaled fibre computes the same second slot. -/
theorem poleGaugeOperator_snd_conformal (d : RiemannianHodgeContract I g ν p s)
    (φ : poleOpen p → ℝ) (hφ : ContMDiff I 𝓘(ℝ) ∞ φ)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    (poleGaugeOperator I d φ hφ a x).2 =
      ((d.scale x.val).conformal (φ x)).normalizedNegativePart
        (DifferentialForm.exteriorDerivative a x) := by
  simp only [poleGaugeOperator, PoleFibreScale.normalizedNegativePart,
    PoleFibreScale.conformal_formStar]

theorem poleGaugeOperator_snd_negative (d : RiemannianHodgeContract I g ν p s)
    (φ : poleOpen p → ℝ) (hφ : ContMDiff I 𝓘(ℝ) ∞ φ)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    (d.scale x.val).formStar (poleGaugeOperator I d φ hφ a x).2 =
      -(poleGaugeOperator I d φ hφ a x).2 :=
  normalizedNegativePart_negative (d.scale x.val) _

/-- The smooth null equation, before imposing a weighted domain or a condition at infinity. -/
theorem poleGaugeOperator_eq_zero_iff (d : RiemannianHodgeContract I g ν p s)
    (φ : poleOpen p → ℝ) (hφ : ContMDiff I 𝓘(ℝ) ∞ φ)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    poleGaugeOperator I d φ hφ a x = 0 ↔
    poleGaugeCodifferential I (poleEndMetric I g p φ hφ) a x = 0 ∧
    (d.scale x.val).formStar (DifferentialForm.exteriorDerivative a x) =
      DifferentialForm.exteriorDerivative a x := by
  exact (Prod.mk_eq_zero).trans (and_congr_right fun _ => normalizedNegativePart_eq_zero _ _)

end SmoothPoincare.MasterTwo
