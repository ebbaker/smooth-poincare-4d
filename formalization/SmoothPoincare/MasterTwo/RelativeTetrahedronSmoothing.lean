import SmoothPoincare.MasterTwo.RelativeFaceApproximation
import SmoothPoincare.MasterTwo.SmoothSimplexCoordinates
import SmoothPoincare.MasterTwo.SmoothSingularFaceData
import SmoothPoincare.MasterTwo.FiniteFaceReplacement

/-! # Relative smoothing of actual continuous simplices with smoothly extendible faces

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
-/

noncomputable section

open AlgebraicTopology Convexity Set
open scoped ContDiff Manifold Simplicial ContinuousMap

namespace SmoothPoincare.MasterTwo

universe u v w
variable {M : Type u} [TopologicalSpace M]

/-- The original continuous singular generator in the ordered reduced coordinates. -/
def reducedContinuousSingularMap {n : ℕ} (σ : (TopCat.toSSet.obj (TopCat.of M)) _⦋n⦌) :
    C(reducedBarycentricSimplex n, M) :=
  ((TopCat.of M).toSSetObjEquiv _ σ).comp
    ⟨(standardSimplexReducedHomeomorph n).symm, (standardSimplexReducedHomeomorph n).symm.continuous⟩

variable {E : Type v} {H : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [ChartedSpace H M] {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

local notation "X" => (TopCat.toSSet.obj (TopCat.of M))
local notation "S" => (smoothSingularSubcomplex I M : SSet)

/-- With an open smooth retraction onto the given carrier, smooth the interior of an
actual singular simplex relative to all its smoothly extendible faces. Both equalities
of singular face maps and a homotopy fixed on their entire closed union are returned. -/
theorem exists_relative_smooth_singular_simplex {k : ℕ} (σ : X _⦋k+1⦌)
    {U : Set F} (hU : IsOpen U) (e : M → F) (he : ContMDiff I 𝓘(ℝ,F) ∞ e)
    (r : F → M) (hr : ContMDiffOn 𝓘(ℝ,F) I ∞ r U) (heU : range e ⊆ U)
    (hre : Function.LeftInverse r e)
    (faces : ∀ i : Fin (k+2), (X).δ i σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋k⦌)) :
    ∃ τ : S _⦋k+1⦌, (∀ i : Fin (k+2), (X).δ i τ.val = (X).δ i σ) ∧
      (reducedContinuousSingularMap σ).HomotopicRel (reducedContinuousSingularMap τ.val)
        {x | x.val ∈ closedSimplexFaces (k+1)} := by
  let old := reducedContinuousSingularMap σ
  let f (x : Fin (k+1) → ℝ) := e (old (reducedBarycentricRetraction (k+1) x))
  have hf : Continuous f := he.continuous.comp
    (old.continuous.comp (continuous_reducedBarycentricRetraction (k+1)))
  have hval (x : reducedBarycentricSimplex (k+1)) : f x.val = e (old x) := by
    unfold f
    rw [reducedBarycentricRetraction_apply_coe]
  have hvec (x) (hx : x ∈ reducedBarycentricSimplex (k+1)) :
      f x = e ((TopCat.of M).toSSetObjEquiv _ σ (simplexPoint hx)) := hval ⟨x,hx⟩
  obtain ⟨g,hg,hB⟩ := exists_smooth_extension_of_smoothSingularFaces σ e he f hvec faces
  obtain ⟨V,G,s,hV,hDV,hG,hGs,hfix,hhom⟩ := smoothRelativeApproximation_of_boundary_trace
    (isCompact_reducedBarycentricSimplex (k+1)) (isClosed_closedSimplexFaces (k+1)) hU r hr
    old hf (fun x hx => heU ⟨_,hval ⟨x,hx⟩ |>.symm⟩) (fun x => by rw [hval,hre]) hg hB
  let τ := smoothSingularSimplexOfExtension G hV hDV hG
  have hp (x : reducedBarycentricSimplex (k+1)) : reducedContinuousSingularMap τ.val x = G x := by
    change G ((standardSimplexReducedHomeomorph (k+1)) ((standardSimplexReducedHomeomorph (k+1)).symm x)).val = G x.val
    rw [Homeomorph.apply_symm_apply]
  have hτ : reducedContinuousSingularMap τ.val = s := ContinuousMap.ext fun x => (hp x).trans (hGs x)
  refine ⟨τ,?_,hτ ▸ hhom⟩
  intro i
  apply ((TopCat.of M).toSSetObjEquiv _).injective
  ext t
  let t' := StdSimplex.map i.succAbove t
  let x := standardSimplexReducedHomeomorph (k+1) t'
  have hx : x.val ∈ closedSimplexFaces (k+1) := by
    refine ⟨x.property,i,?_⟩
    have hw : (simplexPoint x.property).weights i = t'.weights i := by
      exact congrArg (fun p : StdSimplex ℝ (Fin (k+2)) => p.weights i)
        ((standardSimplexReducedHomeomorph (k+1)).symm_apply_apply t')
    change barycentricWeights x.val i = 0
    change barycentricWeights x.val i = t'.weights i at hw
    rw [hw]
    exact (congrFun (standardSimplex_face_weights i t) i).trans (Fin.insertNth_apply_same ..)
  have evalAt (w : X _⦋k+1⦌) :
      reducedContinuousSingularMap w x = (TopCat.of M).toSSetObjEquiv _ w t' := by
    change (TopCat.of M).toSSetObjEquiv _ w ((standardSimplexReducedHomeomorph _).symm x) = _
    rw [Homeomorph.symm_apply_apply]
  exact (evalAt τ.val).symm.trans ((DFunLike.congr_fun hτ x).trans ((hfix hx).trans (evalAt σ)))

/-- A finite chain may have wholly nonsmooth interiors. If its tetrahedra have
smooth two-faces, the preceding construction supplies the finite compatible
replacements required by the actual boundary-sum theorem. -/
theorem finiteSmoothTetrahedra_of_smooth_faces
    {U : Set F} (hU : IsOpen U) (e : M → F) (he : ContMDiff I 𝓘(ℝ,F) ∞ e)
    (r : F → M) (hr : ContMDiffOn 𝓘(ℝ,F) I ∞ r U) (heU : range e ⊆ U)
    (hre : Function.LeftInverse r e)
    (T : Finset (X _⦋3⦌)) (B : Finset (S _⦋2⦌))
    (faces : ∀ (σ : T) (i : Fin 4), (X).δ i σ.val ∈ (smoothSingularSubcomplex I M).obj
      (Opposite.op ⦋2⦌)) : Nonempty (FiniteSmoothTetrahedra I M T B) := by
  classical
  choose τ h eqhom using fun σ : T => exists_relative_smooth_singular_simplex (k := 2)
    σ.val hU e he r hr heU hre (faces σ)
  exact ⟨⟨τ, fun σ ν i j hij => Subtype.ext ((h σ i).trans (hij.trans (h ν j).symm)),
    fun σ i b hb => Subtype.ext ((h σ i).trans hb)⟩⟩

end SmoothPoincare.MasterTwo
