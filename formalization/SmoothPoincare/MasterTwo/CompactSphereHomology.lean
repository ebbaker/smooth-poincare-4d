import DifferentialGeometry.Topology.Homology.Spheres.SphereHomology
import Mathlib.Algebra.Category.Grp.Injective

/-! # Singular degree two on the compact carrier of the marked inverse

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 31ec30b9, selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

open CategoryTheory CategoryTheory.Limits DifferentialGeometry.Topology.SingularPair
open scoped ContinuousMap

namespace SmoothPoincare.MasterTwo

universe u

variable {M : Type u} [TopologicalSpace M]
  (sphereType : M ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)

include sphereType

/-- Continuous singular homology in degree two on the given carrier, for any coefficient group. -/
theorem isZero_compact_singularHomology_two (R : ModuleCat.{u} ℤ) :
    IsZero (singularHomology R (TopCat.of M) 2) :=
  Sphere.isZero_singularHomology_of_homotopyEquiv_sphere R (n := 4) sphereType 2
    (by decide) (by decide)

/-- Every real-valued singular two-cocycle on the actual integral chains has a
one-cochain primitive. No smoothness of the homotopy equivalence is required. -/
theorem exists_real_singular_one_cochain_of_homotopySphere
    (z : (singularChains integerCoefficients (TopCat.of M)).X 2 ⟶ ModuleCat.of ℤ (ULift.{u} ℝ))
    (hz : (singularChains integerCoefficients (TopCat.of M)).d 3 2 ≫ z = 0) :
    ∃ a : (singularChains integerCoefficients (TopCat.of M)).X 1 ⟶ ModuleCat.of ℤ (ULift.{u} ℝ),
      (singularChains integerCoefficients (TopCat.of M)).d 2 1 ≫ a = z := by
  let K := singularChains integerCoefficients (TopCat.of M)
  have exactAt := (K.exactAt_iff_isZero_homology 2).mpr
    (isZero_compact_singularHomology_two sphereType integerCoefficients)
  have h := (K.exactAt_iff' 3 2 1 (by simp) (by simp)).mp exactAt
  let _ : Injective (ModuleCat.of ℤ (ULift.{u} ℝ)) :=
    Module.injective_object_of_injective_module (inj := (Module.Baer.of_divisible _).injective)
  exact ⟨h.descToInjective z hz, h.comp_descToInjective z hz⟩

end SmoothPoincare.MasterTwo
