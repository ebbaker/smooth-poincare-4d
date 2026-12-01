import Mathlib.Analysis.Distribution.Sobolev
import SmoothPoincare.MasterTwo.PoleData

/-! # Point evaluation with the order-three Fourier weight in dimension four

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 8b71c689. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

open MeasureTheory FourierTransform
open scoped SchwartzMap RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- The squared inverse weight is integrable for the actual four-dimensional volume. -/
theorem annular_inverse_weight_integrable :
    Integrable (fun ξ : PoleModel => (1 + ‖ξ‖ ^ 2) ^ (-(3 : ℝ))) := by
  have hdim : (Module.finrank ℝ PoleModel : ℝ) < 6 := by norm_num [PoleModel]
  convert integrable_rpow_neg_one_add_norm_sq (μ := volume) hdim using 1
  norm_num

/-- The positive order-three Fourier energy of a Schwartz test is a finite integral. -/
theorem annular_weighted_fourier_integrable (f : 𝓢(PoleModel, ℂ)) :
    Integrable (fun ξ : PoleModel => (1 + ‖ξ‖ ^ 2) ^ (3 : ℕ) * ‖(𝓕 f) ξ‖ ^ 2)
      (volume : Measure PoleModel) := by
  let b (ξ : PoleModel) := (1 + ‖ξ‖ ^ 2) ^ ((3 : ℝ) / 2)
  let G : 𝓢(PoleModel, ℂ) := SchwartzMap.smulLeftCLM ℂ (fun ξ => (b ξ : ℂ)) (𝓕 f)
  have hG (ξ) : ‖G ξ‖ = b ξ * ‖(𝓕 f) ξ‖ := by
    have ht : (fun x => (b x : ℂ)).HasTemperateGrowth := by dsimp [b]; fun_prop
    rw [show G ξ = (b ξ : ℂ) • (𝓕 f) ξ from SchwartzMap.smulLeftCLM_apply_apply ht _ _,
      norm_smul, Complex.norm_real, Real.norm_of_nonneg (by dsimp [b]; positivity)]
  have hsq (ξ) : ‖G ξ‖ ^ 2 = (1 + ‖ξ‖ ^ 2) ^ (3 : ℕ) * ‖(𝓕 f) ξ‖ ^ 2 := by
    rw [hG, mul_pow]
    dsimp only [b]
    rw [← Real.rpow_mul_natCast (by positivity)]
    norm_num
  simpa only [hsq] using
    (memLp_two_iff_integrable_sq_norm G.continuous.aestronglyMeasurable).1 (G.memLp 2 volume)

/-- Fourier inversion and Cauchy–Schwarz bound every point with a single constant. -/
theorem annularPointwise_le_weightedFourier (f : 𝓢(PoleModel, ℂ)) (y : PoleModel) :
    ‖f y‖ ≤ Real.sqrt (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ (-(3 : ℝ))) *
      Real.sqrt (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ (3 : ℕ) * ‖(𝓕 f) ξ‖ ^ 2) := by
  let a (ξ : PoleModel) := (1 + ‖ξ‖ ^ 2) ^ (-(3 : ℝ) / 2)
  let b (ξ : PoleModel) := (1 + ‖ξ‖ ^ 2) ^ ((3 : ℝ) / 2)
  have ha2 (ξ) : a ξ ^ 2 = (1 + ‖ξ‖ ^ 2) ^ (-(3 : ℝ)) := by
    dsimp [a]
    rw [← Real.rpow_mul_natCast (by positivity)]
    norm_num
  have hb2 (ξ) : b ξ ^ 2 = (1 + ‖ξ‖ ^ 2) ^ (3 : ℕ) := by
    dsimp [b]
    rw [← Real.rpow_mul_natCast (by positivity)]
    norm_num
  have hab (ξ) : a ξ * b ξ = 1 := by
    dsimp [a, b]
    rw [← Real.rpow_add (by positivity)]
    norm_num
  have ha : MemLp a 2 volume := by
    apply (memLp_two_iff_integrable_sq (Function.hasTemperateGrowth_one_add_norm_sq_rpow
      PoleModel (-(3 : ℝ) / 2)).1.continuous.aestronglyMeasurable).2
    change Integrable (fun ξ => a ξ ^ 2) volume
    simpa only [ha2] using annular_inverse_weight_integrable
  have hbig : MemLp (fun ξ => b ξ * ‖(𝓕 f) ξ‖) 2 volume := by
    apply (memLp_two_iff_integrable_sq ?_).2
    · simpa only [mul_pow, hb2] using annular_weighted_fourier_integrable f
    · exact ((Function.hasTemperateGrowth_one_add_norm_sq_rpow PoleModel ((3 : ℝ) / 2)).1.continuous.mul
        (𝓕 f : 𝓢(PoleModel, ℂ)).continuous.norm).aestronglyMeasurable
  have hcs := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := (volume : Measure PoleModel))
    (p := 2) (q := 2) (Real.holderConjugate_iff.mpr (by norm_num))
    (f := a) (g := fun ξ => b ξ * ‖(𝓕 f) ξ‖)
    (Filter.Eventually.of_forall (fun ξ => by dsimp [a]; positivity))
    (Filter.Eventually.of_forall (fun ξ => mul_nonneg (Real.rpow_nonneg (by positivity) _) (norm_nonneg _)))
    (by simpa using ha) (by simpa using hbig)
  have hprod (ξ) : a ξ * (b ξ * ‖(𝓕 f) ξ‖) = ‖(𝓕 f) ξ‖ := by rw [← mul_assoc, hab, one_mul]
  have hsquare (ξ) : (b ξ * ‖(𝓕 f) ξ‖) ^ 2 = (1 + ‖ξ‖ ^ 2) ^ (3 : ℕ) * ‖(𝓕 f) ξ‖ ^ 2 := by
    rw [mul_pow, hb2]
  calc
    ‖f y‖ = ‖𝓕 ((𝓕 f : 𝓢(PoleModel, ℂ)) : PoleModel → ℂ) (-y)‖ := by
      rw [← Real.fourierInv_eq_fourier_neg, ← SchwartzMap.fourierInv_coe, FourierTransform.fourierInv_fourier_eq]
    _ ≤ ∫ ξ, ‖(𝓕 f) ξ‖ := by
      rw [Real.fourier_eq]
      simpa only [Circle.norm_smul] using norm_integral_le_integral_norm (μ := volume)
        (fun ξ : PoleModel => Real.fourierChar (-inner ℝ ξ (-y)) • ((𝓕 f : 𝓢(PoleModel, ℂ)) ξ : ℂ))
    _ ≤ _ := by
      simpa only [Real.rpow_two, ← Real.sqrt_eq_rpow, hprod, ha2, hsquare] using hcs

end SmoothPoincare.MasterTwo
