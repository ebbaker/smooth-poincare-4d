import SmoothPoincare.MasterTwo.FirstCapCornerGram

/-! # An exterior compact direction for the first-cap observation

M2F-03 for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
Input 726be8d23549b549f8fafc3fc5456986183eab08. Configured bounded execution
GPT-6.2 Sol/ultra. Independent serving telemetry is unavailable.
-/

noncomputable section
open scoped InnerProductSpace

namespace SmoothPoincare.MasterTwo

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- The residual after retaining the old Gram trial and projecting onto a
new exterior direction orthogonal to both old directions. -/
def cornerExteriorResidual (u v t r : H) : H :=
  r - cornerGramProjection u v r - (⟪r, t⟫_ℝ / ‖t‖ ^ 2) • t

theorem cornerExteriorResidual_sq (u v t r : H)
    (hut : ⟪u, t⟫_ℝ = 0) (hvt : ⟪v, t⟫_ℝ = 0) (ht : t ≠ 0) :
    ‖cornerExteriorResidual u v t r‖ ^ 2 =
      ‖r - cornerGramProjection u v r‖ ^ 2 - ⟪r, t⟫_ℝ ^ 2 / ‖t‖ ^ 2 := by
  have hnorm : ‖t‖ ≠ 0 := norm_ne_zero_iff.mpr ht
  have horth : ⟪r - cornerGramProjection u v r, t⟫_ℝ = ⟪r, t⟫_ℝ := by
    simp [cornerGramProjection, inner_sub_left, inner_add_left, real_inner_smul_left, hut, hvt]
  rw [cornerExteriorResidual, norm_sub_sq_real, norm_smul, Real.norm_eq_abs,
    mul_pow, sq_abs, real_inner_smul_right, horth]
  field_simp [hnorm]
  ring

/-- The projected centre is the old one when the new compact direction
is also orthogonal to the transferred observation kernel. -/
theorem cornerExteriorObservation (u v t k r : H)
    (h : cornerGramDet u v ≠ 0) (hut : ⟪u, t⟫_ℝ = 0) (hvt : ⟪v, t⟫_ℝ = 0)
    (hkt : ⟪k, t⟫_ℝ = 0) :
    |-⟪k, r⟫_ℝ - (-⟪cornerGramProjection u v k, cornerGramProjection u v r⟫_ℝ)| ≤
      ‖k - cornerGramProjection u v k‖ * ‖cornerExteriorResidual u v t r‖ := by
  have hkr := cornerGramProjection_inner u v k r h
  have hrk := cornerGramProjection_inner u v r k h
  rw [real_inner_comm (cornerGramProjection u v k) (cornerGramProjection u v r),
    real_inner_comm (cornerGramProjection u v k) r] at hrk
  have horth : ⟪k - cornerGramProjection u v k, t⟫_ℝ = 0 := by
    simp [cornerGramProjection, inner_sub_left, inner_add_left, real_inner_smul_left,
      hkt, hut, hvt]
  have herror :
      -⟪k, r⟫_ℝ - (-⟪cornerGramProjection u v k, cornerGramProjection u v r⟫_ℝ) =
      -⟪k - cornerGramProjection u v k, cornerExteriorResidual u v t r⟫_ℝ := by
    rw [cornerExteriorResidual, inner_sub_right, real_inner_smul_right, horth,
      mul_zero, sub_zero, inner_sub_left, inner_sub_right, inner_sub_right, ← hkr, ← hrk]
    ring
  rw [herror, abs_neg]
  exact abs_real_inner_le_norm _ _

/-- Rational bounds from the two smooth plateau integrals on the marked
exterior product band. The chart integration is a separate input. -/
theorem firstCapExteriorBandArithmetic :
    (2 * 9 * (64 / 3) * 5 / (128 * 96) : ℝ) = 5 / 32 ∧
      (2 * 10 * (32 / 5) * (4096 / 48 + 3072 / (8 * 64)) : ℝ) < 12000 := by
  norm_num

theorem firstCapExteriorRemoved_gt (I c : ℝ)
    (hI : 5 / 32 < I) (hc : 0 < c) (hc' : c < 12000) :
    1 / 500000 < I ^ 2 / c := by
  rw [lt_div_iff₀ hc]
  have hsq : (5 / 32 : ℝ) ^ 2 < I ^ 2 := by
    nlinarith [mul_pos (show 0 < I - 5 / 32 by linarith)
      (show 0 < I + 5 / 32 by linarith)]
  linarith

theorem firstCapExteriorComplement_lt (u v t r : H)
    (hut : ⟪u, t⟫_ℝ = 0) (hvt : ⟪v, t⟫_ℝ = 0) (ht : t ≠ 0)
    (hI : 5 / 32 < ⟪r, t⟫_ℝ) (hc : ‖t‖ ^ 2 < 12000) :
    ‖cornerExteriorResidual u v t r‖ ^ 2 <
      ‖r - cornerGramProjection u v r‖ ^ 2 - 1 / 500000 := by
  rw [cornerExteriorResidual_sq u v t r hut hvt ht]
  have hn : 0 < ‖t‖ := norm_pos_iff.mpr ht
  linarith [firstCapExteriorRemoved_gt _ _ hI (sq_pos_of_pos hn) hc]

end SmoothPoincare.MasterTwo
