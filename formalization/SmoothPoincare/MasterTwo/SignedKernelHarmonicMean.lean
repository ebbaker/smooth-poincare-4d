import SmoothPoincare.MasterTwo.BallKernel
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.InnerProductSpace.Harmonic.Basic
import Mathlib.Analysis.Calculus.ParametricIntegral
import DifferentialGeometry.Topology.MetricSpace.Lipschitz
import Mathlib.Analysis.Calculus.Rademacher

/-! # The quartic kernel mean on a Euclidean chart ball

M2F-03-E03 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
-/

noncomputable section

open Filter MeasureTheory Set Metric
open scoped RealInnerProductSpace Topology Laplacian

namespace SmoothPoincare.MasterTwo

/-- The positive layer weight of the normalized quartic kernel. -/
def quarticBallKernelLayerWeight (ℓ r : ℝ) : ℝ :=
  48 * r * (ℓ ^ 2 - r ^ 2) / (Real.pi ^ 2 * ℓ ^ 8)

theorem quarticBallKernelLayerWeight_nonneg {ℓ r : ℝ} (hr : r ∈ Icc 0 ℓ) :
    0 ≤ quarticBallKernelLayerWeight ℓ r := by
  unfold quarticBallKernelLayerWeight
  have hsq : r ^ 2 ≤ ℓ ^ 2 := pow_le_pow_left₀ hr.1 hr.2 2
  exact div_nonneg (mul_nonneg (mul_nonneg (by norm_num) hr.1) (sub_nonneg.mpr hsq))
    (by positivity)

private theorem quarticBallKernel_eq_zero_of_le {ℓ : ℝ} (hℓ : 0 < ℓ)
    {z : BallKernelSpace} (hz : ℓ ≤ ‖z‖) :
    quarticBallKernel ℓ z = 0 := by
  have hn : 1 - ‖z‖ ^ 2 / ℓ ^ 2 ≤ 0 := by
    apply sub_nonpos.mpr
    rw [le_div_iff₀ (sq_pos_of_pos hℓ), one_mul]
    exact pow_le_pow_left₀ hℓ.le hz 2
  simp [quarticBallKernel, max_eq_right hn]

private theorem integral_layerWeight {ℓ a : ℝ} (ha : a ≤ ℓ) :
    (∫ r in Ioc a ℓ, quarticBallKernelLayerWeight ℓ r) =
      12 * (ℓ ^ 2 - a ^ 2) ^ 2 / (Real.pi ^ 2 * ℓ ^ 8) := by
  let F := fun r : ℝ => -12 * (ℓ ^ 2 - r ^ 2) ^ 2 / (Real.pi ^ 2 * ℓ ^ 8)
  have hd (r : ℝ) : HasDerivAt F (quarticBallKernelLayerWeight ℓ r) r := by
    convert ((((hasDerivAt_pow 2 r).const_sub (ℓ ^ 2)).pow 2).const_mul (-12 : ℝ)).div_const
      (Real.pi ^ 2 * ℓ ^ 8) using 1
    simp only [quarticBallKernelLayerWeight, Nat.cast_ofNat, Nat.reduceSubDiff]
    ring
  have hi : Continuous (quarticBallKernelLayerWeight ℓ) := by
    unfold quarticBallKernelLayerWeight
    fun_prop
  rw [← intervalIntegral.integral_of_le ha,
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun r _ => hd r) (hi.intervalIntegrable a ℓ)]
  simp [F, neg_div]

/-- Layer representation on the actual concentric open balls, including the cutoff sphere. -/
theorem quarticBallKernel_eq_integral_layers {ℓ : ℝ} (hℓ : 0 < ℓ)
    (x z : BallKernelSpace) :
    quarticBallKernel ℓ (z - x) =
      ∫ r in Ioc 0 ℓ, (ball x r).indicator (fun _ => quarticBallKernelLayerWeight ℓ r) z := by
  set a := ‖z - x‖ with ha
  have heq (r : ℝ) :
      (ball x r).indicator (fun _ => quarticBallKernelLayerWeight ℓ r) z =
        (Ioi a).indicator (quarticBallKernelLayerWeight ℓ) r := by
    have hm : z ∈ ball x r ↔ r ∈ Ioi a := by
      rw [mem_ball, dist_eq_norm]
      rfl
    by_cases h : z ∈ ball x r
    · rw [indicator_of_mem h, indicator_of_mem (hm.mp h)]
    · rw [indicator_of_notMem h, indicator_of_notMem (mt hm.mpr h)]
  simp_rw [heq]
  rw [integral_indicator measurableSet_Ioi, Measure.restrict_restrict measurableSet_Ioi]
  have hset : Ioi a ∩ Ioc 0 ℓ = Ioc a ℓ := by
    ext r
    have hna : 0 ≤ a := norm_nonneg _
    simp only [mem_inter_iff, mem_Ioc, mem_Ioi]
    exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, hna.trans_lt h.1, h.2⟩⟩
  rw [hset]
  by_cases h : ℓ ≤ a
  · rw [quarticBallKernel_eq_zero_of_le hℓ h, Ioc_eq_empty (not_lt_of_ge h)]
    simp
  · have hl : a ≤ ℓ := le_of_lt (lt_of_not_ge h)
    rw [integral_layerWeight hl]
    unfold quarticBallKernel
    change 12 / (Real.pi ^ 2 * ℓ ^ 4) * max (1 - a ^ 2 / ℓ ^ 2) 0 ^ 2 = _
    have hn : 0 ≤ 1 - a ^ 2 / ℓ ^ 2 := by
      apply sub_nonneg.mpr
      rw [div_le_iff₀ (sq_pos_of_pos hℓ), one_mul]
      exact pow_le_pow_left₀ (norm_nonneg _) hl 2
    rw [max_eq_left hn]
    field_simp [Real.pi_ne_zero, hℓ.ne']


/-- The volume means on all strictly smaller concentric balls imply the quartic mean.
Only integrability on the open outer ball is needed. -/
theorem quarticBallKernel_mean_of_integrable_volume_mean {ℓ : ℝ} (hℓ : 0 < ℓ)
    (x : BallKernelSpace) {f : BallKernelSpace → ℝ}
    (hf : IntegrableOn f (ball x ℓ))
    (hmean : ∀ r ∈ Ioo (0 : ℝ) ℓ,
      (∫ z in ball x r, f z) = (volume : Measure BallKernelSpace).real (ball x r) * f x) :
    Integrable (fun z => quarticBallKernel ℓ (z - x) * f z) ∧
      (∫ z, quarticBallKernel ℓ (z - x) * f z) = f x := by
  let T := Ioc (0 : ℝ) ℓ
  let B := ball x ℓ
  let S : Set (ℝ × BallKernelSpace) := {p | p.2 ∈ ball x p.1}
  have hS : MeasurableSet S := by
    exact measurableSet_lt ((measurable_snd.dist measurable_const) :
      Measurable (fun p : ℝ × BallKernelSpace => dist p.2 x)) measurable_fst
  have hw : Continuous (quarticBallKernelLayerWeight ℓ) := by
    unfold quarticBallKernelLayerWeight
    fun_prop
  have hk : Continuous (fun z : BallKernelSpace => quarticBallKernel ℓ (z - x)) := by
    unfold quarticBallKernel
    fun_prop
  have houtside (z : BallKernelSpace) (hz : z ∉ B) : quarticBallKernel ℓ (z - x) = 0 := by
    apply quarticBallKernel_eq_zero_of_le hℓ
    simpa [B, mem_ball, dist_eq_norm, not_lt] using hz
  have hInt : Integrable (fun z => quarticBallKernel ℓ (z - x) * f z) := by
    obtain ⟨K, hK⟩ := (isCompact_closedBall x ℓ).exists_bound_of_continuousOn hk.continuousOn
    have hi : IntegrableOn (fun z => quarticBallKernel ℓ (z - x) * f z) B := hf.bdd_mul hk.aestronglyMeasurable ((ae_restrict_mem (μ := volume) measurableSet_ball).mono
      fun z hz => hK z (ball_subset_closedBall hz))
    apply (hi.integrable_indicator measurableSet_ball).congr
    filter_upwards with z
    by_cases hz : z ∈ B
    · rw [indicator_of_mem hz]
    · rw [indicator_of_notMem hz, houtside z hz, zero_mul]
  refine ⟨hInt, ?_⟩
  have hTsub : T ⊆ Icc 0 ℓ := fun _ hr => ⟨hr.1.le, hr.2⟩
  have hwInt : IntegrableOn (quarticBallKernelLayerWeight ℓ) T :=
    (hw.continuousOn.integrableOn_compact isCompact_Icc).mono_set hTsub
  have hIntProd : Integrable (S.indicator (fun p : ℝ × BallKernelSpace =>
      quarticBallKernelLayerWeight ℓ p.1 * f p.2))
      ((volume.restrict T).prod ((volume : Measure BallKernelSpace).restrict B)) :=
    (hwInt.mul_prod hf).indicator hS
  let G := fun (r : ℝ) (z : BallKernelSpace) =>
    (ball x r).indicator (fun q => quarticBallKernelLayerWeight ℓ r * f q) z
  have hG : Integrable (Function.uncurry G)
      ((volume.restrict T).prod ((volume : Measure BallKernelSpace).restrict B)) := by
    convert hIntProd using 1
    funext p
    by_cases hp : p.2 ∈ ball x p.1
    · change G p.1 p.2 = _
      rw [indicator_of_mem (show p ∈ S from hp)]
      simp [G, hp]
    · change G p.1 p.2 = _
      rw [indicator_of_notMem (show p ∉ S from hp)]
      simp [G, hp]
  have hswap := integral_integral_swap hG
  change (∫ r in T, ∫ z in B, G r z) = (∫ z in B, ∫ r in T, G r z) at hswap
  have hinner (z : BallKernelSpace) :
      (∫ r in T, G r z) = quarticBallKernel ℓ (z - x) * f z := by
    rw [quarticBallKernel_eq_integral_layers hℓ x z, ← integral_mul_const]
    apply integral_congr_ae
    filter_upwards with r
    by_cases hz : z ∈ ball x r
    · simp [G, indicator_of_mem hz]
    · simp [G, indicator_of_notMem hz]
  have houter (r : ℝ) (hr : r ∈ Ioo 0 ℓ) :
      (∫ z in B, G r z) =
        quarticBallKernelLayerWeight ℓ r *
          ((volume : Measure BallKernelSpace).real (ball x r) * f x) := by
    have hb : ball x r ⊆ B := ball_subset_ball hr.2.le
    rw [show G r = (ball x r).indicator (fun z => quarticBallKernelLayerWeight ℓ r * f z) from rfl,
      integral_indicator measurableSet_ball, Measure.restrict_restrict measurableSet_ball,
      inter_eq_left.mpr hb, integral_const_mul, hmean r hr]
  have hIntProdOne : Integrable (Function.uncurry fun (r : ℝ) (z : BallKernelSpace) =>
      (ball x r).indicator (fun _ => quarticBallKernelLayerWeight ℓ r) z)
      ((volume.restrict T).prod ((volume : Measure BallKernelSpace).restrict B)) := by
    change Integrable (S.indicator (fun p : ℝ × BallKernelSpace =>
      quarticBallKernelLayerWeight ℓ p.1)) _
    apply Integrable.indicator _ hS
    have hOne : IntegrableOn (fun _ : BallKernelSpace => (1 : ℝ)) B :=
      integrableOn_const measure_ball_lt_top.ne
    simpa only [mul_one] using hwInt.mul_prod hOne
  have hswapOne := integral_integral_swap hIntProdOne
  change (∫ r in T, ∫ z in B, (ball x r).indicator (fun _ => quarticBallKernelLayerWeight ℓ r) z) =
    (∫ z in B, ∫ r in T, (ball x r).indicator (fun _ => quarticBallKernelLayerWeight ℓ r) z)
    at hswapOne
  have houterOne (r : ℝ) (hr : r ∈ Ioo 0 ℓ) :
      (∫ z in B, (ball x r).indicator (fun _ => quarticBallKernelLayerWeight ℓ r) z) =
        quarticBallKernelLayerWeight ℓ r * (volume : Measure BallKernelSpace).real (ball x r) := by
    have hb : ball x r ⊆ B := ball_subset_ball hr.2.le
    rw [integral_indicator measurableSet_ball, Measure.restrict_restrict measurableSet_ball,
      inter_eq_left.mpr hb, setIntegral_const, smul_eq_mul, mul_comm]
  have hae : ∀ᵐ r ∂(volume.restrict T), r ∈ Ioo (0 : ℝ) ℓ := by
    rw [show volume.restrict T = volume.restrict (Ioo (0 : ℝ) ℓ) from
      Measure.restrict_congr_set Ioo_ae_eq_Ioc.symm]
    exact ae_restrict_mem measurableSet_Ioo
  have hrestrict (g : BallKernelSpace → ℝ) :
      (∫ z in B, quarticBallKernel ℓ (z - x) * g z) =
        ∫ z, quarticBallKernel ℓ (z - x) * g z := by
    rw [← integral_indicator measurableSet_ball]
    apply integral_congr_ae
    filter_upwards with z
    by_cases hz : z ∈ B
    · rw [indicator_of_mem hz]
    · rw [indicator_of_notMem hz, houtside z hz, zero_mul]
  have hmass : (∫ z in B, quarticBallKernel ℓ (z - x)) = 1 := by
    simpa only [mul_one] using
      (hrestrict (fun _ => 1)).trans (by
        simp only [mul_one, sub_eq_add_neg]
        rw [integral_add_right_eq_self]
        exact quarticBallKernel_mass hℓ)
  calc
    (∫ z, quarticBallKernel ℓ (z - x) * f z) =
        ∫ z in B, quarticBallKernel ℓ (z - x) * f z := (hrestrict f).symm
    _ = ∫ r in T, ∫ z in B, G r z := by simp_rw [← hinner]; exact hswap.symm
    _ = ∫ r in T, (∫ z in B, (ball x r).indicator
          (fun _ => quarticBallKernelLayerWeight ℓ r) z) * f x := by
      apply integral_congr_ae
      filter_upwards [hae] with r hr
      rw [houter r hr, houterOne r hr, mul_assoc]
    _ = f x := by
      rw [integral_mul_const, hswapOne]
      rw [show (∫ z in B, ∫ r in T, (ball x r).indicator
        (fun _ => quarticBallKernelLayerWeight ℓ r) z) = 1 from
          (integral_congr_ae (.of_forall (fun z => (quarticBallKernel_eq_integral_layers hℓ x z).symm))).trans hmass,
        one_mul]

/-- The volume means on all strictly smaller concentric balls imply the quartic mean.
The scalar can be given only as a continuous function on the closed test ball. -/
theorem quarticBallKernel_mean_of_volume_mean {ℓ : ℝ} (hℓ : 0 < ℓ)
    (x : BallKernelSpace) {f : BallKernelSpace → ℝ}
    (hf : ContinuousOn f (closedBall x ℓ))
    (hmean : ∀ r ∈ Ioo (0 : ℝ) ℓ,
      (∫ z in ball x r, f z) = (volume : Measure BallKernelSpace).real (ball x r) * f x) :
    Integrable (fun z => quarticBallKernel ℓ (z - x) * f z) ∧
      (∫ z, quarticBallKernel ℓ (z - x) * f z) = f x :=  quarticBallKernel_mean_of_integrable_volume_mean hℓ x
    ((hf.integrableOn_compact (isCompact_closedBall x ℓ)).mono_set ball_subset_closedBall) hmean

private def radialCap (x : BallKernelSpace) (r : ℝ) (z : BallKernelSpace) : ℝ :=
  max (r ^ 2 - ‖z - x‖ ^ 2) 0

private theorem radialCap_zero {x : BallKernelSpace} {r : ℝ} (hr : 0 < r)
    {z : BallKernelSpace} (hz : z ∉ ball x r) : radialCap x r z = 0 := by
  rw [mem_ball, dist_eq_norm, not_lt] at hz
  exact max_eq_right (sub_nonpos.mpr (pow_le_pow_left₀ hr.le hz 2))

private theorem radialCap_lineDeriv {x : BallKernelSpace} {r : ℝ}
    {z : BallKernelSpace} (hz : z ∈ ball x r) (v : BallKernelSpace) :
    lineDeriv ℝ (radialCap x r) z (-v) = 2 * ⟪z - x, v⟫ := by
  have hloc : radialCap x r =ᶠ[𝓝 z] fun y => r ^ 2 - ‖y - x‖ ^ 2 := by
    filter_upwards [isOpen_ball.mem_nhds hz] with y hy
    rw [mem_ball, dist_eq_norm] at hy
    exact max_eq_left (sub_nonneg.mpr (pow_le_pow_left₀ (norm_nonneg _) hy.le 2))
  rw [hloc.lineDeriv_eq]
  have hd := (((hasStrictFDerivAt_norm_sq (z - x)).hasFDerivAt.comp z
    ((hasFDerivAt_id z).sub_const x)).const_sub (r ^ 2))
  have hline := (hd.hasLineDerivAt (-v)).lineDeriv
  simpa only [Function.comp_apply, id_eq, ContinuousLinearMap.comp_apply, ContinuousLinearMap.id_apply,
    neg_apply, smul_apply, add_apply, map_neg, two_nsmul, two_mul, neg_add_rev, neg_neg,
    innerSL_apply_apply] using hline

/-- Integrating the radial derivative on an interior ball yields zero by
the Euclidean divergence theorem in its compact Lipschitz test form. -/
private theorem harmonic_radialFlux_zero {x : BallKernelSpace} {ℓ r : ℝ}
    {f : BallKernelSpace → ℝ} (hf : InnerProductSpace.HarmonicOnNhd f (ball x ℓ))
    (hr : 0 < r) (hrℓ : r < ℓ) :
    (∫ z in ball x r, fderiv ℝ f z (z - x)) = 0 := by
  classical
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  let φ := radialCap x r
  have hφc : HasCompactSupport φ := by
    apply HasCompactSupport.intro (isCompact_closedBall x r)
    intro z hz
    exact radialCap_zero hr (fun h => hz (ball_subset_closedBall h))
  have hφlip : LocallyLipschitz φ := by
    apply LocallyLipschitz.max_const
    have hsub : ContDiff ℝ 1 (fun z : BallKernelSpace => z - x) := by fun_prop
    have h : ContDiff ℝ 1 (fun z : BallKernelSpace => r ^ 2 - ‖z - x‖ ^ 2) :=
      contDiff_const.sub (ContDiff.norm_sq ℝ hsub)
    exact h.locallyLipschitz
  obtain ⟨C, hC⟩ := (locallyLipschitzOn_univ.mpr hφlip).exists_lipschitzWith_of_hasCompactSupport
    isOpen_univ hφc (subset_univ _)
  have hsub : closedBall x r ⊆ ball x ℓ := closedBall_subset_ball hrℓ
  have hdf : ContDiffOn ℝ 1 (fderiv ℝ f) (ball x ℓ) :=
    (contDiffOn_succ_iff_fderiv_of_isOpen (n := 1) isOpen_ball).mp hf.contDiffOn |>.2.2
  have hc (i : Fin 4) :
      ContDiffOn ℝ 1 (fun z => fderiv ℝ f z (b i)) (ball x ℓ) :=
    hdf.clm_apply contDiffOn_const
  have hcompare (i : Fin 4) :
      (∫ z in ball x r, fderiv ℝ (fderiv ℝ f) z (b i) (b i) * φ z) =
        ∫ z in ball x r, 2 * ⟪z - x, b i⟫ * fderiv ℝ f z (b i) := by
    let q : BallKernelSpace → ℝ := fun z => fderiv ℝ f z (b i)
    obtain ⟨D, hD⟩ := ((hc i).mono hsub).exists_lipschitzOnWith one_ne_zero
      (convex_closedBall x r) (isCompact_closedBall x r)
    obtain ⟨g, hg, hqg⟩ := hD.extend_real
    have hibp := hg.integral_lineDeriv_mul_eq (μ := (volume : Measure BallKernelSpace)) hC hφc (b i)
    have hae : ∀ᵐ z ∂(volume : Measure BallKernelSpace), z ∉ sphere x r :=
      measure_eq_zero_iff_ae_notMem.mp (Measure.addHaar_sphere volume x r)
    have hleft : (∫ z, lineDeriv ℝ g z (b i) * φ z) =
        ∫ z in ball x r, fderiv ℝ (fderiv ℝ f) z (b i) (b i) * φ z := by
      rw [← integral_indicator measurableSet_ball]
      apply integral_congr_ae
      filter_upwards with z
      by_cases hz : z ∈ ball x r
      · rw [indicator_of_mem hz]
        have hqge : q =ᶠ[𝓝 z] g := by
          filter_upwards [isOpen_ball.mem_nhds hz] with y hy
          exact hqg (ball_subset_closedBall hy)
        have hdz := ((hdf z (hsub (ball_subset_closedBall hz))).contDiffAt
          (isOpen_ball.mem_nhds (hsub (ball_subset_closedBall hz)))).differentiableAt one_ne_zero
        rw [← hqge.lineDeriv_eq, (hdz.clm_apply (differentiableAt_const (b i))).lineDeriv_eq_fderiv,
          fderiv_clm_apply hdz (differentiableAt_const (b i))]
        simp
      · rw [indicator_of_notMem hz, show φ z = 0 from radialCap_zero hr hz, mul_zero]
    have hright : (∫ z, lineDeriv ℝ φ z (-b i) * g z) =
        ∫ z in ball x r, 2 * ⟪z - x, b i⟫ * q z := by
      rw [← integral_indicator measurableSet_ball]
      apply integral_congr_ae
      filter_upwards [hae] with z hzs
      by_cases hz : z ∈ ball x r
      · rw [indicator_of_mem hz, ← hqg (ball_subset_closedBall hz), radialCap_lineDeriv hz]
      · rw [indicator_of_notMem hz]
        have hzc : z ∉ closedBall x r := by
          rw [mem_ball] at hz
          rw [mem_sphere] at hzs
          rw [mem_closedBall]
          exact fun h => hzs (le_antisymm h (not_lt.mp hz))
        have hz0 : φ =ᶠ[𝓝 z] (fun _ => (0 : ℝ)) := by
          filter_upwards [isClosed_closedBall.isOpen_compl.mem_nhds hzc] with y hy
          exact radialCap_zero hr (fun h => hy (ball_subset_closedBall h))
        rw [hz0.lineDeriv_eq]
        have hz' := ((hasFDerivAt_const (𝕜 := ℝ) (0 : ℝ) z).hasLineDerivAt (-b i)).lineDeriv
        simpa using congrArg (fun a : ℝ => a * g z) hz'
    rw [← hleft, hibp, hright]
  have hi {g : BallKernelSpace → ℝ} (hg : ContinuousOn g (ball x ℓ)) :
      IntegrableOn g (ball x r) := by
    exact ((hg.mono hsub).integrableOn_compact (isCompact_closedBall x r)).mono_set ball_subset_closedBall
  have hdiff : ContinuousOn (fderiv ℝ (fderiv ℝ f)) (ball x ℓ) :=
    hdf.continuousOn_fderiv_of_isOpen isOpen_ball le_rfl
  have hL (i : Fin 4) : IntegrableOn
      (fun z => fderiv ℝ (fderiv ℝ f) z (b i) (b i) * φ z) (ball x r) :=
    hi (((hdiff.clm_apply continuousOn_const).clm_apply continuousOn_const).mul hC.continuous.continuousOn)
  have hR (i : Fin 4) : IntegrableOn
      (fun z => 2 * ⟪z - x, b i⟫ * fderiv ℝ f z (b i)) (ball x r) :=
    hi ((show Continuous (fun z : BallKernelSpace => 2 * ⟪z - x, b i⟫) by fun_prop).continuousOn.mul
      (hc i).continuousOn)
  have hsumL :
      (∫ z in ball x r, ∑ i, fderiv ℝ (fderiv ℝ f) z (b i) (b i) * φ z) = 0 := by
    apply (setIntegral_congr_fun measurableSet_ball (g := fun _ => 0) ?_).trans
      (integral_zero BallKernelSpace ℝ)
    intro z hz
    have hzero := (hf z (hsub (ball_subset_closedBall hz))).2.eq_of_nhds
    rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis f b] at hzero
    change (∑ i, iteratedFDeriv ℝ 2 f z ![b i, b i]) = 0 at hzero
    simp only [iteratedFDeriv_two_apply, Matrix.cons_val_zero, Matrix.cons_val_one] at hzero
    change (∑ i, fderiv ℝ (fderiv ℝ f) z (b i) (b i) * φ z) = 0
    rw [← Finset.sum_mul, hzero, zero_mul]
  have hsumR (z : BallKernelSpace) :
      (∑ i, 2 * ⟪z - x, b i⟫ * fderiv ℝ f z (b i)) = 2 * fderiv ℝ f z (z - x) := by
    conv_rhs => rw [← b.sum_repr' (z - x)]
    simp only [map_sum, map_smul, smul_eq_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [real_inner_comm]; ring
  rw [integral_finsetSum _ (fun i _ => hL i)] at hsumL
  simp_rw [hcompare] at hsumL
  rw [← integral_finsetSum _ (fun i _ => hR i)] at hsumL
  simp_rw [hsumR, integral_const_mul] at hsumL
  exact (mul_eq_zero.mp hsumL).resolve_left (by norm_num)

private theorem integral_unitBall_rescale (x : BallKernelSpace) {r : ℝ} (hr : 0 < r)
    (g : BallKernelSpace → ℝ) :
    (∫ u in ball (0 : BallKernelSpace) 1, g (x + r • u)) =
      (r ^ 4)⁻¹ * ∫ z in ball x r, g z := by
  rw [← integral_indicator measurableSet_ball, ← integral_indicator measurableSet_ball]
  let G : BallKernelSpace → ℝ := (ball x r).indicator g
  have heq (u : BallKernelSpace) :
      (ball (0 : BallKernelSpace) 1).indicator (fun y => g (x + r • y)) u = G (x + r • u) := by
    have hm : u ∈ ball (0 : BallKernelSpace) 1 ↔ x + r • u ∈ ball x r := by
      simp only [mem_ball, dist_eq_norm, sub_zero, add_sub_cancel_left,
        norm_smul, Real.norm_eq_abs, abs_of_pos hr]
      exact ⟨fun h => by simpa using mul_lt_mul_of_pos_left h hr,
        fun h => lt_of_mul_lt_mul_left (by simpa using h) hr.le⟩
    by_cases hu : u ∈ ball (0 : BallKernelSpace) 1
    · rw [indicator_of_mem hu]
      exact (indicator_of_mem (hm.mp hu) _).symm
    · rw [indicator_of_notMem hu]
      exact (indicator_of_notMem (mt hm.mpr hu) _).symm
  simp_rw [heq]
  rw [Measure.integral_comp_smul_of_nonneg (volume : Measure BallKernelSpace)
    (fun z => G (x + z)) r (hR := hr.le)]
  simp only [BallKernelSpace, finrank_euclideanSpace, Fintype.card_fin, smul_eq_mul]
  rw [integral_add_left_eq_self]

private theorem hasDerivAt_integral_dilatedUnitBall {x : BallKernelSpace} {ℓ t : ℝ}
    {f : BallKernelSpace → ℝ} (hf : ContDiffOn ℝ 1 f (ball x ℓ)) (ht : |t| < ℓ) :
    HasDerivAt (fun r : ℝ => ∫ u in ball (0 : BallKernelSpace) 1, f (x + r • u))
      (∫ u in ball (0 : BallKernelSpace) 1, fderiv ℝ f (x + t • u) u) t := by
  let K := closedBall (0 : BallKernelSpace) 1
  let B := ball (0 : BallKernelSpace) 1
  let R := (|t| + ℓ) / 2
  have hR : |t| < R := by dsimp [R]; linarith
  have hRℓ : R < ℓ := by dsimp [R]; linarith
  have hxR : closedBall x R ⊆ ball x ℓ := closedBall_subset_ball hRℓ
  have hmaps {r : ℝ} (hr : r ∈ Ioo (-R) R) (u : BallKernelSpace) (hu : u ∈ K) :
      x + r • u ∈ closedBall x R := by
    simp only [K, mem_closedBall, dist_zero_right] at hu
    simp only [mem_closedBall, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
    exact (mul_le_of_le_one_right (abs_nonneg _) hu).trans (abs_lt.mpr hr).le
  have htS : t ∈ Ioo (-R) R := abs_lt.mp hR
  have hS : Ioo (-R) R ∈ 𝓝 t := isOpen_Ioo.mem_nhds htS
  have hdiff := hf.continuousOn_fderiv_of_isOpen isOpen_ball le_rfl
  obtain ⟨C, hC⟩ := (isCompact_closedBall x R).exists_bound_of_continuousOn (hdiff.mono hxR)
  have hcomp (r : ℝ) : ContinuousOn (fun u : BallKernelSpace => x + r • u) K := by
    exact (show Continuous (fun u : BallKernelSpace => x + r • u) by fun_prop).continuousOn
  have hc (r : ℝ) (hr : r ∈ Ioo (-R) R) :
      ContinuousOn (fun u : BallKernelSpace => f (x + r • u)) K :=
    hf.continuousOn.comp (hcomp r) (fun u hu => hxR (hmaps hr u hu))
  have hm : (volume : Measure BallKernelSpace).restrict B ≤ volume.restrict K :=
    Measure.restrict_mono ball_subset_closedBall le_rfl
  have hmeas (r : ℝ) (hr : r ∈ Ioo (-R) R) :
      AEStronglyMeasurable (fun u : BallKernelSpace => f (x + r • u)) (volume.restrict B) :=
    ((hc r hr).aestronglyMeasurable_of_isCompact
      (isCompact_closedBall (0 : BallKernelSpace) 1) measurableSet_closedBall).mono_measure hm
  have hint : IntegrableOn (fun u : BallKernelSpace => f (x + t • u)) B :=
    ((hc t htS).integrableOn_compact
      (isCompact_closedBall (0 : BallKernelSpace) 1)).mono_set ball_subset_closedBall
  have hdc : ContinuousOn (fun u : BallKernelSpace => fderiv ℝ f (x + t • u) u) K :=
    (hdiff.comp (hcomp t) (fun u hu => hxR (hmaps htS u hu))).clm_apply continuousOn_id
  have hdm : AEStronglyMeasurable
      (fun u : BallKernelSpace => fderiv ℝ f (x + t • u) u) (volume.restrict B) :=
    (hdc.aestronglyMeasurable_of_isCompact
      (isCompact_closedBall (0 : BallKernelSpace) 1) measurableSet_closedBall).mono_measure hm
  have hbound : ∀ᵐ u ∂(volume.restrict B), ∀ r ∈ Ioo (-R) R,
      ‖fderiv ℝ f (x + r • u) u‖ ≤ C := by
    filter_upwards [ae_restrict_mem (μ := (volume : Measure BallKernelSpace)) measurableSet_ball]
      with u hu
    intro r hr
    have huK : u ∈ K := ball_subset_closedBall hu
    have hu1 : ‖u‖ ≤ 1 := by simpa [K] using huK
    exact ((fderiv ℝ f (x + r • u)).le_opNorm u).trans
      ((mul_le_of_le_one_right (norm_nonneg _) hu1).trans (hC _ (hmaps hr u huK)))
  have hder : ∀ᵐ u ∂(volume.restrict B), ∀ r ∈ Ioo (-R) R,
      HasDerivAt (fun s : ℝ => f (x + s • u)) (fderiv ℝ f (x + r • u) u) r := by
    filter_upwards [ae_restrict_mem (μ := (volume : Measure BallKernelSpace)) measurableSet_ball]
      with u hu
    intro r hr
    have hp := hxR (hmaps hr u (ball_subset_closedBall hu))
    have hh := ((hf _ hp).contDiffAt (isOpen_ball.mem_nhds hp)).differentiableAt one_ne_zero
    have hru : HasDerivAt (fun s : ℝ => x + s • u) u r := by
      simpa only [one_smul] using (((hasDerivAt_id' r).smul_const u).const_add x)
    exact hh.hasFDerivAt.comp_hasDerivAt r hru
  have hfin : IsFiniteMeasure (volume.restrict B) := ⟨by
    rw [Measure.restrict_apply_univ]
    exact measure_ball_lt_top⟩
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le hS (mem_of_superset hS (fun r hr => hmeas r hr))
    hint hdm hbound (integrable_const C) hder).2

/-- The Euclidean volume mean of a harmonic scalar holds on each positive
radius strictly smaller than the given radius of harmonicity. -/
theorem harmonicBall_volume_mean {x : BallKernelSpace} {ℓ r : ℝ}
    {f : BallKernelSpace → ℝ} (hf : InnerProductSpace.HarmonicOnNhd f (ball x ℓ))
    (hr : r ∈ Ioo (0 : ℝ) ℓ) :
    (∫ z in ball x r, f z) = (volume : Measure BallKernelSpace).real (ball x r) * f x := by
  let A := fun t : ℝ => ∫ u in ball (0 : BallKernelSpace) 1, f (x + t • u)
  have hA (t : ℝ) (ht : t ∈ Icc 0 r) :
      HasDerivAt A (∫ u in ball (0 : BallKernelSpace) 1, fderiv ℝ f (x + t • u) u) t :=
    hasDerivAt_integral_dilatedUnitBall (hf.contDiffOn.of_le (by norm_num))
      (by rw [abs_of_nonneg ht.1]; exact ht.2.trans_lt hr.2)
  have hzero (t : ℝ) (ht : t ∈ Ioo 0 r) :
      (∫ u in ball (0 : BallKernelSpace) 1, fderiv ℝ f (x + t • u) u) = 0 := by
    have hflux := harmonic_radialFlux_zero hf ht.1 (ht.2.trans hr.2)
    have hscale := integral_unitBall_rescale x ht.1
      (fun z => fderiv ℝ f z (z - x))
    simp only [add_sub_cancel_left, map_smul, smul_eq_mul, hflux, mul_zero] at hscale
    rw [integral_const_mul] at hscale
    exact (mul_eq_zero.mp hscale).resolve_left ht.1.ne'
  obtain ⟨t, ht, heq⟩ := exists_hasDerivAt_eq_slope A (fun _ => 0) hr.1
      (fun t ht => (hA t ht).continuousAt.continuousWithinAt)
      (fun t ht => by simpa only [hzero t ht] using hA t ⟨ht.1.le, ht.2.le⟩)
  have hAr : A r = A 0 := sub_eq_zero.mp ((div_eq_zero_iff.mp heq.symm).resolve_right
    (sub_ne_zero.mpr (ne_of_gt hr.1)))
  have hmean := integral_unitBall_rescale x hr.1 f
  have hmass := integral_unitBall_rescale x hr.1 (fun _ => (1 : ℝ))
  change _ = (r ^ 4)⁻¹ * _ at hmass
  simp only [setIntegral_const, smul_eq_mul, mul_one] at hmass
  change A r = _ at hmean
  rw [hAr] at hmean
  simp only [A, zero_smul, add_zero, setIntegral_const, smul_eq_mul, hmass, mul_assoc] at hmean
  exact (mul_left_cancel₀ (inv_ne_zero (pow_ne_zero 4 hr.1.ne')) hmean).symm

/-- A real scalar harmonic inside the chart ball and continuous on its
closure has exactly its center value as quartic kernel mean. -/
theorem quarticBallKernel_harmonic_mean {x : BallKernelSpace} {ℓ : ℝ} (hℓ : 0 < ℓ)
    {f : BallKernelSpace → ℝ} (hf : InnerProductSpace.HarmonicOnNhd f (ball x ℓ))
    (hc : ContinuousOn f (closedBall x ℓ)) :
    Integrable (fun z => quarticBallKernel ℓ (z - x) * f z) ∧
      (∫ z, quarticBallKernel ℓ (z - x) * f z) = f x :=
  quarticBallKernel_mean_of_volume_mean hℓ x hc (fun _ hr => harmonicBall_volume_mean hf hr)

end SmoothPoincare.MasterTwo
