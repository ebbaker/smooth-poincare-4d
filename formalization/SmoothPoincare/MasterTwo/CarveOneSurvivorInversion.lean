import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Tactic

/-! # The marked half-ball exchange for one split survivor

Prepared for Edward B. Baker III with OpenAI Codex, 3 December 2026, owner 19-E02
at base 67d962dafe80 plus R04. Actual serving variant and effort unavailable.
The puncture has radius one. The Euclidean squared radius below is independent
of the norm instance on a product.
-/

noncomputable section
open Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo.OneSurvivor

abbrev Horizontal := EuclideanSpace ℝ (Fin 3)
abbrev Point := Horizontal × ℝ

def square (p : Point) : ℝ := ‖p.1‖ ^ 2 + p.2 ^ 2
def offset (a : ℝ) (p : Point) : ℝ := ‖p.1‖ ^ 2 + (p.2 - a) ^ 2

/-- Invert about the north pole and reflect the three horizontal axes. -/
def exchange (p : Point) : Point :=
  ((-2 / offset 1 p) • p.1, (square p - 1) / offset 1 p)

/-- The source half-space chart, regular at the center of the attaching ball. -/
def foot (p : Point) : Point :=
  ((-8 / offset (-1) p) • p.1, 4 * (square p - 1) / offset (-1) p)

private theorem norm_smul_sq (a : ℝ) (h : Horizontal) :
    ‖a • h‖ ^ 2 = a ^ 2 * ‖h‖ ^ 2 := by
  rw [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]

theorem offset_nonneg (a : ℝ) (p : Point) : 0 ≤ offset a p := by
  unfold offset
  positivity

theorem exchange_square (p : Point) (hp : offset 1 p ≠ 0) :
    square (exchange p) = offset (-1) p / offset 1 p := by
  simp only [exchange, square, offset, norm_smul_sq] at *
  field_simp
  ring

theorem exchange_offset (p : Point) (hp : offset 1 p ≠ 0) :
    offset 1 (exchange p) = 4 / offset 1 p := by
  simp only [exchange, square, offset, norm_smul_sq] at *
  field_simp
  ring

theorem exchange_involutive (p : Point) (hp : offset 1 p ≠ 0) :
    exchange (exchange p) = p := by
  apply Prod.ext
  · change (-2 / offset 1 (exchange p)) • ((-2 / offset 1 p) • p.1) = p.1
    rw [exchange_offset p hp, smul_smul]
    convert one_smul ℝ p.1 using 2
    field_simp
    norm_num
  · change (square (exchange p) - 1) / offset 1 (exchange p) = p.2
    rw [exchange_square p hp, exchange_offset p hp]
    field_simp
    simp only [offset]
    ring

theorem exchange_height_nonneg_iff (p : Point) (hp : offset 1 p ≠ 0) :
    0 ≤ (exchange p).2 ↔ 1 ≤ square p := by
  have hd := lt_of_le_of_ne (offset_nonneg 1 p) (Ne.symm hp)
  change 0 ≤ (square p - 1) / offset 1 p ↔ _
  rw [le_div_iff₀ hd, zero_mul, sub_nonneg]

/-- The radius-two cut becomes a sphere of radius 4/3 centered at height 5/3.
The sign distinguishes its interior and exterior throughout the domain. -/
theorem exchange_interiorBall (p : Point) (hp : offset 1 p ≠ 0) :
    offset (5/3) (exchange p) - (4/3)^2 = (4 - square p) * (4/3) / offset 1 p := by
  simp only [exchange, square, offset, norm_smul_sq] at *
  field_simp
  ring

private theorem smooth_square : ContDiff ℝ ∞ square :=
  ((contDiff_norm_sq ℝ).comp contDiff_fst).add (contDiff_snd.pow 2)

private theorem smooth_offset (a : ℝ) : ContDiff ℝ ∞ (offset a) :=
  ((contDiff_norm_sq ℝ).comp contDiff_fst).add ((contDiff_snd.sub contDiff_const).pow 2)

theorem exchange_smooth (p : Point) (hp : offset 1 p ≠ 0) :
    ContDiffAt ℝ ∞ exchange p := by
  exact ((contDiffAt_const.div (smooth_offset 1).contDiffAt hp).smul contDiffAt_fst).prodMk
    ((smooth_square.contDiffAt.sub contDiffAt_const).div (smooth_offset 1).contDiffAt hp)

theorem foot_smooth (p : Point) (hp : offset (-1) p ≠ 0) :
    ContDiffAt ℝ ∞ foot p := by
  exact ((contDiffAt_const.div (smooth_offset (-1)).contDiffAt hp).smul contDiffAt_fst).prodMk
    ((contDiffAt_const.mul (smooth_square.contDiffAt.sub contDiffAt_const)).div
      (smooth_offset (-1)).contDiffAt hp)

theorem foot_north : foot (0, 1) = (0, 0) := by norm_num [foot, offset, square]

theorem foot_of_exchange (p : Point) (hp : offset 1 p ≠ 0) (h0 : square p ≠ 0) :
    foot (exchange p) = (4 / square p) • p := by
  have hh : offset (-1) (exchange p) = 4 * square p / offset 1 p := by
    simp only [exchange, square, offset, norm_smul_sq] at *
    field_simp
    ring
  apply Prod.ext
  · change (-8 / offset (-1) (exchange p)) • ((-2 / offset 1 p) • p.1) = _
    rw [hh, smul_smul]
    change _ = (4 / square p) • p.1
    congr 1
    field_simp
    norm_num
  · change 4 * (square (exchange p) - 1) / offset (-1) (exchange p) = (4 / square p) * p.2
    rw [exchange_square p hp, hh]
    field_simp
    simp only [offset]
    ring

theorem square_smul (r : ℝ) (p : Point) : square (r • p) = r ^ 2 * square p := by
  change ‖r • p.1‖ ^ 2 + (r * p.2) ^ 2 = _
  rw [norm_smul_sq]
  unfold square
  ring

theorem offset_ne_of_square_ne_one (p : Point) (hn : square p ≠ 1) :
    offset 1 p ≠ 0 := by
  intro h
  simp only [offset] at h
  have hh : 0 ≤ ‖p.1‖ ^ 2 := sq_nonneg _
  have ht : (p.2 - 1) ^ 2 = 0 := by nlinarith [sq_nonneg (p.2 - 1)]
  have h1 : p.2 = 1 := by nlinarith [sq_nonneg (p.2 - 1)]
  apply hn
  simp only [square, h1] at *
  linarith

/-- A complete marked direction at target radius r reads back at source
radius 4/r. Radius four is the common attaching hemisphere. -/
theorem markedRadialCollar (u : Point) (hu : square u = 1) (r : ℝ) (hr : 1 < r) :
    exchange (exchange (r • u)) = r • u ∧ foot (exchange (r • u)) = (4/r) • u := by
  have hs : square (r • u) = r ^ 2 := by rw [square_smul, hu, mul_one]
  have hd := offset_ne_of_square_ne_one (r • u) (by rw [hs]; nlinarith)
  refine ⟨exchange_involutive _ hd, ?_⟩
  rw [foot_of_exchange _ hd (by rw [hs]; positivity), hs, smul_smul]
  congr 1
  field_simp

/-- Closed upper cut, expressed polynomially at the south pole, which lies
outside the local foot chart. -/
def sourceBlock : Set Point := {p | 1 ≤ square p ∧ square p ≤ 4 ∧
  offset (-1) p ≤ 16 * offset 1 p}

/-- The actual target half-ball with the open interior summand ball removed. -/
def targetBlock : Set Point := {p | 0 ≤ p.2 ∧ square p ≤ 16 ∧
  (4/3)^2 ≤ offset (5/3) p}

private theorem north_of_offset_zero (p : Point) (h : offset 1 p = 0) : p = (0, 1) := by
  simp only [offset] at h
  have hn : ‖p.1‖ ^ 2 = 0 := by nlinarith [sq_nonneg (p.2 - 1), sq_nonneg ‖p.1‖]
  have ht : (p.2 - 1) ^ 2 = 0 := by nlinarith [sq_nonneg ‖p.1‖, sq_nonneg (p.2 - 1)]
  apply Prod.ext
  · exact norm_eq_zero.mp (by nlinarith [norm_nonneg p.1])
  · dsimp
    nlinarith [sq_nonneg (p.2 - 1)]

theorem sourceBlock_regular {p : Point} (hp : p ∈ sourceBlock) : offset 1 p ≠ 0 := by
  intro h
  obtain rfl := north_of_offset_zero p h
  norm_num [sourceBlock, offset, square] at hp

theorem targetBlock_regular {p : Point} (hp : p ∈ targetBlock) : offset 1 p ≠ 0 := by
  intro h
  obtain rfl := north_of_offset_zero p h
  norm_num [targetBlock, offset, square] at hp

theorem exchange_mem_targetBlock_iff (p : Point) (hp : offset 1 p ≠ 0) :
    exchange p ∈ targetBlock ↔ p ∈ sourceBlock := by
  have hd := lt_of_le_of_ne (offset_nonneg 1 p) (Ne.symm hp)
  have ball : (4/3)^2 ≤ offset (5/3) (exchange p) ↔ square p ≤ 4 := by
    rw [← sub_nonneg, exchange_interiorBall p hp, le_div_iff₀ hd, zero_mul]
    constructor <;> intro h <;> linarith
  change (0 ≤ (exchange p).2 ∧ square (exchange p) ≤ 16 ∧ _) ↔ _
  rw [exchange_height_nonneg_iff p hp, exchange_square p hp, div_le_iff₀ hd, ball]
  exact and_congr_right (fun _ => and_comm)

def blockHomeomorph : sourceBlock ≃ₜ targetBlock where
  toFun p := ⟨exchange p, (exchange_mem_targetBlock_iff _ (sourceBlock_regular p.property)).2 p.property⟩
  invFun q := ⟨exchange q, by
    have h := targetBlock_regular q.property
    apply (exchange_mem_targetBlock_iff _ _).mp
    · simpa only [exchange_involutive _ h] using q.property
    · rw [exchange_offset _ h]
      positivity [lt_of_le_of_ne (offset_nonneg 1 q.val) (Ne.symm h)]⟩
  left_inv p := Subtype.ext (exchange_involutive _ (sourceBlock_regular p.property))
  right_inv q := Subtype.ext (exchange_involutive _ (targetBlock_regular q.property))
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuousOn_iff_continuous_domRestrict.mp (fun p hp =>
      (exchange_smooth p (sourceBlock_regular hp)).continuousAt.continuousWithinAt)
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuousOn_iff_continuous_domRestrict.mp (fun p hp =>
      (exchange_smooth p (targetBlock_regular hp)).continuousAt.continuousWithinAt)

def reverseHeight (p : Point) : Point := (p.1, -p.2)

/-- The explicit inverse of the foot chart on the enlarged unit half-ball. -/
def footInv (v : Point) : Point := reverseHeight (exchange ((4:ℝ)⁻¹ • v))

private theorem reverseHeight_involutive (p : Point) : reverseHeight (reverseHeight p) = p := by
  simp [reverseHeight]

private theorem foot_eq (p : Point) : foot p = (4:ℝ) • exchange (reverseHeight p) := by
  apply Prod.ext
  · change (-8 / offset (-1) p) • p.1 = (4:ℝ) • ((-2 / offset 1 (reverseHeight p)) • p.1)
    rw [smul_smul]
    have hd : offset 1 (reverseHeight p) = offset (-1) p := by
      unfold offset reverseHeight
      dsimp
      ring
    rw [hd]
    congr 1
    ring
  · change 4 * (square p - 1) / offset (-1) p = 4 * ((square (reverseHeight p) - 1) / offset 1 (reverseHeight p))
    simp only [reverseHeight, square, offset, neg_sq]
    ring

theorem foot_footInv (v : Point) (hv : offset 1 ((4:ℝ)⁻¹ • v) ≠ 0) :
    foot (footInv v) = v := by
  rw [foot_eq, footInv, reverseHeight_involutive, exchange_involutive _ hv, smul_smul]
  norm_num

theorem footInv_foot (p : Point) (hp : offset 1 (reverseHeight p) ≠ 0) :
    footInv (foot p) = p := by
  rw [footInv, foot_eq, smul_smul]
  norm_num
  rw [exchange_involutive _ hp, reverseHeight_involutive]

theorem footInv_smooth (v : Point) (hv : offset 1 ((4:ℝ)⁻¹ • v) ≠ 0) :
    ContDiffAt ℝ ∞ footInv v := by
  have h : ContDiff ℝ ∞ reverseHeight := contDiff_fst.prodMk contDiff_snd.neg
  have scale : ContDiff ℝ ∞ (fun q : Point => (4:ℝ)⁻¹ • q) := by fun_prop
  exact h.contDiffAt.comp v ((exchange_smooth _ hv).comp v scale.contDiffAt)

end SmoothPoincare.MasterTwo.OneSurvivor
