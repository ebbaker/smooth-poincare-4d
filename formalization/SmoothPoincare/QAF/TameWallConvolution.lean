import SmoothPoincare.MasterTwo.PoleData
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-! # Scalar convolution weights for the wall tests

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E06, checkout `b3804ec3882f`. Effective serving settings are unavailable.
The input is the inner-loss estimate in TAM E30 (SHA-256 prefix
`2fe117db7c5a`). The measure may be singular and uses the actual closed balls.
-/

noncomputable section

open Filter Function MeasureTheory Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

local notation "E" => PoleModel

private def wallConvolutionUnitBump : ContDiffBump (0 : E) where
  rIn := 1 / 2
  rOut := 1
  rIn_pos := by norm_num
  rIn_lt_rOut := by norm_num

/-- The fixed constant in the Euclidean supremum estimate for the kernel. -/
def tameWallConvolutionKernelConstant : ℝ :=
  (∫ z : E, wallConvolutionUnitBump z)⁻¹

/-- The standard normalized smooth bump scaled in the real four-dimensional chart. -/
def tameWallConvolutionKernel (ε : ℝ) (z : E) : ℝ :=
  (ε ^ 4)⁻¹ * wallConvolutionUnitBump.normed volume (ε⁻¹ • z)

theorem tameWallConvolutionKernelConstant_pos :
    0 < tameWallConvolutionKernelConstant :=
  inv_pos.mpr (wallConvolutionUnitBump.integral_pos (μ := volume))

theorem tameWallConvolutionKernel_contDiff (ε : ℝ) :
    ContDiff ℝ ∞ (tameWallConvolutionKernel ε) := by
  unfold tameWallConvolutionKernel
  have hscale : ContDiff ℝ ∞ (fun z : E => ε⁻¹ • z) :=
    contDiff_const_smul ε⁻¹
  exact contDiff_const.mul (wallConvolutionUnitBump.contDiff_normed.comp hscale)

theorem tameWallConvolutionKernel_nonneg (ε : ℝ) (z : E) :
    0 ≤ tameWallConvolutionKernel ε z :=
  mul_nonneg (inv_nonneg.mpr (by positivity)) (wallConvolutionUnitBump.nonneg_normed _)

theorem tameWallConvolutionKernel_le (ε : ℝ) (z : E) :
    tameWallConvolutionKernel ε z ≤ tameWallConvolutionKernelConstant / ε ^ 4 := by
  have hb : wallConvolutionUnitBump.normed volume (ε⁻¹ • z) ≤
      tameWallConvolutionKernelConstant := by
    rw [ContDiffBump.normed_def, tameWallConvolutionKernelConstant]
    simpa only [one_div] using div_le_div_of_nonneg_right
      (wallConvolutionUnitBump.le_one (x := ε⁻¹ • z))
      (wallConvolutionUnitBump.integral_pos (μ := volume)).le
  calc
    _ ≤ (ε ^ 4)⁻¹ * tameWallConvolutionKernelConstant :=
      mul_le_mul_of_nonneg_left hb (inv_nonneg.mpr (by positivity))
    _ = _ := by rw [div_eq_mul_inv, mul_comm]

theorem tameWallConvolutionKernel_eq_zero {ε : ℝ} (hε : 0 < ε) {z : E} (hz : ε ≤ ‖z‖) :
    tameWallConvolutionKernel ε z = 0 := by
  have hout : ε⁻¹ • z ∉ ball (0 : E) wallConvolutionUnitBump.rOut := by
    rw [mem_ball_zero_iff, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hε.le),
      show wallConvolutionUnitBump.rOut = 1 from rfl, mul_comm, ← div_eq_mul_inv]
    exact not_lt_of_ge ((le_div_iff₀ hε).mpr (by simpa using hz))
  have h := notMem_support.mp
    (show ε⁻¹ • z ∉ support (wallConvolutionUnitBump.normed volume) by
      rwa [wallConvolutionUnitBump.support_normed_eq])
  simp [tameWallConvolutionKernel, h]

theorem integral_tameWallConvolutionKernel {ε : ℝ} (hε : 0 < ε) :
    (∫ z, tameWallConvolutionKernel ε z) = 1 := by
  change (∫ z, (ε ^ 4)⁻¹ * wallConvolutionUnitBump.normed volume (ε⁻¹ • z)) = 1
  rw [integral_const_mul, Measure.integral_comp_inv_smul_of_nonneg volume _ hε.le,
    wallConvolutionUnitBump.integral_normed, show Module.finrank ℝ E = 4 by simp [PoleModel],
    smul_eq_mul, mul_one]
  exact inv_mul_cancel₀ (pow_ne_zero _ hε.ne')

/-- The weight produced by integrating the kernel against the test measure
restricted to the physical closed ball of radius `δ`. -/
def tameWallConvolutionWeight (μ : Measure E) (δ ε : ℝ) (y : E) : ℝ :=
  ∫ x in closedBall (0 : E) δ, tameWallConvolutionKernel ε (x - y) ∂μ

theorem tameWallConvolutionWeight_nonneg (μ : Measure E) (δ ε : ℝ) (y : E) :
    0 ≤ tameWallConvolutionWeight μ δ ε y :=
  integral_nonneg (fun x => tameWallConvolutionKernel_nonneg ε (x - y))

private theorem kernel_zero_of_far_center {δ ε : ℝ} (hε : 0 < ε) {x y : E}
    (hx : x ∈ closedBall (0 : E) δ) (hy : y ∉ closedBall (0 : E) (δ + ε)) :
    tameWallConvolutionKernel ε (x - y) = 0 := by
  apply tameWallConvolutionKernel_eq_zero hε
  have hxl := mem_closedBall_zero_iff.mp hx
  have hyl := not_le.mp (fun h => hy (mem_closedBall_zero_iff.mpr h))
  have hxy : ‖y‖ ≤ ‖x‖ + ‖x - y‖ := by
    have h := norm_sub_le x (x - y)
    rwa [sub_sub_cancel] at h
  linarith only [hxl, hyl, hxy]

theorem tameWallConvolutionWeight_eq_zero (μ : Measure E) (δ : ℝ) {ε : ℝ} (hε : 0 < ε)
    {y : E} (hy : y ∉ closedBall (0 : E) (δ + ε)) : tameWallConvolutionWeight μ δ ε y = 0 :=
  setIntegral_eq_zero_of_forall_eq_zero (fun _ hx => kernel_zero_of_far_center hε hx hy)

/-- A moving-centre quadratic ball bound controls the convolution weight
uniformly for every Cartesian point. -/
theorem tameWallConvolutionWeight_le (μ : Measure E) [IsFiniteMeasure μ] {δ ε C : ℝ}
    (hε : 0 < ε) (hC : 0 ≤ C)
    (hball : ∀ y ∈ closedBall (0 : E) (δ + ε), μ.real (closedBall y ε) ≤ C * ε ^ 2)
    (y : E) :
    tameWallConvolutionWeight μ δ ε y ≤ tameWallConvolutionKernelConstant * C / ε ^ 2 := by
  by_cases hy : y ∈ closedBall (0 : E) (δ + ε)
  · let S := closedBall (0 : E) δ
    let T := closedBall y ε
    let ν := μ.restrict S
    let K := tameWallConvolutionKernelConstant / ε ^ 4
    have hK : 0 ≤ K := div_nonneg tameWallConvolutionKernelConstant_pos.le (by positivity)
    have hcont : Continuous (fun x => tameWallConvolutionKernel ε (x - y)) :=
      (tameWallConvolutionKernel_contDiff ε).continuous.comp (continuous_id.sub continuous_const)
    have hi : Integrable (fun x => tameWallConvolutionKernel ε (x - y)) ν :=
      (integrable_const K).mono' hcont.aestronglyMeasurable
        (Eventually.of_forall fun x => by
          rw [Real.norm_of_nonneg (tameWallConvolutionKernel_nonneg _ _)]
          exact tameWallConvolutionKernel_le ε _)
    have H : tameWallConvolutionWeight μ δ ε y ≤ ν.real T * K := by
      unfold tameWallConvolutionWeight
      change (∫ x, tameWallConvolutionKernel ε (x - y) ∂ν) ≤ ν.real T * K
      rw [← smul_eq_mul, ← integral_indicator_const _ measurableSet_closedBall]
      apply integral_mono hi ((integrable_const K).indicator measurableSet_closedBall)
      intro x
      by_cases hx : x ∈ T
      · rw [indicator_of_mem hx]
        exact tameWallConvolutionKernel_le ε _
      · rw [indicator_of_notMem hx]
        change tameWallConvolutionKernel ε (x - y) ≤ 0
        have hdist : ε ≤ ‖x - y‖ := by
          change ¬dist x y ≤ ε at hx
          exact (not_le.mp hx).le
        rw [tameWallConvolutionKernel_eq_zero hε hdist]
    have hmass : ν.real T ≤ μ.real T := by
      rw [measureReal_restrict_apply measurableSet_closedBall]
      exact measureReal_mono inter_subset_left
    calc
      _ ≤ _ := H
      _ ≤ (C * ε ^ 2) * K := mul_le_mul_of_nonneg_right (hmass.trans (hball y hy)) hK
      _ = _ := by dsimp [K]; field_simp [hε.ne']
  · rw [tameWallConvolutionWeight_eq_zero μ δ hε hy]
    have hK := tameWallConvolutionKernelConstant_pos
    positivity

private theorem integral_translated_wallConvolutionKernel {ε : ℝ} (hε : 0 < ε) (x : E) :
    (∫ y, tameWallConvolutionKernel ε (x - y)) = 1 := by
  have heven (z : E) : tameWallConvolutionKernel ε (-z) = tameWallConvolutionKernel ε z := by
    rw [tameWallConvolutionKernel, smul_neg, wallConvolutionUnitBump.normed_neg]
    rfl
  calc
    _ = ∫ y, tameWallConvolutionKernel ε (y - x) := by
      apply integral_congr_ae
      filter_upwards with y
      rw [← neg_sub y x, heven]
    _ = _ := by simp only [sub_eq_add_neg, integral_add_right_eq_self,
      integral_tameWallConvolutionKernel hε]

/-- Fubini computes the actual (L^1) mass of the weight as the test mass in
the held closed ball. -/
theorem integrable_and_integral_tameWallConvolutionWeight
    (μ : Measure E) [IsFiniteMeasure μ] (δ : ℝ) {ε : ℝ} (hε : 0 < ε) :
    Integrable (tameWallConvolutionWeight μ δ ε) volume ∧
      (∫ y, tameWallConvolutionWeight μ δ ε y) = μ.real (closedBall 0 δ) := by
  let S := closedBall (0 : E) δ
  let T := closedBall (0 : E) (δ + ε)
  let f (p : E × E) := tameWallConvolutionKernel ε (p.2 - p.1)
  have hf : Continuous f := (tameWallConvolutionKernel_contDiff ε).continuous.comp
    (continuous_snd.sub continuous_fst)
  have hi : Integrable ((T ×ˢ S).indicator f) (volume.prod μ) := by
    have hj : IntegrableOn f (T ×ˢ S) (volume.prod μ) :=
      hf.continuousOn.integrableOn_compact
        ((isCompact_closedBall (0 : E) (δ + ε)).prod (isCompact_closedBall (0 : E) δ))
    exact hj.integrable_indicator (measurableSet_closedBall.prod measurableSet_closedBall)
  let g (y x : E) := S.indicator (fun z => tameWallConvolutionKernel ε (z - y)) x
  have hfg : uncurry g = (T ×ˢ S).indicator f := by
    funext p
    rcases p with ⟨y, x⟩
    by_cases hx : x ∈ S
    · by_cases hy : y ∈ T
      · simp [g, f, hx, hy]
      · have hz := kernel_zero_of_far_center hε hx hy
        have hny : (y, x) ∉ T ×ˢ S := fun hp => hy hp.1
        simp [g, hx, hny, hz]
    · have hnx : (y, x) ∉ T ×ˢ S := fun hp => hx hp.2
      simp [g, hx, hnx]
  have hg : Integrable (uncurry g) (volume.prod μ) := hfg ▸ hi
  have hw (y : E) : (∫ x, g y x ∂μ) = tameWallConvolutionWeight μ δ ε y :=
    integral_indicator measurableSet_closedBall
  constructor
  · have hI := hg.integral_prod_left
    change Integrable (fun y => ∫ x, g y x ∂μ) volume at hI
    simpa only [hw] using hI
  · calc
      _ = ∫ y, ∫ x, g y x ∂μ := integral_congr_ae (Eventually.of_forall fun y => (hw y).symm)
      _ = ∫ x, (∫ y, g y x ∂(volume : Measure E)) ∂μ := integral_integral_swap hg
      _ = ∫ x in S, (1 : ℝ) ∂μ := by
        rw [← integral_indicator measurableSet_closedBall]
        apply integral_congr_ae
        filter_upwards with x
        change (∫ y, g y x) = S.indicator (fun _ => (1 : ℝ)) x
        by_cases hx : x ∈ S
        · simpa [g, hx] using integral_translated_wallConvolutionKernel hε x
        · simp [g, hx]
      _ = _ := by rw [setIntegral_const, smul_eq_mul, mul_one]

/-- Fubini rewrites the weighted integral as the inner-ball integral of
the actual scalar convolution over its support. -/
theorem integral_tameWallConvolution_swap
    (μ : Measure E) [IsFiniteMeasure μ] (δ ε : ℝ) {f : E → ℝ}
    (hf : IntegrableOn f (closedBall (0 : E) (δ + ε)) volume) :
    (∫ x in closedBall (0 : E) δ,
      ∫ y in closedBall (0 : E) (δ + ε), tameWallConvolutionKernel ε (x - y) * f y ∂volume ∂μ) =
    ∫ y in closedBall (0 : E) (δ + ε), f y * tameWallConvolutionWeight μ δ ε y := by
  let ν := μ.restrict (closedBall (0 : E) δ)
  let νy := volume.restrict (closedBall (0 : E) (δ + ε))
  let K := tameWallConvolutionKernelConstant / ε ^ 4
  let g (x y : E) := tameWallConvolutionKernel ε (x - y) * f y
  have hCont : Continuous (fun p : E × E => tameWallConvolutionKernel ε (p.1 - p.2)) :=
    (tameWallConvolutionKernel_contDiff ε).continuous.comp (continuous_fst.sub continuous_snd)
  have hdom : Integrable (fun p : E × E => K * f p.2) (ν.prod νy) :=
    (hf.comp_snd ν).const_mul K
  have hI : Integrable (uncurry g) (ν.prod νy) := by
    refine hdom.mono (hCont.aestronglyMeasurable.mul hf.aestronglyMeasurable.comp_snd) ?_
    filter_upwards with p
    change ‖tameWallConvolutionKernel ε (p.1 - p.2) * f p.2‖ ≤ ‖K * f p.2‖
    have hK : 0 ≤ K := div_nonneg tameWallConvolutionKernelConstant_pos.le (by positivity)
    rw [norm_mul, norm_mul, Real.norm_of_nonneg hK,
      Real.norm_of_nonneg (tameWallConvolutionKernel_nonneg _ _)]
    exact mul_le_mul_of_nonneg_right (tameWallConvolutionKernel_le _ _) (norm_nonneg _)
  change (∫ x, ∫ y, g x y ∂νy ∂ν) =
    ∫ y, f y * tameWallConvolutionWeight μ δ ε y ∂νy
  rw [integral_integral_swap hI]
  apply integral_congr_ae
  filter_upwards with y
  change (∫ x, tameWallConvolutionKernel ε (x - y) * f y ∂ν) =
    f y * (∫ x, tameWallConvolutionKernel ε (x - y) ∂ν)
  rw [integral_mul_const, mul_comm]

/-- Combining the mass identity with the uniform bound gives the square
integral estimate and actual (L^2) membership. -/
theorem memLp_two_and_integral_sq_tameWallConvolutionWeight
    (μ : Measure E) [IsFiniteMeasure μ] {δ ε C : ℝ}
    (hε : 0 < ε) (hC : 0 ≤ C)
    (hball : ∀ y ∈ closedBall (0 : E) (δ + ε), μ.real (closedBall y ε) ≤ C * ε ^ 2)
    (hcenter : μ.real (closedBall (0 : E) δ) ≤ C * δ ^ 2) :
    let w := tameWallConvolutionWeight μ δ ε
    MemLp w 2 volume ∧
      (∫ y, w y ^ 2) ≤ tameWallConvolutionKernelConstant * C ^ 2 * δ ^ 2 / ε ^ 2 := by
  let w := tameWallConvolutionWeight μ δ ε
  let M := tameWallConvolutionKernelConstant * C / ε ^ 2
  have hM : 0 ≤ M := by
    have hK := tameWallConvolutionKernelConstant_pos
    dsimp [M]
    positivity
  obtain ⟨hw, hwint⟩ := integrable_and_integral_tameWallConvolutionWeight μ δ hε
  have hnn : ∀ y, 0 ≤ w y := tameWallConvolutionWeight_nonneg μ δ ε
  have hsq (y : E) : w y ^ 2 ≤ M * w y := by
    rw [pow_two]
    exact mul_le_mul_of_nonneg_right (tameWallConvolutionWeight_le μ hε hC hball y) (hnn y)
  have hInt : Integrable (fun y => w y ^ 2) volume := by
    apply (hw.const_mul M).mono' (hw.aestronglyMeasurable.pow 2)
    filter_upwards with y
    change ‖w y ^ 2‖ ≤ M * w y
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    exact hsq y
  refine ⟨(memLp_two_iff_integrable_sq hw.aestronglyMeasurable).mpr hInt, ?_⟩
  calc
    _ ≤ ∫ y, M * w y := integral_mono hInt (hw.const_mul M) hsq
    _ = M * μ.real (closedBall (0 : E) δ) := by rw [integral_const_mul, hwint]
    _ ≤ M * (C * δ ^ 2) := mul_le_mul_of_nonneg_left hcenter hM
    _ = _ := by dsimp [M]; ring

/-- The factor (ε^2) in the Hermitian plane estimate cancels the inverse
square in the supremum bound for the weight. -/
theorem integral_tameWallConvolution_hermitianLoss_le
    (μ : Measure E) [IsFiniteMeasure μ] {δ ε C : ℝ}
    (hε : 0 < ε) (hC : 0 ≤ C)
    (hball : ∀ y ∈ closedBall (0 : E) (δ + ε), μ.real (closedBall y ε) ≤ C * ε ^ 2)
    {τ : E → ℝ} (hτ : IntegrableOn τ (closedBall (0 : E) (δ + ε)) volume)
    (hτn : ∀ y ∈ closedBall (0 : E) (δ + ε), 0 ≤ τ y) :
    let w := tameWallConvolutionWeight μ δ ε
    ε ^ 2 * (∫ y in closedBall (0 : E) (δ + ε), τ y * w y) ≤
      tameWallConvolutionKernelConstant * C *
        ∫ y in closedBall (0 : E) (δ + ε), τ y := by
  let S := closedBall (0 : E) (δ + ε)
  let ν := volume.restrict S
  let w := tameWallConvolutionWeight μ δ ε
  let M := tameWallConvolutionKernelConstant * C / ε ^ 2
  have hw : Integrable w ν :=
    (integrable_and_integral_tameWallConvolutionWeight μ δ hε).1.restrict
  have hpt (y : E) (hy : y ∈ S) : τ y * w y ≤ M * τ y := by
    rw [mul_comm (τ y)]
    exact mul_le_mul_of_nonneg_right (tameWallConvolutionWeight_le μ hε hC hball y)
      (hτn y hy)
  have hprod : Integrable (fun y => τ y * w y) ν := by
    apply (hτ.const_mul M).mono' (hτ.aestronglyMeasurable.mul hw.aestronglyMeasurable)
    filter_upwards [ae_restrict_mem (μ := volume) measurableSet_closedBall] with y hy
    change ‖τ y * w y‖ ≤ M * τ y
    rw [Real.norm_of_nonneg (mul_nonneg (hτn y hy)
      (tameWallConvolutionWeight_nonneg μ δ ε y))]
    exact hpt y hy
  have hb : (∫ y, τ y * w y ∂ν) ≤ M * ∫ y, τ y ∂ν := by
    rw [← integral_const_mul]
    exact integral_mono_ae hprod (hτ.const_mul M)
      ((ae_restrict_mem (μ := volume) measurableSet_closedBall).mono hpt)
  change ε ^ 2 * (∫ y, τ y * w y ∂ν) ≤ _
  calc
    _ ≤ ε ^ 2 * (M * ∫ y, τ y ∂ν) := mul_le_mul_of_nonneg_left hb (sq_nonneg _)
    _ = _ := by dsimp [M, ν, S]; field_simp [hε.ne']

/-- The factor (ε) in the anti-invariant estimate cancels after
Cauchy–Schwarz against the weight. The remaining factor is proportional
to the physical inner radius `δ`. -/
theorem integral_tameWallConvolution_antiInvariantLoss_le
    (μ : Measure E) [IsFiniteMeasure μ] {δ ε C : ℝ}
    (hδ : 0 ≤ δ) (hε : 0 < ε) (hC : 0 ≤ C)
    (hball : ∀ y ∈ closedBall (0 : E) (δ + ε), μ.real (closedBall y ε) ≤ C * ε ^ 2)
    (hcenter : μ.real (closedBall (0 : E) δ) ≤ C * δ ^ 2)
    {B : E → ℝ} (hB : MemLp B 2 (volume.restrict (closedBall (0 : E) (δ + ε))))
    (hBn : ∀ y ∈ closedBall (0 : E) (δ + ε), 0 ≤ B y) :
    let w := tameWallConvolutionWeight μ δ ε
    ε * (∫ y in closedBall (0 : E) (δ + ε), B y * w y) ≤
      Real.sqrt tameWallConvolutionKernelConstant * C * δ *
        Real.sqrt (∫ y in closedBall (0 : E) (δ + ε), B y ^ 2) := by
  let S := closedBall (0 : E) (δ + ε)
  let ν := volume.restrict S
  let w := tameWallConvolutionWeight μ δ ε
  let K := tameWallConvolutionKernelConstant
  have hK : 0 ≤ K := tameWallConvolutionKernelConstant_pos.le
  obtain ⟨hw, hwsq⟩ := memLp_two_and_integral_sq_tameWallConvolutionWeight μ hε hC hball hcenter
  have hw' : MemLp w 2 ν := hw.mono_measure Measure.restrict_le_self
  have hB' : MemLp B (ENNReal.ofReal (2 : ℝ)) ν := by simpa using hB
  have hw'' : MemLp w (ENNReal.ofReal (2 : ℝ)) ν := by simpa using hw'
  have hpq : (2 : ℝ).HolderConjugate 2 := by
    apply Real.holderConjugate_iff.mpr
    norm_num
  have hCS := integral_mul_le_Lp_mul_Lq_of_nonneg hpq
    ((ae_restrict_mem (μ := volume) measurableSet_closedBall).mono hBn)
    (Eventually.of_forall (tameWallConvolutionWeight_nonneg μ δ ε)) hB' hw''
  simp only [Real.rpow_two, ← Real.sqrt_eq_rpow] at hCS
  have hwS : (∫ y, w y ^ 2 ∂ν) ≤ K * C ^ 2 * δ ^ 2 / ε ^ 2 := by
    change (∫ y in S, w y ^ 2) ≤ _
    rw [setIntegral_eq_integral_of_forall_compl_eq_zero (fun y hy => by
      simp [w, tameWallConvolutionWeight_eq_zero μ δ hε hy])]
    exact hwsq
  have hroot : Real.sqrt (K * C ^ 2 * δ ^ 2 / ε ^ 2) = Real.sqrt K * C * δ / ε := by
    have hsquare : (Real.sqrt K * C * δ / ε) ^ 2 = K * C ^ 2 * δ ^ 2 / ε ^ 2 := by
      rw [div_pow, mul_pow, mul_pow, Real.sq_sqrt hK]
    rw [← hsquare, Real.sqrt_sq (by positivity)]
  change ε * (∫ y, B y * w y ∂ν) ≤ K.sqrt * C * δ * Real.sqrt (∫ y, B y ^ 2 ∂ν)
  calc
    _ ≤ ε * (Real.sqrt (∫ y, B y ^ 2 ∂ν) * Real.sqrt (∫ y, w y ^ 2 ∂ν)) :=
      mul_le_mul_of_nonneg_left hCS hε.le
    _ ≤ ε * (Real.sqrt (∫ y, B y ^ 2 ∂ν) * Real.sqrt (K * C ^ 2 * δ ^ 2 / ε ^ 2)) :=
      mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hwS) (Real.sqrt_nonneg _)) hε.le
    _ = _ := by rw [hroot]; field_simp [hε.ne']

/-- The two actual scalar convolution losses on the same closed ball have
one bound independent of the kernel scale. -/
theorem integral_tameWallConvolution_loss_le
    (μ : Measure E) [IsFiniteMeasure μ] {δ ε C : ℝ}
    (hδ : 0 ≤ δ) (hε : 0 < ε) (hC : 0 ≤ C)
    (hball : ∀ y ∈ closedBall (0 : E) (δ + ε), μ.real (closedBall y ε) ≤ C * ε ^ 2)
    (hcenter : μ.real (closedBall (0 : E) δ) ≤ C * δ ^ 2)
    {τ B : E → ℝ} (hτ : IntegrableOn τ (closedBall (0 : E) (δ + ε)) volume)
    (hτn : ∀ y ∈ closedBall (0 : E) (δ + ε), 0 ≤ τ y)
    (hB : MemLp B 2 (volume.restrict (closedBall (0 : E) (δ + ε))))
    (hBn : ∀ y ∈ closedBall (0 : E) (δ + ε), 0 ≤ B y) :
    let S := closedBall (0 : E) δ
    let T := closedBall (0 : E) (δ + ε)
    let k := tameWallConvolutionKernel ε
    ε ^ 2 * (∫ x in S, ∫ y in T, k (x - y) * τ y ∂volume ∂μ) +
        ε * (∫ x in S, ∫ y in T, k (x - y) * B y ∂volume ∂μ) ≤
      tameWallConvolutionKernelConstant * C * (∫ y in T, τ y) +
        Real.sqrt tameWallConvolutionKernelConstant * C * δ *
          Real.sqrt (∫ y in T, B y ^ 2) := by
  let : IsFiniteMeasure (volume.restrict (closedBall (0 : E) (δ + ε))) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact
      (isCompact_closedBall (0 : E) (δ + ε)).measure_lt_top⟩
  have hBi : IntegrableOn B (closedBall (0 : E) (δ + ε)) volume :=
    hB.integrable (by norm_num)
  dsimp only
  rw [integral_tameWallConvolution_swap μ δ ε hτ, integral_tameWallConvolution_swap μ δ ε hBi]
  exact add_le_add (integral_tameWallConvolution_hermitianLoss_le μ hε hC hball hτ hτn)
    (integral_tameWallConvolution_antiInvariantLoss_le μ hδ hε hC hball hcenter hB hBn)

end SmoothPoincare.QAF
