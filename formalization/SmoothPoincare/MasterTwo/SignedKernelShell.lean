import SmoothPoincare.MasterTwo.SignedKernelTranslation
import Mathlib.MeasureTheory.Function.L2Space

/-! # Signed comparison on a single Euclidean chart shell

M2F-03-E03 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
All kernel coefficients and moments use the same marked Euclidean chart and its volume.
-/

noncomputable section

open MeasureTheory Set
open scoped ENNReal RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private theorem quarticBallKernel_zero_of_radius_le {ℓ : ℝ} (hℓ : 0 < ℓ)
    {z : BallKernelSpace} (hz : ℓ ≤ ‖z‖) : quarticBallKernel ℓ z = 0 := by
  have hcut : 1 - ‖z‖ ^ 2 / ℓ ^ 2 ≤ 0 := by
    apply sub_nonpos.mpr
    rw [le_div_iff₀ (sq_pos_of_ne_zero hℓ.ne'), one_mul]
    exact pow_le_pow_left₀ hℓ.le hz 2
  simp [quarticBallKernel, max_eq_right hcut]

private theorem continuous_quarticBallKernel (ℓ : ℝ) : Continuous (quarticBallKernel ℓ) := by
  unfold quarticBallKernel
  fun_prop

private theorem quarticBallKernel_center_memLp {ℓ : ℝ} (hℓ : 0 < ℓ) (x : BallKernelSpace) :
    MemLp (fun z => quarticBallKernel ℓ (z - x)) 2 volume := by
  have hcontinuous : Continuous (fun z => quarticBallKernel ℓ (z - x)) :=
    (continuous_quarticBallKernel ℓ).comp (continuous_id.sub continuous_const)
  apply (memLp_two_iff_integrable_sq hcontinuous.aestronglyMeasurable).mpr
  apply (hcontinuous.pow 2).integrable_of_hasCompactSupport
  refine HasCompactSupport.intro (isCompact_closedBall x ℓ) fun z hz => ?_
  have hr : ℓ ≤ ‖z - x‖ := by
    rw [Metric.mem_closedBall, dist_eq_norm] at hz
    exact (lt_of_not_ge hz).le
  change quarticBallKernel ℓ (z - x) ^ 2 = 0
  simp [quarticBallKernel_zero_of_radius_le hℓ hr]

/-- The weighted integral over the whole chart coordinates only sees the shell if the
open kernel ball is contained in it. The quartic kernel vanishes on its cutoff sphere. -/
theorem quarticBallKernel_integral_eq_shell {ℓ : ℝ} (hℓ : 0 < ℓ) {S : Set BallKernelSpace}
    (hS : MeasurableSet S) {x : BallKernelSpace} (hx : Metric.ball x ℓ ⊆ S)
    (g : BallKernelSpace → ℝ) :
    (∫ z, quarticBallKernel ℓ (z - x) * g z) = ∫ z in S, quarticBallKernel ℓ (z - x) * g z := by
  rw [← integral_indicator hS]
  apply integral_congr_ae
  filter_upwards with z
  by_cases hz : z ∈ S
  · rw [indicator_of_mem hz]
  · have hr : ℓ ≤ ‖z - x‖ := by
      by_contra! h
      exact hz (hx (by rwa [Metric.mem_ball, dist_eq_norm]))
    simp [indicator_of_notMem hz, quarticBallKernel_zero_of_radius_le hℓ hr]

/-- The actual quartic test has unit mass on every measured shell containing its kernel ball. -/
theorem quarticBallKernel_shell_mass {ℓ : ℝ} (hℓ : 0 < ℓ) {S : Set BallKernelSpace}
    (hS : MeasurableSet S) {x : BallKernelSpace} (hx : Metric.ball x ℓ ⊆ S) :
    (∫ z in S, quarticBallKernel ℓ (z - x)) = 1 := by
  have hs := quarticBallKernel_integral_eq_shell hℓ hS hx (fun _ => 1)
  simp only [mul_one] at hs
  rw [← hs]
  simpa only [sub_eq_add_neg] using
    (integral_add_right_eq_self (quarticBallKernel ℓ) (-x)).trans (quarticBallKernel_mass hℓ)

/-- The moment of one trial scalar on the marked chart shell, centered at `x`. -/
def quarticBallKernelShellMoment (ℓ : ℝ) (S : Set BallKernelSpace)
    (q : BallKernelSpace → ℝ) (x : BallKernelSpace) : ℝ :=
  ∫ z in S, quarticBallKernel ℓ (z - x) * q z

private theorem abs_integral_mul_le {f g : BallKernelSpace → ℝ}
    (hf : MemLp f 2 volume) (hg : MemLp g 2 volume) :
    |∫ z, f z * g z| ≤ Real.sqrt (∫ z, f z ^ 2) * Real.sqrt (∫ z, g z ^ 2) := by
  have hf' : MemLp f (ENNReal.ofReal (2 : ℝ)) volume := by simpa using hf
  have hg' : MemLp g (ENNReal.ofReal (2 : ℝ)) volume := by simpa using hg
  calc
    _ ≤ ∫ z, ‖f z‖ * ‖g z‖ := by
      simpa only [norm_mul, Real.norm_eq_abs] using
        (norm_integral_le_integral_norm (fun z => f z * g z) :
          ‖∫ z, f z * g z‖ ≤ ∫ z, ‖f z * g z‖)
    _ ≤ _ := by
      simpa only [← Real.sqrt_eq_rpow, Real.rpow_two, Real.norm_eq_abs, sq_abs] using
        integral_mul_norm_le_Lp_mul_Lq Real.HolderConjugate.two_two hf' hg'

private theorem indicator_sq_integral {S : Set BallKernelSpace} (hS : MeasurableSet S)
    (g : BallKernelSpace → ℝ) :
    (∫ z, (S.indicator g z) ^ 2) = ∫ z in S, g z ^ 2 := by
  rw [← integral_indicator hS]
  apply integral_congr_ae
  filter_upwards with z
  by_cases hz : z ∈ S <;> simp [hz]

private theorem shellMoment_eq_indicator {ℓ : ℝ} {S : Set BallKernelSpace} (hS : MeasurableSet S)
    (g : BallKernelSpace → ℝ) (x : BallKernelSpace) :
    quarticBallKernelShellMoment ℓ S g x = ∫ z, quarticBallKernel ℓ (z - x) * S.indicator g z := by
  unfold quarticBallKernelShellMoment
  rw [← integral_indicator hS]
  apply integral_congr_ae
  filter_upwards with z
  by_cases hz : z ∈ S <;> simp [hz]

private theorem shellMoment_sub_trial {ℓ : ℝ} (hℓ : 0 < ℓ)
    {S : Set BallKernelSpace} (hS : MeasurableSet S) {q : BallKernelSpace → ℝ}
    (hq : MemLp q 2 (volume.restrict S)) (x y : BallKernelSpace) :
    |quarticBallKernelShellMoment ℓ S q x - quarticBallKernelShellMoment ℓ S q y| ≤
      dist x y * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * (Real.sqrt (∫ z in S, q z ^ 2)) := by
  have hq₀ := (memLp_indicator_iff_restrict hS).2 hq
  have hx := (quarticBallKernel_center_memLp hℓ x).integrable_mul hq₀
  have hy := (quarticBallKernel_center_memLp hℓ y).integrable_mul hq₀
  have hdiff := (quarticBallKernel_center_memLp hℓ x).sub (quarticBallKernel_center_memLp hℓ y)
  have hbound := abs_integral_mul_le hdiff hq₀
  rw [indicator_sq_integral hS] at hbound
  simp only [Pi.sub_apply] at hbound
  change Integrable (fun z => quarticBallKernel ℓ (z - x) * S.indicator q z) at hx
  change Integrable (fun z => quarticBallKernel ℓ (z - y) * S.indicator q z) at hy
  rw [shellMoment_eq_indicator hS q x, shellMoment_eq_indicator hS q y, ← integral_sub hx hy]
  simp only [← sub_mul]
  exact hbound.trans (mul_le_mul_of_nonneg_right (quarticBallKernel_centers_l2 hℓ x y).2
    (Real.sqrt_nonneg _))

private theorem shellMoment_sub_true {ℓ : ℝ} (hℓ : 0 < ℓ)
    {S : Set BallKernelSpace} (hS : MeasurableSet S) {f q : BallKernelSpace → ℝ}
    (hq : MemLp q 2 (volume.restrict S))
    (hr : MemLp (fun z => f z - q z) 2 (volume.restrict S)) (x : BallKernelSpace) :
    |quarticBallKernelShellMoment ℓ S f x - quarticBallKernelShellMoment ℓ S q x| ≤
      (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * (Real.sqrt (∫ z in S, (f z - q z) ^ 2)) := by
  have hf : MemLp f 2 (volume.restrict S) := by
    have hf' := hr.add hq
    convert hf' using 1
    ext z
    exact (sub_add_cancel (f z) (q z)).symm
  have hf₀ := (memLp_indicator_iff_restrict hS).2 hf
  have hq₀ := (memLp_indicator_iff_restrict hS).2 hq
  have hr₀ := (memLp_indicator_iff_restrict hS).2 hr
  have hk := quarticBallKernel_center_memLp hℓ x
  have hi_f := hk.integrable_mul hf₀
  have hi_q := hk.integrable_mul hq₀
  have hbound := abs_integral_mul_le hk hr₀
  rw [indicator_sq_integral hS] at hbound
  have hmoment : (∫ z, quarticBallKernel ℓ (z - x) ^ 2) =
      (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) ^ 2 := by
    calc
      _ = ∫ z, quarticBallKernel ℓ z ^ 2 := by
        simpa only [sub_eq_add_neg] using
          integral_add_right_eq_self (fun z => quarticBallKernel ℓ z ^ 2) (-x)
      _ = _ := by
        rw [quarticBallKernel_sq hℓ, div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 24 / 5)]
        ring
  rw [hmoment, Real.sqrt_sq (by positivity)] at hbound
  change Integrable (fun z => quarticBallKernel ℓ (z - x) * S.indicator f z) at hi_f
  change Integrable (fun z => quarticBallKernel ℓ (z - x) * S.indicator q z) at hi_q
  rw [shellMoment_eq_indicator hS f x, shellMoment_eq_indicator hS q x, ← integral_sub hi_f hi_q]
  have hsub : S.indicator (fun z => f z - q z) = S.indicator f - S.indicator q := by
    ext z
    by_cases hz : z ∈ S <;> simp [hz]
  rw [hsub] at hbound
  simp only [Pi.sub_apply] at hbound
  simpa only [← mul_sub] using hbound

/-- The complete boundary of one chart domain obeys the signed lower bound for the actual
quartic kernel. The single trial and its residual are square integrable on the same shell.
The mean of the true scalar is supplied over the full Euclidean coordinates, then restricted
to the shell using kernel support. -/
theorem quarticBallKernel_signed_boundary_lowerBound {ℓ η E H : ℝ} (hℓ : 0 < ℓ)
    {S Ω : Set BallKernelSpace} (hS : MeasurableSet S)
    (hCover : ∀ x ∈ frontier Ω, Metric.ball x ℓ ⊆ S)
    {f q : BallKernelSpace → ℝ}
    (hq : MemLp q 2 (volume.restrict S))
    (hr : MemLp (fun z => f z - q z) 2 (volume.restrict S))
    (hE : Real.sqrt (∫ z in S, (f z - q z) ^ 2) ≤ E)
    (hH : Real.sqrt (∫ z in S, q z ^ 2) ≤ H)
    (hMean : ∀ x ∈ frontier Ω, (∫ z, quarticBallKernel ℓ (z - x) * f z) = f x)
    (net : Finset (frontier Ω)) (hne : net.Nonempty)
    (hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ η) :
    ∀ x ∈ frontier Ω,
      net.inf' hne (fun y => quarticBallKernelShellMoment ℓ S q y) -
        (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * E -
        η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H ≤ f x := by
  intro x hx
  obtain ⟨y, hy, hxy⟩ := hnet x hx
  have hLower := Finset.inf'_le (fun y : frontier Ω => quarticBallKernelShellMoment ℓ S q y) hy
  have hMeanShell : quarticBallKernelShellMoment ℓ S f x = f x :=
    (quarticBallKernel_integral_eq_shell hℓ hS (hCover x hx) f).symm.trans (hMean x hx)
  have hResidual := shellMoment_sub_true hℓ hS hq hr x
  rw [hMeanShell] at hResidual
  have hTrial := shellMoment_sub_trial hℓ hS hq x y
  have hResidual' : quarticBallKernelShellMoment ℓ S q x - f x ≤
      (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * E := by
    rw [← abs_sub_comm] at hResidual
    exact (le_abs_self _).trans (hResidual.trans (mul_le_mul_of_nonneg_left hE (by positivity)))
  have hTrial' : quarticBallKernelShellMoment ℓ S q y - quarticBallKernelShellMoment ℓ S q x ≤
      η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H := by
    rw [← abs_sub_comm] at hTrial
    have hconst : 0 ≤ Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3) := by positivity
    calc
      _ ≤ _ := (le_abs_self _).trans hTrial
      _ ≤ dist x (y : BallKernelSpace) * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H :=
        mul_le_mul_of_nonneg_left hH (mul_nonneg dist_nonneg hconst)
      _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hxy hconst)
        ((Real.sqrt_nonneg _).trans hH)
  linarith

private theorem shell_projection_l2_le {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {S : Set BallKernelSpace} {v : BallKernelSpace → V} (hv : MemLp v 2 (volume.restrict S))
    {γ : V} (hγ : ‖γ‖ = 1) :
    Real.sqrt (∫ z in S, ⟪v z, γ⟫ ^ 2) ≤ Real.sqrt (∫ z in S, ‖v z‖ ^ 2) := by
  apply Real.sqrt_le_sqrt
  apply integral_mono (hv.inner_const γ).integrable_sq
    ((memLp_two_iff_integrable_sq_norm hv.aestronglyMeasurable).1 hv)
  intro z
  have hz := abs_real_inner_le_norm (v z) γ
  rw [hγ, mul_one] at hz
  change ⟪v z, γ⟫ ^ 2 ≤ ‖v z‖ ^ 2
  rw [← sq_abs ⟪v z, γ⟫]
  exact pow_le_pow_left₀ (abs_nonneg _) hz 2

/-- Version of the signed boundary estimate for one fixed Euclidean unit test vector.
The error and trial energy bounds are for the entire coefficient fields on the shell. -/
theorem quarticBallKernel_signed_boundary_projection_lowerBound
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {ℓ η E H : ℝ} (hℓ : 0 < ℓ) {S Ω : Set BallKernelSpace} (hS : MeasurableSet S)
    (hCover : ∀ x ∈ frontier Ω, Metric.ball x ℓ ⊆ S)
    {w Q : BallKernelSpace → V} {γ : V} (hγ : ‖γ‖ = 1)
    (hQ : MemLp Q 2 (volume.restrict S))
    (hR : MemLp (fun z => w z - Q z) 2 (volume.restrict S))
    (hE : Real.sqrt (∫ z in S, ‖w z - Q z‖ ^ 2) ≤ E)
    (hH : Real.sqrt (∫ z in S, ‖Q z‖ ^ 2) ≤ H)
    (hMean : ∀ x ∈ frontier Ω,
      (∫ z, quarticBallKernel ℓ (z - x) * ⟪w z, γ⟫) = ⟪w x, γ⟫)
    (net : Finset (frontier Ω)) (hne : net.Nonempty)
    (hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ η) :
    ∀ x ∈ frontier Ω,
      net.inf' hne (fun y => quarticBallKernelShellMoment ℓ S (fun z => ⟪Q z, γ⟫) y) -
        (Real.sqrt (24 / 5) / (Real.pi * ℓ ^ 2)) * E -
        η * (Real.sqrt (96 / 5) / (Real.pi * ℓ ^ 3)) * H ≤ ⟪w x, γ⟫ := by
  apply quarticBallKernel_signed_boundary_lowerBound hℓ hS hCover (hQ.inner_const γ) _ _ _
    hMean net hne hnet
  · simpa only [inner_sub_left] using hR.inner_const γ
  · simpa only [inner_sub_left] using (shell_projection_l2_le hR hγ).trans hE
  · exact (shell_projection_l2_le hQ hγ).trans hH

/-- The conformal volume factor and squared covariant two-form length factor cancel on one
chart shell. The physical chart supplies its measured pushforward and the coefficient
identification. The result gives both Euclidean shell `L²` membership and its physical energy. -/
theorem signedShell_conformalEnergy {X V : Type*} [MeasurableSpace X]
    [NormedAddCommGroup V] {μ : Measure X} {T : Set X} {S : Set BallKernelSpace}
    {chart : X → BallKernelSpace} (hChart : AEMeasurable chart (μ.restrict T))
    {ψ : BallKernelSpace → ℝ} (hψ : Measurable ψ)
    (hMeasure : Measure.map chart (μ.restrict T) = (volume.restrict S).withDensity
      (fun z => ENNReal.ofReal (Real.exp (4 * ψ z))))
    {v : BallKernelSpace → V} (hv : AEStronglyMeasurable v (volume.restrict S))
    {physicalEnergy : X → ℝ}
    (hPhysical : ∀ᵐ x ∂μ.restrict T,
      physicalEnergy x = Real.exp (-(4 * ψ (chart x))) * ‖v (chart x)‖ ^ 2)
    (hIntegrable : IntegrableOn physicalEnergy T μ) :
    MemLp v 2 (volume.restrict S) ∧
      (∫ z in S, ‖v z‖ ^ 2) = ∫ x in T, physicalEnergy x ∂μ := by
  let ρ : BallKernelSpace → ℝ≥0∞ := fun z => ENNReal.ofReal (Real.exp (4 * ψ z))
  let energy : BallKernelSpace → ℝ := fun z => Real.exp (-(4 * ψ z)) * ‖v z‖ ^ 2
  change Measure.map chart (μ.restrict T) = (volume.restrict S).withDensity ρ at hMeasure
  change physicalEnergy =ᵐ[μ.restrict T] energy ∘ chart at hPhysical
  have hρ : Measurable ρ := by dsimp [ρ]; fun_prop
  have hρfinite : ∀ᵐ z ∂volume.restrict S, ρ z < ∞ := by
    filter_upwards with z
    simp [ρ]
  have he_meas : AEStronglyMeasurable energy (Measure.map chart (μ.restrict T)) := by
    rw [hMeasure]
    apply AEStronglyMeasurable.mono_ac (withDensity_absolutelyContinuous _ _)
    have hscale : Measurable (fun z => Real.exp (-(4 * ψ z))) := by fun_prop
    exact hscale.aestronglyMeasurable.mul (hv.norm.pow 2)
  have he_int := (integrable_map_measure he_meas hChart).2 (hIntegrable.congr hPhysical)
  have he_eq : (fun z => (ρ z).toReal • energy z) = fun z => ‖v z‖ ^ 2 := by
    ext z
    simp only [ρ, energy, ENNReal.toReal_ofReal (Real.exp_pos _).le, smul_eq_mul,
      ← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]
  rw [hMeasure, integrable_withDensity_iff_integrable_smul' hρ hρfinite, he_eq] at he_int
  refine ⟨(memLp_two_iff_integrable_sq_norm hv).2 he_int, ?_⟩
  calc
    _ = ∫ z, energy z ∂Measure.map chart (μ.restrict T) := by
      rw [hMeasure, integral_withDensity_eq_integral_toReal_smul hρ hρfinite, he_eq]
    _ = ∫ x in T, energy (chart x) ∂μ := integral_map hChart he_meas
    _ = _ := integral_congr_ae hPhysical.symm

end SmoothPoincare.MasterTwo
