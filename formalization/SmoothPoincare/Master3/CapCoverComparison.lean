import Mathlib.Topology.Homotopy.Lifting

/-!
# Comparing based covering maps over the surgery boundary

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The application is the comparison of spin covers in §3 of
`homotopy_four_spheres_by_cases.tex` (SHA-256 prefix `078c0232dd509cd5`).
This module uses the covering and path-lifting API of Lean `v4.35.0-rc3`
and Mathlib `c55e6e786f49`. The stabilizer proof follows the corresponding
argument in DifferentialGeometry `788efe978944`,
`Topology/PiecewiseLinear/CoveringLift.lean`.
-/

set_option autoImplicit false

open Set
open scoped ContinuousMap

namespace SmoothPoincare.Master3

variable {X E F : Type*} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace F]

private theorem fundamentalGroup_mapOfEq_rfl (f : C(E, X)) (e : E) :
    FundamentalGroup.mapOfEq f (rfl : f e = f e) = FundamentalGroup.map f e := by
  ext g
  rw [FundamentalGroup.mapOfEq_apply, Path.Homotopic.Quotient.cast_rfl_rfl]
  rfl

/-- A based loop lifts to a based loop precisely when its class belongs to the image
of the fundamental group of the total space at the chosen lift. -/
theorem covering_monodromy_fixes_iff_mem_range {p : E → X} (hp : IsCoveringMap p)
    {x : X} {e : E} (he : p e = x) (γ : FundamentalGroup X x) :
    hp.monodromy γ (⟨e, he⟩ : p ⁻¹' {x}) = ⟨e, he⟩ ↔
      γ ∈ (FundamentalGroup.mapOfEq ⟨p, hp.continuous⟩ he).range := by
  subst x
  rw [fundamentalGroup_mapOfEq_rfl]
  constructor
  · intro h
    let lifted := hp.liftPathQuotient γ (⟨e, rfl⟩ : p ⁻¹' {p e})
    have hend : e = (hp.monodromy γ (⟨e, rfl⟩ : p ⁻¹' {p e})).1 :=
      congrArg Subtype.val h.symm
    refine ⟨FundamentalGroup.fromPath (lifted.cast rfl hend), ?_⟩
    change (lifted.cast rfl hend).map (⟨p, hp.continuous⟩ : C(E, X)) = γ
    rw [Path.Homotopic.Quotient.map_cast, hp.map_liftPathQuotient]
    exact eq_of_heq ((Path.Homotopic.Quotient.cast_heq _ _).trans
      (Path.Homotopic.Quotient.cast_heq _ _))
  · rintro ⟨Γ, hΓ⟩
    apply hp.monodromy_eq_of_map_eq (FundamentalGroup.toPath Γ)
    have hmap : (FundamentalGroup.toPath Γ).map ⟨p, hp.continuous⟩ = γ := hΓ
    simpa only [Path.Homotopic.Quotient.cast_rfl_rfl] using hmap

private theorem fundamentalGroup_range_le_at_source {P : C(E, X)} {Q : C(F, X)}
    {x : X} {e : E} {f : F} (he : P e = x) (hf : Q f = x)
    (hle : (FundamentalGroup.mapOfEq P he).range ≤ (FundamentalGroup.mapOfEq Q hf).range) :
    (FundamentalGroup.map P e).range ≤
      (FundamentalGroup.mapOfEq Q (hf.trans he.symm)).range := by
  subst x
  rw [fundamentalGroup_mapOfEq_rfl] at hle
  exact hle

/-- Based covers with equal fundamental-group images admit a pointed
homeomorphism over the identity of the base. -/
theorem exists_coveringHomeomorph_of_range_eq
    [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    [PathConnectedSpace F] [LocallyPathConnectedSpace F]
    {p : E → X} {q : F → X} (hp : IsCoveringMap p) (hq : IsCoveringMap q)
    {x : X} {e : E} {f : F} (he : p e = x) (hf : q f = x)
    (hrange : (FundamentalGroup.mapOfEq ⟨p, hp.continuous⟩ he).range =
      (FundamentalGroup.mapOfEq ⟨q, hq.continuous⟩ hf).range) :
    ∃ H : E ≃ₜ F, H e = f ∧ q ∘ H = p := by
  let P : C(E, X) := ⟨p, hp.continuous⟩
  let Q : C(F, X) := ⟨q, hq.continuous⟩
  have hP : P e = x := he
  have hQ : Q f = x := hf
  obtain ⟨L, ⟨hL, hLp⟩, _⟩ := hq.existsUnique_continuousMap_lifts_of_range_le
    (f := P) (hf.trans he.symm) (fundamentalGroup_range_le_at_source hP hQ hrange.le)
  obtain ⟨R, ⟨hR, hRq⟩, _⟩ := hp.existsUnique_continuousMap_lifts_of_range_le
    (f := Q) (he.trans hf.symm) (fundamentalGroup_range_le_at_source hQ hP hrange.ge)
  have hRL : ⇑R ∘ ⇑L = id := by
    refine hp.eq_of_comp_eq (R.continuous.comp L.continuous) continuous_id ?_ e ?_
    · calc
        p ∘ (⇑R ∘ ⇑L) = (p ∘ ⇑R) ∘ ⇑L := rfl
        _ = q ∘ ⇑L := congrArg (· ∘ ⇑L) hRq
        _ = p ∘ id := hLp
    · change R (L e) = e
      rw [hL, hR]
  have hLR : ⇑L ∘ ⇑R = id := by
    refine hq.eq_of_comp_eq (L.continuous.comp R.continuous) continuous_id ?_ f ?_
    · calc
        q ∘ (⇑L ∘ ⇑R) = (q ∘ ⇑L) ∘ ⇑R := rfl
        _ = p ∘ ⇑R := congrArg (· ∘ ⇑R) hLp
        _ = q ∘ id := hRq
    · change L (R f) = f
      rw [hR, hL]
  exact ⟨{
    toFun := L
    invFun := R
    left_inv := congrFun hRL
    right_inv := congrFun hLR
    continuous_toFun := L.continuous
    continuous_invFun := R.continuous }, hL, hLp⟩

/-- An equality of the two based monodromy stabilizers gives an actual pointed
homeomorphism of covering spaces over the fixed base. -/
theorem exists_coveringHomeomorph_of_monodromyStabilizers
    [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    [PathConnectedSpace F] [LocallyPathConnectedSpace F]
    {p : E → X} {q : F → X} (hp : IsCoveringMap p) (hq : IsCoveringMap q)
    {x : X} {e : E} {f : F} (he : p e = x) (hf : q f = x)
    (hmatch : ∀ γ : FundamentalGroup X x,
      hp.monodromy γ (⟨e, he⟩ : p ⁻¹' {x}) = ⟨e, he⟩ ↔
        hq.monodromy γ (⟨f, hf⟩ : q ⁻¹' {x}) = ⟨f, hf⟩) :
    ∃ H : E ≃ₜ F, H e = f ∧ q ∘ H = p := by
  apply exists_coveringHomeomorph_of_range_eq hp hq he hf
  ext γ
  exact (covering_monodromy_fixes_iff_mem_range hp he γ).symm.trans
    ((hmatch γ).trans (covering_monodromy_fixes_iff_mem_range hq hf γ))

end SmoothPoincare.Master3
