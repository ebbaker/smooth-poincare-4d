import SmoothPoincare.Master3.NormalizedMetricSpinor
import DifferentialGeometry.Analysis.Integration.Measure.ParamDensityComposition
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.Framed
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.Jacobian.Basic
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# Density estimates in the framed normal chart

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex,
gpt-6.2-astra / ultra. F3-CHI-E02, checkout 7ec81814aea7, set 03 pins.
The bound in NMS `prop:wide` must hold uniformly in the angular variable.
We use the parametric density of the orthonormally framed exponential and
divide by its value at the origin to convert model Haar to Euclidean volume.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Geometry.Riemannian.VolumeComparison
open Manifold Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.Master3

universe u
variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓡 4

/-- Ratio of the actual density in framed exponential coordinates to its central value. -/
def normalChartTrialJacobian (b : NormalizedMetric M) (p : M.Carrier) (z : E₄) : ℝ :=
  paramDensity b.val (framedExpDiffeo b.val p) z / paramDensity b.val (framedExpDiffeo b.val p) 0

private theorem trialJacobian_germ (b : NormalizedMetric M) (p : M.Carrier) :
    normalChartTrialJacobian b p =ᶠ[𝓝 0]
      fun z : E₄ => normalJacobian b.val p (normalFrame b.val p z) := by
  let Φ := expMapDiffeo b.val p
  let L : E₄ ≃L[ℝ] E₄ := (normalFrame b.val p).trans (tangentSpaceModelContinuousLinearEquiv p)
  have hsrc : ∀ᶠ z in 𝓝 (0 : E₄), z ∈ (framedExpDiffeo b.val p).source :=
    (framedExpDiffeo b.val p).open_source.mem_nhds (zero_mem_framedExp_source b.val p)
  have hd {v : E₄} (hv : v ∈ Φ.source) : MDifferentiableAt 𝓘(ℝ, E₄) I₄ Φ v :=
    (Φ.contMDiffOn_toFun.contMDiffAt (Φ.open_source.mem_nhds hv)).mdifferentiableAt (by simp)
  filter_upwards [hsrc] with z hz
  have h0 : (0 : E₄) ∈ Φ.source := zero_mem_expMapDiffeo_source b.val p
  exact paramDensity_ratio_comp_continuousLinearEquiv b.val L (hd hz) (hd h0)

private theorem trialJacobian_jet (b : NormalizedMetric M) (p : M.Carrier) :
    ContDiffAt ℝ ∞ (normalChartTrialJacobian b p) 0 ∧
    normalChartTrialJacobian b p 0 = 1 ∧ fderiv ℝ (normalChartTrialJacobian b p) 0 = 0 := by
  let L : E₄ ≃L[ℝ] E₄ := (normalFrame b.val p).trans (tangentSpaceModelContinuousLinearEquiv p)
  have he := trialJacobian_germ b p
  change normalChartTrialJacobian b p =ᶠ[𝓝 0] (normalJacobian b.val p) ∘ L at he
  have hj : ContDiffAt ℝ ∞ (normalJacobian b.val p) (L 0) := by
    rw [map_zero]; exact contDiffAt_normalJacobian_zero b.val p
  refine ⟨(hj.comp 0 L.contDiff.contDiffAt).congr_of_eventuallyEq he, ?_, ?_⟩
  · rw [he.eq_of_nhds, Function.comp_apply, map_zero, normalJacobian_zero]
  · rw [he.fderiv_eq, fderiv_comp 0 (hj.differentiableAt (by simp)) L.differentiableAt,
      map_zero, fderiv_normalJacobian_zero, ContinuousLinearMap.zero_comp]

/-- On one ball the smooth density differs from one quadratically, and the
operator norm of its derivative is at most linear in the physical radius. -/
theorem normalChartTrialJacobian_bounds (b : NormalizedMetric M) (p : M.Carrier) :
    ∃ δ > 0, ∃ C : ℝ, 0 ≤ C ∧ ∀ z : E₄, ‖z‖ < δ →
      1 / 2 ≤ normalChartTrialJacobian b p z ∧
      |normalChartTrialJacobian b p z - 1| ≤ C * ‖z‖ ^ 2 ∧
      ‖fderiv ℝ (normalChartTrialJacobian b p) z‖ ≤ C * ‖z‖ := by
  let J := normalChartTrialJacobian b p
  obtain ⟨hsm, h0, hd0⟩ := trialJacobian_jet b p
  change ContDiffAt ℝ ∞ J 0 at hsm
  change J 0 = 1 at h0
  change fderiv ℝ J 0 = 0 at hd0
  have hder : ContDiffAt ℝ 1 (fderiv ℝ J) 0 := hsm.fderiv_right (by simp)
  obtain ⟨K, S, hS, hL⟩ := hder.exists_lipschitzOnWith
  have hpos : ∀ᶠ z in 𝓝 (0 : E₄), 1 / 2 < J z :=
    hsm.continuousAt.eventually (lt_mem_nhds (by rw [h0]; norm_num))
  have hdiff := (hsm.of_le (show (1 : WithTop ℕ∞) ≤ ∞ by simp)).eventually (by simp)
  have hall : ∀ᶠ z in 𝓝 (0 : E₄), z ∈ S ∧ 1 / 2 < J z ∧ ContDiffAt ℝ 1 J z :=
    Filter.Eventually.and hS (hpos.and hdiff)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hall
  have hlocal {z : E₄} (hz : ‖z‖ < δ) : z ∈ S ∧ 1 / 2 < J z ∧ ContDiffAt ℝ 1 J z :=
    hball (Metric.mem_ball.mpr (by simpa only [dist_zero_right] using hz))
  have hbound {z : E₄} (hz : ‖z‖ < δ) : ‖fderiv ℝ J z‖ ≤ K * ‖z‖ := by
    have h := hL.dist_le_mul z (hlocal hz).1 0 (mem_of_mem_nhds hS)
    simpa [hd0] using h
  refine ⟨δ, hδ, K, K.coe_nonneg, ?_⟩
  intro z hz
  refine ⟨(hlocal hz).2.1.le, ?_, hbound hz⟩
  let B := Metric.closedBall (0 : E₄) ‖z‖
  have hnorm {w : E₄} (hw : w ∈ B) : ‖w‖ ≤ ‖z‖ := by simpa [B] using hw
  have hm := (convex_closedBall (0 : E₄) ‖z‖).norm_image_sub_le_of_norm_fderiv_le
    (f := J) (𝕜 := ℝ) (C := (K : ℝ) * ‖z‖)
    (fun w hw => (hlocal ((hnorm hw).trans_lt hz)).2.2.differentiableAt (by simp))
    (fun w hw => (hbound ((hnorm hw).trans_lt hz)).trans (mul_le_mul_of_nonneg_left
      (hnorm hw) K.coe_nonneg)) (Metric.mem_closedBall_self (norm_nonneg z))
    (show z ∈ B by simp [B])
  change |J z - 1| ≤ (K : ℝ) * ‖z‖ ^ 2
  simpa only [h0, Real.norm_eq_abs, sub_zero, pow_two, mul_assoc] using hm

set_option backward.isDefEq.respectTransparency false in
/-- The logarithmic derivative of the four-dimensional polar density along
each unit ray differs from 3/ρ by at most a constant times ρ. -/
theorem normalChartTrial_polarLogDerivative (b : NormalizedMetric M) (p : M.Carrier) :
    ∃ δ > 0, ∃ K : ℝ, 0 ≤ K ∧ ∀ (v : E₄), ‖v‖ = 1 → ∀ ρ ∈ Ioo (0 : ℝ) δ,
      |deriv (fun t : ℝ => Real.log (t ^ 3 * normalChartTrialJacobian b p (t • v))) ρ -
        3 / ρ| ≤ K * ρ := by
  let J := normalChartTrialJacobian b p
  obtain ⟨δ, hδ, C, hC, hbound⟩ := normalChartTrialJacobian_bounds b p
  have hs := (trialJacobian_jet b p).1.of_le (show (1 : WithTop ℕ∞) ≤ ∞ by simp)
  obtain ⟨ε, hε, hdiff⟩ := Metric.mem_nhds_iff.mp (hs.eventually (by simp))
  refine ⟨min δ ε, lt_min hδ hε, 2 * C, by positivity, ?_⟩
  intro v hv ρ hρ
  have hnorm : ‖ρ • v‖ = ρ := by rw [norm_smul, Real.norm_of_nonneg hρ.1.le, hv, mul_one]
  have hb := hbound (ρ • v) (hnorm.trans_lt (lt_of_lt_of_le hρ.2 (min_le_left _ _)))
  have hvε : ρ • v ∈ Metric.ball (0 : E₄) ε := by
    rw [Metric.mem_ball, dist_zero_right, hnorm]
    exact lt_of_lt_of_le hρ.2 (min_le_right _ _)
  have hreg : ContDiffAt ℝ 1 J (ρ • v) := hdiff hvε
  have hd := hreg.differentiableAt (by simp)
  have hdJ : HasDerivAt (fun t : ℝ => J (t • v)) ((fderiv ℝ J (ρ • v)) v) ρ := by
    simpa only [Function.comp_def, id_eq, one_smul] using
      hd.hasFDerivAt.comp_hasDerivAt ρ ((hasDerivAt_id ρ).smul_const v)
  have hJ : 0 < J (ρ • v) := lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1/2) hb.1
  have hlog := (((hasDerivAt_pow 3 ρ).mul hdJ).log (mul_pos (pow_pos hρ.1 3) hJ).ne').deriv
  simp only [Pi.mul_apply, Nat.cast_ofNat] at hlog
  change |deriv (fun t : ℝ => Real.log (t ^ 3 * J (t • v))) ρ - 3 / ρ| ≤ _
  rw [hlog, show (3 * ρ ^ (3 - 1) * J (ρ • v) + ρ ^ 3 * (fderiv ℝ J (ρ • v)) v) /
      (ρ ^ 3 * J (ρ • v)) - 3 / ρ = (fderiv ℝ J (ρ • v)) v / J (ρ • v) by
        field_simp [hρ.1.ne', hJ.ne']; ring]
  rw [abs_div, abs_of_pos hJ, div_le_iff₀ hJ]
  have h := (fderiv ℝ J (ρ • v)).le_opNorm v
  rw [Real.norm_eq_abs, hv, mul_one] at h
  have h' := hb.2.2
  rw [hnorm] at h'
  have hhalf : 1 / 2 ≤ J (ρ • v) := hb.1
  exact (h.trans h').trans (by nlinarith [mul_nonneg (mul_nonneg hC hρ.1.le) (sub_nonneg.mpr hhalf)])

end SmoothPoincare.Master3
