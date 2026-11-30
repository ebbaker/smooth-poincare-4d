import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Quartic kernels for Euclidean volume in dimension four -/

open MeasureTheory Set
open scoped RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo

/-- The Euclidean four-space of the marked-profile signed estimate. -/
abbrev BallKernelSpace := EuclideanSpace ℝ (Fin 4)

private noncomputable def cutoff (ℓ r : ℝ) : ℝ := max (1 - r ^ 2 / ℓ ^ 2) 0

/-- The compactly supported quartic kernel, normalized with respect to Euclidean volume. -/
noncomputable def quarticBallKernel (ℓ : ℝ) (z : BallKernelSpace) : ℝ :=
  12 / (Real.pi ^ 2 * ℓ ^ 4) * max (1 - ‖z‖ ^ 2 / ℓ ^ 2) 0 ^ 2

/-- Radial moment of the kernel after substituting `t = r² / ℓ²`. -/
theorem quarticBallKernel_massIntervalMoment :
    (∫ t : ℝ in 0..1, t * (1 - t) ^ 2) = 1 / 12 := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun t : ℝ => t ^ 2 / 2 - 2 * t ^ 3 / 3 + t ^ 4 / 4)]
  · norm_num
  · intro t _
    convert ((((hasDerivAt_id t).pow 2).div_const 2).sub
      ((((hasDerivAt_id t).pow 3).const_mul 2).div_const 3)).add
      (((hasDerivAt_id t).pow 4).div_const 4) using 1 <;> simp [id]
    · funext x
      simp [Pi.add_apply, Pi.sub_apply]
    · ring
  · exact Continuous.intervalIntegrable (by fun_prop) _ _

/-- Radial moment of the squared kernel after substituting `t = r² / ℓ²`. -/
theorem quarticBallKernel_sqIntervalMoment :
    (∫ t : ℝ in 0..1, t * (1 - t) ^ 4) = 1 / 30 := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun t : ℝ => t ^ 2 / 2 - 4 * t ^ 3 / 3 + 6 * t ^ 4 / 4 - 4 * t ^ 5 / 5 +
      t ^ 6 / 6)]
  · norm_num
  · intro t _
    convert ((((((hasDerivAt_id t).pow 2).div_const 2).sub
      ((((hasDerivAt_id t).pow 3).const_mul 4).div_const 3)).add
      ((((hasDerivAt_id t).pow 4).const_mul 6).div_const 4)).sub
      ((((hasDerivAt_id t).pow 5).const_mul 4).div_const 5)).add
      (((hasDerivAt_id t).pow 6).div_const 6) using 1 <;> simp [id]
    · funext x
      simp [Pi.add_apply, Pi.sub_apply]
    · ring
  · exact Continuous.intervalIntegrable (by fun_prop) _ _

/-- Radial moment of the squared directional derivative after substituting `t = r² / ℓ²`. -/
theorem quarticBallKernel_derivIntervalMoment :
    (∫ t : ℝ in 0..1, t ^ 2 * (1 - t) ^ 2) = 1 / 30 := by
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun t : ℝ => t ^ 3 / 3 - 2 * t ^ 4 / 4 + t ^ 5 / 5)]
  · norm_num
  · intro t _
    convert ((((hasDerivAt_id t).pow 3).div_const 3).sub
      ((((hasDerivAt_id t).pow 4).const_mul 2).div_const 4)).add
      (((hasDerivAt_id t).pow 5).div_const 5) using 1 <;> simp [id]
    · funext x
      simp [Pi.add_apply, Pi.sub_apply]
    · ring
  · exact Continuous.intervalIntegrable (by fun_prop) _ _

private theorem cutoff_eq_zero {ℓ r : ℝ} (hℓ : 0 < ℓ) (hr : ℓ ≤ r) : cutoff ℓ r = 0 := by
  apply max_eq_right
  apply sub_nonpos.mpr
  rw [le_div_iff₀ (sq_pos_of_ne_zero hℓ.ne'), one_mul]
  exact pow_le_pow_left₀ hℓ.le hr 2

private theorem cutoff_eq_sub {ℓ r : ℝ} (hℓ : 0 < ℓ) (hr : 0 ≤ r) (hrℓ : r ≤ ℓ) :
    cutoff ℓ r = 1 - r ^ 2 / ℓ ^ 2 := by
  apply max_eq_left
  apply sub_nonneg.mpr
  rw [div_le_iff₀ (sq_pos_of_ne_zero hℓ.ne'), one_mul]
  exact pow_le_pow_left₀ hr hrℓ 2

private theorem unitBallVolume :
    (volume : Measure BallKernelSpace).real (Metric.ball 0 1) = Real.pi ^ 2 / 2 := by
  rw [Measure.real, InnerProductSpace.volume_ball_of_dim_even (k := 2) (by simp)]
  norm_num [ENNReal.toReal_ofReal, show 0 ≤ Real.pi ^ 2 / 2 by positivity]

private theorem cutoff_radialIntegral {ℓ : ℝ} (hℓ : 0 < ℓ) (m n : ℕ) :
    (∫ z : BallKernelSpace, (‖z‖ ^ 2) ^ m * cutoff ℓ ‖z‖ ^ (n + 1)) =
      Real.pi ^ 2 * ((ℓ ^ 2) ^ m * ℓ ^ 4) *
        ∫ t : ℝ in 0..1, t ^ (m + 1) * (1 - t) ^ (n + 1) := by
  let u : ℝ → ℝ := fun r => r ^ 2 / ℓ ^ 2
  let moment : ℝ → ℝ := fun t => t ^ (m + 1) * (1 - t) ^ (n + 1)
  let c : ℝ := (ℓ ^ 2) ^ m * ℓ ^ 4 / 2
  have hsub :
      (∫ r : ℝ in 0..ℓ, (moment ∘ u) r * (2 * r / ℓ ^ 2)) = ∫ t : ℝ in 0..1, moment t := by
    have h := intervalIntegral.integral_comp_mul_deriv (a := 0) (b := ℓ)
      (f := u) (f' := fun r => 2 * r / ℓ ^ 2) (g := moment)
      (fun r _ => by
        simpa [u, id] using ((hasDerivAt_id r).pow 2).div_const (ℓ ^ 2))
      (by fun_prop) (by unfold moment; fun_prop)
    have hu0 : u 0 = 0 := by simp [u]
    have huℓ : u ℓ = 1 := by simp [u, hℓ.ne']
    rwa [hu0, huℓ] at h
  have hcut : (∫ r in Ioi (0 : ℝ), r ^ 3 * ((r ^ 2) ^ m * cutoff ℓ r ^ (n + 1))) =
      ∫ r : ℝ in 0..ℓ, r ^ 3 * ((r ^ 2) ^ m * (1 - u r) ^ (n + 1)) := by
    have heq : EqOn (fun r : ℝ => r ^ 3 * ((r ^ 2) ^ m * cutoff ℓ r ^ (n + 1)))
        ((Iio ℓ).indicator fun r => r ^ 3 * ((r ^ 2) ^ m * (1 - u r) ^ (n + 1))) (Ioi 0) := by
      intro r hr
      change 0 < r at hr
      by_cases h : r < ℓ
      · simp [indicator_of_mem (show r ∈ Iio ℓ from h), cutoff_eq_sub hℓ hr.le h.le, u]
      · rw [indicator_of_notMem (show r ∉ Iio ℓ from h)]
        simp [cutoff_eq_zero hℓ (le_of_not_gt h)]
    rw [setIntegral_congr_fun measurableSet_Ioi heq, integral_indicator measurableSet_Iio,
      Measure.restrict_restrict measurableSet_Iio, inter_comm]
    change (∫ r in Ioo (0 : ℝ) ℓ, _) = _
    rw [intervalIntegral.integral_of_le hℓ.le, integral_Ioc_eq_integral_Ioo]
  have hscale : (∫ r : ℝ in 0..ℓ, r ^ 3 * ((r ^ 2) ^ m * (1 - u r) ^ (n + 1))) =
      c * ∫ t : ℝ in 0..1, moment t := by
    rw [← hsub, ← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr
    intro r _
    simp only [c, moment, u, Function.comp_apply, pow_succ (r ^ 2 / ℓ ^ 2) m, div_pow]
    field_simp [hℓ.ne']
  rw [integral_fun_norm_addHaar (volume : Measure BallKernelSpace)
    (fun r => (r ^ 2) ^ m * cutoff ℓ r ^ (n + 1))]
  have hdim : Module.finrank ℝ BallKernelSpace = 4 := by simp
  rw [hdim, unitBallVolume]
  norm_num [nsmul_eq_mul, smul_eq_mul]
  rw [hcut, hscale]
  dsimp only [c, moment]
  ring

/-- The kernel has unit mass for every positive Euclidean radius. -/
theorem quarticBallKernel_mass {ℓ : ℝ} (hℓ : 0 < ℓ) :
    (∫ z : BallKernelSpace, quarticBallKernel ℓ z) = 1 := by
  change (∫ z : BallKernelSpace, (12 / (Real.pi ^ 2 * ℓ ^ 4)) * cutoff ℓ ‖z‖ ^ 2) = 1
  rw [integral_const_mul]
  have h := cutoff_radialIntegral hℓ 0 1
  norm_num at h
  rw [h, quarticBallKernel_massIntervalMoment]
  field_simp [Real.pi_ne_zero, hℓ.ne']

/-- The squared `L²` moment of the kernel in Euclidean volume. -/
theorem quarticBallKernel_sq {ℓ : ℝ} (hℓ : 0 < ℓ) :
    (∫ z : BallKernelSpace, quarticBallKernel ℓ z ^ 2) = 24 / (5 * Real.pi ^ 2 * ℓ ^ 4) := by
  have h := cutoff_radialIntegral hℓ 0 3
  norm_num at h
  calc
    _ = (12 / (Real.pi ^ 2 * ℓ ^ 4)) ^ 2 * ∫ z : BallKernelSpace, cutoff ℓ ‖z‖ ^ 4 := by
      rw [← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with z
      change ((12 / (Real.pi ^ 2 * ℓ ^ 4)) * cutoff ℓ ‖z‖ ^ 2) ^ 2 = _
      ring
    _ = _ := by
      rw [h, quarticBallKernel_sqIntervalMoment]
      field_simp [Real.pi_ne_zero, hℓ.ne']
      ring

private theorem cutoff_directionalIntegral {ℓ : ℝ} (hℓ : 0 < ℓ)
    (e : BallKernelSpace) (he : ‖e‖ = 1) :
    (∫ z : BallKernelSpace, cutoff ℓ ‖z‖ ^ 2 * ⟪z, e⟫ ^ 2) =
      (1 / 4 : ℝ) * ∫ z : BallKernelSpace, (‖z‖ ^ 2) * cutoff ℓ ‖z‖ ^ 2 := by
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  let weight : BallKernelSpace → ℝ := fun z => cutoff ℓ ‖z‖ ^ 2
  let directional : BallKernelSpace → BallKernelSpace → ℝ := fun v z => weight z * ⟪z, v⟫ ^ 2
  have hcontinuous : ∀ v, Continuous (directional v) := by
    intro v
    unfold directional weight cutoff
    fun_prop
  have hcompact : ∀ v, HasCompactSupport (directional v) := by
    intro v
    refine HasCompactSupport.intro (isCompact_closedBall (0 : BallKernelSpace) ℓ) ?_
    intro z hz
    have hz' : ℓ ≤ ‖z‖ := by
      rw [Metric.mem_closedBall, dist_zero_right] at hz
      exact le_of_not_ge hz
    simp [directional, weight, cutoff_eq_zero hℓ hz']
  have hdirection : ∀ i, (∫ z, directional (b i) z) = ∫ z, directional e z := by
    intro i
    let T := (ℝ ∙ (b i - e))ᗮ.reflection
    have hT : T (b i) = e := Submodule.reflection_sub (by rw [b.norm_eq_one, he])
    calc
      _ = ∫ z, directional e (T z) := by
        apply integral_congr_ae
        filter_upwards with z
        have hinner : ⟪T z, e⟫ = ⟪z, b i⟫ := by
          rw [← hT, T.inner_map_map]
        simp [directional, weight, T.norm_map, hinner]
      _ = _ := T.measurePreserving.integral_comp T.toHomeomorph.measurableEmbedding _
  have hsum : (∫ z : BallKernelSpace, (‖z‖ ^ 2) * weight z) =
      4 * ∫ z, directional e z := by
    calc
      _ = ∫ z, ∑ i : Fin 4, directional (b i) z := by
        apply integral_congr_ae
        filter_upwards with z
        simp [directional, ← Finset.mul_sum, b.sum_sq_inner_left, mul_comm]
      _ = ∑ i : Fin 4, ∫ z, directional (b i) z :=
        integral_finsetSum _ (fun i _ => (hcontinuous _).integrable_of_hasCompactSupport (hcompact _))
      _ = _ := by simp [hdirection, nsmul_eq_mul]
  change (∫ z, directional e z) = (1 / 4 : ℝ) * ∫ z : BallKernelSpace, (‖z‖ ^ 2) * weight z
  rw [hsum]
  ring

private theorem quarticBallKernel_fderiv_offSphere {ℓ : ℝ} (hℓ : 0 < ℓ)
    (z e : BallKernelSpace) (hz : ‖z‖ ≠ ℓ) :
    fderiv ℝ (quarticBallKernel ℓ) z e =
      (-48 / (Real.pi ^ 2 * ℓ ^ 6)) * cutoff ℓ ‖z‖ * ⟪z, e⟫ := by
  rcases lt_or_gt_of_ne hz with hz | hz
  · let c : ℝ := 12 / (Real.pi ^ 2 * ℓ ^ 4)
    let poly : BallKernelSpace → ℝ := fun q => c * (1 - (ℓ ^ 2)⁻¹ * ‖q‖ ^ 2) ^ 2
    have heq : quarticBallKernel ℓ =ᶠ[𝓝 z] poly := by
      filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hz] with q hq
      change ‖q‖ < ℓ at hq
      change c * cutoff ℓ ‖q‖ ^ 2 = poly q
      rw [cutoff_eq_sub hℓ (norm_nonneg q) hq.le]
      dsimp [poly]
      ring
    have h := ((((hasStrictFDerivAt_norm_sq z).hasFDerivAt.const_mul ((ℓ ^ 2)⁻¹)).const_sub
      (1 : ℝ)).pow 2).const_mul c
    rw [heq.fderiv_eq, show fderiv ℝ poly z = _ from h.fderiv, cutoff_eq_sub hℓ (norm_nonneg z) hz.le]
    norm_num [c, smul_apply, smul_eq_mul]
    field_simp [Real.pi_ne_zero, hℓ.ne']
    ring
  · have heq : quarticBallKernel ℓ =ᶠ[𝓝 z] (fun _ => (0 : ℝ)) := by
      filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hz] with q hq
      change ℓ < ‖q‖ at hq
      change (12 / (Real.pi ^ 2 * ℓ ^ 4)) * cutoff ℓ ‖q‖ ^ 2 = 0
      simp [cutoff_eq_zero hℓ hq.le]
    rw [heq.fderiv_eq]
    simp [cutoff_eq_zero hℓ hz.le]

/-- The squared derivative moment for any constant Euclidean unit direction. -/
theorem quarticBallKernel_derivSq {ℓ : ℝ} (hℓ : 0 < ℓ) (e : BallKernelSpace) (he : ‖e‖ = 1) :
    (∫ z : BallKernelSpace, (fderiv ℝ (quarticBallKernel ℓ) z e) ^ 2) =
      96 / (5 * Real.pi ^ 2 * ℓ ^ 6) := by
  have hoff : ∀ᵐ z : BallKernelSpace ∂volume, ‖z‖ ≠ ℓ := by
    rw [ae_iff]
    simpa [Metric.sphere, dist_zero_right] using
      Measure.addHaar_sphere (volume : Measure BallKernelSpace) (0 : BallKernelSpace) ℓ
  have hrad := cutoff_radialIntegral hℓ 1 1
  norm_num at hrad
  calc
    _ = (-48 / (Real.pi ^ 2 * ℓ ^ 6)) ^ 2 *
        ∫ z : BallKernelSpace, cutoff ℓ ‖z‖ ^ 2 * ⟪z, e⟫ ^ 2 := by
      rw [← integral_const_mul]
      apply integral_congr_ae
      filter_upwards [hoff] with z hz
      rw [quarticBallKernel_fderiv_offSphere hℓ z e hz]
      ring
    _ = _ := by
      rw [cutoff_directionalIntegral hℓ e he, hrad, quarticBallKernel_derivIntervalMoment]
      field_simp [Real.pi_ne_zero, hℓ.ne']
      ring

/-- All three kernel moments with respect to standard Lebesgue measure on Euclidean four-space. -/
theorem quarticBallKernelMoments {ℓ : ℝ} (hℓ : 0 < ℓ) (e : BallKernelSpace) (he : ‖e‖ = 1) :
    (∫ z : BallKernelSpace, quarticBallKernel ℓ z) = 1 ∧
    (∫ z : BallKernelSpace, quarticBallKernel ℓ z ^ 2) = 24 / (5 * Real.pi ^ 2 * ℓ ^ 4) ∧
    (∫ z : BallKernelSpace, (fderiv ℝ (quarticBallKernel ℓ) z e) ^ 2) =
      96 / (5 * Real.pi ^ 2 * ℓ ^ 6) :=
  ⟨quarticBallKernel_mass hℓ, quarticBallKernel_sq hℓ, quarticBallKernel_derivSq hℓ e he⟩

end SmoothPoincare.MasterTwo
