import SmoothPoincare.MasterTwo.RelativeSimplexTracks
import SmoothPoincare.MasterTwo.RelativeSimplexTrackJoin
import SmoothPoincare.MasterTwo.SingularFaceHomotopyGluing
import SmoothPoincare.MasterTwo.SingularFaceIntersection

/-! # Extending a coherent relative smoothing family one degree

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026,
from input 6945e9e. Actual serving settings are unavailable.
-/

noncomputable section

open AlgebraicTopology Convexity Set
open scoped ContDiff Manifold Simplicial ContinuousMap

namespace SmoothPoincare.MasterTwo

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

local notation "X" => (TopCat.toSSet.obj (TopCat.of M))
local notation "S" => (smoothSingularSubcomplex I M : SSet)

section Extension

variable {U : Set F} (hU : IsOpen U) (e : M → F) (he : ContMDiff I 𝓘(ℝ, F) ∞ e)
  (r : F → M) (hr : ContMDiffOn 𝓘(ℝ, F) I ∞ r U) (heU : range e ⊆ U)
  (hre : Function.LeftInverse r e)

include hU he hr heU hre
private theorem exists_relativeSimplexTrack_of_sides {n : ℕ}
    (lower : RelativeSimplexTracks I M n) (σ : X _⦋n + 1⦌)
    (hoverlap : ∀ (i j : Fin (n + 2)) (x y : StdSimplex ℝ (Fin (n + 1))) (t : unitInterval),
      StdSimplex.map i.succAbove x = StdSimplex.map j.succAbove y →
        lower.track ((X).δ i σ) (x, t) = lower.track ((X).δ j σ) (y, t)) :
    ∃ (τ : S _⦋n + 1⦌) (G : C(ClosedSimplexCylinder (n + 1), M)),
      (∀ x, G (x, 0) = (TopCat.of M).toSSetObjEquiv _ σ x) ∧
      (∀ x, G (x, 1) = (TopCat.of M).toSSetObjEquiv _ τ.val x) ∧
      (∀ (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 1))) (t : unitInterval),
        G (StdSimplex.map i.succAbove x, t) =
          lower.track ((X).δ i σ) (x, simplexTrackFirstHalf t)) ∧
      (σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n + 1⦌) →
        ∀ p, G p = (TopCat.of M).toSSetObjEquiv _ σ p.1) := by
  classical
  by_cases hs : σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n + 1⦌)
  · refine ⟨⟨σ, hs⟩, ((TopCat.of M).toSSetObjEquiv _ σ).comp ⟨Prod.fst, continuous_fst⟩,
      fun _ => rfl, fun _ => rfl, ?_, fun _ _ => rfl⟩
    intro i x t
    have hsi : (X).δ i σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n⦌) :=
      (smoothSingularSubcomplex I M).map (SimplexCategory.δ i).op hs
    exact (TopCat.toSSetObjEquiv_δ_apply σ i x).symm.trans
      (lower.stationary ⟨(X).δ i σ, hsi⟩ (x, simplexTrackFirstHalf t)).symm
  · obtain ⟨ρ, H, hSide, hEnd⟩ := exists_singularSimplexHomotopy_of_face_homotopies σ
      (fun i => lower.track ((X).δ i σ)) (fun i x => lower.start ((X).δ i σ) x) hoverlap
    have hρ (i : Fin (n + 2)) : (X).δ i ρ = (lower.endpoint ((X).δ i σ)).val := by
      apply ((TopCat.of M).toSSetObjEquiv _).injective
      ext x
      exact (hEnd i x).trans (lower.finish ((X).δ i σ) x)
    have hSmooth (i : Fin (n + 2)) :
        (X).δ i ρ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n⦌) := by
      rw [hρ i]
      exact (lower.endpoint ((X).δ i σ)).property
    obtain ⟨τ, _, ⟨G⟩⟩ := exists_relative_smooth_singular_simplex_full ρ hU e he r hr heU hre hSmooth
    let joined := H.trans G.toHomotopy
    refine ⟨τ, joined.toContinuousMap.comp ⟨Prod.swap, continuous_swap⟩,
      fun x => joined.apply_zero x, fun x => joined.apply_one x, ?_, fun h _ => (hs h).elim⟩
    intro i x t
    exact standardSimplexTrack_join_face H G (fun i => lower.track ((X).δ i σ)) hSide i x t

/-- When the lower tracks agree on the geometric double-face overlaps,
extend them by one dimension. The upper tracks spend their first half on
the lateral homotopies and their second half smoothing relative to them. -/
theorem exists_relativeSimplexTracks_next {n : ℕ}
    (lower : RelativeSimplexTracks I M n)
    (hoverlap : ∀ (σ : X _⦋n + 1⦌) (i j : Fin (n + 2))
      (x y : StdSimplex ℝ (Fin (n + 1))) (t : unitInterval),
      StdSimplex.map i.succAbove x = StdSimplex.map j.succAbove y →
        lower.track ((X).δ i σ) (x, t) = lower.track ((X).δ j σ) (y, t)) :
    ∃ higher : RelativeSimplexTracks I M (n + 1),
      higher.RespectsFaces lower simplexTrackFirstHalf := by
  classical
  choose endpoint track start finish side stationary using fun σ =>
    exists_relativeSimplexTrack_of_sides hU e he r hr heU hre lower σ (hoverlap σ)
  exact ⟨⟨endpoint, track, start, finish, fun σ => stationary σ.val σ.property⟩, side⟩

/-- The two lateral faces of the segment have disjoint images. -/
theorem exists_relativeSimplexTracks_one (lower : RelativeSimplexTracks I M 0) :
    ∃ higher : RelativeSimplexTracks I M 1,
      higher.RespectsFaces lower simplexTrackFirstHalf := by
  apply exists_relativeSimplexTracks_next hU e he r hr heU hre lower
  intro σ i j x y t hxy
  have hzero (k : Fin 2) (p : StdSimplex ℝ (Fin 1)) :
      (StdSimplex.map k.succAbove p).weights k = 0 :=
    (congrFun (standardSimplex_face_weights k p) k).trans (Fin.insertNth_apply_same ..)
  have hj := (congrArg (fun z => z.weights j) hxy).trans (hzero j y)
  have hij := standardSimplex_segment_faces_eq i j _ (hzero i x) hj
  subst j
  have hpts : x = y := standardSimplex_face_map_injective i hxy
  subst y
  rfl

/-- Equal lower face tracks and the simplicial identities make the next set of
lateral homotopies agree on every double face. The preceding common time change
can be arbitrary since both restrictions use it at the same time. -/
theorem exists_relativeSimplexTracks_succ {n : ℕ}
    {lower : RelativeSimplexTracks I M n} {middle : RelativeSimplexTracks I M (n + 1)}
    {time : unitInterval → unitInterval} (h : middle.RespectsFaces lower time) :
    ∃ higher : RelativeSimplexTracks I M (n + 2),
      higher.RespectsFaces middle simplexTrackFirstHalf := by
  apply exists_relativeSimplexTracks_next hU e he r hr heU hre middle
  intro σ i j x y t hxy
  let L (i : Fin (n + 3)) (x : StdSimplex ℝ (Fin (n + 2))) := middle.track ((X).δ i σ) (x, t)
  have hL (i : Fin (n + 3)) (a : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 1))) :
      L i (StdSimplex.map a.succAbove x) =
        L (i.succAbove a) (StdSimplex.map (a.predAbove i).succAbove x) := by
    dsimp [L]
    rw [h, h, simplicial_double_face_swap]
  exact standardSimplex_face_compare_of_map_eq L hL i j x y hxy

end Extension

end SmoothPoincare.MasterTwo
