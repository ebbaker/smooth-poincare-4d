import SmoothPoincare.MasterTwo.BoundaryAction
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Topology.Instances.AddCircle.Real

/-! # A transverse tube bound on one physical boundary

M2F-06-E02 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The input is a supplied tube and measured inequalities for a single smooth exact gauge.
-/

noncomputable section

open MeasureTheory Set
open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo.BoundaryAction

abbrev TubeNormal := EuclideanSpace ℝ (Fin 2)
abbrev TubeAngle := AddCircle (2 * Real.pi)

/-- The coordinate domain of the tube is larger than the core used for Taylor's inequality. -/
structure TransverseTube (H : Type*) [TopologicalSpace H] where
  radius : ℝ
  radius_pos : 0 < radius
  chart : TubeAngle × Metric.ball (0 : TubeNormal) (3 * radius) → H
  chart_open : Topology.IsOpenEmbedding chart

namespace TransverseTube

variable {H : Type*} [TopologicalSpace H] (tube : TransverseTube H)

/-- The image of the strict radius-`r` disk is the open core. -/
def openCore : Set H :=
  tube.chart '' {p | ‖(p.2 : TubeNormal)‖ < tube.radius}

theorem isOpen_openCore : IsOpen tube.openCore :=
  tube.chart_open.isOpenMap _ (isOpen_lt
    (continuous_subtype_val.comp continuous_snd).norm continuous_const)

/-- Pull back the observable on the open coordinate disk. The extension is used only to
represent ordinary Euclidean derivatives at interior points of the coordinate disk. -/
def evaluation (u : H → ℝ) (θ : TubeAngle) (y : TubeNormal) : ℝ := by
  classical
  exact if hy : y ∈ Metric.ball (0 : TubeNormal) (3 * tube.radius) then
    u (tube.chart (θ, ⟨y, hy⟩))
  else 0

theorem evaluation_chart (u : H → ℝ) (θ : TubeAngle)
    (y : Metric.ball (0 : TubeNormal) (3 * tube.radius)) :
    tube.evaluation u θ y = u (tube.chart (θ, y)) := by
  simp [evaluation, y.property]

/-- The interface assigns the radial seam and the entire cutoff band to the complement. -/
theorem chart_mem_openCore_iff (θ : TubeAngle)
    (y : Metric.ball (0 : TubeNormal) (3 * tube.radius)) :
    tube.chart (θ, y) ∈ tube.openCore ↔ ‖(y : TubeNormal)‖ < tube.radius := by
  constructor
  · rintro ⟨⟨θ', y'⟩, hy', hchart⟩
    have h : y' = y := congrArg Prod.snd (tube.chart_open.injective hchart)
    exact h ▸ hy'
  · intro hy
    exact ⟨(θ, y), hy, rfl⟩

end TransverseTube

/-- Measured transverse and complementary bounds for the same boundary function. -/
structure TubeBounds {H : Type*} [TopologicalSpace H] (tube : TransverseTube H) (u : H → ℝ)
    (centerLower slope curvature exterior : ℝ) : Prop where
  transverse_smooth : ∀ θ, ContDiffOn ℝ 2 (tube.evaluation u θ)
    (Metric.ball (0 : TubeNormal) (3 * tube.radius))
  center_lower : ∀ θ, centerLower ≤ tube.evaluation u θ 0
  center_deriv_bound : ∀ θ, ‖fderiv ℝ (tube.evaluation u θ) 0‖ ≤ slope
  curvature_pos : 0 < curvature
  hessian_lower : ∀ θ y, ‖y‖ ≤ tube.radius → ∀ v : TubeNormal,
    curvature * ‖v‖ ^ 2 ≤ (fderiv ℝ (fderiv ℝ (tube.evaluation u θ)) y v) v
  exterior_lower : ∀ x ∉ tube.openCore, exterior ≤ u x

private theorem rayTaylor_lower {F F' F'' : ℝ → ℝ} {curvature : ℝ}
    (hF : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt F (F' t) t)
    (hF' : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt F' (F'' t) t)
    (hF'' : ∀ t ∈ Icc (0 : ℝ) 1, curvature ≤ F'' t) :
    F 0 + F' 0 + curvature / 2 ≤ F 1 := by
  have hzero : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have hone : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hslope (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : F' 0 + curvature * t ≤ F' t := by
    have h := (convex_Icc (0 : ℝ) 1).mul_sub_le_image_sub_of_le_deriv
      (fun t ht => (hF' t ht).continuousAt.continuousWithinAt)
      (fun t ht => (hF' t (interior_subset ht)).differentiableAt.differentiableWithinAt)
      (fun t ht => (hF' t (interior_subset ht)).deriv.symm ▸ hF'' t (interior_subset ht))
      0 hzero t ht ht.1
    simpa [sub_zero, le_sub_iff_add_le, add_comm] using h
  let G (t : ℝ) := F t - (F' 0 * t + curvature * t ^ 2 / 2)
  have hG (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      HasDerivAt G (F' t - (F' 0 + curvature * t)) t := by
    convert (hF t ht).sub (((hasDerivAt_id' t).const_mul (F' 0)).add
      ((((hasDerivAt_id' t).pow 2).const_mul curvature).div_const 2)) using 1
    ring
  have hmono : MonotoneOn G (Icc (0 : ℝ) 1) :=
    monotoneOn_of_deriv_nonneg (convex_Icc 0 1)
      (fun t ht => (hG t ht).continuousAt.continuousWithinAt)
      (fun t ht => (hG t (interior_subset ht)).differentiableAt.differentiableWithinAt)
      (fun t ht => by
        rw [(hG t (interior_subset ht)).deriv]
        exact sub_nonneg.mpr (hslope t (interior_subset ht)))
  have h := hmono hzero hone zero_le_one
  simp [G] at h
  linarith

private theorem quadratic_lower {centerLower slope curvature t : ℝ}
    (hcurvature : 0 < curvature) :
    centerLower - slope ^ 2 / (2 * curvature) ≤
      centerLower - slope * t + curvature * t ^ 2 / 2 := by
  apply (mul_le_mul_iff_of_pos_right (show 0 < 2 * curvature by positivity)).mp
  rw [sub_mul, div_mul_cancel₀ _ (by positivity : 2 * curvature ≠ 0)]
  nlinarith [sq_nonneg (curvature * t - slope)]

namespace TubeBounds

variable {H : Type*} [TopologicalSpace H] {tube : TransverseTube H} {u : H → ℝ}
  {centerLower slope curvature exterior : ℝ}

/-- Taylor along `t ↦ t • y` uses the transverse Hessian on the complete closed radius. -/
theorem transverse_lower (bounds : TubeBounds tube u centerLower slope curvature exterior)
    (θ : TubeAngle) (y : TubeNormal) (hy : ‖y‖ ≤ tube.radius) :
    centerLower - slope * ‖y‖ + curvature * ‖y‖ ^ 2 / 2 ≤ tube.evaluation u θ y := by
  let S := tube.evaluation u θ
  have hS : ContDiffOn ℝ 2 S (Metric.ball (0 : TubeNormal) (3 * tube.radius)) :=
    bounds.transverse_smooth θ
  have hDS : ContDiffOn ℝ 1 (fderiv ℝ S) (Metric.ball (0 : TubeNormal) (3 * tube.radius)) :=
    hS.fderiv_of_isOpen Metric.isOpen_ball (by norm_num)
  have hray (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : ‖t • y‖ ≤ tube.radius := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1]
    exact (mul_le_of_le_one_left (norm_nonneg y) ht.2).trans hy
  have hmem (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      t • y ∈ Metric.ball (0 : TubeNormal) (3 * tube.radius) := by
    rw [Metric.mem_ball, dist_zero_right]
    linarith [hray t ht, tube.radius_pos]
  have hline (t : ℝ) : HasDerivAt (fun s : ℝ => s • y) y t := by
    simpa using (hasDerivAt_id' t).smul_const y
  have hF (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      HasDerivAt (fun s : ℝ => S (s • y)) (fderiv ℝ S (t • y) y) t := by
    have h : DifferentiableAt ℝ S (t • y) :=
      (hS.contDiffAt (Metric.isOpen_ball.mem_nhds (hmem t ht))).differentiableAt (by norm_num)
    exact h.hasFDerivAt.comp_hasDerivAt t (hline t)
  have hF' (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      HasDerivAt (fun s : ℝ => fderiv ℝ S (s • y) y)
        (fderiv ℝ (fderiv ℝ S) (t • y) y y) t := by
    have h := ((hDS.contDiffAt (Metric.isOpen_ball.mem_nhds (hmem t ht))).differentiableAt
      (by norm_num)).hasFDerivAt.comp_hasDerivAt t (hline t)
    simpa only [Function.comp_apply, map_zero, add_zero] using
      h.clm_apply (hasDerivAt_const t y)
  have h := rayTaylor_lower hF hF'
    (fun t ht => bounds.hessian_lower θ (t • y) (hray t ht) y)
  simp only [zero_smul, one_smul] at h
  have hslope : |fderiv ℝ S 0 y| ≤ slope * ‖y‖ :=
    ((fderiv ℝ S 0).le_opNorm y).trans
      (mul_le_mul_of_nonneg_right (bounds.center_deriv_bound θ) (norm_nonneg y))
  linarith [bounds.center_lower θ, (abs_le.mp hslope).1]

/-- The complement estimate applies to every chart point on or beyond the core radius. -/
theorem cutoffBand_lower (bounds : TubeBounds tube u centerLower slope curvature exterior)
    (θ : TubeAngle) (y : Metric.ball (0 : TubeNormal) (3 * tube.radius))
    (hy : tube.radius ≤ ‖(y : TubeNormal)‖) : exterior ≤ u (tube.chart (θ, y)) :=
  bounds.exterior_lower _ fun h => not_lt_of_ge hy ((tube.chart_mem_openCore_iff θ y).mp h)

/-- A bound on the entire boundary, with the measured exterior included. -/
theorem pointwise_lower (bounds : TubeBounds tube u centerLower slope curvature exterior)
    (x : H) : min exterior (centerLower - slope ^ 2 / (2 * curvature)) ≤ u x := by
  by_cases hx : x ∈ tube.openCore
  · obtain ⟨⟨θ, y⟩, hy, rfl⟩ := hx
    change ‖(y : TubeNormal)‖ < tube.radius at hy
    have htaylor := bounds.transverse_lower θ y hy.le
    rw [tube.evaluation_chart] at htaylor
    exact (min_le_right _ _).trans ((quadratic_lower bounds.curvature_pos).trans htaylor)
  · exact (min_le_left _ _).trans (bounds.exterior_lower x hx)

end TubeBounds

/-- A quadratic ray attains both the Taylor polynomial and the square-completion bound
at an interior vertex whenever its measured slope and core radius allow that vertex. -/
theorem tubeQuadratic_sharp {centerLower slope curvature r : ℝ} (hslope : 0 ≤ slope)
    (hcurvature : 0 < curvature) (hvertex : slope / curvature < r) :
    let F (t : ℝ) := centerLower - slope * t + curvature * t ^ 2 / 2
    F 0 = centerLower ∧ (∀ t, HasDerivAt F (-slope + curvature * t) t) ∧
      (∀ t, HasDerivAt (fun s : ℝ => -slope + curvature * s) curvature t) ∧
      IsLeast (F '' Ico 0 r) (centerLower - slope ^ 2 / (2 * curvature)) := by
  dsimp only
  refine ⟨by ring, ?_, ?_, ?_, ?_⟩
  · intro t
    convert ((hasDerivAt_const t centerLower).sub ((hasDerivAt_id' t).const_mul slope)).add
      ((((hasDerivAt_id' t).pow 2).const_mul curvature).div_const 2) using 1
    ring
  · intro t
    simpa only [id, mul_one] using (((hasDerivAt_id' t).const_mul curvature).const_add (-slope))
  · refine ⟨slope / curvature, ⟨div_nonneg hslope hcurvature.le, hvertex⟩, ?_⟩
    field_simp
    ring
  · rintro _ ⟨t, _, rfl⟩
    exact quadratic_lower hcurvature

end SmoothPoincare.MasterTwo.BoundaryAction

namespace SmoothPoincare.MasterTwo

open BoundaryAction

variable {H : Type*} [MetricSpace H] [CompactSpace H] [Nonempty H]
  [MeasurableSpace H] [BorelSpace H]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]

omit [CompactSpace H] [Nonempty H] [MeasurableSpace H] [BorelSpace H] in
/-- The whole-boundary tube estimate bounds each raw segment in actual physical time
with the endpoint correction from the same global gauge. -/
theorem boundarySegmentAction_ge_tubeBound (D : PhysicalBoundary H)
    (f : C^∞⟮𝓡 3, H; ℝ⟯) (tube : TransverseTube H) {centerLower slope curvature exterior : ℝ}
    (bounds : TubeBounds tube (fun x => observable D x + generator D f x)
      centerLower slope curvature exterior) (T : ℝ) (hT : 0 ≤ T) (x : H) :
    min exterior (centerLower - slope ^ 2 / (2 * curvature)) * T + f x - f (D.flow T x) ≤
      segmentAction D.flow (observable D) T x := by
  let q := min exterior (centerLower - slope ^ 2 / (2 * curvature))
  have horbit : Continuous (fun t : ℝ => D.flow t x) :=
    D.flow.continuous continuous_id continuous_const
  have hg := ((observable_contMDiff D).continuous.comp horbit).intervalIntegrable (μ := volume) 0 T
  have hf := ((generator_continuous D f).comp horbit).intervalIntegrable (μ := volume) 0 T
  have hcorrected : T * q ≤
      segmentAction D.flow (fun y => observable D y + generator D f y) T x := by
    rw [← segmentAction_const D.flow q T x]
    exact intervalIntegral.integral_mono hT (continuous_const.intervalIntegrable 0 T)
      (hg.add hf) (fun t => bounds.pointwise_lower (D.flow t x))
  have hadd : segmentAction D.flow (fun y => observable D y + generator D f y) T x =
      segmentAction D.flow (observable D) T x + segmentAction D.flow (generator D f) T x :=
    intervalIntegral.integral_add hg hf
  rw [hadd, segmentAction_generator] at hcorrected
  change q * T + f x - f (D.flow T x) ≤ _
  linarith [mul_comm T q]

/-- The same measured tube and global gauge bound the attained least invariant mean. -/
theorem leastBoundaryAction_ge_tubeBound (D : PhysicalBoundary H)
    (f : C^∞⟮𝓡 3, H; ℝ⟯) (tube : TransverseTube H) {centerLower slope curvature exterior : ℝ}
    (bounds : TubeBounds tube (fun x => observable D x + generator D f x)
      centerLower slope curvature exterior) :
    min exterior (centerLower - slope ^ 2 / (2 * curvature)) ≤ leastAction D := by
  obtain ⟨μ, hμ⟩ := (leastBoundaryAction_eq_timeLimit_eq_gaugeSup D).1
  rw [← hμ, ← (gauge_segment_and_mean D f μ).2]
  have hg := (observable_contMDiff D).continuous.add (generator_continuous D f)
  have hi := hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    (μ := (μ.val : Measure H))
  calc
    _ = ∫ _ : H, min exterior (centerLower - slope ^ 2 / (2 * curvature))
          ∂(μ.val : Measure H) := by simp
    _ ≤ _ := integral_mono (integrable_const _) hi bounds.pointwise_lower

end SmoothPoincare.MasterTwo
