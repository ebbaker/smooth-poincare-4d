import SmoothPoincare.Master3.SpinFourTurn
import Mathlib.Geometry.Manifold.Instances.Sphere

/-! # The product Lie group of unit quaternions

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). F3-RTS-B02 successor packet at `4181028aab6d`, using
Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry `788efe978944`.
The issue specifies the bounded `gpt-6.2-sol` / ultra execution. The factors
use the pinned stereographic charts on the sphere in real quaternions.
-/

set_option autoImplicit false

noncomputable section

open Manifold
open scoped Quaternion Manifold ContDiff

namespace SmoothPoincare.Master3.RealTime

open SpinFour

/-- The ambient dimension selects the pinned three-dimensional sphere atlas. -/
instance unitQuaternionFinrank : Fact (Module.finrank ℝ ℍ = 3 + 1) :=
  ⟨Quaternion.finrank_eq_four⟩

/-- The product of the two standard three-sphere models. -/
abbrev spinPairModel := (𝓡 3).prod (𝓡 3)

section SmoothMaps

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} {n : ℕ∞ω} [IsManifold I n M]

/-- An ambient smooth map with values in the unit quaternions is smooth
for their stereographic sphere atlas. -/
theorem contMDiff_unitQuaternion_of_coe {f : M → UnitQuaternion}
    (hf : ContMDiff I 𝓘(ℝ, ℍ) n (fun x => (f x : ℍ))) : ContMDiff I (𝓡 3) n f :=
  hf.codRestrict_sphere fun x => (f x).property

/-- Smooth ambient coefficients give a smooth map into the product sphere
model on the very same quaternion pair. -/
theorem contMDiff_spinPair_of_components {f : M → SpinPair}
    (h₁ : ContMDiff I 𝓘(ℝ, ℍ) n (fun x => ((f x).1 : ℍ)))
    (h₂ : ContMDiff I 𝓘(ℝ, ℍ) n (fun x => ((f x).2 : ℍ))) :
    ContMDiff I spinPairModel n f := by
  simpa using (contMDiff_unitQuaternion_of_coe h₁).prodMk (contMDiff_unitQuaternion_of_coe h₂)

end SmoothMaps

/-- The given multiplication and inversion on unit quaternions are analytic
for the standard sphere atlas. The product instance then applies to `SpinPair`. -/
instance unitQuaternionLieGroup : LieGroup (𝓡 3) ω UnitQuaternion where
  contMDiff_mul := by
    apply contMDiff_unitQuaternion_of_coe
    have h : ContMDiff ((𝓡 3).prod (𝓡 3)) 𝓘(ℝ, ℍ × ℍ) ω
        (fun z : UnitQuaternion × UnitQuaternion => ((z.1 : ℍ), (z.2 : ℍ))) :=
      (contMDiff_coe_sphere.comp contMDiff_fst).prodMk_space
        (contMDiff_coe_sphere.comp contMDiff_snd)
    exact (contDiff_mul (𝕜 := ℝ) (n := ω)).contMDiff.comp h
  contMDiff_inv := by
    apply contMDiff_unitQuaternion_of_coe
    change ContMDiff (𝓡 3) 𝓘(ℝ, ℍ) ω (fun q : UnitQuaternion => (q : ℍ)⁻¹)
    simp only [inv_coe_eq_star]
    let conj : ℍ →L[ℝ] ℍ :=
      (show ℍ →ₗ[ℝ] ℍ from ⟨⟨star, star_add⟩, Quaternion.star_smul⟩).toContinuousLinearMap
    exact conj.contMDiff.comp contMDiff_coe_sphere

/-- Smooth multiplication in the product model on the marked pair. -/
theorem contMDiff_spinPair_mul {n : ℕ∞ω} :
    ContMDiff (spinPairModel.prod spinPairModel) spinPairModel n
      (fun z : SpinPair × SpinPair => z.1 * z.2) :=
  contMDiff_mul spinPairModel n

/-- Smooth inversion in the product model on the marked pair. -/
theorem contMDiff_spinPair_inv {n : ℕ∞ω} :
    ContMDiff spinPairModel spinPairModel n (fun z : SpinPair => z⁻¹) :=
  contMDiff_inv spinPairModel n

end SmoothPoincare.Master3.RealTime
