import FirstOrderTwistor.SpinGradedClifford
import SmoothPoincare.Master3.SpinRotationCoordinates

/-! # Half-spin actions in the quaternionic frame convention

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). The F3-RTS-B02 fiber check was assigned to `gpt-6.2-sol` / ultra
by the `gpt-6.2-astra` / ultra lead at baseline `288c32d8244f`. The oriented
frame is `(1, i, j, k)`. The check is pointwise on the two quaternionic halves.
-/

set_option autoImplicit false

noncomputable section

open FirstOrderTwistor Metric
open scoped Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

/-- The left quaternion factor acts on the positive half. -/
def positiveHalfSpinAction (p : SpinPair) (z : ℍ[ℝ]) : ℍ[ℝ] := (p.1 : ℍ[ℝ]) * z

/-- The right quaternion factor acts by left multiplication on the negative half. -/
def negativeHalfSpinAction (p : SpinPair) (z : ℍ[ℝ]) : ℍ[ℝ] := (p.2 : ℍ[ℝ]) * z

/-- The diagonal graded action in the positive, negative order. -/
def gradedHalfSpinAction (p : SpinPair) (x : GradedSpinFiber) : GradedSpinFiber :=
  WithLp.toLp 2 (positiveHalfSpinAction p x.ofLp.1, negativeHalfSpinAction p x.ofLp.2)

theorem positiveHalfSpinAction_norm (p : SpinPair) (z : ℍ[ℝ]) :
    ‖positiveHalfSpinAction p z‖ = ‖z‖ := by
  simp [positiveHalfSpinAction, norm_mul, mem_sphere_zero_iff_norm.mp p.1.property]

theorem negativeHalfSpinAction_norm (p : SpinPair) (z : ℍ[ℝ]) :
    ‖negativeHalfSpinAction p z‖ = ‖z‖ := by
  simp [negativeHalfSpinAction, norm_mul, mem_sphere_zero_iff_norm.mp p.2.property]

/-- This includes the complex structure given by right multiplication by `axisI`. -/
theorem positiveHalfSpinAction_right_mul (p : SpinPair) (z u : ℍ[ℝ]) :
    positiveHalfSpinAction p (z * u) = positiveHalfSpinAction p z * u :=
  (mul_assoc _ _ _).symm

theorem negativeHalfSpinAction_right_mul (p : SpinPair) (z u : ℍ[ℝ]) :
    negativeHalfSpinAction p (z * u) = negativeHalfSpinAction p z * u :=
  (mul_assoc _ _ _).symm

@[simp] theorem gradedHalfSpinAction_one (x : GradedSpinFiber) : gradedHalfSpinAction 1 x = x := by
  apply WithLp.ofLp_injective 2
  simp [gradedHalfSpinAction, positiveHalfSpinAction, negativeHalfSpinAction]
  rfl

theorem gradedHalfSpinAction_mul (p s : SpinPair) (x : GradedSpinFiber) :
    gradedHalfSpinAction (p * s) x = gradedHalfSpinAction p (gradedHalfSpinAction s x) := by
  apply WithLp.ofLp_injective 2
  simp [gradedHalfSpinAction, positiveHalfSpinAction, negativeHalfSpinAction, mul_assoc]

/-- Changing both signs of a lift keeps the tangent rotation and negates spinors. -/
theorem gradedHalfSpinAction_neg_pair (p : SpinPair) (x : GradedSpinFiber) :
    gradedHalfSpinAction (-p.1, -p.2) x = -gradedHalfSpinAction p x := by
  apply WithLp.ofLp_injective 2
  simp [gradedHalfSpinAction, positiveHalfSpinAction, negativeHalfSpinAction]

/-- Clifford multiplication from the negative half has quaternion coefficient `v`. -/
theorem negativeFrameClifford_eq_quaternion (a : Fin 4 → ℝ) :
    frameCliffordCombination negativeCliffordVector a =
      Quaternion.linearIsometryEquivTuple.symm (WithLp.toLp 2 a) := by
  apply Quaternion.ext <;>
    norm_num [frameCliffordCombination, negativeCliffordVector, spinUnit, Fin.sum_univ_four,
      Quaternion.linearIsometryEquivTuple_symm_apply, smul_eq_mul]

/-- Clifford multiplication from the positive half has coefficient `-star v`. -/
theorem positiveFrameClifford_eq_neg_star_quaternion (a : Fin 4 → ℝ) :
    frameCliffordCombination positiveCliffordVector a =
      -star (Quaternion.linearIsometryEquivTuple.symm (WithLp.toLp 2 a)) := by
  apply Quaternion.ext <;>
    norm_num [frameCliffordCombination, positiveCliffordVector, spinUnit, Fin.sum_univ_four,
      Quaternion.linearIsometryEquivTuple_symm_apply, smul_eq_mul]

private theorem unitQuaternion_ne_zero (u : UnitQuaternion) : (u : ℍ[ℝ]) ≠ 0 := by
  intro hu
  simpa [hu] using mem_sphere_zero_iff_norm.mp u.property

/-- The actual graded Clifford operator intertwines the two half-spin actions
under the tangent rotation given by the quaternionic cover. -/
theorem gradedSpinClifford_intertwines_halfSpinAction
    (p : SpinPair) (a : Fin 4 → ℝ) (x : GradedSpinFiber) :
    gradedSpinClifford ((inCoordinates (rotationProjection p)).1 (WithLp.toLp 2 a)).ofLp
        (gradedHalfSpinAction p x) =
      gradedHalfSpinAction p (gradedSpinClifford a x) := by
  let v := Quaternion.linearIsometryEquivTuple.symm (WithLp.toLp 2 a)
  have hRotated :
      Quaternion.linearIsometryEquivTuple.symm
        ((inCoordinates (rotationProjection p)).1 (WithLp.toLp 2 a)) = spinAction p v := by
    rw [inCoordinates_apply, LinearIsometryEquiv.symm_apply_apply]
    rfl
  have hNegative : spinAction p v * (p.2 : ℍ[ℝ]) = (p.1 : ℍ[ℝ]) * v := by
    rw [spinAction, mul_assoc, inv_mul_cancel₀ (unitQuaternion_ne_zero p.2), mul_one]
  have hStar : star (spinAction p v) = (p.2 : ℍ[ℝ]) * star v * star (p.1 : ℍ[ℝ]) := by
    rw [spinAction, inv_coe_eq_star, star_mul, star_mul, star_star, mul_assoc]
  have hPositive : -star (spinAction p v) * (p.1 : ℍ[ℝ]) = (p.2 : ℍ[ℝ]) * (-star v) := by
    rw [hStar, neg_mul, mul_assoc, ← inv_coe_eq_star, inv_mul_cancel₀ (unitQuaternion_ne_zero p.1),
      mul_one, mul_neg]
  apply WithLp.ofLp_injective 2
  simp only [gradedSpinClifford_apply, gradedHalfSpinAction, WithLp.ofLp_toLp,
    negativeFrameClifford_eq_quaternion, positiveFrameClifford_eq_neg_star_quaternion,
    WithLp.toLp_ofLp, hRotated, positiveHalfSpinAction, negativeHalfSpinAction]
  change (spinAction p v * ((p.2 : ℍ[ℝ]) * x.ofLp.2),
      -star (spinAction p v) * ((p.1 : ℍ[ℝ]) * x.ofLp.1)) =
    ((p.1 : ℍ[ℝ]) * (v * x.ofLp.2), (p.2 : ℍ[ℝ]) * (-star v * x.ofLp.1))
  simp only [← mul_assoc, hNegative, hPositive]

end SmoothPoincare.Master3.RealTime
