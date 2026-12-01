import SmoothPoincare.QAF.CollarBand
import DifferentialGeometry.Topology.Diffeomorph.TimeDependentFlow
import Mathlib.Analysis.ODE.Gronwall

/-! # Backward trapping for the supported Moser flow
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section
open DifferentialGeometry Manifold Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.QAF

/-- Compare the backward trajectory with the stationary point of the cut on
the terminal ray. The constant is a Lipschitz bound for the supported field. -/
theorem exists_backwardCollarEstimate {s : ℝ} (hs : 0 < s) (X : ℝ × PoleModel → PoleModel)
    (hX : ContDiff ℝ ∞ X) (hc : HasCompactSupport X)
    (hfix : ∀ t x, ‖x‖ = s → X (t,x) = 0) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ y : PoleModel,
      |‖Diffeomorph.timeDependentFlow X hX hc 1 t y‖-s| ≤ |‖y‖-s| * Real.exp (C*(1-t)) := by
  obtain ⟨K,hK⟩ := ContDiff.lipschitzWith_of_hasCompactSupport hc hX (by simp)
  refine ⟨K,K.coe_nonneg,?_⟩
  intro t ht y
  let n := (cartesianDirection y).val
  have hn : ‖n‖ = 1 := mem_sphere_zero_iff_norm.mp (cartesianDirection y).property
  have hy : ‖y‖ • n = y := by
    by_cases h : y = 0
    · simp [h]
    · rw [show n = ‖y‖⁻¹ • y from cartesianDirection_val h, smul_inv_smul₀ (norm_ne_zero_iff.mpr h)]
  let b := s • n
  have hb : ‖b‖ = s := by simp [b, norm_smul, Real.norm_of_nonneg hs.le, hn]
  have hdist : dist y b = |‖y‖-s| := by
    rw [dist_eq_norm]
    change ‖y - s • n‖ = _
    conv_lhs => rw [← hy, ← sub_smul, norm_smul, hn, mul_one, Real.norm_eq_abs]
  let γ (v : ℝ) := Diffeomorph.timeDependentFlow X hX hc 1 (1-v) y
  let V (v : ℝ) (z : PoleModel) := -X (1-v,z)
  have hdγ (v : ℝ) : HasDerivAt γ (V v (γ v)) v := by
    have hflow := Diffeomorph.isIntegralCurve_timeDependentFlow X hX hc 1 y (1-v)
    simpa [γ,V,Function.comp_def] using hflow.scomp v ((hasDerivAt_id v).const_sub (1 : ℝ))
  have hdconst (v : ℝ) : HasDerivAt (fun _ : ℝ => b) (V v b) v := by
    simpa [V,hfix _ _ hb] using hasDerivAt_const v b
  have hV (v : ℝ) : LipschitzWith K (V v) := by
    intro z w
    simpa [V, Prod.edist_eq] using hK (1-v,z) (1-v,w)
  have hγ0 : γ 0 = y := by simp [γ]
  have hdist' := dist_le_of_trajectories_ODE (f := γ) (g := fun _ => b) (a := 0) (b := 1)
    hV (continuous_iff_continuousAt.mpr (fun v => (hdγ v).continuousAt)).continuousOn
    (fun v _ => (hdγ v).hasDerivWithinAt) continuousOn_const
    (fun v _ => (hdconst v).hasDerivWithinAt) (le_of_eq (hγ0 ▸ hdist : dist (γ 0) b = |‖y‖-s|))
    (1-t) (by constructor <;> linarith [ht.1, ht.2])
  have hab := abs_norm_sub_norm_le (γ (1-t)) b
  rw [hb, ← dist_eq_norm] at hab
  simpa [γ] using hab.trans hdist'

/-- The explicit terminal open band lies strictly inside the field's uncut
region throughout every backward trajectory, including its initial endpoint. -/
theorem exists_trappedTerminalCollar {s d : ℝ} (hs : 0 < s) (hd : 0 < d)
    (X : ℝ × PoleModel → PoleModel) (hX : ContDiff ℝ ∞ X) (hc : HasCompactSupport X)
    (hfix : ∀ t x, ‖x‖ = s → X (t,x) = 0) :
    ∃ C : ℝ, 0 ≤ C ∧ let a := d * Real.exp (-C) / 2
      0 < a ∧ a ≤ d/2 ∧ ∀ y : PoleModel, |‖y‖-s| < a → ∀ t ∈ Icc (0 : ℝ) 1,
        |‖Diffeomorph.timeDependentFlow X hX hc 1 t y‖-s| < d := by
  obtain ⟨C,hC,h⟩ := exists_backwardCollarEstimate hs X hX hc hfix
  refine ⟨C, hC, ?_⟩
  dsimp only
  refine ⟨by positivity, ?_, ?_⟩
  · have := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hC)
    linarith [mul_le_mul_of_nonneg_left this hd.le]
  · intro y hy t ht
    have ht' : C*(1-t) ≤ C := by nlinarith [mul_nonneg hC ht.1]
    have hbound := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ht') (abs_nonneg (‖y‖-s))
    have hlt := mul_lt_mul_of_pos_right hy (Real.exp_pos C)
    have he : d * Real.exp (-C) / 2 * Real.exp C = d/2 := by
      rw [Real.exp_neg]
      field_simp
    rw [he] at hlt
    exact (h t ht y).trans_lt (hbound.trans_lt (hlt.trans (by linarith)))

end SmoothPoincare.QAF
