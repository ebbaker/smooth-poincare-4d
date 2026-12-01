import SmoothPoincare.MasterTwo.FiniteFaceReplacement
import SmoothPoincare.MasterTwo.RelativeSimplexCylinder

/-! # Compatible smoothing tracks on the continuous singular simplices

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Bounded implementation for the relative smoothing packet.
Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology Convexity
open scoped ContDiff ContinuousMap Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

local notation "X" => (TopCat.toSSet.obj (TopCat.of M))
local notation "S" => (smoothSingularSubcomplex I M : SSet)

/-- A continuous track for every singular simplex in one degree, ending at a
smoothly extendible simplex and constant for every already smooth simplex. -/
structure RelativeSimplexTracks (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] (n : ℕ) where
  endpoint : (TopCat.toSSet.obj (TopCat.of M)) _⦋n⦌ → (smoothSingularSubcomplex I M : SSet) _⦋n⦌
  track (σ : (TopCat.toSSet.obj (TopCat.of M)) _⦋n⦌) : C(ClosedSimplexCylinder n, M)
  start (σ : (TopCat.toSSet.obj (TopCat.of M)) _⦋n⦌) (x : StdSimplex ℝ (Fin (n + 1))) :
    track σ (x, 0) = (TopCat.of M).toSSetObjEquiv _ σ x
  finish (σ : (TopCat.toSSet.obj (TopCat.of M)) _⦋n⦌) (x : StdSimplex ℝ (Fin (n + 1))) :
    track σ (x, 1) = (TopCat.of M).toSSetObjEquiv _ (endpoint σ).val x
  stationary (σ : (smoothSingularSubcomplex I M : SSet) _⦋n⦌) (p : ClosedSimplexCylinder n) :
    track σ.val p = (TopCat.of M).toSSetObjEquiv _ σ.val p.1

namespace RelativeSimplexTracks

/-- A track restricts to the predecessor track on every parametrized face, with
one common time change for all simplices and faces in the degree. -/
def RespectsFaces {n : ℕ} (higher : RelativeSimplexTracks I M (n + 1))
    (lower : RelativeSimplexTracks I M n) (time : unitInterval → unitInterval) : Prop :=
  ∀ (σ : X _⦋n + 1⦌) (i : Fin (n + 2)) (x : StdSimplex ℝ (Fin (n + 1))) (t : unitInterval),
    higher.track σ (StdSimplex.map i.succAbove x, t) = lower.track ((X).δ i σ) (x, time t)

/-- The endpoint of a stationary track is the original smooth simplex. -/
theorem endpoint_of_smooth {n : ℕ} (T : RelativeSimplexTracks I M n) (σ : S _⦋n⦌) :
    T.endpoint σ.val = σ := by
  apply Subtype.ext
  apply ((TopCat.of M).toSSetObjEquiv _).injective
  ext x
  exact (T.finish σ.val x).symm.trans (T.stationary σ (x, 1))

/-- Equal original face maps have equal continuous tracks throughout the entire
time interval, with the actual ordering of the face vertices. -/
theorem RespectsFaces.eq_face_track {n : ℕ} {higher : RelativeSimplexTracks I M (n + 1)}
    {lower : RelativeSimplexTracks I M n} {time : unitInterval → unitInterval}
    (h : higher.RespectsFaces lower time) {σ τ : X _⦋n + 1⦌} {i j : Fin (n + 2)}
    (hface : (X).δ i σ = (X).δ j τ) (x : StdSimplex ℝ (Fin (n + 1))) (t : unitInterval) :
    higher.track σ (StdSimplex.map i.succAbove x, t) =
      higher.track τ (StdSimplex.map j.succAbove x, t) := by
  rw [h σ i x t, h τ j x t, hface]

/-- A smooth original face stays fixed for the entire track, even when its
containing simplex was initially nonsmooth. -/
theorem RespectsFaces.stationary_face {n : ℕ} {higher : RelativeSimplexTracks I M (n + 1)}
    {lower : RelativeSimplexTracks I M n} {time : unitInterval → unitInterval}
    (h : higher.RespectsFaces lower time) (σ : X _⦋n + 1⦌) (i : Fin (n + 2))
    (hs : (X).δ i σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n⦌))
    (x : StdSimplex ℝ (Fin (n + 1))) (t : unitInterval) :
    higher.track σ (StdSimplex.map i.succAbove x, t) =
      (TopCat.of M).toSSetObjEquiv _ ((X).δ i σ) x :=
  (h σ i x t).trans (lower.stationary ⟨(X).δ i σ, hs⟩ (x, time t))

/-- When the common time change fixes one, the smooth endpoint of every face
matches the corresponding face of the smooth endpoint. -/
theorem RespectsFaces.endpoint_face {n : ℕ} {higher : RelativeSimplexTracks I M (n + 1)}
    {lower : RelativeSimplexTracks I M n} {time : unitInterval → unitInterval}
    (h : higher.RespectsFaces lower time) (htime : time 1 = 1)
    (σ : X _⦋n + 1⦌) (i : Fin (n + 2)) :
    (S).δ i (higher.endpoint σ) = lower.endpoint ((X).δ i σ) := by
  apply Subtype.ext
  apply ((TopCat.of M).toSSetObjEquiv _).injective
  ext x
  change (TopCat.of M).toSSetObjEquiv _ ((X).δ i (higher.endpoint σ).val) x = _
  rw [TopCat.toSSetObjEquiv_δ_apply, ← higher.finish σ, h σ i x 1, htime, lower.finish]

/-- Every prescribed finite boundary obtains face-compatible replacements by
taking the endpoints of the tetrahedron tracks. -/
def RespectsFaces.finiteSmoothTetrahedra {higher : RelativeSimplexTracks I M 3}
    {lower : RelativeSimplexTracks I M 2} {time : unitInterval → unitInterval}
    (h : higher.RespectsFaces lower time) (htime : time 1 = 1)
    (T : Finset (X _⦋3⦌)) (B : Finset (S _⦋2⦌)) : FiniteSmoothTetrahedra I M T B where
  tetra σ := higher.endpoint σ.val
  commonFace σ τ i j hij := by
    rw [h.endpoint_face htime, h.endpoint_face htime, hij]
  boundaryFace σ i b hb := by
    rw [h.endpoint_face htime, hb, lower.endpoint_of_smooth]

end RelativeSimplexTracks

/-- A continuous singular point always extends as a constant smooth map. -/
theorem continuousSingularZero_smooth (σ : X _⦋0⦌) :
    σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋0⦌) := by
  let p : StdSimplex ℝ (Fin 1) := StdSimplex.single 0
  let y := (TopCat.of M).toSSetObjEquiv _ σ p
  have hp (x : StdSimplex ℝ (Fin 1)) : x = p := by
    apply StdSimplex.ext
    apply Finsupp.ext
    intro j
    have hj : j = 0 := Subsingleton.elim j 0
    subst j
    simp [p]
  exact ⟨Set.univ, fun _ => y, isOpen_univ, fun _ => Set.mem_univ _,
    contMDiff_const.contMDiffOn, fun x => congrArg ((TopCat.of M).toSSetObjEquiv _ σ) (hp x).symm⟩

/-- In degree zero the track family is constant at each original singular point. -/
def RelativeSimplexTracks.zero : RelativeSimplexTracks I M 0 where
  endpoint σ := ⟨σ, continuousSingularZero_smooth σ⟩
  track σ := ((TopCat.of M).toSSetObjEquiv _ σ).comp
    ⟨Prod.fst, continuous_fst⟩
  start _ _ := rfl
  finish _ _ := rfl
  stationary _ _ := rfl

end SmoothPoincare.MasterTwo
