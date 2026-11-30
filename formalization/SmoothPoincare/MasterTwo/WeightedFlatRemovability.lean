import SmoothPoincare.MasterTwo.PoleData
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! # First-order cutoff error on the flat punctured four-ball

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The estimate uses the physical Lebesgue measure of the actual Euclidean annulus.
-/

noncomputable section

open MeasureTheory Set Filter Asymptotics
open scoped Topology ENNReal

namespace SmoothPoincare.MasterTwo

/-- The closed annulus supporting the derivative of a cutoff between ε and 2ε. -/
def flatCutoffAnnulus (ε : ℝ) : Set PoleModel :=
  {x | ε ≤ ‖x‖ ∧ ‖x‖ ≤ 2 * ε}

theorem measurableSet_flatCutoffAnnulus (ε : ℝ) : MeasurableSet (flatCutoffAnnulus ε) :=
  (continuous_norm.measurable) measurableSet_Icc

private theorem flatCutoffAnnulus_subset_closedBall (ε : ℝ) :
    flatCutoffAnnulus ε ⊆ Metric.closedBall 0 (2 * ε) := by
  intro x hx
  rw [Metric.mem_closedBall, dist_zero_right]
  exact hx.2

/-- Lebesgue volume of a Euclidean four-ball in the same model as the marked pole. -/
theorem volume_real_closedBall_poleModel (R : ℝ) (hR : 0 ≤ R) :
    volume.real (Metric.closedBall (0 : PoleModel) R) = (Real.pi ^ 2 / 2) * R ^ 4 := by
  rw [Measure.real_def, InnerProductSpace.volume_closedBall_of_dim_even
    (k := 2) (show Module.finrank ℝ PoleModel = 2 * 2 by simp [PoleModel])]
  norm_num [PoleModel, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal, hR]
  rw [ENNReal.toReal_ofReal (by positivity : 0 ≤ Real.pi ^ 2 / 2)]
  ring

private theorem volume_flatCutoffAnnulus_ne_top (ε : ℝ) :
    volume (flatCutoffAnnulus ε) ≠ ∞ :=
  ((measure_mono (flatCutoffAnnulus_subset_closedBall ε)).trans_lt
    (isCompact_closedBall (0 : PoleModel) (2 * ε)).measure_lt_top).ne

private theorem rpow_le_annular_bound {ε t a : ℝ} (hε : 0 < ε) (ht : ε ≤ t)
    (ht₂ : t ≤ 2 * ε) : t ^ a ≤ max 1 ((2 : ℝ) ^ a) * ε ^ a := by
  by_cases ha : 0 ≤ a
  · calc
      t ^ a ≤ (2 * ε) ^ a := Real.rpow_le_rpow (hε.le.trans ht) ht₂ ha
      _ = (2 : ℝ) ^ a * ε ^ a := Real.mul_rpow (by norm_num) hε.le
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_right _ _) (Real.rpow_nonneg hε.le _)
  · calc
      t ^ a ≤ ε ^ a := Real.rpow_le_rpow_of_nonpos hε ht (le_of_not_ge ha)
      _ = 1 * ε ^ a := (one_mul _).symm
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.rpow_nonneg hε.le _)

variable {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]

/-- Data of a controlled first-order cutoff error in the flat physical coordinates.
The norm of the error is bounded by the derivative norm times the coefficient
norm. A fixed symbol or test factor can be included in the coefficient bound. -/
structure FlatCutoffErrorBounds (u : PoleModel → E) (χ : ℝ → PoleModel → ℝ)
    (e : ℝ → PoleModel → F) (C K a ρ : ℝ) : Prop where
  C_nonneg : 0 ≤ C
  K_nonneg : 0 ≤ K
  radius_pos : 0 < ρ
  growth : ∀ x : PoleModel, 0 < ‖x‖ → ‖x‖ < ρ → ‖u x‖ ≤ C * ‖x‖ ^ a
  measurable_error : ∀ ε : ℝ, 0 < ε → 2 * ε < ρ →
    AEStronglyMeasurable (e ε) (volume.restrict (flatCutoffAnnulus ε))
  derivative_bound : ∀ ε : ℝ, 0 < ε → 2 * ε < ρ → ∀ x ∈ flatCutoffAnnulus ε,
    ‖fderiv ℝ (χ ε) x‖ ≤ K / ε
  error_bound : ∀ ε : ℝ, 0 < ε → 2 * ε < ρ → ∀ x ∈ flatCutoffAnnulus ε,
    ‖e ε x‖ ≤ ‖fderiv ℝ (χ ε) x‖ * ‖u x‖

/-- The integral norm of the cutoff error restricted to its transition annulus. -/
def flatCutoffErrorMass (e : ℝ → PoleModel → F) (ε : ℝ) : ℝ :=
  ∫ x in flatCutoffAnnulus ε, ‖e ε x‖

/-- The four-dimensional transition volume contributes ε⁴ and the cutoff derivative
costs ε⁻¹. The resulting estimate is valid for every real growth exponent. -/
theorem flatCutoffErrorMass_le {u : PoleModel → E} {χ : ℝ → PoleModel → ℝ}
    {e : ℝ → PoleModel → F} {C K a ρ : ℝ}
    (h : FlatCutoffErrorBounds u χ e C K a ρ) {ε : ℝ} (hε : 0 < ε) (hsmall : 2 * ε < ρ) :
    flatCutoffErrorMass e ε ≤ (8 * Real.pi ^ 2 * C * K * max 1 ((2 : ℝ) ^ a)) *
      ε ^ (a + 3) := by
  let B := (K / ε) * (C * (max 1 ((2 : ℝ) ^ a) * ε ^ a))
  have hB : 0 ≤ B := by
    have h₂ : 0 ≤ max 1 ((2 : ℝ) ^ a) := zero_le_one.trans (le_max_left _ _)
    have hC := h.C_nonneg
    have hK := h.K_nonneg
    unfold B
    positivity
  have hpoint (x : PoleModel) (hx : x ∈ flatCutoffAnnulus ε) : ‖e ε x‖ ≤ B := by
    have hεx : ε ≤ ‖x‖ := hx.1
    have hx₂ : ‖x‖ ≤ 2 * ε := hx.2
    calc
      ‖e ε x‖ ≤ ‖fderiv ℝ (χ ε) x‖ * ‖u x‖ := h.error_bound ε hε hsmall x hx
      _ ≤ (K / ε) * ‖u x‖ :=
        mul_le_mul_of_nonneg_right (h.derivative_bound ε hε hsmall x hx) (norm_nonneg _)
      _ ≤ B := by
        refine mul_le_mul_of_nonneg_left ((h.growth x (hε.trans_le hεx)
          (hx₂.trans_lt hsmall)).trans ?_) (div_nonneg h.K_nonneg hε.le)
        exact mul_le_mul_of_nonneg_left (rpow_le_annular_bound hε hεx hx₂) h.C_nonneg
  have hmae : ∀ᵐ x ∂(volume : Measure PoleModel).restrict (flatCutoffAnnulus ε),
      ‖e ε x‖ ≤ B := (ae_restrict_mem (measurableSet_flatCutoffAnnulus ε)).mono hpoint
  have hconst : IntegrableOn (fun _ : PoleModel => B) (flatCutoffAnnulus ε) :=
    integrableOn_const (volume_flatCutoffAnnulus_ne_top ε)
  have he : IntegrableOn (fun x => ‖e ε x‖) (flatCutoffAnnulus ε) := by
    apply hconst.mono' (h.measurable_error ε hε hsmall).norm
    filter_upwards [hmae] with x hx
    rwa [Real.norm_of_nonneg (norm_nonneg _)]
  calc
    flatCutoffErrorMass e ε ≤ ∫ x in flatCutoffAnnulus ε, B :=
      integral_mono_ae he hconst hmae
    _ = volume.real (flatCutoffAnnulus ε) * B := by rw [setIntegral_const, smul_eq_mul]
    _ ≤ volume.real (Metric.closedBall (0 : PoleModel) (2 * ε)) * B := by
      exact mul_le_mul_of_nonneg_right
        (measureReal_mono (flatCutoffAnnulus_subset_closedBall ε)
          (isCompact_closedBall (0 : PoleModel) (2 * ε)).measure_lt_top.ne) hB
    _ = _ := by
      rw [volume_real_closedBall_poleModel (2 * ε) (by positivity)]
      have hpow : ε ^ (a + 3) = ε ^ a * ε ^ (3 : ℕ) := by
        rw [Real.rpow_add hε, show (3 : ℝ) = (3 : ℕ) from rfl, Real.rpow_natCast]
      rw [hpow]
      unfold B
      field_simp
      ring

private theorem flatCutoffErrorMass_nonneg (e : ℝ → PoleModel → F) (ε : ℝ) :
    0 ≤ flatCutoffErrorMass e ε :=
  integral_nonneg fun _ => norm_nonneg _

private theorem eventually_small_pos {ρ : ℝ} (hρ : 0 < ρ) :
    ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < ε ∧ 2 * ε < ρ := by
  filter_upwards [Ioo_mem_nhdsGT (show 0 < ρ / 2 by positivity)] with ε hε
  exact ⟨hε.1, by linarith [hε.2]⟩

theorem flatCutoffErrorMass_isBigO {u : PoleModel → E} {χ : ℝ → PoleModel → ℝ}
    {e : ℝ → PoleModel → F} {C K a ρ : ℝ}
    (h : FlatCutoffErrorBounds u χ e C K a ρ) :
    flatCutoffErrorMass e =O[𝓝[>] (0 : ℝ)] (fun ε => ε ^ (a + 3)) := by
  refine (IsBigOWith.of_bound (c := 8 * Real.pi ^ 2 * C * K * max 1 ((2 : ℝ) ^ a)) ?_).isBigO
  filter_upwards [eventually_small_pos h.radius_pos] with ε hε
  simpa only [Real.norm_eq_abs, abs_of_nonneg (flatCutoffErrorMass_nonneg e ε),
    abs_of_nonneg (Real.rpow_nonneg hε.1.le _)] using flatCutoffErrorMass_le h hε.1 hε.2

theorem flatCutoffErrorMass_tendsto_zero {u : PoleModel → E} {χ : ℝ → PoleModel → ℝ}
    {e : ℝ → PoleModel → F} {C K a ρ : ℝ}
    (h : FlatCutoffErrorBounds u χ e C K a ρ) (ha : -3 < a) :
    Tendsto (flatCutoffErrorMass e) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
  let A := 8 * Real.pi ^ 2 * C * K * max 1 ((2 : ℝ) ^ a)
  have ha' : 0 < a + 3 := by linarith
  have hc : ContinuousAt (fun ε : ℝ => A * ε ^ (a + 3)) 0 :=
    continuousAt_const.mul (Real.continuousAt_rpow_const 0 (a + 3) (.inr ha'.le))
  have hlim : Tendsto (fun ε : ℝ => A * ε ^ (a + 3)) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    have ht : Tendsto (fun ε : ℝ => A * ε ^ (a + 3)) (𝓝[>] (0 : ℝ))
        (𝓝 (A * (0 : ℝ) ^ (a + 3))) := hc.mono_left nhdsWithin_le_nhds
    simpa only [Real.zero_rpow ha'.ne', mul_zero] using ht
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim
  · exact Eventually.of_forall (flatCutoffErrorMass_nonneg e)
  · exact (eventually_small_pos h.radius_pos).mono fun _ hx => flatCutoffErrorMass_le h hx.1 hx.2

section WeakTesting

variable [NormedSpace ℝ F]

/-- Pass the weak identity for the cutoff tests to the original test.
Here `f` is the integrable uncut test integrand. The identity for each
cutoff and the support and derivative estimates for its product-rule
error are the operator-specific inputs. -/
theorem flatCutoff_weak_test {u : PoleModel → E} {χ : ℝ → PoleModel → ℝ}
    {e : ℝ → PoleModel → F} {C K a ρ : ℝ}
    (h : FlatCutoffErrorBounds u χ e C K a ρ) (ha : -3 < a)
    {f : PoleModel → F} (hf : Integrable f)
    (hχ : ∀ ε : ℝ, Measurable (χ ε))
    (hχ01 : ∀ (ε : ℝ) (x : PoleModel), 0 ≤ χ ε x ∧ χ ε x ≤ 1)
    (hχone : ∀ (ε : ℝ) (x : PoleModel), 0 < ε → 2 * ε < ‖x‖ → χ ε x = 1)
    (hsupp : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x ∉ flatCutoffAnnulus ε, e ε x = 0)
    (hcut : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      (∫ x, χ ε x • f x) + (∫ x, e ε x) = 0) :
    (∫ x, f x) = 0 := by
  have hmain : Tendsto (fun ε => ∫ x, χ ε x • f x) (𝓝[>] (0 : ℝ)) (𝓝 (∫ x, f x)) := by
    apply tendsto_integral_filter_of_dominated_convergence (fun x => ‖f x‖)
    · exact Eventually.of_forall fun ε => (hχ ε).aestronglyMeasurable.smul hf.aestronglyMeasurable
    · refine Eventually.of_forall fun ε => Eventually.of_forall fun x => ?_
      rw [norm_smul, Real.norm_of_nonneg (hχ01 ε x).1]
      exact mul_le_of_le_one_left (norm_nonneg _) (hχ01 ε x).2
    · exact hf.norm
    · filter_upwards [(volume : Measure PoleModel).ae_ne 0] with x hx
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_small_pos (norm_pos_iff.mpr hx)] with ε hε
      rw [hχone ε x hε.1 hε.2, one_smul]
  have herr_le : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ‖∫ x, e ε x‖ ≤ flatCutoffErrorMass e ε := by
    filter_upwards [hsupp] with ε he
    have heq : (∫ x, ‖e ε x‖) = flatCutoffErrorMass e ε := by
      rw [flatCutoffErrorMass, ← integral_indicator (measurableSet_flatCutoffAnnulus ε)]
      refine integral_congr_ae (Eventually.of_forall fun x => ?_)
      by_cases hx : x ∈ flatCutoffAnnulus ε
      · simp [hx]
      · simp [hx, he x hx]
    rw [← heq]
    exact norm_integral_le_integral_norm _
  have herrNorm : Tendsto (fun ε => ‖∫ x, e ε x‖) (𝓝[>] (0 : ℝ)) (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      (flatCutoffErrorMass_tendsto_zero h ha) (Eventually.of_forall fun _ => norm_nonneg _) herr_le
  have herr : Tendsto (fun ε => ∫ x, e ε x) (𝓝[>] (0 : ℝ)) (𝓝 0) :=
    tendsto_zero_iff_norm_tendsto_zero.mpr herrNorm
  have hzero : Tendsto (fun ε => (∫ x, χ ε x • f x) + (∫ x, e ε x))
      (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [hcut] with ε he
    exact he.symm
  simpa only [add_zero] using tendsto_nhds_unique (hmain.add herr) hzero

end WeakTesting

end SmoothPoincare.MasterTwo
