import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods

/-! # Extending continuous data from the bottom and faces of the actual simplex cylinder

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
The radial projection in Lee, Lemma 18.8, is expressed in full barycentric weights.
-/

noncomputable section

open Convexity Set
open scoped ContinuousMap

namespace SmoothPoincare.MasterTwo

abbrev ClosedSimplexCylinder (n : ℕ) := StdSimplex ℝ (Fin (n + 1)) × Set.Icc (0 : ℝ) 1

/-- The original simplex at time zero together with every full lateral face. -/
def simplexCylinderBoundary (n : ℕ) : Set (ClosedSimplexCylinder n) :=
  {p | p.2.val = 0 ∨ ∃ i, p.1.weights i = 0}

/-- Retraction from the point above the barycentre at time two. It fixes the given
boundary on the nose, including every intersection of lateral faces and the bottom. -/
theorem exists_simplexCylinder_retraction (n : ℕ) :
    ∃ r : C(ClosedSimplexCylinder n, simplexCylinderBoundary n),
      ∀ p : simplexCylinderBoundary n, r p.val = p := by
  classical
  let m : ℝ := (n : ℝ) + 1
  have hm : 0 < m := by dsimp [m]; positivity
  let low (p : ClosedSimplexCylinder n) : ℝ :=
    Finset.univ.inf' Finset.univ_nonempty (fun i => p.1.weights i)
  let a (p : ClosedSimplexCylinder n) := min (p.2.val / (2*m)) (low p)
  let d (p : ClosedSimplexCylinder n) := 1 - m * a p
  have hlow (p : ClosedSimplexCylinder n) (i : Fin (n+1)) : low p ≤ p.1.weights i :=
    Finset.inf'_le _ (Finset.mem_univ i)
  have ha (p : ClosedSimplexCylinder n) : 0 ≤ a p :=
    le_min (div_nonneg p.2.property.1 (by positivity))
      (Finset.le_inf' _ _ fun i _ => p.1.nonneg i)
  have htime (p : ClosedSimplexCylinder n) : a p * (2*m) ≤ p.2.val :=
    (le_div_iff₀ (by positivity)).mp (min_le_left ..)
  have hd (p : ClosedSimplexCylinder n) : 0 < d p := by
    dsimp [d]; linarith [htime p, p.2.property.2]
  have hweight (p : ClosedSimplexCylinder n) (i : Fin (n+1)) : a p ≤ p.1.weights i :=
    (min_le_right ..).trans (hlow p i)
  let point (p : ClosedSimplexCylinder n) : StdSimplex ℝ (Fin (n+1)) := {
    weights := Finsupp.equivFunOnFinite.symm (fun i => (p.1.weights i - a p) / d p)
    nonneg := fun i => div_nonneg (sub_nonneg.mpr (hweight p i)) (hd p).le
    total := by
      rw [Finsupp.sum_fintype _ _ (by simp)]
      change ∑ i, (p.1.weights i - a p) / d p = 1
      rw [← Finset.sum_div, Finset.sum_sub_distrib]
      have hs : ∑ i, p.1.weights i = 1 := by
        have h := p.1.total
        rw [Finsupp.sum_fintype _ _ (fun _ => rfl)] at h
        exact h
      simp [hs, m, d, div_eq_one_iff_eq (hd p).ne'] }
  let time (p : ClosedSimplexCylinder n) : Icc (0:ℝ) 1 :=
    ⟨(p.2.val - a p*(2*m)) / d p, div_nonneg (sub_nonneg.mpr (htime p)) (hd p).le,
      (div_le_one (hd p)).mpr (by dsimp [d]; nlinarith [p.2.property.2, mul_nonneg hm.le (ha p)])⟩
  have image (p : ClosedSimplexCylinder n) : (point p, time p) ∈ simplexCylinderBoundary n := by
    change (p.2.val - a p * (2*m)) / d p = 0 ∨
      ∃ i, (p.1.weights i - a p) / d p = 0
    rcases le_total (p.2.val/(2*m)) (low p) with h|h
    · left
      simp [a, min_eq_left h, ne_of_gt hm]
    · obtain ⟨i, _, hi⟩ := Finset.exists_mem_eq_inf' (s := Finset.univ)
          Finset.univ_nonempty (fun i => p.1.weights i)
      exact Or.inr ⟨i, by simp [a, min_eq_right h, show low p = _ from hi]⟩
  have hl : Continuous low := Continuous.finset_inf'_apply _
    (fun i _ => (StdSimplex.continuous_weights_apply ℝ i).comp continuous_fst)
  have hac : Continuous a := ((continuous_subtype_val.comp continuous_snd).div_const _).min hl
  have hdc : Continuous d := continuous_const.sub (continuous_const.mul hac)
  have hp : Continuous point := by
    apply (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n+1))).continuous_iff.mpr
    apply continuous_pi
    intro i
    exact (((StdSimplex.continuous_weights_apply ℝ i).comp continuous_fst).sub hac).div hdc
      (fun p => (hd p).ne')
  have ht : Continuous time :=
    (((continuous_subtype_val.comp continuous_snd).sub (hac.mul continuous_const)).div hdc
      (fun p => (hd p).ne')).subtype_mk _
  refine ⟨⟨fun p => ⟨(point p, time p), image p⟩, (hp.prodMk ht).subtype_mk _⟩, ?_⟩
  rintro ⟨p,hp⟩
  have hzero : a p = 0 := by
    refine le_antisymm ?_ (ha p)
    rcases hp with h|⟨i,hi⟩
    · exact (min_le_left ..).trans (by simp [h])
    · exact (hweight p i).trans hi.le
  apply Subtype.ext
  apply Prod.ext
  · ext i
    change (p.1.weights i - a p) / d p = p.1.weights i
    simp [hzero, d]
  · apply Subtype.ext
    change (p.2.val - a p*(2*m)) / d p = p.2.val
    simp [hzero, d]

/-- Any continuous prescription on the bottom and the glued lateral faces extends to
the full prism, preserving the parametrizations for all times and all intersections. -/
theorem exists_continuous_simplexCylinder_extension {M : Type*} [TopologicalSpace M] {n : ℕ}
    (f : C(simplexCylinderBoundary n, M)) :
    ∃ F : C(ClosedSimplexCylinder n, M), ∀ p : simplexCylinderBoundary n, F p.val = f p := by
  obtain ⟨r, hr⟩ := exists_simplexCylinder_retraction n
  exact ⟨f.comp r, fun p => congrArg f (hr p)⟩

/-- The prescribed homotopies need only be continuous on each of the finitely many
closed faces and on the bottom. A single value at each overlap glues the traces. -/
theorem exists_simplexCylinder_extension_of_faces {M : Type*} [TopologicalSpace M] {n : ℕ}
    (f : simplexCylinderBoundary n → M)
    (bottom : ContinuousOn f {p | p.val.2.val = 0})
    (lateral : ∀ i, ContinuousOn f {p | p.val.1.weights i = 0}) :
    ∃ F : C(ClosedSimplexCylinder n, M), ∀ p : simplexCylinderBoundary n, F p.val = f p := by
  let pieces : Option (Fin (n+1)) → Set (simplexCylinderBoundary n)
    | none => {p | p.val.2.val = 0}
    | some i => {p | p.val.1.weights i = 0}
  have cover : (⋃ j, pieces j) = univ := by
    apply eq_univ_iff_forall.mpr
    intro p
    rcases p.property with h | ⟨i,hi⟩
    · exact mem_iUnion.mpr ⟨none, h⟩
    · exact mem_iUnion.mpr ⟨some i, hi⟩
  have closed (j) : IsClosed (pieces j) := by
    cases j with
    | none => exact isClosed_eq (continuous_subtype_val.comp
        (continuous_snd.comp continuous_subtype_val)) continuous_const
    | some i => exact isClosed_eq ((StdSimplex.continuous_weights_apply ℝ i).comp
        (continuous_fst.comp continuous_subtype_val)) continuous_const
  have cont : Continuous f := (locallyFinite_of_finite pieces).continuous cover closed
    (fun | none => bottom | some i => lateral i)
  exact exists_continuous_simplexCylinder_extension ⟨f, cont⟩

end SmoothPoincare.MasterTwo
