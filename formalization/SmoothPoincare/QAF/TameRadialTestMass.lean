import SmoothPoincare.QAF.DyadicCutoff
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-! # Quadratic mass from the one-dimensional radial test inequality

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E06, checkout `b3804ec3882f`. Effective serving settings are unavailable.
The inputs are TAM E13 (SHA-256 prefix `d6a647c31b18`) and TAM E30 (prefix
`2fe117db7c5a`). Neither the inner nor outer endpoint is assumed atom-free.
-/

noncomputable section

open Filter MeasureTheory Set
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

/-- The coefficient multiplying the negative derivative in the radial test. -/
def tameRadialTestWeight (C t : ℝ) : ℝ := (t / 2) * (1 + C * t ^ 2)

/-- The E13 radial inequality on the fixed closed interval. Test functions are
constant on a neighborhood of radius zero and have vanished before the wall. -/
def SatisfiesTameRadialTest (μ : Measure ℝ) (C R : ℝ) : Prop :=
  ∀ h : ℝ → ℝ, ContDiff ℝ ∞ h → Antitone h → (∀ t, 0 ≤ h t) →
    (∃ a > 0, ∀ t ≤ a, h t = h 0) →
    (∃ b < R, ∀ t ≥ b, h t = 0) →
    (∫ t in Icc 0 R, h t ∂μ) ≤
      ∫ t in Icc 0 R, (-deriv h t) * tameRadialTestWeight C t ∂μ

private theorem dyadicCutoff_deriv_eq_zero_left {r t : ℝ} (hr : 0 < r)
    (ht : t < 9 * r / 8) : deriv (dyadicCutoff hr) t = 0 := by
  have h : dyadicCutoff hr =ᶠ[𝓝 t] fun _ => 0 := by
    filter_upwards [Iio_mem_nhds ht] with x hx
    exact dyadicCutoff_eq_zero hr hx.le
  rw [h.deriv_eq, deriv_const]

private theorem dyadicCutoff_deriv_eq_zero_right {r t : ℝ} (hr : 0 < r)
    (ht : 15 * r / 8 < t) : deriv (dyadicCutoff hr) t = 0 := by
  have h : dyadicCutoff hr =ᶠ[𝓝 t] fun _ => 1 := by
    filter_upwards [Ioi_mem_nhds ht] with x hx
    exact dyadicCutoff_eq_one hr hx.le
  rw [h.deriv_eq, deriv_const]

private def radialTestDenominator {r : ℝ} (hr : 0 < r) (t : ℝ) : ℝ :=
  16 * r ^ 2 + dyadicCutoff hr t * t ^ 2

private theorem radialTestDenominator_pos {r : ℝ} (hr : 0 < r) (t : ℝ) :
    0 < radialTestDenominator hr t := by
  unfold radialTestDenominator
  have hχ := (dyadicCutoff_mem_Icc hr t).1
  positivity

private theorem radialTestDenominator_contDiff {r : ℝ} (hr : 0 < r) :
    ContDiff ℝ ∞ (radialTestDenominator hr) :=
  contDiff_const.add ((dyadicCutoff_contDiff hr).mul (contDiff_id.pow 2))

private theorem radialTestDenominator_deriv {r : ℝ} (hr : 0 < r) (t : ℝ) :
    deriv (radialTestDenominator hr) t =
      deriv (dyadicCutoff hr) t * t ^ 2 + dyadicCutoff hr t * (2 * t) := by
  unfold radialTestDenominator
  have hpow : DifferentiableAt ℝ (fun x : ℝ => x ^ 2) t := differentiableAt_id.pow 2
  rw [deriv_const_add, deriv_fun_mul
    ((dyadicCutoff_contDiff hr).differentiable (by simp) t) hpow,
    deriv_pow_field]
  ring

private theorem radialTestDenominator_monotone {r : ℝ} (hr : 0 < r) :
    Monotone (radialTestDenominator hr) := by
  apply monotone_of_deriv_nonneg ((radialTestDenominator_contDiff hr).differentiable (by simp))
  intro t
  rw [radialTestDenominator_deriv]
  by_cases ht : 0 ≤ t
  · have h₀ := (dyadicCutoff_monotone hr).deriv_nonneg (x := t)
    have h₁ := (dyadicCutoff_mem_Icc hr t).1
    positivity
  · have hlt : t < 9 * r / 8 := by linarith
    rw [dyadicCutoff_deriv_eq_zero_left hr hlt, dyadicCutoff_eq_zero hr hlt.le]
    simp

private theorem radialTestDenominator_ge_sq {r : ℝ} (hr : 0 < r) {t : ℝ} (ht : 0 ≤ t) :
    t ^ 2 ≤ radialTestDenominator hr t := by
  by_cases ht₂ : t ≤ 2 * r
  · have hsq := (sq_le_sq₀ ht (by positivity : 0 ≤ 2 * r)).mpr ht₂
    have hm := mul_nonneg (dyadicCutoff_mem_Icc hr t).1 (sq_nonneg t)
    dsimp [radialTestDenominator]
    nlinarith only [hsq, hm, sq_nonneg r]
  · rw [radialTestDenominator, dyadicCutoff_eq_one hr (by linarith)]
    nlinarith only [sq_nonneg r]

private theorem radialTestDenominator_deriv_bound {r : ℝ} (hr : 0 < r)
    {t : ℝ} (ht : 0 ≤ t) :
    t * deriv (radialTestDenominator hr) t / 2 ≤ radialTestDenominator hr t := by
  rw [radialTestDenominator_deriv]
  by_cases ht₂ : t ≤ 2 * r
  · have hsq := (sq_le_sq₀ ht (by positivity : 0 ≤ 2 * r)).mpr ht₂
    have hderiv := (le_abs_self _).trans (dyadicCutoff_abs_deriv_le hr t)
    have hfirst : deriv (dyadicCutoff hr) t * t ^ 2 ≤ 8 * r := by
      calc
        _ ≤ (2 / r) * t ^ 2 := mul_le_mul_of_nonneg_right hderiv (sq_nonneg _)
        _ ≤ (2 / r) * (2 * r) ^ 2 := mul_le_mul_of_nonneg_left hsq (by positivity)
        _ = _ := by field_simp [hr.ne']; ring
    have hsecond : dyadicCutoff hr t * (2 * t) ≤ 4 * r := by
      calc
        _ ≤ 1 * (2 * t) := mul_le_mul_of_nonneg_right (dyadicCutoff_mem_Icc hr t).2
          (by positivity)
        _ ≤ _ := by linarith
    have hsum : deriv (dyadicCutoff hr) t * t ^ 2 + dyadicCutoff hr t * (2 * t) ≤ 12 * r := by
      linarith only [hfirst, hsecond]
    have hl := mul_le_mul_of_nonneg_left hsum ht
    have hlt := mul_le_mul_of_nonneg_left ht₂ (show 0 ≤ 12 * r by positivity)
    have hm := mul_nonneg (dyadicCutoff_mem_Icc hr t).1 (sq_nonneg t)
    dsimp [radialTestDenominator]
    nlinarith only [hl, hlt, hm, sq_nonneg r]
  · have hlt : 15 * r / 8 < t := by linarith
    rw [radialTestDenominator, dyadicCutoff_eq_one hr hlt.le,
      dyadicCutoff_deriv_eq_zero_right hr hlt]
    nlinarith only [sq_nonneg r]

private def radialTestInner {r : ℝ} (hr : 0 < r) (C t : ℝ) : ℝ :=
  C + (radialTestDenominator hr t)⁻¹

private theorem radialTestInner_contDiff {r C : ℝ} (hr : 0 < r) :
    ContDiff ℝ ∞ (radialTestInner hr C) :=
  contDiff_const.add ((radialTestDenominator_contDiff hr).inv
    (fun t => (radialTestDenominator_pos hr t).ne'))

private theorem radialTestInner_deriv {r C : ℝ} (hr : 0 < r) (t : ℝ) :
    deriv (radialTestInner hr C) t =
      -deriv (radialTestDenominator hr) t / (radialTestDenominator hr t) ^ 2 := by
  unfold radialTestInner
  rw [deriv_const_add, deriv_fun_inv''
    ((radialTestDenominator_contDiff hr).differentiable (by simp) t)
    (radialTestDenominator_pos hr t).ne']

private theorem radialTestInner_residual_nonneg {r C t : ℝ} (hr : 0 < r)
    (hC : 0 ≤ C) (ht : 0 ≤ t) :
    0 ≤ radialTestInner hr C t + tameRadialTestWeight C t * deriv (radialTestInner hr C) t := by
  let f := radialTestDenominator hr
  have hf : 0 < f t := radialTestDenominator_pos hr t
  have hweight : tameRadialTestWeight C t * deriv f t ≤ f t * (1 + C * f t) := by
    calc
      _ = (t * deriv f t / 2) * (1 + C * t ^ 2) := by unfold tameRadialTestWeight; ring
      _ ≤ f t * (1 + C * t ^ 2) := mul_le_mul_of_nonneg_right
        (radialTestDenominator_deriv_bound hr ht) (by positivity)
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (add_le_add le_rfl (mul_le_mul_of_nonneg_left (radialTestDenominator_ge_sq hr ht) hC))
        hf.le
  rw [radialTestInner_deriv]
  change 0 ≤ C + (f t)⁻¹ + tameRadialTestWeight C t * (-deriv f t / (f t) ^ 2)
  have heq : C + (f t)⁻¹ + tameRadialTestWeight C t * (-deriv f t / (f t) ^ 2) =
      (f t * (1 + C * f t) - tameRadialTestWeight C t * deriv f t) / (f t) ^ 2 := by
    field_simp [hf.ne']
    ring
  rw [heq]
  exact div_nonneg (sub_nonneg.mpr hweight) (sq_nonneg _)

/-- The E13 test inequality bounds all closed inner balls uniformly by
quadratic mass. The factor depends only on the fixed wall and the radial
comparison constant. The measure can have arbitrary singular parts. -/
theorem tameRadialTest_closedBall_mass_le (μ : Measure ℝ) [IsFiniteMeasure μ]
    {C R : ℝ} (hC : 0 ≤ C) (hR : 0 < R) (hTest : SatisfiesTameRadialTest μ C R)
    {r : ℝ} (hr : 0 < r) (hrR : r ≤ R / 4) :
    μ.real (Icc 0 r) ≤
      32 * (1 + C * R ^ 2) * (C + 4 / R ^ 2) * r ^ 2 * μ.real (Icc 0 R) := by
  let b := R / 2
  have hb : 0 < b := half_pos hR
  have hrb : r ≤ b := by dsimp [b]; linarith
  let β (t : ℝ) := 1 - dyadicCutoff hb t
  let H := radialTestInner hr C
  let h (t : ℝ) := β t * H t
  let W := tameRadialTestWeight C
  have hβc : ContDiff ℝ ∞ β := contDiff_const.sub (dyadicCutoff_contDiff hb)
  have hHc : ContDiff ℝ ∞ H := radialTestInner_contDiff hr
  have hc : ContDiff ℝ ∞ h := hβc.mul hHc
  have hβn (t : ℝ) : 0 ≤ β t := sub_nonneg.mpr (dyadicCutoff_mem_Icc hb t).2
  have hHn (t : ℝ) : 0 ≤ H t :=
    add_nonneg hC (inv_nonneg.mpr (radialTestDenominator_pos hr t).le)
  have hβanti : Antitone β := fun _ _ hst => sub_le_sub_left (dyadicCutoff_monotone hb hst) 1
  have hHanti : Antitone H := by
    intro s t hst
    exact add_le_add le_rfl (inv_anti₀ (radialTestDenominator_pos hr s)
      (radialTestDenominator_monotone hr hst))
  have hanti : Antitone h := fun s t hst =>
    mul_le_mul (hβanti hst) (hHanti hst) (hHn t) (hβn s)
  have hβone {t : ℝ} (ht : t ≤ b) : β t = 1 := by
    dsimp [β]
    rw [dyadicCutoff_eq_zero hb (by linarith), sub_zero]
  have hsmall (t : ℝ) (ht : t ≤ r) : h t = C + (16 * r ^ 2)⁻¹ := by
    have hχ : dyadicCutoff hr t = 0 := dyadicCutoff_eq_zero hr (by linarith)
    simp [h, hβone (ht.trans hrb), H, radialTestInner, radialTestDenominator, hχ]
  have hcutoff : (∫ t in Icc 0 R, h t ∂μ) ≤
      ∫ t in Icc 0 R, (-deriv h t) * W t ∂μ :=
    hTest h hc hanti (fun t => mul_nonneg (hβn t) (hHn t))
      ⟨r, hr, fun t ht => (hsmall t ht).trans (hsmall 0 hr.le).symm⟩
      ⟨15 * b / 8, by dsimp [b]; linarith, fun t ht => by
        simp [h, β, dyadicCutoff_eq_one hb ht]⟩
  let P (t : ℝ) := β t * (H t + W t * deriv H t)
  let Q (t : ℝ) := (-deriv β t) * W t * H t
  have derivβ (t : ℝ) : deriv β t = -deriv (dyadicCutoff hb) t := deriv_const_sub 1
  have hWc : Continuous W := by
    unfold W tameRadialTestWeight
    fun_prop
  have hPn (t : ℝ) (ht : 0 ≤ t) : 0 ≤ P t :=
    mul_nonneg (hβn t) (radialTestInner_residual_nonneg hr hC ht)
  have hP (t : ℝ) (ht : t ≤ r) : P t = C + (16 * r ^ 2)⁻¹ := by
    have hχ : dyadicCutoff hr t = 0 := dyadicCutoff_eq_zero hr (by linarith)
    have hχ' := dyadicCutoff_deriv_eq_zero_left hr (show t < 9 * r / 8 by linarith)
    simp [P, hβone (ht.trans hrb), H, radialTestInner, radialTestDenominator,
      radialTestInner_deriv, radialTestDenominator_deriv, hχ, hχ']
  let M := (2 / b) * W R * (C + (b ^ 2)⁻¹)
  have hMn : 0 ≤ M := by
    dsimp [M, W, tameRadialTestWeight]
    positivity
  have hQle (t : ℝ) (ht : t ∈ Icc 0 R) : Q t ≤ M := by
    by_cases htb : t ≤ b
    · have hz := dyadicCutoff_deriv_eq_zero_left hb (show t < 9 * b / 8 by linarith)
      simpa [Q, derivβ, hz] using hMn
    · have hβd : -deriv β t ≤ 2 / b := by
        rw [derivβ, neg_neg]
        exact (le_abs_self _).trans (dyadicCutoff_abs_deriv_le hb t)
      have hWt : 0 ≤ W t := by
        have ht₀ := ht.1
        dsimp [W, tameRadialTestWeight]
        positivity
      have hWs : W t ≤ W R := by
        have hts := (sq_le_sq₀ ht.1 hR.le).mpr ht.2
        unfold W tameRadialTestWeight
        refine mul_le_mul (by linarith [ht.2]) ?_ (by positivity) (by positivity)
        exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hts hC)
      have hHle : H t ≤ C + (b ^ 2)⁻¹ := by
        have hsq := (sq_le_sq₀ hb.le ht.1).mpr (le_of_not_ge htb)
        exact add_le_add le_rfl (inv_anti₀ (by positivity)
          (hsq.trans (radialTestDenominator_ge_sq hr ht.1)))
      calc
        _ ≤ (2 / b) * W t * H t := mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_right hβd hWt) (hHn t)
        _ ≤ (2 / b) * W R * H t := mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left hWs (by positivity)) (hHn t)
        _ ≤ _ := mul_le_mul_of_nonneg_left hHle
          (by dsimp [W, tameRadialTestWeight]; positivity)
  let K := Icc (0 : ℝ) R
  let ν := μ.restrict K
  have intContinuous {f : ℝ → ℝ} (hf : Continuous f) : Integrable f ν :=
    hf.continuousOn.integrableOn_compact isCompact_Icc
  have hHi := hHc.continuous
  have hHdi := hHc.continuous_deriv (by simp)
  have hβi := hβc.continuous
  have hβdi := hβc.continuous_deriv (by simp)
  have hhi := intContinuous hc.continuous
  have hPi : Integrable P ν := intContinuous (hβi.mul (hHi.add (hWc.mul hHdi)))
  have hQi : Integrable Q ν := intContinuous ((hβdi.neg.mul hWc).mul hHi)
  let D (t : ℝ) := (-deriv h t) * W t
  have hDi : Integrable D ν := intContinuous ((hc.continuous_deriv (by simp)).neg.mul hWc)
  have hSum : P + D = h + Q := by
    funext t
    change P t + (-deriv h t) * W t = h t + Q t
    rw [show deriv h t = deriv β t * H t + β t * deriv H t from
      deriv_fun_mul (hβc.differentiable (by simp) t) (hHc.differentiable (by simp) t)]
    dsimp [P, h, Q]
    ring
  have hcomp : (∫ t, P t ∂ν) ≤ ∫ t, Q t ∂ν := by
    have hE := congrArg (fun f : ℝ → ℝ => ∫ t, f t ∂ν) hSum
    change (∫ t, P t + D t ∂ν) = ∫ t, h t + Q t ∂ν at hE
    rw [integral_add hPi hDi, integral_add hhi hQi] at hE
    have htest' : (∫ t, h t ∂ν) ≤ ∫ t, D t ∂ν := hcutoff
    linarith only [hE, htest']
  let L := (Icc (0 : ℝ) r).indicator (fun _ : ℝ => (16 * r ^ 2)⁻¹)
  have hLi : Integrable L ν := (integrable_const _).indicator measurableSet_Icc
  have hLo : (∫ t, L t ∂ν) ≤ ∫ t, P t ∂ν := by
    apply integral_mono_ae hLi hPi
    filter_upwards [ae_restrict_mem (μ := μ) (measurableSet_Icc (a := 0) (b := R))] with t ht
    by_cases htr : t ∈ Icc 0 r
    · rw [show L t = (16 * r ^ 2)⁻¹ from indicator_of_mem htr _, hP t htr.2]
      linarith only [hC]
    · rw [show L t = 0 from indicator_of_notMem htr _]
      exact hPn t ht.1
  have hUp : (∫ t, Q t ∂ν) ≤ ∫ _ : ℝ, M ∂ν := by
    apply integral_mono_ae hQi (integrable_const _)
    exact (ae_restrict_mem (μ := μ) (measurableSet_Icc (a := 0) (b := R))).mono hQle
  have hLoUp := hLo.trans (hcomp.trans hUp)
  have hsubset : Icc (0 : ℝ) r ⊆ K := Icc_subset_Icc_right (by linarith)
  rw [show L = (Icc (0 : ℝ) r).indicator (fun _ : ℝ => (16 * r ^ 2)⁻¹) from rfl,
    integral_indicator_const _ measurableSet_Icc, integral_const, smul_eq_mul, smul_eq_mul] at hLoUp
  change (μ.restrict K).real (Icc 0 r) * (16 * r ^ 2)⁻¹ ≤
    (μ.restrict K).real univ * M at hLoUp
  rw [measureReal_restrict_apply measurableSet_Icc, inter_eq_left.mpr hsubset,
    measureReal_restrict_apply_univ, ← div_eq_mul_inv] at hLoUp
  calc
    _ ≤ μ.real K * M * (16 * r ^ 2) := (div_le_iff₀ (by positivity)).mp hLoUp
    _ = _ := by
      dsimp [M, W, b, K, tameRadialTestWeight]
      field_simp [hR.ne']
      ring

/-- The quadratic bound forces the mass of the centre to vanish. -/
theorem tameRadialTest_no_central_atom (μ : Measure ℝ) [IsFiniteMeasure μ]
    {C R : ℝ} (hC : 0 ≤ C) (hR : 0 < R) (hTest : SatisfiesTameRadialTest μ C R) :
    μ {0} = 0 := by
  let g (r : ℝ) :=
    32 * (1 + C * R ^ 2) * (C + 4 / R ^ 2) * r ^ 2 * μ.real (Icc 0 R)
  have hc : Continuous g := by unfold g; fun_prop
  have hg : Tendsto g (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    simpa [g] using (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left nhdsWithin_le_nhds
  have hb : ∀ᶠ r in 𝓝[>] (0 : ℝ), μ.real ({0} : Set ℝ) ≤ g r := by
    have hp : ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < r := self_mem_nhdsWithin
    have hR' : ∀ᶠ r in 𝓝[>] (0 : ℝ), r < R / 4 :=
      nhdsWithin_le_nhds (Iio_mem_nhds (by positivity))
    filter_upwards [hp, hR'] with r hr hrR
    have hsub : ({0} : Set ℝ) ⊆ Icc 0 r := singleton_subset_iff.mpr ⟨le_rfl, hr.le⟩
    exact (measureReal_mono hsub).trans (tameRadialTest_closedBall_mass_le μ hC hR hTest hr hrR.le)
  exact (measureReal_eq_zero_iff (measure_ne_top μ {0})).mp
    (le_antisymm (ge_of_tendsto hg hb) measureReal_nonneg)

/-- A pure wall atom satisfies the radial test. The test and its derivative
both vanish near the wall. -/
theorem satisfiesTameRadialTest_dirac_wall {C R : ℝ} (hR : 0 < R) :
    SatisfiesTameRadialTest (Measure.dirac R) C R := by
  intro h _ _ _ _ hwall
  obtain ⟨b, hb, hzero⟩ := hwall
  have heq : h =ᶠ[𝓝 R] fun _ => 0 := by
    filter_upwards [Ioi_mem_nhds hb] with x hx
    exact hzero x hx.le
  have hderiv := heq.deriv_eq.trans (deriv_const R (0 : ℝ))
  have hmem : R ∈ Icc 0 R := ⟨hR.le, le_rfl⟩
  simp [setIntegral_dirac, hmem, hzero R hb.le, hderiv]

end SmoothPoincare.QAF
