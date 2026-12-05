import SmoothPoincare.Master3.RealTime.HalfSpinFrameAction
import SmoothPoincare.Master3.RealTime.SpinPairManifold
import Mathlib.RepresentationTheory.Continuous.Basic

/-! # The smooth real half-spin representations

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). F3-RTS-B02 representation packet at `4181028aab6d`,
Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.
The issue specifies the bounded `gpt-6.2-sol` / ultra execution. The frame
order is `(1, i, j, k)`. The positive and negative halves use the first
and second quaternion factors, respectively, acting by left multiplication.
The fiber norm is the quaternion norm and its complex structure acts on the
right by `axisI`.
-/

set_option autoImplicit false

noncomputable section

open Manifold InnerProductSpace
open scoped Quaternion Manifold ContDiff

namespace SmoothPoincare.Master3.RealTime

open SpinFour

private def unitQuaternionLeftMultiplication : UnitQuaternion →* (ℍ →L[ℝ] ℍ) where
  toFun q := ContinuousLinearMap.mul ℝ ℍ (q : ℍ)
  map_one' := by
    apply ContinuousLinearMap.ext
    intro z
    change (1 : ℍ) * z = z
    exact one_mul z
  map_mul' p q := by
    apply ContinuousLinearMap.ext
    intro z
    change (p : ℍ) * (q : ℍ) * z = (p : ℍ) * ((q : ℍ) * z)
    exact mul_assoc _ _ _

/-- The positive half-spin representation in the given quaternion convention. -/
def positiveHalfSpinRepresentation : ContRepresentation ℝ SpinPair ℍ :=
  .ofMonoidHom (unitQuaternionLeftMultiplication.comp (MonoidHom.fst _ _))

/-- The negative half-spin representation in the given quaternion convention. -/
def negativeHalfSpinRepresentation : ContRepresentation ℝ SpinPair ℍ :=
  .ofMonoidHom (unitQuaternionLeftMultiplication.comp (MonoidHom.snd _ _))

@[simp] theorem positiveHalfSpinRepresentation_apply (p : SpinPair) (z : ℍ) :
    positiveHalfSpinRepresentation p z = positiveHalfSpinAction p z := rfl

@[simp] theorem negativeHalfSpinRepresentation_apply (p : SpinPair) (z : ℍ) :
    negativeHalfSpinRepresentation p z = negativeHalfSpinAction p z := rfl

theorem contMDiff_positiveHalfSpinRepresentation {n : ℕ∞ω} :
    ContMDiff spinPairModel 𝓘(ℝ, ℍ →L[ℝ] ℍ) n (fun p => positiveHalfSpinRepresentation p) :=
  (ContinuousLinearMap.mul ℝ ℍ).contMDiff.comp (contMDiff_coe_sphere.comp contMDiff_fst)

theorem contMDiff_negativeHalfSpinRepresentation {n : ℕ∞ω} :
    ContMDiff spinPairModel 𝓘(ℝ, ℍ →L[ℝ] ℍ) n (fun p => negativeHalfSpinRepresentation p) :=
  (ContinuousLinearMap.mul ℝ ℍ).contMDiff.comp (contMDiff_coe_sphere.comp contMDiff_snd)

theorem positiveHalfSpinRepresentation_inner (p : SpinPair) (z w : ℍ) :
    inner ℝ (positiveHalfSpinRepresentation p z) (positiveHalfSpinRepresentation p w) =
      inner ℝ z w :=
  (LinearMap.norm_map_iff_inner_map_map (positiveHalfSpinRepresentation p)).mp
    (positiveHalfSpinAction_norm p) z w

theorem negativeHalfSpinRepresentation_inner (p : SpinPair) (z w : ℍ) :
    inner ℝ (negativeHalfSpinRepresentation p z) (negativeHalfSpinRepresentation p w) =
      inner ℝ z w :=
  (LinearMap.norm_map_iff_inner_map_map (negativeHalfSpinRepresentation p)).mp
    (negativeHalfSpinAction_norm p) z w

end SmoothPoincare.Master3.RealTime
