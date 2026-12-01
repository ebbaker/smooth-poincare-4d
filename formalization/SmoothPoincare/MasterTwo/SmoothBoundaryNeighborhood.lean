import Mathlib.Geometry.Manifold.PartitionOfUnity
import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods

/-! # Gluing smooth vector-valued extensions along a closed subset

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and the reduced simplex definitions of the compact period comparison.
Actual serving model and effort unavailable.
-/

open Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Local smooth vector-valued extensions of the same values on a closed subset of a
finite-dimensional real normed space give a global smooth extension of those values. -/
theorem exists_smoothVectorExtension_of_local {K : Set E} (hK : IsClosed K) {f : E → F}
    (hlocal : ∀ x ∈ K, ∃ U ∈ 𝓝 x, ∃ g : E → F,
      ContDiffOn ℝ ∞ g U ∧ EqOn g f (U ∩ K)) :
    ∃ g : E → F, ContDiff ℝ ∞ g ∧ EqOn g f K := by
  let C (x : E) : Set F := {v | x ∈ K → v = f x}
  have hC (x : E) : Convex ℝ (C x) := by
    rw [convex_iff_add_mem]
    intro u hu v hv a b _ _ hab hx
    rw [hu hx, hv hx, ← add_smul, hab, one_smul]
  have hloc (x : E) : ∃ U ∈ 𝓝 x, ∃ g : E → F,
      ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g U ∧ ∀ y ∈ U, g y ∈ C y := by
    by_cases hx : x ∈ K
    · obtain ⟨U, hU, g, hg, heq⟩ := hlocal x hx
      exact ⟨U, hU, g, contMDiffOn_iff_contDiffOn.mpr hg, fun y hy hyK => heq ⟨hy, hyK⟩⟩
    · refine ⟨Kᶜ, hK.isOpen_compl.mem_nhds hx, fun _ => 0, contMDiffOn_const, ?_⟩
      exact fun _ hy hyK => (hy hyK).elim
  obtain ⟨g, hg⟩ := exists_contMDiffMap_forall_mem_convex_of_local 𝓘(ℝ, E) hC hloc
  exact ⟨g, contMDiff_iff_contDiff.mp g.contMDiff, fun x hx => hg x hx⟩

/-- For a reduced simplex, locally smoothly extendible boundary data in a vector space
have a smooth extension to the entire reduced-coordinate space. -/
theorem exists_smoothReducedSimplexBoundaryExtension_of_local {n : ℕ} {f : (Fin n → ℝ) → F}
    (hlocal : ∀ x ∈ frontier (reducedBarycentricSimplex n), ∃ U ∈ 𝓝 x, ∃ g : (Fin n → ℝ) → F,
      ContDiffOn ℝ ∞ g U ∧ EqOn g f (U ∩ frontier (reducedBarycentricSimplex n))) :
    ∃ g : (Fin n → ℝ) → F, ContDiff ℝ ∞ g ∧ EqOn g f (frontier (reducedBarycentricSimplex n)) :=
  exists_smoothVectorExtension_of_local isClosed_frontier hlocal

end SmoothPoincare.MasterTwo
