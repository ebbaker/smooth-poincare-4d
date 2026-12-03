import SmoothPoincare.QAF.TameMovingWallMass
import SmoothPoincare.QAF.TameWallConvolution

/-! # Uniform small inner convolution loss for normalized wall tests

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E06, checkout `ff9fd00f48dc`. Effective serving settings are unavailable.
The input is TAM E30's two-scale inner-loss estimate (SHA-256 prefix
`2fe117db7c5a`). All losses use the spatial marginal of the actual test.
-/

noncomputable section

open Filter MeasureTheory Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff RealInnerProductSpace Topology

namespace SmoothPoincare.QAF

local notation "E" => PoleModel

/-- The two scalar losses integrated on the actual held test ball. The
inner integrals cover the whole support of the translated kernel. -/
def TameWallTest.innerConvolutionLoss {g : TameWallGeometry} (T : TameWallTest g)
    (τ B : E → ℝ) (δ ε : ℝ) : ℝ :=
  let S := closedBall (0 : E) δ
  let U := closedBall (0 : E) (δ + ε)
  let k := tameWallConvolutionKernel ε
  ε ^ 2 * (∫ x in S, ∫ y in U, k (x - y) * τ y ∂volume ∂T.spatialMarginal) +
    ε * (∫ x in S, ∫ y in U, k (x - y) * B y ∂volume ∂T.spatialMarginal)

theorem TameWallTest.innerConvolutionLoss_nonneg {g : TameWallGeometry} (T : TameWallTest g)
    {τ B : E → ℝ} {δ ε : ℝ} (hε : 0 ≤ ε)
    (hτn : ∀ y ∈ closedBall (0 : E) (δ + ε), 0 ≤ τ y)
    (hBn : ∀ y ∈ closedBall (0 : E) (δ + ε), 0 ≤ B y) :
    0 ≤ T.innerConvolutionLoss τ B δ ε := by
  unfold TameWallTest.innerConvolutionLoss
  refine add_nonneg (mul_nonneg (sq_nonneg _) (integral_nonneg fun x => ?_))
    (mul_nonneg hε (integral_nonneg fun x => ?_))
  · exact setIntegral_nonneg measurableSet_closedBall (fun y hy =>
      mul_nonneg (tameWallConvolutionKernel_nonneg _ _) (hτn y hy))
  · exact setIntegral_nonneg measurableSet_closedBall (fun y hy =>
      mul_nonneg (tameWallConvolutionKernel_nonneg _ _) (hBn y hy))

/-- The coefficient-only upper bound on the inner loss, evaluated on the
closed ball of twice the inner radius. -/
def tameWallInnerLossMajorant (C : ℝ) (τ B : E → ℝ) (δ : ℝ) : ℝ :=
  let S := closedBall (0 : E) (2 * δ)
  tameWallConvolutionKernelConstant * C * (∫ y in S, τ y) +
    Real.sqrt tameWallConvolutionKernelConstant * C * δ *
      Real.sqrt (∫ y in S, B y ^ 2)

private theorem tendsto_integral_closedBall_twice_zero {R : ℝ} (hR : 0 < R)
    {f : E → ℝ} (hf : IntegrableOn f (ball (0 : E) R) volume) :
    Tendsto (fun δ : ℝ => ∫ y in closedBall (0 : E) (2 * δ), f y)
      (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  let ν : Measure E := volume.restrict (ball (0 : E) R)
  let s (δ : ℝ) := closedBall (0 : E) (2 * δ)
  let u (δ : ℝ) := (s δ).indicator f
  have hlim : Tendsto (fun δ => ∫ y, u δ y ∂ν) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    suffices h :
        Tendsto (fun δ => ∫ y, u δ y ∂ν) (𝓝[>] (0 : ℝ))
          (𝓝 (∫ _ : E, (0 : ℝ) ∂ν)) by simpa using h
    refine tendsto_integral_filter_of_dominated_convergence (fun x => ‖f x‖)
      (Eventually.of_forall fun δ => hf.aestronglyMeasurable.indicator measurableSet_closedBall)
      ?_ hf.norm ?_
    · filter_upwards with δ
      filter_upwards with x
      by_cases hx : x ∈ s δ
      · simp [u, hx]
      · simp [u, hx]
    · have hn : ∀ᵐ x : E ∂volume, x ∉ ({0} : Set E) :=
        measure_eq_zero_iff_ae_notMem.mp (measure_singleton (0 : E))
      filter_upwards [ae_restrict_of_ae hn] with x hx
      have hpos : 0 < ‖x‖ := norm_pos_iff.mpr (by simpa using hx)
      have heq : (fun δ => u δ x) =ᶠ[𝓝[>] (0 : ℝ)] fun _ => (0 : ℝ) := by
        have hsmall : ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ < ‖x‖ / 2 :=
          nhdsWithin_le_nhds (Iio_mem_nhds (half_pos hpos))
        filter_upwards [hsmall] with δ hδ
        have hout : x ∉ s δ := fun hm => by
          have hnδ := mem_closedBall_zero_iff.mp hm
          linarith
        simp [u, hout]
      exact tendsto_const_nhds.congr' heq.symm
  refine hlim.congr' ?_
  have hsmall : ∀ᶠ δ in 𝓝[>] (0 : ℝ), δ < R / 2 :=
    nhdsWithin_le_nhds (Iio_mem_nhds (half_pos hR))
  filter_upwards [hsmall] with δ hδ
  change (∫ y, (s δ).indicator f y ∂ν) = ∫ y in s δ, f y
  rw [integral_indicator measurableSet_closedBall]
  unfold ν
  have hsub : s δ ⊆ ball (0 : E) R := closedBall_subset_ball (by linarith)
  rw [show (volume.restrict (ball (0 : E) R)).restrict (s δ) = volume.restrict (s δ) by
    rw [Measure.restrict_restrict measurableSet_closedBall, inter_eq_left.mpr hsub]]

/-- A single physical radius and a single coefficient-only majorant control
the test action for every normalized test and every allowed kernel scale. -/
theorem TameWallGeometry.exists_uniform_innerConvolutionLoss_bound (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u, v] = ⟪j.I u, v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    {τ B : E → ℝ} (hτ : IntegrableOn τ (ball (0 : E) g.radius) volume)
    (hτn : ∀ y ∈ ball (0 : E) g.radius, 0 ≤ τ y)
    (hB : MemLp B 2 (volume.restrict (ball (0 : E) g.radius)))
    (hBn : ∀ y ∈ ball (0 : E) g.radius, 0 ≤ B y) :
    ∃ d C : ℝ, 0 < d ∧ 0 ≤ C ∧
      ∀ δ : ℝ, 0 < δ → δ ≤ d → ∀ (T : TameWallTest g) (ε : ℝ),
        0 < ε → ε ≤ δ → T.innerConvolutionLoss τ B δ ε ≤ tameWallInnerLossMajorant C τ B δ := by
  let r := g.radius / 2
  have hr : 0 < r := half_pos g.radius_pos
  have hrR : r < g.radius := half_lt_self g.radius_pos
  obtain ⟨k, C, hk, hC, hmass⟩ := g.exists_uniform_movingCentre_mass j href hJ hr.le hrR
  let d := min k (g.radius / 4)
  have hd : 0 < d := lt_min hk (div_pos g.radius_pos (by norm_num))
  refine ⟨d, C, hd, hC, fun δ hδ hδd T ε hε hεδ => ?_⟩
  have hδk : δ ≤ k := hδd.trans (min_le_left _ _)
  have hδR : δ ≤ g.radius / 4 := hδd.trans (min_le_right _ _)
  let S := closedBall (0 : E) (δ + ε)
  let U := closedBall (0 : E) (2 * δ)
  have hSr : S ⊆ closedBall (0 : E) r := closedBall_subset_closedBall (by dsimp [r]; linarith)
  have hSU : S ⊆ U := closedBall_subset_closedBall (by linarith)
  have hUR : U ⊆ ball (0 : E) g.radius :=
    closedBall_subset_ball (by linarith [g.radius_pos])
  have hSR : S ⊆ ball (0 : E) g.radius := hSU.trans hUR
  have hball (y : E) (hy : y ∈ S) :
      T.spatialMarginal.real (closedBall y ε) ≤ C * ε ^ 2 :=
    hmass T y (hSr hy) ε hε (hεδ.trans hδk)
  have hcenter : T.spatialMarginal.real (closedBall (0 : E) δ) ≤ C * δ ^ 2 :=
    hmass T 0 (mem_closedBall_self hr.le) δ hδ hδk
  have hτS : IntegrableOn τ S volume := hτ.mono_set hSR
  have hBS : MemLp B 2 (volume.restrict S) := hB.mono_measure (Measure.restrict_mono hSR le_rfl)
  have hbound := integral_tameWallConvolution_loss_le
    T.spatialMarginal hδ.le hε hC hball hcenter hτS (fun y hy => hτn y (hSR hy))
    hBS (fun y hy => hBn y (hSR hy))
  have hτmono : (∫ y in S, τ y) ≤ ∫ y in U, τ y :=
    setIntegral_mono_set (hτ.mono_set hUR)
      ((ae_restrict_mem (μ := volume) measurableSet_closedBall).mono fun _ hy => hτn _ (hUR hy))
      (ae_of_all _ hSU)
  have hBsq : IntegrableOn (fun y => B y ^ 2) (ball (0 : E) g.radius) volume :=
    (memLp_two_iff_integrable_sq hB.aestronglyMeasurable).mp hB
  have hBmono : (∫ y in S, B y ^ 2) ≤ ∫ y in U, B y ^ 2 :=
    setIntegral_mono_set (show IntegrableOn (fun y => B y ^ 2) U volume from hBsq.mono_set hUR)
      (ae_of_all _ fun _ => sq_nonneg _) (ae_of_all _ hSU)
  have hK := tameWallConvolutionKernelConstant_pos.le
  apply hbound.trans
  unfold tameWallInnerLossMajorant
  exact add_le_add (mul_le_mul_of_nonneg_left hτmono (mul_nonneg hK hC))
    (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hBmono)
      (mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) hC) hδ.le))

/-- The same majorant tends to zero as the inner radius decreases. Only
absolute continuity against physical volume near the centre is used. -/
theorem tendsto_tameWallInnerLossMajorant_zero {R : ℝ} (hR : 0 < R)
    (C : ℝ) {τ B : E → ℝ} (hτ : IntegrableOn τ (ball (0 : E) R) volume)
    (hB : MemLp B 2 (volume.restrict (ball (0 : E) R))) :
    Tendsto (tameWallInnerLossMajorant C τ B) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  have hτ0 := tendsto_integral_closedBall_twice_zero hR hτ
  have hBsq := (memLp_two_iff_integrable_sq hB.aestronglyMeasurable).mp hB
  have hB0 := tendsto_integral_closedBall_twice_zero hR hBsq
  have hsqrt := (Real.continuous_sqrt.continuousAt (x := 0)).tendsto.comp hB0
  have hδ : Tendsto (fun δ : ℝ => δ) (𝓝[>] (0 : ℝ)) (𝓝 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  unfold tameWallInnerLossMajorant
  simpa [Function.comp_def] using
    ((tendsto_const_nhds (x := tameWallConvolutionKernelConstant * C)).mul hτ0).add
      (((tendsto_const_nhds (x := Real.sqrt tameWallConvolutionKernelConstant * C)).mul hδ).mul hsqrt)

/-- Given any positive tolerance, every test and every smaller kernel scale
have inner loss below it on sufficiently small common closed balls. -/
theorem TameWallGeometry.innerConvolutionLoss_eventually_small (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u, v] = ⟪j.I u, v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    {τ B : E → ℝ} (hτ : IntegrableOn τ (ball (0 : E) g.radius) volume)
    (hτn : ∀ y ∈ ball (0 : E) g.radius, 0 ≤ τ y)
    (hB : MemLp B 2 (volume.restrict (ball (0 : E) g.radius)))
    (hBn : ∀ y ∈ ball (0 : E) g.radius, 0 ≤ B y) :
    ∀ η > 0, ∃ d > 0, ∀ δ : ℝ, 0 < δ → δ ≤ d →
      ∀ (T : TameWallTest g) (ε : ℝ), 0 < ε → ε ≤ δ → T.innerConvolutionLoss τ B δ ε < η := by
  obtain ⟨d, C, hd, _, hbound⟩ :=
    g.exists_uniform_innerConvolutionLoss_bound j href hJ hτ hτn hB hBn
  intro η hη
  have ht := (tendsto_order.1 (tendsto_tameWallInnerLossMajorant_zero g.radius_pos C hτ hB)).2 η hη
  obtain ⟨s, hs, hles⟩ := (nhdsGT_basis_Ioc (0 : ℝ)).mem_iff.mp ht
  refine ⟨min d s, lt_min hd hs, fun δ hδ hδle T ε hε hεδ => ?_⟩
  exact (hbound δ hδ (hδle.trans (min_le_left _ _)) T ε hε hεδ).trans_lt
    (hles ⟨hδ, hδle.trans (min_le_right _ _)⟩)

end SmoothPoincare.QAF
