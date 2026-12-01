import SmoothPoincare.QAF.MappingTelescope
import Mathlib.Topology.UrysohnsLemma

/-! # Hausdorff separation for the mapping telescope

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input checkout `e4ed8396` and its locked library versions. Configured GPT-6.2
Sol / ultra. Independent serving metadata unavailable.
The proof uses the actual quotient of consecutive cylinders.
-/

open Set
open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

universe u

variable {X : Type u} [TopologicalSpace X] (f : C(X, X))

private def height : C(MappingTelescope f, ℝ) :=
  lift f (fun n => ⟨fun z => (n : ℝ) + (z.2 : ℝ),
    continuous_const.add (continuous_subtype_val.comp continuous_snd)⟩) (by
      intro n x
      simp [Nat.cast_add])

/-- The original value at a bottom and the value after applying the attaching map at a top. -/
private def interpolateLabels (g : C(X, ℝ)) : C(MappingTelescope f, ℝ) :=
  lift f (fun _ => ⟨fun z =>
    (1 - (z.2 : ℝ)) * g z.1 + (z.2 : ℝ) * g (f z.1), by
      have ht : Continuous (fun z : X × unitInterval => (z.2 : ℝ)) :=
        continuous_subtype_val.comp continuous_snd
      exact ((continuous_const.sub ht).mul (g.continuous.comp continuous_fst)).add
        (ht.mul (g.continuous.comp (f.continuous.comp continuous_fst)))⟩) (by
      intro n x
      simp)

/-- A label multiplied by a factor that vanishes at both endpoints of a cylinder. -/
private def interiorLabels (g : C(X, ℝ)) : C(MappingTelescope f, ℝ) :=
  lift f (fun _ => ⟨fun z => (z.2 : ℝ) * (1 - (z.2 : ℝ)) * g z.1, by
      have ht : Continuous (fun z : X × unitInterval => (z.2 : ℝ)) :=
        continuous_subtype_val.comp continuous_snd
      exact (ht.mul (continuous_const.sub ht)).mul (g.continuous.comp continuous_fst)⟩) (by
      intro n x
      simp)

private theorem exists_stage_lt_one (a : MappingTelescope f) :
    ∃ (n : ℕ) (x : X) (t : unitInterval), (t : ℝ) < 1 ∧ stage f n (x, t) = a := by
  obtain ⟨n, ⟨x, t⟩, rfl⟩ := exists_stage f a
  rcases t.property.2.lt_or_eq with hlt | heq
  · exact ⟨n, x, t, hlt, rfl⟩
  · have ht : t = 1 := Subtype.ext heq
    subst t
    exact ⟨n + 1, f x, 0, zero_lt_one, (stage_seam f n x).symm⟩

private theorem separate_by_real {a b : MappingTelescope f} (g : C(MappingTelescope f, ℝ))
    (h : g a ≠ g b) :
    ∃ U V : Set (MappingTelescope f),
      IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧ Disjoint U V := by
  obtain ⟨U, V, hU, hV, ha, hb, hUV⟩ := t2_separation h
  exact ⟨g ⁻¹' U, g ⁻¹' V, hU.preimage g.continuous, hV.preimage g.continuous, ha, hb,
    hUV.preimage g⟩

/-- The telescope of every continuous self-map of a compact Hausdorff space is Hausdorff. -/
theorem t2Space [CompactSpace X] [T2Space X] : T2Space (MappingTelescope f) := by
  refine ⟨fun a b hab => ?_⟩
  by_cases hheight : height f a = height f b
  · obtain ⟨n, x, t, ht, rfl⟩ := exists_stage_lt_one f a
    obtain ⟨m, y, s, hs, rfl⟩ := exists_stage_lt_one f b
    change (n : ℝ) + (t : ℝ) = (m : ℝ) + (s : ℝ) at hheight
    have floor_height (k : ℕ) (q : unitInterval) (hq : (q : ℝ) < 1) :
        ⌊(k : ℝ) + (q : ℝ)⌋₊ = k := by
      apply (Nat.floor_eq_iff (add_nonneg (Nat.cast_nonneg _) q.property.1)).mpr
      constructor <;> linarith [q.property.1]
    have hnm : n = m := calc
      n = ⌊(n : ℝ) + (t : ℝ)⌋₊ := (floor_height n t ht).symm
      _ = ⌊(m : ℝ) + (s : ℝ)⌋₊ := congrArg Nat.floor hheight
      _ = m := floor_height m s hs
    subst m
    have hts : t = s := Subtype.ext (add_left_cancel hheight)
    subst s
    have hxy : x ≠ y := fun h => hab (by rw [h])
    have hd : Disjoint ({x} : Set X) {y} := disjoint_singleton_left.mpr (by simpa using hxy)
    obtain ⟨g, hg₀, hg₁, _⟩ :=
      exists_continuous_zero_one_of_isClosed isClosed_singleton isClosed_singleton hd
    have hx : g x = 0 := hg₀ (mem_singleton x)
    have hy : g y = 1 := hg₁ (mem_singleton y)
    by_cases hzero : t = 0
    · subst t
      apply separate_by_real f (interpolateLabels f g)
      simp [interpolateLabels, hx, hy]
    · have htpos : 0 < (t : ℝ) :=
        lt_of_le_of_ne t.property.1 (fun h => hzero (Subtype.ext h.symm))
      have hfactor : 0 < (t : ℝ) * (1 - (t : ℝ)) := mul_pos htpos (sub_pos.mpr ht)
      apply separate_by_real f (interiorLabels f g)
      simpa [interiorLabels, hx, hy] using hfactor.ne
  · exact separate_by_real f (height f) hheight

end SmoothPoincare.QAF.MappingTelescope
