import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Normed.Affine.AddTorsor
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.UrysohnsLemma

/-! # A boundary collar for relative smooth approximation

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Bounded implementation for the relative smoothing packet.
Actual serving model and effort unavailable.
-/

noncomputable section

open Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Two continuous maps agreeing on a closed set can be joined by a cutoff that
uses the second map on a neighborhood of that set and stays uniformly close to
the first map. -/
theorem exists_continuous_eqOn_nhds_of_dist_eqOn {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {B : Set X} (hB : IsClosed B) {f g : X → V} (hf : Continuous f) (hg : Continuous g)
    (hfg : EqOn g f B) {ε : ℝ} (hε : 0 < ε) :
    ∃ (W : Set X) (f₁ : X → V), IsOpen W ∧ B ⊆ W ∧ Continuous f₁ ∧
      EqOn f₁ g W ∧ ∀ x, dist (f₁ x) (f x) < ε := by
  let A := {x | dist (g x) (f x) < ε}
  have hA : IsOpen A := isOpen_lt (hg.dist hf) continuous_const
  have hBA : B ⊆ A := fun x hx => by
    change dist (g x) (f x) < ε
    rwa [hfg hx, dist_self]
  obtain ⟨W, hW, hBW, hWA⟩ := normal_exists_closure_subset hB hA hBA
  obtain ⟨χ, hχzero, hχone, hχ⟩ := exists_continuous_zero_one_of_isClosed hA.isClosed_compl
    isClosed_closure (disjoint_left.mpr fun _ hx hy => hx (hWA hy))
  let f₁ (x : X) := AffineMap.lineMap (f x) (g x) (χ x)
  have hχcont : Continuous (χ : X → ℝ) := χ.continuous
  have hf₁ : Continuous f₁ := by
    dsimp [f₁, AffineMap.lineMap_apply]
    fun_prop
  refine ⟨W, f₁, hW, hBW, hf₁, ?_, ?_⟩
  · intro x hx
    have hχx : χ x = 1 := hχone (subset_closure hx)
    simp [f₁, hχx]
  · intro x
    by_cases hx : x ∈ A
    · have hχx := hχ x
      calc
        dist (f₁ x) (f x) = χ x * dist (f x) (g x) := by
          change dist (AffineMap.lineMap (f x) (g x) (χ x)) (f x) = _
          rw [dist_lineMap_left, Real.norm_of_nonneg hχx.1]
        _ ≤ dist (f x) (g x) := mul_le_of_le_one_left dist_nonneg hχx.2
        _ < ε := by
          change dist (g x) (f x) < ε at hx
          simpa only [dist_comm (f x) (g x)] using hx
    · have hχx : χ x = 0 := hχzero hx
      simpa [f₁, hχx] using hε

/-- A continuous lift with a smooth boundary trace has a replacement that is
smooth near the boundary. The straight-line homotopy on the compact set stays
in the given open tube and fixes the prescribed boundary values. -/
theorem exists_continuous_smoothNear_boundary_in_tube {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] {K B : Set E} {U : Set V}
    (hK : IsCompact K) (hB : IsClosed B) (hU : IsOpen U) {f g : E → V}
    (hf : Continuous f) (hg : ContDiff ℝ ∞ g) (hfg : EqOn g f B) (hfU : MapsTo f K U) :
    ∃ (W : Set E) (f₁ : E → V), IsOpen W ∧ B ⊆ W ∧ Continuous f₁ ∧ ContDiffOn ℝ ∞ f₁ W ∧
      EqOn f₁ g W ∧ EqOn f₁ f B ∧ MapsTo f₁ K U ∧
      (∀ x ∈ K, ∀ t ∈ Icc (0 : ℝ) 1, AffineMap.lineMap (f x) (f₁ x) t ∈ U) ∧
      ∀ x ∈ B, ∀ t : ℝ, AffineMap.lineMap (f x) (f₁ x) t = f x := by
  obtain ⟨ε, hε, hclear⟩ := (hK.image hf).exists_thickening_subset_open hU hfU.image_subset
  obtain ⟨W, f₁, hW, hBW, hf₁, heq, hclose⟩ :=
    exists_continuous_eqOn_nhds_of_dist_eqOn hB hf hg.continuous hfg hε
  have hfixed : EqOn f₁ f B := (heq.mono hBW).trans hfg
  have hline (x : E) (hx : x ∈ K) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      AffineMap.lineMap (f x) (f₁ x) t ∈ U := by
    apply hclear
    refine Metric.mem_thickening_iff.mpr ⟨f x, ⟨x, hx, rfl⟩, ?_⟩
    rw [dist_lineMap_left, Real.norm_of_nonneg ht.1, dist_comm (f x) (f₁ x)]
    exact (mul_le_of_le_one_left dist_nonneg ht.2).trans_lt (hclose x)
  refine ⟨W, f₁, hW, hBW, hf₁, hg.contDiffOn.congr heq, heq, hfixed, ?_, hline, ?_⟩
  · intro x hx
    simpa using hline x hx 1 (by simp)
  · intro x hx t
    rw [hfixed hx, AffineMap.lineMap_same_apply]

end SmoothPoincare.MasterTwo
