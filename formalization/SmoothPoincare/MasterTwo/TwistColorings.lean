import SmoothPoincare.MasterTwo.CrossingCircleFilling
import Mathlib.GroupTheory.SpecificGroups.Alternating

/-! # Marked representations across signed crossing-circle fillings

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Formal
03 R15 and owner 19 R08 at 2bf2fe8f26d5, master B48. Actual serving and
effort telemetry unavailable. Input groups, boundary curves, and their
identification with the signed physical movie are supplied separately.
-/

namespace SmoothPoincare.MasterTwo.TwistColorings

open CrossingCircleFilling
open Equiv.Perm

variable {G T : Type*} [Group G] [Group T]

/-- Each even permutation of five letters has order dividing 30.
A cycle of length four would exhaust all but one letter and reverse parity. -/
theorem a5_order_dvd_thirty (g : alternatingGroup (Fin 5)) : orderOf g ∣ 30 := by
  classical
  let σ : Equiv.Perm (Fin 5) := g.val
  rw [← Subgroup.orderOf_coe, ← lcm_cycleType, Multiset.lcm_dvd]
  intro k hk
  change k ∈ σ.cycleType at hk
  have hlo := two_le_of_mem_cycleType hk
  have hsum : σ.cycleType.sum ≤ 5 := by simpa using σ.sum_cycleType_le
  have hhi := (Multiset.le_sum_of_mem hk).trans hsum
  interval_cases k <;> try decide
  have hrem : σ.cycleType.erase 4 = 0 := by
    by_contra hn
    obtain ⟨j,hj⟩ := Multiset.exists_mem_of_ne_zero hn
    have hmin := two_le_of_mem_cycleType (Multiset.mem_of_mem_erase hj)
    have hsub := Multiset.le_sum_of_mem hj
    have heq := congrArg Multiset.sum (Multiset.cons_erase hk)
    simp only [Multiset.sum_cons] at heq
    omega
  have htype := Multiset.cons_erase hk
  rw [hrem] at htype
  have hsign := mem_alternatingGroup.mp g.property
  change σ.sign = 1 at hsign
  rw [sign_of_cycleType, ← htype] at hsign
  revert hsign
  decide

/-- Starting with any representation of one filling, keep its values on
the common drilled group. Exactly one congruence class of signed twists
admits that same restriction. The fixed set includes both true hole slopes. -/
theorem sameRestriction_iff (holes : Set G) (μ longitude : G) (n m : ℤ)
    (ρ : SignedFilling holes μ longitude n →* T) :
    let f := ρ.comp (fillingProjection holes μ longitude n)
    (∃! ψ : SignedFilling holes μ longitude m →* T,
      ψ.comp (fillingProjection holes μ longitude m) = f) ↔
        m ≡ n [ZMOD (orderOf (f longitude) : ℤ)] := by
  dsimp only
  let f := ρ.comp (fillingProjection holes μ longitude n)
  have hold : ∃! ψ : SignedFilling holes μ longitude n →* T,
      ψ.comp (fillingProjection holes μ longitude n) = f :=
    ⟨ρ, rfl, fun _ h => QuotientGroup.monoidHom_ext _ h⟩
  obtain ⟨hholes, hμ⟩ := (factorization_iff holes μ longitude n f).mp hold
  rw [factorization_iff, and_iff_right hholes, hμ, zpow_neg, zpow_neg,
    inv_inj, zpow_eq_zpow_iff_modEq]
  exact ⟨Int.ModEq.symm, Int.ModEq.symm⟩

/-- If a filled representation kills the disk longitude, its restriction
extends over every signed twist, uniquely with all original marks preserved. -/
theorem allTwists_of_longitude_one (holes : Set G) (μ longitude : G) (n : ℤ)
    (ρ : SignedFilling holes μ longitude n →* T)
    (hlong : ρ (fillingProjection holes μ longitude n longitude) = 1) (m : ℤ) :
    ∃! ψ : SignedFilling holes μ longitude m →* T,
      ψ.comp (fillingProjection holes μ longitude m) = ρ.comp (fillingProjection holes μ longitude n) := by
  apply (sameRestriction_iff holes μ longitude n m ρ).mpr
  simpa only [MonoidHom.comp_apply, hlong, orderOf_one, Nat.cast_one] using (Int.modEq_one : m ≡ n [ZMOD 1])

private theorem a5_transfer_exists (holes : Set G) (μ longitude : G) {n m : ℤ}
    (h : m ≡ n [ZMOD 30]) (ρ : SignedFilling holes μ longitude n →* alternatingGroup (Fin 5)) :
    ∃! ψ : SignedFilling holes μ longitude m →* alternatingGroup (Fin 5),
      ψ.comp (fillingProjection holes μ longitude m) = ρ.comp (fillingProjection holes μ longitude n) := by
  apply (sameRestriction_iff holes μ longitude n m ρ).mpr
  apply Int.modEq_of_dvd
  refine dvd_trans ?_ h.dvd
  exact_mod_cast a5_order_dvd_thirty _

/-- All five-letter alternating-group colorings correspond at indices
congruent modulo 30, with the same value on every drilled word. -/
noncomputable def a5ColorEquiv (holes : Set G) (μ longitude : G) {n m : ℤ} (h : m ≡ n [ZMOD 30]) :
    (SignedFilling holes μ longitude n →* alternatingGroup (Fin 5)) ≃
      (SignedFilling holes μ longitude m →* alternatingGroup (Fin 5)) where
  toFun ρ := (a5_transfer_exists holes μ longitude h ρ).exists.choose
  invFun ψ := (a5_transfer_exists holes μ longitude h.symm ψ).exists.choose
  left_inv ρ := by
    apply QuotientGroup.monoidHom_ext
    exact ((a5_transfer_exists holes μ longitude h.symm _).exists.choose_spec).trans
      (a5_transfer_exists holes μ longitude h ρ).exists.choose_spec
  right_inv ψ := by
    apply QuotientGroup.monoidHom_ext
    exact ((a5_transfer_exists holes μ longitude h _).exists.choose_spec).trans
      (a5_transfer_exists holes μ longitude h.symm ψ).exists.choose_spec

theorem a5ColorEquiv_on_drilled_word (holes : Set G) (μ longitude : G) {n m : ℤ}
    (h : m ≡ n [ZMOD 30]) (ρ : SignedFilling holes μ longitude n →* alternatingGroup (Fin 5))
    (w : G) :
    a5ColorEquiv holes μ longitude h ρ (fillingProjection holes μ longitude m w) =
      ρ (fillingProjection holes μ longitude n w) :=
  DFunLike.congr_fun (a5_transfer_exists holes μ longitude h ρ).exists.choose_spec w

/-- A missing prescribed coloring in the source obstructs any group map
transporting a list of based marks, even through one common automorphism
of the destination (in particular, a change of common whisker). -/
theorem noComparison_of_missingMarkedColor {New Old I : Type*} [Group New] [Group Old]
    (sourceMarks : I → New) (targetMarks : I → Old) (ρ : Old →* T)
    (missing : ¬ ∃ ψ : New →* T, ∀ i, ψ (sourceMarks i) = ρ (targetMarks i))
    (e : Old ≃* Old) :
    ¬ ∃ f : New →* Old, ∀ i, f (sourceMarks i) = e (targetMarks i) := by
  rintro ⟨f, hf⟩
  apply missing
  refine ⟨ρ.comp (e.symm.toMonoidHom.comp f), fun i => ?_⟩
  simp [hf]

end SmoothPoincare.MasterTwo.TwistColorings
