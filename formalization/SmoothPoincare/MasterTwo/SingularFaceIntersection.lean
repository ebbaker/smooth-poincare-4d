import SmoothPoincare.MasterTwo.SmoothSimplexCoordinates

/-! # Closed faces and their intersections in the singular simplex

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e` with reduced simplex coordinates. Exact serving settings unavailable.
-/

noncomputable section

open AlgebraicTopology CategoryTheory Convexity Opposite
open scoped Simplicial

namespace SmoothPoincare.MasterTwo

private theorem faceImage_weight_zero {k : ℕ} (i : Fin (k + 2))
    (z : StdSimplex ℝ (Fin (k + 1))) : (StdSimplex.map i.succAbove z).weights i = 0 := by
  simpa only [Fin.insertNth_apply_same] using congrFun (standardSimplex_face_weights i z) i

private theorem faceImage_weight_succAbove {k : ℕ} (i : Fin (k + 2))
    (z : StdSimplex ℝ (Fin (k + 1))) (a : Fin (k + 1)) :
    (StdSimplex.map i.succAbove z).weights (i.succAbove a) = z.weights a := by
  simpa only [Fin.insertNth_apply_succAbove] using
    congrFun (standardSimplex_face_weights i z) (i.succAbove a)

/-- The parametrization of a full closed face of the standard simplex is injective. -/
theorem standardSimplex_face_map_injective {k : ℕ} (i : Fin (k + 2)) :
    Function.Injective (StdSimplex.map (R := ℝ) i.succAbove) := by
  intro x y h
  ext a
  simpa only [faceImage_weight_succAbove] using
    congrArg (fun z : StdSimplex ℝ (Fin (k + 2)) => z.weights (i.succAbove a)) h

private def faceEquiv {k : ℕ} (i : Fin (k + 2)) :
    StdSimplex ℝ (Fin (k + 1)) ≃ {z : StdSimplex ℝ (Fin (k + 2)) // z.weights i = 0} :=
  Equiv.ofBijective (fun z => ⟨StdSimplex.map i.succAbove z, faceImage_weight_zero i z⟩)
    ⟨fun x y h => standardSimplex_face_map_injective i (congrArg Subtype.val h), fun z => by
      obtain ⟨x, hx⟩ := exists_standardSimplex_face_preimage i z.1 z.2
      exact ⟨x, Subtype.ext hx⟩⟩

private theorem faceEquiv_symm_weights {k : ℕ} (i : Fin (k + 2))
    (z : {z : StdSimplex ℝ (Fin (k + 2)) // z.weights i = 0}) (a : Fin (k + 1)) :
    ((faceEquiv i).symm z).weights a = z.1.weights (i.succAbove a) := by
  have heq := congrArg (fun p : {z : StdSimplex ℝ (Fin (k + 2)) // z.weights i = 0} =>
    p.1.weights (i.succAbove a)) ((faceEquiv i).apply_symm_apply z)
  change (StdSimplex.map i.succAbove ((faceEquiv i).symm z)).weights (i.succAbove a) =
    z.1.weights (i.succAbove a) at heq
  simpa only [faceImage_weight_succAbove] using heq

/-- The full closed face is homeomorphic to the pinned simplex one dimension lower.
The forward map inserts a zero weight and the inverse drops that weight. -/
def standardSimplexClosedFaceHomeomorph {k : ℕ} (i : Fin (k + 2)) :
    StdSimplex ℝ (Fin (k + 1)) ≃ₜ {z : StdSimplex ℝ (Fin (k + 2)) // z.weights i = 0} where
  toEquiv := faceEquiv i
  continuous_toFun := (StdSimplex.continuous_map ℝ i.succAbove).subtype_mk _
  continuous_invFun := by
    apply (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (k + 1))).continuous_iff.2
    apply continuous_pi
    intro a
    change Continuous (fun z => ((faceEquiv i).symm z).weights a)
    simp_rw [faceEquiv_symm_weights]
    exact (StdSimplex.continuous_weights_apply ℝ (i.succAbove a)).comp continuous_subtype_val

@[simp]
theorem standardSimplexClosedFaceHomeomorph_apply_val {k : ℕ} (i : Fin (k + 2))
    (z : StdSimplex ℝ (Fin (k + 1))) :
    (standardSimplexClosedFaceHomeomorph i z).1 = StdSimplex.map i.succAbove z := rfl

@[simp]
theorem standardSimplexClosedFaceHomeomorph_symm_weights {k : ℕ} (i : Fin (k + 2))
    (z : {z : StdSimplex ℝ (Fin (k + 2)) // z.weights i = 0}) (a : Fin (k + 1)) :
    ((standardSimplexClosedFaceHomeomorph i).symm z).weights a =
      z.1.weights (i.succAbove a) :=
  faceEquiv_symm_weights i z a

@[simp]
theorem standardSimplexClosedFaceHomeomorph_map_symm {k : ℕ} (i : Fin (k + 2))
    (z : {z : StdSimplex ℝ (Fin (k + 2)) // z.weights i = 0}) :
    StdSimplex.map i.succAbove ((standardSimplexClosedFaceHomeomorph i).symm z) = z.1 :=
  congrArg Subtype.val ((standardSimplexClosedFaceHomeomorph i).apply_symm_apply z)

/-- Inserting two zero weights gives the same common face in the two orders. -/
theorem standardSimplex_face_intersection_maps {k : ℕ}
    (i : Fin (k + 3)) (a : Fin (k + 2)) (z : StdSimplex ℝ (Fin (k + 1))) :
    StdSimplex.map i.succAbove (StdSimplex.map a.succAbove z) =
      StdSimplex.map (i.succAbove a).succAbove (StdSimplex.map (a.predAbove i).succAbove z) := by
  rw [StdSimplex.map_map, StdSimplex.map_map]
  congr 1
  funext b
  exact (Fin.succAbove_succAbove_succAbove_predAbove i a b).symm

/-- A point of two distinct full faces has a single parametrization in their common
lower face. The corresponding index in the other face is given by `Fin.predAbove`. -/
theorem exists_standardSimplex_common_face_preimage {k : ℕ}
    (i j : Fin (k + 3)) (hne : i ≠ j) (p : StdSimplex ℝ (Fin (k + 3)))
    (hi : p.weights i = 0) (hj : p.weights j = 0) :
    ∃ (a : Fin (k + 2)) (z : StdSimplex ℝ (Fin (k + 1))),
      i.succAbove a = j ∧
      j.succAbove (a.predAbove i) = i ∧
      (standardSimplexClosedFaceHomeomorph i).symm ⟨p, hi⟩ = StdSimplex.map a.succAbove z ∧
      (standardSimplexClosedFaceHomeomorph j).symm ⟨p, hj⟩ =
        StdSimplex.map (a.predAbove i).succAbove z := by
  obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hne.symm
  let q := (standardSimplexClosedFaceHomeomorph i).symm ⟨p, hi⟩
  have hq : q.weights a = 0 := (standardSimplexClosedFaceHomeomorph_symm_weights i ⟨p, hi⟩ a).trans hj
  obtain ⟨z, hz⟩ := exists_standardSimplex_face_preimage a q hq
  refine ⟨a, z, rfl, Fin.succAbove_succAbove_predAbove i a, hz.symm, ?_⟩
  apply standardSimplex_face_map_injective (i.succAbove a)
  rw [standardSimplexClosedFaceHomeomorph_map_symm, ← standardSimplex_face_intersection_maps, hz]
  exact (standardSimplexClosedFaceHomeomorph_map_symm i ⟨p, hi⟩).symm

/-- Agreement of parametrized restrictions on common lower faces is enough for
agreement on every intersection of closed faces. The target type is arbitrary. -/
theorem standardSimplex_face_compare {k : ℕ} {X : Type*}
    (F : Fin (k + 3) → StdSimplex ℝ (Fin (k + 2)) → X)
    (hF : ∀ (i : Fin (k + 3)) (a : Fin (k + 2)) (z : StdSimplex ℝ (Fin (k + 1))),
      F i (StdSimplex.map a.succAbove z) =
        F (i.succAbove a) (StdSimplex.map (a.predAbove i).succAbove z))
    (i j : Fin (k + 3)) (p : StdSimplex ℝ (Fin (k + 3))) (hi : p.weights i = 0)
    (hj : p.weights j = 0) :
    F i ((standardSimplexClosedFaceHomeomorph i).symm ⟨p, hi⟩) =
      F j ((standardSimplexClosedFaceHomeomorph j).symm ⟨p, hj⟩) := by
  by_cases h : i = j
  · subst j
    rfl
  · obtain ⟨a, z, ha, _, hleft, hright⟩ := exists_standardSimplex_common_face_preimage i j h p hi hj
    subst j
    rw [hleft, hright]
    exact hF i a z

/-- The same agreement for two parametrized points whose images coincide. -/
theorem standardSimplex_face_compare_of_map_eq {k : ℕ} {X : Type*}
    (F : Fin (k + 3) → StdSimplex ℝ (Fin (k + 2)) → X)
    (hF : ∀ (i : Fin (k + 3)) (a : Fin (k + 2)) (z : StdSimplex ℝ (Fin (k + 1))),
      F i (StdSimplex.map a.succAbove z) =
        F (i.succAbove a) (StdSimplex.map (a.predAbove i).succAbove z))
    (i j : Fin (k + 3)) (x y : StdSimplex ℝ (Fin (k + 2)))
    (hxy : StdSimplex.map i.succAbove x = StdSimplex.map j.succAbove y) :
    F i x = F j y := by
  let p := StdSimplex.map i.succAbove x
  have hi : p.weights i = 0 := faceImage_weight_zero i x
  have hj : p.weights j = 0 :=
    (congrArg (fun z => z.weights j) hxy).trans (faceImage_weight_zero j y)
  have hx : (standardSimplexClosedFaceHomeomorph i).symm ⟨p, hi⟩ = x :=
    standardSimplex_face_map_injective i (standardSimplexClosedFaceHomeomorph_map_symm i ⟨p, hi⟩)
  have hy : (standardSimplexClosedFaceHomeomorph j).symm ⟨p, hj⟩ = y :=
    standardSimplex_face_map_injective j
      ((standardSimplexClosedFaceHomeomorph_map_symm j ⟨p, hj⟩).trans hxy)
  simpa only [hx, hy] using standardSimplex_face_compare F hF i j p hi hj

/-- The two full faces of a segment have empty intersection. -/
theorem standardSimplex_segment_faces_eq (i j : Fin 2) (p : StdSimplex ℝ (Fin 2))
    (hi : p.weights i = 0) (hj : p.weights j = 0) : i = j := by
  have hnot : ¬ (p.weights 0 = 0 ∧ p.weights 1 = 0) := by
    rintro ⟨h₀, h₁⟩
    have hsum := p.total_fin_two
    rw [h₀, h₁] at hsum
    norm_num at hsum
  fin_cases i <;> fin_cases j
  · rfl
  · exact (hnot ⟨hi, hj⟩).elim
  · exact (hnot ⟨hj, hi⟩).elim
  · rfl

/-- The same interchange of orders holds for actual singular face generators,
and more generally in every simplicial set. -/
theorem simplicial_double_face_swap {k : ℕ} {S : SSet}
    (i : Fin (k + 3)) (a : Fin (k + 2)) (σ : S _⦋k + 2⦌) :
    S.δ a (S.δ i σ) = S.δ (a.predAbove i) (S.δ (i.succAbove a) σ) := by
  have h : SimplexCategory.δ a ≫ SimplexCategory.δ i =
      SimplexCategory.δ (a.predAbove i) ≫ SimplexCategory.δ (i.succAbove a) := by
    ext b
    exact congrArg Fin.val (Fin.succAbove_succAbove_succAbove_predAbove i a b).symm
  change S.map (SimplexCategory.δ a).op (S.map (SimplexCategory.δ i).op σ) =
    S.map (SimplexCategory.δ (a.predAbove i)).op (S.map (SimplexCategory.δ (i.succAbove a)).op σ)
  rw [← Functor.map_comp_apply, ← Functor.map_comp_apply, ← op_comp, ← op_comp, h]

universe u

/-- After dropping either zero coordinate, evaluating a parent map on its corresponding
face yields its value at the original point. -/
theorem continuousParent_face_compare {k : ℕ} {X : Type u} [TopologicalSpace X]
    (f : C(StdSimplex ℝ (Fin (k + 2)), X)) (i j : Fin (k + 2)) (p : StdSimplex ℝ (Fin (k + 2)))
    (hi : p.weights i = 0) (hj : p.weights j = 0) :
    f (StdSimplex.map i.succAbove ((standardSimplexClosedFaceHomeomorph i).symm ⟨p, hi⟩)) =
      f (StdSimplex.map j.succAbove ((standardSimplexClosedFaceHomeomorph j).symm ⟨p, hj⟩)) := by
  simp only [standardSimplexClosedFaceHomeomorph_map_symm]

/-- An equality of actual singular faces gives pointwise equality of their
parametrizations after the specified coordinate insertions. -/
theorem continuousSingular_face_eval_eq {k : ℕ} {X : Type u} [TopologicalSpace X]
    (σ τ : (TopCat.toSSet.obj (TopCat.of X)) _⦋k + 1⦌) (i j : Fin (k + 2))
    (h : (TopCat.toSSet.obj (TopCat.of X)).δ i σ = (TopCat.toSSet.obj (TopCat.of X)).δ j τ)
    (z : StdSimplex ℝ (Fin (k + 1))) :
    (TopCat.of X).toSSetObjEquiv _ σ (StdSimplex.map i.succAbove z) =
      (TopCat.of X).toSSetObjEquiv _ τ (StdSimplex.map j.succAbove z) := by
  rw [← TopCat.toSSetObjEquiv_δ_apply, ← TopCat.toSSetObjEquiv_δ_apply, h]

end SmoothPoincare.MasterTwo
