import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods

/-! # Faces in reduced barycentric coordinates

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e`. Exact serving settings unavailable.
-/

noncomputable section

open AlgebraicTopology Convexity Set
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- A smoothly extendible singular simplex has a smooth extension to a neighborhood in
its ordered reduced barycentric coordinates. -/
theorem smoothSingularSimplexParam_exists_extension {k : ℕ}
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌) :
    ∃ (U : Set (Fin k → ℝ)) (f : (Fin k → ℝ) → M),
      IsOpen U ∧ reducedBarycentricSimplex k ⊆ U ∧
        ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ f U ∧
        Set.EqOn f (smoothSingularSimplexParam σ) (reducedBarycentricSimplex k) := by
  obtain ⟨V, g, hV, hmem, hg, heq⟩ := σ.2
  have hW := contMDiff_barycentricWeights k
  refine ⟨barycentricWeights ⁻¹' V, g ∘ barycentricWeights, hV.preimage hW.continuous,
    fun x hx => ?_, hg.comp hW.contMDiffOn (fun _ hx => hx), fun x hx => ?_⟩
  · simpa [simplexPoint] using hmem (simplexPoint hx)
  · unfold smoothSingularSimplexParam
    rw [dite_eq_left hx]
    simpa [simplexPoint, Function.comp_def] using heq (simplexPoint hx)

/-- The reduced weights of the singular face that omits vertex `i`. -/
def reducedSimplexFace {k : ℕ} (i : Fin (k + 2)) (x : Fin k → ℝ) (j : Fin (k + 1)) : ℝ :=
  simplexAmbientMap i.succAbove (barycentricWeights x) j.succ

/-- The linear part of a reduced face map. Variations of the omitted reduced coordinate
are recovered by requiring the variations of all the barycentric weights to sum to zero. -/
def reducedSimplexFaceLinearPart {k : ℕ} (i : Fin (k + 2)) :
    (Fin k → ℝ) →L[ℝ] (Fin (k + 1) → ℝ) :=
  ContinuousLinearMap.pi fun j : Fin (k + 1) =>
    ∑ l ∈ Finset.univ.filter (fun l => i.succAbove l = j.succ),
      Fin.cons (α := fun _ => (Fin k → ℝ) →L[ℝ] ℝ)
        (-∑ q : Fin k, ContinuousLinearMap.proj q) (fun q => ContinuousLinearMap.proj q) l

theorem reducedSimplexFace_eq_linearPart_add {k : ℕ} (i : Fin (k + 2)) (x : Fin k → ℝ) :
    reducedSimplexFace i x = reducedSimplexFaceLinearPart i x + reducedSimplexFace i 0 := by
  ext j
  simp only [reducedSimplexFace, simplexAmbientMap, reducedSimplexFaceLinearPart,
    ContinuousLinearMap.pi_apply, sum_apply, Pi.add_apply, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro l _
  refine Fin.cases ?_ (fun q => ?_) l
  · simp [barycentricWeights, sub_eq_neg_add]
  · simp [barycentricWeights]

theorem fderiv_reducedSimplexFace {k : ℕ} (i : Fin (k + 2)) (x : Fin k → ℝ) :
    fderiv ℝ (reducedSimplexFace i) x = reducedSimplexFaceLinearPart i := by
  rw [show reducedSimplexFace i = fun z => reducedSimplexFaceLinearPart i z + reducedSimplexFace i 0 from
    funext (reducedSimplexFace_eq_linearPart_add i)]
  exact ((reducedSimplexFaceLinearPart i).hasFDerivAt.add_const _).fderiv

theorem contMDiff_reducedSimplexFace {k : ℕ} (i : Fin (k + 2)) :
    ContMDiff 𝓘(ℝ, Fin k → ℝ) 𝓘(ℝ, Fin (k + 1) → ℝ) ∞ (reducedSimplexFace i) := by
  rw [show reducedSimplexFace i = fun z => reducedSimplexFaceLinearPart i z + reducedSimplexFace i 0 from
    funext (reducedSimplexFace_eq_linearPart_add i)]
  apply contMDiff_iff_contDiff.mpr
  fun_prop

private theorem simplexPoint_weights {k : ℕ} {x : Fin k → ℝ} (hx : x ∈ reducedBarycentricSimplex k) :
    (simplexPoint hx).weights = Finsupp.equivFunOnFinite.symm (barycentricWeights x) := rfl

private theorem mem_reducedBarycentricSimplex_weights_tail {k : ℕ}
    (z : StdSimplex ℝ (Fin (k + 1))) : (fun i : Fin k => z.weights i.succ) ∈ reducedBarycentricSimplex k := by
  have htotal := z.total
  rw [Finsupp.sum_fintype _ _ (by simp), Fin.sum_univ_succ] at htotal
  refine ⟨fun i => z.nonneg i.succ, ?_⟩
  change ∑ i : Fin k, z.weights i.succ ≤ 1
  calc
    _ ≤ z.weights 0 + ∑ i : Fin k, z.weights i.succ := le_add_of_nonneg_left (z.nonneg 0)
    _ = 1 := htotal

private theorem simplexPoint_weights_tail {k : ℕ} (z : StdSimplex ℝ (Fin (k + 1))) :
    simplexPoint (mem_reducedBarycentricSimplex_weights_tail z) = z := by
  have htotal := z.total
  rw [Finsupp.sum_fintype _ _ (by simp), Fin.sum_univ_succ] at htotal
  ext1
  ext i
  rw [simplexPoint_weights]
  simp only [Finsupp.coe_equivFunOnFinite_symm]
  refine Fin.cases ?_ (fun _ => rfl) i
  change 1 - ∑ j : Fin k, z.weights j.succ = z.weights 0
  linarith

private theorem reducedSimplexFace_eq_weights_tail {k : ℕ}
    (i : Fin (k + 2)) {x : Fin k → ℝ} (hx : x ∈ reducedBarycentricSimplex k) :
    reducedSimplexFace i x = fun j => (StdSimplex.map i.succAbove (simplexPoint hx)).weights j.succ := by
  funext j
  exact congrFun (simplexAmbientMap_weights i.succAbove (simplexPoint hx)) j.succ

theorem mapsTo_reducedSimplexFace {k : ℕ} (i : Fin (k + 2)) :
    MapsTo (reducedSimplexFace i) (reducedBarycentricSimplex k) (reducedBarycentricSimplex (k + 1)) := by
  intro x hx
  rw [reducedSimplexFace_eq_weights_tail i hx]
  exact mem_reducedBarycentricSimplex_weights_tail _

/-- A reduced face parametrizes the actual singular face operator. -/
theorem smoothSingularSimplexParam_face {k : ℕ} (i : Fin (k + 2))
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k + 1⦌)
    {x : Fin k → ℝ} (hx : x ∈ reducedBarycentricSimplex k) :
    smoothSingularSimplexParam ((smoothSingularSubcomplex I M : SSet.{u}).δ i σ) x =
      smoothSingularSimplexParam σ (reducedSimplexFace i x) := by
  unfold smoothSingularSimplexParam
  rw [dite_eq_left hx, dite_eq_left (mapsTo_reducedSimplexFace i hx)]
  change (TopCat.of M).toSSetObjEquiv _ ((TopCat.toSSet.obj (TopCat.of M)).δ i σ.1) (simplexPoint hx) = _
  rw [TopCat.toSSetObjEquiv_δ_apply]
  congr 1
  generalize_proofs h
  have hface := reducedSimplexFace_eq_weights_tail i hx
  revert h
  rw [hface]
  intro
  exact (simplexPoint_weights_tail _).symm

theorem reducedSimplexFace_triangle_zero (x : Fin 1 → ℝ) :
    reducedSimplexFace (0 : Fin 3) x = ![1 - x 0, x 0] := by
  ext j
  fin_cases j <;> simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter,
    Fin.sum_univ_two, Fin.succAbove]

theorem reducedSimplexFace_triangle_one (x : Fin 1 → ℝ) :
    reducedSimplexFace (1 : Fin 3) x = ![0, x 0] := by
  ext j
  fin_cases j <;> simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter,
    Fin.sum_univ_two, Fin.succAbove]

theorem reducedSimplexFace_triangle_two (x : Fin 1 → ℝ) :
    reducedSimplexFace (2 : Fin 3) x = ![x 0, 0] := by
  ext j
  fin_cases j <;> simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter,
    Fin.sum_univ_two, Fin.succAbove]

theorem reducedSimplexFace_segment_zero (x : Fin 0 → ℝ) :
    reducedSimplexFace (0 : Fin 2) x = ![1] := by
  ext j
  fin_cases j
  simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter, Fin.succAbove]

theorem reducedSimplexFace_segment_one (x : Fin 0 → ℝ) :
    reducedSimplexFace (1 : Fin 2) x = ![0] := by
  ext j
  fin_cases j
  simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter, Fin.succAbove]

theorem reducedSimplexFace_tetrahedron_zero (x : Fin 2 → ℝ) :
    reducedSimplexFace (0 : Fin 4) x = ![1 - (x 0 + x 1), x 0, x 1] := by
  ext j
  fin_cases j <;> simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter,
    Fin.sum_univ_two, Fin.sum_univ_three, Fin.succAbove]
  all_goals rfl

theorem reducedSimplexFace_tetrahedron_one (x : Fin 2 → ℝ) :
    reducedSimplexFace (1 : Fin 4) x = ![0, x 0, x 1] := by
  ext j
  fin_cases j <;> simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter,
    Fin.sum_univ_two, Fin.sum_univ_three, Fin.succAbove]
  all_goals rfl

theorem reducedSimplexFace_tetrahedron_two (x : Fin 2 → ℝ) :
    reducedSimplexFace (2 : Fin 4) x = ![x 0, 0, x 1] := by
  ext j
  fin_cases j <;> simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter,
    Fin.sum_univ_two, Fin.sum_univ_three, Fin.succAbove]
  all_goals rfl

theorem reducedSimplexFace_tetrahedron_three (x : Fin 2 → ℝ) :
    reducedSimplexFace (3 : Fin 4) x = ![x 0, x 1, 0] := by
  ext j
  fin_cases j <;> simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights, Finset.sum_filter,
    Fin.sum_univ_two, Fin.sum_univ_three, Fin.succAbove]
  all_goals rfl

theorem fderiv_reducedSimplexFace_tetrahedron_zero (x v : Fin 2 → ℝ) :
    fderiv ℝ (reducedSimplexFace (0 : Fin 4)) x v = ![-(v 0 + v 1), v 0, v 1] := by
  rw [fderiv_reducedSimplexFace]
  ext j
  fin_cases j <;> simp [reducedSimplexFaceLinearPart, Finset.sum_filter, Fin.sum_univ_two, Fin.succAbove]
  all_goals rfl

theorem fderiv_reducedSimplexFace_tetrahedron_one (x v : Fin 2 → ℝ) :
    fderiv ℝ (reducedSimplexFace (1 : Fin 4)) x v = ![0, v 0, v 1] := by
  rw [fderiv_reducedSimplexFace]
  ext j
  fin_cases j <;> simp [reducedSimplexFaceLinearPart,
    Finset.sum_filter, Fin.sum_univ_two, Fin.sum_univ_three, Fin.succAbove]
  all_goals rfl

theorem fderiv_reducedSimplexFace_tetrahedron_two (x v : Fin 2 → ℝ) :
    fderiv ℝ (reducedSimplexFace (2 : Fin 4)) x v = ![v 0, 0, v 1] := by
  rw [fderiv_reducedSimplexFace]
  ext j
  fin_cases j <;> simp [reducedSimplexFaceLinearPart,
    Finset.sum_filter, Fin.sum_univ_two, Fin.sum_univ_three, Fin.succAbove]
  all_goals rfl

theorem fderiv_reducedSimplexFace_tetrahedron_three (x v : Fin 2 → ℝ) :
    fderiv ℝ (reducedSimplexFace (3 : Fin 4)) x v = ![v 0, v 1, 0] := by
  rw [fderiv_reducedSimplexFace]
  ext j
  fin_cases j <;> simp [reducedSimplexFaceLinearPart,
    Finset.sum_filter, Fin.sum_univ_two, Fin.sum_univ_three, Fin.succAbove]
  all_goals rfl

end SmoothPoincare.MasterTwo
