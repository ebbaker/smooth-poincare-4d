import SmoothPoincare.QAF.TameWallRelativeSmoothing
import SmoothPoincare.QAF.TameWallAnnularConvergence

/-! # Uniform annular reserve for the collar-matched smoothing

Prepared for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The fixed-wall smoothing in TAM E30 regularizes only the compact defect from
the chosen extension of the original primitive.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff RealInnerProductSpace Topology

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "One" => V [⋀^Fin 1]→L[ℝ] ℝ

/-- Uniform convergence of the matched curvature in the interior uses the
defect from the same smooth primitive extension in every convolution. -/
theorem tameWallRelativeSmoothing_tendstoUniformlyOn_compact
    {R : ℝ} {F G : V → PoleTwoForm} {Ab : V → One} {K : Set V}
    (hK : IsCompact K) (hKsub : K ⊆ roundShell 0 R)
    (hF : ContinuousOn F (roundShell 0 R))
    (hAb : ContinuousOn (extDeriv Ab) (roundShell 0 R))
    (hGF : G =ᵐ[volume.restrict (roundShell 0 R)] F) :
    TendstoUniformlyOn (fun ε => tameWallRelativeSmoothing ε R G Ab) F (𝓝[>] (0 : ℝ)) K := by
  have hdef : (fun x => G x - extDeriv Ab x) =ᵐ[volume.restrict (roundShell 0 R)]
      (fun x => F x - extDeriv Ab x) :=
    hGF.mono fun x hx => congrArg (fun Q => Q - extDeriv Ab x) hx
  have h := Metric.tendstoUniformlyOn_iff.mp
    (tameWallPlaneConvolution_tendstoUniformlyOn_compact hK hKsub (hF.sub hAb) hdef)
  apply Metric.tendstoUniformlyOn_iff.mpr
  intro η hη
  filter_upwards [h η hη] with ε hε
  intro x hx
  simpa only [tameWallRelativeSmoothing, dist_eq_norm, sub_add_eq_sub_sub, Pi.sub_apply] using hε x hx

private theorem exists_uniform_markedEvaluation_bound (g : TameWallGeometry) :
    ∃ M : ℝ, 0 < M ∧ ∀ p : TameWallLine g, ‖p.val.2‖ ≤ M := by
  obtain ⟨κ, hκ, hden⟩ := g.exists_uniform_reference_denominator
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : V) g.radius).exists_bound_of_continuousOn
    g.continuousOn_J
  let N := max B 1
  have hN : 0 < N := zero_lt_one.trans_le (le_max_right ..)
  refine ⟨N / κ, div_pos hN hκ, fun p => p.val.2.opNorm_le_bound (by positivity) ?_⟩
  intro F
  obtain ⟨q, rfl⟩ := g.exists_markPlane p
  change ‖g.normalizedEvaluation (fun _ => F) (g.markPlane q)‖ ≤ _
  rw [g.normalizedEvaluation_markPlane, norm_div, Real.norm_of_nonneg (hκ.trans_le (hden q)).le]
  have hJ := (g.J q.point).le_opNorm q.vector
  rw [q.norm_vector, mul_one] at hJ
  have hJ' := hJ.trans ((hB q.point q.point_mem).trans (le_max_left B 1))
  have hf : ‖F ![q.vector, g.J q.point q.vector]‖ ≤ ‖F‖ * ‖g.J q.point q.vector‖ := by
    simpa only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, q.norm_vector,
      one_mul] using F.le_opNorm ![q.vector, g.J q.point q.vector]
  calc
    _ ≤ (‖F‖ * N) / (g.reference ![q.vector, g.J q.point q.vector]) :=
      div_le_div_of_nonneg_right (hf.trans (mul_le_mul_of_nonneg_left hJ' (norm_nonneg _)))
        (hκ.trans_le (hden q)).le
    _ ≤ (‖F‖ * N) / κ := div_le_div_of_nonneg_left (by positivity) hκ (hden q)
    _ = (N / κ) * ‖F‖ := by ring

/-- Near the wall use the exact defect cutoff. On the remaining compact
annulus use uniform convergence of the defect convolution. -/
theorem TameWallGeometry.eventually_relativeSmoothing_close_outside
    (g : TameWallGeometry) {b δ : ℝ} (hbR : b < g.radius) (hδ : 0 < δ)
    {F G : V → PoleTwoForm} {Ab : V → One}
    (hF : ContinuousOn F (roundShell 0 g.radius))
    (hAb : ContinuousOn (extDeriv Ab) (roundShell 0 g.radius))
    (hGF : G =ᵐ[volume.restrict (roundShell 0 g.radius)] F)
    (hcut : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) g.radius),
      b ≤ ‖y‖ → G y = extDeriv Ab y)
    (hmatch : ∀ x ∈ closedBall (0 : V) g.radius, b ≤ ‖x‖ → extDeriv Ab x = F x)
    {η : ℝ} (hη : 0 < η) :
    ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ p : TameWallLine g, δ ≤ ‖p.point‖ →
      dist (g.normalizedEvaluation F p)
        (g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p) < η := by
  let m := (b + g.radius) / 2
  let K := {x : V | δ ≤ ‖x‖ ∧ ‖x‖ ≤ m}
  have hm : m < g.radius := by dsimp [m]; linarith
  have hgap : 0 < m - b := by dsimp [m]; linarith
  have hK : IsCompact K :=
    (isCompact_closedBall (0 : V) m).of_isClosed_subset
      ((isClosed_le continuous_const continuous_norm).inter
        (isClosed_le continuous_norm continuous_const))
      (fun _ hx => mem_closedBall_zero_iff.mpr hx.2)
  have hKsub : K ⊆ roundShell 0 g.radius :=
    fun _ hx => ⟨hδ.trans_le hx.1, hx.2.trans_lt hm⟩
  obtain ⟨M, hM, hbound⟩ := exists_uniform_markedEvaluation_bound g
  have hconv := Metric.tendstoUniformlyOn_iff.mp
    (tameWallRelativeSmoothing_tendstoUniformlyOn_compact hK hKsub hF hAb hGF)
    (η / M) (div_pos hη hM)
  filter_upwards [hconv, (eventually_lt_nhds hgap).filter_mono nhdsWithin_le_nhds,
    eventually_mem_nhdsWithin] with ε hε hεgap hεpos
  have hε₀ : 0 < ε := hεpos
  intro p hp
  by_cases hpinner : ‖p.point‖ ≤ m
  · calc
      _ ≤ ‖p.val.2‖ * dist (F p.point) (tameWallRelativeSmoothing ε g.radius G Ab p.point) :=
        p.val.2.dist_le_opNorm _ _
      _ ≤ M * dist (F p.point) (tameWallRelativeSmoothing ε g.radius G Ab p.point) :=
        mul_le_mul_of_nonneg_right (hbound p) dist_nonneg
      _ < M * (η / M) := mul_lt_mul_of_pos_left (hε _ ⟨hp, hpinner⟩) hM
      _ = η := by field_simp
  · have houter : b + ε ≤ ‖p.point‖ := by linarith [lt_of_not_ge hpinner]
    have heq := tameWallRelativeSmoothing_eq_outer hε₀ hcut houter
    unfold TameWallGeometry.normalizedEvaluation
    rw [heq, hmatch _ p.point_mem (by linarith), dist_self]
    exact hη

/-- One fixed outer reserve serves every test. After any smaller positive
inner radius is fixed, small scales preserve the reserve and the middle sign. -/
theorem TameWallGeometry.exists_relativeSmoothing_outer_middle
    (g : TameWallGeometry) (j : TameOrthogonalComplex)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    {b : ℝ} (hbR : b < g.radius) {F G : V → PoleTwoForm} {Ab : V → One}
    (hF : ContinuousOn F {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius})
    (htame : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < F x ![v,g.J x v])
    (hAb : ContinuousOn (extDeriv Ab) (roundShell 0 g.radius))
    (hGF : G =ᵐ[volume.restrict (roundShell 0 g.radius)] F)
    (hcut : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) g.radius),
      b ≤ ‖y‖ → G y = extDeriv Ab y)
    (hmatch : ∀ x ∈ closedBall (0 : V) g.radius, b ≤ ‖x‖ → extDeriv Ab x = F x) :
    ∃ s c : ℝ, 0 < s ∧ s < g.radius ∧ 0 < c ∧
      (∀ T : TameWallTest g, 1 / 2 ≤ T.measure.real (tameWallOuterLines g s)) ∧
      ∀ δ : ℝ, 0 < δ → δ < s → ∀ᶠ ε in 𝓝[>] (0 : ℝ),
        (∀ p ∈ tameWallOuterLines g s,
          c / 2 ≤ g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p) ∧
        (∀ p : TameWallLine g, δ < ‖p.point‖ → ‖p.point‖ < s →
          0 ≤ g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p) := by
  obtain ⟨s, c, hs, hsR, hc, hout, hmass⟩ := g.exists_positive_outer_integral j href hJ hF htame
  refine ⟨s, c, hs, hsR, hc, fun T => (hmass T).1, ?_⟩
  intro δ hδ hδs
  let S := tameWallOuterLines g δ
  have hS : IsCompact S := (isClosed_tameWallOuterLines g δ).isCompact
  have hFP : ContinuousOn (fun p : TameWallLine g => F p.point) S :=
    hF.comp (TameWallLine.continuous_point g).continuousOn fun p hp =>
      ⟨hδ.trans_le hp, mem_closedBall_zero_iff.mp p.point_mem⟩
  have hFE : ContinuousOn (g.normalizedEvaluation F) S :=
    (continuous_snd.comp continuous_subtype_val).continuousOn.clm_apply hFP
  obtain ⟨k, hk, hmid⟩ := hS.exists_forall_le' hFE (a := 0) (by
    intro p hp
    obtain ⟨q, rfl⟩ := g.exists_markPlane p
    rw [g.normalizedEvaluation_markPlane]
    exact div_pos (htame _ (hδ.trans_le hp) (mem_closedBall_zero_iff.mp q.point_mem)
      _ q.vector_ne_zero) (g.reference_pos _ q.point_mem _ q.vector_ne_zero))
  have hnear := g.eventually_relativeSmoothing_close_outside hbR hδ
    (hF.mono (fun _ hx => ⟨hx.1, hx.2.le⟩)) hAb hGF hcut hmatch
    (lt_min (half_pos hc) (half_pos hk))
  filter_upwards [hnear] with ε hε
  constructor
  · intro p hp
    have he := (hε p (hδs.le.trans hp)).trans_le (min_le_left (c / 2) (k / 2))
    rw [Real.dist_eq] at he
    linarith only [(abs_lt.mp he).2, hout p hp]
  · intro p hp _
    have he := (hε p hp.le).trans_le (min_le_right (c / 2) (k / 2))
    rw [Real.dist_eq] at he
    linarith only [(abs_lt.mp he).2, hmid p hp.le, hk]

/-- The reserve and the middle sign for the cutoff extension of the original
primitive. Equality of the exterior derivatives holds at the wall as well. -/
theorem TameWallGeometry.exists_relativeSmoothing_outer_middle_of_cutoff
    (g : TameWallGeometry) (j : TameOrthogonalComplex)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    {A Ab : V → One} {G : V → PoleTwoForm} {U W : Set V}
    (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U)
    (hAdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U)
    (hW : IsOpen W) (hAb : ContDiffOn ℝ ∞ Ab W) (hWdom : closedBall 0 g.radius ⊆ W)
    (htame : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0,
      0 < extDeriv A x ![v,g.J x v])
    (hG : EqOn G (extDeriv A) (roundShell 0 g.radius))
    (hcut : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) g.radius),
      5 * g.radius / 8 ≤ ‖y‖ → G y = extDeriv Ab y)
    (hcollar : EqOn Ab A {x | g.radius / 2 ≤ ‖x‖}) :
    ∃ s c : ℝ, 0 < s ∧ s < g.radius ∧ 0 < c ∧
      (∀ T : TameWallTest g, 1 / 2 ≤ T.measure.real (tameWallOuterLines g s)) ∧
      ∀ δ : ℝ, 0 < δ → δ < s → ∀ᶠ ε in 𝓝[>] (0 : ℝ),
        (∀ p ∈ tameWallOuterLines g s,
          c / 2 ≤ g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p) ∧
        (∀ p : TameWallLine g, δ < ‖p.point‖ → ‖p.point‖ < s →
          0 ≤ g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p) := by
  have hShell : MeasurableSet (roundShell 0 g.radius) :=
    ((isOpen_lt continuous_const continuous_norm).inter
      (isOpen_lt continuous_norm continuous_const)).measurableSet
  have hF := (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hAdom
  have hsource : roundShell 0 g.radius ⊆ W :=
    fun _ hx => hWdom (mem_closedBall_zero_iff.mpr hx.2.le)
  have hd := (DifferentialForm.contDiffOn_extDeriv_infty Ab hAb hW).continuousOn.mono hsource
  have hGF : G =ᵐ[volume.restrict (roundShell 0 g.radius)] extDeriv A :=
    (ae_restrict_mem (μ := volume) hShell).mono fun _ hx => hG hx
  refine g.exists_relativeSmoothing_outer_middle j href hJ
    (by linarith [g.radius_pos]) hF htame hd hGF hcut ?_
  intro x _ hx
  have hx' : g.radius / 2 < ‖x‖ := by linarith [g.radius_pos]
  have he : Ab =ᶠ[𝓝 x] A := by
    filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hx'] with y hy
    exact hcollar hy.le
  exact he.extDeriv_eq

end SmoothPoincare.QAF
