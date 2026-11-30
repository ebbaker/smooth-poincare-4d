import Mathlib.Analysis.Fourier.Convolution
import Mathlib.Analysis.Normed.Operator.Extend
import SmoothPoincare.MasterTwo.CompactHodgeFourierEntry

/-! # Multiplication in the negative Bessel-potential scale

The coefficient multiplies in physical variables. Its quantitative control is the
weighted (L^1) norm of its Fourier transform in the same Euclidean model.
-/

noncomputable section

open MeasureTheory FourierTransform ContinuousLinearMap
open scoped SchwartzMap Convolution ContDiff

namespace SmoothPoincare.MasterTwo

local notation "S" => 𝓢(PoleModel, ℂ)
local notation "T" => 𝓢'(PoleModel, ℂ)
local notation "L2" => Lp ℂ 2 (volume : Measure PoleModel)

private def weight (s : ℝ) (x : PoleModel) : ℝ := (1 + ‖x‖ ^ 2) ^ (s / 2)

private theorem weight_pos (s : ℝ) (x : PoleModel) : 0 < weight s x := by
  unfold weight
  positivity

private theorem weight_temperate (s : ℝ) :
    (fun x : PoleModel => (weight s x : ℂ)).HasTemperateGrowth := by
  unfold weight
  fun_prop

private def weighted (s : ℝ) : S →L[ℂ] S :=
  SchwartzMap.smulLeftCLM ℂ (fun x => (weight s x : ℂ))

private theorem weighted_apply (s : ℝ) (f : S) (x : PoleModel) :
    weighted s f x = (weight s x : ℂ) * f x :=
  SchwartzMap.smulLeftCLM_apply_apply (weight_temperate s) f x

private theorem peetre_negative {s : ℝ} (hs : 0 ≤ s) (x y : PoleModel) :
    weight (-s) x ≤ (2 : ℝ) ^ (s / 2) * weight s y * weight (-s) (x - y) := by
  have hn := norm_sub_le x y
  have hq : ‖x - y‖ ^ 2 ≤ (‖x‖ + ‖y‖) ^ 2 := by gcongr
  have hbase : 1 + ‖x - y‖ ^ 2 ≤ (2 : ℝ) * (1 + ‖y‖ ^ 2) * (1 + ‖x‖ ^ 2) := by
    nlinarith [sq_nonneg (‖x‖ - ‖y‖), mul_nonneg (sq_nonneg ‖x‖) (sq_nonneg ‖y‖)]
  have hpow := Real.rpow_le_rpow (by positivity) hbase (show 0 ≤ s / 2 by positivity)
  rw [Real.mul_rpow (by positivity) (by positivity), Real.mul_rpow (by positivity) (by positivity)] at hpow
  change weight s (x - y) ≤ (2 : ℝ) ^ (s / 2) * weight s y * weight s x at hpow
  have hinv (z : PoleModel) : weight (-s) z = (weight s z)⁻¹ := by
    rw [weight, weight, neg_div, Real.rpow_neg (by positivity)]
  rw [hinv, hinv, ← div_eq_mul_inv, ← one_div]
  exact (div_le_div_iff₀ (weight_pos _ _) (weight_pos _ _)).2 (by simpa using hpow)

private def product (a : S) : S →L[ℂ] S := SchwartzMap.smulLeftCLM ℂ a

private theorem fourier_product (a u : S) (x : PoleModel) :
    𝓕 (product a u) x = ∫ y, 𝓕 a y * 𝓕 u (x - y) := by
  let B := ContinuousLinearMap.mul ℂ ℂ
  have heq : 𝓕⁻ (product a u) = SchwartzMap.convolution B (𝓕⁻ a) (𝓕⁻ u) := by
    simp only [SchwartzMap.convolution]
    congr 1
    ext t
    simp [product, SchwartzMap.smulLeftCLM_apply_apply a.hasTemperateGrowth,
      SchwartzMap.pairing_apply_apply, B]
  have h := congrArg (fun f : S => f (-x)) heq
  simp only [SchwartzMap.convolution_apply, convolution_def, B, mul_apply'] at h
  have refl (f : S) (v : PoleModel) : 𝓕⁻ f v = 𝓕 f (-v) := by
    rw [SchwartzMap.fourierInv_coe, SchwartzMap.fourier_coe, Real.fourierInv_eq_fourier_neg]
  simp_rw [refl, neg_neg] at h
  rw [← integral_neg_eq_self] at h
  simpa only [neg_neg, neg_sub, sub_neg_eq_add, neg_add_rev, neg_neg, add_comm, sub_eq_add_neg] using h

private theorem l2_sqrt (a : S) :
    ‖a.toLp 2 (volume : Measure PoleModel)‖ = √(∫ x, ‖a x‖ ^ 2) := by
  rw [SchwartzMap.norm_toLp' (by norm_num) (by simp), Real.sqrt_eq_rpow]
  norm_num

private theorem l2_sq (a : S) :
    ‖a.toLp 2 (volume : Measure PoleModel)‖ ^ 2 = ∫ x, ‖a x‖ ^ 2 := by
  rw [l2_sqrt, Real.sq_sqrt (integral_nonneg fun _ => sq_nonneg _)]

private theorem integral_mul_norm_sub_le (u v : S) (y : PoleModel) :
    (∫ x, ‖u (x - y)‖ * ‖v x‖) ≤ ‖u.toLp 2 (volume : Measure PoleModel)‖ *
      ‖v.toLp 2 (volume : Measure PoleModel)‖ := by
  have hu : MemLp (fun x => ‖u (x - y)‖) 2 (volume : Measure PoleModel) := by
    change MemLp ((fun x : PoleModel => ‖u x‖) ∘ fun x => x - y) 2 volume
    exact (u.memLp 2 volume).norm.comp_measurePreserving (measurePreserving_sub_right volume y)
  have hv := (v.memLp 2 (volume : Measure PoleModel)).norm
  have hh : (2 : ℝ).HolderConjugate 2 := by
    rw [Real.holderConjugate_iff]
    norm_num
  have hp : ENNReal.ofReal (2 : ℝ) = 2 := by norm_num
  have h := integral_mul_le_Lp_mul_Lq_of_nonneg hh
    (Filter.Eventually.of_forall fun x : PoleModel => norm_nonneg (u (x - y)))
    (Filter.Eventually.of_forall fun x : PoleModel => norm_nonneg (v x))
    (by rw [hp]; exact hu) (by rw [hp]; exact hv)
  rw [show (∫ x, ‖u (x - y)‖ ^ (2 : ℝ)) = ∫ x, ‖u x‖ ^ (2 : ℝ) from
    integral_sub_right_eq_self (fun x => ‖u x‖ ^ (2 : ℝ)) y] at h
  simpa only [Real.rpow_two, ← Real.sqrt_eq_rpow, ← l2_sqrt] using h

/-- The coefficient seminorm in the order-`-s` product estimate. -/
def compactHodgeNegativeMultiplierConstant (s : ℝ) (a : S) : ℝ :=
  (2 : ℝ) ^ (s / 2) * ∫ y, (1 + ‖y‖ ^ 2) ^ (s / 2) * ‖𝓕 a y‖

private theorem weighted_norm (s : ℝ) (f : S) (x : PoleModel) :
    ‖weighted s f x‖ = weight s x * ‖f x‖ := by
  rw [weighted_apply, norm_mul, Complex.norm_real, Real.norm_of_nonneg (weight_pos s x).le]

private theorem weighted_fourier_product_bound {s : ℝ} (hs : 0 ≤ s) (a u : S) :
    ‖(weighted (-s) (𝓕 (product a u))).toLp 2 (volume : Measure PoleModel)‖ ≤
      compactHodgeNegativeMultiplierConstant s a *
      ‖(weighted (-s) (𝓕 u)).toLp 2 (volume : Measure PoleModel)‖ := by
  let f := weighted (-s) (𝓕 u)
  let g := weighted (-s) (𝓕 (product a u))
  let K : PoleModel → ℝ := fun y => (2 : ℝ) ^ (s / 2) * ‖weighted s (𝓕 a) y‖
  have hK (y : PoleModel) : 0 ≤ K y := by dsimp [K]; positivity
  have hKint : Integrable K := (weighted s (𝓕 a)).integrable.norm.const_mul _
  have hKval : (∫ y, K y) = compactHodgeNegativeMultiplierConstant s a := by
    simp only [K, integral_const_mul, weighted_norm, weight, compactHodgeNegativeMultiplierConstant]
  have hPoint (x : PoleModel) : ‖g x‖ ≤ ∫ y, K y * ‖f (x - y)‖ := by
    have hInt : Integrable (fun y => K y * ‖f (x - y)‖) :=
      hKint.mul_bdd (f.continuous.norm.comp (continuous_const.sub continuous_id)).aestronglyMeasurable
        (Filter.Eventually.of_forall fun y => by
          change ‖‖f (x - y)‖‖ ≤ SchwartzMap.seminorm ℂ 0 0 f
          rw [Real.norm_of_nonneg (norm_nonneg _)]
          exact SchwartzMap.norm_le_seminorm ℂ f (x - y))
    calc
      ‖g x‖ = weight (-s) x * ‖∫ y, 𝓕 a y * 𝓕 u (x - y)‖ := by
        rw [weighted_norm, fourier_product]
      _ ≤ weight (-s) x * ∫ y, ‖𝓕 a y * 𝓕 u (x - y)‖ :=
        mul_le_mul_of_nonneg_left (norm_integral_le_integral_norm _) (weight_pos _ _).le
      _ ≤ ∫ y, K y * ‖f (x - y)‖ := by
        rw [← integral_const_mul]
        apply integral_mono_of_nonneg
        · exact Filter.Eventually.of_forall fun _ => by positivity [weight_pos (-s) x]
        · exact hInt
        · filter_upwards with y
          rw [norm_mul]
          dsimp only [f, K]
          rw [weighted_norm, weighted_norm]
          calc
            _ ≤ ((2 : ℝ) ^ (s / 2) * weight s y * weight (-s) (x - y)) *
                  (‖𝓕 a y‖ * ‖𝓕 u (x - y)‖) := by
              gcongr
              exact peetre_negative hs x y
            _ = _ := by ring
  let H : PoleModel × PoleModel → ℝ := fun p => K p.2 * ‖f (p.1 - p.2)‖ * ‖g p.1‖
  have hH : Integrable H ((volume : Measure PoleModel).prod volume) := by
    have h := hKint.convolution_integrand (ContinuousLinearMap.mul ℝ ℝ) (f.integrable (μ := (volume : Measure PoleModel))).norm
    exact h.mul_bdd (g.continuous.norm.comp continuous_fst).aestronglyMeasurable
      (Filter.Eventually.of_forall fun p => by
        change ‖‖g p.1‖‖ ≤ SchwartzMap.seminorm ℂ 0 0 g
        rw [Real.norm_of_nonneg (norm_nonneg _)]
        exact SchwartzMap.norm_le_seminorm ℂ g p.1)
  have hgL2 := norm_nonneg (g.toLp 2 (volume : Measure PoleModel))
  suffices h : ‖g.toLp 2 (volume : Measure PoleModel)‖ ^ 2 ≤
      compactHodgeNegativeMultiplierConstant s a * ‖f.toLp 2 (volume : Measure PoleModel)‖ *
        ‖g.toLp 2 (volume : Measure PoleModel)‖ by
    by_cases hg : 0 < ‖g.toLp 2 (volume : Measure PoleModel)‖
    · exact le_of_mul_le_mul_right (by simpa only [pow_two] using h) hg
    · have heq := le_antisymm (le_of_not_gt hg) hgL2
      change ‖g.toLp 2 (volume : Measure PoleModel)‖ ≤
        compactHodgeNegativeMultiplierConstant s a * ‖f.toLp 2 (volume : Measure PoleModel)‖
      rw [heq, ← hKval]
      exact mul_nonneg (integral_nonneg hK) (norm_nonneg _)
  rw [l2_sq]
  calc
    _ ≤ ∫ x, ∫ y, H (x, y) := by
      apply integral_mono_of_nonneg
      · exact Filter.Eventually.of_forall fun _ => sq_nonneg _
      · exact hH.integral_prod_left
      · filter_upwards with x
        simp only [H, integral_mul_const]
        rw [pow_two]
        exact mul_le_mul_of_nonneg_right (hPoint x) (norm_nonneg _)
    _ = ∫ y, ∫ x, H (x, y) := integral_integral_swap hH
    _ ≤ ∫ y, K y * (‖f.toLp 2 (volume : Measure PoleModel)‖ *
        ‖g.toLp 2 (volume : Measure PoleModel)‖) := by
      apply integral_mono hH.integral_prod_right (hKint.mul_const _)
      intro y
      simp only [H, mul_assoc, integral_const_mul]
      exact mul_le_mul_of_nonneg_left (integral_mul_norm_sub_le f g y) (hK y)
    _ = _ := by rw [integral_mul_const, hKval, mul_assoc]


private theorem weight_cancel (s : ℝ) (x : PoleModel) : weight (-s) x * weight s x = 1 := by
  rw [weight, weight, ← Real.rpow_add (by positivity)]
  rw [show -s / 2 + s / 2 = 0 by ring, Real.rpow_zero]

private theorem weighted_cancel (s : ℝ) (f : S) : weighted (-s) (weighted s f) = f := by
  ext x
  rw [weighted_apply, weighted_apply, ← mul_assoc, ← Complex.ofReal_mul,
    weight_cancel, Complex.ofReal_one, one_mul]

open TemperedDistribution in
private theorem weighted_toTempered (s : ℝ) (f : S) :
    smulLeftCLM ℂ (fun x => (weight s x : ℂ)) (f : T) = (weighted s f : T) := by
  ext φ
  simp only [smulLeftCLM_apply_apply, SchwartzMap.coe_apply,
    SchwartzMap.smulLeftCLM_apply_apply (weight_temperate s), weighted_apply, smul_eq_mul]
  congr with x
  ring

open TemperedDistribution in
private theorem product_toTempered (a f : S) : smulLeftCLM ℂ a (f : T) = (product a f : T) := by
  ext φ
  simp only [smulLeftCLM_apply_apply, SchwartzMap.coe_apply, product,
    SchwartzMap.smulLeftCLM_apply_apply a.hasTemperateGrowth, smul_eq_mul]
  congr with x
  ring

open TemperedDistribution in
private theorem weighted_tempered_cancel (s : ℝ) (u : T) :
    smulLeftCLM ℂ (fun x => (weight s x : ℂ))
      (smulLeftCLM ℂ (fun x => (weight (-s) x : ℂ)) u) = u := by
  rw [smulLeftCLM_smulLeftCLM_apply (weight_temperate (-s)) (weight_temperate s),
    show (fun x => (weight (-s) x : ℂ)) * (fun x => (weight s x : ℂ)) = fun _ => (1 : ℂ) by
      ext x
      rw [Pi.mul_apply, ← Complex.ofReal_mul, weight_cancel, Complex.ofReal_one],
    smulLeftCLM_const, one_smul]

open TemperedDistribution in
private def weightedProductDistr (s : ℝ) (a : S) : T →L[ℂ] T :=
  smulLeftCLM ℂ (fun x => (weight (-s) x : ℂ)) ∘L fourierCLM ℂ T ∘L smulLeftCLM ℂ a ∘L
    fourierInvCLM ℂ T ∘L smulLeftCLM ℂ (fun x => (weight s x : ℂ))

private def weightedProductSchwartz (s : ℝ) (a : S) : S →L[ℂ] S :=
  weighted (-s) ∘L fourierCLM ℂ S ∘L product a ∘L fourierInvCLM ℂ S ∘L weighted s

private theorem weightedProduct_cast (s : ℝ) (a f : S) :
    weightedProductDistr s a (f : T) = (weightedProductSchwartz s a f : T) := by
  simp only [weightedProductDistr, weightedProductSchwartz, ContinuousLinearMap.comp_apply,
    fourierCLM_apply, fourierInvCLM_apply, weighted_toTempered,
    TemperedDistribution.fourier_toTemperedDistributionCLM_eq,
    TemperedDistribution.fourierInv_toTemperedDistributionCLM_eq, product_toTempered]

private theorem weightedProductSchwartz_bound {s : ℝ} (hs : 0 ≤ s) (a f : S) :
    ‖(weightedProductSchwartz s a f).toLp 2 (volume : Measure PoleModel)‖ ≤
      compactHodgeNegativeMultiplierConstant s a * ‖f.toLp 2 (volume : Measure PoleModel)‖ := by
  simpa only [weightedProductSchwartz, ContinuousLinearMap.comp_apply, fourierCLM_apply,
    fourierInvCLM_apply, fourier_fourierInv_eq, weighted_cancel] using
      weighted_fourier_product_bound hs a (𝓕⁻ (weighted s f))

open TemperedDistribution in
/-- Multiplication by a Schwartz coefficient preserves every nonpositive Bessel order.
The estimate compares the actual weighted Fourier `L²` representatives of the
tempered distributions, using the weighted Fourier `L¹` seminorm of the coefficient. -/
theorem compactHodgeNegativeMultiplier {s : ℝ} (hs : 0 ≤ s) (a : S) (u : T) (v : L2)
    (hv : smulLeftCLM ℂ (fun x => (((1 + ‖x‖ ^ 2) ^ (-s / 2) : ℝ) : ℂ)) (𝓕 u) = (v : T)) :
    ∃ w : L2,
      smulLeftCLM ℂ (fun x => (((1 + ‖x‖ ^ 2) ^ (-s / 2) : ℝ) : ℂ))
        (𝓕 (smulLeftCLM ℂ a u)) = (w : T) ∧
      ‖w‖ ≤ compactHodgeNegativeMultiplierConstant s a * ‖v‖ := by
  let incl : S →L[ℂ] L2 := SchwartzMap.toLpCLM ℂ ℂ 2 volume
  let f : S →ₗ[ℂ] L2 := (incl ∘L weightedProductSchwartz s a).toLinearMap
  let emb : L2 →L[ℂ] T := Lp.toTemperedDistributionCLM ℂ volume 2
  have hd : DenseRange incl := SchwartzMap.denseRange_toLpCLM (p := 2) (μ := volume) (by norm_num)
  have hb (φ : S) : ‖f φ‖ ≤ compactHodgeNegativeMultiplierConstant s a * ‖incl φ‖ :=
    weightedProductSchwartz_bound hs a φ
  let ext := f.extendOfNorm incl.toLinearMap
  have hext : (weightedProductDistr s a ∘L emb : L2 →L[ℂ] T) = emb ∘L ext := by
    apply DFunLike.coe_injective
    apply hd.equalizer (weightedProductDistr s a ∘L emb).continuous (emb ∘L ext).continuous
    funext φ
    change weightedProductDistr s a (emb (incl φ)) = emb (ext (incl φ))
    rw [show ext (incl φ) = f φ from LinearMap.extendOfNorm_eq hd ⟨_, hb⟩ φ]
    change weightedProductDistr s a ((φ.toLp 2 volume : L2) : T) =
      (((weightedProductSchwartz s a φ).toLp 2 volume : L2) : T)
    rw [Lp.toTemperedDistribution_toLp_eq, Lp.toTemperedDistribution_toLp_eq, weightedProduct_cast]
  change smulLeftCLM ℂ (fun x => (weight (-s) x : ℂ)) (𝓕 u) = (v : T) at hv
  have hu : 𝓕⁻ (smulLeftCLM ℂ (fun x => (weight s x : ℂ)) (v : T)) = u := by
    rw [← hv, weighted_tempered_cancel, fourierInv_fourier_eq]
  refine ⟨ext v, ?_, LinearMap.norm_extendOfNorm_apply_le hd _ hb v⟩
  have he := DFunLike.congr_fun hext v
  change (weightedProductDistr s a) (v : T) = (ext v : L2) at he
  simp only [weightedProductDistr, ContinuousLinearMap.comp_apply, fourierCLM_apply,
    fourierInvCLM_apply] at he
  rw [hu] at he
  exact he

open TemperedDistribution in
/-- Smooth compactly supported physical coefficients multiply arbitrary tempered
distributions in `H^{-s,2}` into the same space, for every `s ≥ 0`. -/
theorem compactHodgeNegativeMultiplier_memSobolev {s : ℝ} (hs : 0 ≤ s)
    {a : PoleModel → ℂ} (ha : ContDiff ℝ ∞ a) (hc : HasCompactSupport a)
    {u : T} (hu : MemSobolev (-s) 2 u) : MemSobolev (-s) 2 (smulLeftCLM ℂ a u) := by
  obtain ⟨v, hv⟩ := memSobolev_iff_exists_smulLeftCLM_fourier.mp hu
  obtain ⟨w, hw, _⟩ := compactHodgeNegativeMultiplier hs (hc.toSchwartzMap ha) u v hv
  exact memSobolev_iff_exists_smulLeftCLM_fourier.mpr ⟨w, hw⟩

private theorem fourier_dilate (a b : S) {r : ℝ} (hr : 0 < r) (c : ℂ)
    (hb : ∀ x, b x = c • a (r⁻¹ • x)) (ξ : PoleModel) :
    𝓕 b ξ = r ^ 4 • (c • 𝓕 a (r • ξ)) := by
  let f := fun y : PoleModel => Real.fourierChar (-inner ℝ y (r • ξ)) • a y
  rw [SchwartzMap.fourier_coe, SchwartzMap.fourier_coe, Real.fourier_eq, Real.fourier_eq]
  have hd : Module.finrank ℝ PoleModel = 4 := by norm_num [PoleModel]
  calc
    _ = c • ∫ x, f (r⁻¹ • x) := by
      rw [← integral_smul]
      congr with x
      have he : inner ℝ (r⁻¹ • x) (r • ξ) = inner ℝ x ξ := by
        rw [real_inner_smul_left, real_inner_smul_right, ← mul_assoc, inv_mul_cancel₀ hr.ne', one_mul]
      rw [hb]
      dsimp only [f]
      rw [he, smul_comm]
    _ = _ := by
      rw [Measure.integral_comp_inv_smul, hd, abs_of_nonneg (by positivity), smul_comm]

private theorem weight_dilate_le {s r : ℝ} (hs : 0 ≤ s) (hr : 0 < r) (hr1 : r ≤ 1)
    (η : PoleModel) : weight s (r⁻¹ • η) ≤ r ^ (-s) * weight s η := by
  have hInv : 1 ≤ r⁻¹ := (one_le_inv₀ hr).2 hr1
  have hbase : 1 + ‖r⁻¹ • η‖ ^ 2 ≤ r⁻¹ ^ 2 * (1 + ‖η‖ ^ 2) := by
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le), mul_pow]
    nlinarith
  have h := Real.rpow_le_rpow (by positivity) hbase (show 0 ≤ s / 2 by positivity)
  have hp : (r⁻¹ ^ (2 : ℕ)) ^ (s / 2) = r ^ (-s) := by
    rw [← Real.rpow_natCast (r⁻¹) 2, ← Real.rpow_mul (by positivity),
      show (↑(2 : ℕ) : ℝ) * (s / 2) = s by push_cast; ring, Real.inv_rpow hr.le, ← Real.rpow_neg hr.le]
  rw [Real.mul_rpow (by positivity) (by positivity), hp] at h
  exact h

/-- A coefficient supported on a shrinking ball can be expressed as a dilation of a
profile on a fixed ball. This bound accounts for both the amplitude and the derivative
cost of that dilation in fixed physical coordinates. -/
theorem compactHodgeNegativeMultiplierConstant_dilate {s r : ℝ} (hs : 0 ≤ s)
    (hr : 0 < r) (hr1 : r ≤ 1) (a b : S) (c : ℂ) (hb : ∀ x, b x = c • a (r⁻¹ • x)) :
    compactHodgeNegativeMultiplierConstant s b ≤
      ‖c‖ * r ^ (-s) * compactHodgeNegativeMultiplierConstant s a := by
  let f : PoleModel → ℝ := fun η => weight s (r⁻¹ • η) * ‖𝓕 a η‖
  let g : PoleModel → ℝ := fun η => weight s η * ‖𝓕 a η‖
  have hInt : Integrable g := by
    simpa only [g, weighted_norm] using (weighted s (𝓕 a)).integrable.norm
  have hf (η : PoleModel) : 0 ≤ f η := mul_nonneg (weight_pos _ _).le (norm_nonneg _)
  have hfg (η : PoleModel) : f η ≤ r ^ (-s) * g η := by
    dsimp [f, g]
    rw [← mul_assoc]
    gcongr
    exact weight_dilate_le hs hr hr1 η
  have hfSum : (∫ η, f η) ≤ r ^ (-s) * ∫ η, g η := by
    rw [← integral_const_mul]
    exact integral_mono_of_nonneg (Filter.Eventually.of_forall hf) (hInt.const_mul _) <|
      Filter.Eventually.of_forall hfg
  have hd : Module.finrank ℝ PoleModel = 4 := by norm_num [PoleModel]
  have hchange : (∫ ξ, weight s ξ * ‖𝓕 b ξ‖) = ‖c‖ * ∫ η, f η := by
    calc
      _ = (r ^ 4 * ‖c‖) * ∫ ξ, f (r • ξ) := by
        rw [← integral_const_mul]
        apply integral_congr_ae
        filter_upwards with ξ
        rw [fourier_dilate a b hr c hb, norm_smul, norm_smul,
          Real.norm_of_nonneg (pow_nonneg hr.le _)]
        simp only [f, inv_smul_smul₀ hr.ne']
        ring
      _ = _ := by
        rw [Measure.integral_comp_smul_of_nonneg (volume : Measure PoleModel) f r (hR := hr.le), hd, smul_eq_mul]
        field_simp [hr.ne']
  unfold compactHodgeNegativeMultiplierConstant
  change (2 : ℝ) ^ (s / 2) * (∫ ξ, weight s ξ * ‖𝓕 b ξ‖) ≤
    ‖c‖ * r ^ (-s) * ((2 : ℝ) ^ (s / 2) * ∫ η, g η)
  rw [hchange]
  calc
    _ ≤ (2 : ℝ) ^ (s / 2) * (‖c‖ * (r ^ (-s) * ∫ η, g η)) := by gcongr
    _ = _ := by ring

end SmoothPoincare.MasterTwo
