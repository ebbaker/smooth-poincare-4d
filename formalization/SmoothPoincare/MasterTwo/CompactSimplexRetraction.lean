import DifferentialGeometry.Geometry.Metric.NeighborhoodRetraction
import SmoothPoincare.MasterTwo.RelativeTetrahedronSmoothing

/-! # Open smooth retractions for the compact carrier of the degree-two comparison

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
The compact embedding and its smooth neighborhood retraction use the existing pins.
-/

open Set
open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ E H) [I.Boundaryless] [IsManifold I ∞ M]
  [CompactSpace M] [T2Space M] [Nonempty M]

/-- A compact boundaryless smooth carrier has the open smooth retraction required
by the relative simplex construction, in some finite-dimensional Euclidean space. -/
theorem exists_compact_smooth_simplex_retraction :
    ∃ (N : ℕ) (e : M → EuclideanSpace ℝ (Fin N)) (U : Set (EuclideanSpace ℝ (Fin N)))
      (r : EuclideanSpace ℝ (Fin N) → M),
      ContMDiff I 𝓘(ℝ, EuclideanSpace ℝ (Fin N)) ∞ e ∧ IsOpen U ∧ range e ⊆ U ∧
      ContMDiffOn 𝓘(ℝ, EuclideanSpace ℝ (Fin N)) I ∞ r U ∧ Function.LeftInverse r e := by
  obtain ⟨N,e,he,hemb,hi⟩ := exists_embedding_euclidean_of_compact (I := I) (M := M)
  obtain ⟨r,U,hU,hrange,hr,hleft⟩ :=
    DifferentialGeometry.Geometry.exists_smooth_neighborhood_retraction he hemb.isEmbedding hi
  exact ⟨N,e,U,r,he,hU,hrange,hr,hleft⟩

end SmoothPoincare.MasterTwo
