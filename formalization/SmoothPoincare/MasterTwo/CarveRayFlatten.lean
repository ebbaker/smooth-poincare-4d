import SmoothPoincare.MasterTwo.CarveRayFiber
import SmoothPoincare.MasterTwo.CarveRayGeometry
import SmoothPoincare.MasterTwo.CarveRayRim

/-! # The supported comparison between the marked flat disk and hemisphere

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Owner
19-E02, R05 exchange at 28f3f69e6ee6. Actual serving variant and effort
unavailable. Physical coordinates are normalized on each side of the same
attaching disk. The cut and the flat half-space use their subspace topologies.
-/

noncomputable section

open Set Filter
open scoped Topology ContDiff
namespace SmoothPoincare.MasterTwo.OneSurvivor
open CarveOneSurvivorShell (hemisphere hemisphere_rim)

/-- In physical coordinates the abscissa on the wall is recovered from both
the horizontal coordinate and the height of the mark. -/
def flattenRay (L : ℝ) (p : Point) : Point :=
  let x := rayBase p
  rayPoint x (rayStep (rayHeight x) (rayWidth L x) p.2)

/-- Restore the unique point on the retained part of the same ray. -/
def restoreRay (L : ℝ) (p : Point) : Point :=
  let x := rayBase p
  rayPoint x (rayUndo (rayHeight x) (rayWidth L x) p.2)

theorem flattenRay_mem {L : ℝ} (hL : 1 < L) {p : Point} (hp : p ∈ rayExterior) :
    0 ≤ (flattenRay L p).2 := by
  apply (rayStep_nonneg_iff (rayHeight_nonneg _) (rayWidth_nonneg hL _)).mpr
  apply (rayHeight_le_iff_square_ge _ hp.1).mpr
  simpa only [rayPoint_rayBase p hp.1] using hp.2

theorem restoreRay_mem {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2) :
    restoreRay L p ∈ rayExterior := by
  have h := (rayUndo_ge_base_iff (rayHeight_nonneg (rayBase p)) (rayWidth_nonneg hL (rayBase p))).2 hp
  have ht := (rayHeight_nonneg (rayBase p)).trans h
  exact ⟨ht, (rayHeight_le_iff_square_ge _ ht).mp h⟩

theorem flattenRay_restoreRay {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2) :
    flattenRay L (restoreRay L p) = p := by
  have ht : 0 ≤ rayUndo (rayHeight (rayBase p)) (rayWidth L (rayBase p)) p.2 := (restoreRay_mem hL hp).1
  have hb : rayBase (restoreRay L p) = rayBase p := rayBase_rayPoint _ ht
  unfold flattenRay
  dsimp only
  rw [hb]
  change rayPoint (rayBase p) (rayStep _ _ (rayUndo _ _ p.2)) = p
  rw [rayStep_rayUndo (rayHeight_nonneg _) (rayWidth_nonneg hL _), rayPoint_rayBase p hp]

theorem restoreRay_flattenRay {L : ℝ} (hL : 1 < L) {p : Point} (hp : p ∈ rayExterior) :
    restoreRay L (flattenRay L p) = p := by
  have ht : 0 ≤ rayStep (rayHeight (rayBase p)) (rayWidth L (rayBase p)) p.2 := flattenRay_mem hL hp
  have hb : rayBase (flattenRay L p) = rayBase p := rayBase_rayPoint _ ht
  unfold restoreRay
  dsimp only
  rw [hb]
  change rayPoint (rayBase p) (rayUndo _ _ (rayStep _ _ p.2)) = p
  rw [rayUndo_rayStep (rayHeight_nonneg _) (rayWidth_nonneg hL _), rayPoint_rayBase p hp.1]

private theorem continuousAt_parameters {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2) :
    ContinuousAt (fun q : Point => (rayHeight (rayBase q), rayWidth L (rayBase q), q.2)) p := by
  have hb := (contDiffAt_rayBase (p := p) (by linarith)).continuousAt
  exact (continuous_rayHeight.continuousAt.comp hb).prodMk
    (((continuous_rayWidth hL).continuousAt.comp hb).prodMk continuousAt_snd)

/-- Joint continuity includes sequences changing rays and approaching the rim. -/
theorem continuousAt_flattenRay {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2) :
    ContinuousAt (flattenRay L) p := by
  have hb := (contDiffAt_rayBase (p := p) (by linarith)).continuousAt
  let params := fun q : Point => (rayHeight (rayBase q), rayWidth L (rayBase q), q.2)
  have hparams : ContinuousAt params p := continuousAt_parameters hL hp
  have hc : ContinuousAt (fun w : ℝ × ℝ × ℝ => rayStep w.1 w.2.1 w.2.2) (params p) := by
    by_cases hx : ‖rayBase p‖ < 1
    · exact (rayStep_contDiffAt (rayWidth_pos hL hx)).continuousAt
    · exact rayStep_continuousAt_zero_base (rayHeight_eq_zero (le_of_not_gt hx))
  exact contDiff_rayPoint.continuous.continuousAt.comp (hb.prodMk (hc.comp hparams))

theorem continuousAt_restoreRay {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2) :
    ContinuousAt (restoreRay L) p := by
  have hb := (contDiffAt_rayBase (p := p) (by linarith)).continuousAt
  let params := fun q : Point => (rayHeight (rayBase q), rayWidth L (rayBase q), q.2)
  have hparams : ContinuousAt params p := continuousAt_parameters hL hp
  have hc : ContinuousAt (fun w : ℝ × ℝ × ℝ => rayUndo w.1 w.2.1 w.2.2) (params p) := by
    by_cases hx : ‖rayBase p‖ < 1
    · exact (rayUndo_contDiffAt (rayHeight_pos hx) (rayWidth_pos hL hx)).continuousAt
    · exact rayUndo_continuousAt_zero_base (rayHeight_eq_zero (le_of_not_gt hx))
  exact contDiff_rayPoint.continuous.continuousAt.comp (hb.prodMk (hc.comp hparams))

/-- One homeomorphism of the entire physical domains, with the full rim retained. -/
def flatDiskRayHomeomorph {L : ℝ} (hL : 1 < L) :
    rayExterior ≃ₜ {p : Point // 0 ≤ p.2} where
  toFun p := ⟨flattenRay L p, flattenRay_mem hL p.property⟩
  invFun p := ⟨restoreRay L p, restoreRay_mem hL p.property⟩
  left_inv p := Subtype.ext (restoreRay_flattenRay hL p.property)
  right_inv p := Subtype.ext (flattenRay_restoreRay hL p.property)
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuousOn_iff_continuous_domRestrict.mp
      (fun p hp => (continuousAt_flattenRay hL hp.1).continuousWithinAt)
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuousOn_iff_continuous_domRestrict.mp
      (fun p hp => (continuousAt_restoreRay hL hp).continuousWithinAt)

theorem ray_identity_of_outside_base {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2)
    (hx : 1 ≤ ‖rayBase p‖) : flattenRay L p = p ∧ restoreRay L p = p := by
  simp only [flattenRay, restoreRay, rayHeight_eq_zero hx, rayStep_zero_base,
    rayUndo_zero_base (rayWidth_nonneg hL _), rayPoint_rayBase p hp, and_self]

theorem ray_identity_of_radius {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2)
    (hr : L^2 ≤ square p) : flattenRay L p = p ∧ restoreRay L p = p := by
  by_cases hx : ‖rayBase p‖ < 1
  · have hbound := rayHeight_add_width_le_of_square_ge hL hx hp
        (by rwa [rayPoint_rayBase p hp])
    simp only [flattenRay, restoreRay, rayStep_eq_self (rayWidth_pos hL hx) hbound,
      rayUndo_eq_self (rayHeight_nonneg _) (rayWidth_pos hL hx) hbound, rayPoint_rayBase p hp, and_self]
  · exact ray_identity_of_outside_base hL hp (le_of_not_gt hx)

/-- Both ambient functions are smooth on the open set of modified rays. -/
theorem ray_smooth_inside_base {L : ℝ} (hL : 1 < L) {p : Point}
    (hp : 0 ≤ p.2) (hx : ‖rayBase p‖ < 1) :
    ContDiffAt ℝ ∞ (flattenRay L) p ∧ ContDiffAt ℝ ∞ (restoreRay L) p := by
  have hb := contDiffAt_rayBase (p := p) (by linarith)
  let params := fun q : Point => (rayHeight (rayBase q), rayWidth L (rayBase q), q.2)
  have hparams : ContDiffAt ℝ ∞ params p :=
    ((contDiffAt_rayHeight hx).comp p hb).prodMk
      (((contDiffAt_rayWidth hL hx).comp p hb).prodMk contDiffAt_snd)
  exact ⟨contDiff_rayPoint.contDiffAt.comp p
    (hb.prodMk ((rayStep_contDiffAt (rayWidth_pos hL hx)).comp p hparams)),
    contDiff_rayPoint.contDiffAt.comp p
    (hb.prodMk ((rayUndo_contDiffAt (rayHeight_pos hx) (rayWidth_pos hL hx)).comp p hparams))⟩

private theorem identity_above_width {L : ℝ} (hL : 1 < L) {q : Point} (hq : 0 ≤ q.2)
    (ht : rayHeight (rayBase q) + rayWidth L (rayBase q) ≤ q.2) :
    flattenRay L q = q ∧ restoreRay L q = q := by
  by_cases hx : ‖rayBase q‖ < 1
  · simp only [flattenRay, restoreRay, rayStep_eq_self (rayWidth_pos hL hx) ht,
      rayUndo_eq_self (rayHeight_nonneg _) (rayWidth_pos hL hx) ht, rayPoint_rayBase q hq, and_self]
  · exact ray_identity_of_outside_base hL hq (le_of_not_gt hx)

/-- On a rim ray at positive height both maps agree locally with the identity,
including nearby rays on either side of the base sphere. -/
theorem ray_identity_near_positive_rim {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 < p.2)
    (hx : ‖rayBase p‖ = 1) :
    ∀ᶠ q in 𝓝 p, flattenRay L q = q ∧ restoreRay L q = q := by
  have hb := (contDiffAt_rayBase (p := p) (by linarith)).continuousAt
  have ha := continuous_rayHeight.continuousAt.comp hb
  have hw := (continuous_rayWidth hL).continuousAt.comp hb
  have hlt : rayHeight (rayBase p) + rayWidth L (rayBase p) < p.2 := by
    have hh := rayHeight_eq_zero hx.ge
    linarith [rayWidth_le_height hL (rayBase p)]
  have he : ∀ᶠ q in 𝓝 p, rayHeight (rayBase q) + rayWidth L (rayBase q) < q.2 :=
    (ha.add hw).eventually_lt continuousAt_snd hlt
  filter_upwards [he] with q hq
  exact identity_above_width hL ((add_nonneg (rayHeight_nonneg _) (rayWidth_nonneg hL _)).trans hq.le) hq.le

/-- Smoothness up to the flat wall on both sides off its unit rim. -/
theorem ray_smooth_off_rim {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2)
    (hoff : ‖rayBase p‖ ≠ 1 ∨ 0 < p.2) :
    ContDiffWithinAt ℝ ∞ (flattenRay L) {q | 0 ≤ q.2} p ∧
    ContDiffWithinAt ℝ ∞ (restoreRay L) {q | 0 ≤ q.2} p := by
  rcases lt_trichotomy ‖rayBase p‖ 1 with hin | heq | hout
  · exact ⟨(ray_smooth_inside_base hL hp hin).1.contDiffWithinAt,
      (ray_smooth_inside_base hL hp hin).2.contDiffWithinAt⟩
  · have he := ray_identity_near_positive_rim hL (hoff.resolve_left (fun h => h heq)) heq
    exact ⟨(contDiffAt_id.congr_of_eventuallyEq (he.mono fun _ h => h.1)).contDiffWithinAt,
      (contDiffAt_id.congr_of_eventuallyEq (he.mono fun _ h => h.2)).contDiffWithinAt⟩
  · have hb := (contDiffAt_rayBase (p := p) (by linarith)).continuousAt.norm
    have he : ∀ᶠ q in 𝓝 p, 1 < ‖rayBase q‖ := continuousAt_const.eventually_lt hb hout
    have he' : ∀ᶠ q in 𝓝[{q : Point | 0 ≤ q.2}] p, flattenRay L q = q ∧ restoreRay L q = q := by
      filter_upwards [he.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with q hx hq
      exact ray_identity_of_outside_base hL hq hx.le
    have hhere := ray_identity_of_outside_base hL hp hout.le
    exact ⟨contDiffWithinAt_id.congr_of_eventuallyEq (he'.mono fun _ h => h.1) hhere.1,
      contDiffWithinAt_id.congr_of_eventuallyEq (he'.mono fun _ h => h.2) hhere.2⟩

theorem flattenRay_hemisphere (L : ℝ) {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    flattenRay L (hemisphere x) = (x,0) := by
  rw [← rayPoint_height_eq_hemisphere hx]
  simp only [flattenRay, rayBase_rayPoint _ (rayHeight_nonneg x), rayPoint_height,
    rayStep_at_base, rayPoint_zero]

theorem restoreRay_disk {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    restoreRay L (x,0) = hemisphere x := by
  rw [← rayPoint_zero x]
  simp only [restoreRay, rayPoint_height, rayBase_rayPoint x (le_refl 0),
    rayUndo_at_zero (rayHeight_nonneg x) (rayWidth_nonneg hL x), rayPoint_height_eq_hemisphere hx]

theorem flattenRay_height_not_differentiable_at_rim {L : ℝ} (hL : 1 < L)
    (x : Horizontal) (hx : ‖x‖ = 1) :
    ¬ DifferentiableWithinAt ℝ (fun p : Point => (flattenRay L p).2) rayExterior (x,0) := by
  apply no_rawRim_height_derivative x hx
  · intro s hs
    have hzero : (0:ℝ) ≤ (((1+s) • x, (0:ℝ)) : Point).2 := le_refl 0
    have hb : 1 ≤ ‖rayBase (((1+s) • x),0)‖ := by
      simp [rayBase, norm_smul, hx, abs_of_nonneg (by linarith [hs.1] : 0 ≤ 1+s), hs.1]
    exact congrArg Prod.snd (ray_identity_of_outside_base hL hzero hb).1
  · intro s hs
    have hb : 1 ≤ ‖rayBase (rayPoint x s)‖ := by rw [rayBase_rayPoint x hs.1, hx]
    exact congrArg Prod.snd (ray_identity_of_outside_base hL (p := rayPoint x s) hs.1 hb).1
  · intro s hs
    have hn : ‖(1-s) • x‖ ≤ 1 := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [hs.2]), hx, mul_one]
      linarith [hs.1]
    exact congrArg Prod.snd (flattenRay_hemisphere L hn)

end SmoothPoincare.MasterTwo.OneSurvivor
