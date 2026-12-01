import SmoothPoincare.QAF.TelescopeComparisonMap
import SmoothPoincare.QAF.TelescopeSeparation

/-! # Stage embeddings for the mapping telescope

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `71ed31c1`, mathlib `c55e6e786f49`. Actual serving metadata unavailable.
The level and open-strip embeddings concern the quotient used in the cellular
telescope construction of Hatcher, *Algebraic Topology*, §3.F, p. 312.
-/

open Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

universe u

variable {X : Type u} [TopologicalSpace X] (f : C(X, X))

/-- Replace each cylinder top by its representative at the next bottom. -/
private noncomputable def normalize (z : ℕ × X × unitInterval) : ℕ × X × unitInterval := by
  classical
  exact if z.2.2 = 1 then (z.1 + 1, f z.2.1, 0) else z

private noncomputable def normalizedLabel : MappingTelescope f → ℕ × X × unitInterval :=
  Quot.lift (normalize f) (by
    rintro _ _ ⟨n, x⟩
    simp [normalize, show (0 : unitInterval) ≠ 1 from zero_ne_one])

private theorem normalizedLabel_stage {n : ℕ} {x : X} {t : unitInterval} (ht : t < 1) :
    normalizedLabel f (stage f n (x, t)) = (n, x, t) := by
  change normalize f (n, x, t) = _
  simp [normalize, ht.ne]

/-- Below the top endpoint, stage labels, space coordinates and coordinates in the interval
are unique. -/
theorem stage_eq_stage_iff {n m : ℕ} {x y : X} {s t : unitInterval} (hs : s < 1) (ht : t < 1) :
    stage f n (x, s) = stage f m (y, t) ↔ n = m ∧ x = y ∧ s = t := by
  constructor
  · intro h
    have hl := congrArg (normalizedLabel f) h
    rw [normalizedLabel_stage f hs, normalizedLabel_stage f ht] at hl
    simpa only [Prod.mk.injEq] using hl
  · rintro ⟨rfl, rfl, rfl⟩
    rfl

/-- A bottom stage embeds in the compact Hausdorff case. -/
theorem isEmbedding_level [CompactSpace X] [T2Space X] (n : ℕ) :
    IsEmbedding (level f n) := by
  let : T2Space (MappingTelescope f) := t2Space f
  refine ((level f n).continuous.isClosedEmbedding ?_).isEmbedding
  intro x y h
  exact ((stage_eq_stage_iff f zero_lt_one zero_lt_one).mp h).2.1

/-- Include the open strip with interval parameter strictly between the seams. -/
def interiorStage (n : ℕ) : C(X × ↥(Ioo (0 : unitInterval) 1), MappingTelescope f) :=
  (stage f n).comp ⟨fun z => (z.1, z.2),
    continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd)⟩

@[simp] theorem interiorStage_apply (n : ℕ) (z : X × ↥(Ioo (0 : unitInterval) 1)) :
    interiorStage f n z = stage f n (z.1, z.2) := rfl

/-- An interior point has exactly one representative in the entire disjoint union. -/
private theorem eq_of_mk_eq_interiorStage {n : ℕ} {a : ℕ × X × unitInterval}
    {z : X × ↥(Ioo (0 : unitInterval) 1)}
    (h : Quot.mk (TelescopeSeam f) a = interiorStage f n z) :
    a = (n, z.1, (z.2 : unitInterval)) := by
  rcases a with ⟨m, x, t⟩
  change stage f m (x, t) = stage f n (z.1, z.2) at h
  have ht : (t : ℝ) ≤ 1 := t.property.2
  rcases ht.lt_or_eq with ht | ht
  · obtain ⟨rfl, rfl, rfl⟩ := (stage_eq_stage_iff f ht z.2.property.2).mp h
    rfl
  · have ht' : t = 1 := Subtype.ext ht
    rw [ht', stage_seam] at h
    exact (z.2.property.1.ne
      ((stage_eq_stage_iff f zero_lt_one z.2.property.2).mp h).2.2).elim

private theorem isOpenEmbedding_stripLabel (n : ℕ) :
    IsOpenEmbedding (fun z : X × ↥(Ioo (0 : unitInterval) 1) =>
      (n, z.1, (z.2 : unitInterval))) := by
  have hstage : IsOpenEmbedding (Prod.mk n : X × unitInterval → ℕ × X × unitInterval) := by
    refine ⟨isEmbedding_prodMkRight n, ?_⟩
    have hrange : range (Prod.mk n : X × unitInterval → ℕ × X × unitInterval) =
        ({n} : Set ℕ) ×ˢ univ := by
      ext ⟨m, z⟩
      constructor
      · rintro ⟨w, hw⟩
        exact ⟨(congrArg Prod.fst hw).symm, mem_univ _⟩
      · rintro ⟨hm, -⟩
        exact ⟨z, Prod.ext hm.symm rfl⟩
    rw [hrange]
    exact (isOpen_discrete _).prod isOpen_univ
  exact hstage.comp (IsOpenEmbedding.id.prodMap isOpen_Ioo.isOpenEmbedding_subtypeVal)

/-- The strip embeds as an open subset of the actual seam quotient. Every open subset of the
strip has saturated image in the disjoint union. -/
theorem isOpenEmbedding_interiorStage (n : ℕ) : IsOpenEmbedding (interiorStage f n) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨(interiorStage f n).continuous, ?_, ?_⟩
  · intro z w h
    obtain ⟨-, hx, ht⟩ := (stage_eq_stage_iff f z.2.property.2 w.2.property.2).mp h
    exact Prod.ext hx (Subtype.ext ht)
  · intro U hU
    let label : X × ↥(Ioo (0 : unitInterval) 1) → ℕ × X × unitInterval :=
      fun z => (n, z.1, z.2)
    apply (isQuotientMap_quot_mk (r := TelescopeSeam f)).isCoinducing.isOpen_preimage.mp
    have hpreimage : Quot.mk (TelescopeSeam f) ⁻¹' (interiorStage f n '' U) = label '' U := by
      ext a
      constructor
      · rintro ⟨z, hz, h⟩
        exact ⟨z, hz, (eq_of_mk_eq_interiorStage f h.symm).symm⟩
      · rintro ⟨z, hz, rfl⟩
        exact ⟨z, hz, rfl⟩
    exact hpreimage.symm ▸ (isOpenEmbedding_stripLabel n).isOpenMap U hU

theorem isEmbedding_interiorStage (n : ℕ) : IsEmbedding (interiorStage f n) :=
  (isOpenEmbedding_interiorStage f n).isEmbedding

end SmoothPoincare.QAF.MappingTelescope
