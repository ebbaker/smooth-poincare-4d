import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

/-! # A normalized smooth cutoff on one dyadic shell

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
QAF-F10-E02, checkout `d3fa7e6`, routed to `gpt-6.2-sol` at ultra effort.
The construction follows the integrated bump in `prop:shell`.
-/

noncomputable section

open MeasureTheory Set
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

private def cutoffBump {s : ℝ} (hs : 0 < s) : ContDiffBump (3 * s / 2) where
  rIn := s / 4
  rOut := 3 * s / 8
  rIn_pos := by linarith
  rIn_lt_rOut := by linarith

private def cutoffMass {s : ℝ} (hs : 0 < s) : ℝ :=
  ∫ x in s..(2 * s), cutoffBump hs x

private theorem cutoffMass_lower {s : ℝ} (hs : 0 < s) : s / 2 ≤ cutoffMass hs := by
  have hcont : Continuous (cutoffBump hs : ℝ → ℝ) := (cutoffBump hs).continuous
  have hmono : (∫ x in (5 * s / 4)..(7 * s / 4), cutoffBump hs x) ≤ cutoffMass hs := by
    apply intervalIntegral.integral_mono_interval (by linarith) (by linarith) (by linarith)
    · exact Filter.Eventually.of_forall (cutoffBump hs).nonneg'
    · exact hcont.intervalIntegrable _ _
  have hone : (∫ x in (5 * s / 4)..(7 * s / 4), cutoffBump hs x) = s / 2 := by
    have hconst := intervalIntegral.integral_congr (f := fun x => cutoffBump hs x) (g := fun _ => 1)
      (a := 5 * s / 4) (b := 7 * s / 4) (μ := volume)
    rw [uIcc_of_le (by linarith)] at hconst
    rw [hconst]
    · rw [intervalIntegral.integral_const]
      simp only [smul_eq_mul, mul_one]
      ring
    · intro x hx
      apply (cutoffBump hs).one_of_mem_closedBall
      change dist x (3 * s / 2) ≤ s / 4
      rw [Real.dist_eq, abs_le]
      exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
  rwa [hone] at hmono

private theorem cutoffMass_pos {s : ℝ} (hs : 0 < s) : 0 < cutoffMass hs :=
  (by linarith : 0 < s / 2).trans_le (cutoffMass_lower hs)

/-- The antiderivative of the compactly supported bump, divided by its total mass. -/
def dyadicCutoff {s : ℝ} (hs : 0 < s) (r : ℝ) : ℝ :=
  (∫ x in s..r, cutoffBump hs x) / cutoffMass hs

private theorem dyadicCutoff_hasDerivAt {s : ℝ} (hs : 0 < s) (r : ℝ) :
    HasDerivAt (dyadicCutoff hs) (cutoffBump hs r / cutoffMass hs) r := by
  have hc : Continuous (cutoffBump hs : ℝ → ℝ) := (cutoffBump hs).continuous
  exact (intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _)
    (hc.stronglyMeasurableAtFilter volume (𝓝 r)) hc.continuousAt).div_const _

/-- The same cutoff is smooth on all of the real line. -/
theorem dyadicCutoff_contDiff {s : ℝ} (hs : 0 < s) : ContDiff ℝ ∞ (dyadicCutoff hs) := by
  apply contDiff_infty_iff_deriv.mpr
  refine ⟨fun r => (dyadicCutoff_hasDerivAt hs r).differentiableAt, ?_⟩
  rw [funext fun r => (dyadicCutoff_hasDerivAt hs r).deriv]
  exact (cutoffBump hs).contDiff.div_const _

/-- The zero plateau includes an open neighborhood of the whole inner ray. -/
theorem dyadicCutoff_eq_zero {s : ℝ} (hs : 0 < s) {r : ℝ} (hr : r ≤ 9 * s / 8) :
    dyadicCutoff hs r = 0 := by
  have he : (∫ x in s..r, cutoffBump hs x) = ∫ _ : ℝ in s..r, (0 : ℝ) := by
    apply intervalIntegral.integral_congr
    intro x hx
    have hx' : x ≤ 9 * s / 8 := hx.2.trans (max_le (by linarith) hr)
    apply (cutoffBump hs).zero_of_le_dist
    change 3 * s / 8 ≤ dist x (3 * s / 2)
    rw [Real.dist_eq, abs_of_nonpos (by linarith)]
    linarith
  simp [dyadicCutoff, he]

/-- The one plateau starts strictly inside the outer radius and continues indefinitely. -/
theorem dyadicCutoff_eq_one {s : ℝ} (hs : 0 < s) {r : ℝ} (hr : 15 * s / 8 ≤ r) :
    dyadicCutoff hs r = 1 := by
  have hc : Continuous (cutoffBump hs : ℝ → ℝ) := (cutoffBump hs).continuous
  have he : (∫ x in r..(2 * s), cutoffBump hs x) = 0 := by
    rw [← intervalIntegral.integral_zero]
    apply intervalIntegral.integral_congr
    intro x hx
    have hx' : 15 * s / 8 ≤ x := (le_min hr (by linarith)).trans hx.1
    apply (cutoffBump hs).zero_of_le_dist
    change 3 * s / 8 ≤ dist x (3 * s / 2)
    rw [Real.dist_eq, abs_of_nonneg (by linarith)]
    linarith
  have h := intervalIntegral.integral_add_adjacent_intervals
    (hc.intervalIntegrable (μ := volume) s r) (hc.intervalIntegrable r (2 * s))
  rw [he, add_zero] at h
  rw [dyadicCutoff, h]
  exact div_self (cutoffMass_pos hs).ne'

/-- The normalized bump integral is nondecreasing. -/
theorem dyadicCutoff_monotone {s : ℝ} (hs : 0 < s) : Monotone (dyadicCutoff hs) := by
  intro r t hrt
  have hc : Continuous (cutoffBump hs : ℝ → ℝ) := (cutoffBump hs).continuous
  have hp := intervalIntegral.integral_nonneg_of_forall (μ := volume) hrt (cutoffBump hs).nonneg'
  have h := intervalIntegral.integral_add_adjacent_intervals
    (hc.intervalIntegrable (μ := volume) s r) (hc.intervalIntegrable r t)
  apply div_le_div_of_nonneg_right _ (cutoffMass_pos hs).le
  linarith

theorem dyadicCutoff_mem_Icc {s : ℝ} (hs : 0 < s) (r : ℝ) :
    dyadicCutoff hs r ∈ Icc (0 : ℝ) 1 := by
  have hl := dyadicCutoff_monotone hs (min_le_right s r)
  have hu := dyadicCutoff_monotone hs (le_max_right (2 * s) r)
  rw [dyadicCutoff_eq_zero hs ((min_le_left s r).trans (by linarith))] at hl
  rw [dyadicCutoff_eq_one hs ((by linarith : 15 * s / 8 ≤ 2 * s).trans
    (le_max_left (2 * s) r))] at hu
  exact ⟨hl, hu⟩

/-- The absolute derivative bound uses the whole inner half of the bump's mass. -/
theorem dyadicCutoff_abs_deriv_le {s : ℝ} (hs : 0 < s) (r : ℝ) :
    |deriv (dyadicCutoff hs) r| ≤ 2 / s := by
  rw [(dyadicCutoff_hasDerivAt hs r).deriv,
    abs_of_nonneg (div_nonneg (cutoffBump hs).nonneg (cutoffMass_pos hs).le)]
  calc
    _ ≤ 1 / cutoffMass hs := div_le_div_of_nonneg_right (cutoffBump hs).le_one (cutoffMass_pos hs).le
    _ ≤ 1 / (s / 2) := one_div_le_one_div_of_le (by linarith) (cutoffMass_lower hs)
    _ = 2 / s := by field_simp

end SmoothPoincare.QAF
