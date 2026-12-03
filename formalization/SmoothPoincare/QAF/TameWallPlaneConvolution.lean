import SmoothPoincare.QAF.TameWallChangedPlane
import SmoothPoincare.QAF.TameWallConvolution
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! # Normalized evaluation of the actual coefficient convolution

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E06, TAM E30, checkout b3804ec3882f. Independent serving telemetry
is unavailable. The kernel and coefficient convolution use the same Euclidean
coordinates. The pointwise changed-plane inequality is integrated only
where the kernel has support, with taming imposed almost everywhere.
-/

noncomputable section

open Metric MeasureTheory Set Filter ContinuousAlternatingMap
open SmoothPoincare.MasterTwo
open scoped ContDiff ENNReal

namespace SmoothPoincare.QAF

local notation "V" => PoleModel

/-- For coefficient convolution with Lebesgue measure, the source ball agrees
almost everywhere with its punctured open interior. This does not change the
marked test measure, which can have mass on the wall. -/
theorem tameWall_closedBall_ae_eq_roundShell (s : ℝ) :
    closedBall (0 : V) s =ᵐ[volume] roundShell 0 s := by
  have away (r : ℝ) : ∀ᵐ y : V ∂volume, y ∉ sphere (0 : V) r :=
    measure_eq_zero_iff_ae_notMem.mp (Measure.addHaar_sphere (volume : Measure V) (0 : V) r)
  filter_upwards [away 0, away s] with y hy0 hys
  have hn0 : ‖y‖ ≠ 0 := by simpa only [mem_sphere, dist_zero_right] using hy0
  have hns : ‖y‖ ≠ s := by simpa only [mem_sphere, dist_zero_right] using hys
  apply propext
  simp only [mem_closedBall, dist_zero_right, roundShell, mem_ofPred_eq]
  exact ⟨fun hy => ⟨lt_of_le_of_ne (norm_nonneg y) hn0.symm, lt_of_le_of_ne hy hns⟩,
    fun hy => hy.2.le⟩

/-- Almost every coefficient sample in the closed source ball is strictly
inside it and different from its centre. -/
theorem tameWall_ae_mem_roundShell_restrict_closedBall (s : ℝ) :
    ∀ᵐ y ∂volume.restrict (closedBall (0 : V) s), y ∈ roundShell 0 s := by
  filter_upwards [ae_restrict_mem (μ := volume)
      (measurableSet_closedBall (x := (0 : V)) (ε := s)),
      ae_restrict_of_ae (tameWall_closedBall_ae_eq_roundShell s)] with y hy he
  exact he ▸ hy

/-- The actual coefficient convolution of two-forms over the chosen source
ball, with every coefficient taken in the fixed Euclidean coordinates. -/
def tameWallPlaneConvolution (ε s : ℝ) (F : V → PoleTwoForm) (x : V) : PoleTwoForm :=
  ∫ y in closedBall (0 : V) s, tameWallConvolutionKernel ε (x - y) • F y

/-- A scalar convolution over the same source ball and with the same kernel. -/
def tameWallScalarConvolution (ε s : ℝ) (f : V → ℝ) (x : V) : ℝ :=
  ∫ y in closedBall (0 : V) s, tameWallConvolutionKernel ε (x - y) * f y

theorem tameWallScalarConvolution_const_mul (ε s c : ℝ) (f : V → ℝ) (x : V) :
    tameWallScalarConvolution ε s (fun y => c * f y) x =
      c * tameWallScalarConvolution ε s f x := by
  unfold tameWallScalarConvolution
  simp_rw [mul_left_comm _ c, integral_const_mul]

private theorem integrableOn_kernel_smul {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]
    {G : V → W} {s : ℝ} (hG : IntegrableOn G (closedBall (0 : V) s) volume)
    (ε : ℝ) (x : V) :
    IntegrableOn (fun y => tameWallConvolutionKernel ε (x - y) • G y)
      (closedBall (0 : V) s) volume := by
  let ρ (y : V) := tameWallConvolutionKernel ε (x - y)
  have hρ : Continuous ρ :=
    (tameWallConvolutionKernel_contDiff ε).continuous.comp (continuous_const.sub continuous_id)
  have hρbound (y : V) : ‖ρ y‖ ≤ tameWallConvolutionKernelConstant / ε ^ 4 := by
    rw [Real.norm_of_nonneg (tameWallConvolutionKernel_nonneg ε (x - y))]
    exact tameWallConvolutionKernel_le ε (x - y)
  exact hG.bdd_smul _ hρ.measurable.aestronglyMeasurable (ae_of_all _ hρbound)

/-- The actual normalized plane evaluator commutes with the coefficient
convolution. The plane is held fixed at its spatial point during integration. -/
theorem tameWallPlaneConvolution_normalizedEvaluation
    (g : TameWallGeometry) (p : TameWallLine g) (ε s : ℝ)
    (F : V → PoleTwoForm) (hF : IntegrableOn F (closedBall (0 : V) s) volume) :
    g.normalizedEvaluation (tameWallPlaneConvolution ε s F) p =
      ∫ y in closedBall (0 : V) s,
        tameWallConvolutionKernel ε (p.point - y) * g.normalizedEvaluation (fun _ => F y) p := by
  unfold TameWallGeometry.normalizedEvaluation tameWallPlaneConvolution
  rw [← p.val.2.integral_comp_comm (integrableOn_kernel_smul hF ε p.point)]
  simp only [map_smul, smul_eq_mul]

/-- The actual coefficient convolution has the changed-plane lower bound in a
marked line, with arbitrary integrable majorants for the two actual component
norms. The lower bound uses the two scalar convolutions at that same point. -/
theorem tameWallPlaneConvolution_normalized_lower_bound
    (g : TameWallGeometry) (p : TameWallLine g)
    (F : V → PoleTwoForm) (Hmass Bmass : V → ℝ) {ε s M L κ : ℝ}
    (hε : 0 < ε) (hs : s ≤ g.radius) (hL0 : 0 ≤ L) (hκ : 0 < κ)
    (hden : ∀ v, ‖v‖ = 1 → κ ≤ g.reference ![v, g.J p.point v])
    (hF : IntegrableOn F (closedBall (0 : V) s) volume)
    (hH : IntegrableOn Hmass (closedBall (0 : V) s) volume)
    (hB : IntegrableOn Bmass (closedBall (0 : V) s) volume)
    (hM : ∀ y ∈ closedBall (0 : V) s, ‖g.J y‖ ≤ M)
    (hnear : ∀ y ∈ closedBall (0 : V) s, ‖p.point - y‖ < ε →
      ‖g.J p.point - g.J y‖ ≤ L * ε)
    (htame : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) s),
      ∀ v, 0 ≤ F y ![v, g.J y v])
    (hHmass : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) s),
      ‖tameInvariantPart (g.J y) (F y)‖ ≤ Hmass y)
    (hBmass : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) s),
      ‖tameAntiInvariantPart (g.J y) (F y)‖ ≤ Bmass y) :
    -(((M ^ 3 * L ^ 2 / 4) * ε ^ 2 * tameWallScalarConvolution ε s Hmass p.point +
      L * ε * tameWallScalarConvolution ε s Bmass p.point) / κ) ≤
      g.normalizedEvaluation (tameWallPlaneConvolution ε s F) p := by
  let μ := volume.restrict (closedBall (0 : V) s)
  let k (y : V) := tameWallConvolutionKernel ε (p.point - y)
  let a := (M ^ 3 * L ^ 2 / 4) * ε ^ 2
  let b := L * ε
  have hintF : Integrable (fun y => k y • F y) μ := integrableOn_kernel_smul hF ε p.point
  have hintR : Integrable (fun y => p.val.2 (k y • F y)) μ := p.val.2.integrable_comp hintF
  have hiH : Integrable (fun y => k y * Hmass y) μ :=
    integrableOn_kernel_smul hH ε p.point
  have hiB : Integrable (fun y => k y * Bmass y) μ :=
    integrableOn_kernel_smul hB ε p.point
  have hiHa : Integrable (fun y => a * (k y * Hmass y)) μ := hiH.const_mul a
  have hiBb : Integrable (fun y => b * (k y * Bmass y)) μ := hiB.const_mul b
  have hiLeft : Integrable (fun y => -((a * (k y * Hmass y) + b * (k y * Bmass y)) / κ)) μ :=
    ((hiHa.add hiBb).div_const κ).neg
  have hpw : ∀ᵐ y ∂μ,
      -((a * (k y * Hmass y) + b * (k y * Bmass y)) / κ) ≤ p.val.2 (k y • F y) := by
    filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_closedBall (x := (0 : V)) (ε := s)),
      htame, hHmass, hBmass] with y hy hty hHy hBy
    by_cases hout : ε ≤ ‖p.point - y‖
    · have hz : k y = 0 := tameWallConvolutionKernel_eq_zero hε hout
      simp [hz]
    · have hJ : ∀ v, g.J y (g.J y v) = -v :=
        g.sq_neg y (closedBall_subset_closedBall hs hy)
      have hcoeff := tame_changedPlane_normalized_lower_bound g p (g.J y) (F y) hJ hty
        (hM y hy) (hnear y hy (lt_of_not_ge hout)) hL0 hε.le hκ hden
      have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM y hy)
      have ha0 : 0 ≤ a := by dsimp [a]; positivity
      have hb0 : 0 ≤ b := by dsimp [b]; positivity
      have herr :
          a * ‖tameInvariantPart (g.J y) (F y)‖ + b * ‖tameAntiInvariantPart (g.J y) (F y)‖
            ≤ a * Hmass y + b * Bmass y :=
        add_le_add (mul_le_mul_of_nonneg_left hHy ha0) (mul_le_mul_of_nonneg_left hBy hb0)
      have hbnd : -((a * Hmass y + b * Bmass y) / κ) ≤
          g.normalizedEvaluation (fun _ => F y) p :=
        (neg_le_neg (div_le_div_of_nonneg_right herr hκ.le)).trans hcoeff
      calc
        _ = k y * -((a * Hmass y + b * Bmass y) / κ) := by ring
        _ ≤ k y * g.normalizedEvaluation (fun _ => F y) p :=
          mul_le_mul_of_nonneg_left hbnd (tameWallConvolutionKernel_nonneg _ _)
        _ = _ := by rw [TameWallGeometry.normalizedEvaluation, map_smul]; rfl
  have hI := integral_mono_ae hiLeft hintR hpw
  have hleft :
      (∫ y, -((a * (k y * Hmass y) + b * (k y * Bmass y)) / κ) ∂μ) =
        -((a * tameWallScalarConvolution ε s Hmass p.point +
          b * tameWallScalarConvolution ε s Bmass p.point) / κ) := by
    rw [integral_neg, integral_div, integral_add hiHa hiBb, integral_const_mul, integral_const_mul]
    rfl
  rw [hleft, p.val.2.integral_comp_comm hintF] at hI
  exact hI

/-- The changed-plane error uses the actual invariant trace density and the
actual volume-weighted anti-invariant norm from the measurable tame germ. -/
theorem tameWallPlaneConvolution_normalized_lower_bound_trace_antiInvariant
    (g : TameWallGeometry) (p : TameWallLine g) (F : V → PoleTwoForm) {ε s M L κ : ℝ}
    (hε : 0 < ε) (hs : s ≤ g.radius) (hL0 : 0 ≤ L) (hκ : 0 < κ)
    (hden : ∀ q : TameWallPlane g.radius, κ ≤ g.reference ![q.vector, g.J q.point q.vector])
    (hF : IntegrableOn F (closedBall (0 : V) s) volume)
    (hM : ∀ y ∈ closedBall (0 : V) s, ‖g.J y‖ ≤ M)
    (hnear : ∀ y ∈ closedBall (0 : V) s, ‖p.point - y‖ < ε →
      ‖g.J p.point - g.J y‖ ≤ L * ε)
    (hpos : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) s), HasPositivePairedBasis (g.J y))
    (htame : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) s),
      ∀ v ≠ 0, 0 < F y ![v, g.J y v]) :
    let τ (y : V) := tameHermitianTraceDensity (g.J y) (F y)
    let σ (y : V) := Real.sqrt (tameAntiInvariantNormSq (g.J y) (F y)) *
      tameMetricVolumeDensity (g.J y) weightedCartesianTangentBasis
    let coord := ‖flatCoordinateFormEquiv.symm.toContinuousLinearMap‖
    IntegrableOn τ (closedBall (0 : V) s) volume →
    IntegrableOn σ (closedBall (0 : V) s) volume →
    -(((M ^ 3 * L ^ 2 / 4) * ε ^ 2 * ((2 * coord) * tameWallScalarConvolution ε s τ p.point) +
      L * ε * ((24 * coord) * tameWallScalarConvolution ε s σ p.point)) / κ) ≤
      g.normalizedEvaluation (tameWallPlaneConvolution ε s F) p := by
  let μ := volume.restrict (closedBall (0 : V) s)
  let τ (y : V) := tameHermitianTraceDensity (g.J y) (F y)
  let σ (y : V) := Real.sqrt (tameAntiInvariantNormSq (g.J y) (F y)) *
    tameMetricVolumeDensity (g.J y) weightedCartesianTangentBasis
  let coord := ‖flatCoordinateFormEquiv.symm.toContinuousLinearMap‖
  let Hmass (y : V) := (2 * coord) * τ y
  let Bmass (y : V) := (24 * coord) * σ y
  change Integrable τ μ → Integrable σ μ →
    -(((M ^ 3 * L ^ 2 / 4) * ε ^ 2 * ((2 * coord) * tameWallScalarConvolution ε s τ p.point) +
      L * ε * ((24 * coord) * tameWallScalarConvolution ε s σ p.point)) / κ) ≤ _
  intro hτ hσ
  have hmem : ∀ᵐ y ∂μ, y ∈ closedBall (0 : V) s := ae_restrict_mem measurableSet_closedBall
  have hHmass : ∀ᵐ y ∂μ, ‖tameInvariantPart (g.J y) (F y)‖ ≤ Hmass y := by
    filter_upwards [hmem, hpos, htame] with y hy hpy hty
    exact norm_tameInvariantPart_le_traceDensity (g.J y) (F y)
      (g.sq_neg y (closedBall_subset_closedBall hs hy)) hpy hty
  have hBmass : ∀ᵐ y ∂μ, ‖tameAntiInvariantPart (g.J y) (F y)‖ ≤ Bmass y := by
    filter_upwards [hmem, hpos] with y hy hpy
    exact norm_tameAntiInvariantPart_le_intrinsic (g.J y) (F y)
      (g.sq_neg y (closedBall_subset_closedBall hs hy)) hpy
  have hweak : ∀ᵐ y ∂μ, ∀ v, 0 ≤ F y ![v, g.J y v] := by
    filter_upwards [htame] with y hy
    intro v
    by_cases hv : v = 0
    · subst v
      have hz : F y ![0, g.J y 0] = 0 :=
        (F y).map_eq_zero_of_eq _ (i := (0 : Fin 2)) (j := 1) (by simp) (by decide)
      rw [hz]
    · exact (hy v hv).le
  have hdenP (v : V) (hv : ‖v‖ = 1) : κ ≤ g.reference ![v, g.J p.point v] := by
    let q : TameWallPlane g.radius := (⟨p.point, p.point_mem⟩, ⟨v, mem_sphere_zero_iff_norm.mpr hv⟩)
    exact hden q
  have h := tameWallPlaneConvolution_normalized_lower_bound g p F Hmass Bmass hε hs hL0 hκ hdenP hF
    (hτ.const_mul (2 * coord)) (hσ.const_mul (24 * coord)) hM hnear hweak hHmass hBmass
  simpa only [Hmass, Bmass, tameWallScalarConvolution_const_mul] using h

end SmoothPoincare.QAF
