import SmoothPoincare.Master3.SpinFourTurn
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.Algebra.SMul

/-! # Smooth ambient components of a marked quaternion lift

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). F3-RTS-B02 successor packet at `4181028aab6d`, using
Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry `788efe978944`.
The issue specifies the bounded `gpt-6.2-sol` / ultra execution.
-/

set_option autoImplicit false

noncomputable section

open Filter Manifold Metric
open scoped Quaternion Manifold ContDiff Topology

namespace SmoothPoincare.Master3.RealTime

open SpinFour

private def spinColumnAverage (p : SpinPair) : ℍ :=
  (1 / 4 : ℝ) • (spinAction p 1 + spinAction p axisI * star axisI +
    spinAction p axisJ * star axisJ + spinAction p axisK * star axisK)

private theorem spinColumnAverage_eq (p : SpinPair) :
    spinColumnAverage p = (p.2 : ℍ).re • (p.1 : ℍ) := by
  ext <;> simp [spinColumnAverage, spinAction, inv_coe_eq_star, axisI, axisJ, axisK] <;> ring

private theorem normalized_spinColumnAverage (p : SpinPair) (hp : 0 < (p.2 : ℍ).re) :
    ‖spinColumnAverage p‖⁻¹ • spinColumnAverage p = (p.1 : ℍ) := by
  rw [spinColumnAverage_eq, norm_smul, Real.norm_eq_abs, abs_of_pos hp,
    mem_sphere_zero_iff_norm.mp p.1.property, mul_one, smul_smul,
    inv_mul_cancel₀ hp.ne', one_smul]

private theorem spinRight_eq (p : SpinPair) :
    star (spinAction p 1) * (p.1 : ℍ) = (p.2 : ℍ) := by
  have h : (p.1 : ℍ) ≠ 0 := by
    intro hz
    simpa [hz] using mem_sphere_zero_iff_norm.mp p.1.property
  rw [spinAction, mul_one, inv_coe_eq_star, star_mul, star_star, mul_assoc,
    ← inv_coe_eq_star, inv_mul_cancel₀ h, mul_one]

private def quatStar : ℍ →L[ℝ] ℍ :=
  (show ℍ →ₗ[ℝ] ℍ from ⟨⟨star, star_add⟩, Quaternion.star_smul⟩).toContinuousLinearMap

section Manifold

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} {n : ℕ∞ω} {p : M → SpinPair} {x : M}

local notation "Iℍ" => 𝓘(ℝ, ℍ)

private theorem contMDiffAt_quat_mul {f g : M → ℍ}
    (hf : ContMDiffAt I Iℍ n f x) (hg : ContMDiffAt I Iℍ n g x) :
    ContMDiffAt I Iℍ n (fun y => f y * g y) x := by
  have h : ContDiff ℝ n (fun z : ℍ × ℍ => z.1 * z.2) := contDiff_mul
  exact h.contMDiff.contMDiffAt.comp x (hf.prodMk_space hg)

private theorem contMDiffAt_spinPair_of_re_pos (hp : ContinuousAt p x)
    (hpos : 0 < (p x).2.val.re)
    (h₁ : ContMDiffAt I Iℍ n (fun y => spinAction (p y) 1) x)
    (hi : ContMDiffAt I Iℍ n (fun y => spinAction (p y) axisI) x)
    (hj : ContMDiffAt I Iℍ n (fun y => spinAction (p y) axisJ) x)
    (hk : ContMDiffAt I Iℍ n (fun y => spinAction (p y) axisK) x) :
    ContMDiffAt I Iℍ n (fun y => (p y).1.val) x ∧
    ContMDiffAt I Iℍ n (fun y => (p y).2.val) x := by
  let average (y : M) : ℍ := spinColumnAverage (p y)
  have havg : ContMDiffAt I Iℍ n average x := by
    have hquarter : ContMDiffAt I 𝓘(ℝ) n (fun _ : M => (1 / 4 : ℝ)) x := contMDiffAt_const
    exact hquarter.smul (((h₁.add (contMDiffAt_quat_mul hi contMDiffAt_const)).add
      (contMDiffAt_quat_mul hj contMDiffAt_const)).add (contMDiffAt_quat_mul hk contMDiffAt_const))
  have hnormPos : 0 < ‖average x‖ := by
    change 0 < ‖spinColumnAverage (p x)‖
    rw [spinColumnAverage_eq, norm_smul, Real.norm_eq_abs, abs_of_pos hpos,
      mem_sphere_zero_iff_norm.mp (p x).1.property, mul_one]
    exact hpos
  have hnorm : ContMDiffAt I 𝓘(ℝ) n (fun y => ‖average y‖) x :=
    ((contDiffAt_norm ℝ (norm_pos_iff.mp hnormPos)).contMDiffAt).comp x havg
  have hRe : Continuous (fun s : SpinPair => (s.2 : ℍ).re) :=
    Quaternion.continuous_re.comp (continuous_subtype_val.comp continuous_snd)
  have hposEventually : ∀ᶠ y in 𝓝 x, 0 < (p y).2.val.re :=
    continuousAt_const.eventually_lt (hRe.continuousAt.comp hp) hpos
  have hLeft : ContMDiffAt I Iℍ n (fun y => (p y).1.val) x := by
    refine ((hnorm.inv₀ hnormPos.ne').smul havg).congr_of_eventuallyEq ?_
    filter_upwards [hposEventually] with y hy
    exact (normalized_spinColumnAverage (p y) hy).symm
  refine ⟨hLeft, ?_⟩
  have hStar : ContMDiffAt I Iℍ n (fun y => star (spinAction (p y) 1)) x :=
    quatStar.contMDiffAt.comp x h₁
  exact (contMDiffAt_quat_mul hStar hLeft).congr_of_eventuallyEq
    (Eventually.of_forall fun y => (spinRight_eq (p y)).symm)

/-- The four smooth quaternionic rotation columns make both ambient components
of the actual continuous marked lift smooth at the reference point. -/
theorem contMDiffAt_spinPair_components (hp : ContinuousAt p x)
    (h₁ : ContMDiffAt I Iℍ n (fun y => spinAction (p y) 1) x)
    (hi : ContMDiffAt I Iℍ n (fun y => spinAction (p y) axisI) x)
    (hj : ContMDiffAt I Iℍ n (fun y => spinAction (p y) axisJ) x)
    (hk : ContMDiffAt I Iℍ n (fun y => spinAction (p y) axisK) x) :
    ContMDiffAt I Iℍ n (fun y => (p y).1.val) x ∧
    ContMDiffAt I Iℍ n (fun y => (p y).2.val) x := by
  let c := p x
  let r (y : M) := c⁻¹ * p y
  have hrc : ContinuousAt r x := continuousAt_const.mul hp
  have hrx : r x = 1 := inv_mul_cancel c
  have hpos : 0 < (r x).2.val.re := by
    rw [hrx]
    change 0 < (1 : ℍ).re
    simp
  have hcol (v : ℍ) (hv : ContMDiffAt I Iℍ n (fun y => spinAction (p y) v) x) :
      ContMDiffAt I Iℍ n (fun y => spinAction (r y) v) x := by
    have h : ContMDiffAt I Iℍ n (fun y => spinLinearMap c⁻¹ (spinAction (p y) v)) x :=
      (spinLinearMap c⁻¹).contMDiffAt.comp x hv
    simpa only [r, spinAction_mul, spinLinearMap_apply] using h
  obtain ⟨hl, hr⟩ := contMDiffAt_spinPair_of_re_pos hrc hpos
    (hcol 1 h₁) (hcol axisI hi) (hcol axisJ hj) (hcol axisK hk)
  have hback (y : M) : c * r y = p y := mul_inv_cancel_left c (p y)
  constructor
  · exact (contMDiffAt_quat_mul contMDiffAt_const hl :
      ContMDiffAt I Iℍ n (fun y => c.1.val * (r y).1.val) x).congr_of_eventuallyEq
      (Eventually.of_forall fun y => congrArg (fun s : SpinPair => s.1.val) (hback y).symm)
  · exact (contMDiffAt_quat_mul contMDiffAt_const hr :
      ContMDiffAt I Iℍ n (fun y => c.2.val * (r y).2.val) x).congr_of_eventuallyEq
      (Eventually.of_forall fun y => congrArg (fun s : SpinPair => s.2.val) (hback y).symm)

end Manifold

end SmoothPoincare.Master3.RealTime
