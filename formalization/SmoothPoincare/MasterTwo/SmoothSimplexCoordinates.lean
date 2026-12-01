import SmoothPoincare.MasterTwo.CompactSimplexFaces
import Mathlib.Algebra.BigOperators.Field

/-! # Reduced coordinates and actual smooth singular simplices

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e` with verified simplex Stokes. Exact serving settings unavailable.
-/

noncomputable section

open AlgebraicTopology CategoryTheory Convexity Set
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

private def retractionDenominator {k : ℕ} (x : Fin k → ℝ) : ℝ :=
  max 1 (∑ j, max 0 (x j))

private theorem retractionDenominator_pos {k : ℕ} (x : Fin k → ℝ) :
    0 < retractionDenominator x :=
  zero_lt_one.trans_le (le_max_left _ _)

/-- Clamp the negative reduced weights and, if needed, rescale the positive weights
to have sum one. This retraction is defined on the entire coordinate space. -/
def reducedBarycentricRetraction (k : ℕ) (x : Fin k → ℝ) : reducedBarycentricSimplex k := by
  refine ⟨fun i => max 0 (x i) / retractionDenominator x, ?_, ?_⟩
  · exact fun i => div_nonneg (le_max_left _ _) (retractionDenominator_pos x).le
  · change (∑ j, max 0 (x j) / retractionDenominator x) ≤ 1
    rw [← Finset.sum_div, div_le_one (retractionDenominator_pos x)]
    exact le_max_right _ _

theorem continuous_reducedBarycentricRetraction (k : ℕ) :
    Continuous (reducedBarycentricRetraction k) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  exact (continuous_const.max (continuous_apply i)).div
    (by unfold retractionDenominator; fun_prop) (fun x => (retractionDenominator_pos x).ne')

theorem reducedBarycentricRetraction_coe_of_mem {k : ℕ} {x : Fin k → ℝ}
    (hx : x ∈ reducedBarycentricSimplex k) : (reducedBarycentricRetraction k x).1 = x := by
  have hsum : ∑ j, max 0 (x j) = ∑ j, x j :=
    Finset.sum_congr rfl fun j _ => max_eq_right (hx.1 j)
  funext i
  change max 0 (x i) / retractionDenominator x = x i
  rw [retractionDenominator, hsum, max_eq_left hx.2, max_eq_right (hx.1 i), div_one]

@[simp]
theorem reducedBarycentricRetraction_apply_coe {k : ℕ} (x : reducedBarycentricSimplex k) :
    reducedBarycentricRetraction k x.1 = x :=
  Subtype.ext (reducedBarycentricRetraction_coe_of_mem x.2)

/-- Every continuous map on the closed reduced simplex has a continuous ambient extension. -/
def continuousReducedSimplexExtension {k : ℕ} {X : Type*} [TopologicalSpace X]
    (f : C(reducedBarycentricSimplex k, X)) : C((Fin k → ℝ), X) :=
  f.comp ⟨reducedBarycentricRetraction k, continuous_reducedBarycentricRetraction k⟩

@[simp]
theorem continuousReducedSimplexExtension_apply_coe {k : ℕ} {X : Type*} [TopologicalSpace X]
    (f : C(reducedBarycentricSimplex k, X)) (x : reducedBarycentricSimplex k) :
    continuousReducedSimplexExtension f x.1 = f x := by
  change f (reducedBarycentricRetraction k x.1) = f x
  rw [reducedBarycentricRetraction_apply_coe]

private def tailWeights {k : ℕ} (z : StdSimplex ℝ (Fin (k + 1))) :
    reducedBarycentricSimplex k := by
  refine ⟨fun i => z.weights i.succ, fun i => z.nonneg i.succ, ?_⟩
  have htotal := z.total_of_fintype
  rw [Fin.sum_univ_succ] at htotal
  calc
    _ ≤ z.weights 0 + ∑ i : Fin k, z.weights i.succ := le_add_of_nonneg_left (z.nonneg 0)
    _ = 1 := htotal

private theorem simplexPoint_weights_apply {k : ℕ} {x : Fin k → ℝ}
    (hx : x ∈ reducedBarycentricSimplex k) (i : Fin (k + 1)) :
    (simplexPoint hx).weights i = barycentricWeights x i := by
  simp [simplexPoint]

/-- The pinned closed simplex and the closed simplex in reduced coordinates are
homeomorphic by dropping the zeroth weight and recovering it from the unit sum. -/
def standardSimplexReducedHomeomorph (k : ℕ) :
    StdSimplex ℝ (Fin (k + 1)) ≃ₜ reducedBarycentricSimplex k where
  toFun := tailWeights
  invFun x := simplexPoint x.2
  left_inv z := by
    have htotal := z.total_of_fintype
    rw [Fin.sum_univ_succ] at htotal
    ext1
    ext i
    rw [simplexPoint_weights_apply]
    refine Fin.cases ?_ (fun _ => rfl) i
    change 1 - ∑ j : Fin k, z.weights j.succ = z.weights 0
    linarith
  right_inv x := by
    apply Subtype.ext
    funext i
    exact simplexPoint_weights_apply x.2 i.succ
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    exact StdSimplex.continuous_weights_apply ℝ i.succ
  continuous_invFun := by
    apply (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (k + 1))).continuous_iff.2
    apply continuous_pi
    intro i
    change Continuous (fun x : reducedBarycentricSimplex k => (simplexPoint x.2).weights i)
    simp_rw [simplexPoint_weights_apply]
    exact ((continuous_apply i).comp (contMDiff_barycentricWeights k).continuous).comp
      continuous_subtype_val

@[simp]
theorem standardSimplexReducedHomeomorph_apply_val {k : ℕ}
    (z : StdSimplex ℝ (Fin (k + 1))) (i : Fin k) :
    (standardSimplexReducedHomeomorph k z).1 i = z.weights i.succ := rfl

@[simp]
theorem standardSimplexReducedHomeomorph_symm_apply {k : ℕ} (x : reducedBarycentricSimplex k) :
    (standardSimplexReducedHomeomorph k).symm x = simplexPoint x.2 := rfl

/-- On the full pinned simplex, the face map inserts one zero barycentric weight
and preserves the order of every other weight. -/
theorem standardSimplex_face_weights {k : ℕ} (i : Fin (k + 2))
    (z : StdSimplex ℝ (Fin (k + 1))) :
    ((StdSimplex.map i.succAbove z).weights : Fin (k + 2) → ℝ) =
      i.insertNth (α := fun _ => ℝ) 0 (z.weights : Fin (k + 1) → ℝ) := by
  funext j
  refine i.succAboveCases ?_ (fun b => ?_) j
  · rw [Fin.insertNth_apply_same, StdSimplex.weights_map]
    exact Finsupp.mapDomain_of_notMem_range _ _ (fun ⟨b, hb⟩ => i.succAbove_ne b hb)
  · rw [Fin.insertNth_apply_succAbove, StdSimplex.weights_map,
      Finsupp.mapDomain_apply_of_injective Fin.succAbove_right_injective]

/-- Every point of a full closed face comes from the face map by dropping its zero weight. -/
theorem exists_standardSimplex_face_preimage {k : ℕ} (i : Fin (k + 2))
    (z : StdSimplex ℝ (Fin (k + 2))) (hz : z.weights i = 0) :
    ∃ y : StdSimplex ℝ (Fin (k + 1)), StdSimplex.map i.succAbove y = z := by
  let y : StdSimplex ℝ (Fin (k + 1)) :=
    { weights := Finsupp.equivFunOnFinite.symm (fun j => z.weights (i.succAbove j))
      nonneg := fun j => by simp
      total := by
        rw [Finsupp.sum_fintype _ _ (by simp)]
        simpa [Fin.sum_univ_succAbove _ i, hz] using z.total_of_fintype }
  refine ⟨y, ?_⟩
  ext1
  ext j
  change ((StdSimplex.map i.succAbove y).weights : Fin (k + 2) → ℝ) j = z.weights j
  rw [standardSimplex_face_weights]
  refine i.succAboveCases ?_ (fun b => ?_) j
  · simpa only [Fin.insertNth_apply_same] using hz.symm
  · simp [y]

/-- The actual full face map becomes the defined reduced face map under the coordinate
homeomorphisms. -/
theorem standardSimplexReducedHomeomorph_face {k : ℕ} (i : Fin (k + 2))
    (x : reducedBarycentricSimplex k) :
    (standardSimplexReducedHomeomorph (k + 1)
      (StdSimplex.map i.succAbove ((standardSimplexReducedHomeomorph k).symm x))).1 =
      reducedSimplexFace i x.1 := by
  funext j
  rw [standardSimplexReducedHomeomorph_apply_val, standardSimplexReducedHomeomorph_symm_apply]
  exact (congrFun (simplexAmbientMap_weights i.succAbove (simplexPoint x.2)) j.succ).symm

universe u v w

/-- Extend the reduced-coordinate expression of an actual continuous singular simplex. -/
def singularSimplexContinuousExtension {X : Type u} [TopologicalSpace X] {k : ℕ}
    (σ : (TopCat.toSSet.obj (TopCat.of X)) _⦋k⦌) : C((Fin k → ℝ), X) :=
  continuousReducedSimplexExtension
    (((TopCat.of X).toSSetObjEquiv _ σ).comp
      ⟨(standardSimplexReducedHomeomorph k).symm, (standardSimplexReducedHomeomorph k).symm.continuous⟩)

@[simp]
theorem singularSimplexContinuousExtension_apply_coe {X : Type u} [TopologicalSpace X] {k : ℕ}
    (σ : (TopCat.toSSet.obj (TopCat.of X)) _⦋k⦌) (x : reducedBarycentricSimplex k) :
    singularSimplexContinuousExtension σ x.1 =
      (TopCat.of X).toSSetObjEquiv _ σ (simplexPoint x.2) := by
  simp [singularSimplexContinuousExtension]

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- A map smooth near the closed reduced simplex determines an actual smoothly
extendible continuous singular simplex. -/
def smoothSingularSimplexOfExtension {k : ℕ} (f : (Fin k → ℝ) → M)
    {U : Set (Fin k → ℝ)} (hU : IsOpen U) (hD : reducedBarycentricSimplex k ⊆ U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ f U) :
    (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌ := by
  let q (z : StdSimplex ℝ (Fin (k + 1))) : Fin k → ℝ := (standardSimplexReducedHomeomorph k z).1
  have hq : Continuous q :=
    continuous_subtype_val.comp (standardSimplexReducedHomeomorph k).continuous
  let g : C(StdSimplex ℝ (Fin (k + 1)), M) :=
    ⟨f ∘ q, continuousOn_univ.mp (hf.continuousOn.comp hq.continuousOn
      (fun z _ => hD (standardSimplexReducedHomeomorph k z).2))⟩
  refine ⟨((TopCat.of M).toSSetObjEquiv _).symm g, ?_⟩
  let tail (x : Fin (k + 1) → ℝ) : Fin k → ℝ := fun i => x i.succ
  have htail : ContMDiff 𝓘(ℝ, Fin (k + 1) → ℝ) 𝓘(ℝ, Fin k → ℝ) ∞ tail := by
    apply contMDiff_iff_contDiff.mpr
    rw [contDiff_pi]
    intro i
    change ContDiff ℝ ∞ (fun x : Fin (k + 1) → ℝ => x i.succ)
    fun_prop
  refine ⟨tail ⁻¹' U, f ∘ tail, hU.preimage htail.continuous,
    fun z => hD (standardSimplexReducedHomeomorph k z).2,
    hf.comp htail.contMDiffOn (fun _ h => h), ?_⟩
  intro z
  change f (q z) = ((TopCat.of M).toSSetObjEquiv _)
    (((TopCat.of M).toSSetObjEquiv _).symm g) z
  rw [Equiv.apply_symm_apply]
  rfl

/-- Evaluation on the original pinned simplex is given by the tail coordinates. -/
theorem smoothSingularSimplexOfExtension_eval {k : ℕ} (f : (Fin k → ℝ) → M)
    {U : Set (Fin k → ℝ)} (hU : IsOpen U) (hD : reducedBarycentricSimplex k ⊆ U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ f U) (z : StdSimplex ℝ (Fin (k + 1))) :
    (TopCat.of M).toSSetObjEquiv _ (smoothSingularSimplexOfExtension f hU hD hf).1 z =
      f (standardSimplexReducedHomeomorph k z).1 := rfl

/-- The actual singular simplex recovers the given neighborhood extension on the closed domain. -/
theorem smoothSingularSimplexParam_ofExtension {k : ℕ} (f : (Fin k → ℝ) → M)
    {U : Set (Fin k → ℝ)} (hU : IsOpen U) (hD : reducedBarycentricSimplex k ⊆ U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ f U) :
    Set.EqOn (smoothSingularSimplexParam (smoothSingularSimplexOfExtension f hU hD hf))
      f (reducedBarycentricSimplex k) := by
  intro x hx
  unfold smoothSingularSimplexParam
  rw [dite_eq_left hx]
  change f ((standardSimplexReducedHomeomorph k) (simplexPoint hx)).1 = f x
  rw [← standardSimplexReducedHomeomorph_symm_apply (⟨x, hx⟩ : reducedBarycentricSimplex k),
    Homeomorph.apply_symm_apply]

/-- Any map on the reduced simplex that agrees there with a neighborhood-smooth
map has a realization as an actual smooth singular simplex. -/
theorem exists_smoothSingularSimplexParam_ofExtension {k : ℕ} (g : reducedBarycentricSimplex k → M)
    (f : (Fin k → ℝ) → M) {U : Set (Fin k → ℝ)} (hU : IsOpen U)
    (hD : reducedBarycentricSimplex k ⊆ U) (hf : ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ f U)
    (hmatch : ∀ x : reducedBarycentricSimplex k, f x.1 = g x) :
    ∃ σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌,
      ∀ x : reducedBarycentricSimplex k, smoothSingularSimplexParam σ x.1 = g x :=
  ⟨smoothSingularSimplexOfExtension f hU hD hf, fun x =>
    (smoothSingularSimplexParam_ofExtension f hU hD hf x.2).trans (hmatch x)⟩

/-- Equality on the reduced closed simplex gives equality of the singular generators. -/
theorem smoothSingularSimplex_ext_of_param_eqOn {k : ℕ}
    {σ τ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌}
    (heq : Set.EqOn (smoothSingularSimplexParam σ) (smoothSingularSimplexParam τ)
      (reducedBarycentricSimplex k)) : σ = τ := by
  apply Subtype.ext
  apply ((TopCat.of M).toSSetObjEquiv _).injective
  ext z
  let x := standardSimplexReducedHomeomorph k z
  have h := heq x.2
  unfold smoothSingularSimplexParam at h
  simp only [dite_eq_left x.2] at h
  have hp : simplexPoint x.2 = z :=
    (standardSimplexReducedHomeomorph_symm_apply x).symm.trans
      ((standardSimplexReducedHomeomorph k).symm_apply_apply z)
  rwa [hp] at h

/-- Each actual singular face of the simplex of an extension is its restriction to
the face in reduced coordinates. -/
theorem smoothSingularSimplexParam_ofExtension_face {k : ℕ} (i : Fin (k + 2))
    (f : (Fin (k + 1) → ℝ) → M) {U : Set (Fin (k + 1) → ℝ)} (hU : IsOpen U)
    (hD : reducedBarycentricSimplex (k + 1) ⊆ U) (hf : ContMDiffOn 𝓘(ℝ, Fin (k + 1) → ℝ) I ∞ f U)
    {x : Fin k → ℝ} (hx : x ∈ reducedBarycentricSimplex k) :
    smoothSingularSimplexParam ((smoothSingularSubcomplex I M : SSet.{u}).δ i
      (smoothSingularSimplexOfExtension f hU hD hf)) x = f (reducedSimplexFace i x) := by
  rw [smoothSingularSimplexParam_face i _ hx]
  exact smoothSingularSimplexParam_ofExtension f hU hD hf (mapsTo_reducedSimplexFace i hx)

/-- A prescribed singular face is retained as a generator when the extension
agrees with its parametrization on the entire closed face. -/
theorem smoothSingularSimplexOfExtension_face_eq {k : ℕ} (i : Fin (k + 2))
    (f : (Fin (k + 1) → ℝ) → M) {U : Set (Fin (k + 1) → ℝ)} (hU : IsOpen U)
    (hD : reducedBarycentricSimplex (k + 1) ⊆ U) (hf : ContMDiffOn 𝓘(ℝ, Fin (k + 1) → ℝ) I ∞ f U)
    (τ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌)
    (hmatch : ∀ x ∈ reducedBarycentricSimplex k,
      f (reducedSimplexFace i x) = smoothSingularSimplexParam τ x) :
    (smoothSingularSubcomplex I M : SSet.{u}).δ i (smoothSingularSimplexOfExtension f hU hD hf) = τ :=
  smoothSingularSimplex_ext_of_param_eqOn fun x hx =>
    (smoothSingularSimplexParam_ofExtension_face i f hU hD hf hx).trans (hmatch x hx)

end SmoothPoincare.MasterTwo
