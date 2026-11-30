import SmoothPoincare.MasterTwo.CompactHodgeFourierEntry

/-! # A full derivative at the initial negative order from one frequency bound
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The norm and transform refer to the original Lebesgue chart density. -/

noncomputable section
open MeasureTheory FourierTransform
open scoped SchwartzMap
namespace SmoothPoincare.MasterTwo

/-- One uniform frequency derivative bound for an L¹ density gains a full
Sobolev order in four dimensions. Both low and high frequencies are included. -/
theorem compactHodge_frequencyGain {u : PoleModel → ℂ} (hu : Integrable u) {B : ℝ}
    (hB : ∀ v : PoleModel, ‖v‖ * ‖𝓕 u v‖ ≤ B) :
    TemperedDistribution.MemSobolev (-2) 2 (hu.toL1 u : 𝓢'(PoleModel, ℂ)) ∧
      (∫ v, (1 + ‖v‖ ^ 2) ^ (-2 : ℝ) * ‖𝓕 u v‖ ^ 2) ≤
        ((∫ x, ‖u x‖) ^ 2 + B ^ 2) * ∫ v : PoleModel, (1 + ‖v‖ ^ 2) ^ (-3 : ℝ) := by
  let A := ∫ x, ‖u x‖
  have hA (v : PoleModel) : ‖𝓕 u v‖ ≤ A := by
    rw [Real.fourier_eq]
    exact (norm_integral_le_integral_norm _).trans_eq (by simp only [A, Circle.norm_smul])
  have hp (v : PoleModel) :
      (1 + ‖v‖ ^ 2) ^ (-2 : ℝ) * ‖𝓕 u v‖ ^ 2 ≤
        (A ^ 2 + B ^ 2) * (1 + ‖v‖ ^ 2) ^ (-3 : ℝ) := by
    have h0 : 0 < 1 + ‖v‖ ^ 2 := by positivity
    have hrew : (1 + ‖v‖ ^ 2) ^ (-2 : ℝ) =
        (1 + ‖v‖ ^ 2) ^ (-3 : ℝ) * (1 + ‖v‖ ^ 2) := by
      rw [← Real.rpow_add_one h0.ne']; norm_num
    have hsum := add_le_add (pow_le_pow_left₀ (norm_nonneg _) (hA v) 2)
      (pow_le_pow_left₀ (mul_nonneg (norm_nonneg _) (norm_nonneg _)) (hB v) 2)
    rw [hrew, mul_assoc, mul_comm (A ^ 2 + B ^ 2)]
    apply mul_le_mul_of_nonneg_left _ (Real.rpow_nonneg h0.le _)
    nlinarith only [hsum]
  have hdim : (Module.finrank ℝ PoleModel : ℝ) < 6 := by norm_num [PoleModel]
  have hi : Integrable (fun v : PoleModel => (1 + ‖v‖ ^ 2) ^ (-3 : ℝ)) := by
    convert integrable_rpow_neg_one_add_norm_sq (μ := volume) hdim using 1; norm_num
  have hdom := hi.const_mul (A ^ 2 + B ^ 2)
  have hc : Continuous (𝓕 u) := VectorFourier.fourierIntegral_continuous
    Real.continuous_fourierChar (innerSL ℝ).continuous₂ hu
  have he : Integrable (fun v : PoleModel => (1 + ‖v‖ ^ 2) ^ (-2 : ℝ) * ‖𝓕 u v‖ ^ 2) := by
    apply hdom.mono' (((Function.hasTemperateGrowth_one_add_norm_sq_rpow PoleModel (-2)).1.continuous.mul
      (hc.norm.pow 2)).aestronglyMeasurable)
    filter_upwards with v
    change ‖(1 + ‖v‖ ^ 2) ^ (-2 : ℝ) * ‖𝓕 u v‖ ^ 2‖ ≤ _
    rw [Real.norm_of_nonneg (mul_nonneg (Real.rpow_nonneg (by positivity) _) (sq_nonneg _))]
    exact hp v
  refine ⟨compactHodge_memSobolev_of_fourierEnergy hu (-2) he, ?_⟩
  rw [← integral_const_mul]
  exact integral_mono he hdom hp

end SmoothPoincare.MasterTwo
