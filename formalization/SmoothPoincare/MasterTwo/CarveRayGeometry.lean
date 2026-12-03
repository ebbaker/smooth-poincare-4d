import SmoothPoincare.MasterTwo.CarveOneSurvivorInversion
import SmoothPoincare.MasterTwo.CarveOneSurvivorShell

/-! # Ray coordinates for the marked one-survivor exchange

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Input is the 19-E02 split-rim request at `28f3f69e6ee6` and the R05 local
coordinates. Actual serving model and effort unavailable.

The rays issue from the point at height `-1` on the vertical axis. This file
checks the unit cut, the outer radial threshold, and the Euclidean coordinate
change on the normalized half-space.
-/

noncomputable section
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo.OneSurvivor

/-- The ray with base `x` at height `t`. -/
def rayPoint (x : Horizontal) (t : ℝ) : Point := ((1 + t) • x, t)

/-- The horizontal coordinate of the intersection with the plane at height zero. -/
def rayBase (p : Point) : Horizontal := (1 + p.2)⁻¹ • p.1

/-- The least nonnegative height of a point of the ray in the unit exterior. -/
def rayHeight (x : Horizontal) : ℝ := max 0 ((1 - ‖x‖ ^ 2) / (1 + ‖x‖ ^ 2))

/-- The larger quadratic root for intersection with the sphere of radius `L`. -/
def rayOuterTime (L : ℝ) (x : Horizontal) : ℝ :=
  (Real.sqrt ((1 + ‖x‖ ^ 2) * L ^ 2 - ‖x‖ ^ 2) - ‖x‖ ^ 2) / (1 + ‖x‖ ^ 2)

/-- Width of the flattening region. It vanishes wherever the height vanishes. -/
def rayWidth (L : ℝ) (x : Horizontal) : ℝ :=
  rayHeight x * (rayOuterTime L x - rayHeight x) / (3 * rayOuterTime L x)

private theorem rayDenominator_pos (x : Horizontal) : 0 < 1 + ‖x‖ ^ 2 := by
  positivity

private theorem rayDiscriminant_pos {L : ℝ} (hL : 1 < L) (x : Horizontal) :
    0 < (1 + ‖x‖ ^ 2) * L ^ 2 - ‖x‖ ^ 2 := by
  have hL2 : 0 < L ^ 2 - 1 := by nlinarith
  have hq := mul_nonneg (sq_nonneg ‖x‖) hL2.le
  nlinarith

@[simp]
theorem rayPoint_height (x : Horizontal) (t : ℝ) : (rayPoint x t).2 = t := rfl

@[simp]
theorem rayPoint_zero (x : Horizontal) : rayPoint x 0 = (x, 0) := by
  simp [rayPoint]

theorem rayBase_rayPoint (x : Horizontal) {t : ℝ} (ht : 0 ≤ t) :
    rayBase (rayPoint x t) = x := by
  have h : 1 + t ≠ 0 := by linarith
  simp [rayBase, rayPoint, smul_smul, h]

theorem rayPoint_rayBase (p : Point) (hp : 0 ≤ p.2) :
    rayPoint (rayBase p) p.2 = p := by
  have h : 1 + p.2 ≠ 0 := by linarith
  simp [rayPoint, rayBase, smul_smul, h]

theorem contDiff_rayPoint : ContDiff ℝ ∞ (fun q : Point => rayPoint q.1 q.2) :=
  ((contDiff_const.add contDiff_snd).smul contDiff_fst).prodMk contDiff_snd

theorem contDiffAt_rayBase {p : Point} (hp : 1 + p.2 ≠ 0) :
    ContDiffAt ℝ ∞ rayBase p :=
  ((contDiffAt_const.add contDiffAt_snd).inv hp).smul contDiffAt_fst

theorem square_rayPoint (x : Horizontal) (t : ℝ) :
    square (rayPoint x t) = (1 + t) ^ 2 * ‖x‖ ^ 2 + t ^ 2 := by
  simp [rayPoint, square, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]

theorem square_rayPoint_strictMonoOn (x : Horizontal) :
    StrictMonoOn (fun t => square (rayPoint x t)) {t | 0 ≤ t} := by
  intro s hs t ht hst
  change 0 ≤ s at hs
  change 0 ≤ t at ht
  change square (rayPoint x s) < square (rayPoint x t)
  rw [square_rayPoint, square_rayPoint]
  have hfactor : (1 + s) ^ 2 ≤ (1 + t) ^ 2 :=
    (sq_le_sq₀ (by linarith) (by linarith)).2 (by linarith)
  have hsq : s ^ 2 < t ^ 2 := (sq_lt_sq₀ hs ht).2 hst
  exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_right hfactor (sq_nonneg _)) hsq

theorem rayHeight_nonneg (x : Horizontal) : 0 ≤ rayHeight x := le_max_left _ _

theorem rayHeight_eq_zero {x : Horizontal} (hx : 1 ≤ ‖x‖) : rayHeight x = 0 := by
  have hq : 1 ≤ ‖x‖ ^ 2 := by nlinarith [norm_nonneg x]
  exact max_eq_left (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hq)
    (rayDenominator_pos x).le)

theorem rayHeight_eq_div {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    rayHeight x = (1 - ‖x‖ ^ 2) / (1 + ‖x‖ ^ 2) := by
  have hq : ‖x‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg x]
  exact max_eq_right (div_nonneg (sub_nonneg.mpr hq) (rayDenominator_pos x).le)

theorem rayHeight_pos {x : Horizontal} (hx : ‖x‖ < 1) : 0 < rayHeight x := by
  rw [rayHeight_eq_div hx.le]
  exact div_pos (by nlinarith [norm_nonneg x]) (rayDenominator_pos x)

/-- The ray is outside the open unit half-ball precisely from the cut height on. -/
theorem rayHeight_le_iff_square_ge (x : Horizontal) {t : ℝ} (ht : 0 ≤ t) :
    rayHeight x ≤ t ↔ 1 ≤ square (rayPoint x t) := by
  have hfactor : square (rayPoint x t) - 1 =
      (t * (1 + ‖x‖ ^ 2) - (1 - ‖x‖ ^ 2)) * (1 + t) := by
    rw [square_rayPoint]
    ring
  rw [rayHeight, max_le_iff, and_iff_right ht, div_le_iff₀ (rayDenominator_pos x),
    ← sub_nonneg (a := square (rayPoint x t)), hfactor,
    mul_nonneg_iff_of_pos_right (by linarith : 0 < 1 + t),
    sub_nonneg]

/-- All closed disk labels give the literal R05 hemisphere points. -/
theorem rayPoint_height_eq_hemisphere {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    rayPoint x (rayHeight x) = CarveOneSurvivorShell.hemisphere x := by
  have h : 1 + (1 - ‖x‖ ^ 2) / (1 + ‖x‖ ^ 2) = 2 / (1 + ‖x‖ ^ 2) := by
    field_simp [(rayDenominator_pos x).ne']
    ring
  simp [rayPoint, rayHeight_eq_div hx, CarveOneSurvivorShell.hemisphere, h]

theorem square_rayPoint_rayHeight {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    square (rayPoint x (rayHeight x)) = 1 := by
  rw [rayPoint_height_eq_hemisphere hx]
  have h := congrArg (fun r : ℝ => r ^ 2) (CarveOneSurvivorShell.radius_hemisphere x)
  change Real.sqrt (square (CarveOneSurvivorShell.hemisphere x)) ^ 2 = 1 ^ 2 at h
  rw [Real.sq_sqrt (by unfold square; positivity), one_pow] at h
  exact h

theorem rayOuterTime_pos {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    0 < rayOuterTime L x := by
  have hq : ‖x‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg x]
  have hgap : 0 < L ^ 2 - ‖x‖ ^ 2 := by nlinarith
  unfold rayOuterTime
  refine div_pos (sub_pos.mpr ?_) (rayDenominator_pos x)
  apply (sq_lt_sq₀ (sq_nonneg _) (Real.sqrt_nonneg _)).mp
  rw [Real.sq_sqrt (rayDiscriminant_pos hL x).le]
  nlinarith [mul_pos (rayDenominator_pos x) hgap]

theorem square_rayPoint_rayOuterTime {L : ℝ} (hL : 1 < L) (x : Horizontal) :
    square (rayPoint x (rayOuterTime L x)) = L ^ 2 := by
  let q := ‖x‖ ^ 2
  let T := rayOuterTime L x
  have hscale : (1 + q) * T + q = Real.sqrt ((1 + q) * L ^ 2 - q) := by
    dsimp [T, q, rayOuterTime]
    field_simp [(rayDenominator_pos x).ne']
    ring
  have hcomplete : (1 + q) * square (rayPoint x T) = ((1 + q) * T + q) ^ 2 + q := by
    rw [square_rayPoint]
    dsimp only [q]
    ring
  rw [hscale, Real.sq_sqrt (rayDiscriminant_pos hL x).le] at hcomplete
  have hprod : (1 + q) * square (rayPoint x T) = (1 + q) * L ^ 2 := by linarith
  exact mul_left_cancel₀ (rayDenominator_pos x).ne' hprod

theorem rayHeight_lt_outerTime {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    rayHeight x < rayOuterTime L x := by
  by_contra! h
  have hc := (square_rayPoint_strictMonoOn x).monotoneOn
    (rayOuterTime_pos hL hx).le (rayHeight_nonneg x) h
  rw [square_rayPoint_rayOuterTime hL, square_rayPoint_rayHeight hx] at hc
  nlinarith

theorem rayWidth_eq_zero (L : ℝ) {x : Horizontal} (hx : 1 ≤ ‖x‖) :
    rayWidth L x = 0 := by
  simp [rayWidth, rayHeight_eq_zero hx]

theorem rayWidth_pos {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ < 1) :
    0 < rayWidth L x := by
  unfold rayWidth
  exact div_pos (mul_pos (rayHeight_pos hx) (sub_pos.mpr (rayHeight_lt_outerTime hL hx.le)))
    (by positivity [rayOuterTime_pos hL hx.le])

theorem rayWidth_nonneg {L : ℝ} (hL : 1 < L) (x : Horizontal) :
    0 ≤ rayWidth L x := by
  rcases lt_or_ge ‖x‖ 1 with h | h
  · exact (rayWidth_pos hL h).le
  · rw [rayWidth_eq_zero L h]

theorem rayWidth_le_height {L : ℝ} (hL : 1 < L) (x : Horizontal) :
    rayWidth L x ≤ rayHeight x := by
  rcases le_or_gt 1 ‖x‖ with hx | hx
  · rw [rayWidth_eq_zero L hx, rayHeight_eq_zero hx]
  · have hT := rayOuterTime_pos hL hx.le
    have ha := rayHeight_nonneg x
    unfold rayWidth
    apply (div_le_iff₀ (show 0 < 3 * rayOuterTime L x by positivity)).2
    nlinarith [mul_nonneg ha hT.le, sq_nonneg (rayHeight x)]

theorem rayHeight_add_width_lt_outerTime {L : ℝ} (hL : 1 < L) {x : Horizontal}
    (hx : ‖x‖ < 1) : rayHeight x + rayWidth L x < rayOuterTime L x := by
  have hT := rayOuterTime_pos hL hx.le
  have ha := rayHeight_lt_outerTime hL hx.le
  have hcoef : rayHeight x / (3 * rayOuterTime L x) < 1 := by
    apply (div_lt_iff₀ (show 0 < 3 * rayOuterTime L x by positivity)).2
    linarith
  have hprod := mul_lt_mul_of_pos_right hcoef (sub_pos.mpr ha)
  rw [one_mul, div_mul_eq_mul_div, ← rayWidth] at hprod
  linarith

theorem rayOuterTime_le_of_square_ge {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ ≤ 1)
    {t : ℝ} (ht : 0 ≤ t) (hr : L ^ 2 ≤ square (rayPoint x t)) :
    rayOuterTime L x ≤ t := by
  by_contra! h
  have hc := square_rayPoint_strictMonoOn x ht (rayOuterTime_pos hL hx).le h
  change square (rayPoint x t) < square (rayPoint x (rayOuterTime L x)) at hc
  rw [square_rayPoint_rayOuterTime hL] at hc
  exact (not_lt_of_ge hr) hc

theorem rayHeight_add_width_le_of_square_ge {L : ℝ} (hL : 1 < L) {x : Horizontal}
    (hx : ‖x‖ < 1) {t : ℝ} (ht : 0 ≤ t) (hr : L ^ 2 ≤ square (rayPoint x t)) :
    rayHeight x + rayWidth L x ≤ t :=
  (rayHeight_add_width_lt_outerTime hL hx).le.trans
    (rayOuterTime_le_of_square_ge hL hx.le ht hr)

private theorem contDiff_rayCutFormula :
    ContDiff ℝ ∞ (fun x : Horizontal => (1 - ‖x‖ ^ 2) / (1 + ‖x‖ ^ 2)) := by
  have hq := contDiff_norm_sq (E := Horizontal) (n := (∞ : WithTop ℕ∞)) ℝ
  exact (contDiff_const.sub hq).div (contDiff_const.add hq)
    (fun x => (rayDenominator_pos x).ne')

theorem continuous_rayHeight : Continuous rayHeight :=
  continuous_const.max contDiff_rayCutFormula.continuous

theorem contDiffAt_rayHeight {x : Horizontal} (hx : ‖x‖ < 1) :
    ContDiffAt ℝ ∞ rayHeight x := by
  apply contDiff_rayCutFormula.contDiffAt.congr_of_eventuallyEq
  filter_upwards [continuous_norm.continuousAt.eventually_lt continuousAt_const hx]
    with y hy using rayHeight_eq_div hy.le

theorem contDiff_rayOuterTime {L : ℝ} (hL : 1 < L) :
    ContDiff ℝ ∞ (rayOuterTime L) := by
  have hq := contDiff_norm_sq (E := Horizontal) (n := (∞ : WithTop ℕ∞)) ℝ
  have hd : ContDiff ℝ ∞ (fun x : Horizontal => (1 + ‖x‖ ^ 2) * L ^ 2 - ‖x‖ ^ 2) :=
    ((contDiff_const.add hq).mul contDiff_const).sub hq
  exact ((hd.sqrt (fun x => (rayDiscriminant_pos hL x).ne')).sub hq).div
    (contDiff_const.add hq) (fun x => (rayDenominator_pos x).ne')

theorem continuous_rayWidth {L : ℝ} (hL : 1 < L) : Continuous (rayWidth L) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : ‖x‖ ≤ 1
  · have hT := (contDiff_rayOuterTime hL).continuous.continuousAt (x := x)
    have ha := continuous_rayHeight.continuousAt (x := x)
    exact (ha.mul (hT.sub ha)).div (continuousAt_const.mul hT)
      (mul_ne_zero (by norm_num) (rayOuterTime_pos hL hx).ne')
  · have hzero : ContinuousAt (fun _ : Horizontal => (0 : ℝ)) x := continuousAt_const
    apply hzero.congr_of_eventuallyEq
    filter_upwards [continuousAt_const.eventually_lt continuous_norm.continuousAt (lt_of_not_ge hx)]
      with y hy using rayWidth_eq_zero L hy.le

theorem contDiffAt_rayWidth {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ < 1) :
    ContDiffAt ℝ ∞ (rayWidth L) x := by
  have hT := (contDiff_rayOuterTime hL).contDiffAt (x := x)
  have ha := contDiffAt_rayHeight hx
  exact (ha.mul (hT.sub ha)).div (contDiffAt_const.mul hT)
    (mul_ne_zero (by norm_num) (rayOuterTime_pos hL hx.le).ne')

end SmoothPoincare.MasterTwo.OneSurvivor
