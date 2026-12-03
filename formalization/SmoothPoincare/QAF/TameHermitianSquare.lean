import SmoothPoincare.MasterTwo.EnclosingLiouvilleFrame

/-! # The pointwise Hermitian wedge-square identity

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
The six hypotheses are evaluations in a single ordered complex frame. This
pointwise calculation takes the diagonalizing basis as input.
-/

open ContinuousAlternatingMap Module
open SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

/-- The unhalved square in the ordered frame `(v, Jv, w, Jw)` is the
Hermitian determinant term plus the squared anti-invariant coefficients. -/
theorem tameHermitian_wedge_square (F : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel)
    {lambda₁ lambda₂ p q : ℝ}
    (h01 : F ![b 0, b 1] = lambda₁) (h23 : F ![b 2, b 3] = lambda₂)
    (h02 : F ![b 0, b 2] = p) (h13 : F ![b 1, b 3] = -p)
    (h03 : F ![b 0, b 3] = q) (h12 : F ![b 1, b 2] = q) :
    (F ∧[ℝ] F) b = 2 * lambda₁ * lambda₂ + 2 * (p ^ 2 + q ^ 2) := by
  rw [enclosingFrame_wedge_square, enclosingFramePfaffian, h01, h23, h02, h13, h03, h12]
  ring

/-- Strictly positive Hermitian eigenvalues give a positive square and bound
the squared anti-invariant coefficients in the same frame. -/
theorem tameHermitian_wedge_square_pos_and_antiInvariant_bound
    (F : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) {lambda₁ lambda₂ p q : ℝ}
    (h01 : F ![b 0, b 1] = lambda₁) (h23 : F ![b 2, b 3] = lambda₂)
    (h02 : F ![b 0, b 2] = p) (h13 : F ![b 1, b 3] = -p)
    (h03 : F ![b 0, b 3] = q) (h12 : F ![b 1, b 2] = q)
    (hlambda₁ : 0 < lambda₁) (hlambda₂ : 0 < lambda₂) :
    0 < (F ∧[ℝ] F) b ∧ 2 * (p ^ 2 + q ^ 2) ≤ (F ∧[ℝ] F) b := by
  rw [tameHermitian_wedge_square F b h01 h23 h02 h13 h03 h12]
  exact ⟨by positivity, le_add_of_nonneg_left (by positivity)⟩

/-- Transport the square to any other ordered basis. An orientation-preserving
change of basis multiplies the coefficient and its lower bound by a positive determinant. -/
theorem tameHermitian_wedge_square_change_basis
    (F : PoleTwoForm) (b c : Basis (Fin 4) ℝ PoleModel) {lambda₁ lambda₂ p q : ℝ}
    (h01 : F ![b 0, b 1] = lambda₁) (h23 : F ![b 2, b 3] = lambda₂)
    (h02 : F ![b 0, b 2] = p) (h13 : F ![b 1, b 3] = -p)
    (h03 : F ![b 0, b 3] = q) (h12 : F ![b 1, b 2] = q) :
    (F ∧[ℝ] F) c = (2 * lambda₁ * lambda₂ + 2 * (p ^ 2 + q ^ 2)) * b.det c := by
  let square := (F ∧[ℝ] F).toAlternatingMap
  have hdet := congrArg (fun w : PoleModel [⋀^Fin 4]→ₗ[ℝ] ℝ => w c)
    (square.eq_smul_basis_det b)
  change square c = _
  rw [hdet, AlternatingMap.smul_apply, smul_eq_mul]
  change (F ∧[ℝ] F) b * b.det c = _
  rw [tameHermitian_wedge_square F b h01 h23 h02 h13 h03 h12]

end SmoothPoincare.QAF
