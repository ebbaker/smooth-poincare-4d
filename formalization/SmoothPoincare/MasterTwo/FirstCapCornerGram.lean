import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NthRewrite
import Mathlib.Tactic.Ring

/-! # Two-direction projection for the first-cap corner observation

M2F-03 for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
Frozen input 7c644bae. Actual serving settings are unavailable.
-/

noncomputable section
open scoped InnerProductSpace

namespace SmoothPoincare.MasterTwo

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- The determinant of the Gram matrix of the two trial directions. -/
def cornerGramDet (u v : H) : ℝ := ‖u‖ ^ 2 * ‖v‖ ^ 2 - ⟪u, v⟫_ℝ ^ 2

/-- The solution of the two Gram equations in the original trial directions. -/
def cornerGramProjection (u v x : H) : H :=
  ((‖v‖ ^ 2 * ⟪x, u⟫_ℝ - ⟪u, v⟫_ℝ * ⟪x, v⟫_ℝ) / cornerGramDet u v) • u +
  ((‖u‖ ^ 2 * ⟪x, v⟫_ℝ - ⟪u, v⟫_ℝ * ⟪x, u⟫_ℝ) / cornerGramDet u v) • v

theorem cornerGramProjection_orthogonal (u v x : H) (h : cornerGramDet u v ≠ 0) :
    ⟪x - cornerGramProjection u v x, u⟫_ℝ = 0 ∧
    ⟪x - cornerGramProjection u v x, v⟫_ℝ = 0 := by
  constructor <;>
    simp only [cornerGramProjection, inner_sub_left, inner_add_left, real_inner_smul_left,
      real_inner_self_eq_norm_sq, real_inner_comm u v] <;>
    field_simp [h] <;>
    unfold cornerGramDet <;> ring

theorem cornerGramProjection_inner (u v x y : H) (h : cornerGramDet u v ≠ 0) :
    ⟪cornerGramProjection u v x, cornerGramProjection u v y⟫_ℝ =
      ⟪x, cornerGramProjection u v y⟫_ℝ := by
  have ⟨hu, hv⟩ := cornerGramProjection_orthogonal u v x h
  have hxy : ⟪x - cornerGramProjection u v x, cornerGramProjection u v y⟫_ℝ = 0 := by
    nth_rw 2 [cornerGramProjection]
    simp only [inner_add_right, real_inner_smul_right, hu, hv, mul_zero, add_zero]
  exact (sub_eq_zero.mp (by simpa only [inner_sub_left] using hxy)).symm

/-- The centre of the signed observation with kernel pairings `(q,0)` and
residual pairings `(0,I)`. -/
theorem cornerGramProjection_signed_center (u v k r : H) (q I : ℝ)
    (h : cornerGramDet u v ≠ 0) (hku : ⟪k, u⟫_ℝ = q) (hkv : ⟪k, v⟫_ℝ = 0)
    (hru : ⟪r, u⟫_ℝ = 0) (hrv : ⟪r, v⟫_ℝ = I) :
    -⟪cornerGramProjection u v k, cornerGramProjection u v r⟫_ℝ =
      q * I * ⟪u, v⟫_ℝ / cornerGramDet u v := by
  rw [cornerGramProjection_inner u v k r h]
  simp only [cornerGramProjection, inner_add_right, real_inner_smul_right, hku, hkv, hru, hrv,
    mul_zero, sub_zero, zero_sub, add_zero, neg_div]
  ring

theorem cornerGramProjection_sq_norms (u v k r : H) (q I : ℝ)
    (h : cornerGramDet u v ≠ 0) (hku : ⟪k, u⟫_ℝ = q) (hkv : ⟪k, v⟫_ℝ = 0)
    (hru : ⟪r, u⟫_ℝ = 0) (hrv : ⟪r, v⟫_ℝ = I) :
    ‖cornerGramProjection u v k‖ ^ 2 = q ^ 2 * ‖v‖ ^ 2 / cornerGramDet u v ∧
    ‖cornerGramProjection u v r‖ ^ 2 = I ^ 2 * ‖u‖ ^ 2 / cornerGramDet u v := by
  constructor
  · rw [← real_inner_self_eq_norm_sq, cornerGramProjection_inner u v k k h]
    simp only [cornerGramProjection, inner_add_right, real_inner_smul_right, hku, hkv,
      mul_zero, sub_zero, zero_sub, add_zero]
    ring
  · rw [← real_inner_self_eq_norm_sq, cornerGramProjection_inner u v r r h]
    simp only [cornerGramProjection, inner_add_right, real_inner_smul_right, hru, hrv,
      mul_zero, sub_zero, zero_sub, zero_add]
    ring

theorem cornerGramProjection_complement_sq (u v x : H) (h : cornerGramDet u v ≠ 0) :
    ‖x - cornerGramProjection u v x‖ ^ 2 = ‖x‖ ^ 2 - ‖cornerGramProjection u v x‖ ^ 2 := by
  rw [norm_sub_sq_real, ← cornerGramProjection_inner u v x x h, real_inner_self_eq_norm_sq]
  ring

theorem cornerGramProjection_error_bound (u v k r : H) (h : cornerGramDet u v ≠ 0) :
    |-⟪k, r⟫_ℝ - (-⟪cornerGramProjection u v k, cornerGramProjection u v r⟫_ℝ)| ≤
      ‖k - cornerGramProjection u v k‖ * ‖r - cornerGramProjection u v r‖ := by
  have hkr := cornerGramProjection_inner u v k r h
  have hrk := cornerGramProjection_inner u v r k h
  rw [real_inner_comm (cornerGramProjection u v k) (cornerGramProjection u v r),
    real_inner_comm (cornerGramProjection u v k) r] at hrk
  have herror : -⟪k, r⟫_ℝ - (-⟪cornerGramProjection u v k, cornerGramProjection u v r⟫_ℝ) =
      -⟪k - cornerGramProjection u v k, r - cornerGramProjection u v r⟫_ℝ := by
    rw [inner_sub_left, inner_sub_right, inner_sub_right, ← hkr, ← hrk]
    ring
  rw [herror, abs_neg]
  exact abs_real_inner_le_norm _ _

/-- The signed observation interval in terms of the measured Gram data. -/
theorem cornerGramProjection_observation (u v k r : H) (q I : ℝ)
    (h : cornerGramDet u v ≠ 0) (hku : ⟪k, u⟫_ℝ = q) (hkv : ⟪k, v⟫_ℝ = 0)
    (hru : ⟪r, u⟫_ℝ = 0) (hrv : ⟪r, v⟫_ℝ = I) :
    |-⟪k, r⟫_ℝ - (q * I * ⟪u, v⟫_ℝ / cornerGramDet u v)| ≤
      Real.sqrt (‖k‖ ^ 2 - q ^ 2 * ‖v‖ ^ 2 / cornerGramDet u v) *
        Real.sqrt (‖r‖ ^ 2 - I ^ 2 * ‖u‖ ^ 2 / cornerGramDet u v) := by
  obtain ⟨hk, hr⟩ := cornerGramProjection_sq_norms u v k r q I h hku hkv hru hrv
  rw [← cornerGramProjection_signed_center u v k r q I h hku hkv hru hrv, ← hk, ← hr,
    ← cornerGramProjection_complement_sq u v k h, ← cornerGramProjection_complement_sq u v r h,
    Real.sqrt_sq (norm_nonneg _), Real.sqrt_sq (norm_nonneg _)]
  exact cornerGramProjection_error_bound u v k r h

/-- The measured small cross term controls the signed centre even when it is nonzero. -/
theorem firstCapCornerCenter_abs_lt (a b c q I : ℝ)
    (hc : 0 < c) (hgap : 1 < a - b ^ 2 / c) (hq₀ : 0 ≤ q) (hq₁ : q ≤ 1) (hI : 0 ≤ I)
    (hb : |b| / Real.sqrt c ≤ 150 / 1000000000000000)
    (hR : I / Real.sqrt c ≤ 1500000000) :
    |q * I * b / (a * c - b ^ 2)| < 1 / 4000 := by
  have hgap₀ : 0 < a - b ^ 2 / c := by linarith
  have hΔ : a * c - b ^ 2 = c * (a - b ^ 2 / c) := by
    field_simp [hc.ne']
  have hΔ₀ : 0 < a * c - b ^ 2 := hΔ.symm ▸ mul_pos hc hgap₀
  have hprod : (I / Real.sqrt c) * (|b| / Real.sqrt c) = (I * |b|) / c := by
    rw [div_mul_div_comm, ← pow_two, Real.sq_sqrt hc.le]
  have hrewrite : |q * I * b / (a * c - b ^ 2)| =
      (q * (I / Real.sqrt c) * (|b| / Real.sqrt c)) / (a - b ^ 2 / c) := by
    rw [abs_div, abs_mul, abs_mul, abs_of_nonneg hq₀, abs_of_nonneg hI, abs_of_pos hΔ₀, hΔ,
      mul_assoc q (I / Real.sqrt c), hprod]
    field_simp [hc.ne', hgap₀.ne']
  rw [hrewrite, div_lt_iff₀ hgap₀]
  have hqR := mul_le_mul hq₁ hR (div_nonneg hI (Real.sqrt_nonneg c)) (by norm_num)
  calc
    q * (I / Real.sqrt c) * (|b| / Real.sqrt c) ≤
        (1 * 1500000000) * (150 / 1000000000000000) :=
      mul_le_mul hqR hb (div_nonneg (abs_nonneg b) (Real.sqrt_nonneg c)) (by norm_num)
    _ < 1 / 4000 := by norm_num
    _ ≤ (1 / 4000) * (a - b ^ 2 / c) := by linarith

theorem firstCapCornerKernelRest_gt (a b c q K : ℝ)
    (hc : 0 < c) (hgap : 1 < a - b ^ 2 / c) (hq₀ : 0 ≤ q) (hq₁ : q ≤ 1)
    (hK : 19 < K ^ 2) :
    4 < Real.sqrt (K ^ 2 - q ^ 2 * c / (a * c - b ^ 2)) := by
  have hgap₀ : 0 < a - b ^ 2 / c := by linarith
  have hschur : q ^ 2 * c / (a * c - b ^ 2) = q ^ 2 / (a - b ^ 2 / c) := by
    rw [show a * c - b ^ 2 = c * (a - b ^ 2 / c) by field_simp [hc.ne']]
    field_simp [hc.ne', hgap₀.ne']
  have hq : q ^ 2 ≤ 1 := by nlinarith [mul_nonneg hq₀ (sub_nonneg.mpr hq₁)]
  have hremoved : q ^ 2 / (a - b ^ 2 / c) < 1 :=
    (div_lt_iff₀ hgap₀).2 (by linarith)
  rw [hschur]
  exact Real.lt_sqrt_of_sq_lt (by linarith)

/-- The measured centre and orthogonal radii imply a strict crossing. -/
theorem firstCapCornerCrossing (m kRest rRest : ℝ)
    (hm : |m| < 1 / 4000) (hk : 4 < kRest) (hr : 1 / 1000 < rRest) :
    1 / 250 < kRest * rRest ∧
    m - kRest * rRest < 0 ∧ 0 < m + kRest * rRest := by
  have he : (1 : ℝ) / 250 < kRest * rRest := by
    calc
      (1 : ℝ) / 250 = 4 * (1 / 1000) := by norm_num
      _ < kRest * rRest := mul_lt_mul hk hr.le (by norm_num) (by linarith)
  have hm' := abs_lt.mp hm
  exact ⟨he, by linarith [hm'.2], by linarith [hm'.1]⟩

end SmoothPoincare.MasterTwo
