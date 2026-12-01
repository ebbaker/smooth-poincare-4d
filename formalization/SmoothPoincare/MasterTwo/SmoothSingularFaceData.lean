import SmoothPoincare.MasterTwo.ClosedSimplexBoundaryExtension

/-! # Smooth vector data on the actual faces of a singular simplex

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and the compact period chain definitions.
Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology Convexity Set
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

private def deleteFaceWeight {k : ℕ} (i : Fin (k + 2)) (x : Fin (k + 1) → ℝ) :
    Fin (k + 1) → ℝ :=
  barycentricWeights x ∘ i.succAbove

private theorem contMDiff_deleteFaceWeight {k : ℕ} (i : Fin (k + 2)) :
    ContMDiff 𝓘(ℝ, Fin (k + 1) → ℝ) 𝓘(ℝ, Fin (k + 1) → ℝ) ∞ (deleteFaceWeight i) := by
  apply contMDiff_iff_contDiff.mpr
  rw [contDiff_pi]
  intro j
  exact (contDiff_apply ℝ ℝ (i.succAbove j)).comp
    (contMDiff_iff_contDiff.mp (contMDiff_barycentricWeights (k + 1)))

private def deletedFacePoint {k : ℕ} (i : Fin (k + 2)) {x : Fin (k + 1) → ℝ}
    (hx : x ∈ reducedBarycentricSimplex (k + 1)) (hi : barycentricWeights x i = 0) :
    StdSimplex ℝ (Fin (k + 1)) where
  weights := Finsupp.equivFunOnFinite.symm (deleteFaceWeight i x)
  nonneg := by
    intro j
    exact (simplexPoint hx).nonneg (i.succAbove j)
  total := by
    rw [Finsupp.sum_fintype _ _ (by simp)]
    change (∑ j : Fin (k + 1), barycentricWeights x (i.succAbove j)) = 1
    have hsum : (∑ j : Fin (k + 2), barycentricWeights x j) = 1 := by
      rw [Fin.sum_univ_succ]
      simp [barycentricWeights]
    rwa [Fin.sum_univ_succAbove _ i, hi, zero_add] at hsum

private theorem map_deletedFacePoint {k : ℕ} (i : Fin (k + 2)) {x : Fin (k + 1) → ℝ}
    (hx : x ∈ reducedBarycentricSimplex (k + 1)) (hi : barycentricWeights x i = 0) :
    StdSimplex.map i.succAbove (deletedFacePoint i hx hi) = simplexPoint hx := by
  ext1
  apply Finsupp.ext
  rw [Fin.forall_iff_succAbove i]
  constructor
  · rw [← congrFun (simplexAmbientMap_weights i.succAbove (deletedFacePoint i hx hi)) i]
    change simplexAmbientMap i.succAbove (deleteFaceWeight i x) i = barycentricWeights x i
    simp [simplexAmbientMap, Fin.succAbove_ne, hi]
  · intro j
    rw [← congrFun (simplexAmbientMap_weights i.succAbove (deletedFacePoint i hx hi)) (i.succAbove j)]
    change simplexAmbientMap i.succAbove (deleteFaceWeight i x) (i.succAbove j) =
      barycentricWeights x (i.succAbove j)
    simp [simplexAmbientMap, deleteFaceWeight, Finset.sum_filter]

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- If a singular face is smoothly extendible, its vector data have a smooth
ambient representative on a neighborhood of the corresponding closed reduced face. -/
theorem smoothSingularFaceData_has_local_extension {k : ℕ}
    (σ : (TopCat.toSSet.obj (TopCat.of M)) _⦋k + 1⦌)
    (e : M → F) (he : ContMDiff I 𝓘(ℝ, F) ∞ e)
    (f : (Fin (k + 1) → ℝ) → F)
    (hf : ∀ x (hx : x ∈ reducedBarycentricSimplex (k + 1)),
      f x = e ((TopCat.of M).toSSetObjEquiv _ σ (simplexPoint hx)))
    (i : Fin (k + 2))
    (hface : (TopCat.toSSet.obj (TopCat.of M)).δ i σ ∈
      (smoothSingularSubcomplex I M).obj (Opposite.op ⦋k⦌))
    (c : Fin (k + 1) → ℝ) (hc : c ∈ reducedBarycentricSimplex (k + 1))
    (hci : barycentricWeights c i = 0) :
    ∃ (U : Set (Fin (k + 1) → ℝ)) (g : (Fin (k + 1) → ℝ) → F),
      IsOpen U ∧ c ∈ U ∧ ContDiffOn ℝ ∞ g U ∧
        EqOn g f ((U ∩ reducedBarycentricSimplex (k + 1)) ∩ {x | barycentricWeights x i = 0}) := by
  obtain ⟨V, p, hV, hmem, hp, hfaceEq⟩ := hface
  let A := deleteFaceWeight i
  have hA := contMDiff_deleteFaceWeight i
  have hSmooth : ContMDiffOn 𝓘(ℝ, Fin (k + 1) → ℝ) 𝓘(ℝ, F) ∞ (e ∘ p ∘ A) (A ⁻¹' V) :=
    he.comp_contMDiffOn (hp.comp hA.contMDiffOn fun _ hx => hx)
  refine ⟨A ⁻¹' V, e ∘ p ∘ A, hV.preimage hA.continuous, ?_,
    contMDiffOn_iff_contDiffOn.mp hSmooth, ?_⟩
  · exact hmem (deletedFacePoint i hc hci)
  · intro x hx
    let y := deletedFacePoint i hx.1.2 hx.2
    have hEval : p (A x) = (TopCat.of M).toSSetObjEquiv _ ((TopCat.toSSet.obj (TopCat.of M)).δ i σ) y :=
      hfaceEq y
    change e (p (A x)) = f x
    rw [hEval, TopCat.toSSetObjEquiv_δ_apply, map_deletedFacePoint, hf x hx.1.2]

/-- The smooth extensions of all simplicial faces give a single ambient smooth
vector-valued extension of the parent simplex's entire closed boundary data. -/
theorem exists_smooth_extension_of_smoothSingularFaces {k : ℕ}
    (σ : (TopCat.toSSet.obj (TopCat.of M)) _⦋k + 1⦌)
    (e : M → F) (he : ContMDiff I 𝓘(ℝ, F) ∞ e)
    (f : (Fin (k + 1) → ℝ) → F)
    (hf : ∀ x (hx : x ∈ reducedBarycentricSimplex (k + 1)),
      f x = e ((TopCat.of M).toSSetObjEquiv _ σ (simplexPoint hx)))
    (hfaces : ∀ i : Fin (k + 2), (TopCat.toSSet.obj (TopCat.of M)).δ i σ ∈
      (smoothSingularSubcomplex I M).obj (Opposite.op ⦋k⦌)) :
    ∃ g : (Fin (k + 1) → ℝ) → F, ContDiff ℝ ∞ g ∧ EqOn g f (closedSimplexFaces (k + 1)) :=
  exists_smooth_extension_of_closedSimplexFaces f fun c i hc hi =>
    smoothSingularFaceData_has_local_extension σ e he f hf i (hfaces i) c hc hi

end SmoothPoincare.MasterTwo
