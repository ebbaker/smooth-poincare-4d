import Mathlib.Analysis.Calculus.ContDiff.Convolution
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Measure.Haar.Unique

/-! # The log-radial profile of the standard rounded cocore carve

The constants and the regularization are those of SP4-CRV-E01 r1 for Edward
B. Baker III, 3 December 2026. Here the complex variable has its real
smooth structure. The underlying formulas extend to the entire complex
plane, with the graph height constant on a disk about the origin.
-/

open Set
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- Properties of the one-dimensional regularization used in CRV E01.
The two affine tails include their respective endpoints. -/
structure RegularizedPositivePart (ε : ℝ) (m : ℝ → ℝ) : Prop where
  smooth : ContDiff ℝ ∞ m
  convex : ConvexOn ℝ univ m
  majorant : ∀ x, max x 0 ≤ m x
  lower_tail : ∀ x ≤ -ε, m x = 0
  upper_tail : ∀ x ≥ ε, m x = x

namespace RegularizedPositivePart

variable {ε : ℝ} {m : ℝ → ℝ} (hm : RegularizedPositivePart ε m)

include hm

theorem monotone_deriv : Monotone (deriv m) := by
  intro x y hxy
  exact hm.convex.monotoneOn_deriv
    (fun x _ => hm.smooth.differentiable (by simp) x) (mem_univ x) (mem_univ y) hxy

theorem deriv_eq_zero {x : ℝ} (hx : x ≤ -ε) : deriv m x = 0 := by
  have htail : HasDerivWithinAt m 0 (Iic (-ε)) x :=
    ((hasDerivAt_const x (0 : ℝ)).hasDerivWithinAt).congr hm.lower_tail (hm.lower_tail x hx)
  have hdiff := (hm.smooth.differentiable (by simp) x).hasDerivAt.hasDerivWithinAt
    (s := Iic (-ε))
  exact (hdiff.derivWithin (uniqueDiffOn_Iic _ x hx)).symm.trans
    (htail.derivWithin (uniqueDiffOn_Iic _ x hx))

theorem deriv_eq_one {x : ℝ} (hx : x ≥ ε) : deriv m x = 1 := by
  have htail : HasDerivWithinAt m 1 (Ici ε) x :=
    ((hasDerivAt_id x).hasDerivWithinAt).congr hm.upper_tail (hm.upper_tail x hx)
  have hdiff := (hm.smooth.differentiable (by simp) x).hasDerivAt.hasDerivWithinAt
    (s := Ici ε)
  exact (hdiff.derivWithin (uniqueDiffOn_Ici _ x hx)).symm.trans
    (htail.derivWithin (uniqueDiffOn_Ici _ x hx))

theorem deriv_le_one (x : ℝ) : deriv m x ≤ 1 := by
  rw [← hm.deriv_eq_one (le_max_right x ε)]
  exact hm.monotone_deriv (le_max_left x ε)

theorem deriv_nonneg (x : ℝ) : 0 ≤ deriv m x := by
  rw [← hm.deriv_eq_zero (min_le_right x (-ε))]
  exact hm.monotone_deriv (min_le_left x (-ε))

end RegularizedPositivePart

/-- CRV E01's profile with `δ = 1/32` and upper carve level `L = 1/2`. -/
noncomputable def roundedCarveProfile (m : ℝ → ℝ) (u : ℂ) : ℝ :=
  if u = 0 then 1 / 2
  else m (-Real.log ‖u‖) - m (m (-Real.log ‖u‖) - 1 / 2)

/-- The log-radial expression reaches its constant value on the inner disk. -/
theorem roundedCarveProfile_eq_half {m : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 32 : ℝ) m) {u : ℂ}
    (hu : ‖u‖ ≤ Real.exp (-(17 / 32 : ℝ))) :
    roundedCarveProfile m u = 1 / 2 := by
  by_cases hzero : u = 0
  · simp [roundedCarveProfile, hzero]
  have hlog := (Real.log_le_iff_le_exp (norm_pos_iff.mpr hzero)).mpr hu
  have hfirst : (1 / 32 : ℝ) ≤ -Real.log ‖u‖ := by linarith
  have hsecond : (1 / 32 : ℝ) ≤ -Real.log ‖u‖ - 1 / 2 := by linarith
  simp only [roundedCarveProfile, ite_eq_right hzero, hm.upper_tail _ hfirst,
    hm.upper_tail _ hsecond]
  ring

theorem contDiff_roundedCarveProfile {m : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 32 : ℝ) m) :
    ContDiff ℝ ∞ (roundedCarveProfile m) := by
  apply contDiff_iff_contDiffAt.mpr
  intro u
  by_cases hzero : u = 0
  · subst u
    apply (contDiffAt_const (c := (1 / 2 : ℝ))).congr_of_eventuallyEq
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (Real.exp_pos (-(17 / 32 : ℝ)))] with z hz
    exact roundedCarveProfile_eq_half hm (mem_ball_zero_iff.mp hz).le
  · have hlog : ContDiffAt ℝ ∞ (fun z : ℂ => -Real.log ‖z‖) u :=
      ((contDiffAt_norm ℝ hzero).log (norm_ne_zero_iff.mpr hzero)).neg
    have houter : ContDiffAt ℝ ∞ (fun z : ℂ => m (-Real.log ‖z‖)) u :=
      hm.smooth.contDiffAt.comp u hlog
    have hinner : ContDiffAt ℝ ∞ (fun z : ℂ => m (m (-Real.log ‖z‖) - 1 / 2)) u :=
      hm.smooth.contDiffAt.comp u (houter.sub contDiffAt_const)
    apply (houter.sub hinner).congr_of_eventuallyEq
    filter_upwards [isOpen_compl_singleton.mem_nhds
      (show u ∈ ({0} : Set ℂ)ᶜ by simpa using hzero)] with z hz
    have hz0 : z ≠ 0 := by simpa using hz
    simp [roundedCarveProfile, hz0]

theorem roundedCarveProfile_nonneg {m : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 32 : ℝ) m) (u : ℂ) :
    0 ≤ roundedCarveProfile m u := by
  by_cases hzero : u = 0
  · norm_num [roundedCarveProfile, hzero]
  let cut : ℝ → ℝ := fun v => v - m (v - 1 / 2)
  have hmDiff := hm.smooth.differentiable (by simp)
  have hshift : Differentiable ℝ (fun v : ℝ => v - 1 / 2) :=
    differentiable_id.sub_const _
  have hcut : Monotone cut := by
    apply monotone_of_deriv_nonneg (differentiable_id.sub (hmDiff.comp hshift))
    intro v
    have hc := ((hmDiff (v - 1 / 2)).hasDerivAt.comp v
      ((hasDerivAt_id v).sub_const (1 / 2 : ℝ)))
    have hs : HasDerivAt cut (1 - deriv m (v - 1 / 2) * 1) v :=
      (hasDerivAt_id v).sub hc
    change 0 ≤ deriv cut v
    simpa only [hs.deriv, mul_one, sub_nonneg] using hm.deriv_le_one (v - 1 / 2)
  have hbase : cut 0 = 0 := by
    dsimp [cut]
    exact sub_eq_zero.mpr (hm.lower_tail _ (by norm_num)).symm
  rw [roundedCarveProfile, ite_eq_right hzero]
  change 0 ≤ cut (m (-Real.log ‖u‖))
  rw [← hbase]
  exact hcut ((le_max_right _ _).trans (hm.majorant _))

theorem roundedCarveProfile_le {m : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 32 : ℝ) m) (u : ℂ) :
    roundedCarveProfile m u ≤ 1 / 2 := by
  by_cases hzero : u = 0
  · simp [roundedCarveProfile, hzero]
  rw [roundedCarveProfile, ite_eq_right hzero]
  have hbound := (le_max_left _ (0 : ℝ)).trans (hm.majorant (m (-Real.log ‖u‖) - 1 / 2))
  linarith

theorem roundedCarveProfile_eq_zero {m : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 32 : ℝ) m) {u : ℂ}
    (hu : Real.exp (1 / 32 : ℝ) ≤ ‖u‖) : roundedCarveProfile m u = 0 := by
  have hnorm : 0 < ‖u‖ := (Real.exp_pos _).trans_le hu
  have hlog := (Real.le_log_iff_exp_le hnorm).mpr hu
  have hfirst : -Real.log ‖u‖ ≤ -(1 / 32 : ℝ) := by linarith
  have hsecond : (0 : ℝ) - 1 / 2 ≤ -(1 / 32 : ℝ) := by norm_num
  simp only [roundedCarveProfile, ite_eq_right (norm_pos_iff.mp hnorm),
    hm.lower_tail _ hfirst, hm.lower_tail _ hsecond, sub_self]

/-- CRV E01's translate of the derivative at half the smoothing radius. -/
noncomputable def roundedCarveCutoff (mHalf : ℝ → ℝ) (τ : ℝ) : ℝ :=
  deriv mHalf (τ + 3 / 64)

theorem contDiff_roundedCarveCutoff {mHalf : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 64 : ℝ) mHalf) :
    ContDiff ℝ ∞ (roundedCarveCutoff mHalf) := by
  have hderiv : ContDiff ℝ ∞ (deriv mHalf) :=
    (show ContDiff ℝ (∞ + 1) mHalf by simpa using hm.smooth).deriv'
  exact hderiv.comp (contDiff_id.add contDiff_const)

theorem monotone_roundedCarveCutoff {mHalf : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 64 : ℝ) mHalf) : Monotone (roundedCarveCutoff mHalf) :=
  fun _ _ hxy => hm.monotone_deriv (add_le_add_left hxy _)

theorem roundedCarveCutoff_eq_zero {mHalf : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 64 : ℝ) mHalf) {τ : ℝ}
    (hτ : τ ≤ -(1 / 16 : ℝ)) : roundedCarveCutoff mHalf τ = 0 :=
  hm.deriv_eq_zero (by linarith)

theorem roundedCarveCutoff_eq_one {mHalf : ℝ → ℝ}
    (hm : RegularizedPositivePart (1 / 64 : ℝ) mHalf) {τ : ℝ}
    (hτ : -(1 / 32 : ℝ) ≤ τ) : roundedCarveCutoff mHalf τ = 1 :=
  hm.deriv_eq_one (by linarith)

section Mollifier

open MeasureTheory ContinuousLinearMap
open scoped Convolution

private noncomputable def crvMollifierRaw (ε y : ℝ) : ℝ :=
  expNegInvGlue (1 - (y / ε) ^ 2)

/-- The normalized smooth kernel in CRV E01. -/
noncomputable def crvMollifier (ε y : ℝ) : ℝ :=
  crvMollifierRaw ε y / (∫ z, crvMollifierRaw ε z)

private theorem contDiff_crvMollifierRaw (ε : ℝ) : ContDiff ℝ ∞ (crvMollifierRaw ε) :=
  expNegInvGlue.contDiff.comp (contDiff_const.sub ((contDiff_id.div_const ε).pow 2))

private theorem crvMollifierRaw_eq_zero {ε y : ℝ} (hε : 0 < ε) (hy : ε ≤ |y|) :
    crvMollifierRaw ε y = 0 := by
  apply expNegInvGlue.zero_of_nonpos
  apply sub_nonpos.mpr
  rw [one_le_sq_iff_one_le_abs, abs_div, abs_of_pos hε, le_div_iff₀ hε, one_mul]
  exact hy

private theorem hasCompactSupport_crvMollifierRaw {ε : ℝ} (hε : 0 < ε) :
    HasCompactSupport (crvMollifierRaw ε) := by
  apply HasCompactSupport.intro (K := Icc (-ε) ε) isCompact_Icc
  intro y hy
  apply crvMollifierRaw_eq_zero hε
  exact le_of_not_gt (fun hlt => hy ⟨(abs_lt.mp hlt).1.le, (abs_lt.mp hlt).2.le⟩)

private theorem integral_crvMollifierRaw_pos {ε : ℝ} (hε : 0 < ε) :
    0 < ∫ y, crvMollifierRaw ε y :=
  (contDiff_crvMollifierRaw ε).continuous.integral_pos_of_hasCompactSupport_nonneg_nonzero
    (hasCompactSupport_crvMollifierRaw hε) (fun _ => expNegInvGlue.nonneg _)
    (show crvMollifierRaw ε 0 ≠ 0 by
      apply (expNegInvGlue.pos_of_pos _).ne'
      norm_num)

theorem crvMollifier_eq_zero_of_le_abs {ε y : ℝ} (hε : 0 < ε) (hy : ε ≤ |y|) :
    crvMollifier ε y = 0 := by
  simp only [crvMollifier, crvMollifierRaw_eq_zero hε hy, zero_div]

private theorem hasCompactSupport_crvMollifier {ε : ℝ} (hε : 0 < ε) :
    HasCompactSupport (crvMollifier ε) :=
  (hasCompactSupport_crvMollifierRaw hε).comp_left (g := fun x => x / (∫ z, crvMollifierRaw ε z))
    (zero_div _)

private theorem contDiff_crvMollifier (ε : ℝ) : ContDiff ℝ ∞ (crvMollifier ε) :=
  (contDiff_crvMollifierRaw ε).div_const _

private theorem crvMollifier_nonneg {ε : ℝ} (hε : 0 < ε) (y : ℝ) :
    0 ≤ crvMollifier ε y :=
  div_nonneg (expNegInvGlue.nonneg _) (integral_crvMollifierRaw_pos hε).le

theorem integral_crvMollifier {ε : ℝ} (hε : 0 < ε) :
    ∫ y, crvMollifier ε y = 1 := by
  simp only [crvMollifier, integral_div, div_self (integral_crvMollifierRaw_pos hε).ne']

private theorem integrable_mul_crvMollifier {ε : ℝ} (hε : 0 < ε) {g : ℝ → ℝ}
    (hg : Continuous g) : Integrable (fun y => g y * crvMollifier ε y) := by
  apply (hg.mul (contDiff_crvMollifier ε).continuous).integrable_of_hasCompactSupport
  exact (hasCompactSupport_crvMollifier hε).mul_left

private theorem integral_mul_crvMollifier_zero (ε : ℝ) :
    ∫ y, y * crvMollifier ε y = 0 := by
  have hEven (y : ℝ) : crvMollifier ε (-y) = crvMollifier ε y := by
    simp only [crvMollifier, crvMollifierRaw, neg_div, neg_sq]
  have h := integral_neg_eq_self (fun y => y * crvMollifier ε y) volume
  simp only [hEven, neg_mul, integral_neg] at h
  linarith

private theorem integral_sub_mul_crvMollifier {ε : ℝ} (hε : 0 < ε) (v : ℝ) :
    ∫ y, (v - y) * crvMollifier ε y = v := by
  have hv : Integrable (fun y : ℝ => v * crvMollifier ε y) :=
    integrable_mul_crvMollifier hε continuous_const
  have hy : Integrable (fun y : ℝ => y * crvMollifier ε y) :=
    integrable_mul_crvMollifier hε continuous_id
  simp_rw [sub_mul]
  rw [integral_sub hv hy, integral_const_mul, integral_crvMollifier hε,
    integral_mul_crvMollifier_zero, mul_one, sub_zero]

/-- The integral of the positive part against the CRV E01 kernel. -/
noncomputable def crvRegularizedPositivePart (ε v : ℝ) : ℝ :=
  ∫ y, max (v - y) 0 * crvMollifier ε y

private theorem integrable_crvPositivePartIntegrand {ε : ℝ} (hε : 0 < ε) (v : ℝ) :
    Integrable (fun y => max (v - y) 0 * crvMollifier ε y) :=
  integrable_mul_crvMollifier hε ((continuous_const.sub continuous_id).max continuous_const)

private theorem contDiff_crvRegularizedPositivePart {ε : ℝ} (hε : 0 < ε) :
    ContDiff ℝ ∞ (crvRegularizedPositivePart ε) := by
  have hposPart : Continuous (fun v : ℝ => max v 0) := continuous_id.max continuous_const
  have hconvolution := (hasCompactSupport_crvMollifier hε).contDiff_convolution_left
    (μ := volume) (lsmul ℝ ℝ) (contDiff_crvMollifier ε) hposPart.locallyIntegrable
  convert hconvolution using 1
  funext v
  simp only [crvRegularizedPositivePart, convolution_def, lsmul_apply, smul_eq_mul, mul_comm]

private theorem convex_crvRegularizedPositivePart {ε : ℝ} (hε : 0 < ε) :
    ConvexOn ℝ univ (crvRegularizedPositivePart ε) := by
  refine ⟨convex_univ, ?_⟩
  intro x _ y _ a b ha hb hab
  simp only [smul_eq_mul, crvRegularizedPositivePart]
  have hx := integrable_crvPositivePartIntegrand hε x
  have hy := integrable_crvPositivePartIntegrand hε y
  calc
    (∫ z, max (a * x + b * y - z) 0 * crvMollifier ε z)
        ≤ ∫ z, (a * max (x - z) 0 + b * max (y - z) 0) * crvMollifier ε z := by
      apply integral_mono (integrable_crvPositivePartIntegrand hε _)
      · simpa only [add_mul, mul_assoc, Pi.add_def] using (hx.const_mul a).add (hy.const_mul b)
      · intro z
        apply mul_le_mul_of_nonneg_right _ (crvMollifier_nonneg hε z)
        apply max_le
        · calc
            a * x + b * y - z = a * (x - z) + b * (y - z) := by
              linear_combination z * hab
            _ ≤ a * max (x - z) 0 + b * max (y - z) 0 :=
              add_le_add (mul_le_mul_of_nonneg_left (le_max_left _ _) ha)
                (mul_le_mul_of_nonneg_left (le_max_left _ _) hb)
        · exact add_nonneg (mul_nonneg ha (le_max_right _ _)) (mul_nonneg hb (le_max_right _ _))
    _ = _ := by
      simp_rw [add_mul, mul_assoc]
      rw [integral_add (hx.const_mul a) (hy.const_mul b), integral_const_mul, integral_const_mul]

/-- The exact normalized CRV E01 mollifier supplies the one-dimensional inputs. -/
theorem regularizedPositivePart_crv {ε : ℝ} (hε : 0 < ε) :
    RegularizedPositivePart ε (crvRegularizedPositivePart ε) where
  smooth := contDiff_crvRegularizedPositivePart hε
  convex := convex_crvRegularizedPositivePart hε
  majorant v := by
    apply max_le
    · calc
        v = ∫ y, (v - y) * crvMollifier ε y := (integral_sub_mul_crvMollifier hε v).symm
        _ ≤ crvRegularizedPositivePart ε v :=
          integral_mono (integrable_mul_crvMollifier hε (continuous_const.sub continuous_id))
            (integrable_crvPositivePartIntegrand hε v)
            (fun y => mul_le_mul_of_nonneg_right (le_max_left _ _) (crvMollifier_nonneg hε y))
    · exact integral_nonneg (fun y =>
        mul_nonneg (le_max_right (v - y) 0) (crvMollifier_nonneg hε y))
  lower_tail v hv := by
    unfold crvRegularizedPositivePart
    trans ∫ _ : ℝ, (0 : ℝ)
    · apply integral_congr_ae
      filter_upwards [] with y
      by_cases hy : |y| < ε
      · have hsub : v - y ≤ 0 := sub_nonpos.mpr (hv.trans (abs_lt.mp hy).1.le)
        simp only [max_eq_right hsub, zero_mul]
      · simp only [crvMollifier_eq_zero_of_le_abs hε (le_of_not_gt hy), mul_zero]
    · exact integral_zero _ _
  upper_tail v hv := by
    calc
      crvRegularizedPositivePart ε v = ∫ y, (v - y) * crvMollifier ε y := ?_
      _ = v := integral_sub_mul_crvMollifier hε v
    apply integral_congr_ae
    filter_upwards [] with y
    by_cases hy : |y| < ε
    · have hsub : 0 ≤ v - y := sub_nonneg.mpr ((abs_lt.mp hy).2.le.trans hv)
      simp only [max_eq_left hsub]
    · simp only [crvMollifier_eq_zero_of_le_abs hε (le_of_not_gt hy), mul_zero]

end Mollifier

end SmoothPoincare.MasterTwo
