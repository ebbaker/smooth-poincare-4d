import SmoothPoincare.MasterTwo.RelativeSimplexCylinder
import SmoothPoincare.MasterTwo.SingularFaceIntersection

/-! # Gluing the actual face homotopies of a singular simplex

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and the relative simplex cylinder retraction.
Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology Convexity Set
open scoped Simplicial ContinuousMap

namespace SmoothPoincare.MasterTwo

universe u

variable {M : Type u} [TopologicalSpace M]

local notation "X" => (TopCat.toSSet.obj (TopCat.of M))

private theorem singularSimplexCylinder_of_face_homotopies {k : ℕ} (σ : X _⦋k + 1⦌)
    (H : ∀ _ : Fin (k + 2), C(ClosedSimplexCylinder k, M))
    (hzero : ∀ i x, H i (x, 0) = (TopCat.of M).toSSetObjEquiv _ ((X).δ i σ) x)
    (hoverlap : ∀ i j x y t, StdSimplex.map i.succAbove x = StdSimplex.map j.succAbove y →
      H i (x, t) = H j (y, t)) :
    ∃ G : C(ClosedSimplexCylinder (k + 1), M),
      (∀ x, G (x, 0) = (TopCat.of M).toSSetObjEquiv _ σ x) ∧
      ∀ i x t, G (StdSimplex.map i.succAbove x, t) = H i (x, t) := by
  classical
  let B := simplexCylinderBoundary (k + 1)
  let σmap := (TopCat.of M).toSSetObjEquiv _ σ
  let face (i : Fin (k + 2)) := standardSimplexClosedFaceHomeomorph i
  have hface := @standardSimplexClosedFaceHomeomorph_apply_val k
  let localPoint (i : Fin (k + 2)) (p : B) (hi : p.val.1.weights i = 0) :=
    (face i).symm ⟨p.val.1, hi⟩
  have hlocalPoint (i : Fin (k + 2)) (p : B) (hi : p.val.1.weights i = 0) :
      StdSimplex.map i.succAbove (localPoint i p hi) = p.val.1 := by
    rw [← hface]
    exact congrArg Subtype.val ((face i).apply_symm_apply ⟨p.val.1, hi⟩)
  let f (p : B) : M :=
    if hz : p.val.2.val = 0 then σmap p.val.1
    else
      let i := (p.property.resolve_left hz).choose
      H i (localPoint i p (p.property.resolve_left hz).choose_spec, p.val.2)
  have hbottom (p : B) (hz : p.val.2.val = 0) : f p = σmap p.val.1 := by
    unfold f
    rw [dite_eq_left hz]
  have hside (i : Fin (k + 2)) (p : B) (hi : p.val.1.weights i = 0) :
      f p = H i (localPoint i p hi, p.val.2) := by
    unfold f
    split
    · rename_i hz
      have ht : p.val.2 = (0 : unitInterval) := Subtype.ext hz
      rw [ht, hzero, TopCat.toSSetObjEquiv_δ_apply, hlocalPoint]
    · rename_i hz
      let j := (p.property.resolve_left hz).choose
      have hj : p.val.1.weights j = 0 := (p.property.resolve_left hz).choose_spec
      exact hoverlap j i _ _ p.val.2 ((hlocalPoint j p hj).trans (hlocalPoint i p hi).symm)
  have cbottom : ContinuousOn f (Set.ofPred (fun p : B => p.val.2.val = 0)) :=
    (σmap.continuous.comp (continuous_fst.comp continuous_subtype_val)).continuousOn.congr hbottom
  have cside (i : Fin (k + 2)) : ContinuousOn f (Set.ofPred (fun p : B => p.val.1.weights i = 0)) := by
    apply continuousOn_iff_continuous_domRestrict.mpr
    let D := (Set.ofPred (fun p : B => p.val.1.weights i = 0))
    have hproj : Continuous (fun p : D => p.val.val) :=
      continuous_subtype_val.comp continuous_subtype_val
    have hclosedFace : Continuous (fun p : D =>
        (⟨p.val.val.1, p.property⟩ : {z : StdSimplex ℝ (Fin (k + 2)) // z.weights i = 0})) :=
      (continuous_fst.comp hproj).subtype_mk _
    have hparam : Continuous (fun p : D => (localPoint i p.val p.property, p.val.val.2)) :=
      ((face i).symm.continuous.comp hclosedFace).prodMk (continuous_snd.comp hproj)
    exact ((H i).continuous.comp hparam).congr fun p => (hside i p.val p.property).symm
  obtain ⟨G, hG⟩ := exists_simplexCylinder_extension_of_faces f cbottom cside
  refine ⟨G, ?_, ?_⟩
  · intro x
    let p : B := ⟨(x, 0), Or.inl rfl⟩
    exact (hG p).trans (hbottom p rfl)
  · intro i x t
    have hi : (StdSimplex.map i.succAbove x).weights i = 0 := by
      rw [← hface]
      exact (face i x).property
    let p : B := ⟨(StdSimplex.map i.succAbove x, t), Or.inr ⟨i, hi⟩⟩
    have hx : localPoint i p hi = x := by
      apply (face i).injective
      change (face i) ((face i).symm ⟨_, hi⟩) = face i x
      rw [Homeomorph.apply_symm_apply]
      exact Subtype.ext (hface i x).symm
    exact (hG p).trans ((hside i p hi).trans (by rw [hx]))

set_option backward.isDefEq.respectTransparency false in
/-- Compatible full face tracks extend to an actual singular homotopy, and the
endpoint has exactly the prescribed time-one simplicial faces. -/
theorem exists_singularSimplexHomotopy_of_face_homotopies {k : ℕ} (σ : X _⦋k + 1⦌)
    (H : ∀ _ : Fin (k + 2), C(ClosedSimplexCylinder k, M))
    (hzero : ∀ i x, H i (x, 0) = (TopCat.of M).toSSetObjEquiv _ ((X).δ i σ) x)
    (hoverlap : ∀ i j x y t, StdSimplex.map i.succAbove x = StdSimplex.map j.succAbove y →
      H i (x, t) = H j (y, t)) :
    ∃ τ : X _⦋k + 1⦌,
      ∃ G : ((TopCat.of M).toSSetObjEquiv _ σ).Homotopy ((TopCat.of M).toSSetObjEquiv _ τ),
        (∀ (i : Fin (k + 2)) (x : StdSimplex ℝ (Fin (k + 1))) (t : unitInterval),
          G (t, StdSimplex.map i.succAbove x) = H i (x, t)) ∧
        ∀ i x, (TopCat.of M).toSSetObjEquiv _ ((X).δ i τ) x = H i (x, 1) := by
  obtain ⟨F, hbot, hlat⟩ := singularSimplexCylinder_of_face_homotopies σ H hzero hoverlap
  let S := StdSimplex ℝ (Fin (k + 2))
  let eval : X _⦋k + 1⦌ ≃ C(S, M) := (TopCat.of M).toSSetObjEquiv (Opposite.op ⦋k + 1⦌)
  let endpoint : C(S, M) := F.comp ⟨fun x => (x, 1), continuous_id.prodMk continuous_const⟩
  let τ := eval.symm endpoint
  have hend : eval τ = endpoint := eval.apply_symm_apply endpoint
  let G : (eval σ).Homotopy (eval τ) :=
    { toFun := fun p => F (p.2, p.1)
      continuous_toFun := F.continuous.comp continuous_swap
      map_zero_left := hbot
      map_one_left := fun x => (congrArg (fun g : C(S, M) => g x) hend).symm }
  refine ⟨τ, G, fun i x t => hlat i x t, ?_⟩
  intro i x
  exact (TopCat.toSSetObjEquiv_δ_apply τ i x).trans
    ((G.map_one_left (StdSimplex.map i.succAbove x)).symm.trans (hlat i x 1))

/-- On a simplex of dimension at least two, agreement under the two simplicial
parametrizations of every common lower face suffices for the track gluing. -/
theorem exists_singularSimplexHomotopy_of_double_face_homotopies {k : ℕ} (σ : X _⦋k + 2⦌)
    (H : ∀ _ : Fin (k + 3), C(ClosedSimplexCylinder (k + 1), M))
    (hzero : ∀ i x, H i (x, 0) = (TopCat.of M).toSSetObjEquiv _ ((X).δ i σ) x)
    (hcompat : ∀ (i : Fin (k + 3)) (a : Fin (k + 2)) (x : StdSimplex ℝ (Fin (k + 1)))
      (t : unitInterval),
      H i (StdSimplex.map a.succAbove x, t) =
        H (i.succAbove a) (StdSimplex.map (a.predAbove i).succAbove x, t)) :
    ∃ τ : X _⦋k + 2⦌,
      ∃ G : ((TopCat.of M).toSSetObjEquiv _ σ).Homotopy ((TopCat.of M).toSSetObjEquiv _ τ),
        (∀ (i : Fin (k + 3)) (x : StdSimplex ℝ (Fin (k + 2))) (t : unitInterval),
          G (t, StdSimplex.map i.succAbove x) = H i (x, t)) ∧
        ∀ i x, (TopCat.of M).toSSetObjEquiv _ ((X).δ i τ) x = H i (x, 1) := by
  refine exists_singularSimplexHomotopy_of_face_homotopies σ H hzero ?_
  intro i j x y t hxy
  exact standardSimplex_face_compare_of_map_eq (fun i z => H i (z, t))
    (fun i a w => hcompat i a w t) i j x y hxy

end SmoothPoincare.MasterTwo
