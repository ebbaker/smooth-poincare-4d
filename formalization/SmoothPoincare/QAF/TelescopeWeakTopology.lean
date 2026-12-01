import SmoothPoincare.QAF.MappingTelescope
import Mathlib.Topology.CWComplex.Classical.Finite
import Mathlib.Topology.Order

/-! # Detecting closed sets on the actual telescope

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `71ed31c1`; selected GPT-6.2 Astra/ultra lead, independent serving
metadata unavailable. Hatcher, *Algebraic Topology*, §3.F and Proposition A.2.
-/

open Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF.MappingTelescope

variable {P : Type*} [TopologicalSpace P] (f : C(P, P))

/-- The topology of the disjoint-cylinder quotient detects closedness on
each full cylinder, including both of its rims. -/
theorem isClosed_iff_stage_preimage (S : Set (MappingTelescope f)) :
    IsClosed S ↔ ∀ l, IsClosed (stage f l ⁻¹' S) := by
  refine ⟨fun h l => h.preimage (stage f l).continuous, fun h => ?_⟩
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_continuous_mem, continuous_iff]
  exact fun l => isOpen_iff_continuous_mem.mp (h l).isOpen_compl

variable [T2Space P] [CWComplex (univ : Set P)] [CWComplex.Finite (univ : Set P)]

/-- Closedness on each closed prism image suffices. On a given cylinder
there are finitely many stage cells, and on each closed rectangle we can
pull back its own image test without an inverse to the upper attachment. -/
theorem isClosed_of_isClosed_inter_prisms (S : Set (MappingTelescope f))
    (h : ∀ (l k : ℕ) (i : RelCWComplex.cell (univ : Set P) k),
      IsClosed (S ∩ stage f l '' (CWComplex.closedCell k i ×ˢ (univ : Set unitInterval)))) :
    IsClosed S := by
  apply (isClosed_iff_stage_preimage f S).mpr
  intro l
  let := CWComplex.finite_cells_of_finite (C := (univ : Set P))
  let rect (a : Σ k, RelCWComplex.cell (univ : Set P) k) :=
    CWComplex.closedCell a.1 a.2 ×ˢ (univ : Set unitInterval)
  have hcover : stage f l ⁻¹' S =
      ⋃ a, rect a ∩ stage f l ⁻¹' (S ∩ stage f l '' rect a) := by
    ext z
    constructor
    · intro hz
      have hx : z.1 ∈ ⋃ k, ⋃ i : RelCWComplex.cell (univ : Set P) k, CWComplex.closedCell k i := by
        rw [CWComplex.union]
        exact mem_univ _
      obtain ⟨k, i, hi⟩ := mem_iUnion₂.mp hx
      have hr : z ∈ rect ⟨k, i⟩ := ⟨hi, mem_univ _⟩
      exact mem_iUnion.mpr ⟨⟨k, i⟩, hr, hz, mem_image_of_mem _ hr⟩
    · intro hz
      obtain ⟨a, _, hs, _⟩ := mem_iUnion.mp hz
      exact hs
  rw [hcover]
  exact isClosed_iUnion_of_finite fun a =>
    (CWComplex.isClosed_closedCell.prod isClosed_univ).inter
      ((h l a.1 a.2).preimage (stage f l).continuous)

end SmoothPoincare.QAF.MappingTelescope
