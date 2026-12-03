import SmoothPoincare.QAF.TameWallConvolutionSmooth
import Mathlib.Topology.MetricSpace.Thickening

/-! # Uniform convergence away from the tame puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
This supplies the compact interior comparison in TAM E30 for the actual
coefficient convolution with the fixed source radius.
-/

noncomputable section

open ContinuousAlternatingMap Filter MeasureTheory Metric Set SmoothPoincare.MasterTwo
open scoped Convolution Topology

namespace SmoothPoincare.QAF

local notation "V" => PoleModel

private theorem isCompact_norm_annulus (a b : ℝ) :
    IsCompact {x : V | a ≤ ‖x‖ ∧ ‖x‖ ≤ b} :=
  (isCompact_closedBall (0 : V) b).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter
      (isClosed_le continuous_norm continuous_const))
    (fun _ hx => mem_closedBall_zero_iff.mpr hx.2)

/-- Positive-scale convolutions converge uniformly on every compact subset of
the open punctured source ball. The representative can differ on a null set,
including at the centre and the outer source sphere. -/
theorem tameWallPlaneConvolution_tendstoUniformlyOn_compact
    {s : ℝ} {F G : V → PoleTwoForm} {K : Set V}
    (hK : IsCompact K) (hKsub : K ⊆ roundShell 0 s)
    (hF : ContinuousOn F (roundShell 0 s))
    (hGF : G =ᵐ[volume.restrict (roundShell 0 s)] F) :
    TendstoUniformlyOn (fun ε => tameWallPlaneConvolution ε s G) F (𝓝[>] (0 : ℝ)) K := by
  classical
  have hopen : IsOpen (roundShell 0 s) :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  obtain ⟨r, hr, hLsub⟩ := hK.exists_cthickening_subset_open hopen hKsub
  let L := cthickening r K
  have hL : IsCompact L := hK.cthickening
  have hFL : ContinuousOn F L := hF.mono hLsub
  have hcut : Integrable (L.indicator F) volume :=
    (hFL.integrableOn_compact hL).integrable_indicator hL.isClosed.measurableSet
  have hGFball : ∀ᵐ y ∂(volume : Measure V), y ∈ closedBall 0 s → G y = F y := by
    rw [← ae_restrict_iff' measurableSet_closedBall,
      Measure.restrict_congr_set (tameWall_closedBall_ae_eq_roundShell s)]
    exact hGF
  rw [Metric.tendstoUniformlyOn_iff]
  intro η hη
  obtain ⟨d, hd, hclose⟩ := Metric.uniformContinuousOn_iff.mp
    (hL.uniformContinuousOn_of_continuous hFL) (η / 2) (half_pos hη)
  filter_upwards
    [(eventually_lt_nhds (lt_min hr hd)).filter_mono nhdsWithin_le_nhds,
      eventually_mem_nhdsWithin] with ε hε hεpos
  have hε₀ : 0 < ε := hεpos
  intro x hx
  have hball : ball x ε ⊆ L := fun y hy =>
    mem_cthickening_of_dist_le y x r K hx ((mem_ball.mp hy).le.trans
      ((lt_min_iff.mp hε).1.le))
  have heq : tameWallPlaneConvolution ε s G x =
      (L.indicator F ⋆[(ContinuousLinearMap.lsmul ℝ ℝ).flip, volume]
        tameWallConvolutionKernel ε) x := by
    simp only [tameWallPlaneConvolution_eq_convolution, MeasureTheory.convolution_def]
    apply integral_congr_ae
    filter_upwards [hGFball] with y hy
    by_cases hnear : y ∈ ball x ε
    · have hyL := hball hnear
      have hyB : y ∈ closedBall (0 : V) s :=
        mem_closedBall_zero_iff.mpr (hLsub hyL).2.le
      rw [indicator_of_mem hyB, indicator_of_mem hyL, hy hyB]
    · have hfar : ε ≤ ‖x - y‖ := by
        rwa [mem_ball, dist_eq_norm, norm_sub_rev, not_lt] at hnear
      change tameWallConvolutionKernel ε (x - y) • (closedBall (0 : V) s).indicator G y =
        tameWallConvolutionKernel ε (x - y) • L.indicator F y
      rw [tameWallConvolutionKernel_eq_zero hε₀ hfar, zero_smul, zero_smul]
  have hsupport : Function.support (tameWallConvolutionKernel ε) ⊆ ball (0 : V) ε := by
    intro z hz
    rw [mem_ball_zero_iff]
    exact lt_of_not_ge fun hfar => hz (tameWallConvolutionKernel_eq_zero hε₀ hfar)
  have hbound := MeasureTheory.dist_convolution_le (μ := (volume : Measure V))
    (g := L.indicator F) (x₀ := x) (z₀ := F x) (half_pos hη).le hsupport
    (tameWallConvolutionKernel_nonneg ε) (integral_tameWallConvolutionKernel hε₀)
    hcut.aestronglyMeasurable (fun y hy => by
      rw [indicator_of_mem (hball hy)]
      exact (hclose y (hball hy) x (self_subset_cthickening K hx)
        ((mem_ball.mp hy).trans ((lt_min_iff.mp hε).2))).le)
  rw [heq, MeasureTheory.convolution_flip, dist_comm]
  exact hbound.trans_lt (half_lt_self hη)

/-- In particular the convergence holds on a closed round annulus strictly
inside the punctured source ball, including both dividing spheres. -/
theorem tameWallPlaneConvolution_tendstoUniformlyOn_annulus
    {a b s : ℝ} {F G : V → PoleTwoForm} (ha : 0 < a) (hb : b < s)
    (hF : ContinuousOn F (roundShell 0 s))
    (hGF : G =ᵐ[volume.restrict (roundShell 0 s)] F) :
    TendstoUniformlyOn (fun ε => tameWallPlaneConvolution ε s G) F (𝓝[>] (0 : ℝ))
      {x | a ≤ ‖x‖ ∧ ‖x‖ ≤ b} :=
  tameWallPlaneConvolution_tendstoUniformlyOn_compact
    (isCompact_norm_annulus a b)
    (fun _ hx => ⟨ha.trans_le hx.1, hx.2.trans_lt hb⟩) hF hGF

/-- The same compact-set convergence preserves a common positive lower
bound over all normalized marked planes based on that set. -/
theorem TameWallGeometry.eventually_positive_normalized_convolution_on_compact
    (g : TameWallGeometry) {s : ℝ} {F G : V → PoleTwoForm} {K : Set V}
    (hK : IsCompact K) (hKsub : K ⊆ roundShell 0 s)
    (hF : ContinuousOn F (roundShell 0 s))
    (hGF : G =ᵐ[volume.restrict (roundShell 0 s)] F)
    (htame : ∀ x ∈ K, ∀ v ≠ 0, 0 < F x ![v, g.J x v]) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ p : TameWallLine g, p.point ∈ K →
      c ≤ g.normalizedEvaluation (tameWallPlaneConvolution ε s G) p := by
  let S := TameWallLine.point (g := g) ⁻¹' K
  have hS : IsCompact S := (hK.isClosed.preimage (TameWallLine.continuous_point g)).isCompact
  have hFP : ContinuousOn (fun p : TameWallLine g => F p.point) S :=
    hF.comp (TameWallLine.continuous_point g).continuousOn (fun _ hp => hKsub hp)
  have hFE : ContinuousOn (g.normalizedEvaluation F) S :=
    (continuous_snd.comp continuous_subtype_val).continuousOn.clm_apply hFP
  obtain ⟨c, hc, hmin⟩ := hS.exists_forall_le' hFE (a := 0) (by
    intro p hp
    obtain ⟨q, rfl⟩ := g.exists_markPlane p
    rw [g.normalizedEvaluation_markPlane]
    exact div_pos (htame _ hp _ q.vector_ne_zero)
      (g.reference_pos _ q.point_mem _ q.vector_ne_zero))
  obtain ⟨κ, hκ, hden⟩ := g.exists_uniform_reference_denominator
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : V) g.radius).exists_bound_of_continuousOn
    g.continuousOn_J
  let M := max B 1
  have hM : 0 < M := zero_lt_one.trans_le (le_max_right _ _)
  have hconv := Metric.tendstoUniformlyOn_iff.mp
    (tameWallPlaneConvolution_tendstoUniformlyOn_compact hK hKsub hF hGF)
    (κ * c / (2 * M)) (by positivity)
  refine ⟨c / 2, half_pos hc, ?_⟩
  filter_upwards [hconv] with ε hε
  intro p hp
  have hminp := hmin p hp
  obtain ⟨q, rfl⟩ := g.exists_markPlane p
  rw [g.markPlane_point] at hp
  rw [g.normalizedEvaluation_markPlane] at hminp ⊢
  let D := g.reference ![q.vector, g.J q.point q.vector]
  let E := F q.point - tameWallPlaneConvolution ε s G q.point
  let w := g.J q.point q.vector
  have hD : κ ≤ D := hden q
  have hDp : 0 < D := hκ.trans_le hD
  have hw : ‖w‖ ≤ M := by
    have hb := (g.J q.point).le_opNorm q.vector
    rw [q.norm_vector, mul_one] at hb
    exact hb.trans ((hB q.point q.point_mem).trans (le_max_left _ _))
  have hEn : ‖E‖ < κ * c / (2 * M) := by
    simpa only [E, dist_eq_norm] using hε q.point hp
  have hEbound : ‖E ![q.vector, w]‖ ≤ ‖E‖ * ‖w‖ := by
    simpa only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, q.norm_vector,
      one_mul] using E.le_opNorm ![q.vector, w]
  have herr : E ![q.vector, w] < (c / 2) * D := by
    calc
      _ ≤ ‖E ![q.vector, w]‖ := le_abs_self _
      _ ≤ ‖E‖ * ‖w‖ := hEbound
      _ ≤ ‖E‖ * M := mul_le_mul_of_nonneg_left hw (norm_nonneg _)
      _ < (κ * c / (2 * M)) * M := mul_lt_mul_of_pos_right hEn hM
      _ = (c / 2) * κ := by field_simp
      _ ≤ (c / 2) * D := mul_le_mul_of_nonneg_left hD (half_pos hc).le
  have heval := (div_lt_iff₀ hDp).mpr herr
  change (F q.point ![q.vector, w] - tameWallPlaneConvolution ε s G q.point ![q.vector, w]) /
    D < c / 2 at heval
  rw [sub_div] at heval
  linarith only [hminp, heval]

/-- Positive normalized evaluation on a closed interior annulus is uniform
over both the marked lines and the sufficiently small positive scales. -/
theorem TameWallGeometry.eventually_positive_normalized_convolution_on_annulus
    (g : TameWallGeometry) {a b s : ℝ} {F G : V → PoleTwoForm}
    (ha : 0 < a) (hb : b < s) (hF : ContinuousOn F (roundShell 0 s))
    (hGF : G =ᵐ[volume.restrict (roundShell 0 s)] F)
    (htame : ∀ x, a ≤ ‖x‖ → ‖x‖ ≤ b → ∀ v ≠ 0, 0 < F x ![v, g.J x v]) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ p : TameWallLine g,
      a ≤ ‖p.point‖ → ‖p.point‖ ≤ b →
        c ≤ g.normalizedEvaluation (tameWallPlaneConvolution ε s G) p := by
  obtain ⟨c, hc, h⟩ := g.eventually_positive_normalized_convolution_on_compact
    (isCompact_norm_annulus a b) (fun _ hx => ⟨ha.trans_le hx.1, hx.2.trans_lt hb⟩)
    hF hGF (fun x hx => htame x hx.1 hx.2)
  exact ⟨c, hc, h.mono fun _ hε p hp hq => hε p ⟨hp, hq⟩⟩

end SmoothPoincare.QAF
