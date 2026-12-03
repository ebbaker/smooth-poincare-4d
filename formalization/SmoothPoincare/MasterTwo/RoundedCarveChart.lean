import SmoothPoincare.MasterTwo.RoundedCarveFiber
import DifferentialGeometry.Topology.Attachment.Homeomorph
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-! # CRV's first rounded shell and its transported collar

The smooth maps act on open Euclidean coordinates. Restricting to the
specified shell gives a homeomorphism up to its upper face. On the open
overlap with the unchanged piece both directions are the identity.
-/

open scoped ContDiff
open DifferentialGeometry.Topology

namespace SmoothPoincare.MasterTwo.RoundedCarveProfile

noncomputable section

/-- Pass from the physical plane coordinate to the sheared one. -/
def shellShear (p : ℂ × ℝ) : ℂ × ℝ := (Real.exp (-p.2) • p.1, p.2)

/-- Recover the physical plane coordinate at the current level. -/
def shellUnshear (p : ℂ × ℝ) : ℂ × ℝ := (Real.exp p.2 • p.1, p.2)

@[simp] theorem shellShear_unshear (p : ℂ × ℝ) : shellShear (shellUnshear p) = p := by
  simp only [shellShear, shellUnshear, smul_smul, ← Real.exp_add, neg_add_cancel,
    Real.exp_zero, one_smul, Prod.mk.eta]

@[simp] theorem shellUnshear_shear (p : ℂ × ℝ) : shellUnshear (shellShear p) = p := by
  simp only [shellShear, shellUnshear, smul_smul, ← Real.exp_add, add_neg_cancel,
    Real.exp_zero, one_smul, Prod.mk.eta]

private theorem smooth_shear : ContDiff ℝ ∞ shellShear :=
  ((Real.contDiff_exp.comp contDiff_snd.neg).smul contDiff_fst).prodMk contDiff_snd

private theorem smooth_unshear : ContDiff ℝ ∞ shellUnshear :=
  ((Real.contDiff_exp.comp contDiff_snd).smul contDiff_fst).prodMk contDiff_snd

variable (P : RoundedCarveProfile ℂ)

/-- Expansion in the physical (w,τ) coordinates, with the angle fixed. -/
def shellExpand (p : ℂ × ℝ) : ℂ × ℝ := shellUnshear (P.forward (shellShear p))

/-- Flatten the rounded shell in the physical (w,t) coordinates. -/
def shellFlatten (p : ℂ × ℝ) : ℂ × ℝ := shellUnshear (P.flatten (shellShear p))

theorem contDiff_shellExpand : ContDiff ℝ ∞ P.shellExpand :=
  smooth_unshear.comp (P.contDiff_forward.comp smooth_shear)

theorem contDiff_shellFlatten : ContDiff ℝ ∞ P.shellFlatten :=
  smooth_unshear.comp (P.contDiff_flatten.comp smooth_shear)

@[simp] theorem shellFlatten_expand (p : ℂ × ℝ) : P.shellFlatten (P.shellExpand p) = p := by
  simp [shellExpand, shellFlatten]

@[simp] theorem shellExpand_flatten (p : ℂ × ℝ) : P.shellExpand (P.shellFlatten p) = p := by
  simp [shellExpand, shellFlatten]

/-- Expansion of the radial collar, including its signed extension. -/
theorem shellExpand_collar (w : ℂ) {s : ℝ} (hs : |s| < 1 / 64) :
    let u := Real.exp s • w
    let t := -s + P.height u
    P.shellExpand (w, -s) = (Real.exp t • u, t) := by
  have hs' : -(1 / 32 : ℝ) ≤ -s := by have := (abs_lt.mp hs).2; linarith
  simp [shellExpand, shellShear, shellUnshear, forward, P.fiber_eq_add_of_upper _ hs']

theorem shellFlatten_collar (w : ℂ) {s : ℝ} (hs : |s| < 1 / 64) :
    let u := Real.exp s • w
    let t := -s + P.height u
    P.shellFlatten (Real.exp t • u, t) = (w, -s) := by
  exact (congrArg P.shellFlatten (P.shellExpand_collar w hs)).symm.trans
    (P.shellFlatten_expand (w, -s))

theorem shellFlatten_boundary_iff (p : ℂ × ℝ) :
    (P.shellFlatten p).2 = 0 ↔ p.2 = P.height (shellShear p).1 :=
  P.flatten_snd_eq_zero_iff (shellShear p)

theorem shellFlatten_old_face (w : ℂ) (hw : 0 < P.height w) :
    (P.shellFlatten (w, 0)).2 < 0 := by
  apply (P.flatten_snd_lt_zero_iff (shellShear (w, 0))).2
  simpa [shellShear] using hw

/-- Both physical maps fix the same overlap. -/
theorem shellMaps_eq_self (p : ℂ × ℝ)
    (hp : p.2 ≤ -(1 / 16 : ℝ) ∨ P.height (shellShear p).1 = 0) :
    P.shellExpand p = p ∧ P.shellFlatten p = p := by
  rcases hp with ht | hu
  · simp [shellExpand, shellFlatten, P.forward_eq_self_of_deep (shellShear p) ht,
      P.flatten_eq_self_of_deep (shellShear p) ht]
  · simp [shellExpand, shellFlatten, P.forward_eq_self_of_height_eq_zero _ hu,
      P.flatten_eq_self_of_height_eq_zero _ hu]

/-- The bounded CRV shell in sheared coordinates (u, level). -/
def shellCarrier (height : ℂ → ℝ) : Set (ℂ × ℝ) :=
  {p | ‖p.1‖ < 2 ∧ -(1 / 8 : ℝ) < p.2 ∧ p.2 ≤ height p.1}

theorem forward_mem_shellCarrier (p : ℂ × ℝ) :
    P.forward p ∈ shellCarrier P.height ↔ p ∈ shellCarrier 0 := by
  change (‖p.1‖ < 2 ∧ -(1 / 8 : ℝ) < P.fiber p.1 p.2 ∧
      P.fiber p.1 p.2 ≤ P.height p.1) ↔
      (‖p.1‖ < 2 ∧ -(1 / 8 : ℝ) < p.2 ∧ p.2 ≤ 0)
  have hd : P.fiber p.1 (-(1 / 8 : ℝ)) = -(1 / 8 : ℝ) :=
    P.fiber_eq_self_of_deep _ (by norm_num)
  conv_lhs => rw [← hd, ← P.fiber_zero p.1]
  simp only [(P.fiber_strictMono _).lt_iff_lt, (P.fiber_strictMono _).le_iff_le]

/-- Restriction of the joint map up to the rounded upper boundary. -/
def shellHomeomorph : shellCarrier 0 ≃ₜ shellCarrier P.height :=
  (show (ℂ × ℝ) ≃ₜ (ℂ × ℝ) from
    { toFun := P.forward
      invFun := P.flatten
      left_inv := P.flatten_forward
      right_inv := P.forward_flatten
      continuous_toFun := P.contDiff_forward.continuous
      continuous_invFun := P.contDiff_flatten.continuous }).subtype
        fun p ↦ (P.forward_mem_shellCarrier p).symm

/-- Open overlap for the identity extension into the stationary piece. -/
abbrev ShellOverlap := {p : shellCarrier 0 //
  p.val.2 < -(1 / 16 : ℝ) ∨ Real.exp (1 / 32 : ℝ) < ‖p.val.1‖}

def flatShellSeam (q : Circle × ShellOverlap) : Circle × shellCarrier 0 :=
  (q.1, q.2.val)

def roundedShellSeam (q : Circle × ShellOverlap) : Circle × shellCarrier P.height :=
  (q.1, ⟨q.2.val.val, q.2.val.property.1, q.2.val.property.2.1,
    q.2.val.property.2.2.trans (P.height_nonneg _)⟩)

variable (houter : ∀ u, Real.exp (1 / 32 : ℝ) ≤ ‖u‖ → P.height u = 0)

include houter in
theorem shellHomeomorph_on_seam (q : Circle × ShellOverlap) :
    ((Homeomorph.refl Circle).prodCongr P.shellHomeomorph) (flatShellSeam q) =
      P.roundedShellSeam q := by
  refine Prod.ext ?_ ?_
  · rfl
  apply Subtype.ext
  change P.forward q.2.val.val = q.2.val.val
  exact q.2.property.elim (fun ht ↦ P.forward_eq_self_of_deep _ ht.le)
    (fun hu ↦ P.forward_eq_self_of_height_eq_zero _ (houter _ hu.le))

variable {Rest : Type*} [TopologicalSpace Rest]

/-- Glue along the same open overlap with the same parametrization into Rest. -/
def adjoinRoundedShell (seam : Circle × ShellOverlap → Rest) :
    AdjunctionSpace flatShellSeam seam ≃ₜ AdjunctionSpace P.roundedShellSeam seam :=
  adjunctionHomeomorph _ _ _ _ (Equiv.refl _) ((Homeomorph.refl Circle).prodCongr P.shellHomeomorph)
    (Homeomorph.refl Rest) (P.shellHomeomorph_on_seam houter) (fun _ ↦ rfl)

/-- Read either direction at every point of the complementary piece. -/
theorem adjoinRoundedShell_rest (seam : Circle × ShellOverlap → Rest) (x : Rest) :
    P.adjoinRoundedShell houter seam (adjunctionLower seam x) = adjunctionLower seam x ∧
    (P.adjoinRoundedShell houter seam).symm (adjunctionLower seam x) = adjunctionLower seam x :=
  ⟨rfl, rfl⟩

end
end SmoothPoincare.MasterTwo.RoundedCarveProfile
