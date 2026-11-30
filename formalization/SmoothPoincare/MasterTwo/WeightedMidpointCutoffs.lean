import SmoothPoincare.MasterTwo.WeightedFlatRemovability
import SmoothPoincare.MasterTwo.WeightedMarkedWeakDomain

/-! # Two different cutoff errors at the common midpoint
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
These integral inequalities take the geometric Stokes or weak-test error
bound as input. They do not require pointwise elliptic decay. -/
noncomputable section
open Filter Set MeasureTheory
open scoped Topology
namespace SmoothPoincare.MasterTwo

/-- At weight −3/2 the radius powers on the value and derivative are reciprocal.
The signed Stokes error is dominated by their integrated energies. -/
theorem midpointStokesCutoff_bound {X V : Type*} [MeasurableSpace X] [NormedAddCommGroup V] [NormedSpace ℝ V]
    (μ : Measure X) (r a b : X → ℝ) (hpos : ∀ x, 0 < r x)
    (hE : Integrable (fun x => (a x)^2 / r x + r x * (b x)^2) μ)
    (E : X → V) (hE₀ : AEStronglyMeasurable E μ) {C R : ℝ} (hC : 0 ≤ C) (hR : 0 < R)
    (herr : ∀ᵐ x ∂μ, ‖E x‖ ≤ (C/R) * (a x * b x)) :
    ‖∫ x, E x ∂μ‖ ≤ (C / (2*R)) * ∫ x, (a x)^2 / r x + r x * (b x)^2 ∂μ := by
  let A := fun x => (a x)^2 / r x + r x * (b x)^2
  have hApr (x : X) : 2 * (a x * b x) ≤ A x := by
    dsimp [A]
    have hp := hpos x
    field_simp
    nlinarith [sq_nonneg (a x - r x * b x)]
  have hbnd : ∀ᵐ x ∂μ, ‖E x‖ ≤ (C / (2*R)) * A x := herr.mono fun x hx => hx.trans <| calc
    (C/R)*(a x*b x) = (C/(2*R))*(2*(a x*b x)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (hApr x) (by positivity)
  have hg := hE.const_mul (C/(2*R))
  have hi := hg.mono' hE₀ hbnd
  exact (norm_integral_le_integral_norm _).trans ((integral_mono_ae hi.norm hg hbnd).trans_eq (integral_const_mul ..))

/-- Nonnegative bulk energy below every radius is zero once its Stokes errors
are O(1/R). This applies separately to each compact sublevel. -/
theorem midpointStokes_bulk_zero (mass : ℝ → ℝ) (hm : Monotone mass) (hn : ∀ R, 0 ≤ mass R)
    (K : ℝ) (h : ∀ᶠ R in atTop, mass R ≤ K * R⁻¹) : ∀ R, mass R = 0 := by
  intro R
  apply le_antisymm _ (hn R)
  apply le_of_tendsto_of_tendsto (tendsto_const_nhds (x := mass R)) (b := atTop)
    (show Tendsto (fun t : ℝ => K * t⁻¹) atTop (𝓝 0) by simpa using tendsto_inv_atTop_zero.const_mul K)
  filter_upwards [eventually_ge_atTop R,h] with t ht hh
  exact (hm ht).trans hh

/-- Four-dimensional compact-pole cutoff. Weighted L² mass and annulus volume
growth suffice for O(√ε) weak error, including in a smooth chart with bounded density. -/
theorem midpointWeakCutoff_bound {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (μ : Measure PoleModel) (v : PoleModel → ℝ) (e : PoleModel → V) {ε K B : ℝ}
    (hε : 0 < ε) (hK : 0 ≤ K) (hv : Integrable (fun x => ‖x‖ * (v x)^2) μ)
    (hfin : μ (flatCutoffAnnulus ε) ≠ ⊤) (hvol : μ.real (flatCutoffAnnulus ε) ≤ B * ε^4)
    (he : AEStronglyMeasurable e (μ.restrict (flatCutoffAnnulus ε)))
    (herr : ∀ x ∈ flatCutoffAnnulus ε, ‖e x‖ ≤ (K/ε)*v x) :
    ‖∫ x in flatCutoffAnnulus ε, e x ∂μ‖ ≤
      (K/2) * Real.sqrt ε * ((∫ x, ‖x‖*(v x)^2 ∂μ) + B) := by
  let S := flatCutoffAnnulus ε
  let μS := μ.restrict S
  let A := fun x : PoleModel => ‖x‖*(v x)^2
  let c := (K/2) * Real.sqrt ε
  have hc : 0 ≤ c := by dsimp [c]; positivity
  have hin : ∀ᵐ x ∂μS, x ∈ S := ae_restrict_mem (measurableSet_flatCutoffAnnulus _)
  have hbnd : ∀ᵐ x ∂μS, ‖e x‖ ≤ c * (A x + (ε^4)⁻¹) := hin.mono fun x hx => by
    have hs := Real.sq_sqrt hε.le
    have hroot := Real.sqrt_pos.mpr hε
    have hYoung : 2*(v x)/ε ≤ Real.sqrt ε * (ε*(v x)^2 + (ε^4)⁻¹) := by
      have h2 := sq_nonneg (ε^2 * Real.sqrt ε * v x - 1)
      field_simp
      nlinarith [mul_nonneg hroot.le h2, hs, show (Real.sqrt ε)^3 = ε * Real.sqrt ε by rw [pow_succ,hs]]
    refine (herr x hx).trans ?_
    calc
      (K/ε)*v x = (K/2)*(2*v x/ε) := by ring
      _ ≤ (K/2)*(Real.sqrt ε * (ε*(v x)^2+(ε^4)⁻¹)) := mul_le_mul_of_nonneg_left hYoung (by positivity)
      _ ≤ c*(A x+(ε^4)⁻¹) := by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_right hx.1 (sq_nonneg (v x))) le_rfl) hc
  have : IsFiniteMeasure μS := ⟨by simpa [μS,S] using hfin.lt_top⟩
  have hA : Integrable A μS := hv.restrict
  have hcst : Integrable (fun _ : PoleModel => (ε^4)⁻¹) μS := integrable_const _
  have hi := (hA.add hcst).const_mul c
  have hei := hi.mono' he hbnd
  have hinteg := (norm_integral_le_integral_norm e).trans (integral_mono_ae hei.norm hi hbnd)
  change ‖∫ x, e x ∂μS‖ ≤ c * ((∫ x, A x ∂μ) + B)
  refine hinteg.trans ?_
  rw [integral_const_mul]
  simp only [Pi.add_apply,integral_add hA hcst,integral_const]
  apply mul_le_mul_of_nonneg_left _ hc
  apply add_le_add (setIntegral_le_integral hv (Eventually.of_forall fun x => mul_nonneg (norm_nonneg _) (sq_nonneg _)))
  change μS.real univ * (ε^4)⁻¹ ≤ B
  have hme : μS.real univ = μ.real S := by simp [μS,Measure.real_def]
  rw [hme,← div_eq_mul_inv,div_le_iff₀ (by positivity)]
  exact hvol

end SmoothPoincare.MasterTwo
