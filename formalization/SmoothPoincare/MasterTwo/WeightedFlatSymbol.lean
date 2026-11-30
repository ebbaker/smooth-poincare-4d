import SmoothPoincare.MasterTwo.PoleData
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-! # The flat symbol of the weighted pole operator

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The inverted chart reverses the geometric orientation. The geometric negative
fibre therefore uses the positive coordinate basis `(01+23, 02−13, 03+12)/√2`.
The first target slot is the codifferential, with its negative divergence sign.
-/

noncomputable section

open Matrix
open scoped BigOperators

namespace SmoothPoincare.MasterTwo

/-- The real symbol with `∂ⱼ` replaced by `ξⱼ`, before inserting the Fourier `i`. -/
def flatWeightedSymbol : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ where
  toFun ξ := !![-ξ 0, -ξ 1, -ξ 2, -ξ 3;
                -ξ 1,  ξ 0, -ξ 3,  ξ 2;
                -ξ 2,  ξ 3,  ξ 0, -ξ 1;
                -ξ 3, -ξ 2,  ξ 1,  ξ 0]
  map_add' ξ η := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Pi.add_apply, Matrix.add_apply, add_comm]
  map_smul' c ξ := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Pi.smul_apply, Matrix.smul_apply, smul_eq_mul, mul_neg]

/-- The Euclidean squared length of the coordinate covector. -/
def flatWeightedNormSq (ξ : Fin 4 → ℝ) : ℝ := ∑ j, ξ j ^ 2

/-- The projection and `√2` normalization leave the signed sums of two wedge components. -/
theorem flatWeightedSymbol_mulVec (ξ a : Fin 4 → ℝ) :
    (flatWeightedSymbol ξ).mulVec a =
      ![-(∑ j, ξ j * a j),
        (ξ 0 * a 1 - ξ 1 * a 0) + (ξ 2 * a 3 - ξ 3 * a 2),
        (ξ 0 * a 2 - ξ 2 * a 0) - (ξ 1 * a 3 - ξ 3 * a 1),
        (ξ 0 * a 3 - ξ 3 * a 0) + (ξ 1 * a 2 - ξ 2 * a 1)] := by
  funext i
  fin_cases i <;>
    simp [flatWeightedSymbol, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring

/-- The transpose product on the domain is the scalar Euclidean symbol. -/
theorem flatWeightedSymbol_transpose_mul (ξ : Fin 4 → ℝ) :
    (flatWeightedSymbol ξ)ᵀ * flatWeightedSymbol ξ = flatWeightedNormSq ξ • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [flatWeightedSymbol, flatWeightedNormSq, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- The transpose product on the target is the same scalar Euclidean symbol. -/
theorem flatWeightedSymbol_mul_transpose (ξ : Fin 4 → ℝ) :
    flatWeightedSymbol ξ * (flatWeightedSymbol ξ)ᵀ = flatWeightedNormSq ξ • 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [flatWeightedSymbol, flatWeightedNormSq, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

private theorem flatWeightedNormSq_pos {ξ : Fin 4 → ℝ} (hξ : ξ ≠ 0) :
    0 < flatWeightedNormSq ξ := by
  obtain ⟨j, hj⟩ : ∃ j, ξ j ≠ 0 := by
    by_contra! h
    exact hξ (funext h)
  exact (sq_pos_of_ne_zero hj).trans_le
    (Finset.single_le_sum (fun i _ => sq_nonneg (ξ i)) (Finset.mem_univ j))

/-- Every nonzero real covector has an invertible symbol, with inverse `|ξ|⁻² σ(ξ)ᵀ`. -/
theorem flatWeightedSymbol_isUnit {ξ : Fin 4 → ℝ} (hξ : ξ ≠ 0) :
    IsUnit (flatWeightedSymbol ξ) := by
  have hn := (flatWeightedNormSq_pos hξ).ne'
  refine ⟨⟨flatWeightedSymbol ξ, (flatWeightedNormSq ξ)⁻¹ • (flatWeightedSymbol ξ)ᵀ, ?_, ?_⟩,
    rfl⟩
  · rw [Matrix.mul_smul, flatWeightedSymbol_mul_transpose, smul_smul,
      inv_mul_cancel₀ hn, one_smul]
  · rw [Matrix.smul_mul, flatWeightedSymbol_transpose_mul, smul_smul,
      inv_mul_cancel₀ hn, one_smul]

/-- The square flat system satisfies the determinant test for ellipticity. -/
theorem flatWeightedSymbol_det_ne_zero {ξ : Fin 4 → ℝ} (hξ : ξ ≠ 0) :
    (flatWeightedSymbol ξ).det ≠ 0 :=
  ((Matrix.isUnit_iff_isUnit_det _).mp (flatWeightedSymbol_isUnit hξ)).ne_zero

/-- The flat constant-coefficient operator on Cartesian one-form fields. -/
def flatWeightedD0 (a : PoleModel → (Fin 4 → ℝ)) (x : PoleModel) : Fin 4 → ℝ :=
  ∑ j : Fin 4, (flatWeightedSymbol (Pi.single j 1)).mulVec
    (fderiv ℝ a x (EuclideanSpace.single j 1))

/-- At a differentiability point the entries are negative divergence and the three
normalized coordinate-positive combinations of the exterior derivative. -/
theorem flatWeightedD0_apply (a : PoleModel → (Fin 4 → ℝ)) (x : PoleModel) :
    let p : Fin 4 → Fin 4 → ℝ := fun i j => fderiv ℝ a x (EuclideanSpace.single i 1) j
    flatWeightedD0 a x =
      ![-(∑ j, p j j), (p 0 1 - p 1 0) + (p 2 3 - p 3 2),
        (p 0 2 - p 2 0) - (p 1 3 - p 3 1), (p 0 3 - p 3 0) + (p 1 2 - p 2 1)] := by
  dsimp only
  funext i
  fin_cases i <;>
    simp [flatWeightedD0, flatWeightedSymbol_mulVec, Fin.sum_univ_four, Pi.single_apply] <;> ring

end SmoothPoincare.MasterTwo
