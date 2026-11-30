import DifferentialGeometry.Tensor.Exterior.Cochain
import DifferentialGeometry.Tensor.Exterior.ZeroForm
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-! # Smooth primitives from vanishing de Rham cohomology
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a. The vanishing hypotheses refer to the pinned smooth de Rham complex. -/

noncomputable section
open CategoryTheory CategoryTheory.Limits DifferentialGeometry
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo
variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

/-- A zero cohomology object in positive degree supplies a genuine smooth primitive. -/
theorem exists_primitive_of_isZero_deRham (k : ℕ)
    (hz : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) (k+1)))
    (a : DifferentialForm I M (k+1)) (ha : a.exteriorDerivative = 0) :
    ∃ b : DifferentialForm I M k, b.exteriorDerivative = a := by
  let K := DifferentialForm.deRhamCochainComplex (IM := I) (M := M)
  have hex := (K.exactAt_iff_isZero_homology (k+1)).mpr hz
  have hs := (K.exactAt_iff' k (k+1) (k+1+1) (by simp) (by simp)).mp hex
  have hfg := (ShortComplex.moduleCat_exact_iff _).mp hs
  change ∀ x : K.X (k+1), K.d (k+1) (k+1+1) x = 0 → ∃ y : K.X k, K.d k (k+1) y = x at hfg
  dsimp only [K] at hfg
  rw [DifferentialForm.deRhamCochainComplex_d, DifferentialForm.deRhamCochainComplex_d] at hfg
  exact hfg a ha

/-- In degree one the primitive is a smooth real function on the same manifold. -/
theorem exists_function_primitive_of_isZero_deRham_one
    (hz : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 1))
    (a : DifferentialForm I M 1) (ha : a.exteriorDerivative = 0) :
    ∃ F : C^∞⟮I, M; ℝ⟯, (DifferentialForm.ofFunctionMap F).exteriorDerivative = a := by
  obtain ⟨b, hb⟩ := exists_primitive_of_isZero_deRham 0 hz a ha
  exact ⟨b.toFunctionMap, by simpa only [DifferentialForm.ofFunctionMap_toFunctionMap] using hb⟩

end SmoothPoincare.MasterTwo
