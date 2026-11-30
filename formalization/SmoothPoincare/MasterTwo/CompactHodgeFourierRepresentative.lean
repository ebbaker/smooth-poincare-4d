import SmoothPoincare.MasterTwo.CompactHodgeFourierEntry
import Mathlib.Analysis.Fourier.FourierTransformDeriv

/-! # Smooth representatives of rapidly decaying Fourier rows

M2F-01 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The representative is the inverse Fourier transform of the actual integrable row.
-/

noncomputable section

open MeasureTheory FourierTransform
open scoped ContDiff SchwartzMap RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private theorem compactHodge_continuous_fourier {u : PoleModel → ℂ} (hu : Integrable u) :
    Continuous (𝓕 u) :=
  VectorFourier.fourierIntegral_continuous Real.continuous_fourierChar
    (innerSL ℝ).continuous₂ hu

private theorem one_add_norm_pow_mul_fourier_bounded {u : PoleModel → ℂ}
    (hRapid : ∀ n : ℕ, ∃ B : ℝ, ∀ v, ‖v‖ ^ n * ‖𝓕 u v‖ ≤ B) (n : ℕ) :
    ∃ C : ℝ, ∀ v, (1 + ‖v‖) ^ n * ‖𝓕 u v‖ ≤ C := by
  obtain ⟨B₀, hB₀⟩ := hRapid 0
  obtain ⟨Bₙ, hBₙ⟩ := hRapid n
  refine ⟨2 ^ n * max B₀ Bₙ, fun v => ?_⟩
  by_cases hv : ‖v‖ ≤ 1
  · calc
      _ ≤ (2 : ℝ) ^ n * ‖𝓕 u v‖ := by
        exact mul_le_mul_of_nonneg_right
          (pow_le_pow_left₀ (by positivity) (by linarith) n) (norm_nonneg _)
      _ ≤ _ := mul_le_mul_of_nonneg_left
        ((by simpa using hB₀ v : ‖𝓕 u v‖ ≤ B₀).trans (le_max_left _ _)) (by positivity)
  · calc
      _ ≤ (2 * ‖v‖) ^ n * ‖𝓕 u v‖ := by
        exact mul_le_mul_of_nonneg_right
          (pow_le_pow_left₀ (by positivity) (by linarith [le_of_not_ge hv]) n) (norm_nonneg _)
      _ = 2 ^ n * (‖v‖ ^ n * ‖𝓕 u v‖) := by rw [mul_pow, mul_assoc]
      _ ≤ _ := mul_le_mul_of_nonneg_left ((hBₙ v).trans (le_max_right _ _)) (by positivity)

/-- Rapid decay of the actual Fourier transform gives all integer moments with the
weight `(1 + ‖v‖)^n`, in the Euclidean volume of the original row. -/
theorem compactHodge_fourier_one_add_norm_moment {u : PoleModel → ℂ} (hu : Integrable u)
    (hRapid : ∀ n : ℕ, ∃ B : ℝ, ∀ v, ‖v‖ ^ n * ‖𝓕 u v‖ ≤ B) (n : ℕ) :
    Integrable (fun v => (1 + ‖v‖) ^ n * ‖𝓕 u v‖) := by
  have hDim : (Module.finrank ℝ PoleModel : ℝ) < 5 := by norm_num [PoleModel]
  have hKernel : Integrable (fun v : PoleModel => ((1 + ‖v‖) ^ (5 : ℕ))⁻¹) := by
    convert integrable_one_add_norm (μ := volume) hDim using 1
    funext v
    rw [Real.rpow_neg (by positivity)]
    norm_num
  obtain ⟨C, hC⟩ := one_add_norm_pow_mul_fourier_bounded hRapid (n + 5)
  have hc : Continuous (fun v : PoleModel => (1 + ‖v‖) ^ n * ‖𝓕 u v‖) :=
    ((continuous_const.add continuous_norm).pow n).mul (compactHodge_continuous_fourier hu).norm
  apply (hKernel.const_mul C).mono' hc.aestronglyMeasurable
  filter_upwards with v
  change ‖(1 + ‖v‖) ^ n * ‖𝓕 u v‖‖ ≤ C * ((1 + ‖v‖) ^ 5)⁻¹
  have hnonneg : 0 ≤ (1 + ‖v‖) ^ n * ‖𝓕 u v‖ := by positivity
  rw [Real.norm_of_nonneg hnonneg, ← div_eq_mul_inv, le_div_iff₀ (by positivity)]
  calc
    _ = (1 + ‖v‖) ^ (n + 5) * ‖𝓕 u v‖ := by rw [pow_add]; ring
    _ ≤ C := hC v

/-- Rapid decay makes every polynomial norm moment required for Fourier
differentiation integrable, including the zero moment. -/
theorem compactHodge_fourier_polynomial_moment {u : PoleModel → ℂ} (hu : Integrable u)
    (hRapid : ∀ n : ℕ, ∃ B : ℝ, ∀ v, ‖v‖ ^ n * ‖𝓕 u v‖ ≤ B) (n : ℕ) :
    Integrable (fun v => ‖v‖ ^ n * ‖𝓕 u v‖) := by
  apply (compactHodge_fourier_one_add_norm_moment hu hRapid n).mono'
    (((continuous_norm.pow n).mul (compactHodge_continuous_fourier hu).norm).aestronglyMeasurable)
  filter_upwards with v
  change ‖‖v‖ ^ n * ‖𝓕 u v‖‖ ≤ (1 + ‖v‖) ^ n * ‖𝓕 u v‖
  have hnonneg : 0 ≤ ‖v‖ ^ n * ‖𝓕 u v‖ := by positivity
  rw [Real.norm_of_nonneg hnonneg]
  exact mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (norm_nonneg v) (by linarith) n) (norm_nonneg _)

/-- The Euclidean inverse Fourier transform represents the original `L¹` row almost
everywhere whenever the actual Fourier transform is integrable. -/
theorem compactHodge_fourierInv_eq_ae_of_integrable {u : PoleModel → ℂ} (hu : Integrable u)
    (hF : Integrable (𝓕 u)) :
    𝓕⁻ (𝓕 u) =ᵐ[volume] u := by
  have hc : Continuous (𝓕⁻ (𝓕 u)) := by
    have heq : 𝓕⁻ (𝓕 u) = fun x => 𝓕 (𝓕 u) (-x) :=
      funext (Real.fourierInv_eq_fourier_neg (𝓕 u))
    rw [heq]
    exact (compactHodge_continuous_fourier hF).comp continuous_neg
  apply ae_eq_of_integral_contDiff_smul_eq hc.locallyIntegrable hu.locallyIntegrable
  intro g hg hgc
  have hg₁ : HasCompactSupport (Complex.ofRealCLM ∘ g) := hgc.comp_left rfl
  have hg₂ : ContDiff ℝ ∞ (Complex.ofRealCLM ∘ g) := by fun_prop
  let φ : 𝓢(PoleModel, ℂ) := hg₁.toSchwartzMap hg₂
  have hφ (x : PoleModel) : φ x = (g x : ℂ) := rfl
  have hinv : (∫ v, 𝓕⁻ (φ : PoleModel → ℂ) v • (𝓕 u) v) =
      ∫ x, φ x • 𝓕⁻ (𝓕 u) x := by
    have hNeg (x y : PoleModel) : (-innerₗ PoleModel) x y = -⟪x, y⟫ := rfl
    have hFlip (x y : PoleModel) : (-innerₗ PoleModel).flip x y = -⟪y, x⟫ := rfl
    have hL : Continuous fun p : PoleModel × PoleModel => (-innerₗ PoleModel) p.1 p.2 := by
      simp only [hNeg]
      exact continuous_inner.neg
    simpa only [VectorFourier.fourierIntegral, Real.fourierInv_eq, hNeg, hFlip, neg_neg,
      real_inner_comm] using
      (VectorFourier.integral_fourierIntegral_smul_eq_flip (L := -innerₗ PoleModel)
        (μ := (volume : Measure PoleModel)) (ν := (volume : Measure PoleModel))
        Real.continuous_fourierChar hL φ.integrable hF)
  have hfor : (∫ x, φ x • u x) = ∫ v, 𝓕⁻ (φ : PoleModel → ℂ) v • (𝓕 u) v := by
    let ψ : 𝓢(PoleModel, ℂ) := 𝓕⁻ φ
    have h : (∫ x, 𝓕 (ψ : PoleModel → ℂ) x • u x) = ∫ v, ψ v • (𝓕 u) v := by
      simpa only [Real.fourier_eq, VectorFourier.fourierIntegral, flip_innerₗ, innerₗ_apply_apply] using
        (VectorFourier.integral_fourierIntegral_smul_eq_flip (L := innerₗ PoleModel)
          Real.continuous_fourierChar continuous_inner ψ.integrable hu)
    have hInv : (ψ : PoleModel → ℂ) = 𝓕⁻ (φ : PoleModel → ℂ) := SchwartzMap.fourierInv_coe φ
    have hFor : 𝓕 (ψ : PoleModel → ℂ) = (φ : PoleModel → ℂ) :=
      (SchwartzMap.fourier_coe ψ).symm.trans
        (congrArg (fun χ : 𝓢(PoleModel, ℂ) => (χ : PoleModel → ℂ)) (fourier_fourierInv_eq φ))
    rw [hFor, hInv] at h
    exact h
  simpa only [hφ, Complex.real_smul, smul_eq_mul] using hinv.symm.trans hfor.symm

/-- The inverse Fourier transform of a rapidly decaying Fourier row is smooth and
agrees almost everywhere with the same integrable row. -/
theorem compactHodge_smooth_fourier_representative {u : PoleModel → ℂ} (hu : Integrable u)
    (hRapid : ∀ n : ℕ, ∃ B : ℝ, ∀ v, ‖v‖ ^ n * ‖𝓕 u v‖ ≤ B) :
    ContDiff ℝ ∞ (𝓕⁻ (𝓕 u)) ∧ 𝓕⁻ (𝓕 u) =ᵐ[volume] u := by
  have hF : Integrable (𝓕 u) := by
    apply (integrable_norm_iff (compactHodge_continuous_fourier hu).aestronglyMeasurable).mp
    simpa only [pow_zero, one_mul] using compactHodge_fourier_polynomial_moment hu hRapid 0
  refine ⟨?_, compactHodge_fourierInv_eq_ae_of_integrable hu hF⟩
  have hSmooth : ContDiff ℝ ∞ (𝓕 (𝓕 u)) :=
    Real.contDiff_fourier (fun n _ => compactHodge_fourier_polynomial_moment hu hRapid n)
  have heq : 𝓕⁻ (𝓕 u) = fun x => 𝓕 (𝓕 u) (-x) :=
    funext (Real.fourierInv_eq_fourier_neg (𝓕 u))
  rw [heq]
  exact hSmooth.comp contDiff_neg

/-- Rapid decay of the original row's Fourier transform implies finite Bessel energy
and Sobolev membership at every real order. -/
theorem compactHodge_memSobolev_of_rapid_fourier {u : PoleModel → ℂ} (hu : Integrable u)
    (hRapid : ∀ n : ℕ, ∃ B : ℝ, ∀ v, ‖v‖ ^ n * ‖𝓕 u v‖ ≤ B) (s : ℝ) :
    TemperedDistribution.MemSobolev s 2 (hu.toL1 u : 𝓢'(PoleModel, ℂ)) := by
  obtain ⟨n, hn⟩ := exists_nat_ge s
  obtain ⟨C, hC⟩ := hRapid 0
  have hWeight := (Function.hasTemperateGrowth_one_add_norm_sq_rpow PoleModel s).1.continuous
  apply compactHodge_memSobolev_of_fourierEnergy hu s
  apply ((compactHodge_fourier_one_add_norm_moment hu hRapid (2 * n)).const_mul C).mono'
    (hWeight.mul ((compactHodge_continuous_fourier hu).norm.pow 2)).aestronglyMeasurable
  filter_upwards with v
  have hpow : (1 + ‖v‖ ^ 2) ^ s ≤ (1 + ‖v‖) ^ (2 * n) := by
    calc
      _ ≤ (1 + ‖v‖ ^ 2) ^ (n : ℝ) :=
        Real.rpow_le_rpow_of_exponent_le (le_add_of_nonneg_right (sq_nonneg _)) hn
      _ = (1 + ‖v‖ ^ 2) ^ n := Real.rpow_natCast _ _
      _ ≤ ((1 + ‖v‖) ^ 2) ^ n := by
        exact pow_le_pow_left₀ (by positivity) (by nlinarith [norm_nonneg v]) n
      _ = (1 + ‖v‖) ^ (2 * n) := (pow_mul _ _ _).symm
  change ‖(1 + ‖v‖ ^ 2) ^ s * ‖𝓕 u v‖ ^ 2‖ ≤ C * ((1 + ‖v‖) ^ (2 * n) * ‖𝓕 u v‖)
  have hnonneg : 0 ≤ (1 + ‖v‖ ^ 2) ^ s * ‖𝓕 u v‖ ^ 2 :=
    mul_nonneg (Real.rpow_nonneg (by positivity) _) (sq_nonneg _)
  rw [Real.norm_of_nonneg hnonneg]
  calc
    _ ≤ (1 + ‖v‖) ^ (2 * n) * ‖𝓕 u v‖ ^ 2 :=
      mul_le_mul_of_nonneg_right hpow (sq_nonneg _)
    _ = ((1 + ‖v‖) ^ (2 * n) * ‖𝓕 u v‖) * ‖𝓕 u v‖ := by ring
    _ ≤ _ := by
      rw [mul_comm C]
      exact mul_le_mul_of_nonneg_left (by simpa using hC v) (by positivity)

end SmoothPoincare.MasterTwo
