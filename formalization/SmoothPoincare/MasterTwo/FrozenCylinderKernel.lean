import SmoothPoincare.MasterTwo.WeightedFlatLaplacian
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! # Two differential products for the signed Cartesian parametrix kernel
Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
The same four-row symbol is used on opposite sides of the derivative.
-/

noncomputable section
open Matrix
open scoped RealInnerProductSpace Matrix.Norms.Elementwise ContDiff

namespace SmoothPoincare.MasterTwo

private abbrev M4 := Matrix (Fin 4) (Fin 4) ℝ
private abbrev e (j : Fin 4) : PoleModel := EuclideanSpace.single j 1
private abbrev S (j : Fin 4) : M4 := flatWeightedSymbol (Pi.single j 1)

private def cartesianSymbol : PoleModel →L[ℝ] M4 :=
  flatWeightedSymbol.toContinuousLinearMap.comp
    (EuclideanSpace.equiv (Fin 4) ℝ).toContinuousLinearMap

private def cartesianSymbolTranspose : PoleModel →L[ℝ] M4 :=
  (Matrix.transposeLinearEquiv (Fin 4) (Fin 4) ℝ ℝ).toLinearMap.toContinuousLinearMap.comp
    cartesianSymbol

private theorem cartesianSymbol_apply (x : PoleModel) :
    cartesianSymbol x = flatWeightedSymbol (fun j => x j) := rfl

private theorem cartesianSymbolTranspose_apply (x : PoleModel) :
    cartesianSymbolTranspose x = (cartesianSymbol x)ᵀ := rfl

private theorem cartesianSymbol_single (j : Fin 4) : cartesianSymbol (e j) = S j := by
  rw [cartesianSymbol_apply]
  rfl

private theorem sum_symbol (x : PoleModel) : (∑ j, x j • S j) = cartesianSymbol x := by
  rw [cartesianSymbol_apply]
  simp_rw [← map_smul]
  rw [← map_sum]
  congr 1
  ext i
  simp [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul]

private theorem flatWeightNorm_eq (x : PoleModel) : flatWeightedNormSq (fun j => x j) = ‖x‖ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq]
  simp only [PiLp.inner_apply, RCLike.inner_apply, conj_trivial, flatWeightedNormSq, pow_two]

private theorem symbol_prod (x : PoleModel) :
    cartesianSymbolTranspose x * cartesianSymbol x = ‖x‖ ^ 2 • (1 : M4) ∧
    cartesianSymbol x * cartesianSymbolTranspose x = ‖x‖ ^ 2 • (1 : M4) := by
  simp only [cartesianSymbolTranspose_apply, cartesianSymbol_apply, flatWeightedSymbol_transpose_mul,
    flatWeightedSymbol_mul_transpose, flatWeightNorm_eq, and_self]

/-- At positive epsilon this kernel is smooth. At zero it is the actual four-row
kernel (D_0^*(4pi^2|x|^2)^{-1}) off the origin. -/
def signedFrozenKernel (ε : ℝ) (x : PoleModel) : M4 :=
  ((2 * Real.pi ^ 2)⁻¹ * ((‖x‖ ^ 2 + ε ^ 2) ^ 2)⁻¹) • cartesianSymbolTranspose x

/-- Positive regularization makes the signed kernel smooth on all Cartesian space. -/
theorem signedFrozenKernel_contDiff {ε : ℝ} (hε : ε ≠ 0) :
    ContDiff ℝ ∞ (signedFrozenKernel ε) := by
  have hden : ContDiff ℝ ∞ (fun x : PoleModel => (‖x‖ ^ 2 + ε ^ 2) ^ 2) :=
    (((contDiff_id : ContDiff ℝ ∞ (id : PoleModel → PoleModel)).norm_sq ℝ).add
      contDiff_const).pow 2
  have hn (x : PoleModel) : (‖x‖ ^ 2 + ε ^ 2) ^ 2 ≠ 0 :=
    (pow_pos (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hε)) 2).ne'
  exact (contDiff_const.mul (hden.inv hn)).smul cartesianSymbolTranspose.contDiff

/-- The squared norm factor of the actual singular kernel, computed in
the Euclidean coefficient energy on its four input columns. -/
theorem signedFrozenKernel_zero_transpose_mul (x : PoleModel) (hx : x ≠ 0) :
    (signedFrozenKernel 0 x)ᵀ * signedFrozenKernel 0 x =
      ((2 * Real.pi ^ 2 * ‖x‖ ^ 3)⁻¹ ^ 2) • (1 : M4) := by
  have hr := norm_ne_zero_iff.mpr hx
  have hp := Real.pi_ne_zero
  let c := (2 * Real.pi ^ 2)⁻¹ * ((‖x‖ ^ 2) ^ 2)⁻¹
  have hK : signedFrozenKernel 0 x = c • cartesianSymbolTranspose x := by
    simp only [signedFrozenKernel, zero_pow (by decide : 2 ≠ 0), add_zero, c]
  rw [hK, transpose_smul, smul_mul_assoc, mul_smul_comm, smul_smul]
  have ht : (cartesianSymbolTranspose x)ᵀ = cartesianSymbol x := by
    rw [cartesianSymbolTranspose_apply, transpose_transpose]
  rw [ht, (symbol_prod x).2, smul_smul]
  congr 1
  dsimp only [c]
  field_simp

private theorem fderiv_signedFrozenKernel (ε : ℝ) (x : PoleModel)
    (hb : ‖x‖ ^ 2 + ε ^ 2 ≠ 0) (j : Fin 4) :
    fderiv ℝ (signedFrozenKernel ε) x (e j) =
      (2 * Real.pi ^ 2)⁻¹ •
        (((‖x‖ ^ 2 + ε ^ 2) ^ 2)⁻¹ • (S j)ᵀ +
          (-4 * x j / (‖x‖ ^ 2 + ε ^ 2) ^ 3) • cartesianSymbolTranspose x) := by
  let b := ‖x‖ ^ 2 + ε ^ 2
  let c := (2 * Real.pi ^ 2)⁻¹
  have hb' : HasFDerivAt (fun y : PoleModel => ‖y‖ ^ 2 + ε ^ 2) (2 • innerSL ℝ x) x :=
    (hasStrictFDerivAt_norm_sq x).hasFDerivAt.add_const _
  have hg := (((hasDerivAt_inv (pow_ne_zero 2 hb)).comp_hasFDerivAt x (hb'.pow 2))).const_mul c
  unfold signedFrozenKernel
  change fderiv ℝ (fun y : PoleModel => (c * ((‖y‖ ^ 2 + ε ^ 2) ^ 2)⁻¹) •
    cartesianSymbolTranspose y) x (e j) = _
  simp only [Function.comp_def] at hg
  have hmat : HasFDerivAt (fun y : PoleModel => cartesianSymbolTranspose y)
      cartesianSymbolTranspose x := cartesianSymbolTranspose.hasFDerivAt
  have he := (hg.fun_smul hmat).fderiv
  change fderiv ℝ (fun y : PoleModel => (c * ((‖y‖ ^ 2 + ε ^ 2) ^ 2)⁻¹) •
    cartesianSymbolTranspose y) x = _ at he
  have hs : cartesianSymbolTranspose (e j) = (S j)ᵀ := by
    rw [cartesianSymbolTranspose_apply, cartesianSymbol_single]
  let radialDerivative : PoleModel →L[ℝ] ℝ :=
    c • -((b ^ 2) ^ 2)⁻¹ • (2 • b ^ (2 - 1)) • 2 • innerSL ℝ x
  rw [he, smul_add]
  change (c * (b ^ 2)⁻¹) • cartesianSymbolTranspose (e j) +
    radialDerivative (e j) • cartesianSymbolTranspose x =
      c • (b ^ 2)⁻¹ • (S j)ᵀ + c • (-4 * x j / b ^ 3) • cartesianSymbolTranspose x
  simp only [hs, smul_smul, radialDerivative, _root_.smul_apply, smul_eq_mul, innerSL_apply_apply, e,
    EuclideanSpace.inner_single_right, conj_trivial, one_mul]
  congr 2
  have hb'' : b ≠ 0 := hb
  field_simp [hb'']
  ring

private theorem sum_basis_prod (flip : Bool) :
    (∑ j, if flip then (S j)ᵀ * S j else S j * (S j)ᵀ) = (4 : ℝ) • (1 : M4) := by
  have h (j : Fin 4) : (if flip then (S j)ᵀ * S j else S j * (S j)ᵀ) = 1 := by
    cases flip <;> simp [flatWeightedSymbol_transpose_mul, flatWeightedSymbol_mul_transpose,
      flatWeightedNormSq, Pi.single_apply]
  simpa only [h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, Nat.cast_ofNat] using
    (Nat.cast_smul_eq_nsmul ℝ (4 : ℕ) (1 : M4)).symm

/-- Both matrix differential products of the regularized kernel give the same
scalar approximate identity. The left and right matrix orders are explicit. -/
theorem signedFrozenKernel_differential_products (ε : ℝ) (x : PoleModel)
    (hb : ‖x‖ ^ 2 + ε ^ 2 ≠ 0) :
    (∑ j, S j * fderiv ℝ (signedFrozenKernel ε) x (e j)) =
        (2 * ε ^ 2 / (Real.pi ^ 2 * (‖x‖ ^ 2 + ε ^ 2) ^ 3)) • (1 : M4) ∧
    (∑ j, fderiv ℝ (signedFrozenKernel ε) x (e j) * S j) =
        (2 * ε ^ 2 / (Real.pi ^ 2 * (‖x‖ ^ 2 + ε ^ 2) ^ 3)) • (1 : M4) := by
  let b := ‖x‖ ^ 2 + ε ^ 2
  have hp : Real.pi ≠ 0 := Real.pi_ne_zero
  have hcombine :
      (2 * Real.pi ^ 2)⁻¹ * ((b^2)⁻¹ * 4 + (-4 / b^3) * ‖x‖ ^ 2) =
        2 * ε ^ 2 / (Real.pi ^ 2 * b ^ 3) := by
    have : b ≠ 0 := hb
    field_simp
    dsimp only [b]
    ring
  have hs (j : Fin 4) : -4 * x j / b^3 = (-4 / b^3) * x j := by ring
  have hleft : (∑ j, x j • (S j * cartesianSymbolTranspose x)) = ‖x‖ ^ 2 • (1 : M4) := by
    simp_rw [← smul_mul_assoc, ← Finset.sum_mul, sum_symbol, (symbol_prod x).2]
  have hright : (∑ j, x j • (cartesianSymbolTranspose x * S j)) = ‖x‖ ^ 2 • (1 : M4) := by
    simp_rw [← mul_smul_comm, ← Finset.mul_sum, sum_symbol, (symbol_prod x).1]
  have hsumLeft : (∑ j, S j * (S j)ᵀ) = (4 : ℝ) • (1 : M4) := sum_basis_prod false
  have hsumRight : (∑ j, (S j)ᵀ * S j) = (4 : ℝ) • (1 : M4) := sum_basis_prod true
  simp_rw [fderiv_signedFrozenKernel ε x hb]
  change (∑ j, S j * ((2 * Real.pi ^ 2)⁻¹ • ((b^2)⁻¹ • (S j)ᵀ +
      (-4 * x j / b^3) • cartesianSymbolTranspose x))) = _ ∧
    (∑ j, ((2 * Real.pi ^ 2)⁻¹ • ((b^2)⁻¹ • (S j)ᵀ +
      (-4 * x j / b^3) • cartesianSymbolTranspose x)) * S j) = _
  simp_rw [hs]
  constructor
  · simp_rw [← smul_smul ((-4 : ℝ) / b^3)]
    simp only [mul_smul_comm, mul_add]
    rw [← Finset.smul_sum, Finset.sum_add_distrib, ← Finset.smul_sum, ← Finset.smul_sum,
      hsumLeft, hleft, smul_smul, smul_smul, ← add_smul, smul_smul, hcombine]
  · simp_rw [← smul_smul ((-4 : ℝ) / b^3)]
    simp only [smul_mul_assoc, add_mul]
    rw [← Finset.smul_sum, Finset.sum_add_distrib, ← Finset.smul_sum, ← Finset.smul_sum,
      hsumRight, hright, smul_smul, smul_smul, ← add_smul, smul_smul, hcombine]

end SmoothPoincare.MasterTwo
