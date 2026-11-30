import SmoothPoincare.MasterTwo.ScalarDivergenceCutoff
import SmoothPoincare.MasterTwo.ScalarDirichletLift
import SmoothPoincare.MasterTwo.ScalarTestDuality

/-! # First weak derivatives of a distributional scalar solution

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 01ac1ed919b0. The auxiliary Dirichlet problem has zero trace. The
distributional solution has only an outer-ball square-integrability assumption.
-/
noncomputable section

open Set MeasureTheory Filter DeGiorgi
open DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open DifferentialGeometry.Integral.L2
open scoped ContDiff Topology BigOperators ENNReal

namespace SmoothPoincare.MasterTwo

variable {d : ℕ} [NeZero d]
local notation "V" => EuclideanSpace ℝ (Fin d)
local notation "eᵢ" => fun i : Fin d => EuclideanSpace.single i (1 : ℝ)

private theorem integral_norm_mul_norm_bound {α F : Type*} [MeasurableSpace α]
    [NormedAddCommGroup F] {μ : Measure α} {u : α → ℝ} {v : α → F}
    (hu : MemLp u 2 μ) (hv : MemLp v 2 μ) :
    ∫ x, ‖u x‖ * ‖v x‖ ∂μ ≤ (eLpNorm u 2 μ).toReal * (eLpNorm v 2 μ).toReal := by
  have h := abs_integral_mul_le_eLpNorm_two hu.norm hv.norm
  rw [eLpNorm_norm _ hu.aestronglyMeasurable, eLpNorm_norm _ hv.aestronglyMeasurable] at h
  exact (le_abs_self _).trans h

private theorem error_pairing_bound {α F : Type*} [MeasurableSpace α]
    [NormedAddCommGroup F] {μ : Measure α} {u v b : α → ℝ} {G : α → F} {C : ℝ}
    (hu : MemLp u 2 μ) (hv : MemLp v 2 μ) (hG : MemLp G 2 μ) (hC : 0 ≤ C)
    (hb : ∀ᵐ x ∂μ, |b x| ≤ C * (‖v x‖ + ‖G x‖)) :
    |∫ x, u x * b x ∂μ| ≤
      C * (eLpNorm u 2 μ).toReal * ((eLpNorm v 2 μ).toReal + (eLpNorm G 2 μ).toReal) := by
  have h₁ : Integrable (fun x => ‖u x‖ * ‖v x‖) μ := hu.norm.integrable_mul hv.norm
  have h₂ : Integrable (fun x => ‖u x‖ * ‖G x‖) μ := hu.norm.integrable_mul hG.norm
  have h := norm_integral_le_of_norm_le ((h₁.add h₂).const_mul C)
    (f := fun x => u x * b x) (by
      filter_upwards [hb] with x hx
      rw [norm_mul, Real.norm_eq_abs (b x)]
      calc
        _ ≤ ‖u x‖ * (C * (‖v x‖ + ‖G x‖)) := by gcongr
        _ = _ := by change _ = C * (_ + _); ring)
  simp only [Pi.add_apply] at h
  rw [Real.norm_eq_abs, integral_const_mul, integral_add h₁ h₂] at h
  refine h.trans ?_
  rw [mul_assoc, mul_add (eLpNorm u 2 μ).toReal]
  exact mul_le_mul_of_nonneg_left
    (add_le_add (integral_norm_mul_norm_bound hu hv) (integral_norm_mul_norm_bound hu hG)) hC

/-- Transposition on nested balls for a smooth symmetric elliptic coefficient.
The smooth extension B is used only on the outer ball. There is no boundary
condition or weak derivative assumption on u. -/
theorem scalar_memW1p_on_nested_balls (hd : 2 ≤ d) (B : SmoothEllipticBilinearForm d univ)
    {z : V} {r R : ℝ} (hr : 0 < r) (hgap : r < R) (A : EllipticCoeff d (Metric.ball z R))
    {ρ : ℝ} (hρ : 0 < ρ) (hcoeff : ∀ x ∈ Metric.ball z R, ∀ i j, A.a x i j = ρ * B.a x i j)
    {u : V → ℝ} (hu : MemLp u 2 (volume.restrict (Metric.ball z R)))
    (htest : ∀ φ : V → ℝ, IsSmoothTestOn (Metric.ball z R) φ →
      (∫ x in Metric.ball z R, u x * scalarDivergence B.a φ x) = 0) :
    MemW1p 2 u (Metric.ball z r) := by
  let Ω := Metric.ball z R
  let t := (r + R)/2
  let U := Metric.ball z t
  let χ : ContDiffBump z := ⟨r, (r+t)/2, hr, by dsimp [t]; linarith⟩
  have hU : IsOpen U := Metric.isOpen_ball
  have hK : IsCompact (closure U) := (isCompact_closedBall z t).of_isClosed_subset
    isClosed_closure Metric.closure_ball_subset_closedBall
  have hsub : closure U ⊆ Ω := Metric.closure_ball_subset_closedBall.trans
    (Metric.closedBall_subset_ball (by dsimp [t]; linarith))
  have hUΩ : U ⊆ Ω := subset_closure.trans hsub
  have hinner : Metric.ball z r ⊆ U := Metric.ball_subset_ball (by dsimp [t]; linarith)
  have hχU : tsupport (⇑χ) ⊆ U := by
    rw [χ.tsupport_eq]
    apply Metric.closedBall_subset_ball
    dsimp [χ, t]; linarith
  have huU := hu.mono_measure (Measure.restrict_mono hUΩ le_rfl)
  obtain ⟨D, hD, hlift⟩ := scalar_dirichlet_lift hd Metric.isOpen_ball Metric.isBounded_ball
    hU hK hsub B A hρ hcoeff
  obtain ⟨C, hC, hcut⟩ := exists_scalar_divergence_cutoff_bound B χ.contDiff hK
  apply memW1p_two_of_testPartial_bound Metric.isOpen_ball
    (hu.mono_measure (Measure.restrict_mono (hinner.trans hUΩ) le_rfl))
  intro i
  refine ⟨C * (eLpNorm u 2 (volume.restrict U)).toReal * D, by positivity, ?_⟩
  intro ψ hs hc ht
  have hψΩ : IsSmoothTestOn Ω ψ := ⟨hs, hc, ht.trans (hinner.trans hUΩ)⟩
  obtain ⟨v, hv, hvL, hG, hbound, hP⟩ := hlift i ψ hψΩ
  let w := fun x => χ x * v x
  have hwU : tsupport w ⊆ U := tsupport_mul_subset_left.trans hχU
  have hw : ContDiff ℝ ∞ w := contDiff_iff_contDiffAt.mpr fun x => by
    by_cases hx : x ∈ U
    · exact χ.contDiff.contDiffAt.mul (hv.contDiffAt (hU.mem_nhds hx))
    · exact contDiffAt_const.congr_of_eventuallyEq
        (notMem_tsupport_iff_eventuallyEq.mp (fun h => hx (hwU h)))
  have htestw := htest w ⟨hw, χ.hasCompactSupport.mul_right, hwU.trans hUΩ⟩
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero Metric.isOpen_ball.measurableSet hUΩ
    (fun x hx => by rw [scalarDivergence_eq_zero_of_notMem_tsupport _ (fun h => hx.2 (hwU h)), mul_zero])] at htestw
  let Δψ (x : V) := fderiv ℝ ψ x (eᵢ i)
  have hout (x : V) (hx : x ∉ Metric.ball z r) : Δψ x = 0 := by
    simp [Δψ, fderiv_of_notMem_tsupport ℝ (fun h => hx (ht h))]
  have hχP (x : V) (hx : x ∈ U) : χ x * scalarDivergence B.a v x = Δψ x := by
    rw [show scalarDivergence B.a v x = Δψ x from hP x hx]
    by_cases h : x ∈ Metric.ball z r
    · rw [χ.one_of_mem_closedBall (Metric.ball_subset_closedBall h), one_mul]
    · simp [hout x h]
  have herr : ∀ᵐ x ∂volume.restrict U, |Δψ x - scalarDivergence B.a w x| ≤
      C * (‖v x‖ + ‖smoothGradField v x‖) := by
    filter_upwards [ae_restrict_mem hU.measurableSet] with x hx
    rw [abs_sub_comm, ← hχP x hx]
    exact hcut (subset_closure hx) ((hv.contDiffAt (hU.mem_nhds hx)).of_le (by simp))
  have hψi : Integrable (fun x => u x * Δψ x) (volume.restrict U) := by
    apply huU.integrable_mul (q := 2)
    exact (((hs.continuous_fderiv (by simp)).clm_apply continuous_const).memLp_of_hasCompactSupport
      (hc.fderiv_apply ℝ (eᵢ i))).restrict _
  have hwi : Integrable (fun x => u x * scalarDivergence B.a w x) (volume.restrict U) := by
    apply huU.integrable_mul (q := 2)
    have hcw : HasCompactSupport (scalarDivergence B.a w) :=
      HasCompactSupport.of_support_subset_isCompact χ.hasCompactSupport (by
        intro x hx
        by_contra hn
        exact hx (scalarDivergence_eq_zero_of_notMem_tsupport _ (fun h => hn (tsupport_mul_subset_left h))))
    exact ((scalarDivergence_continuous B hw).memLp_of_hasCompactSupport hcw).restrict _
  have hpair := error_pairing_bound huU hvL hG hC herr
  simp_rw [mul_sub] at hpair
  rw [integral_sub hψi hwi, htestw, sub_zero] at hpair
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hU.measurableSet hinner
    (fun x hx => by rw [hout x hx.2, mul_zero])] at hpair
  have hsu := (subset_tsupport ψ).trans ht
  rw [eLpNorm_restrict_eq_of_support_subset hs.continuous.aestronglyMeasurable
    (hsu.trans (hinner.trans hUΩ))] at hbound
  rw [eLpNorm_restrict_eq_of_support_subset hs.continuous.aestronglyMeasurable hsu]
  refine hpair.trans ?_
  rw [mul_assoc (C * _) D]
  exact mul_le_mul_of_nonneg_left hbound (by positivity)

end SmoothPoincare.MasterTwo
