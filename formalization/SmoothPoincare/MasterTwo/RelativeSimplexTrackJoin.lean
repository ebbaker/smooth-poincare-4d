import SmoothPoincare.MasterTwo.RelativeTetrahedronSmoothing

/-! # Joining tracks along the actual full singular simplex

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Actual serving model and effort are unavailable.
-/

noncomputable section

open AlgebraicTopology Convexity Set
open scoped ContDiff ContinuousMap Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

/-- The entire boundary in the original full barycentric simplex. -/
def standardSimplexClosedFaces (n : ℕ) : Set (StdSimplex ℝ (Fin (n + 1))) :=
  {x | ∃ i, x.weights i = 0}

/-- The original singular face map. -/
def standardSimplexTrackFace {k : ℕ} (i : Fin (k + 2)) :
    C(StdSimplex ℝ (Fin (k + 1)), StdSimplex ℝ (Fin (k + 2))) :=
  ⟨StdSimplex.map i.succAbove, StdSimplex.continuous_map ℝ i.succAbove⟩

@[simp]
theorem standardSimplexTrackFace_apply {k : ℕ} (i : Fin (k + 2))
    (x : StdSimplex ℝ (Fin (k + 1))) :
    standardSimplexTrackFace i x = StdSimplex.map i.succAbove x := rfl

theorem standardSimplexTrackFace_mem_closedFaces {k : ℕ} (i : Fin (k + 2))
    (x : StdSimplex ℝ (Fin (k + 1))) :
    standardSimplexTrackFace i x ∈ standardSimplexClosedFaces (k + 1) := by
  refine ⟨i, ?_⟩
  change (StdSimplex.map i.succAbove x).weights i = 0
  rw [StdSimplex.weights_map]
  exact Finsupp.mapDomain_of_notMem_range _ _ (fun ⟨j, hj⟩ => i.succAbove_ne j hj)

private theorem reduced_mem_closedSimplexFaces {n : ℕ} {x : StdSimplex ℝ (Fin (n + 1))}
    (hx : x ∈ standardSimplexClosedFaces n) :
    (standardSimplexReducedHomeomorph n x).val ∈ closedSimplexFaces n := by
  let y := standardSimplexReducedHomeomorph n x
  obtain ⟨i, hi⟩ := hx
  refine ⟨y.property, i, ?_⟩
  have heq := congrArg (fun z : StdSimplex ℝ (Fin (n + 1)) => z.weights i)
    ((standardSimplexReducedHomeomorph n).symm_apply_apply x)
  change barycentricWeights y.val i = x.weights i at heq
  exact heq.trans hi

/-- Traverse the first track at twice the speed and hold its endpoint during
the second half. The same time map is used on every face. -/
def simplexTrackFirstHalf (t : unitInterval) : unitInterval :=
  ⟨min (2 * (t : ℝ)) 1,
    le_min (mul_nonneg (by norm_num) t.property.1) (by norm_num), min_le_right _ _⟩

theorem continuous_simplexTrackFirstHalf : Continuous simplexTrackFirstHalf :=
  ((continuous_const.mul continuous_subtype_val).min continuous_const).subtype_mk _

@[simp]
theorem simplexTrackFirstHalf_zero : simplexTrackFirstHalf 0 = 0 := by
  apply Subtype.ext
  norm_num [simplexTrackFirstHalf]

@[simp]
theorem simplexTrackFirstHalf_one : simplexTrackFirstHalf 1 = 1 := by
  apply Subtype.ext
  norm_num [simplexTrackFirstHalf]

/-- At times in the first half, the joined track has parameter `2t`. -/
theorem simplexTrackFirstHalf_of_le (t : unitInterval) (ht : (t : ℝ) ≤ 1 / 2) :
    (simplexTrackFirstHalf t : ℝ) = 2 * (t : ℝ) :=
  min_eq_left (by linarith only [ht])

/-- At times in the second half, the first track stays at its endpoint. -/
theorem simplexTrackFirstHalf_of_ge (t : unitInterval) (ht : 1 / 2 ≤ (t : ℝ)) :
    simplexTrackFirstHalf t = 1 := by
  apply Subtype.ext
  exact min_eq_right (by linarith only [ht])

universe u v w
variable {M : Type u} [TopologicalSpace M]

/-- Concatenation with a homotopy relative to the whole boundary restricts to
the original face tracks run on one shared, first-half time map. The endpoint
of each face track already follows from its equality with `H` on the face. -/
theorem standardSimplexTrack_join_face {k : ℕ}
    {a b c : C(StdSimplex ℝ (Fin (k + 2)), M)}
    (H : a.Homotopy b) (G : b.HomotopyRel c (standardSimplexClosedFaces (k + 1)))
    (L : ∀ _ : Fin (k + 2), StdSimplex ℝ (Fin (k + 1)) × unitInterval → M)
    (hSide : ∀ i x t, H (t, standardSimplexTrackFace i x) = L i (x, t))
    (i : Fin (k + 2)) (x : StdSimplex ℝ (Fin (k + 1))) (t : unitInterval) :
    (H.trans G.toHomotopy) (t, standardSimplexTrackFace i x) = L i (x, simplexTrackFirstHalf t) := by
  rw [ContinuousMap.Homotopy.trans_apply]
  split_ifs with ht
  · have ht' : (⟨2 * (t : ℝ), (unitInterval.mul_pos_mem_iff zero_lt_two).2 ⟨t.property.1, ht⟩⟩ :
        unitInterval) = simplexTrackFirstHalf t :=
      Subtype.ext (simplexTrackFirstHalf_of_le t ht).symm
    rw [ht']
    exact hSide i x _
  · rw [simplexTrackFirstHalf_of_ge t (le_of_not_ge ht)]
    exact (G.eq_fst _ (standardSimplexTrackFace_mem_closedFaces i x)).trans
      ((H.apply_one _).symm.trans (hSide i x 1))

local notation "X" => (TopCat.toSSet.obj (TopCat.of M))

private theorem reducedContinuousSingularMap_eval_full {n : ℕ} (σ : X _⦋n⦌)
    (x : StdSimplex ℝ (Fin (n + 1))) :
    reducedContinuousSingularMap σ (standardSimplexReducedHomeomorph n x) =
      (TopCat.of M).toSSetObjEquiv _ σ x := by
  change (TopCat.of M).toSSetObjEquiv _ σ
    ((standardSimplexReducedHomeomorph n).symm (standardSimplexReducedHomeomorph n x)) = _
  rw [Homeomorph.symm_apply_apply]

/-- Transport the reduced relative homotopy returned by the smoothing theorem
back to the original simplex, preserving its entire full-coordinate boundary. -/
theorem reducedContinuousSingularMap_homotopicRel_full {n : ℕ} {σ τ : X _⦋n⦌}
    (h : (reducedContinuousSingularMap σ).HomotopicRel (reducedContinuousSingularMap τ)
      {x | x.val ∈ closedSimplexFaces n}) :
    ((TopCat.of M).toSSetObjEquiv _ σ).HomotopicRel ((TopCat.of M).toSSetObjEquiv _ τ)
      (standardSimplexClosedFaces n) := by
  obtain ⟨G⟩ := h
  let lift : C(StdSimplex ℝ (Fin (n + 1)), reducedBarycentricSimplex n) :=
    ⟨standardSimplexReducedHomeomorph n, (standardSimplexReducedHomeomorph n).continuous⟩
  have hEq (s : X _⦋n⦌) : (reducedContinuousSingularMap s).comp lift = (TopCat.of M).toSSetObjEquiv _ s :=
    ContinuousMap.ext fun x => reducedContinuousSingularMap_eval_full s x
  let hom := (G.toHomotopy.compContinuousMap lift).cast (hEq σ) (hEq τ)
  refine ⟨⟨hom, fun t x hx => ?_⟩⟩
  change G (t, standardSimplexReducedHomeomorph n x) = (TopCat.of M).toSSetObjEquiv _ σ x
  exact (G.eq_fst t (reduced_mem_closedSimplexFaces hx)).trans (reducedContinuousSingularMap_eval_full σ x)

variable {E : Type v} {H : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [ChartedSpace H M] {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Relative smoothing with actual face equalities and a homotopy on the full
standard simplex. The open smooth retraction and smooth faces are supplied. -/
theorem exists_relative_smooth_singular_simplex_full {k : ℕ} (σ : X _⦋k + 1⦌)
    {U : Set F} (hU : IsOpen U) (e : M → F) (he : ContMDiff I 𝓘(ℝ, F) ∞ e)
    (r : F → M) (hr : ContMDiffOn 𝓘(ℝ, F) I ∞ r U) (heU : range e ⊆ U)
    (hre : Function.LeftInverse r e)
    (faces : ∀ i : Fin (k + 2), (X).δ i σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋k⦌)) :
    ∃ τ : (smoothSingularSubcomplex I M : SSet) _⦋k + 1⦌,
      (∀ i : Fin (k + 2), (X).δ i τ.val = (X).δ i σ) ∧
      ((TopCat.of M).toSSetObjEquiv _ σ).HomotopicRel ((TopCat.of M).toSSetObjEquiv _ τ.val)
        (standardSimplexClosedFaces (k + 1)) := by
  obtain ⟨τ, hτ, hhom⟩ := exists_relative_smooth_singular_simplex σ hU e he r hr heU hre faces
  exact ⟨τ, hτ, reducedContinuousSingularMap_homotopicRel_full hhom⟩

/-- An already smooth singular simplex can be retained without changing any
generator or any point at any time in its track. -/
theorem exists_smoothSimplex_constantTrack {n : ℕ} (σ : X _⦋n⦌)
    (hs : σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n⦌)) :
    ∃ τ : (smoothSingularSubcomplex I M : SSet) _⦋n⦌, τ.val = σ ∧
      ∃ hom : ((TopCat.of M).toSSetObjEquiv _ σ).Homotopy ((TopCat.of M).toSSetObjEquiv _ τ.val),
        ∀ (t : unitInterval) (x : StdSimplex ℝ (Fin (n + 1))),
          hom (t, x) = (TopCat.of M).toSSetObjEquiv _ σ x :=
  ⟨⟨σ, hs⟩, rfl, .refl _, fun _ _ => rfl⟩

end SmoothPoincare.MasterTwo
