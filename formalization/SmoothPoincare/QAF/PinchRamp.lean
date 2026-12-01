import SmoothPoincare.QAF.DyadicCutoff

/-! # A smooth ramp on the logarithmic radius

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
The ramp is the integrated cutoff at width four translated to the prescribed interval.
-/
noncomputable section
open Set
open scoped ContDiff
namespace SmoothPoincare.QAF

def pinchRamp (t : ℝ) : ℝ := dyadicCutoff (by norm_num : (0 : ℝ) < 4) (t+9)

theorem pinchRamp_contDiff : ContDiff ℝ ∞ pinchRamp :=
  (dyadicCutoff_contDiff _).comp (contDiff_id.add contDiff_const)

theorem pinchRamp_inner (t : ℝ) (ht : t ≤ -5) : pinchRamp t = 0 :=
  dyadicCutoff_eq_zero _ (by linarith)

theorem pinchRamp_outer (t : ℝ) (ht : -1 ≤ t) : pinchRamp t = 1 :=
  dyadicCutoff_eq_one _ (by linarith)

theorem pinchRamp_range (t : ℝ) : pinchRamp t ∈ Icc (0 : ℝ) 1 := dyadicCutoff_mem_Icc _ _

theorem pinchRamp_deriv (t : ℝ) : deriv pinchRamp t ∈ Icc (0 : ℝ) (1/2) := by
  have hd : deriv pinchRamp t = deriv (dyadicCutoff (by norm_num : (0:ℝ)<4)) (t+9) := by
    have h := ((dyadicCutoff_contDiff (by norm_num : (0:ℝ)<4)).differentiable (by simp) (t+9)).hasDerivAt
    change deriv (fun x : ℝ => dyadicCutoff (by norm_num : (0:ℝ)<4) (x+9)) t = _
    simpa [Function.comp_def] using (h.comp t ((hasDerivAt_id t).add_const 9)).deriv
  rw [hd]
  exact ⟨(dyadicCutoff_monotone _).deriv_nonneg, (le_abs_self _).trans
    ((dyadicCutoff_abs_deriv_le _ _).trans (by norm_num))⟩

end SmoothPoincare.QAF
