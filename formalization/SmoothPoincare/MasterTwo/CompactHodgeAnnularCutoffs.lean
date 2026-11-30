import SmoothPoincare.MasterTwo.WeightedRescaledInteriorEstimate
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! # Nested smooth cutoffs for the fixed rescaled annulus

M2F-01-E03-P2 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
-/

noncomputable section

open Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

private theorem exists_smooth_cutoff_one_near
    {K U : Set PoleModel} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ f : PoleModel → ℝ, ContDiff ℝ ∞ f ∧ HasCompactSupport f ∧
      tsupport f ⊆ U ∧ K ⊆ interior {x | f x = 1} := by
  obtain ⟨L, hL, hKL, hLU⟩ := exists_compact_between hK hU hKU
  obtain ⟨f, hone, hzero, _⟩ := exists_contMDiffMap_one_nhds_of_subset_interior
    (n := (⊤ : ℕ∞)) (𝓘(ℝ, PoleModel)) hK.isClosed hKL
  have hSupport : tsupport (f : PoleModel → ℝ) ⊆ L := by
    apply closure_minimal _ hL.isClosed
    intro x hx
    by_contra hxL
    exact hx (hzero x hxL)
  exact ⟨f, f.contMDiff.contDiff,
    hL.of_isClosed_subset (isClosed_tsupport _) hSupport, hSupport.trans hLU,
    subset_interior_iff_mem_nhdsSet.mpr hone⟩

/-- The cutoff data of `MarkedAnnularEuclideanInputs` on the fixed Euclidean annuli. -/
theorem exists_markedAnnularEuclideanCutoffs :
    ∃ cut : Fin 3 → PoleModel → ℝ,
      (∀ j, ContDiff ℝ ∞ (cut j)) ∧
      (∀ j, HasCompactSupport (cut j)) ∧
      (∀ j, tsupport (cut j) ⊆ rescaledAnnulus) ∧
      (tsupport (cut 1) ⊆ interior {y | cut 0 y = 1} ∧
        tsupport (cut 2) ⊆ interior {y | cut 1 y = 1}) ∧
      (∀ y ∈ rescaledInnerAnnulus, cut 2 y = 1) := by
  have hK : IsCompact rescaledInnerAnnulus := by
    apply (isCompact_closedBall (0 : PoleModel) 2).of_isClosed_subset
    · exact (isClosed_le continuous_const continuous_norm).inter
        (isClosed_le continuous_norm continuous_const)
    · intro x hx
      exact Metric.mem_closedBall.mpr (by simpa using hx.2)
  have hU : IsOpen rescaledAnnulus :=
    (isOpen_lt continuous_const continuous_norm).inter
      (isOpen_lt continuous_norm continuous_const)
  have hKU : rescaledInnerAnnulus ⊆ rescaledAnnulus := by
    intro x hx
    exact ⟨(by norm_num : (1 / 2 : ℝ) < 1).trans_le hx.1,
      hx.2.trans_lt (by norm_num : (2 : ℝ) < 4)⟩
  obtain ⟨f₀, hs₀, hc₀, hU₀, hK₀⟩ := exists_smooth_cutoff_one_near hK hU hKU
  obtain ⟨f₁, hs₁, hc₁, hU₁, hK₁⟩ :=
    exists_smooth_cutoff_one_near hK (hU.inter isOpen_interior)
      (subset_inter hKU hK₀)
  obtain ⟨f₂, hs₂, hc₂, hU₂, hK₂⟩ :=
    exists_smooth_cutoff_one_near hK (hU.inter isOpen_interior)
      (subset_inter hKU hK₁)
  let cut : Fin 3 → PoleModel → ℝ := ![f₀, f₁, f₂]
  refine ⟨cut, ?_, ?_, ?_, ?_, ?_⟩
  · intro j
    fin_cases j
    · exact hs₀
    · exact hs₁
    · exact hs₂
  · intro j
    fin_cases j
    · exact hc₀
    · exact hc₁
    · exact hc₂
  · intro j
    fin_cases j
    · exact hU₀
    · exact hU₁.trans inter_subset_left
    · exact hU₂.trans inter_subset_left
  · exact ⟨hU₁.trans inter_subset_right, hU₂.trans inter_subset_right⟩
  · intro y hy
    have he : y ∈ {x : PoleModel | f₂ x = 1} := interior_subset (hK₂ hy)
    exact he

end SmoothPoincare.MasterTwo
