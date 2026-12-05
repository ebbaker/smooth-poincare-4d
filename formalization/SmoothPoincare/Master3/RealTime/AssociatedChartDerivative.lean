import SmoothPoincare.Master3.RealTime.MarkedHalfSpinCoordinates

/-! # Associated covariant derivative from quaternion coefficients

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). F3-RTS-E-COV revision 1 at `efd244b627af`, using the M2
marked atlas and its half-spin coordinates. The issue specifies `gpt-6.2-sol`
/ ultra. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry
`788efe978944`.

In the chosen marked frame at each point, the real covariant derivative is
the derivative of the quaternion coordinates plus left multiplication by the
supplied one-form coefficient. The construction assumes these coefficients.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped ContDiff Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "F" => EuclideanSpace ℂ (Fin 2)
local notation "I₄" => 𝓡 4

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric I₄ V.Carrier}
variable {ρ : ContRepresentation ℝ SpinPair F}

local notation "S" => metricSpinAssociatedFiber s g ρ

/-- Evaluation of an associated value in the chosen quaternion frame. -/
def MarkedMetricSection.spinorEvaluation {U : Opens V.Carrier}
    (a : MarkedMetricSection s g U) (x : V.Carrier) : S x ≃L[ℝ] ℍ :=
  (ρ.toRepresentation.evalContinuousLinearEquiv (fun p => (ρ p).continuous)
    (a.trivialization.principalSection x)).trans
      complexHalfSpinCoordinates.symm.toContinuousLinearEquiv

@[simp] theorem MarkedMetricSection.spinorEvaluation_apply {U : Opens V.Carrier}
    (a : MarkedMetricSection s g U) (σ : ∀ x, S x) (x : V.Carrier) :
    a.spinorEvaluation x (σ x) = a.spinorValue σ x := rfl

/-- Real associated covariant derivative from a marked chart and a quaternion one-form at
each point. -/
def associatedChartDerivative
    (hρ : ContMDiff spinPairModel 𝓘(ℝ, F →L[ℝ] F) ∞ (fun p => ρ p))
    (domain : V.Carrier → Opens V.Carrier)
    (chart : ∀ x, MarkedMetricSection s g (domain x)) (hchart : ∀ x, x ∈ domain x)
    (coefficient : ∀ x : V.Carrier, TangentSpace I₄ x →L[ℝ] ℍ) :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    CovariantDerivative I₄ F S := by
  letI := metricSpinAssociatedTopology s g ρ hρ
  letI := metricSpinAssociatedFiberBundle s g ρ hρ
  let ev (x : V.Carrier) := (chart x).spinorEvaluation (ρ := ρ) x
  let D (σ : ∀ x, S x) (x : V.Carrier) : TangentSpace I₄ x →L[ℝ] ℍ :=
    mvfderiv I₄ ((chart x).spinorValue σ) x +
      ((ContinuousLinearMap.mul ℝ ℍ).flip ((chart x).spinorValue σ x)).comp (coefficient x)
  refine ⟨fun σ x => (ev x).symm.toContinuousLinearMap.comp (D σ x), ?_⟩
  constructor
  · intro σ τ x hσ hτ _
    have hσ' := (chart x).mdifferentiableAt_spinorValue hρ (hchart x) hσ
    have hτ' := (chart x).mdifferentiableAt_spinorValue hρ (hchart x) hτ
    have hadd : (chart x).spinorValue (σ + τ) = (chart x).spinorValue σ +
        (chart x).spinorValue τ := by
      funext y
      exact ((chart x).spinorEvaluation y).map_add (σ y) (τ y)
    apply ContinuousLinearMap.ext
    intro X
    apply (ev x).injective
    simp only [ContinuousLinearMap.comp_apply, add_apply,
      ContinuousLinearEquiv.coe_coe, ContinuousLinearEquiv.map_add,
      ContinuousLinearEquiv.apply_symm_apply, D,
      hadd, mvfderiv_add hσ' hτ', Pi.add_apply, ContinuousLinearMap.flip_apply,
      ContinuousLinearMap.mul_apply', mul_add]
    abel
  · intro σ f x hσ hf _
    have hσ' := (chart x).mdifferentiableAt_spinorValue hρ (hchart x) hσ
    have hsmul : (chart x).spinorValue (fun y => f y • σ y) =
        fun y => f y • (chart x).spinorValue σ y := by
      funext y
      exact ((chart x).spinorEvaluation y).map_smul (f y) (σ y)
    apply ContinuousLinearMap.ext
    intro X
    apply (ev x).injective
    simp only [ContinuousLinearMap.comp_apply, add_apply, smul_apply,
      ContinuousLinearMap.smulRight_apply,
      ContinuousLinearEquiv.coe_coe, ContinuousLinearEquiv.map_add,
      ContinuousLinearEquiv.map_smul, ContinuousLinearEquiv.apply_symm_apply,
      D, ContinuousLinearMap.flip_apply, ContinuousLinearMap.mul_apply']
    change mvfderiv I₄ ((chart x).spinorValue (fun y => f y • σ y)) x X +
        coefficient x X * (chart x).spinorValue (fun y => f y • σ y) x =
      f x • (mvfderiv I₄ ((chart x).spinorValue σ) x X +
        coefficient x X * (chart x).spinorValue σ x) +
      mvfderiv I₄ f x X • (chart x).spinorValue σ x
    rw [hsmul, mvfderiv_fun_smul hf hσ']
    simp only [add_apply, smul_apply, ContinuousLinearMap.smulRight_apply, mul_smul_comm, smul_add]
    abel

/-- Evaluation of the derivative in its selected chart recovers the coordinate formula. -/
theorem associatedChartDerivative_eval
    (hρ : ContMDiff spinPairModel 𝓘(ℝ, F →L[ℝ] F) ∞ (fun p => ρ p))
    (domain : V.Carrier → Opens V.Carrier)
    (chart : ∀ x, MarkedMetricSection s g (domain x)) (hchart : ∀ x, x ∈ domain x)
    (coefficient : ∀ x : V.Carrier, TangentSpace I₄ x →L[ℝ] ℍ)
    (σ : ∀ x, S x) (x : V.Carrier)
    (X : TangentSpace I₄ x) :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    (chart x).spinorEvaluation x (associatedChartDerivative hρ domain chart hchart coefficient σ x X) =
      mvfderiv I₄ ((chart x).spinorValue σ) x X + coefficient x X * (chart x).spinorValue σ x :=
  ContinuousLinearEquiv.apply_symm_apply _ _

end SmoothPoincare.Master3.RealTime
