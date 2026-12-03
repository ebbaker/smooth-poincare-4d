import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-! # The Euclidean shell for one split survivor

A radius-one coordinate four-ball has an inner coordinate ball of radius
`1/2`. The outer attaching ball is the closed upper hemisphere. The
stereographic coordinates extend past its rim, and signed radial coordinates
extend past each spherical boundary. These are formulas for the local block.
Identifying this block with a prescribed rounded boundary-sum region requires
a placement compatible with its actual smoothing and with the unchanged piece.

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Input:
owner 19 R04 and CRV B03, base `67d962dafe80` plus the R04 working tree.
Selected Astra/ultra lead and bounded Sol 6.2/ultra execution. Realized serving
and effort telemetry unavailable.
-/

open Set
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo.CarveOneSurvivorShell

noncomputable section

abbrev Tangential := EuclideanSpace ℝ (Fin 3)
abbrev Ambient := Tangential × ℝ

/-- Euclidean length in the four coordinates, irrespective of the product norm
used for the ambient calculus. -/
def radius (x : Ambient) : ℝ := Real.sqrt (‖x.1‖ ^ 2 + x.2 ^ 2)

/-- The punctured local block, including both bounding spheres. -/
def shell : Set Ambient := {x | 1 / 2 ≤ radius x ∧ radius x ≤ 1}

/-- The marked outer face, including the entire common rim with the lower hemisphere. -/
def attachingFace : Set Ambient := {x | radius x = 1 ∧ 0 ≤ x.2}

/-- Inverse stereographic projection from the south pole. -/
def hemisphere (u : Tangential) : Ambient :=
  ((2 / (1 + ‖u‖ ^ 2)) • u, (1 - ‖u‖ ^ 2) / (1 + ‖u‖ ^ 2))

/-- Position at positive radius in the same angular chart. -/
def radial (p : Tangential × ℝ) : Ambient := p.2 • hemisphere p.1

/-- Inverse on the complement of the nonpositive vertical axis. -/
def radialInv (x : Ambient) : Tangential × ℝ :=
  ((radius x + x.2)⁻¹ • x.1, radius x)

private theorem denominator_pos (u : Tangential) : 0 < 1 + ‖u‖ ^ 2 := by positivity

private theorem radius_sq (x : Ambient) : radius x ^ 2 = ‖x.1‖ ^ 2 + x.2 ^ 2 :=
  Real.sq_sqrt (by positivity)

private theorem radius_nonneg (x : Ambient) : 0 ≤ radius x := Real.sqrt_nonneg _

/-- Every direction produced by the attaching parametrization is unit. -/
theorem radius_hemisphere (u : Tangential) : radius (hemisphere u) = 1 := by
  have hd := denominator_pos u
  apply (sq_eq_sq₀ (radius_nonneg _) zero_le_one).mp
  rw [radius_sq]
  change ‖(2 / (1 + ‖u‖ ^ 2) : ℝ) • u‖ ^ 2 +
    ((1 - ‖u‖ ^ 2) / (1 + ‖u‖ ^ 2)) ^ 2 = 1 ^ 2
  rw [norm_smul, Real.norm_of_nonneg (div_nonneg (by norm_num) hd.le)]
  field_simp
  ring

/-- Radius scales by a nonnegative radial factor. -/
theorem radius_smul {a : ℝ} (ha : 0 ≤ a) (x : Ambient) : radius (a • x) = a * radius x := by
  apply (sq_eq_sq₀ (radius_nonneg _) (mul_nonneg ha (radius_nonneg _))).mp
  rw [radius_sq, mul_pow, radius_sq]
  change ‖a • x.1‖ ^ 2 + (a * x.2) ^ 2 = _
  rw [norm_smul, Real.norm_of_nonneg ha]
  ring

/-- The chart's second parameter is precisely the Euclidean radius. -/
theorem radius_radial {p : Tangential × ℝ} (hp : 0 ≤ p.2) : radius (radial p) = p.2 := by
  rw [radial, radius_smul hp, radius_hemisphere, mul_one]

/-- Unit-ball parameters give precisely the nonnegative height condition. -/
theorem hemisphere_height_nonneg_iff (u : Tangential) : 0 ≤ (hemisphere u).2 ↔ ‖u‖ ≤ 1 := by
  change 0 ≤ (1 - ‖u‖ ^ 2) / (1 + ‖u‖ ^ 2) ↔ ‖u‖ ≤ 1
  rw [le_div_iff₀ (denominator_pos u), zero_mul, sub_nonneg]
  have h := (sq_le_sq₀ (norm_nonneg u) (show (0 : ℝ) ≤ 1 from zero_le_one)).symm
  norm_num only [one_pow] at h
  exact h.symm

/-- The disk rim is precisely the equator in the outer face. -/
theorem hemisphere_height_zero_iff (u : Tangential) : (hemisphere u).2 = 0 ↔ ‖u‖ = 1 := by
  change (1 - ‖u‖ ^ 2) / (1 + ‖u‖ ^ 2) = 0 ↔ ‖u‖ = 1
  rw [div_eq_zero_iff, or_iff_left (denominator_pos u).ne']
  rw [sub_eq_zero]
  rw [show ((1 : ℝ) = ‖u‖ ^ 2) ↔ ‖u‖ ^ 2 = 1 from eq_comm]
  have h := sq_eq_sq₀ (norm_nonneg u) (show (0 : ℝ) ≤ 1 from zero_le_one)
  norm_num only [one_pow] at h
  exact h

/-- Recover both coordinates, including at the rim and on its enlarged angular patch. -/
theorem radialInv_radial {p : Tangential × ℝ} (hp : 0 < p.2) : radialInv (radial p) = p := by
  obtain ⟨u, r⟩ := p
  change 0 < r at hp
  have hr : radius (radial (u, r)) = r := radius_radial hp.le
  have hd := denominator_pos u
  apply Prod.ext
  · change ((radius (radial (u, r)) + r * ((1 - ‖u‖ ^ 2) / (1 + ‖u‖ ^ 2)))⁻¹ : ℝ) •
      (r • ((2 / (1 + ‖u‖ ^ 2) : ℝ) • u)) = u
    rw [hr, smul_smul, smul_smul]
    have hsum : r + r * ((1 - ‖u‖ ^ 2) / (1 + ‖u‖ ^ 2)) = r * (2 / (1 + ‖u‖ ^ 2)) := by
      field_simp
      ring
    rw [hsum, mul_assoc, inv_mul_cancel₀ (mul_ne_zero hp.ne' (div_ne_zero (by norm_num) hd.ne')),
      one_smul]
  · exact hr

/-- Every point in the open angular chart is recovered by the displayed inverse. -/
theorem radial_radialInv {x : Ambient} (hx : 0 < radius x + x.2) : radial (radialInv x) = x := by
  let r := radius x
  let d := r + x.2
  have hd : 0 < d := hx
  have hr : r ^ 2 = ‖x.1‖ ^ 2 + x.2 ^ 2 := radius_sq x
  have hq : ‖d⁻¹ • x.1‖ ^ 2 = ‖x.1‖ ^ 2 / d ^ 2 := by
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hd.le), mul_pow, inv_pow, div_eq_inv_mul]
  have hs : ‖d⁻¹ • x.1‖ ^ 2 = (r - x.2) / d := by
    rw [hq]
    field_simp
    nlinarith [hr]
  have hden : 1 + ‖d⁻¹ • x.1‖ ^ 2 = 2 * r / d := by
    rw [hs]
    field_simp
    dsimp [d]
    ring
  have hnum : 1 - ‖d⁻¹ • x.1‖ ^ 2 = 2 * x.2 / d := by
    rw [hs]
    field_simp
    dsimp [d]
    ring
  have hrne : r ≠ 0 := by
    intro hz
    have hxz : x.2 = 0 := by
      nlinarith [sq_nonneg ‖x.1‖, sq_nonneg x.2]
    exact hd.ne' (by simp [d, hz, hxz])
  apply Prod.ext
  · change r • ((2 / (1 + ‖d⁻¹ • x.1‖ ^ 2) : ℝ) • (d⁻¹ • x.1)) = x.1
    rw [hden, smul_smul, smul_smul]
    have hcoef : r * (2 / (2 * r / d)) * d⁻¹ = 1 := by
      field_simp
    rw [hcoef, one_smul]
  · change r * ((1 - ‖d⁻¹ • x.1‖ ^ 2) / (1 + ‖d⁻¹ • x.1‖ ^ 2)) = x.2
    rw [hnum, hden]
    field_simp

/-- The closed attaching ball parametrizes the entire marked face. -/
theorem image_hemisphere_ball : hemisphere '' {u | ‖u‖ ≤ 1} = attachingFace := by
  ext x
  constructor
  · rintro ⟨u, hu, rfl⟩
    exact ⟨radius_hemisphere u, (hemisphere_height_nonneg_iff u).mpr hu⟩
  · rintro ⟨hr, hz⟩
    have hd : 0 < radius x + x.2 := by linarith
    have he := radial_radialInv hd
    change radius x • hemisphere (radialInv x).1 = x at he
    rw [hr, one_smul] at he
    refine ⟨(radialInv x).1, (hemisphere_height_nonneg_iff _).mp ?_, he⟩
    rwa [he]

/-- The outer signed collar, positive inward. -/
def outerCollar (p : Tangential × ℝ) : Ambient := radial (p.1, 1 - p.2)

/-- Recover the outer angular coordinate and the inward signed coordinate. -/
def outerCollarInv (x : Ambient) : Tangential × ℝ := ((radialInv x).1, 1 - radius x)

/-- The inner signed collar, positive outward from the removed ball, hence inward
for the retained shell. Its first argument permits every unit direction. -/
def innerCollar (p : Ambient × ℝ) : Ambient := (1 / 2 + p.2) • p.1

/-- Recover the unit direction and inward collar parameter in the inner chart. -/
def innerCollarInv (x : Ambient) : Ambient × ℝ := ((radius x)⁻¹ • x, radius x - 1 / 2)

/-- The outer signed collar recovers the marked angular coordinate and signed depth. -/
theorem radialInv_outerCollar {p : Tangential × ℝ} (hp : p.2 < 1) :
    radialInv (outerCollar p) = (p.1, 1 - p.2) := radialInv_radial (sub_pos.mpr hp)

/-- The outer collar and its signed inverse preserve the actual parameter pair. -/
theorem outerCollarInv_outerCollar {p : Tangential × ℝ} (hp : p.2 < 1) :
    outerCollarInv (outerCollar p) = p := by
  have hc := radialInv_outerCollar hp
  apply Prod.ext
  · change (radialInv (outerCollar p)).1 = p.1
    rw [hc]
  · change 1 - (radialInv (outerCollar p)).2 = p.2
    rw [hc]
    simp

/-- The same inverse recovers every point on the signed attaching chart. -/
theorem outerCollar_outerCollarInv {x : Ambient} (hx : 0 < radius x + x.2) :
    outerCollar (outerCollarInv x) = x := by
  change radial ((radialInv x).1, 1 - (1 - radius x)) = x
  simp only [sub_sub_cancel]
  exact radial_radialInv hx

/-- The two exact radial functions locate the signed collars relative to the shell. -/
theorem radius_outerCollar {p : Tangential × ℝ} (hp : p.2 ≤ 1) :
    radius (outerCollar p) = 1 - p.2 := radius_radial (sub_nonneg.mpr hp)

theorem radius_innerCollar {p : Ambient × ℝ} (hu : radius p.1 = 1) (hp : -(1 / 2 : ℝ) ≤ p.2) :
    radius (innerCollar p) = 1 / 2 + p.2 := by
  exact (radius_smul (by linarith : 0 ≤ (1 / 2 : ℝ) + p.2) p.1).trans (by rw [hu, mul_one])

/-- The signed inner collar has an inverse on all unit directions. -/
theorem innerCollarInv_innerCollar {p : Ambient × ℝ} (hu : radius p.1 = 1)
    (hs : -(1 / 2 : ℝ) < p.2) : innerCollarInv (innerCollar p) = p := by
  have hd : 0 < (1 / 2 : ℝ) + p.2 := by linarith
  have hr := radius_innerCollar hu hs.le
  apply Prod.ext
  · change (radius (innerCollar p))⁻¹ • ((1 / 2 + p.2) • p.1) = p.1
    rw [hr, smul_smul, inv_mul_cancel₀ hd.ne', one_smul]
  · change radius (innerCollar p) - 1 / 2 = p.2
    rw [hr]
    ring

/-- The inverse inner collar works at every nonzero radius and has unit direction. -/
theorem innerCollar_innerCollarInv {x : Ambient} (hx : 0 < radius x) :
    radius (innerCollarInv x).1 = 1 ∧ innerCollar (innerCollarInv x) = x := by
  constructor
  · change radius ((radius x)⁻¹ • x) = 1
    rw [radius_smul (inv_nonneg.mpr hx.le), inv_mul_cancel₀ hx.ne']
  · change (1 / 2 + (radius x - 1 / 2)) • ((radius x)⁻¹ • x) = x
    rw [show (1 / 2 : ℝ) + (radius x - 1 / 2) = radius x by ring, smul_smul,
      mul_inv_cancel₀ hx.ne', one_smul]

/-- Over the full boundary disk the outer collar lies in the shell on the
inward half of the signed chart. This also holds beyond the rim. -/
theorem outerCollar_mem_shell_iff {p : Tangential × ℝ} (hs : |p.2| < 1 / 8) :
    outerCollar p ∈ shell ↔ 0 ≤ p.2 := by
  have hb := (abs_lt.mp hs).2
  change 1 / 2 ≤ radius (outerCollar p) ∧ radius (outerCollar p) ≤ 1 ↔ _
  rw [radius_outerCollar (by linarith)]
  constructor
  · intro h
    linarith [h.2]
  · intro h
    constructor <;> linarith

/-- The entire inner sphere has the opposite signed radial formula and the
same inward membership convention. -/
theorem innerCollar_mem_shell_iff {p : Ambient × ℝ} (hu : radius p.1 = 1)
    (hs : |p.2| < 1 / 8) : innerCollar p ∈ shell ↔ 0 ≤ p.2 := by
  obtain ⟨ha, hb⟩ := abs_lt.mp hs
  change 1 / 2 ≤ radius (innerCollar p) ∧ radius (innerCollar p) ≤ 1 ↔ _
  rw [radius_innerCollar hu (by linarith)]
  constructor
  · intro h
    linarith [h.1]
  · intro h
    constructor <;> linarith

/-- The two signed collars of width `1/8` are disjoint, with the inner one
strictly nearer the center. -/
theorem radius_innerCollar_lt_outerCollar {p : Ambient × ℝ} {q : Tangential × ℝ}
    (hu : radius p.1 = 1) (hp : |p.2| < 1 / 8) (hq : |q.2| < 1 / 8) :
    radius (innerCollar p) < radius (outerCollar q) := by
  obtain ⟨hpa, hpb⟩ := abs_lt.mp hp
  have hqb := (abs_lt.mp hq).2
  rw [radius_innerCollar hu (by linarith), radius_outerCollar (by linarith)]
  linarith

/-- A point is on the marked disk precisely at signed depth zero and in the
closed unit parameter ball, including the rim. -/
theorem outerCollar_mem_attachingFace_iff {p : Tangential × ℝ} (hp : p.2 < 1) :
    outerCollar p ∈ attachingFace ↔ p.2 = 0 ∧ ‖p.1‖ ≤ 1 := by
  change radius (outerCollar p) = 1 ∧ 0 ≤ (1 - p.2) * (hemisphere p.1).2 ↔ _
  rw [radius_outerCollar hp.le, mul_nonneg_iff_of_pos_left (sub_pos.mpr hp),
    hemisphere_height_nonneg_iff]
  constructor
  · rintro ⟨h, hu⟩
    exact ⟨by linarith, hu⟩
  · rintro ⟨h, hu⟩
    exact ⟨by linarith, hu⟩

/-- On every rim direction the displayed angular coordinate is the original equatorial point. -/
theorem hemisphere_rim {u : Tangential} (hu : ‖u‖ = 1) : hemisphere u = (u, 0) := by
  simp [hemisphere, hu]
  norm_num

/-- The outer inward velocity is minus the unit radial vector. The outward-first
normal is consequently the positive radial vector. -/
theorem hasDerivAt_outerCollar (u : Tangential) (s : ℝ) :
    HasDerivAt (fun t : ℝ => outerCollar (u, t)) (-hemisphere u) s := by
  have h : HasDerivAt (fun t : ℝ => 1 - t) (-1) s := (hasDerivAt_id s).const_sub 1
  simpa [outerCollar, radial] using h.smul_const (hemisphere u)

/-- The inner inward velocity is the positive unit radial vector when the
direction is unit. The shell's outward-first normal there is its negative. -/
theorem hasDerivAt_innerCollar (x : Ambient) (s : ℝ) :
    HasDerivAt (fun t : ℝ => innerCollar (x, t)) x s := by
  have h : HasDerivAt (fun t : ℝ => 1 / 2 + t) 1 s := (hasDerivAt_id s).const_add (1 / 2)
  simpa [innerCollar] using h.smul_const x

/-- The radial formula for the attaching face is smooth even across its rim. -/
theorem contDiff_radial : ContDiff ℝ ∞ radial := by
  have hsq : ContDiff ℝ ∞ (fun p : Tangential × ℝ => ‖p.1‖ ^ 2) :=
    (contDiff_norm_sq ℝ).comp contDiff_fst
  have hd : ContDiff ℝ ∞ (fun p : Tangential × ℝ => 1 + ‖p.1‖ ^ 2) := contDiff_const.add hsq
  have hhor : ContDiff ℝ ∞ (fun p : Tangential × ℝ => (2 / (1 + ‖p.1‖ ^ 2) : ℝ) • p.1) :=
    (contDiff_const.div hd (fun p => (denominator_pos p.1).ne')).smul contDiff_fst
  have hvert : ContDiff ℝ ∞ (fun p : Tangential × ℝ => (1 - ‖p.1‖ ^ 2) / (1 + ‖p.1‖ ^ 2)) :=
    (contDiff_const.sub hsq).div hd (fun p => (denominator_pos p.1).ne')
  exact contDiff_snd.smul (hhor.prodMk hvert)

private theorem contDiffAt_radius {x : Ambient} (hx : 0 < radius x) : ContDiffAt ℝ ∞ radius x := by
  have hs : ContDiff ℝ ∞ (fun y : Ambient => ‖y.1‖ ^ 2 + y.2 ^ 2) :=
    ((contDiff_norm_sq ℝ).comp contDiff_fst).add (contDiff_snd.pow 2)
  have hx' : ‖x.1‖ ^ 2 + x.2 ^ 2 ≠ 0 := by
    intro hz
    have he : radius x = 0 := by simp [radius, hz]
    exact hx.ne' he
  exact hs.contDiffAt.sqrt hx'

/-- The actual radial recovery map is smooth on its positive-radius chart. -/
theorem contDiffAt_radialInv {x : Ambient} (hr : 0 < radius x) (hd : 0 < radius x + x.2) :
    ContDiffAt ℝ ∞ radialInv x := by
  have hrad := contDiffAt_radius hr
  exact (((hrad.add contDiff_snd.contDiffAt).fun_inv hd.ne').smul contDiff_fst.contDiffAt).prodMk hrad

/-- The outer collar in its enlarged three-ball coordinates is jointly smooth. -/
theorem contDiff_outerCollar : ContDiff ℝ ∞ outerCollar :=
  contDiff_radial.comp (contDiff_fst.prodMk (contDiff_const.sub contDiff_snd))

/-- The recovery formulas are smooth on both sides of the outer face. -/
theorem contDiffAt_outerCollarInv {x : Ambient} (hr : 0 < radius x) (hd : 0 < radius x + x.2) :
    ContDiffAt ℝ ∞ outerCollarInv x :=
  (contDiffAt_radialInv hr hd).fst.prodMk
    ((contDiff_const (c := (1 : ℝ))).contDiffAt.sub (contDiffAt_radius hr))

/-- The inner signed collar has a smooth ambient extension in the direction variable. -/
theorem contDiff_innerCollar : ContDiff ℝ ∞ innerCollar :=
  (contDiff_const.add contDiff_snd).smul contDiff_fst

/-- The inverse collar is smooth on every nonzero radial chart. -/
theorem contDiffAt_innerCollarInv {x : Ambient} (hx : 0 < radius x) :
    ContDiffAt ℝ ∞ innerCollarInv x := by
  have hr := contDiffAt_radius hx
  exact ((hr.fun_inv hx.ne').smul contDiff_id.contDiffAt).prodMk
    (hr.sub (contDiff_const (c := (1 / 2 : ℝ))).contDiffAt)

/-- All unit directions are present in the product description, including the
south pole outside the outer attaching patch. -/
abbrev UnitDirection := {x : Ambient // radius x = 1}

/-- The entire shell is a product collar, with the outer face at depth `1/2`
measured from the inner sphere. The underlying maps are exactly the smooth
ambient collar formulas verified above. -/
def shellProductHomeomorph : (UnitDirection × Icc (0 : ℝ) (1 / 2)) ≃ₜ shell where
  toFun p := ⟨innerCollar (p.1.val, p.2.val), by
    have hr := radius_innerCollar (p := (p.1.val, p.2.val)) p.1.property
      (by linarith [p.2.property.1])
    change 1 / 2 ≤ radius (innerCollar (p.1.val, p.2.val)) ∧
      radius (innerCollar (p.1.val, p.2.val)) ≤ 1
    rw [hr]
    exact ⟨by linarith [p.2.property.1], by linarith [p.2.property.2]⟩⟩
  invFun x := ⟨⟨(innerCollarInv x.val).1, (innerCollar_innerCollarInv
    (by linarith [x.property.1])).1⟩, ⟨(innerCollarInv x.val).2, by
    change 0 ≤ radius x.val - 1 / 2 ∧ radius x.val - 1 / 2 ≤ 1 / 2
    exact ⟨by linarith [x.property.1], by linarith [x.property.2]⟩⟩⟩
  left_inv p := by
    have h := innerCollarInv_innerCollar (p := (p.1.val, p.2.val)) p.1.property
      (by linarith [p.2.property.1])
    exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
  right_inv x := Subtype.ext (innerCollar_innerCollarInv (by linarith [x.property.1])).2
  continuous_toFun := by
    exact (contDiff_innerCollar.continuous.comp
      ((continuous_subtype_val.comp continuous_fst).prodMk
        (continuous_subtype_val.comp continuous_snd))).subtype_mk _
  continuous_invFun := by
    have hc : Continuous (fun x : shell => innerCollarInv x.val) :=
      continuous_iff_continuousAt.mpr fun x =>
        (contDiffAt_innerCollarInv (by linarith [x.property.1])).continuousAt.comp
          continuous_subtype_val.continuousAt
    exact (hc.fst.subtype_mk _).prodMk (hc.snd.subtype_mk _)

end
end SmoothPoincare.MasterTwo.CarveOneSurvivorShell
