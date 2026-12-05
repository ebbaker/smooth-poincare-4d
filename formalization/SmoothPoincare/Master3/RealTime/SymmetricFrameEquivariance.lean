import SmoothPoincare.Master3.RealTime.SymmetricFrameMatrix

/-! # Orthogonal change of reference frame

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026,
using the bounded `gpt-6.2-sol` / ultra configuration at `1c7c4dc8b301`.

The pointwise symmetric frame comparison transforms by conjugation under
an orthogonal change of reference basis. This includes the changes of
positive orthonormal frame used in the Bourguignon–Gauduchon comparison.
-/

open scoped MatrixOrder

namespace SmoothPoincare.Master3.RealTime

/-- The inverse positive square root of a metric matrix commutes with
orthogonal change of reference basis. -/
theorem symmetricFrameMatrix_orthogonal_conj
    (G R : Matrix (Fin 4) (Fin 4) ℝ) (hG : G.PosDef)
    (hRtR : R.transpose * R = 1) (hRRt : R * R.transpose = 1) :
    symmetricFrameMatrix (R.transpose * G * R) =
      R.transpose * symmetricFrameMatrix G * R := by
  have hsqrt : CFC.sqrt (R.transpose * G * R) = R.transpose * CFC.sqrt G * R := by
    have hS : (CFC.sqrt G).PosSemidef :=
      Matrix.nonneg_iff_posSemidef.mp (CFC.sqrt_nonneg G)
    have hnonneg : 0 ≤ R.transpose * CFC.sqrt G * R := by
      apply Matrix.PosSemidef.nonneg
      simpa only [Matrix.conjTranspose_eq_transpose_of_trivial] using
        hS.conjTranspose_mul_mul_same R
    refine CFC.sqrt_unique ?_ hnonneg
    calc
      (R.transpose * CFC.sqrt G * R) * (R.transpose * CFC.sqrt G * R) =
          R.transpose * (CFC.sqrt G * (R * R.transpose) * CFC.sqrt G) * R := by
        simp only [mul_assoc]
      _ = R.transpose * G * R := by
        rw [hRRt, mul_one, CFC.sqrt_mul_sqrt_self G hG.posSemidef.nonneg]
  have hInvR : R⁻¹ = R.transpose := Matrix.inv_eq_right_inv hRRt
  have hInvRt : R.transpose⁻¹ = R := Matrix.inv_eq_right_inv hRtR
  unfold symmetricFrameMatrix
  rw [hsqrt]
  simp only [Matrix.mul_inv_rev, hInvR, hInvRt, mul_assoc]

end SmoothPoincare.Master3.RealTime
