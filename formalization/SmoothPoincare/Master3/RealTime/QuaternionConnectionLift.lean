import FirstOrderTwistor.SpinConnectionLift
import SmoothPoincare.Master3.SpinFourTurn

/-! # The two quaternion coefficients of a real skew connection matrix

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). F3-RTS-E-LIE revision 1 at `efd244b627af`, using the M2
marked atlas and `FirstOrderTwistor.spinConnectionLift`. The issue specifies
`gpt-6.2-sol` / ultra. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`.

Use the ordered quaternion basis `(1, i, j, k)` and the rotation `v ↦ l v r⁻¹`.
The first coefficient acts on the positive half and the second on the negative
half. Their joint infinitesimal action on tangent quaternions is `α v - v β`.
-/

set_option autoImplicit false

noncomputable section

open scoped Quaternion

namespace SmoothPoincare.Master3.RealTime

private def negativeSpinConnectionLift : Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] ℍ where
  toFun A := (1 / 2 : ℝ) • (⟨0, A 0 1 - A 2 3, A 0 2 - A 3 1, A 0 3 - A 1 2⟩ : ℍ)
  map_add' A B := by
    apply Quaternion.ext <;> simp [smul_eq_mul] <;> ring
  map_smul' r A := by
    apply Quaternion.ext <;> simp [smul_eq_mul] <;> ring

/-- The two chiral connection coefficients, extended linearly to real four-matrices. -/
def quaternionConnectionLift : Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] ℍ × ℍ :=
  FirstOrderTwistor.spinConnectionLift.prod negativeSpinConnectionLift

@[simp] theorem quaternionConnectionLift_fst (A : Matrix (Fin 4) (Fin 4) ℝ) :
    (quaternionConnectionLift A).1 = FirstOrderTwistor.spinConnectionLift A := rfl

/-- The negative coefficient uses the differences of the complementary entries. -/
theorem quaternionConnectionLift_snd (A : Matrix (Fin 4) (Fin 4) ℝ) :
    (quaternionConnectionLift A).2 =
      (1 / 2 : ℝ) • (⟨0, A 0 1 - A 2 3, A 0 2 - A 3 1, A 0 3 - A 1 2⟩ : ℍ) := rfl

/-- Both connection coefficients are imaginary. -/
theorem quaternionConnectionLift_imaginary (A : Matrix (Fin 4) (Fin 4) ℝ) :
    (quaternionConnectionLift A).1.re = 0 ∧ (quaternionConnectionLift A).2.re = 0 := by
  simp [quaternionConnectionLift, FirstOrderTwistor.spinConnectionLift, negativeSpinConnectionLift]

/-- The two coefficients of a skew matrix recover its action in quaternion coordinates. -/
theorem quaternionConnectionLift_action (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : ∀ i j, A j i = -A i j) (v : ℍ) :
    Quaternion.linearIsometryEquivTuple
        ((quaternionConnectionLift A).1 * v - v * (quaternionConnectionLift A).2) =
      A.toEuclideanLin (Quaternion.linearIsometryEquivTuple v) := by
  have hDiag (i : Fin 4) : A i i = 0 := by linarith [hA i i]
  apply PiLp.ext
  intro i
  fin_cases i <;>
    norm_num [Quaternion.linearIsometryEquivTuple_apply, Matrix.toLpLin_apply, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, quaternionConnectionLift, FirstOrderTwistor.spinConnectionLift,
      negativeSpinConnectionLift, smul_eq_mul, hDiag, hA 0 1, hA 0 2, hA 0 3,
      hA 1 2, hA 3 1, hA 2 3] <;> ring

/-- Equality of the signed action determines both imaginary coefficients. -/
theorem quaternionInfinitesimalAction_injective {p q : ℍ × ℍ}
    (hp : p.1.re = 0 ∧ p.2.re = 0) (hq : q.1.re = 0 ∧ q.2.re = 0)
    (h : ∀ v : ℍ, p.1 * v - v * p.2 = q.1 * v - v * q.2) : p = q := by
  let d := p.1 - q.1
  have hdiff : d = p.2 - q.2 := sub_eq_sub_iff_sub_eq_sub.mp (by simpa using h 1)
  have hcomm (v : ℍ) : d * v = v * d := calc
    _ = p.1 * v - q.1 * v := sub_mul ..
    _ = v * p.2 - v * q.2 := sub_eq_sub_iff_sub_eq_sub.mp (h v)
    _ = _ := by rw [hdiff, mul_sub]
  have hre : d.re = 0 := by simp [d, hp.1, hq.1]
  have hi : d.imI = 0 := by
    have he := congrArg (fun v : ℍ => v.imK) (hcomm SpinFour.axisJ)
    simp [SpinFour.axisJ] at he
    linarith
  have hj : d.imJ = 0 := by
    have he := congrArg (fun v : ℍ => v.imK) (hcomm SpinFour.axisI)
    simp [SpinFour.axisI] at he
    linarith
  have hk : d.imK = 0 := by
    have he := congrArg (fun v : ℍ => v.imJ) (hcomm SpinFour.axisI)
    simp [SpinFour.axisI] at he
    linarith
  have hz : d = 0 := by
    apply Quaternion.ext
    · exact hre
    · exact hi
    · exact hj
    · exact hk
  exact Prod.ext (sub_eq_zero.mp hz) (sub_eq_zero.mp (hdiff.symm.trans hz))

end SmoothPoincare.Master3.RealTime
