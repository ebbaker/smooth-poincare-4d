import SmoothPoincare.MasterTwo.BallKernel
import Mathlib.Analysis.Convex.Integral
import Mathlib.Analysis.Convex.Mul
import Mathlib.MeasureTheory.Integral.Prod

/-! # Translation of the quartic kernel in the fixed marked chart

M2F-03-E03 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The estimate uses the directional moment of the actual quartic kernel in Euclidean volume.
-/

noncomputable section

open Asymptotics Filter MeasureTheory Set
open scoped RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo

private theorem hasDerivAt_posPart_sq (x : ℝ) :
    HasDerivAt (fun y : ℝ => max y 0 ^ 2) (2 * max x 0) x := by
  rcases lt_trichotomy x 0 with hx | rfl | hx
  · rw [max_eq_right hx.le, mul_zero]
    apply (hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq
    filter_upwards [(isOpen_Iio.mem_nhds hx : Iio (0 : ℝ) ∈ 𝓝 x)] with y hy
    change y < 0 at hy
    simp [max_eq_right hy.le]
  · simp only [max_self, mul_zero]
    rw [hasDerivAt_iff_isLittleO]
    simp only [max_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      sub_zero, smul_zero]
    have hsq : (fun y : ℝ => y ^ 2) =o[𝓝 (0 : ℝ)] fun y : ℝ => y := by
      simpa using (((hasDerivAt_id' (0 : ℝ)).pow 2).isLittleO)
    apply IsBigO.trans_isLittleO (g := fun y : ℝ => y ^ 2) _ hsq
    refine isBigO_of_le (𝓝 (0 : ℝ)) fun y => ?_
    rw [Real.norm_of_nonneg (sq_nonneg _), Real.norm_of_nonneg (sq_nonneg _)]
    simpa only [sq_abs] using
      (pow_le_pow_left₀ (le_max_right y 0) (max_le (le_abs_self y) (abs_nonneg y)) 2)
  · rw [max_eq_left hx.le]
    apply (by simpa using (hasDerivAt_pow 2 x) :
      HasDerivAt (fun y : ℝ => y ^ 2) (2 * x) x).congr_of_eventuallyEq
    filter_upwards [(isOpen_Ioi.mem_nhds hx : Ioi (0 : ℝ) ∈ 𝓝 x)] with y hy
    change 0 < y at hy
    rw [max_eq_left hy.le]

private theorem hasFDerivAt_quarticBallKernel {ℓ : ℝ} (hℓ : 0 < ℓ) (z : BallKernelSpace) :
    HasFDerivAt (quarticBallKernel ℓ)
      (((-48 / (Real.pi ^ 2 * ℓ ^ 6)) * max (1 - ‖z‖ ^ 2 / ℓ ^ 2) 0) • innerSL ℝ z) z := by
  let a : ℝ := (ℓ ^ 2)⁻¹
  let u := fun q : BallKernelSpace => 1 - a * ‖q‖ ^ 2
  have hu := ((hasStrictFDerivAt_norm_sq z).hasFDerivAt.const_mul a).const_sub 1
  have hd := ((hasDerivAt_posPart_sq (u z)).comp_hasFDerivAt z hu).const_mul
    (12 / (Real.pi ^ 2 * ℓ ^ 4))
  convert hd using 1
  · funext q
    simp only [quarticBallKernel, Function.comp_apply, u, a, div_eq_mul_inv]
    rw [mul_comm (ℓ ^ 2)⁻¹]
  · ext v
    simp only [smul_apply, neg_apply, smul_eq_mul,
      u, a, div_eq_mul_inv]
    rw [mul_comm (ℓ ^ 2)⁻¹]
    field_simp [Real.pi_ne_zero, hℓ.ne']
    ring

/-- The actual quartic kernel has zero Fréchet derivative on its cutoff sphere. -/
theorem quarticBallKernel_fderiv_onSphere {ℓ : ℝ} (hℓ : 0 < ℓ) {z : BallKernelSpace}
    (hz : ‖z‖ = ℓ) : fderiv ℝ (quarticBallKernel ℓ) z = 0 := by
  rw [(hasFDerivAt_quarticBallKernel hℓ z).fderiv, hz]
  simp [hℓ.ne']

private theorem continuous_directional {ℓ : ℝ} (hℓ : 0 < ℓ) (h : BallKernelSpace) :
    Continuous (fun z => fderiv ℝ (quarticBallKernel ℓ) z h) := by
  have heq (z : BallKernelSpace) : fderiv ℝ (quarticBallKernel ℓ) z h =
      ((-48 / (Real.pi ^ 2 * ℓ ^ 6)) * max (1 - ‖z‖ ^ 2 / ℓ ^ 2) 0) * ⟪z, h⟫ := by
    rw [(hasFDerivAt_quarticBallKernel hℓ z).fderiv]
    rfl
  simp_rw [heq]
  fun_prop

private theorem directionalSq_integrable {ℓ : ℝ} (hℓ : 0 < ℓ) (h : BallKernelSpace) :
    Integrable (fun z => (fderiv ℝ (quarticBallKernel ℓ) z h) ^ 2) := by
  apply ((continuous_directional hℓ h).pow 2).integrable_of_hasCompactSupport
  refine HasCompactSupport.intro (isCompact_closedBall (0 : BallKernelSpace) ℓ) ?_
  intro z hz
  have hr : ℓ ≤ ‖z‖ := by
    rw [Metric.mem_closedBall, dist_zero_right] at hz
    exact le_of_not_ge hz
  have hcut : 1 - ‖z‖ ^ 2 / ℓ ^ 2 ≤ 0 := by
    apply sub_nonpos.mpr
    rw [le_div_iff₀ (sq_pos_of_ne_zero hℓ.ne'), one_mul]
    exact pow_le_pow_left₀ hℓ.le hr 2
  change (fderiv ℝ (quarticBallKernel ℓ) z h) ^ 2 = 0
  rw [(hasFDerivAt_quarticBallKernel hℓ z).fderiv, max_eq_right hcut]
  simp

private theorem directionalSq_moment {ℓ : ℝ} (hℓ : 0 < ℓ) (h : BallKernelSpace) :
    (∫ z, (fderiv ℝ (quarticBallKernel ℓ) z h) ^ 2) =
      ‖h‖ ^ 2 * (96 / (5 * Real.pi ^ 2 * ℓ ^ 6)) := by
  by_cases hh : h = 0
  · simp [hh]
  have hn : ‖h‖ ≠ 0 := norm_ne_zero_iff.mpr hh
  let e : BallKernelSpace := ‖h‖⁻¹ • h
  have he : ‖e‖ = 1 := by
    change ‖‖h‖⁻¹ • h‖ = 1
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (norm_nonneg h))]
    exact inv_mul_cancel₀ hn
  have hscale : ‖h‖ • e = h := by simp [e, smul_smul, hn]
  calc
    _ = ∫ z, ‖h‖ ^ 2 * (fderiv ℝ (quarticBallKernel ℓ) z e) ^ 2 := by
      apply integral_congr_ae
      filter_upwards with z
      have hlin := (fderiv ℝ (quarticBallKernel ℓ) z).map_smul (‖h‖) e
      rw [hscale, smul_eq_mul] at hlin
      rw [hlin, mul_pow]
    _ = _ := by rw [integral_const_mul, quarticBallKernel_derivSq hℓ e he]

private theorem kernel_shift_square_le {ℓ : ℝ} (hℓ : 0 < ℓ) (h : BallKernelSpace) :
    Integrable (fun z => (quarticBallKernel ℓ (z + h) - quarticBallKernel ℓ z) ^ 2) ∧
      (∫ z, (quarticBallKernel ℓ (z + h) - quarticBallKernel ℓ z) ^ 2) ≤
        ‖h‖ ^ 2 * (96 / (5 * Real.pi ^ 2 * ℓ ^ 6)) := by
  let μ : Measure ℝ := volume.restrict (Icc 0 1)
  let : IsProbabilityMeasure μ := ⟨by simp [μ, Real.volume_Icc]⟩
  let k := quarticBallKernel ℓ
  let d := fun z : BallKernelSpace => fderiv ℝ k z h
  let F := fun (p : ℝ × BallKernelSpace) => d (p.2 + p.1 • h) ^ 2
  have hd : Continuous d := continuous_directional hℓ h
  have hF : Integrable F (μ.prod volume) := by
    have hcont : Continuous F := by unfold F; fun_prop
    apply (integrable_prod_iff hcont.aestronglyMeasurable).mpr
    have hdi := directionalSq_integrable hℓ h
    constructor
    · exact Eventually.of_forall fun t => hdi.comp_add_right (t • h)
    · have ht (t : ℝ) : (∫ z, ‖F (t, z)‖) = ∫ z, d z ^ 2 := by
        simp only [F, Real.norm_of_nonneg (sq_nonneg _)]
        exact integral_add_right_eq_self (fun z => d z ^ 2) (t • h)
      simp_rw [ht]
      exact integrable_const _
  have hline (z : BallKernelSpace) : (∫ t, d (z + t • h) ∂μ) = k (z + h) - k z := by
    have hderiv (t : ℝ) : HasDerivAt (fun s : ℝ => k (z + s • h)) (d (z + t • h)) t := by
      have ht : HasDerivAt (fun s : ℝ => z + s • h) h t := by
        simpa using ((hasDerivAt_id' t).smul_const h).const_add z
      have hk := (hasFDerivAt_quarticBallKernel hℓ (z + t • h)).differentiableAt.hasFDerivAt
      exact hk.comp_hasDerivAt t ht
    have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := 1)
      (fun t _ => hderiv t) ((hd.comp (by fun_prop)).intervalIntegrable 0 1)
    simpa only [μ, integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le zero_le_one,
      one_smul, zero_smul, add_zero] using h
  have hjensen (z : BallKernelSpace) : (k (z + h) - k z) ^ 2 ≤ ∫ t, F (t, z) ∂μ := by
    have hc : Continuous (fun t : ℝ => d (z + t • h)) := hd.comp (by fun_prop)
    have hsq : ConvexOn ℝ univ (fun x : ℝ => x ^ 2) := Even.convexOn_pow (by decide)
    rw [← hline z]
    exact hsq.map_integral_le (by fun_prop) isClosed_univ
      (Eventually.of_forall fun _ => mem_univ _) (hc.continuousOn.integrableOn_compact isCompact_Icc)
      ((hc.pow 2).continuousOn.integrableOn_compact isCompact_Icc)
  have hcontK : Continuous k := by unfold k quarticBallKernel; fun_prop
  have hInt : Integrable (fun z => (k (z + h) - k z) ^ 2) :=
    hF.integral_prod_right.mono' ((hcontK.comp (by fun_prop)).sub hcontK |>.pow 2).aestronglyMeasurable
      (Eventually.of_forall fun z => by rw [Real.norm_of_nonneg (sq_nonneg _)]; exact hjensen z)
  refine ⟨hInt, ?_⟩
  calc
    _ ≤ ∫ z, ∫ t, F (t, z) ∂μ := integral_mono hInt hF.integral_prod_right hjensen
    _ = ∫ t, (∫ z : BallKernelSpace, F (t, z)) ∂μ := (integral_integral_swap hF).symm
    _ = ∫ z, d z ^ 2 := by
      simp_rw [show ∀ t, (∫ z, F (t, z)) = ∫ z, d z ^ 2 from fun t =>
        integral_add_right_eq_self (fun z => d z ^ 2) (t • h)]
      simp
    _ = _ := directionalSq_moment hℓ h

/-- In the fixed Euclidean chart the (L^2) kernel difference has the exact directional
coefficient. The estimate holds for every vector, including zero. -/
theorem quarticBallKernel_translation_l2 {ℓ : ℝ} (hℓ : 0 < ℓ) (h : BallKernelSpace) :
    Integrable (fun z => (quarticBallKernel ℓ (z + h) - quarticBallKernel ℓ z) ^ 2) ∧
      Real.sqrt (∫ z, (quarticBallKernel ℓ (z + h) - quarticBallKernel ℓ z) ^ 2) ≤
        ‖h‖ * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) := by
  obtain ⟨hi, hsq⟩ := kernel_shift_square_le hℓ h
  refine ⟨hi, ?_⟩
  have heq : (‖h‖ * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3))) ^ 2 =
      ‖h‖ ^ 2 * (96 / (5 * Real.pi ^ 2 * ℓ ^ 6)) := by
    rw [mul_pow, div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 96 / 5)]
    field_simp [Real.pi_ne_zero, hℓ.ne']
  rw [← heq] at hsq
  exact (Real.sqrt_le_sqrt hsq).trans_eq (Real.sqrt_sq (by positivity))

/-- Compare kernels at two centers using their Euclidean distance in this same chart. -/
theorem quarticBallKernel_centers_l2 {ℓ : ℝ} (hℓ : 0 < ℓ) (x y : BallKernelSpace) :
    Integrable (fun z => (quarticBallKernel ℓ (z - x) - quarticBallKernel ℓ (z - y)) ^ 2) ∧
      Real.sqrt (∫ z, (quarticBallKernel ℓ (z - x) - quarticBallKernel ℓ (z - y)) ^ 2) ≤
        dist x y * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) := by
  let F (z : BallKernelSpace) := (quarticBallKernel ℓ (z + (y - x)) - quarticBallKernel ℓ z) ^ 2
  obtain ⟨hi, hb⟩ := quarticBallKernel_translation_l2 hℓ (y - x)
  change Integrable F at hi
  change Real.sqrt (∫ z, F z) ≤ _ at hb
  have ht (z : BallKernelSpace) :
      F (z + -y) = (quarticBallKernel ℓ (z - x) - quarticBallKernel ℓ (z - y)) ^ 2 := by
    dsimp only [F]
    rw [show z + -y + (y - x) = z - x by abel, ← sub_eq_add_neg]
  refine ⟨(hi.comp_add_right (-y)).congr (Eventually.of_forall ht), ?_⟩
  rw [← funext ht, integral_add_right_eq_self F (-y), dist_eq_norm, norm_sub_rev]
  exact hb

end SmoothPoincare.MasterTwo
