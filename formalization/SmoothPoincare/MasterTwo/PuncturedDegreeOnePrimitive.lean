import DifferentialGeometry.Tensor.Exterior.GlobalPoincare
import SmoothPoincare.MasterTwo.MarkedPoleSpace
import SmoothPoincare.MasterTwo.WeightedDeRhamPrimitives

/-! # Smooth scalar primitives on the original puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `31ec30b9`. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
The global primitive comes from the pinned degree-one Poincaré lemma, which uses the
covering of local potentials. Exactness is for real smooth forms with the actual exterior
derivative and does not use an auxiliary metric.
-/

open Bundle CategoryTheory CategoryTheory.Limits DifferentialGeometry
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

section Exactness

variable [BoundarylessManifold I M]

/-- Smooth scalar primitives for all closed one-forms make the degree-one de Rham object zero. -/
theorem isZero_deRham_one_of_function_primitives
    (h : ∀ a : DifferentialForm I M 1, a.exteriorDerivative = 0 →
      ∃ F : C^∞⟮I, M; ℝ⟯, (DifferentialForm.ofFunctionMap F).exteriorDerivative = a) :
    IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 1) := by
  let K := DifferentialForm.deRhamCochainComplex (IM := I) (M := M)
  apply (K.exactAt_iff_isZero_homology 1).mp
  apply (K.exactAt_iff' 0 1 2 (by simp) (by simp)).mpr
  apply (ShortComplex.moduleCat_exact_iff _).mpr
  change ∀ a : K.X 1, K.d 1 2 a = 0 → ∃ b : K.X 0, K.d 0 1 b = a
  dsimp only [K]
  rw [DifferentialForm.deRhamCochainComplex_d, DifferentialForm.deRhamCochainComplex_d]
  intro a ha
  obtain ⟨F, hF⟩ := h a ha
  exact ⟨DifferentialForm.ofFunctionMap F, hF⟩

/-- Vanishing of degree-one de Rham cohomology is equivalent to smooth scalar exactness. -/
theorem isZero_deRham_one_iff_function_primitives :
    IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 1) ↔
      ∀ a : DifferentialForm I M 1, a.exteriorDerivative = 0 →
        ∃ F : C^∞⟮I, M; ℝ⟯, (DifferentialForm.ofFunctionMap F).exteriorDerivative = a :=
  ⟨exists_function_primitive_of_isZero_deRham_one, isZero_deRham_one_of_function_primitives⟩

end Exactness

variable [I.Boundaryless]

/-- On a simply connected smooth manifold, a closed one-form is the differential of a
globally defined smooth real function. -/
theorem exists_function_primitive_of_simplyConnected [SimplyConnectedSpace M]
    (a : DifferentialForm I M 1) (ha : a.exteriorDerivative = 0) :
    ∃ F : C^∞⟮I, M; ℝ⟯, (DifferentialForm.ofFunctionMap F).exteriorDerivative = a := by
  obtain ⟨f, hfsmooth, hdf⟩ := DifferentialForm.exists_global_potential a ha
  refine ⟨⟨f, hfsmooth⟩, ?_⟩
  apply ContMDiffSection.ext
  intro x
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = fun _ : Fin 1 => v 0 := funext fun i => congrArg v (Fin.eq_zero i)
  rw [hv]
  exact (DifferentialForm.exteriorDerivative_ofFunction_apply f hfsmooth x (v 0)).trans
    (hdf x (v 0))

/-- Simple connectedness of the original puncture supplies the weighted inverse's
degree-one de Rham vanishing input. -/
theorem isZero_punctured_deRham_one_of_simplyConnected [T1Space M] (p : M)
    [SimplyConnectedSpace (poleOpen p)] :
    IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1) :=
  isZero_deRham_one_of_function_primitives exists_function_primitive_of_simplyConnected

end SmoothPoincare.MasterTwo
