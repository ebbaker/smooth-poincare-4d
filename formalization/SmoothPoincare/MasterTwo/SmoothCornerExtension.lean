import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods

/-! # Relative smooth extension at a coordinate corner

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Bounded implementation for the relative smoothing packet.
Actual serving model and effort unavailable.

The induction implements the coordinate correction in John M. Lee, *Introduction
to Smooth Manifolds*, second edition, Lemma 18.9, pp. 477–478.
<https://julianchaidez.net/materials/reu/lee_smooth_manifolds.pdf#page=495>
-/

noncomputable section

open Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {ι F : Type*} [Fintype ι] [DecidableEq ι] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The projection to the coordinate hyperplane `x i = 0`. -/
def zeroCornerCoordinate (i : ι) (x : ι → ℝ) : ι → ℝ := Function.update x i 0

private theorem contDiff_zeroCornerCoordinate (i : ι) :
    ContDiff ℝ ∞ (zeroCornerCoordinate i) := by
  rw [contDiff_pi]
  intro j
  by_cases hij : j = i
  · subst j
    simpa [zeroCornerCoordinate] using (contDiff_const : ContDiff ℝ ∞ (fun _ : ι → ℝ => (0 : ℝ)))
  · simpa [zeroCornerCoordinate, Function.update_of_ne hij] using
      (contDiff_apply ℝ ℝ j : ContDiff ℝ ∞ (fun x : ι → ℝ => x j))

private theorem mapsTo_zeroCornerCoordinate_ball {c : ι → ℝ} (i : ι) (hc : c i = 0) (r : ℝ) :
    MapsTo (zeroCornerCoordinate i) (Metric.ball c r) (Metric.ball c r) := by
  intro x hx
  refine Metric.mem_ball.mpr (lt_of_le_of_lt ?_ (Metric.mem_ball.mp hx))
  apply (dist_pi_le_iff dist_nonneg).mpr
  intro j
  by_cases hj : j = i
  · subst j
    simp [zeroCornerCoordinate, hc]
  · simpa [zeroCornerCoordinate, Function.update_of_ne hj] using dist_le_pi_dist x c j

/-- Adding a face corrects the previous extension by the difference of the two maps
at the projection onto the new face. Compatibility at projected points preserves
all restrictions already imposed. This gives a vector-valued extension for any
finite family of coordinate faces on domains preserved by the coordinate projections. -/
theorem exists_contDiffOn_eqOn_cornerFaces (s : Finset ι) (D U : Set (ι → ℝ))
    (f : ι → (ι → ℝ) → F)
    (hU : ∀ i ∈ s, MapsTo (zeroCornerCoordinate i) U U)
    (hD : ∀ i ∈ s, MapsTo (zeroCornerCoordinate i) D D)
    (hf : ∀ i ∈ s, ContDiffOn ℝ ∞ (f i) U)
    (hcompat : ∀ i ∈ s, ∀ j ∈ s, EqOn (f i) (f j) ((U ∩ D) ∩ {x | x i = 0 ∧ x j = 0})) :
    ∃ g : (ι → ℝ) → F, ContDiffOn ℝ ∞ g U ∧
      ∀ i ∈ s, EqOn g (f i) ((U ∩ D) ∩ {x | x i = 0}) := by
  induction s using Finset.induction_on with
  | empty => exact ⟨fun _ => 0, contDiffOn_const, by simp⟩
  | @insert i s hi ih =>
    have hi' : i ∈ insert i s := Finset.mem_insert_self i s
    have hsub : s ⊆ insert i s := Finset.subset_insert i s
    obtain ⟨g, hg, hagree⟩ := ih (fun j hj => hU j (hsub hj)) (fun j hj => hD j (hsub hj))
      (fun j hj => hf j (hsub hj)) (fun j hj k hk => hcompat j (hsub hj) k (hsub hk))
    let p := zeroCornerCoordinate i
    have hp : ContDiffOn ℝ ∞ p U := (contDiff_zeroCornerCoordinate i).contDiffOn
    refine ⟨fun x => g x - g (p x) + f i (p x),
      (hg.sub (hg.comp hp (hU i hi'))).add ((hf i hi').comp hp (hU i hi')), ?_⟩
    intro j hj x hx
    change g x - g (p x) + f i (p x) = f j x
    rcases Finset.mem_insert.mp hj with rfl | hj
    · have hpx : p x = x := Function.update_eq_self_iff.mpr hx.2.symm
      simp [hpx]
    · have hpx : p x ∈ U ∩ D := ⟨hU i hi' hx.1.1, hD i hi' hx.1.2⟩
      have hji : j ≠ i := fun h => hi (h ▸ hj)
      have hpj : p x j = 0 := by simpa [p, zeroCornerCoordinate, Function.update_of_ne hji] using hx.2
      have hpi : p x i = 0 := by simp [p, zeroCornerCoordinate]
      rw [hagree j hj hx, hagree j hj ⟨hpx, hpj⟩, hcompat i hi' j (hsub hj) ⟨hpx, hpi, hpj⟩,
        sub_add_cancel]

/-- Coordinate projection preserves the closed reduced simplex. -/
theorem mapsTo_zeroCornerCoordinate_reducedBarycentricSimplex {n : ℕ} (i : Fin n) :
    MapsTo (zeroCornerCoordinate i) (reducedBarycentricSimplex n) (reducedBarycentricSimplex n) := by
  intro x hx
  refine ⟨?_, ?_⟩
  · intro j
    by_cases hji : j = i
    · subst j
      simp [zeroCornerCoordinate]
    · simpa [zeroCornerCoordinate, Function.update_of_ne hji] using hx.1 j
  · refine le_trans (Finset.sum_le_sum fun j _ => ?_) hx.2
    by_cases hji : j = i
    · subst j
      simpa [zeroCornerCoordinate] using hx.1 i
    · simp [zeroCornerCoordinate, Function.update_of_ne hji]

/-- Near a point where the selected coordinate faces of the reduced simplex meet,
smooth vector-valued face extensions agreeing on their overlaps have a common
smooth extension. Each prescribed map may have its own open domain. -/
theorem exists_contDiffOn_eqOn_reducedSimplexCornerFaces {n : ℕ} (c : Fin n → ℝ)
    (s : Finset (Fin n)) (U : Fin n → Set (Fin n → ℝ)) (f : Fin n → (Fin n → ℝ) → F)
    (hc : ∀ i ∈ s, c i = 0) (hU : ∀ i ∈ s, IsOpen (U i)) (hcU : ∀ i ∈ s, c ∈ U i)
    (hf : ∀ i ∈ s, ContDiffOn ℝ ∞ (f i) (U i))
    (hcompat : ∀ i ∈ s, ∀ j ∈ s,
      EqOn (f i) (f j) (((U i ∩ U j) ∩ reducedBarycentricSimplex n) ∩ {x | x i = 0 ∧ x j = 0})) :
    ∃ (r : ℝ) (g : (Fin n → ℝ) → F), 0 < r ∧ ContDiffOn ℝ ∞ g (Metric.ball c r) ∧
      (∀ i ∈ s, Metric.ball c r ⊆ U i) ∧
      ∀ i ∈ s, EqOn g (f i) ((Metric.ball c r ∩ reducedBarycentricSimplex n) ∩ {x | x i = 0}) := by
  have hW : (⋂ i ∈ s, U i) ∈ 𝓝 c := (biInter_finset_mem s).2 fun i hi => (hU i hi).mem_nhds (hcU i hi)
  obtain ⟨r, hr, hrW⟩ := Metric.mem_nhds_iff.mp hW
  have hrU (i : Fin n) (hi : i ∈ s) : Metric.ball c r ⊆ U i := by
    intro x hx
    exact mem_iInter.mp (mem_iInter.mp (hrW hx) i) hi
  obtain ⟨g, hg, hgeq⟩ := exists_contDiffOn_eqOn_cornerFaces s (reducedBarycentricSimplex n)
    (Metric.ball c r) f (fun i hi => mapsTo_zeroCornerCoordinate_ball i (hc i hi) r)
    (fun i _ => mapsTo_zeroCornerCoordinate_reducedBarycentricSimplex i)
    (fun i hi => (hf i hi).mono (hrU i hi)) (fun i hi j hj x hx =>
      hcompat i hi j hj ⟨⟨⟨hrU i hi hx.1.1, hrU j hj hx.1.1⟩, hx.1.2⟩, hx.2⟩)
  exact ⟨r, g, hr, hg, hrU, hgeq⟩

/-- The affine coordinate change swapping the slack vertex zero with vertex `r`.
The reduced coordinates are the reordered barycentric coordinates with zero omitted. -/
def reducedSimplexVertexSwap {n : ℕ} (r : Fin (n + 1)) (x : Fin n → ℝ) (i : Fin n) : ℝ :=
  barycentricWeights x (Equiv.swap 0 r i.succ)

private theorem sum_barycentricWeights {n : ℕ} (x : Fin n → ℝ) :
    ∑ i : Fin (n + 1), barycentricWeights x i = 1 := by
  rw [Fin.sum_univ_succ]
  simp [barycentricWeights]

/-- At least one barycentric coordinate can serve as slack. -/
theorem exists_pos_barycentricWeight {n : ℕ} (x : Fin n → ℝ) :
    ∃ i, 0 < barycentricWeights x i := by
  by_contra! h
  have hsum := Finset.sum_nonpos (fun i (_ : i ∈ (Finset.univ : Finset (Fin (n + 1)))) => h i)
  rw [sum_barycentricWeights x] at hsum
  norm_num at hsum

/-- The coordinate change swaps the full barycentric weights, including the slack weight. -/
theorem barycentricWeights_reducedSimplexVertexSwap {n : ℕ} (r : Fin (n + 1)) (x : Fin n → ℝ) :
    barycentricWeights (reducedSimplexVertexSwap r x) = barycentricWeights x ∘ Equiv.swap 0 r := by
  funext i
  refine Fin.cases ?_ (fun _ => rfl) i
  have hsum : ∑ j : Fin (n + 1), barycentricWeights x (Equiv.swap 0 r j) = 1 := by
    rw [Equiv.sum_comp]
    exact sum_barycentricWeights x
  rw [Fin.sum_univ_succ] at hsum
  change 1 - ∑ j : Fin n, barycentricWeights x (Equiv.swap 0 r j.succ) =
    barycentricWeights x (Equiv.swap 0 r 0)
  linarith

theorem reducedSimplexVertexSwap_involutive {n : ℕ} (r : Fin (n + 1)) :
    Function.Involutive (reducedSimplexVertexSwap r) := by
  intro x
  funext j
  change barycentricWeights (reducedSimplexVertexSwap r x) (Equiv.swap 0 r j.succ) = x j
  rw [barycentricWeights_reducedSimplexVertexSwap, Function.comp_apply, Equiv.swap_apply_self]
  rfl

private theorem mem_reducedBarycentricSimplex_iff_weights_nonneg {n : ℕ} (x : Fin n → ℝ) :
    x ∈ reducedBarycentricSimplex n ↔ ∀ i, 0 ≤ barycentricWeights x i := by
  constructor
  · intro hx i
    refine Fin.cases ?_ (fun j => hx.1 j) i
    exact sub_nonneg.mpr hx.2
  · intro h
    exact ⟨fun i => h i.succ, sub_nonneg.mp (h 0)⟩

theorem mapsTo_reducedSimplexVertexSwap {n : ℕ} (r : Fin (n + 1)) :
    MapsTo (reducedSimplexVertexSwap r) (reducedBarycentricSimplex n) (reducedBarycentricSimplex n) := by
  intro x hx
  apply (mem_reducedBarycentricSimplex_iff_weights_nonneg _).mpr
  rw [barycentricWeights_reducedSimplexVertexSwap]
  exact fun j => (mem_reducedBarycentricSimplex_iff_weights_nonneg x).mp hx (Equiv.swap 0 r j)

theorem contDiff_reducedSimplexVertexSwap {n : ℕ} (r : Fin (n + 1)) :
    ContDiff ℝ ∞ (reducedSimplexVertexSwap r) := by
  have h := contMDiff_iff_contDiff.mp (contMDiff_barycentricWeights n)
  exact contDiff_pi.mpr fun j => (contDiff_pi.mp h) (Equiv.swap 0 r j.succ)

/-- A positive barycentric weight can serve as slack. After moving it to vertex zero,
every selected incident face is a coordinate hyperplane, including the original
slanted face if it is selected. The returned extension uses the original coordinates. -/
theorem exists_contDiffOn_eqOn_reducedSimplexFaces {n : ℕ} (c : Fin n → ℝ)
    (r : Fin (n + 1)) (s : Finset (Fin (n + 1)))
    (U : Fin (n + 1) → Set (Fin n → ℝ)) (f : Fin (n + 1) → (Fin n → ℝ) → F)
    (hr : 0 < barycentricWeights c r) (hc : ∀ i ∈ s, barycentricWeights c i = 0)
    (hU : ∀ i ∈ s, IsOpen (U i)) (hcU : ∀ i ∈ s, c ∈ U i)
    (hf : ∀ i ∈ s, ContDiffOn ℝ ∞ (f i) (U i))
    (hcompat : ∀ i ∈ s, ∀ j ∈ s,
      EqOn (f i) (f j) (((U i ∩ U j) ∩ reducedBarycentricSimplex n) ∩
        {x | barycentricWeights x i = 0 ∧ barycentricWeights x j = 0})) :
    ∃ (W : Set (Fin n → ℝ)) (g : (Fin n → ℝ) → F), IsOpen W ∧ c ∈ W ∧ ContDiffOn ℝ ∞ g W ∧
      (∀ i ∈ s, W ⊆ U i) ∧
      ∀ i ∈ s, EqOn g (f i) ((W ∩ reducedBarycentricSimplex n) ∩ {x | barycentricWeights x i = 0}) := by
  let A := reducedSimplexVertexSwap r
  let idx (j : Fin n) := Equiv.swap 0 r j.succ
  let t := Finset.univ.filter (fun j => idx j ∈ s)
  let U' (j : Fin n) := A ⁻¹' U (idx j)
  let f' (j : Fin n) := f (idx j) ∘ A
  have hA : ContDiff ℝ ∞ A := contDiff_reducedSimplexVertexSwap r
  have hAA : Function.Involutive A := reducedSimplexVertexSwap_involutive r
  have hAD := mapsTo_reducedSimplexVertexSwap r
  have hidx (j : Fin n) (hj : j ∈ t) : idx j ∈ s := (Finset.mem_filter.mp hj).2
  have hsurj (i : Fin (n + 1)) (hi : i ∈ s) : ∃ j ∈ t, idx j = i := by
    have hne : Equiv.swap 0 r i ≠ 0 := by
      intro hzero
      have hir : i = r := calc
        i = Equiv.swap 0 r (Equiv.swap 0 r i) := (Equiv.swap_apply_self 0 r i).symm
        _ = r := by rw [hzero, Equiv.swap_apply_left]
      exact hr.ne' (hir ▸ hc i hi)
    obtain ⟨j, hj⟩ := Fin.exists_succ_eq.mpr hne
    have hji : idx j = i := by
      change Equiv.swap 0 r j.succ = i
      rw [hj, Equiv.swap_apply_self]
    exact ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hji ▸ hi⟩, hji⟩
  have hcoord (x : Fin n → ℝ) (j : Fin n) : A x j = barycentricWeights x (idx j) := rfl
  have hweights (x : Fin n → ℝ) (j : Fin n) : barycentricWeights (A x) (idx j) = x j :=
    (hcoord (A x) j).symm.trans (congrFun (hAA x) j)
  have hcompat' (i : Fin n) (hi : i ∈ t) (j : Fin n) (hj : j ∈ t) :
      EqOn (f' i) (f' j) (((U' i ∩ U' j) ∩ reducedBarycentricSimplex n) ∩
        {x | x i = 0 ∧ x j = 0}) := by
    intro x hx
    exact hcompat _ (hidx i hi) _ (hidx j hj)
      ⟨⟨hx.1.1, hAD hx.1.2⟩, (hweights x i).trans hx.2.1, (hweights x j).trans hx.2.2⟩
  obtain ⟨ε, q, hε, hq, hεU, heq⟩ := exists_contDiffOn_eqOn_reducedSimplexCornerFaces
    (A c) t U' f' (fun j hj => (hcoord c j).trans (hc _ (hidx j hj)))
    (fun j hj => (hU _ (hidx j hj)).preimage hA.continuous)
    (fun j hj => show A (A c) ∈ U (idx j) by rw [hAA c]; exact hcU _ (hidx j hj))
    (fun j hj => (hf _ (hidx j hj)).comp hA.contDiffOn (fun _ hx => hx)) hcompat'
  let W := A ⁻¹' Metric.ball (A c) ε
  refine ⟨W, q ∘ A, Metric.isOpen_ball.preimage hA.continuous, Metric.mem_ball_self hε,
    hq.comp hA.contDiffOn (fun _ hx => hx), ?_, ?_⟩
  · intro i hi x hx
    obtain ⟨j, hj, rfl⟩ := hsurj i hi
    have hmem : A (A x) ∈ U (idx j) := hεU j hj hx
    rwa [hAA x] at hmem
  · intro i hi x hx
    obtain ⟨j, hj, rfl⟩ := hsurj i hi
    have H := heq j hj (x := A x) ⟨⟨hx.1.1, hAD hx.1.2⟩, (hcoord x j).trans hx.2⟩
    change q (A x) = f (idx j) (A (A x)) at H
    simpa only [Function.comp_apply, hAA x] using H

end SmoothPoincare.MasterTwo
