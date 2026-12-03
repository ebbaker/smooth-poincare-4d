import SmoothPoincare.MasterTwo.CarveRayFlatten
import SmoothPoincare.MasterTwo.CarveOneSurvivorAssembly

/-! # Literal collars of the two R05 attaching disks

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Input is 19-E02 at `28f3f69e6ee6` and its R05 coordinate exchange.
Actual serving model and effort unavailable. The coordinates before
normalization are the common physical coordinate `w` of the chosen model.
-/

noncomputable section
open Set Filter
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo.OneSurvivor

open CarveOneSurvivorShell (hemisphere hemisphere_rim)

/-- Convert between the puncture foot and the physical coordinate `w`. -/
def punctureRayNormalize (w : Point) : Point := (4 / square w) • w

/-- Convert from the physical coordinate `w` to the normalized summand foot. -/
def summandRayNormalize (w : Point) : Point := (4 : ℝ)⁻¹ • w

def punctureRayPhysical (L : ℝ) (p : Point) : Point :=
  punctureRayNormalize (restoreRay L p)

def summandRayPhysical (L : ℝ) (p : Point) : Point :=
  (4 : ℝ) • restoreRay L p

def punctureRayRead (L : ℝ) (w : Point) : Point :=
  flattenRay L (punctureRayNormalize w)

def summandRayRead (L : ℝ) (w : Point) : Point :=
  flattenRay L (summandRayNormalize w)

private theorem contDiff_squareRadius : ContDiff ℝ ∞ square :=
  ((contDiff_norm_sq ℝ).comp contDiff_fst).add (contDiff_snd.pow 2)

theorem contDiffAt_punctureRayNormalize {w : Point} (hw : square w ≠ 0) :
    ContDiffAt ℝ ∞ punctureRayNormalize w :=
  (contDiffAt_const.div contDiff_squareRadius.contDiffAt hw).smul contDiffAt_id

theorem contDiff_summandRayNormalize : ContDiff ℝ ∞ summandRayNormalize := by
  unfold summandRayNormalize
  fun_prop

theorem square_punctureRayNormalize {w : Point} (hw : square w ≠ 0) :
    square (punctureRayNormalize w) = 16 / square w := by
  rw [punctureRayNormalize, square_smul]
  field_simp
  norm_num

theorem punctureRayNormalize_involutive {w : Point} (hw : square w ≠ 0) :
    punctureRayNormalize (punctureRayNormalize w) = w := by
  have h := square_punctureRayNormalize hw
  unfold punctureRayNormalize at *
  rw [h, smul_smul]
  have he : (4 / (16 / square w)) * (4 / square w) = 1 := by
    field_simp
    norm_num
  rw [he, one_smul]

theorem summandRayNormalize_smul (v : Point) : summandRayNormalize ((4 : ℝ) • v) = v := by
  rw [summandRayNormalize, smul_smul]
  norm_num

theorem smul_summandRayNormalize (w : Point) : (4 : ℝ) • summandRayNormalize w = w := by
  rw [summandRayNormalize, smul_smul]
  norm_num

private theorem square_ne_zero_of_normalized_exterior {w : Point}
    (h : punctureRayNormalize w ∈ rayExterior) : square w ≠ 0 := by
  intro hw
  have hh := h.2
  simp only [punctureRayNormalize, hw, div_zero, zero_smul] at hh
  norm_num [square] at hh

/-- Read back both coordinates of the literal inward product on the puncture side. -/
theorem punctureRayRead_physical {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2) :
    punctureRayRead L (punctureRayPhysical L p) = p := by
  have h := (restoreRay_mem hL hp).2
  rw [punctureRayRead, punctureRayPhysical, punctureRayNormalize_involutive (by linarith),
    flattenRay_restoreRay hL hp]

/-- Read back both coordinates of the literal inward product on the summand side. -/
theorem summandRayRead_physical {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 ≤ p.2) :
    summandRayRead L (summandRayPhysical L p) = p := by
  rw [summandRayRead, summandRayPhysical, summandRayNormalize_smul, flattenRay_restoreRay hL hp]

theorem punctureRayPhysical_read {L : ℝ} (hL : 1 < L) {w : Point}
    (h : punctureRayNormalize w ∈ rayExterior) :
    punctureRayPhysical L (punctureRayRead L w) = w := by
  rw [punctureRayPhysical, punctureRayRead, restoreRay_flattenRay hL h,
    punctureRayNormalize_involutive (square_ne_zero_of_normalized_exterior h)]

theorem summandRayPhysical_read {L : ℝ} (hL : 1 < L) {w : Point}
    (h : summandRayNormalize w ∈ rayExterior) :
    summandRayPhysical L (summandRayRead L w) = w := by
  rw [summandRayPhysical, summandRayRead, restoreRay_flattenRay hL h, smul_summandRayNormalize]

/-- Both actual disk parametrizations give the same entire closed hemisphere. -/
theorem physicalRay_disks {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    punctureRayPhysical L (x, 0) = (4 : ℝ) • hemisphere x ∧
      summandRayPhysical L (x, 0) = (4 : ℝ) • hemisphere x := by
  have hs : square (hemisphere x) = 1 := by
    rw [← rayPoint_height_eq_hemisphere hx, square_rayPoint_rayHeight hx]
  simp [punctureRayPhysical, summandRayPhysical, restoreRay_disk hL hx, punctureRayNormalize, hs]

theorem physicalRay_disk_readbacks {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ ≤ 1) :
    punctureRayRead L ((4 : ℝ) • hemisphere x) = (x, 0) ∧
      summandRayRead L ((4 : ℝ) • hemisphere x) = (x, 0) := by
  obtain ⟨hp, hs⟩ := physicalRay_disks hL hx
  exact ⟨hp ▸ punctureRayRead_physical hL (p := (x, 0)) le_rfl,
    hs ▸ summandRayRead_physical hL (p := (x, 0)) le_rfl⟩

theorem physicalRay_rims {L : ℝ} (hL : 1 < L) {x : Horizontal} (hx : ‖x‖ = 1) :
    punctureRayPhysical L (x, 0) = ((4 : ℝ) • x, 0) ∧
      summandRayPhysical L (x, 0) = ((4 : ℝ) • x, 0) := by
  simpa [hemisphere_rim hx] using physicalRay_disks hL hx.le

/-- Positive inward depths go to opposite sides of the radius-four
hemisphere in the common physical coordinate. -/
theorem physicalRay_inward_sides {L : ℝ} (hL : 1 < L) {p : Point} (hp : 0 < p.2) :
    square (punctureRayPhysical L p) < 16 ∧ 16 < square (summandRayPhysical L p) := by
  let x := rayBase p
  have ha := rayHeight_nonneg x
  have hd := rayWidth_nonneg hL x
  have ht : rayHeight x < rayUndo (rayHeight x) (rayWidth L x) p.2 := by
    apply (rayStep_strictMono ha hd).lt_iff_lt.mp
    rwa [rayStep_at_base, rayStep_rayUndo ha hd]
  have hfirst := (rayHeight_le_iff_square_ge x ha).1 le_rfl
  have hnext := square_rayPoint_strictMonoOn x ha (ha.trans ht.le) ht
  have hv : 1 < square (restoreRay L p) := hfirst.trans_lt hnext
  have hpos : 0 < square (restoreRay L p) := by linarith
  constructor
  · rw [punctureRayPhysical, square_punctureRayNormalize hpos.ne']
    apply (div_lt_iff₀ hpos).2
    linarith
  · rw [summandRayPhysical, square_smul]
    nlinarith

/-- Outside the supported region on the puncture side, the original
normalization and its inverse give the whole comparison. -/
theorem punctureRay_identity_of_radius {L : ℝ} (hL : 1 < L) {w : Point}
    (hheight : 0 ≤ (punctureRayNormalize w).2) (hfar : L ^ 2 ≤ square (punctureRayNormalize w)) :
    punctureRayRead L w = punctureRayNormalize w ∧
      punctureRayPhysical L (punctureRayNormalize w) = w := by
  have h1 : 1 ≤ square (punctureRayNormalize w) := by nlinarith
  obtain ⟨hf, hr⟩ := ray_identity_of_radius hL hheight hfar
  refine ⟨hf, ?_⟩
  rw [punctureRayPhysical, hr, punctureRayNormalize_involutive
    (square_ne_zero_of_normalized_exterior ⟨hheight, h1⟩)]

theorem summandRay_identity_of_radius {L : ℝ} (hL : 1 < L) {w : Point}
    (hheight : 0 ≤ (summandRayNormalize w).2) (hfar : L ^ 2 ≤ square (summandRayNormalize w)) :
    summandRayRead L w = summandRayNormalize w ∧
      summandRayPhysical L (summandRayNormalize w) = w := by
  obtain ⟨hf, hr⟩ := ray_identity_of_radius hL hheight hfar
  exact ⟨hf, by rw [summandRayPhysical, hr, smul_summandRayNormalize]⟩

/-- On the overlap with the original `z` coordinates the normalized
puncture foot is exactly the R05 chart `foot`. -/
theorem punctureRayNormalize_exchange {z : Point} (hz : offset 1 z ≠ 0)
    (hw : square (exchange z) ≠ 0) :
    punctureRayNormalize (exchange z) = foot z := by
  have h : offset 1 (exchange z) ≠ 0 := by rw [exchange_offset z hz]; positivity
  simpa only [exchange_involutive z hz, punctureRayNormalize] using
    (foot_of_exchange (exchange z) h hw).symm

/-- The exact image of the core sphere has positive squared radius at
most nine. -/
theorem exchange_core_square {z : Point} (hz : square z = 4) :
    0 < square (exchange z) ∧ square (exchange z) ≤ 9 := by
  have hreg : offset 1 z ≠ 0 := offset_ne_of_square_ne_one z (by rw [hz]; norm_num)
  have hd : 0 < offset 1 z := lt_of_le_of_ne (offset_nonneg 1 z) hreg.symm
  have ht : -2 ≤ z.2 ∧ z.2 ≤ 2 := by
    unfold square at hz
    constructor
    · by_contra! h
      nlinarith [sq_nonneg ‖z.1‖, sq_nonneg (z.2 + 2)]
    · by_contra! h
      nlinarith [sq_nonneg ‖z.1‖, sq_nonneg (z.2 - 2)]
  have hplus : offset (-1) z = 5 + 2 * z.2 := by
    unfold offset square at *
    nlinarith
  have hminus : offset 1 z = 5 - 2 * z.2 := by
    unfold offset square at *
    nlinarith
  rw [exchange_square z hreg]
  exact ⟨div_pos (by rw [hplus]; linarith [ht.1]) hd,
    (div_le_iff₀ hd).2 (by rw [hplus, hminus]; linarith [ht.2])⟩

/-- Every point on the interior sphere seam is beyond the support in the
normalized foot, with strictly positive height there. -/
theorem punctureRay_core_outside {L : ℝ} (hL : 1 < L) (hLu : L < 4 / 3) {z : Point}
    (hz : square z = 4) :
    0 < (punctureRayNormalize (exchange z)).2 ∧
      L ^ 2 < square (punctureRayNormalize (exchange z)) := by
  have hreg : offset 1 z ≠ 0 := offset_ne_of_square_ne_one z (by rw [hz]; norm_num)
  have hd : 0 < offset 1 z := lt_of_le_of_ne (offset_nonneg 1 z) hreg.symm
  obtain ⟨hpos, hbound⟩ := exchange_core_square hz
  constructor
  · change 0 < (4 / square (exchange z)) * ((square z - 1) / offset 1 z)
    rw [hz]
    positivity
  · rw [square_punctureRayNormalize hpos.ne']
    have hr : L ^ 2 < (4 / 3 : ℝ) ^ 2 := (sq_lt_sq₀ (by linarith) (by norm_num)).2 hLu
    have hn : (4 / 3 : ℝ) ^ 2 ≤ 16 / square (exchange z) :=
      (le_div_iff₀ hpos).2 (by nlinarith)
    exact hr.trans_le hn

/-- The puncture sphere retains the original gluing label `z ↦ C(z)`,
with readback in the literal puncture foot. -/
theorem punctureRay_core_kept {L : ℝ} (hL : 1 < L) (hLu : L < 4 / 3) (z : PunctureSphere) :
    punctureRayRead L (targetFaces (Sum.inl z)).val = foot z.val ∧
      punctureRayPhysical L (foot z.val) = (targetFaces (Sum.inl z)).val := by
  change punctureRayRead L (exchange z.val) = foot z.val ∧
    punctureRayPhysical L (foot z.val) = exchange z.val
  obtain ⟨hheight, hfar⟩ := punctureRay_core_outside hL hLu z.property
  have hreg := offset_ne_of_square_ne_one z.val (by rw [z.property]; norm_num)
  have hfoot := punctureRayNormalize_exchange hreg (exchange_core_square z.property).1.ne'
  simpa only [hfoot] using punctureRay_identity_of_radius hL hheight.le hfar.le

/-- The entire core seam has an open neighborhood on which the supported
comparison agrees with the original coordinates in both directions. -/
theorem punctureRay_identity_near_core {L : ℝ} (hL : 1 < L) (hLu : L < 4 / 3)
    (z : PunctureSphere) :
    ∀ᶠ w in 𝓝 (targetFaces (Sum.inl z)).val,
      punctureRayRead L w = punctureRayNormalize w ∧
        punctureRayPhysical L (punctureRayNormalize w) = w := by
  change ∀ᶠ w in 𝓝 (exchange z.val), punctureRayRead L w = punctureRayNormalize w ∧
    punctureRayPhysical L (punctureRayNormalize w) = w
  obtain ⟨hheight, hfar⟩ := punctureRay_core_outside hL hLu z.property
  have hc := (contDiffAt_punctureRayNormalize (exchange_core_square z.property).1.ne').continuousAt
  have he := continuousAt_const.eventually_lt (continuousAt_snd.comp hc) hheight
  have hf := continuousAt_const.eventually_lt
    (contDiff_squareRadius.continuous.continuousAt.comp hc) hfar
  filter_upwards [he, hf] with w hw hwfar
  exact punctureRay_identity_of_radius hL hw.le hwfar.le

/-- The inward and outward rays in the flat wall force incompatible
first derivatives of the restored height at every rim label. -/
theorem restoreRay_height_not_differentiable_at_rim {L : ℝ} (hL : 1 < L)
    (x : Horizontal) (hx : ‖x‖ = 1) :
    ¬ DifferentiableWithinAt ℝ (fun p : Point => (restoreRay L p).2) {p | 0 ≤ p.2} (x, 0) := by
  intro hf
  let H := fun p : Point => (restoreRay L p).2
  let flat : Set Point := {p | 0 ≤ p.2}
  let A := fderivWithin ℝ H flat (x, 0)
  have hA : HasFDerivWithinAt H A flat (x, 0) := hf.hasFDerivWithinAt
  have h0 : (0 : ℝ) ∈ Icc 0 1 := by constructor <;> norm_num
  have measure (c : ℝ → Point) (v : Point) (g : ℝ → ℝ) (d : ℝ)
      (hc : HasDerivAt c v 0) (hz : c 0 = (x, 0)) (hm : MapsTo c (Icc 0 1) flat)
      (hg : HasDerivAt g d 0) (he : ∀ s ∈ Icc (0 : ℝ) 1, H (c s) = g s) : A v = d := by
    have hcA := (hz ▸ hA : HasFDerivWithinAt H A flat (c 0))
    have hv := hcA.comp_hasDerivWithinAt 0 hc.hasDerivWithinAt hm
    have hd := hv.congr_of_mem (fun s hs => (he s hs).symm) h0
    exact (hd.derivWithin (uniqueDiffOn_Icc_zero_one _ h0)).symm.trans
      (hg.hasDerivWithinAt.derivWithin (uniqueDiffOn_Icc_zero_one _ h0))
  have hlinOut : HasDerivAt (fun s : ℝ => (1 + s) • x) x 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).const_add 1).smul_const x
  have hlinIn : HasDerivAt (fun s : ℝ => (1 - s) • x) (-x) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).const_sub 1).smul_const x
  have hsq : HasDerivAt (fun s : ℝ => (1 - s) ^ 2) (-2) 0 := by
    convert! ((hasDerivAt_id (0 : ℝ)).const_sub 1).pow 2 using 1
    norm_num
  have hratio : HasDerivAt (fun s : ℝ => (1 - (1 - s) ^ 2) / (1 + (1 - s) ^ 2)) 1 0 := by
    have hden : (1 : ℝ) + (1 - 0) ^ 2 ≠ 0 := by norm_num
    convert! ((hsq.const_sub 1).div (hsq.const_add 1) hden) using 1
    norm_num
  have hOut := measure (fun s => ((1 + s) • x, 0)) (x, 0) (fun _ => 0) 0
    (hlinOut.prodMk (hasDerivAt_const _ _)) (by simp)
    (fun _ _ => (le_rfl : (0 : ℝ) ≤ 0)) (hasDerivAt_const _ _) (by
      intro s hs
      have hb : 1 ≤ ‖rayBase (((1 + s) • x), 0)‖ := by
        simp [rayBase, norm_smul, hx, abs_of_nonneg (by linarith [hs.1] : 0 ≤ 1 + s), hs.1]
      exact congrArg Prod.snd (ray_identity_of_outside_base hL le_rfl hb).2)
  have hIn := measure (fun s => ((1 - s) • x, 0)) (-x, 0) _ 1
    (hlinIn.prodMk (hasDerivAt_const _ _)) (by simp)
    (fun _ _ => (le_rfl : (0 : ℝ) ≤ 0)) hratio (by
      intro s hs
      have hn : ‖(1 - s) • x‖ ≤ 1 := by
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith [hs.2]), hx, mul_one]
        linarith [hs.1]
      change (restoreRay L ((1 - s) • x, 0)).2 = _
      rw [restoreRay_disk hL hn]
      simp [hemisphere, norm_smul, hx, sq_abs])
  have hneg : ((-x, 0) : Point) = -((x, 0) : Point) := by simp
  rw [hneg, map_neg, hOut, neg_zero] at hIn
  exact zero_ne_one hIn

end SmoothPoincare.MasterTwo.OneSurvivor
