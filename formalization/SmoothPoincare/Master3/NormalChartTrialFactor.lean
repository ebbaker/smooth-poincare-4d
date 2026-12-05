import DifferentialGeometry.Geometry.Exponential.GaussLemma.Basic
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.Smoothness
import DifferentialGeometry.Geometry.Metric.Distance.Topology
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import SmoothPoincare.Master3.NormalizedMetricSpinor

/-! # The metric normal-chart trial factor

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. Bounded E02 factor packet, configured gpt-6.2-sol / ultra;
independent serving telemetry unavailable. Input `7ec81814aea7`, Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.

This constructs the unnormalized metric factor from Master 3 §7.2 and
NMS `prop:wide` on every normalized background. The radial coordinate is the
actual Riemannian distance on the ball and the cutoff is the manuscript's `H`.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology
  DifferentialGeometry.Geometry.Riemannian
  DifferentialGeometry.Geometry.Riemannian.Exponential
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
open Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.Master3

universe u

variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "E₄" => EuclideanSpace ℝ (Fin 4)

/-- Leave room beyond the manuscript's enclosing radius `3d`. -/
def normalChartTrialRadius (b : NormalizedMetric M) (p : M.Carrier) : ℝ :=
  metricCoerciveExpRadius (I := 𝓡 4) b.val p / 4

theorem normalChartTrialRadius_pos (b : NormalizedMetric M) (p : M.Carrier) :
    0 < normalChartTrialRadius b p :=
  div_pos (metricCoerciveExpRadius_pos b.val p) (by norm_num)

theorem normalChartTrialRadius_buffer (b : NormalizedMetric M) (p : M.Carrier) :
    3 * normalChartTrialRadius b p < metricCoerciveExpRadius (I := 𝓡 4) b.val p := by
  have h := metricCoerciveExpRadius_pos b.val p
  unfold normalChartTrialRadius
  linarith

/-- The pinned orthonormal frame at `p` identifies its `b`-norm with the
coordinate norm. Gauss's lemma and minimizing radial segments identify that
norm with the actual distance to the center on the chart ball. -/
theorem normalChart_radialDist_eq_norm (b : NormalizedMetric M) (p : M.Carrier)
    {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := 𝓡 4) b.val p) :
    (riemannianEDistOf b.val p (framedExpMap b.val p z)).toReal = ‖z‖ := by
  have hzMetric : Real.sqrt
      (b.val.inner p (normalFrame b.val p z) (normalFrame b.val p z)) <
        metricCoerciveExpRadius (I := 𝓡 4) b.val p := by
    rwa [normalFrame_sqrt]
  rw [framedExpMap_apply, edist_exp_eq_radius_of_metric b.val p hzMetric,
    normalFrame_sqrt, ENNReal.toReal_ofReal (norm_nonneg z)]

private theorem raw_norm_lt_expMapC2Radius (b : NormalizedMetric M) (p : M.Carrier)
    {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := 𝓡 4) b.val p) :
    ‖(show E₄ from normalFrame b.val p z)‖ < expMapC2Radius (I := 𝓡 4) b.val p := by
  apply norm_lt_expMapC2Radius_of_sqrt_inner_lt b.val p
  simpa only [normalFrame_sqrt] using hz

private theorem framedChartAt_framedExpMap (b : NormalizedMetric M) (p : M.Carrier)
    {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := 𝓡 4) b.val p) :
    framedChartAt b.val p (framedExpMap b.val p z) = z := by
  have hsource : z ∈ (framedExpDiffeo b.val p).source := by
    rw [framedExp_source, mem_preimage, tangentSpaceModelContinuousLinearEquiv_apply]
    exact mem_expMapDiffeo_source_of_norm_lt_radius b.val p (raw_norm_lt_expMapC2Radius b p hz)
  rw [← framedExp_eq_expMap b.val p hsource]
  exact (framedExpDiffeo b.val p).left_inv hsource

/-- Every point at distance below the coercive radius has the same radius
as its genuine exponential normal coordinate, and that coordinate is smooth. -/
theorem normalChart_radialDist_eq_norm_chart (b : NormalizedMetric M) (p : M.Carrier)
    {x : M.Carrier}
    (hx : (riemannianEDistOf b.val p x).toReal < metricCoerciveExpRadius (I := 𝓡 4) b.val p) :
    (riemannianEDistOf b.val p x).toReal = ‖framedChartAt b.val p x‖ ∧
      ContMDiffAt (𝓡 4) 𝓘(ℝ, E₄) ∞ (framedChartAt b.val p) x := by
  obtain ⟨v, _, _, hvNorm, hxExp⟩ := metricBall_subset_normalBall_of_metric b.val p
    (riemannianEDistOf_ne_top b.val p x) hx
  let z : E₄ := (normalFrame b.val p).symm v
  have hv : normalFrame b.val p z = (show TangentSpace (𝓡 4) p from v) :=
    (normalFrame b.val p).apply_symm_apply v
  have hzNorm : ‖z‖ = (riemannianEDistOf b.val p x).toReal := by
    rw [← normalFrame_sqrt b.val p z, hv, hvNorm]
  have hz := hzNorm.trans_lt hx
  have hxFramed : x = framedExpMap b.val p z := by
    rw [framedExpMap_apply, hv]
    exact hxExp
  refine ⟨?_, ?_⟩
  · rw [hxFramed, framedChartAt_framedExpMap b p hz]
    exact normalChart_radialDist_eq_norm b p hz
  · rw [hxFramed]
    have hChart := normal_chart_at_cont_mdiff_at_infty b.val p (raw_norm_lt_expMapC2Radius b p hz)
    have hLinear : ContMDiff 𝓘(ℝ, E₄) 𝓘(ℝ, E₄) ∞
        (fun w : E₄ => (normalFrame b.val p).symm w) :=
      (normalFrame b.val p).symm.toContinuousLinearMap.contMDiff
    exact hLinear.contMDiffAt.comp _ hChart

private def radialCutoff (d ρ : ℝ) : ℝ :=
  1 - Real.smoothTransition ((ρ - d) / d)

private theorem radialCutoff_eq_one {d ρ : ℝ} (hd : 0 < d) (hρ : ρ ≤ d) :
    radialCutoff d ρ = 1 := by
  rw [radialCutoff, Real.smoothTransition.zero_of_nonpos
    (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hρ) hd.le), sub_zero]

private theorem radialCutoff_eq_zero {d ρ : ℝ} (hd : 0 < d) (hρ : 2 * d ≤ ρ) :
    radialCutoff d ρ = 0 := by
  rw [radialCutoff, Real.smoothTransition.one_of_one_le ((le_div_iff₀ hd).mpr (by linarith)),
    sub_self]

private def radialProfile (d r ρ : ℝ) : ℝ := 1 + radialCutoff d ρ * (r / (r ^ 2 + ρ ^ 2))

private theorem contDiff_radialProfile {d r : ℝ} (hd : 0 < d) (hr : 0 < r) :
    ContDiff ℝ ∞ (fun z : E₄ => radialProfile d r ‖z‖) := by
  have hCut : ContDiff ℝ ∞ (fun z : E₄ => radialCutoff d ‖z‖) := by
    rw [contDiff_iff_contDiffAt]
    intro z
    by_cases hz : z = 0
    · subst z
      apply (contDiffAt_const (c := (1 : ℝ))).congr_of_eventuallyEq
      filter_upwards [Metric.ball_mem_nhds (0 : E₄) hd] with w hw
      rw [Metric.mem_ball, dist_zero_right] at hw
      exact radialCutoff_eq_one hd hw.le
    · have hNorm : ContDiffAt ℝ ∞ (fun w : E₄ => ‖w‖) z := contDiffAt_norm ℝ hz
      have hArg := (hNorm.sub (contDiffAt_const (c := d))).div_const d
      exact contDiffAt_const.sub (Real.smoothTransition.contDiffAt.comp z hArg)
  have hSq : ContDiff ℝ ∞ (fun z : E₄ => ‖z‖ ^ 2) := contDiff_norm_sq ℝ
  have hDiv : ContDiff ℝ ∞ (fun z : E₄ => r / (r ^ 2 + ‖z‖ ^ 2)) :=
    contDiff_const.div (contDiff_const.add hSq) (fun z => by positivity)
  exact contDiff_const.add (hCut.mul hDiv)

/-- The unnormalized factor from NMS, with the original transition function
`H = Real.smoothTransition`. Its argument is the distance for `b`. -/
def normalChartTrialFactor (b : NormalizedMetric M) (p : M.Carrier) (r : ℝ)
    (x : M.Carrier) : ℝ :=
  radialProfile (normalChartTrialRadius b p) r (riemannianEDistOf b.val p x).toReal

/-- On the metric exponential chart the factor has the manuscript's radial formula. -/
theorem normalChartTrialFactor_in_chart (b : NormalizedMetric M) (p : M.Carrier)
    (r : ℝ) {z : E₄} (hz : ‖z‖ < metricCoerciveExpRadius (I := 𝓡 4) b.val p) :
    let d := normalChartTrialRadius b p
    normalChartTrialFactor b p r (framedExpMap b.val p z) =
      1 + (1 - Real.smoothTransition ((‖z‖ - d) / d)) * (r / (r ^ 2 + ‖z‖ ^ 2)) := by
  rw [normalChartTrialFactor, normalChart_radialDist_eq_norm b p hz]
  rfl

theorem normalChartTrialFactor_ge_one (b : NormalizedMetric M) (p : M.Carrier)
    {r : ℝ} (hr : 0 < r) (x : M.Carrier) : 1 ≤ normalChartTrialFactor b p r x := by
  unfold normalChartTrialFactor radialProfile radialCutoff
  exact le_add_of_nonneg_right (mul_nonneg
    (sub_nonneg.mpr (Real.smoothTransition.le_one _)) (by positivity))

theorem normalChartTrialFactor_on_core (b : NormalizedMetric M) (p : M.Carrier)
    (r : ℝ) {x : M.Carrier}
    (hx : (riemannianEDistOf b.val p x).toReal ≤ normalChartTrialRadius b p) :
    normalChartTrialFactor b p r x = 1 + r / (r ^ 2 + (riemannianEDistOf b.val p x).toReal ^ 2) := by
  rw [normalChartTrialFactor, radialProfile,
    radialCutoff_eq_one (normalChartTrialRadius_pos b p) hx, one_mul]

theorem normalChartTrialFactor_outside (b : NormalizedMetric M) (p : M.Carrier)
    (r : ℝ) {x : M.Carrier}
    (hx : 2 * normalChartTrialRadius b p ≤ (riemannianEDistOf b.val p x).toReal) :
    normalChartTrialFactor b p r x = 1 := by
  rw [normalChartTrialFactor, radialProfile,
    radialCutoff_eq_zero (normalChartTrialRadius_pos b p) hx, zero_mul, add_zero]

/-- Smooth at the center and across the outer cutoff. Beyond the normal
coordinate neighbourhood the factor is locally constant. -/
theorem normalChartTrialFactor_smooth (b : NormalizedMetric M) (p : M.Carrier)
    {r : ℝ} (hr : 0 < r) : ContMDiff (𝓡 4) 𝓘(ℝ) ∞ (normalChartTrialFactor b p r) := by
  let ρ := fun x : M.Carrier => (riemannianEDistOf b.val p x).toReal
  let d := normalChartTrialRadius b p
  let R := metricCoerciveExpRadius (I := 𝓡 4) b.val p
  have hρ : Continuous ρ := by
    let : PseudoMetricSpace M.Carrier := b.val.toPseudoMetricSpace
    exact continuous_const.dist continuous_id
  intro x
  by_cases hx : ρ x < R
  · have hs := (normalChart_radialDist_eq_norm_chart b p hx).2
    have hProfile := (contDiff_radialProfile (normalChartTrialRadius_pos b p) hr).contMDiff
    apply (hProfile.contMDiffAt.comp x hs).congr_of_eventuallyEq
    filter_upwards [(isOpen_lt hρ continuous_const).mem_nhds hx] with y hy
    change ρ y < R at hy
    have hRadius := (normalChart_radialDist_eq_norm_chart b p hy).1
    change radialProfile d r (ρ y) = radialProfile d r ‖framedChartAt b.val p y‖
    rw [show ρ y = ‖framedChartAt b.val p y‖ from hRadius]
  · have hxd : 2 * d < ρ x := by
      have hd := normalChartTrialRadius_pos b p
      have hbuf := normalChartTrialRadius_buffer b p
      change ¬ ρ x < metricCoerciveExpRadius b.val p at hx
      dsimp only [d]
      linarith [le_of_not_gt hx]
    apply (contMDiffAt_const (c := (1 : ℝ))).congr_of_eventuallyEq
    filter_upwards [(isOpen_lt continuous_const hρ).mem_nhds hxd] with y hy
    exact normalChartTrialFactor_outside b p r (le_of_lt hy)

end SmoothPoincare.Master3
