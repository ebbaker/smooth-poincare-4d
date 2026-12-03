import SmoothPoincare.QAF.TameWallPlaneConvolution
import SmoothPoincare.QAF.TameWallConvolutionUniform

/-! # Uniform negative action of the actual plane convolution

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E06, checkout `ff9fd00f48dc`. Effective serving settings are unavailable.
The input is the normalized changed-plane estimate and the inner-loss bound
in TAM E30 (SHA-256 prefix `2fe117db7c5a`). All integrals retain the true
normalized line and its spatial marginal.
-/

noncomputable section

open Filter MeasureTheory Metric Set ContinuousAlternatingMap SmoothPoincare.MasterTwo
open scoped ContDiff RealInnerProductSpace Topology

namespace SmoothPoincare.QAF

local notation "E" => PoleModel

private theorem continuous_wallConvolution_smul {W : Type*}
    [NormedAddCommGroup W] [NormedSpace ℝ W] [CompleteSpace W]
    (ε s : ℝ) {F : E → W} (hF : IntegrableOn F (closedBall (0 : E) s) volume) :
    Continuous (fun x => ∫ y in closedBall (0 : E) s, tameWallConvolutionKernel ε (x - y) • F y) := by
  let ν := volume.restrict (closedBall (0 : E) s)
  let K := tameWallConvolutionKernelConstant / ε ^ 4
  have hk := (tameWallConvolutionKernel_contDiff ε).continuous
  apply continuous_iff_continuousAt.mpr
  intro x
  change Tendsto (fun z => ∫ y, tameWallConvolutionKernel ε (z - y) • F y ∂ν) (𝓝 x)
    (𝓝 (∫ y, tameWallConvolutionKernel ε (x - y) • F y ∂ν))
  refine tendsto_integral_filter_of_dominated_convergence (fun y => K * ‖F y‖)
    ?_ ?_ (hF.norm.const_mul K) ?_
  · filter_upwards with z
    exact (hk.comp (continuous_const.sub continuous_id)).aestronglyMeasurable.smul
      hF.aestronglyMeasurable
  · filter_upwards with z
    filter_upwards with y
    rw [norm_smul, Real.norm_of_nonneg (tameWallConvolutionKernel_nonneg _ _)]
    exact mul_le_mul_of_nonneg_right (tameWallConvolutionKernel_le _ _) (norm_nonneg _)
  · filter_upwards with y
    exact ((hk.comp (continuous_id.sub continuous_const)).smul continuous_const).continuousAt.tendsto

theorem continuous_tameWallPlaneConvolution (ε s : ℝ) {F : E → PoleTwoForm}
    (hF : IntegrableOn F (closedBall (0 : E) s) volume) :
    Continuous (tameWallPlaneConvolution ε s F) :=
  continuous_wallConvolution_smul ε s hF

theorem continuous_tameWallScalarConvolution (ε s : ℝ) {F : E → ℝ}
    (hF : IntegrableOn F (closedBall (0 : E) s) volume) :
    Continuous (tameWallScalarConvolution ε s F) :=
  continuous_wallConvolution_smul ε s hF

/-- All actual lines whose point lies in the closed inner ball. -/
def tameWallInnerLines (g : TameWallGeometry) (δ : ℝ) : Set (TameWallLine g) :=
  TameWallLine.point ⁻¹' closedBall (0 : E) δ

theorem isClosed_tameWallInnerLines (g : TameWallGeometry) (δ : ℝ) :
    IsClosed (tameWallInnerLines g δ) :=
  isClosed_closedBall.preimage (TameWallLine.continuous_point g)

/-- Integration on the actual inner lines agrees with integration on the
closed ball against the true spatial marginal. -/
theorem TameWallTest.integral_innerLines_of_continuous {g : TameWallGeometry}
    (T : TameWallTest g) {f : E → ℝ} (hf : Continuous f) (δ : ℝ) :
    (∫ p in tameWallInnerLines g δ, f p.point ∂T.measure) =
      ∫ x in closedBall (0 : E) δ, f x ∂T.spatialMarginal :=
  (setIntegral_map measurableSet_closedBall hf.aestronglyMeasurable
    (TameWallLine.continuous_point g).measurable.aemeasurable).symm

/-- For every positive tolerance the negative plane action on the closed
inner ball is below that tolerance, simultaneously for all normalized tests
and all kernel radii up to the inner radius. All norms and coefficient
integrability hypotheses refer to the original Euclidean chart. -/
theorem TameWallGeometry.innerConvolutionNegativeAction_eventually_small (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u, v] = ⟪j.I u, v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    {G : E → PoleTwoForm} {τ B : E → ℝ}
    (hG : IntegrableOn G (ball (0 : E) g.radius) volume)
    (hτ : IntegrableOn τ (ball (0 : E) g.radius) volume)
    (hτn : ∀ y ∈ ball (0 : E) g.radius, 0 ≤ τ y)
    (hB : MemLp B 2 (volume.restrict (ball (0 : E) g.radius)))
    (hBn : ∀ y ∈ ball (0 : E) g.radius, 0 ≤ B y)
    (htame : ∀ᵐ y ∂volume.restrict (ball (0 : E) g.radius), ∀ v, 0 ≤ G y ![v, g.J y v])
    (hτmass : ∀ᵐ y ∂volume.restrict (ball (0 : E) g.radius),
      ‖tameInvariantPart (g.J y) (G y)‖ ≤ τ y)
    (hBmass : ∀ᵐ y ∂volume.restrict (ball (0 : E) g.radius),
      ‖tameAntiInvariantPart (g.J y) (G y)‖ ≤ B y)
    (η : ℝ) (hη : 0 < η) :
    ∃ d > 0, ∀ δ : ℝ, 0 < δ → δ ≤ d → ∀ (T : TameWallTest g) (ε : ℝ),
      0 < ε → ε ≤ δ →
      let negative (p : TameWallLine g) :=
        max 0 (-g.normalizedEvaluation (tameWallPlaneConvolution ε (δ + ε) G) p)
      IntegrableOn negative (tameWallInnerLines g δ) T.measure ∧
        (∫ p in tameWallInnerLines g δ, negative p ∂T.measure) < η := by
  obtain ⟨M, hM⟩ :=
    (isCompact_closedBall (0 : E) g.radius).exists_bound_of_continuousOn g.continuousOn_J
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 (mem_closedBall_self g.radius_pos.le))
  obtain ⟨L, hL⟩ :=
    hJ.exists_lipschitzOnWith (by simp) (convex_closedBall ..) (isCompact_closedBall ..)
  obtain ⟨κ, hκ, hden⟩ := g.exists_uniform_reference_denominator
  let a : ℝ := M ^ 3 * (L : ℝ) ^ 2 / 4
  let b : ℝ := L
  let D : ℝ := max a b / κ + 1
  have hb : 0 ≤ b := L.coe_nonneg
  have hD : 0 < D := by
    dsimp [D]
    exact add_pos_of_nonneg_of_pos (div_nonneg (hb.trans (le_max_right _ _)) hκ.le) zero_lt_one
  obtain ⟨d, hd, hsmall⟩ := g.innerConvolutionLoss_eventually_small
    j href hJ hτ hτn hB hBn (η / D) (div_pos hη hD)
  let d' := min d (g.radius / 4)
  refine ⟨d', lt_min hd (div_pos g.radius_pos (by norm_num)), ?_⟩
  intro δ hδ hδd T ε hε hεδ
  have hδD : δ ≤ d := hδd.trans (min_le_left ..)
  have hδR : δ ≤ g.radius / 4 := hδd.trans (min_le_right ..)
  let s := δ + ε
  let S := closedBall (0 : E) s
  let I := tameWallInnerLines g δ
  have hsR : s < g.radius := by dsimp [s]; linarith [g.radius_pos]
  have hSU : S ⊆ ball 0 g.radius := closedBall_subset_ball hsR
  have hSK : S ⊆ closedBall 0 g.radius := closedBall_subset_closedBall hsR.le
  have hμle : volume.restrict S ≤ volume.restrict (ball 0 g.radius) :=
    Measure.restrict_mono hSU le_rfl
  have hGS : IntegrableOn G S volume := hG.mono_set hSU
  have hτS : IntegrableOn τ S volume := hτ.mono_set hSU
  let : IsFiniteMeasure (volume.restrict S) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact (isCompact_closedBall (0 : E) s).measure_lt_top⟩
  have hBS : IntegrableOn B S volume := (hB.mono_measure hμle).integrable (by norm_num)
  let conv := tameWallPlaneConvolution ε s G
  let n (p : TameWallLine g) := max 0 (-g.normalizedEvaluation conv p)
  let χ (x : E) :=
    ε ^ 2 * tameWallScalarConvolution ε s τ x + ε * tameWallScalarConvolution ε s B x
  have hn : Continuous n := continuous_const.max
    (g.continuous_normalizedEvaluation (continuous_tameWallPlaneConvolution ε s hGS).continuousOn).neg
  have hτconv := continuous_tameWallScalarConvolution ε s hτS
  have hBconv := continuous_tameWallScalarConvolution ε s hBS
  have hχ : Continuous χ := (hτconv.const_mul _).add (hBconv.const_mul _)
  have hτ0 (x : E) : 0 ≤ tameWallScalarConvolution ε s τ x :=
    setIntegral_nonneg measurableSet_closedBall (fun y hy =>
      mul_nonneg (tameWallConvolutionKernel_nonneg _ _) (hτn y (hSU hy)))
  have hB0 (x : E) : 0 ≤ tameWallScalarConvolution ε s B x :=
    setIntegral_nonneg measurableSet_closedBall (fun y hy =>
      mul_nonneg (tameWallConvolutionKernel_nonneg _ _) (hBn y (hSU hy)))
  have hpw (p : TameWallLine g) : n p ≤ D * χ p.point := by
    have hpnear (y : E) (hy : y ∈ S) (hclose : ‖p.point - y‖ < ε) :
        ‖g.J p.point - g.J y‖ ≤ b * ε := by
      have h := hL.dist_le_mul p.point p.point_mem y (hSK hy)
      rw [dist_eq_norm, dist_eq_norm] at h
      exact h.trans (mul_le_mul_of_nonneg_left hclose.le hb)
    have hpden (v : E) (hv : ‖v‖ = 1) : κ ≤ g.reference ![v, g.J p.point v] := by
      let q : TameWallPlane g.radius := (⟨p.point, p.point_mem⟩,
        ⟨v, mem_sphere_zero_iff_norm.mpr hv⟩)
      exact hden q
    have hlow := tameWallPlaneConvolution_normalized_lower_bound g p G τ B
      hε hsR.le hb hκ hpden hGS hτS hBS (fun y hy => hM y (hSK hy)) hpnear
      (ae_mono hμle htame) (ae_mono hμle hτmass) (ae_mono hμle hBmass)
    change -((a * ε ^ 2 * tameWallScalarConvolution ε s τ p.point +
      b * ε * tameWallScalarConvolution ε s B p.point) / κ) ≤
      g.normalizedEvaluation conv p at hlow
    have h₁ : 0 ≤ ε ^ 2 * tameWallScalarConvolution ε s τ p.point :=
      mul_nonneg (sq_nonneg _) (hτ0 _)
    have h₂ : 0 ≤ ε * tameWallScalarConvolution ε s B p.point := mul_nonneg hε.le (hB0 _)
    have haD : a / κ ≤ D :=
      (div_le_div_of_nonneg_right (le_max_left a b) hκ.le).trans (le_add_of_nonneg_right zero_le_one)
    have hbD : b / κ ≤ D :=
      (div_le_div_of_nonneg_right (le_max_right a b) hκ.le).trans (le_add_of_nonneg_right zero_le_one)
    apply max_le (mul_nonneg hD.le (add_nonneg h₁ h₂))
    calc
      -g.normalizedEvaluation conv p ≤ _ := neg_le.mp hlow
      _ = (a / κ) * (ε ^ 2 * tameWallScalarConvolution ε s τ p.point) +
          (b / κ) * (ε * tameWallScalarConvolution ε s B p.point) := by ring
      _ ≤ D * χ p.point := by
        unfold χ
        rw [mul_add]
        exact add_le_add (mul_le_mul_of_nonneg_right haD h₁) (mul_le_mul_of_nonneg_right hbD h₂)
  have hI := isClosed_tameWallInnerLines g δ
  have hni : IntegrableOn n I T.measure := hn.continuousOn.integrableOn_compact hI.isCompact
  have hχc : Continuous (fun p : TameWallLine g => D * χ p.point) :=
    (hχ.comp (TameWallLine.continuous_point g)).const_mul D
  have hχi : IntegrableOn (fun p => D * χ p.point) I T.measure :=
    hχc.continuousOn.integrableOn_compact hI.isCompact
  have hχτi : IntegrableOn (fun x => ε ^ 2 * tameWallScalarConvolution ε s τ x)
      (closedBall (0 : E) δ) T.spatialMarginal :=
    (hτconv.const_mul _).continuousOn.integrableOn_compact (isCompact_closedBall ..)
  have hχBi : IntegrableOn (fun x => ε * tameWallScalarConvolution ε s B x)
      (closedBall (0 : E) δ) T.spatialMarginal :=
    (hBconv.const_mul _).continuousOn.integrableOn_compact (isCompact_closedBall ..)
  have hχint : (∫ x in closedBall (0 : E) δ, χ x ∂T.spatialMarginal) =
      T.innerConvolutionLoss τ B δ ε := by
    unfold χ TameWallTest.innerConvolutionLoss
    rw [integral_add hχτi hχBi, integral_const_mul, integral_const_mul]
    rfl
  change IntegrableOn n I T.measure ∧ (∫ p in I, n p ∂T.measure) < η
  refine ⟨hni, ?_⟩
  calc
    _ ≤ ∫ p in I, D * χ p.point ∂T.measure :=
      setIntegral_mono_on hni hχi hI.measurableSet (fun p _ => hpw p)
    _ = D * T.innerConvolutionLoss τ B δ ε := by
      rw [integral_const_mul, T.integral_innerLines_of_continuous hχ δ, hχint]
    _ < η := by
      have htol := hsmall δ hδ hδD T ε hε hεδ
      exact (mul_lt_mul_of_pos_left htol hD).trans_eq
        (by rw [← mul_div_assoc, mul_div_cancel_left₀ _ hD.ne'])

end SmoothPoincare.QAF
