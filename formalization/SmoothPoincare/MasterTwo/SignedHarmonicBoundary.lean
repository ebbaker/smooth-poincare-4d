import SmoothPoincare.MasterTwo.SignedKernelHarmonicMean
import SmoothPoincare.MasterTwo.SignedKernelShell
import Mathlib.MeasureTheory.Measure.OpenPos

/-! # Harmonic signed lower bounds on a Euclidean chart domain

M2F-03-E03 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
-/

noncomputable section

open MeasureTheory Metric Set
open scoped ENNReal RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

/-- A local ball mean, together with a pointwise lower bound equal to the center value,
forces the scalar to equal that value on the ball. -/
private theorem eqOn_ball_of_min_and_volume_mean {x : BallKernelSpace} {r : ℝ}
    {f : BallKernelSpace → ℝ} (hc : ContinuousOn f (closedBall x r))
    (hmin : ∀ z ∈ ball x r, f x ≤ f z)
    (hmean : (∫ z in ball x r, f z) = (volume : Measure BallKernelSpace).real (ball x r) * f x) :
    EqOn f (fun _ => f x) (ball x r) := by
  let μ := (volume : Measure BallKernelSpace).restrict (ball x r)
  have hi : Integrable f μ :=
    (hc.integrableOn_compact (isCompact_closedBall x r)).mono_set ball_subset_closedBall
  have hconst : Integrable (fun _ : BallKernelSpace => f x) μ := by
    let : IsFiniteMeasure μ := ⟨by
      rw [Measure.restrict_apply_univ]
      exact measure_ball_lt_top⟩
    exact integrable_const _
  have hnonneg : 0 ≤ᵐ[μ] (fun z => f z - f x) := by
    filter_upwards [ae_restrict_mem (μ := (volume : Measure BallKernelSpace)) measurableSet_ball]
      with z hz using sub_nonneg.mpr (hmin z hz)
  have hzero : (∫ z, (f z - f x) ∂μ) = 0 := by
    rw [integral_sub hi hconst]
    change (∫ z in ball x r, f z) - (∫ _ in ball x r, f x) = 0
    rw [hmean, setIntegral_const, smul_eq_mul, sub_self]
  have hae := (integral_eq_zero_iff_of_nonneg_ae hnonneg (hi.sub hconst)).mp hzero
  have hEq : f =ᵐ[μ] fun _ => f x := by
    filter_upwards [hae] with z hz using sub_eq_zero.mp hz
  exact Measure.eqOn_open_of_ae_eq hEq isOpen_ball (hc.mono ball_subset_closedBall) continuousOn_const

/-- The weak harmonic minimum principle on the closure of a bounded open Euclidean
four-dimensional domain. The same bound holds across all components. -/
theorem harmonic_le_on_closure_of_le_on_frontier {Ω : Set BallKernelSpace}
    (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω) {f : BallKernelSpace → ℝ}
    (hf : InnerProductSpace.HarmonicOnNhd f Ω) (hc : ContinuousOn f (closure Ω))
    {m : ℝ} (hm : ∀ x ∈ frontier Ω, m ≤ f x) :
    ∀ x ∈ closure Ω, m ≤ f x := by
  intro z hz
  by_contra! hlt
  have hcompact : IsCompact (closure Ω) := hb.isCompact_closure
  obtain ⟨x, hx, hxMin⟩ := hcompact.exists_isMinOn ⟨z, hz⟩ hc
  have hxlt : f x < m := (hxMin hz).trans_lt hlt
  let A := closure Ω ∩ f ⁻¹' {f x}
  have hxA : x ∈ A := ⟨hx, rfl⟩
  have hAΩ : A ⊆ Ω := by
    intro y hy
    by_contra hyΩ
    have hyFront : y ∈ frontier Ω := by
      rw [hΩ.frontier_eq]
      exact ⟨hy.1, hyΩ⟩
    have hyEq : f y = f x := hy.2
    exact (not_lt_of_ge (hm y hyFront)) (hyEq ▸ hxlt)
  have hAclosed : IsClosed A := hc.preimage_isClosed_of_isClosed isClosed_closure isClosed_singleton
  have hAopen : IsOpen A := by
    apply Metric.isOpen_iff.mpr
    intro y hy
    obtain ⟨R, hR, hRΩ⟩ := Metric.isOpen_iff.mp hΩ y (hAΩ hy)
    let r := R / 2
    have hr : 0 < r := half_pos hR
    have hrR : r < R := half_lt_self hR
    have hsub : closedBall y r ⊆ closure Ω := (closedBall_subset_ball hrR).trans
      (hRΩ.trans subset_closure)
    have hyEq : f y = f x := hy.2
    have hyMin : ∀ u ∈ ball y r, f y ≤ f u := fun u hu =>
      hyEq.symm ▸ hxMin (hsub (ball_subset_closedBall hu))
    have hmean := harmonicBall_volume_mean (hf.mono hRΩ) (show r ∈ Ioo 0 R from ⟨hr, hrR⟩)
    have hconst := eqOn_ball_of_min_and_volume_mean (hc.mono hsub) hyMin hmean
    exact ⟨r, hr, fun u hu => ⟨hsub (ball_subset_closedBall hu), (hconst hu).trans hyEq⟩⟩
  have hAll : A = univ := IsClopen.eq_univ ⟨hAclosed, hAopen⟩ ⟨x, hxA⟩
  have hAcompact : IsCompact A := hcompact.of_isClosed_subset hAclosed inter_subset_left
  rw [hAll] at hAcompact
  exact not_compactSpace_iff.mpr (inferInstance : NoncompactSpace BallKernelSpace)
    (isCompact_univ_iff.mp hAcompact)

/-- The signed estimate for the whole closure in one chart. The test vector is fixed
on the domain, and harmonicity is imposed on an open chart region containing both
the closure and the open test balls centered on its frontier. -/
theorem quarticBallKernel_open_harmonic_signed_closure_lowerBound
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {ℓ η E H : ℝ} (hℓ : 0 < ℓ) {S Ω U : Set BallKernelSpace} (hS : MeasurableSet S)
    (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω) (hDomain : closure Ω ⊆ U)
    (hBalls : ∀ x ∈ frontier Ω, ball x ℓ ⊆ U)
    (hCover : ∀ x ∈ frontier Ω, ball x ℓ ⊆ S)
    {w Q : BallKernelSpace → V} {γ : V} (hγ : ‖γ‖ = 1)
    (hHarmonic : InnerProductSpace.HarmonicOnNhd (fun z => ⟪w z, γ⟫) U)
    (hQ : MemLp Q 2 (volume.restrict S))
    (hR : MemLp (fun z => w z - Q z) 2 (volume.restrict S))
    (hE : Real.sqrt (∫ z in S, ‖w z - Q z‖ ^ 2) ≤ E)
    (hH : Real.sqrt (∫ z in S, ‖Q z‖ ^ 2) ≤ H)
    (net : Finset (frontier Ω)) (hne : net.Nonempty)
    (hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ η) :
    ∀ x ∈ closure Ω,
      net.inf' hne (fun y => quarticBallKernelShellMoment ℓ S (fun z => ⟪Q z, γ⟫) y) -
        (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * E -
        η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H ≤ ⟪w x, γ⟫ := by
  have hc := hHarmonic.contDiffOn.continuousOn
  apply harmonic_le_on_closure_of_le_on_frontier hΩ hb
    (hHarmonic.mono (subset_closure.trans hDomain)) (hc.mono hDomain)
  refine quarticBallKernel_signed_boundary_projection_lowerBound hℓ hS hCover hγ hQ hR
    hE hH (fun x hx => ?_) net hne hnet
  let B := ball x ℓ
  have hle : (volume : Measure BallKernelSpace).restrict B ≤ volume.restrict S :=
    Measure.restrict_mono_set _ (hCover x hx)
  have hW : MemLp w 2 (volume.restrict B) := by
    change MemLp (w - Q) 2 _ at hR
    simpa only [sub_add_cancel] using (hR.add hQ).mono_measure hle
  let : IsFiniteMeasure ((volume : Measure BallKernelSpace).restrict B) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_ball_lt_top⟩
  exact (quarticBallKernel_mean_of_integrable_volume_mean hℓ x
    ((hW.inner_const γ).integrable (by norm_num)) (fun _ hr =>
      harmonicBall_volume_mean (hHarmonic.mono (hBalls x hx)) hr)).2

/-- The closed-test-ball specialization. -/
theorem quarticBallKernel_harmonic_signed_closure_projection_lowerBound
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {ℓ η E H : ℝ} (hℓ : 0 < ℓ) {S Ω U : Set BallKernelSpace} (hS : MeasurableSet S)
    (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω) (hDomain : closure Ω ⊆ U)
    (hBalls : ∀ x ∈ frontier Ω, closedBall x ℓ ⊆ U)
    (hCover : ∀ x ∈ frontier Ω, ball x ℓ ⊆ S)
    {w Q : BallKernelSpace → V} {γ : V} (hγ : ‖γ‖ = 1)
    (hHarmonic : InnerProductSpace.HarmonicOnNhd (fun z => ⟪w z, γ⟫) U)
    (hQ : MemLp Q 2 (volume.restrict S))
    (hR : MemLp (fun z => w z - Q z) 2 (volume.restrict S))
    (hE : Real.sqrt (∫ z in S, ‖w z - Q z‖ ^ 2) ≤ E)
    (hH : Real.sqrt (∫ z in S, ‖Q z‖ ^ 2) ≤ H)
    (net : Finset (frontier Ω)) (hne : net.Nonempty)
    (hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ η) :
    ∀ x ∈ closure Ω,
      net.inf' hne (fun y => quarticBallKernelShellMoment ℓ S (fun z => ⟪Q z, γ⟫) y) -
        (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * E -
        η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H ≤ ⟪w x, γ⟫ :=  quarticBallKernel_open_harmonic_signed_closure_lowerBound hℓ hS hΩ hb hDomain
    (fun x hx => ball_subset_closedBall.trans (hBalls x hx)) hCover hγ hHarmonic hQ hR hE hH net hne hnet

/-- The chart's conformal measure and covariant two-form length formulas give the
Euclidean shell inputs to the closure estimate. The residual bound is global in
the supplied physical measure, and the trial bound uses its marked physical shell. -/
theorem quarticBallKernel_conformal_harmonic_signed_closure_lowerBound
    {X V : Type*} [MeasurableSpace X] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure X} {T : Set X} {S Ω U : Set BallKernelSpace}
    {chart : X → BallKernelSpace} (hChart : AEMeasurable chart (μ.restrict T))
    {ψ : BallKernelSpace → ℝ} (hψ : Measurable ψ)
    (hMeasure : Measure.map chart (μ.restrict T) = (volume.restrict S).withDensity
      (fun z => ENNReal.ofReal (Real.exp (4 * ψ z))))
    {ℓ η E H : ℝ} (hℓ : 0 < ℓ) (hS : MeasurableSet S)
    (hΩ : IsOpen Ω) (hb : Bornology.IsBounded Ω) (hDomain : closure Ω ⊆ U)
    (hBalls : ∀ x ∈ frontier Ω, closedBall x ℓ ⊆ U)
    (hCover : ∀ x ∈ frontier Ω, ball x ℓ ⊆ S)
    {w Q : BallKernelSpace → V} {γ : V} (hγ : ‖γ‖ = 1)
    (hHarmonic : InnerProductSpace.HarmonicOnNhd (fun z => ⟪w z, γ⟫) U)
    (hQ : AEStronglyMeasurable Q (volume.restrict S))
    (hR : AEStronglyMeasurable (fun z => w z - Q z) (volume.restrict S))
    {residualEnergy trialEnergy : X → ℝ}
    (hResidual : ∀ᵐ x ∂μ.restrict T,
      residualEnergy x = Real.exp (-(4 * ψ (chart x))) * ‖w (chart x) - Q (chart x)‖ ^ 2)
    (hTrial : ∀ᵐ x ∂μ.restrict T,
      trialEnergy x = Real.exp (-(4 * ψ (chart x))) * ‖Q (chart x)‖ ^ 2)
    (hRint : Integrable residualEnergy μ) (hRnonneg : 0 ≤ᵐ[μ] residualEnergy)
    (hQint : IntegrableOn trialEnergy T μ)
    (hE : Real.sqrt (∫ x, residualEnergy x ∂μ) ≤ E)
    (hH : Real.sqrt (∫ x in T, trialEnergy x ∂μ) ≤ H)
    (net : Finset (frontier Ω)) (hne : net.Nonempty)
    (hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ η) :
    ∀ x ∈ closure Ω,
      net.inf' hne (fun y => quarticBallKernelShellMoment ℓ S (fun z => ⟪Q z, γ⟫) y) -
        (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * E -
        η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H ≤ ⟪w x, γ⟫ := by
  have hRes := signedShell_conformalEnergy hChart hψ hMeasure hR hResidual hRint.integrableOn
  have hTr := signedShell_conformalEnergy hChart hψ hMeasure hQ hTrial hQint
  refine quarticBallKernel_harmonic_signed_closure_projection_lowerBound hℓ hS hΩ hb hDomain
    hBalls hCover hγ hHarmonic hTr.1 hRes.1 ?_ ?_ net hne hnet
  · rw [hRes.2]
    exact (Real.sqrt_le_sqrt (setIntegral_le_integral hRint hRnonneg)).trans hE
  · rw [hTr.2]
    exact hH

end SmoothPoincare.MasterTwo
