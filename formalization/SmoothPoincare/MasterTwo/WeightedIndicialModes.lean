import SmoothPoincare.MasterTwo.WeightedFlatSymbol
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Complex.Basic

/-! # Homogeneous modes of the Cartesian Coulomb and chiral system

Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
All differential tests below take place away from zero. The scalar indicial
polynomial is separated from the spherical spectral theorem that supplies it. -/

noncomputable section
open scoped RealInnerProductSpace
namespace SmoothPoincare.MasterTwo

private theorem invRadiusSq_deriv {x : PoleModel} (hx : x ≠ 0) :
    HasFDerivAt (fun z : PoleModel => (‖z‖ ^ 2)⁻¹)
      ((-(‖x‖ ^ 2) ^ 2)⁻¹ • (2 • innerSL ℝ x)) x := by
  convert (hasDerivAt_inv (pow_ne_zero 2 (norm_ne_zero_iff.mpr hx))).comp_hasFDerivAt x
    (hasStrictFDerivAt_norm_sq x).hasFDerivAt using 1 <;> first | rfl | simp [inv_neg]

/-- A kernel field constant in Cartesian coefficients has degree zero. -/
theorem flatWeightedD0_const (v : Fin 4 → ℝ) (x : PoleModel) :
    flatWeightedD0 (fun _ => v) x = 0 := by simp [flatWeightedD0]

/-- The only degree-minus-two profile surviving scalar harmonic separation is
a constant coefficient vector times the inverse square radius. -/
def flatMinusTwoProfile (v : Fin 4 → ℝ) (x : PoleModel) : Fin 4 → ℝ := (‖x‖ ^ 2)⁻¹ • v

private theorem minusTwo_deriv {x : PoleModel} (hx : x ≠ 0) (v : Fin 4 → ℝ)
    (i j : Fin 4) :
    fderiv ℝ (flatMinusTwoProfile v) x (EuclideanSpace.single i 1) j =
      (-(‖x‖ ^ 2) ^ 2)⁻¹ * (2 * x i) * v j := by
  rw [show fderiv ℝ (flatMinusTwoProfile v) x = _ from
    ((invRadiusSq_deriv hx).smul_const v).fderiv]
  simp [ContinuousLinearMap.smulRight_apply, innerSL_apply_apply, EuclideanSpace.inner_single_right,
    smul_eq_mul]

/-- The real first-order equation excludes the entire constant-angular family at degree −2. -/
theorem flatMinusTwoProfile_kernel_iff (v : Fin 4 → ℝ) :
    (∀ x : PoleModel, x ≠ 0 → flatWeightedD0 (flatMinusTwoProfile v) x = 0) ↔ v = 0 := by
  constructor
  · intro h
    funext i
    let x : PoleModel := EuclideanSpace.single i 1
    have hx : x ≠ 0 := by simp [x]
    have he := congrFun (h x hx) 0
    rw [flatWeightedD0_apply] at he
    change -(∑ j, fderiv ℝ (flatMinusTwoProfile v) x (EuclideanSpace.single j 1) j) = 0 at he
    simp [minusTwo_deriv hx, x, PiLp.single_apply, Finset.sum_ite_eq', ite_mul] at he
    exact he
  · rintro rfl x _
    rw [show flatMinusTwoProfile 0 = fun _ => 0 from funext (fun z => smul_zero _)]
    exact flatWeightedD0_const 0 x

/-- The degree-minus-three radial covector, equal to −1/2 times d(r⁻²). -/
def flatMinusThreeMode (x : PoleModel) : Fin 4 → ℝ :=
  fun j => ((‖x‖ ^ 2)⁻¹) ^ 2 * x j

private theorem minusThree_deriv {x : PoleModel} (hx : x ≠ 0) (i j : Fin 4) :
    fderiv ℝ flatMinusThreeMode x (EuclideanSpace.single i 1) j =
      ((‖x‖ ^ 2)⁻¹) ^ 2 * (if j = i then 1 else 0) -
      4 * ((‖x‖ ^ 2)⁻¹) ^ 3 * x i * x j := by
  let L := fun k : Fin 4 =>
    (((invRadiusSq_deriv hx).pow 2).mul (EuclideanSpace.proj k).hasFDerivAt)
  rw [show fderiv ℝ flatMinusThreeMode x = _ from (hasFDerivAt_pi.mpr L).fderiv]
  simp [ContinuousLinearMap.pi_apply, innerSL_apply_apply, EuclideanSpace.inner_single_right,
    PiLp.single_apply, smul_eq_mul, inv_neg, inv_pow, eq_comm]
  ring

/-- The four diagonal derivatives cancel and the antisymmetric derivatives vanish. -/
theorem flatWeightedD0_minusThree {x : PoleModel} (hx : x ≠ 0) :
    flatWeightedD0 flatMinusThreeMode x = 0 := by
  rw [flatWeightedD0_apply]
  dsimp only
  simp only [minusThree_deriv hx, ite_true]
  have hn : ‖x‖ ^ 2 ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.mpr hx)
  have ht : (∑ j : Fin 4, (((‖x‖ ^ 2)⁻¹) ^ 2 * 1 - 4 * ((‖x‖ ^ 2)⁻¹) ^ 3 * x j * x j)) = 0 := by
    simp_rw [mul_assoc (4 * _) (x _) (x _), ← sq]
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← EuclideanSpace.real_norm_sq_eq]
    simp
    field_simp
    ring
  rw [ht]
  funext j
  fin_cases j <;> norm_num <;> ring

theorem flatMinusThreeMode_homogeneous (c : ℝ) (hc : 0 < c) (x : PoleModel) :
    flatMinusThreeMode (c • x) = (c⁻¹ ^ 3) • flatMinusThreeMode x := by
  funext i
  simp [flatMinusThreeMode, norm_smul, Real.norm_of_nonneg hc.le, mul_pow,
    smul_eq_mul]
  field_simp

theorem flatMinusThreeMode_nonzero :
    flatMinusThreeMode (EuclideanSpace.single (0 : Fin 4) 1) ≠ 0 := by
  intro h
  have he := congrFun h 0
  simp [flatMinusThreeMode] at he

/-- The complex scalar indicial equation factors before taking a real part.
Inside the open strip only q = −2 and spherical degree zero survive. -/
theorem flatScalarIndicial_openStrip {q : ℂ} {l : ℕ}
    (h : q * (q + 2) = (l : ℂ) * (l + 2)) (hlo : -3 < q.re) (hhi : q.re < 0) :
    q = -2 ∧ l = 0 := by
  have hp : (q - l) * (q + l + 2) = 0 := by linear_combination h
  rcases mul_eq_zero.mp hp with h₁ | h₂
  · have he := congrArg Complex.re (sub_eq_zero.mp h₁)
    simp at he
    have : 0 ≤ (l : ℝ) := by positivity
    linarith
  · have he := congrArg Complex.re h₂
    simp at he
    have hl : (l : ℝ) < 1 := by linarith
    have hl' : l = 0 := Nat.lt_one_iff.mp (by exact_mod_cast hl)
    subst l
    simp at h₂
    exact ⟨by linear_combination h₂, rfl⟩

end SmoothPoincare.MasterTwo
