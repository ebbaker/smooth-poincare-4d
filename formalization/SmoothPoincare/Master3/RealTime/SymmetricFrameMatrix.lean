import Mathlib.Analysis.Matrix.Order

/-! # Symmetric frame comparison at one point (F3-RTS-B02.matrix)

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. At the input
cut `1c7c4dc8b301`, the geometric formula is Bourguignon–Gauduchon (1992),
Proposition 1.1, in a reference orthonormal frame at a marked point.
The comparison below is pointwise on real matrices.
-/

namespace SmoothPoincare.Master3.RealTime

open scoped MatrixOrder

/-- The inverse positive square root of the metric matrix in the reference
orthonormal frame. -/
noncomputable def symmetricFrameMatrix (G : Matrix (Fin 4) (Fin 4) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  (CFC.sqrt G)⁻¹

/-- For a positive definite metric matrix, the comparison is symmetric and
positive definite and carries the reference frame to a positively oriented
orthonormal frame for the new metric. -/
theorem symmetricFrameMatrix_spec (G : Matrix (Fin 4) (Fin 4) ℝ) (hG : G.PosDef) :
    let B := symmetricFrameMatrix G
    B.IsSymm ∧ B.PosDef ∧ 0 < B.det ∧ B.transpose * G * B = 1 := by
  let A := CFC.sqrt G
  have hAsq : A * A = G := by
    simpa only [A, pow_two] using CFC.sq_sqrt G hG.posSemidef.nonneg
  have hAdet : 0 < A.det := by
    change 0 < (CFC.sqrt G).det
    rw [hG.posSemidef.det_sqrt, RCLike.sqrt_real]
    exact Real.sqrt_pos.2 hG.det_pos
  have hAsemidef : A.PosSemidef := Matrix.nonneg_iff_posSemidef.mp (CFC.sqrt_nonneg G)
  have hA : A.PosDef := hAsemidef.posDef_iff_det_ne_zero.mpr hAdet.ne'
  have hAunit : IsUnit A.det := A.isUnit_iff_isUnit_det.mp hA.isUnit
  have hB : (A⁻¹).PosDef := hA.inv
  have hBsymm : (A⁻¹).IsSymm := hB.isHermitian.isSymm
  change (A⁻¹).IsSymm ∧ (A⁻¹).PosDef ∧ 0 < (A⁻¹).det ∧ (A⁻¹).transpose * G * A⁻¹ = 1
  refine ⟨hBsymm, hB, hB.det_pos, ?_⟩
  rw [hBsymm.eq, ← hAsq]
  calc
    A⁻¹ * (A * A) * A⁻¹ = (A⁻¹ * A) * (A * A⁻¹) := by simp only [mul_assoc]
    _ = 1 := by rw [Matrix.nonsing_inv_mul A hAunit, Matrix.mul_nonsing_inv A hAunit, one_mul]

/-- The comparison at the reference metric is the identity. -/
theorem symmetricFrameMatrix_one : symmetricFrameMatrix 1 = 1 := by
  simp [symmetricFrameMatrix, CFC.sqrt_one]

end SmoothPoincare.Master3.RealTime
