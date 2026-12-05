import SmoothPoincare.Master3.NormalChartTrialFactor
import SmoothPoincare.Variational.MarkedCapTestFactors

/-!
# Volume normalization of a smooth conformal trial

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex,
gpt-6.2-astra / ultra. F3-CHI-E02, checkout 7ec81814aea7, set 03 pins.
This realizes the metric normalization in NMS, concentration.tex, before
`eq:profile-ricci`, for each smooth positive factor on the original carrier.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry DifferentialGeometry.Integral.Measure DifferentialGeometry.Topology
  FirstOrderTwistor MeasureTheory
open scoped Manifold ContDiff

namespace SmoothPoincare.Master3

universe u
variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "I₄" => 𝓡 4
private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/-- The positive fourth root of the target volume divided by the fourth-power mass. -/
def conformalTrialNormalizer (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯) : ℝ :=
  Real.sqrt (Real.sqrt ((8 * Real.pi ^ 2 / 3) / capFactorVolume b.val f))

private theorem trialMass_pos (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) : 0 < capFactorVolume b.val f := by
  let μ := riemannianVolumeMeasure I₄ M.Carrier b.val
  let : IsFiniteMeasureOnCompacts μ := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b.val
  let : μ.IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure b.val
  obtain ⟨x⟩ := (inferInstance : Nonempty M.Carrier)
  exact (f.contMDiff.continuous.pow 4).integral_pos_of_hasCompactSupport_nonneg_nonzero
    (μ := μ) (x := x) (HasCompactSupport.of_compactSpace _) (fun y => (pow_pos (hf y) 4).le)
    (pow_pos (hf x) 4).ne'

theorem conformalTrialNormalizer_pos (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) : 0 < conformalTrialNormalizer b f :=
  Real.sqrt_pos.mpr (Real.sqrt_pos.mpr (div_pos (by positivity) (trialMass_pos b f hf)))

theorem conformalTrialNormalizer_fourth (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) :
    conformalTrialNormalizer b f ^ 4 * capFactorVolume b.val f = 8 * Real.pi ^ 2 / 3 := by
  have hm := trialMass_pos b f hf
  rw [show conformalTrialNormalizer b f ^ 4 = (conformalTrialNormalizer b f ^ 2) ^ 2 by ring]
  unfold conformalTrialNormalizer
  rw [Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt (div_nonneg (by positivity) hm.le),
    div_mul_cancel₀ _ hm.ne']

/-- Smooth log of the normalized positive factor. -/
def conformalTrialLog (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) : C^∞⟮I₄, M.Carrier; ℝ⟯ :=
  let a : C^∞⟮I₄, M.Carrier; ℝ⟯ := .const (conformalTrialNormalizer b f) * f
  ⟨fun x => Real.log (a x), fun x =>
    (Real.contDiffAt_log.2 (mul_pos (conformalTrialNormalizer_pos b f hf) (hf x)).ne').contMDiffAt.comp
      x a.contMDiff.contMDiffAt⟩

theorem exp_conformalTrialLog (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) (x : M.Carrier) :
    Real.exp (conformalTrialLog b f hf x) = conformalTrialNormalizer b f * f x :=
  Real.exp_log (mul_pos (conformalTrialNormalizer_pos b f hf) (hf x))

/-- The metric of the conformal trial on the original manifold, with its volume certificate. -/
def normalizedConformalTrial (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) : NormalizedMetric M := by
  let u := conformalTrialLog b f hf
  let g := conformalMetric b.val u
  refine ⟨g, ?_⟩
  let μ := riemannianVolumeMeasure I₄ M.Carrier g
  let : IsFiniteMeasureOnCompacts μ := riemannianVolumeMeasure_isFiniteMeasureOnCompacts g
  have hreal : capTestVolume g = 8 * Real.pi ^ 2 / 3 := by
    rw [capTestVolume_eq_capFactorVolume M.orientation.dimension_eq]
    unfold capFactorVolume
    change (∫ x, Real.exp (u x) ^ 4 ∂riemannianVolumeMeasure I₄ M.Carrier b.val) = _
    simp_rw [u, exp_conformalTrialLog, mul_pow]
    rw [integral_const_mul]
    exact conformalTrialNormalizer_fourth b f hf
  change μ Set.univ = _
  rw [← hreal]
  exact (ENNReal.ofReal_toReal (isCompact_univ.measure_lt_top (μ := μ)).ne).symm

theorem normalizedConformalTrial_inner (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) (x : M.Carrier) (v w : TangentSpace I₄ x) :
    (normalizedConformalTrial b f hf).val.inner x v w =
      (conformalTrialNormalizer b f * f x) ^ 2 * b.val.inner x v w := by
  change (conformalMetric b.val (conformalTrialLog b f hf)).inner x v w = _
  rw [conformalMetric_inner, ← exp_conformalTrialLog b f hf x, ← Real.exp_nat_mul]
  norm_num

/-- The normalized trial changes the physical volume measure by the fourth power. -/
theorem normalizedConformalTrial_volume (b : NormalizedMetric M) (f : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hf : ∀ x, 0 < f x) :
    riemannianVolumeMeasure I₄ M.Carrier (normalizedConformalTrial b f hf).val =
      (riemannianVolumeMeasure I₄ M.Carrier b.val).withDensity
        (fun x => ENNReal.ofReal ((conformalTrialNormalizer b f * f x) ^ 4)) := by
  change riemannianVolumeMeasure I₄ M.Carrier (conformalMetric b.val (conformalTrialLog b f hf)) = _
  rw [riemannianVolumeMeasure_conformalMetric, M.orientation.dimension_eq]
  congr 1
  funext x
  rw [← exp_conformalTrialLog b f hf x, ← Real.exp_nat_mul]

/-- The smooth wide-neck factor at positive scale, using the physical background distance. -/
def smoothNormalChartTrialFactor (b : NormalizedMetric M) (p : M.Carrier) {r : ℝ}
    (hr : 0 < r) : C^∞⟮I₄, M.Carrier; ℝ⟯ :=
  ⟨normalChartTrialFactor b p r, normalChartTrialFactor_smooth b p hr⟩

/-- The wide-neck metric at each positive scale, on the original normalized carrier. -/
def normalChartTrialMetric (b : NormalizedMetric M) (p : M.Carrier) {r : ℝ} (hr : 0 < r) :
    NormalizedMetric M :=
  normalizedConformalTrial b (smoothNormalChartTrialFactor b p hr)
    (fun x => zero_lt_one.trans_le (normalChartTrialFactor_ge_one b p hr x))

theorem normalChartTrialMetric_inner (b : NormalizedMetric M) (p : M.Carrier) {r : ℝ}
    (hr : 0 < r) (x : M.Carrier) (v w : TangentSpace I₄ x) :
    (normalChartTrialMetric b p hr).val.inner x v w =
      (conformalTrialNormalizer b (smoothNormalChartTrialFactor b p hr) *
        normalChartTrialFactor b p r x) ^ 2 * b.val.inner x v w :=
  normalizedConformalTrial_inner b (smoothNormalChartTrialFactor b p hr) _ x v w

end SmoothPoincare.Master3
