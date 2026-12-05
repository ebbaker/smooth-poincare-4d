import SmoothPoincare.Master3.RealTime.MetricHalfSpinConnection

/-! # The chiral Clifford symbols and the native marked evaluations

For Edward B. Baker III with OpenAI Codex, 5 December 2026. Set 03 E01,
checkout 2e38be1099cb with M3. Master §7.2 uses the right complex structure
and orders the quaternion basis as 1,i,j,k.
-/

noncomputable section
set_option autoImplicit false
open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff Quaternion
namespace SmoothPoincare.Master3.RealTime
open SpinFour

namespace HalfSpinSide

/-- The output chirality of Clifford multiplication. -/
def opposite : HalfSpinSide → HalfSpinSide
  | .positive => .negative
  | .negative => .positive

/-- The unit factor acting on this half by left multiplication. -/
def spinFactor : HalfSpinSide → SpinPair → UnitQuaternion
  | .positive => Prod.fst
  | .negative => Prod.snd

/-- The positive-to-negative symbol is minus quaternion conjugation of the
tangent coordinate. The negative-to-positive symbol is the coordinate itself. -/
def cliffordSymbol : HalfSpinSide → ℍ →L[ℝ] ℍ
  | .positive => -(show ℍ →ₗ[ℝ] ℍ from ⟨⟨star, star_add⟩, Quaternion.star_smul⟩).toContinuousLinearMap
  | .negative => ContinuousLinearMap.id ℝ ℍ

/-- These are exactly the two graded Clifford symbols already fixed in the repository. -/
theorem cliffordSymbol_frame (v : Fin 4 → ℝ) :
    let q := Quaternion.linearIsometryEquivTuple.symm (WithLp.toLp 2 v)
    positive.cliffordSymbol q = FirstOrderTwistor.frameCliffordCombination
      FirstOrderTwistor.positiveCliffordVector v ∧
    negative.cliffordSymbol q = FirstOrderTwistor.frameCliffordCombination
      FirstOrderTwistor.negativeCliffordVector v :=
  ⟨(positiveFrameClifford_eq_neg_star_quaternion v).symm,
   (negativeFrameClifford_eq_quaternion v).symm⟩

private theorem unit_ne_zero (t : UnitQuaternion) : (t : ℍ) ≠ 0 := by
  intro h
  simpa [h] using mem_sphere_zero_iff_norm.mp t.property

theorem cliffordSymbol_equivariant (c : HalfSpinSide) (k : SpinPair) (v ψ : ℍ) :
    c.cliffordSymbol (spinAction k v) * ((c.spinFactor k : ℍ) * ψ) =
      (c.opposite.spinFactor k : ℍ) * (c.cliffordSymbol v * ψ) := by
  cases c with
  | positive =>
    change -star (spinAction k v) * ((k.1 : ℍ) * ψ) = (k.2 : ℍ) * (-star v * ψ)
    have h : star (spinAction k v) = (k.2 : ℍ) * star v * (k.1 : ℍ)⁻¹ := by
      rw [spinAction, inv_coe_eq_star, inv_coe_eq_star, star_mul, star_mul, star_star, mul_assoc]
    rw [h]
    simp only [neg_mul, mul_neg, mul_assoc, inv_mul_cancel_left₀ (unit_ne_zero k.1)]
  | negative =>
    change spinAction k v * ((k.2 : ℍ) * ψ) = (k.1 : ℍ) * (v * ψ)
    simp only [spinAction, mul_assoc, inv_mul_cancel_left₀ (unit_ne_zero k.2)]

end HalfSpinSide
variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}
variable {g : SmoothRiemannianMetric (𝓡 4) M.Carrier} {U W : Opens M.Carrier}

/-- A marked section together with an actual point of its domain. -/
structure MarkedChartAt (s : SpinLift M) (g : SmoothRiemannianMetric (𝓡 4) M.Carrier)
    (x : M.Carrier) where
  domain : Opens M.Carrier
  mem : x ∈ domain
  frame : MarkedMetricSection s g domain

/-- A choice for defining fiberwise values. Every-chart formulas remove the choice. -/
def markedChartAt (s : SpinLift M) (g : SmoothRiemannianMetric (𝓡 4) M.Carrier)
    (x : M.Carrier) : MarkedChartAt s g x :=
  let h := exists_markedMetricSection s g x
  ⟨h.choose, h.choose_spec.1, h.choose_spec.2.some⟩

/-- Pointwise transport of either actual equivariant fiber, evaluated in quaternions. -/
theorem MarkedMetricSection.spinorEvaluation_transition (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (c : HalfSpinSide) (x : ↥(U ⊓ W))
    (ψ : metricSpinAssociatedFiber s g c.representation x.val) :
    a.spinorEvaluation x.val ψ =
      (c.spinFactor (a.transition b x) : ℍ) * b.spinorEvaluation x.val ψ := by
  classical
  let σ := Function.update (fun y : M.Carrier =>
    (0 : metricSpinAssociatedFiber s g c.representation y)) x.val ψ
  have hσ : σ x.val = ψ := Function.update_self ..
  rw [← hσ, a.spinorEvaluation_apply σ, b.spinorEvaluation_apply σ]
  cases c
  · exact a.spinorValue_positive_transition b σ x
  · exact a.spinorValue_negative_transition b σ x

end SmoothPoincare.Master3.RealTime
