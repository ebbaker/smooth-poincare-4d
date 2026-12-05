import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Ring

/-! # Conformal trace at a zero (F3-RTS-E01)

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026,
using the bounded `gpt-6.2-sol` / ultra configuration at `1c7c4dc8b301`.

Equation `eq:intro-trace` and Theorem `thm:critical` of
`inertial_twistor_energy.tex` (SHA-256 prefix `8cddb6a89115`) give the
pointwise trace with residual density `d` and spinor density `s`.
Here the trace and a zero of `s` are hypotheses.
-/

open MeasureTheory

namespace SmoothPoincare.Master3.RealTime

/-- The conformal trace at a zero forces the nonnegative defect to vanish. -/
theorem zeroDefect_of_trace_at_zero {V lam d : ℝ} (hV : 0 < V) (hlam : 0 ≤ lam)
    (hd : 0 ≤ d) (htrace : 3 * d = -2 * lam / V) : lam = 0 := by
  by_contra hne
  have hlam_pos : 0 < lam := lt_of_le_of_ne hlam (fun h => hne h.symm)
  have hneg : -2 * lam / V < 0 :=
    div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by norm_num) hlam_pos) hV
  have hnonneg : 0 ≤ 3 * d := mul_nonneg (by norm_num) hd
  rw [htrace] at hnonneg
  exact (not_lt_of_ge hnonneg) hneg

/-- The pointwise trace and one zero of the spinor density force the residual
density to vanish at every point. -/
theorem residual_eq_zero_of_conformalTrace {X : Type*} [MeasurableSpace X]
    (μ : MeasureTheory.Measure X) (d s : X → ℝ) {V : ℝ} (hV : 0 < V)
    (hd : ∀ x, 0 ≤ d x)
    (htrace : ∀ x, 3 * d x = (∫ y, d y ∂μ) * (5 * s x - 2 / V))
    (hzero : ∃ x, s x = 0) : ∀ x, d x = 0 := by
  obtain ⟨x, hs⟩ := hzero
  have hintegral : (∫ y, d y ∂μ) = 0 := by
    apply zeroDefect_of_trace_at_zero hV (integral_nonneg hd) (hd x)
    rw [htrace x, hs]
    ring
  intro y
  have hy := htrace y
  rw [hintegral, zero_mul] at hy
  exact (mul_eq_zero.mp hy).resolve_left (by norm_num)

end SmoothPoincare.Master3.RealTime
