import SmoothPoincare.QAF.TameMovingPrimitive

/-! # Uniform lower estimate for the regularized radial primitive on actual planes

Prepared for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The quadratic change-of-plane error is bounded even on the annuli shrinking
with the regularization. All vectors and norms are in the real pole chart.
-/
noncomputable section
open ContinuousAlternatingMap SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace

namespace SmoothPoincare.QAF.TameOrthogonalComplex
local notation "V" => PoleModel

/-- When the changed plane differs from the frozen plane by at most L times
the frozen distance, one constant bounds the negative error at every scale. -/
theorem primitive_lower (j : TameOrthogonalComplex) (P : V →L[ℝ] V) (x y u v : V)
    {ε L : ℝ} (hε : 0 < ε) (ha : 1 ≤ ‖P u‖)
    (hd : ‖P v - j.I (P u)‖ ≤ L * ‖P (x-y)‖) :
    ε^2 / (2*(ε^2+‖P (x-y)‖^2)^2) - L^2 ≤
      extDeriv (j.primitive P y ε) x ![u,v] := by
  let a := P u
  let b := P v
  let z := P (x-y)
  let e := b-j.I a
  let d := -(j.I e)
  have hnorm : ‖d‖ = ‖e‖ := (norm_neg _).trans (j.norm_I e)
  have hde : a+d = -(j.I b) := by dsimp [d,e]; rw [map_sub,j.sq]; abel
  have ht := j.transverse_changed z a d
  rw [hde,hnorm] at ht
  have he := real_inner_self_nonneg (x := j.I a + e)
  rw [inner_add_left, inner_add_right, inner_add_right, real_inner_self_eq_norm_sq,
    real_inner_self_eq_norm_sq, real_inner_comm (j.I a) e, j.norm_I] at he
  have hb : b = j.I a + e := by dsimp [e]; abel
  have hw : 1/2 - ‖e‖^2/2 ≤ ⟪j.I a,b⟫ := by
    rw [hb,inner_add_right,j.orth,real_inner_self_eq_norm_sq]
    change 1 ≤ ‖a‖ at ha
    nlinarith [real_inner_comm (j.I a) e, sq_nonneg (‖a‖-1)]
  have hD : ‖e‖^2 ≤ (L*‖z‖)^2 := pow_le_pow_left₀ (norm_nonneg _) hd 2
  have hS : 0 < ε^2+‖z‖^2 := by positivity
  rw [j.primitive_extDeriv P y x u v hε]
  change ε^2 / (2*(ε^2+‖z‖^2)^2) - L^2 ≤
    (ε^2*⟪j.I a,b⟫+j.transverse z a (-j.I b))/(ε^2+‖z‖^2)^2
  rw [div_mul_eq_div_div, le_div_iff₀ (sq_pos_of_pos hS), sub_mul, div_mul_cancel₀ _ (pow_ne_zero 2 hS.ne')]
  nlinarith only [mul_nonneg (sq_nonneg ε) (sub_nonneg.mpr hw), ht,
    mul_nonneg (sq_nonneg ε) (sub_nonneg.mpr hD), mul_nonneg (sq_nonneg ‖z‖) (sub_nonneg.mpr hD),
    mul_nonneg (sq_nonneg L) (sq_nonneg (ε^2)), sq_nonneg (L*‖z‖^2), sq_nonneg (L*ε*‖z‖)]

/-- Uniform outer-cutoff error outside an inner neighborhood. -/
theorem cutoff_error_le (j : TameOrthogonalComplex) (P : V →L[ℝ] V) (x y u v : V)
    {χ : V → ℝ} {ε D M N k : ℝ} (hε : 0 < ε) (hk : 0 < k)
    (hD : ‖fderiv ℝ χ x‖ ≤ D) (hM : ∀ w, ‖P w‖ ≤ M*‖w‖)
    (hu : ‖u‖ = 1) (hv : ‖v‖ ≤ N) (hfar : k ≤ ‖P (x-y)‖) (hM₀ : 0 ≤ M) :
    |(fderiv ℝ χ x u * ⟪j.I (P (x-y)),P v⟫ -
      fderiv ℝ χ x v * ⟪j.I (P (x-y)),P u⟫) / (2*(ε^2+‖P (x-y)‖^2))| ≤ D*M*N/k := by
  let s := ‖P (x-y)‖
  have hs : 0 < s := hk.trans_le hfar
  have hD₀ : 0 ≤ D := (norm_nonneg _).trans hD
  have hN₀ : 0 ≤ N := (norm_nonneg _).trans hv
  have df (w : V) : |fderiv ℝ χ x w| ≤ D*‖w‖ :=
    ((fderiv ℝ χ x).le_opNorm w).trans (mul_le_mul_of_nonneg_right hD (norm_nonneg _))
  have inn (w : V) : |⟪j.I (P (x-y)),P w⟫| ≤ s*(M*‖w‖) := by
    calc
      _ ≤ ‖j.I (P (x-y))‖ * ‖P w‖ := abs_real_inner_le_norm ..
      _ ≤ _ := by rw [j.norm_I]; exact mul_le_mul_of_nonneg_left (hM w) hs.le
  have hn := abs_sub (fderiv ℝ χ x u * ⟪j.I (P (x-y)),P v⟫)
    (fderiv ℝ χ x v * ⟪j.I (P (x-y)),P u⟫)
  rw [abs_mul, abs_mul] at hn
  have hm := add_le_add (mul_le_mul (df u) (inn v) (abs_nonneg _) (by positivity))
    (mul_le_mul (df v) (inn u) (abs_nonneg _) (by positivity))
  rw [hu] at hm
  rw [abs_div, abs_of_pos (by positivity : 0 < 2*(ε^2+‖P (x-y)‖^2)),
    div_le_div_iff₀ (by positivity) hk]
  change _ * k ≤ D*M*N*(2*(ε^2+s^2))
  calc
    _ ≤ (2*D*s*M*‖v‖)*k := mul_le_mul_of_nonneg_right (hn.trans (by linarith only [hm])) hk.le
    _ ≤ (2*D*s*M*N)*s := by gcongr
    _ ≤ _ := by nlinarith only [mul_nonneg (mul_nonneg (mul_nonneg hD₀ hM₀) hN₀) (sq_nonneg ε)]

end SmoothPoincare.QAF.TameOrthogonalComplex
