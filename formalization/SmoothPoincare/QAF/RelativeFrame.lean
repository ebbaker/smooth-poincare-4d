import Mathlib.Analysis.Quaternion
import SmoothPoincare.MasterTwo.PoleInversion

/-! # Reflected quaternionic frame on the marked local model

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
Packet QAF-F09-E01 uses checkout `d3a456c` and was routed to `gpt-6.2-sol` at ultra effort.
The ordered fiber is `(1, i, j, k)` in the reflection calculation of
`relative_exterior.tex`, section `sec:relative`.
-/

noncomputable section

open scoped Quaternion RealInnerProductSpace
open SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

/-- The last vector of the ordered real quaternionic frame. -/
def clutchQuaternionK : ℍ := ⟨0, 0, 0, 1⟩

/-- Quaternionic expression for the orthogonal reflection with unit normal `u`. -/
def quaternionReflection (u v : ℍ) : ℍ := -u * star v * u

/-- Reflect the last coordinate in the ordered frame `(1, i, j, k)`. -/
def reflectedLastCoordinate : ℍ → ℍ := quaternionReflection clutchQuaternionK

theorem reflectedLastCoordinate_apply (v : ℍ) :
    reflectedLastCoordinate v = ⟨v.re, v.imI, v.imJ, -v.imK⟩ := by
  ext <;>
    norm_num [reflectedLastCoordinate, quaternionReflection, clutchQuaternionK,
      Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul]

/-- The three initial basis vectors are fixed and the last is negated. -/
theorem reflectedLastCoordinate_basis :
    reflectedLastCoordinate 1 = 1 ∧
      reflectedLastCoordinate ⟨0, 1, 0, 0⟩ = ⟨0, 1, 0, 0⟩ ∧
      reflectedLastCoordinate ⟨0, 0, 1, 0⟩ = ⟨0, 0, 1, 0⟩ ∧
      reflectedLastCoordinate clutchQuaternionK = -clutchQuaternionK := by
  simp only [reflectedLastCoordinate_apply]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> norm_num [clutchQuaternionK]

private theorem star_clutchQuaternionK : star clutchQuaternionK = -clutchQuaternionK := by
  ext <;> norm_num [clutchQuaternionK]

private theorem clutchQuaternionK_mul_self :
    clutchQuaternionK * clutchQuaternionK = -1 := by
  ext <;> norm_num [clutchQuaternionK, Quaternion.re_mul, Quaternion.imI_mul,
    Quaternion.imJ_mul, Quaternion.imK_mul]

private theorem norm_clutchQuaternionK : ‖clutchQuaternionK‖ = 1 := by
  rw [norm_eq_sqrt_real_inner, Quaternion.inner_self, Quaternion.normSq_def']
  norm_num [clutchQuaternionK]

private theorem star_mul_of_unit {u : ℍ} (hu : ‖u‖ = 1) : star u * u = 1 := by
  rw [Quaternion.star_mul_self, Quaternion.normSq_eq_norm_mul_self, hu, mul_one]
  norm_num

/-- The quaternionic reflection is the real Householder reflection in the unit normal. -/
theorem quaternionReflection_eq_householder {u : ℍ} (hu : ‖u‖ = 1) (v : ℍ) :
    quaternionReflection u v = v - (2 * ⟪u, v⟫) • u := by
  have hsum : u * star v + v * star u = ((2 * ⟪u, v⟫ : ℝ) : ℍ) := by
    simpa only [Quaternion.inner_def, star_mul, star_star] using
      Quaternion.self_add_star' (u * star v)
  have hmul := congrArg (fun w : ℍ => w * u) hsum
  change (u * star v + v * star u) * u = _ at hmul
  rw [add_mul, mul_assoc v, star_mul_of_unit hu, mul_one, Quaternion.coe_mul_eq_smul] at hmul
  calc
    quaternionReflection u v = -(u * star v * u) := by
      simp only [quaternionReflection, neg_mul]
    _ = v - (u * star v * u + v) := by abel
    _ = v - (2 * ⟪u, v⟫) • u := by rw [hmul]

/-- The two unit-quaternion factors use the action `v ↦ a * v * b⁻¹`.
The equation holds for every vector in the real quaternionic fiber. -/
theorem reflectedClutch_spinLift {u : ℍ} (hu : ‖u‖ = 1) (v : ℍ) :
    quaternionReflection u (reflectedLastCoordinate v) =
      (u * clutchQuaternionK) * v * (-(star u) * clutchQuaternionK)⁻¹ := by
  have hInv : (-(star u) * clutchQuaternionK)⁻¹ = clutchQuaternionK * u := by
    apply inv_eq_of_mul_eq_one_right
    calc
      (-(star u) * clutchQuaternionK) * (clutchQuaternionK * u) =
          -(star u) * (clutchQuaternionK * clutchQuaternionK) * u := by
        simp only [mul_assoc]
      _ = 1 := by rw [clutchQuaternionK_mul_self, mul_neg_one, neg_neg, star_mul_of_unit hu]
  rw [hInv]
  simp only [reflectedLastCoordinate, quaternionReflection, star_mul, star_neg, star_star,
    star_clutchQuaternionK, neg_neg]
  simp only [neg_mul, mul_neg, neg_neg, mul_assoc]

/-- Both factors of the reflected clutch action have unit norm. -/
theorem reflectedClutch_spinLift_unit {u : ℍ} (hu : ‖u‖ = 1) :
    ‖u * clutchQuaternionK‖ = 1 ∧ ‖-(star u) * clutchQuaternionK‖ = 1 := by
  simp [norm_mul, norm_clutchQuaternionK, hu]

private theorem quaternionReflection_eq_orthogonalReflection {u : ℍ} (hu : ‖u‖ = 1)
    (v : ℍ) : (ℝ ∙ u)ᗮ.reflection v = quaternionReflection u v := by
  rw [Submodule.reflection_orthogonal_apply, Submodule.reflection_singleton_apply,
    quaternionReflection_eq_householder hu]
  simp only [hu, RCLike.ofReal_real_eq_id, id_eq, one_pow, div_one, two_smul ℕ,
    two_mul, add_smul]
  abel

private theorem quaternionReflection_smul (u : ℍ) (r : ℝ) (v : ℍ) :
    quaternionReflection u (r • v) = r • quaternionReflection u v := by
  simp only [quaternionReflection, Quaternion.star_smul, mul_smul_comm, smul_mul_assoc]

/-- The derivative from compact to raw coordinates contracts by `ρ⁻²`
and reflects across the orthogonal complement of the compact unit radial vector. -/
theorem fderiv_poleInversion_quaternion {ρ : ℝ} (hρ : 0 < ρ)
    {u : ℍ} (hu : ‖u‖ = 1) (v : ℍ) :
    fderiv ℝ poleInversion (ρ • u) v = (ρ ^ 2)⁻¹ • quaternionReflection u v := by
  have hu0 : u ≠ 0 := by
    intro h
    rw [h, norm_zero] at hu
    exact zero_ne_one hu
  rw [(hasFDerivAt_poleInversion (smul_ne_zero hρ.ne' hu0)).fderiv,
    _root_.smul_apply, norm_smul, Real.norm_of_nonneg hρ.le, hu, mul_one]
  congr 1
  simp only [Submodule.span_singleton_smul_eq (isUnit_iff_ne_zero.mpr hρ.ne')]
  exact quaternionReflection_eq_orthogonalReflection hu v

/-- The reflected raw tangent frame is expressed in compact components
by the actual inverse transition derivative with scale `ρ²`. -/
theorem reflectedTangent_eq_fderiv_poleInversion {ρ : ℝ} (hρ : 0 < ρ)
    {u : ℍ} (hu : ‖u‖ = 1) (v : ℍ) :
    fderiv ℝ poleInversion (poleInversion (ρ • u)) (reflectedLastCoordinate v) =
      ρ ^ 2 • quaternionReflection u (reflectedLastCoordinate v) := by
  have hInv : poleInversion (ρ • u) = ρ⁻¹ • u := by
    rw [poleInversion_smul, poleInversion_eq u, hu, one_pow, inv_one, one_smul]
  rw [hInv, fderiv_poleInversion_quaternion (inv_pos.mpr hρ) hu, inv_pow, inv_inv]

/-- The dual coefficient map from compact tangent vectors to the reflected
raw coframe uses the actual forward derivative with scale `ρ⁻²`. -/
theorem reflectedCoframe_eq_fderiv_poleInversion {ρ : ℝ} (hρ : 0 < ρ)
    {u : ℍ} (hu : ‖u‖ = 1) (v : ℍ) :
    reflectedLastCoordinate (fderiv ℝ poleInversion (ρ • u) v) =
      (ρ ^ 2)⁻¹ • reflectedLastCoordinate (quaternionReflection u v) := by
  rw [fderiv_poleInversion_quaternion hρ hu]
  exact quaternionReflection_smul clutchQuaternionK _ _

/-- The scaled tangent map and the coframe coefficient map undo each other. -/
theorem reflectedTangent_coframe_inverses {ρ : ℝ} (hρ : 0 < ρ)
    {u : ℍ} (hu : ‖u‖ = 1) (v : ℍ) :
    (ρ ^ 2)⁻¹ • reflectedLastCoordinate
        (quaternionReflection u (ρ ^ 2 • quaternionReflection u (reflectedLastCoordinate v))) = v ∧
      ρ ^ 2 • quaternionReflection u
        (reflectedLastCoordinate ((ρ ^ 2)⁻¹ • reflectedLastCoordinate
          (quaternionReflection u v))) = v := by
  have hS : Function.Involutive (quaternionReflection u) := by
    intro w
    simp only [← quaternionReflection_eq_orthogonalReflection hu]
    exact Submodule.reflection_reflection _ w
  have hQ : Function.Involutive reflectedLastCoordinate := by
    intro w
    simp [reflectedLastCoordinate_apply]
  have hρ₂ : ρ ^ 2 ≠ 0 := pow_ne_zero 2 hρ.ne'
  unfold reflectedLastCoordinate at hQ ⊢
  constructor
  · rw [quaternionReflection_smul, hS, quaternionReflection_smul, hQ,
      smul_smul, inv_mul_cancel₀ hρ₂, one_smul]
  · rw [quaternionReflection_smul, hQ, quaternionReflection_smul, hS,
      smul_smul, mul_inv_cancel₀ hρ₂, one_smul]

end SmoothPoincare.QAF
