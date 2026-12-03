import SmoothPoincare.MasterTwo.MarkedMeridianWitness
import Mathlib.SetTheory.Cardinal.Finite

/-! # Finite representations on the two band companions

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Inputs: the first B46 lift at 8d67e6684994 and its station-1 / station-29
width words. The identification of each word with its based axis, and the
gluing of representations across the infection torus, are geometric inputs.
Actual serving variant and realized effort unavailable.
-/

namespace SmoothPoincare.MasterTwo.BandCompanionColors

open MarkedMeridianWitness (b46PositiveMeridian)

private abbrev A5 := alternatingGroup (Fin 5)

private def swapPair (a b c d : Fin 5) (hab : a ≠ b) (hcd : c ≠ d) : A5 :=
  ⟨Equiv.swap a b * Equiv.swap c d, by
    rw [Equiv.Perm.mem_alternatingGroup, map_mul, Equiv.Perm.sign_swap hab,
      Equiv.Perm.sign_swap hcd]
    decide⟩

/-- Positive root after station 1 in the direct B46 assignment (palette 4). -/
def firstRoot : A5 := swapPair 1 2 2 3 (by decide) (by decide)

/-- Positive root before station 29 in the direct assignment (palette 9). -/
def penultimateRoot : A5 := swapPair 1 4 4 2 (by decide) (by decide)

/-- The top colors and the total longitude conjugator starting at lane zero in
the upward three-braid with signed crossing list [1, -2, 1, -2]. The endpoint
permutation carries bottom lanes 0, 1, 2 to top lanes 1, 2, 0, respectively. -/
def figureEightRead {G : Type*} [Group G] (a b c : G) : (G × G × G) × G :=
  let d := b * a * b⁻¹
  let e := d⁻¹ * c * d
  let f := e * b * e⁻¹
  ((e, f⁻¹ * d * f, f), d⁻¹ * e * (f⁻¹ * b))

theorem figureEight_extension :
    let a := b46PositiveMeridian * firstRoot⁻¹
    ∃ b c : alternatingGroup (Fin 5),
      figureEightRead a b c = ((a, b, c), 1) ∧ ¬ Commute a b := by
  dsimp only
  refine ⟨swapPair 2 4 4 3 (by decide) (by decide), firstRoot, ?_⟩
  simp only [Commute, SemiconjBy]
  decide +kernel

theorem trefoil_extension :
    let m := penultimateRoot * b46PositiveMeridian⁻¹
    ∃ u v : alternatingGroup (Fin 5),
      u ^ 2 = v ^ 3 ∧ u * v⁻¹ = m ∧ u ^ 2 * (m ^ 6)⁻¹ = 1 ∧ ¬ Commute u v := by
  dsimp only
  refine ⟨swapPair 1 2 3 4 (by decide) (by decide), firstRoot, ?_⟩
  simp only [Commute, SemiconjBy]
  decide +kernel

/-- A representation separating two elements whose images commute in the old
group lies outside the pullbacks. Surjectivity makes precomposition injective. -/
theorem hom_count_lt_of_commuting_images
    {New Old Target : Type*} [Group New] [Group Old] [Group Target]
    [Finite (Old →* Target)] [Finite (New →* Target)]
    (collapse : New →* Old) (onto : Function.Surjective collapse)
    (extra : New →* Target) (u v : New)
    (hc : Commute (collapse u) (collapse v)) (hn : ¬ Commute (extra u) (extra v)) :
    Nat.card (Old →* Target) < Nat.card (New →* Target) := by
  classical
  let := Fintype.ofFinite (Old →* Target)
  let := Fintype.ofFinite (New →* Target)
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  apply Fintype.card_lt_of_injective_of_notMem (fun f : Old →* Target => f.comp collapse)
    (b := extra)
  · intro f g h
    ext x
    obtain ⟨y, rfl⟩ := onto x
    exact DFunLike.congr_fun h y
  · rintro ⟨f, rfl⟩
    exact hn (hc.map f)

end SmoothPoincare.MasterTwo.BandCompanionColors
