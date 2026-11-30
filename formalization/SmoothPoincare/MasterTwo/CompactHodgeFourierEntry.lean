import Mathlib.Analysis.Distribution.Sobolev
import SmoothPoincare.MasterTwo.PoleData

/-! # Negative-order Sobolev entry for integrable compact-chart coefficients -/

open MeasureTheory FourierTransform
open scoped SchwartzMap RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private theorem integrable_bessel_weight :
    Integrable (fun ξ : PoleModel => (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ)) := by
  have hDim : (Module.finrank ℝ PoleModel : ℝ) < 6 := by norm_num [PoleModel]
  convert integrable_rpow_neg_one_add_norm_sq (μ := volume) hDim using 1
  norm_num

private theorem fourier_continuous {f : PoleModel → ℂ} (hf : Integrable f) :
    Continuous (𝓕 f) := by
  exact VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar
    (innerSL ℝ).continuous₂ hf

/-- The order-minus-three Fourier energy is finite and bounded by the squared `L¹` norm
times the integral of the squared Bessel weight. -/
theorem compactHodgeFourierEntry_estimate {f : PoleModel → ℂ} (hf : Integrable f) :
    Integrable (fun ξ => (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 f ξ‖ ^ 2) ∧
      (∫ ξ, (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 f ξ‖ ^ 2) ≤
        (∫ x, ‖f x‖) ^ 2 * (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ)) := by
  have hFourier (ξ : PoleModel) : ‖𝓕 f ξ‖ ≤ ∫ x, ‖f x‖ := by
    rw [Real.fourier_eq]
    simpa only [Circle.norm_smul] using norm_integral_le_integral_norm
      (fun x => Real.fourierChar (-inner ℝ x ξ) • f x)
  have hBound (ξ : PoleModel) : (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 f ξ‖ ^ 2 ≤
      (∫ x, ‖f x‖) ^ 2 * (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) := by
    rw [mul_comm ((∫ x, ‖f x‖) ^ 2)]
    gcongr
    exact hFourier ξ
  have hDom := integrable_bessel_weight.const_mul ((∫ x, ‖f x‖) ^ 2)
  have hWeight := (Function.hasTemperateGrowth_one_add_norm_sq_rpow PoleModel (-3)).1.continuous
  have hEnergy : Integrable (fun ξ => (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 f ξ‖ ^ 2) := by
    apply hDom.mono' (hWeight.mul ((fourier_continuous hf).norm.pow 2)).aestronglyMeasurable
    filter_upwards with ξ
    have hNonneg : 0 ≤ (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 f ξ‖ ^ 2 :=
      mul_nonneg (Real.rpow_nonneg (by positivity) _) (sq_nonneg _)
    change ‖(1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 f ξ‖ ^ 2‖ ≤ _
    rw [Real.norm_eq_abs, abs_of_nonneg hNonneg]
    exact hBound ξ
  refine ⟨hEnergy, ?_⟩
  rw [← integral_const_mul]
  exact integral_mono hEnergy hDom hBound

/-- An integrable density with finite weighted Fourier energy defines a genuine
Sobolev distribution of that order in the original Euclidean volume. -/
theorem compactHodge_memSobolev_of_fourierEnergy {f : PoleModel → ℂ} (hf : Integrable f) (s : ℝ)
    (henergy : Integrable (fun ξ => (1 + ‖ξ‖ ^ 2) ^ s * ‖𝓕 f ξ‖ ^ 2)) :
    TemperedDistribution.MemSobolev s 2 (hf.toL1 f : 𝓢'(PoleModel, ℂ)) := by
  let b : PoleModel → ℂ := fun ξ => ((1 + ‖ξ‖ ^ 2) ^ (s / 2) : ℝ)
  let w : PoleModel → ℂ := fun ξ => b ξ * 𝓕 f ξ
  have hb : b.HasTemperateGrowth := by dsimp [b]; fun_prop
  have hwMeas : AEStronglyMeasurable w :=
    (hb.1.continuous.mul (fourier_continuous hf)).aestronglyMeasurable
  have hw : MemLp w 2 := by
    rw [memLp_two_iff_integrable_sq_norm hwMeas]
    apply henergy.congr
    filter_upwards with ξ
    simp only [w, b, norm_mul, Complex.norm_real, Real.norm_eq_abs, mul_pow, sq_abs]
    rw [← Real.rpow_mul_natCast (by positivity)]
    congr 2
    ring
  rw [TemperedDistribution.memSobolev_iff_exists_smulLeftCLM_fourier]
  refine ⟨hw.toLp w, ?_⟩
  ext φ
  let ψ := SchwartzMap.smulLeftCLM ℂ b φ
  simp only [TemperedDistribution.smulLeftCLM_apply_apply, TemperedDistribution.fourier_apply,
    Lp.toTemperedDistribution_apply]
  change (∫ x, (𝓕 ψ) x • hf.toL1 f x) = ∫ ξ, φ ξ • hw.toLp w ξ
  calc
    _ = ∫ x, 𝓕 (ψ : PoleModel → ℂ) x • f x := by
      apply integral_congr_ae
      filter_upwards [hf.coeFn_toL1] with x hx
      rw [SchwartzMap.fourier_coe, hx]
    _ = ∫ ξ, ψ ξ • 𝓕 f ξ := by
      simpa only [Real.fourier_eq, VectorFourier.fourierIntegral, flip_innerₗ, innerₗ_apply_apply] using
        (VectorFourier.integral_fourierIntegral_smul_eq_flip (L := innerₗ PoleModel)
          Real.continuous_fourierChar continuous_inner ψ.integrable hf)
    _ = _ := by
      apply integral_congr_ae
      filter_upwards [hw.coeFn_toLp] with ξ hξ
      rw [hξ]
      simp only [ψ, w, SchwartzMap.smulLeftCLM_apply_apply hb, smul_eq_mul]
      ring

/-- An integrable complex coefficient defines a tempered distribution in `H^{-3,2}` on
the Euclidean chart. -/
theorem compactHodgeFourierEntry_memSobolev {f : PoleModel → ℂ} (hf : Integrable f) :
    TemperedDistribution.MemSobolev (-3) 2 (hf.toL1 f : 𝓢'(PoleModel, ℂ)) :=
  compactHodge_memSobolev_of_fourierEnergy hf (-3) (compactHodgeFourierEntry_estimate hf).1

/-- Extend a real coefficient by zero from an open chart ball. Its complexification has
the order-minus-three Fourier bound with the `L¹` norm on that same ball, and the
corresponding tempered distribution belongs to `H^{-3,2}`. -/
theorem compactHodgeFourierEntry_onBall {f : PoleModel → ℝ} {c : PoleModel} {R : ℝ}
    (hf : IntegrableOn f (Metric.ball c R)) :
    let F := (Metric.ball c R).indicator (fun x => (f x : ℂ))
    TemperedDistribution.MemSobolev (-3) 2
      ((hf.ofReal.integrable_indicator Metric.isOpen_ball.measurableSet).toL1 F : 𝓢'(PoleModel, ℂ)) ∧
    Integrable (fun ξ => (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 F ξ‖ ^ 2) ∧
      (∫ ξ, (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 F ξ‖ ^ 2) ≤
        (∫ x in Metric.ball c R, ‖f x‖) ^ 2 *
          (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ (-3 : ℝ)) := by
  intro F
  have hF : Integrable F := hf.ofReal.integrable_indicator Metric.isOpen_ball.measurableSet
  obtain ⟨hEnergy, hBound⟩ := compactHodgeFourierEntry_estimate hF
  refine ⟨compactHodgeFourierEntry_memSobolev hF, hEnergy, ?_⟩
  simpa only [F, norm_indicator_eq_indicator_norm, Complex.norm_real,
    Real.norm_eq_abs, integral_indicator Metric.isOpen_ball.measurableSet] using hBound

end SmoothPoincare.MasterTwo
