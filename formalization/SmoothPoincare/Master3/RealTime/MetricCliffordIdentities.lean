import SmoothPoincare.Master3.RealTime.MetricCliffordAction

/-! # Metric Clifford square and complex scalar action

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-MS-E01-COMPLEX revision 1 at `2e38be1099cb`, with the M3 connection and
the F3-MS-E01 marked tangent coordinates. The issue specifies gpt-6.2-sol / ultra.
Both square identities are pointwise on the actual associated halves for the
given Riemannian metric.
-/

set_option autoImplicit false
noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}
variable {g : SmoothRiemannianMetric (𝓡 4) M.Carrier} {U : Opens M.Carrier}

private theorem normSq_tangentQuaternion (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace (𝓡 4) x.val) :
    Quaternion.normSq (a.tangentQuaternion x X) = g.inner x.val X X := by
  rw [Quaternion.normSq_eq_norm_mul_self, ← pow_two, a.tangentQuaternion_norm_sq]

/-- Positive-to-negative Clifford multiplication followed by negative-to-positive
Clifford multiplication is minus the squared metric length. -/
theorem metricClifford_square_positive (s : SpinLift M)
    (g : SmoothRiemannianMetric (𝓡 4) M.Carrier) (x : M.Carrier)
    (X : TangentSpace (𝓡 4) x) (ψ : MetricHalfSpinFiber s g .positive x) :
    metricClifford s g .negative x X (metricClifford s g .positive x X ψ) =
      -(g.inner x X X) • ψ := by
  let b := markedChartAt s g x
  let u : b.domain := ⟨x, b.mem⟩
  let q := b.frame.tangentQuaternion u X
  let w := b.frame.spinorEvaluation x ψ
  apply (b.frame.spinorEvaluation (ρ := HalfSpinSide.positive.representation) x).injective
  erw [metricClifford_eval .negative b.frame u X, metricClifford_eval .positive b.frame u X]
  rw [(b.frame.spinorEvaluation (ρ := HalfSpinSide.positive.representation) x).map_smul
    (-(g.inner x X X)) ψ]
  change q * (-star q * w) = -(g.inner x X X) • w
  rw [← mul_assoc, mul_neg, Quaternion.self_mul_star, neg_mul, Quaternion.coe_mul_eq_smul,
    normSq_tangentQuaternion b.frame u X, neg_smul]

/-- Negative-to-positive Clifford multiplication followed by positive-to-negative
Clifford multiplication is minus the squared metric length. -/
theorem metricClifford_square_negative (s : SpinLift M)
    (g : SmoothRiemannianMetric (𝓡 4) M.Carrier) (x : M.Carrier)
    (X : TangentSpace (𝓡 4) x) (ψ : MetricHalfSpinFiber s g .negative x) :
    metricClifford s g .positive x X (metricClifford s g .negative x X ψ) =
      -(g.inner x X X) • ψ := by
  let b := markedChartAt s g x
  let u : b.domain := ⟨x, b.mem⟩
  let q := b.frame.tangentQuaternion u X
  let w := b.frame.spinorEvaluation x ψ
  apply (b.frame.spinorEvaluation (ρ := HalfSpinSide.negative.representation) x).injective
  erw [metricClifford_eval .positive b.frame u X, metricClifford_eval .negative b.frame u X]
  rw [(b.frame.spinorEvaluation (ρ := HalfSpinSide.negative.representation) x).map_smul
    (-(g.inner x X X)) ψ]
  change -star q * (q * w) = -(g.inner x X X) • w
  rw [← mul_assoc, neg_mul, Quaternion.star_mul_self, neg_mul, Quaternion.coe_mul_eq_smul,
    normSq_tangentQuaternion b.frame u X, neg_smul]

/-- Right multiplication by an embedded complex number is scalar
multiplication in the fixed M2 complex coordinates. -/
theorem complexHalfSpinCoordinates_right_complex (q : ℍ) (z : ℂ) :
    complexHalfSpinCoordinates (q * (z : ℍ)) = z • complexHalfSpinCoordinates q := by
  apply WithLp.ofLp_injective 2
  funext i
  fin_cases i <;> apply Complex.ext <;>
    simp [complexHalfSpinCoordinates_apply, smul_eq_mul, mul_comm, add_comm]

/-- Pointwise complex scalar multiplication on the native equivariant fiber. -/
def metricHalfSpinComplexSMul (c : HalfSpinSide) (x : M.Carrier)
    (z : ℂ) (ψ : MetricHalfSpinFiber s g c x) : MetricHalfSpinFiber s g c x :=
  c.representation.toRepresentation.associatedMap c.representation.toRepresentation
    (fun w => z • w) (fun k w => by
      change z • c.representation k w = c.representation k (z • w)
      cases c
      · exact (positiveComplexHalfSpinRepresentation_complex_smul k z w).symm
      · exact (negativeComplexHalfSpinRepresentation_complex_smul k z w).symm) ψ

/-- The actual pointwise complex scalar acts on quaternion values by
right multiplication in every marked chart. -/
theorem MarkedMetricSection.spinorEvaluation_complexSMul (a : MarkedMetricSection s g U)
    (c : HalfSpinSide) (x : M.Carrier) (z : ℂ) (ψ : MetricHalfSpinFiber s g c x) :
    a.spinorEvaluation x (metricHalfSpinComplexSMul c x z ψ) =
      a.spinorEvaluation x ψ * (z : ℍ) := by
  change complexHalfSpinCoordinates.symm (z • ψ (a.trivialization.principalSection x)) =
    complexHalfSpinCoordinates.symm (ψ (a.trivialization.principalSection x)) * (z : ℍ)
  apply complexHalfSpinCoordinates.injective
  rw [complexHalfSpinCoordinates.apply_symm_apply, complexHalfSpinCoordinates_right_complex,
    complexHalfSpinCoordinates.apply_symm_apply]

/-- The descended multiplication commutes with the actual complex scalars
of the two native associated fibers. -/
theorem metricClifford_complexSMul (s : SpinLift M)
    (g : SmoothRiemannianMetric (𝓡 4) M.Carrier) (c : HalfSpinSide) (x : M.Carrier)
    (X : TangentSpace (𝓡 4) x) (z : ℂ) (ψ : MetricHalfSpinFiber s g c x) :
    metricClifford s g c x X (metricHalfSpinComplexSMul c x z ψ) =
      metricHalfSpinComplexSMul c.opposite x z (metricClifford s g c x X ψ) := by
  let b := markedChartAt s g x
  let u : b.domain := ⟨x, b.mem⟩
  apply (b.frame.spinorEvaluation (ρ := c.opposite.representation) x).injective
  rw [b.frame.spinorEvaluation_complexSMul c.opposite x z,
    metricClifford_eval c b.frame u X, metricClifford_eval c b.frame u X,
    b.frame.spinorEvaluation_complexSMul c x z, mul_assoc]

end SmoothPoincare.Master3.RealTime
