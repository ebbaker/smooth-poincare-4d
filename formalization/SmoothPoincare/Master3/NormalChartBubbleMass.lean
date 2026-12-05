import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import SmoothPoincare.Variational.BourMarkedEnd

/-! # Euclidean masses of the fourth and fifth powers of the bubble

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex
assistance. Bounded F3-CHI-E02 revision 5, configured gpt-6.2-sol / ultra.
Independent serving telemetry is unavailable. Input `7ec81814aea7`, Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.

This is the flat Lebesgue model of the moment calculation in NMS `prop:wide`
and Master 3 §7.2. The polar measure is the one induced by Euclidean volume.
-/

set_option autoImplicit false

noncomputable section

open Filter MeasureTheory Set
open scoped Topology

namespace SmoothPoincare.Master3

local notation "E₄" => EuclideanSpace ℝ (Fin 4)

private theorem radialBubbleMass {p : ℝ} (hp : 0 < p) :
    IntegrableOn (fun t : ℝ => t ^ 3 * (1 + t ^ 2) ^ (-(p + 2))) (Ioi 0) ∧
      (∫ t : ℝ in Ioi (0 : ℝ), t ^ 3 * (1 + t ^ 2) ^ (-(p + 2))) =
        1 / (2 * p * (p + 1)) := by
  let F : ℝ → ℝ := fun t => (1 + t ^ 2) ^ (-(p + 1)) / (2 * (p + 1)) -
    (1 + t ^ 2) ^ (-p) / (2 * p)
  let K : ℝ → ℝ := fun t => t ^ 3 * (1 + t ^ 2) ^ (-(p + 2))
  have hpOne : 0 < p + 1 := by positivity
  have hderiv : ∀ t ∈ Ici (0 : ℝ), HasDerivAt F (K t) t := by
    intro t _
    have hbase : HasDerivAt (fun s : ℝ => 1 + s ^ 2) (2 * t) t := by
      simpa only [Nat.cast_ofNat, Nat.reduceSub, pow_one] using
        (hasDerivAt_pow 2 t).const_add 1
    have hne : 1 + t ^ 2 ≠ 0 := by positivity
    have h₁ := (hbase.rpow_const (p := -(p + 1)) (Or.inl hne)).div_const (2 * (p + 1))
    have h₀ := (hbase.rpow_const (p := -p) (Or.inl hne)).div_const (2 * p)
    convert (h₁.sub h₀) using 1
    dsimp [K]
    rw [show -(p + 1) - 1 = -(p + 2) by ring,
      show -p - 1 = -(p + 2) + 1 by ring, Real.rpow_add_one hne]
    field_simp [hp.ne', hpOne.ne']
    ring
  have hnonneg : ∀ t ∈ Ioi (0 : ℝ), 0 ≤ K t := by
    intro t ht
    exact mul_nonneg (pow_nonneg (le_of_lt ht) _) (by positivity)
  have hbase : Tendsto (fun t : ℝ => 1 + t ^ 2) atTop atTop :=
    tendsto_atTop_add_const_left atTop 1 (tendsto_pow_atTop (by norm_num))
  have h₁ := ((tendsto_rpow_neg_atTop hpOne).comp hbase).div_const (2 * (p + 1))
  have h₀ := ((tendsto_rpow_neg_atTop hp).comp hbase).div_const (2 * p)
  have hlim : Tendsto F atTop (𝓝 0) := by
    simpa only [F, Function.comp_apply, zero_div, sub_zero] using h₁.sub h₀
  refine ⟨integrableOn_Ioi_deriv_of_nonneg' hderiv hnonneg hlim, ?_⟩
  change (∫ t in Ioi (0 : ℝ), K t) = _
  rw [integral_Ioi_of_hasDerivAt_of_nonneg' hderiv hnonneg hlim]
  simp only [F, zero_pow (by decide : (2 : ℕ) ≠ 0), add_zero, Real.one_rpow]
  field_simp [hp.ne', hpOne.ne']
  ring

/-- Model integrability in Euclidean dimension four for every exponent above two. -/
theorem integrable_normalChartBubbleUnit {m : ℝ} (hm : 2 < m) :
    Integrable (fun y : E₄ => (1 + ‖y‖ ^ 2) ^ (-m)) volume := by
  have h := (radialBubbleMass (p := m - 2) (sub_pos.mpr hm)).1
  rw [show -(m - 2 + 2) = -m by ring] at h
  exact (integrable_fun_norm_addHaar (volume : Measure E₄)
    (f := fun t : ℝ => (1 + t ^ 2) ^ (-m))).2 (by
      simpa only [finrank_euclideanSpace_fin, Nat.reduceSub, smul_eq_mul] using h)

private theorem integral_normalChartBubbleUnit {m : ℝ} (hm : 2 < m) :
    (∫ y : E₄, (1 + ‖y‖ ^ 2) ^ (-m) ∂volume) = Real.pi ^ 2 / ((m - 1) * (m - 2)) := by
  have h := (radialBubbleMass (p := m - 2) (sub_pos.mpr hm)).2
  rw [show -(m - 2 + 2) = -m by ring] at h
  rw [integral_fun_norm_addHaar (volume : Measure E₄) (fun t : ℝ => (1 + t ^ 2) ^ (-m)),
    ← smul_assoc, nsmul_eq_mul, ← Measure.toSphere_real_apply_univ, bourEuclideanUnitLinkArea]
  simp only [finrank_euclideanSpace_fin, Nat.reduceSub, smul_eq_mul]
  rw [h]
  have hm₁ : m - 1 ≠ 0 := by linarith
  have hm₂ : m - 2 ≠ 0 := by linarith
  have hm₃ : m - 2 + 1 ≠ 0 := by linarith
  field_simp [hm₁, hm₂, hm₃]
  ring

/-- Exact fourth moment in Euclidean four-space. -/
theorem integral_normalChartBubbleUnit_four :
    (∫ y : E₄, (1 + ‖y‖ ^ 2) ^ (-(4 : ℝ)) ∂volume) = Real.pi ^ 2 / 6 := by
  convert integral_normalChartBubbleUnit (m := 4) (by norm_num) using 1
  norm_num

/-- Exact fifth moment in Euclidean four-space. -/
theorem integral_normalChartBubbleUnit_five :
    (∫ y : E₄, (1 + ‖y‖ ^ 2) ^ (-(5 : ℝ)) ∂volume) = Real.pi ^ 2 / 12 := by
  convert integral_normalChartBubbleUnit (m := 5) (by norm_num) using 1
  norm_num

/-- The uncut metric-bubble profile in the flat model. -/
def normalChartBubble (r : ℝ) (y : E₄) : ℝ := r / (r ^ 2 + ‖y‖ ^ 2)

private theorem integral_normalChartBubble_scaling {r : ℝ} (hr : 0 < r) (n : ℕ) :
    (∫ y : E₄, normalChartBubble r y ^ n ∂volume) =
      r ^ 4 * ((r⁻¹) ^ n * (∫ y : E₄, (1 + ‖y‖ ^ 2) ^ (-(n : ℝ)) ∂volume)) := by
  have hscale := Measure.integral_comp_smul_of_nonneg (volume : Measure E₄)
    (fun y => normalChartBubble r y ^ n) r (hR := hr.le)
  simp only [finrank_euclideanSpace_fin, smul_eq_mul] at hscale
  have hpt (y : E₄) : normalChartBubble r (r • y) ^ n =
      r⁻¹ ^ n * (1 + ‖y‖ ^ 2) ^ (-(n : ℝ)) := by
    rw [normalChartBubble, norm_smul, Real.norm_of_nonneg hr.le, Real.rpow_neg (by positivity),
      Real.rpow_natCast, ← inv_pow, ← mul_pow]
    congr 1
    have ha : r ^ 2 + (r * ‖y‖) ^ 2 ≠ 0 := by positivity
    have hb : 1 + ‖y‖ ^ 2 ≠ 0 := by positivity
    field_simp [hr.ne', ha, hb]
  simp_rw [hpt, integral_const_mul] at hscale
  calc
    (∫ y : E₄, normalChartBubble r y ^ n ∂volume) =
        r ^ 4 * ((r ^ 4)⁻¹ * ∫ y : E₄, normalChartBubble r y ^ n ∂volume) := by
      rw [← mul_assoc, mul_inv_cancel₀ (pow_ne_zero _ hr.ne'), one_mul]
    _ = _ := by rw [← hscale]

/-- The fourth moment is invariant under the physical bubble scaling. -/
theorem integral_normalChartBubble_four {r : ℝ} (hr : 0 < r) :
    (∫ y : E₄, normalChartBubble r y ^ 4 ∂volume) = Real.pi ^ 2 / 6 := by
  rw [integral_normalChartBubble_scaling hr, Nat.cast_ofNat, integral_normalChartBubbleUnit_four,
    inv_pow, ← mul_assoc, mul_inv_cancel₀ (pow_ne_zero _ hr.ne'), one_mul]

/-- The fifth moment equals its unit-scale value divided by `r`. -/
theorem integral_normalChartBubble_five {r : ℝ} (hr : 0 < r) :
    (∫ y : E₄, normalChartBubble r y ^ 5 ∂volume) = Real.pi ^ 2 / (12 * r) := by
  rw [integral_normalChartBubble_scaling hr, Nat.cast_ofNat, integral_normalChartBubbleUnit_five]
  field_simp [hr.ne']

end SmoothPoincare.Master3
