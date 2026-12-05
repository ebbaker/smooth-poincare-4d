import SmoothPoincare.Master3.RealTime.QuaternionConnectionLift
import SmoothPoincare.Master3.SpinRotationCoordinates

/-! # Lifting the inhomogeneous orthonormal-frame transformation

For Edward B. Baker III with OpenAI Codex, 4 December 2026, F3-RTS-B02
at efd244b627af. This algebra step takes both projected action identities.
Its application to the differentiated marked transition supplies them.
-/

noncomputable section
set_option autoImplicit false
open scoped Quaternion
namespace SmoothPoincare.Master3.RealTime
open SpinFour

private abbrev Q := Quaternion.linearIsometryEquivTuple
private abbrev FourMatrix := Matrix (Fin 4) (Fin 4) ℝ

private theorem unit_ne_zero (l : UnitQuaternion) : (l : ℍ) ≠ 0 := by
  intro hz
  simpa [hz] using mem_sphere_zero_iff_norm.mp l.property

private theorem real_conjugate (l : UnitQuaternion) (a : ℍ) :
    ((l : ℍ)⁻¹ * a * l).re = a.re := by
  have hc (v w : ℍ) : (v * w).re = (w * v).re := by simp only [Quaternion.re_mul]; ring
  rw [hc, ← mul_assoc, mul_inv_cancel₀ (unit_ne_zero l), one_mul]

private theorem spinAction_gauge (p : SpinPair) (a b u w v : ℍ) :
    spinAction p ((((p.1 : ℍ)⁻¹ * a * p.1 + u) * v) -
        v * ((p.2 : ℍ)⁻¹ * b * p.2 + w)) =
      (a * spinAction p v - spinAction p v * b) + spinAction p (u * v - v * w) := by
  have hl := unit_ne_zero p.1
  have hr := unit_ne_zero p.2
  simp only [spinAction, mul_add, add_mul, mul_sub, sub_mul, mul_assoc,
    mul_inv_cancel_left₀ hl, mul_inv_cancel₀ hr, mul_one]
  abel

private theorem matrix_mul_apply (a b : FourMatrix) (v : EuclideanSpace ℝ (Fin 4)) :
    (a*b).toEuclideanLin v = a.toEuclideanLin (b.toEuclideanLin v) := by
  let b₀ := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  exact congrArg (fun L : EuclideanSpace ℝ (Fin 4) →ₗ[ℝ] EuclideanSpace ℝ (Fin 4) => L v)
    (Matrix.toLin_mul b₀ b₀ b₀ a b)

/-- The inverse quaternion Lie algebra map carries the full differentiated
matrix law to the two right-frame connection transformation laws. -/
theorem quaternionConnectionLift_gauge (k : SpinPair) (A B R dR : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : ∀ i j, A j i = -A i j) (hB : ∀ i j, B j i = -B i j)
    (hm : R * B = A * R + dR) (u w : ℍ) (hu : u.re = 0) (hw : w.re = 0)
    (hR : ∀ v : ℍ, R.toEuclideanLin (Quaternion.linearIsometryEquivTuple v) = Quaternion.linearIsometryEquivTuple (spinAction k v))
    (hd : ∀ v : ℍ, dR.toEuclideanLin (Quaternion.linearIsometryEquivTuple v) = Quaternion.linearIsometryEquivTuple (spinAction k (u * v - v * w))) :
    quaternionConnectionLift B =
      (((k.1 : ℍ)⁻¹ * (quaternionConnectionLift A).1 * k.1 + u),
       ((k.2 : ℍ)⁻¹ * (quaternionConnectionLift A).2 * k.2 + w)) := by
  apply quaternionInfinitesimalAction_injective (quaternionConnectionLift_imaginary B)
  · exact ⟨by simpa only [Quaternion.re_add, real_conjugate, hu, add_zero]
                using (quaternionConnectionLift_imaginary A).1,
           by simpa only [Quaternion.re_add, real_conjugate, hw, add_zero]
                using (quaternionConnectionLift_imaginary A).2⟩
  intro v
  apply (spinIsometry k).injective
  simp only [spinIsometry_apply, spinAction_gauge]
  apply Q.injective
  have h := congrArg (fun T : FourMatrix => T.toEuclideanLin (Q v)) hm
  simpa only [matrix_mul_apply, map_add, LinearMap.add_apply,
    ← quaternionConnectionLift_action B hB, hR, ← quaternionConnectionLift_action A hA, hd] using h

end SmoothPoincare.Master3.RealTime
