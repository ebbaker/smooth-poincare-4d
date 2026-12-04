import SmoothPoincare.Master3.SpinHost
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Vertical loops with spin monodromy

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The source is §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`), with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`.

A path between the two sheets of the spin cover over a frame projects to an
exchanging vertical loop if that path stays over the fixed host point.
Identifying such a vertical class with a specified normal rotation is a
separate geometric step.
-/

set_option autoImplicit false

open Bundle Manifold Module Set Topology
open DifferentialGeometry.Topology
open scoped ContinuousMap Manifold Topology

namespace SmoothPoincare.Master3

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓘(ℝ, E₄)

variable {V : ConnectedClosedOrientedManifold.{0} 4}

/-- At a fixed host point the frame columns identify the fibre with the open
set of tuples of positive determinant relative to a positive reference basis. -/
private theorem frameFiber_locallyPathConnectedSpace (a : PositiveFrame V) :
    LocallyPathConnectedSpace {b : PositiveFrame V // b.point = a.point} := by
  let f : {b : PositiveFrame V // b.point = a.point} → (Fin 4 → E₄) := fun b i => b.1.basis i
  let g : (Fin 4 → E₄) → (Fin 4 → TangentBundle I₄ V.Carrier) := fun v i => ⟨a.point, v i⟩
  have hg : IsInducing g := IsInducing.piMap fun _ =>
    FiberBundle.totalSpaceMk_isInducing E₄ (TangentSpace I₄) a.point
  have hColumns : IsInducing (PositiveFrame.columns (V := V)) := ⟨rfl⟩
  have hComp : g ∘ f = PositiveFrame.columns ∘ Subtype.val := by
    funext b i
    exact congrArg (fun p : V.Carrier => (⟨p, b.1.basis i⟩ : TangentBundle I₄ V.Carrier)) b.2.symm
  have hf : IsInducing f := hg.of_comp_iff.mp (hComp ▸ hColumns.comp IsInducing.subtypeVal)
  have hInjective : Function.Injective f := by
    rintro ⟨⟨p, b, hb⟩, hp⟩ ⟨⟨q, c, hc⟩, hq⟩ h
    change p = a.point at hp
    change q = a.point at hq
    subst p q
    have hbc : b = c := DFunLike.ext _ _ (congrFun h)
    subst c
    rfl
  have hRange : range f = {v | 0 < a.basis.det v} := by
    ext v
    constructor
    · rintro ⟨⟨⟨p, b, hb⟩, hp⟩, rfl⟩
      change p = a.point at hp
      subst p
      exact (a.basis.orientation_eq_iff_det_pos b).mp (a.positive.trans hb.symm)
    · intro h
      obtain ⟨hIndependent, hSpan⟩ := a.basis.is_basis_iff_det.mpr (isUnit_iff_ne_zero.mpr (ne_of_gt h))
      let b := Basis.mk hIndependent hSpan.ge
      have hb : ⇑b = v := Basis.coe_mk _ _
      have hPositive : b.orientation = V.orientation.orientation a.point :=
        ((a.basis.orientation_eq_iff_det_pos b).mpr (hb ▸ h)).symm.trans a.positive
      exact ⟨⟨⟨a.point, b, hPositive⟩, rfl⟩, hb⟩
  let b : Basis (Fin 4) ℝ E₄ := a.basis
  have hRepr : Continuous (fun v : E₄ => b.equivFun v) := b.equivFun.toContinuousLinearEquiv.continuous
  have hMatrix : Continuous (fun v : Fin 4 → E₄ => a.basis.toMatrix v) :=
    continuous_pi fun i => continuous_pi fun j =>
      (continuous_apply i).comp (hRepr.comp (continuous_apply j))
  have hOpen : IsOpen (range f) := by
    rw [hRange]
    exact isOpen_lt continuous_const hMatrix.matrix_det
  have hEmbedding : IsOpenEmbedding f := ⟨⟨hf, hInjective⟩, hOpen⟩
  exact hEmbedding.locallyPathConnectedSpace

private theorem locallyPathConnected_of_isLocalHomeomorph {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [LocallyPathConnectedSpace Y]
    {f : X → Y} (hf : IsLocalHomeomorph f) : LocallyPathConnectedSpace X where
  path_connected_basis x := by
    rw [Filter.hasBasis_self]
    intro s hs
    obtain ⟨e, hx, _⟩ := hf x
    have := e.isOpenEmbedding_restrict.locallyPathConnectedSpace
    let x' : e.source := ⟨x, hx⟩
    have hs' := continuous_subtype_val.continuousAt.preimage_mem_nhds (x := x') hs
    obtain ⟨t, ⟨ht, htConnected⟩, hts⟩ := (path_connected_basis x').mem_iff.mp hs'
    refine ⟨Subtype.val '' t, ?_, htConnected.image continuous_subtype_val, image_subset_iff.mpr hts⟩
    rw [← e.open_source.isOpenEmbedding_subtypeVal.map_nhds_eq x']
    exact Filter.image_mem_map ht

namespace SpinLift

/-- The restricted spin cover is locally path connected, hence its connected
total space over the fixed host point is path connected. -/
theorem fiber_isPathConnected (s : SpinLift V) (a : PositiveFrame V) :
    IsPathConnected {u : s.Total | (s.projection u).point = a.point} := by
  let F := {b : PositiveFrame V | b.point = a.point}
  change IsPathConnected (s.projection ⁻¹' F)
  have : LocallyPathConnectedSpace F := frameFiber_locallyPathConnectedSpace a
  have hF := s.covering.restrictPreimage F
  have : LocallyPathConnectedSpace (s.projection ⁻¹' F) :=
    locallyPathConnected_of_isLocalHomeomorph hF.isLocalHomeomorph
  have : ConnectedSpace (s.projection ⁻¹' F) :=
    isConnected_iff_connectedSpace.mp (s.fiberConnected a.point)
  exact isPathConnected_iff_pathConnectedSpace.mpr PathConnectedSpace.of_locallyPathConnectedSpace

/-- A path-connected lifted frame fibre supplies a loop whose host projection is
constant and whose covering monodromy exchanges the two sheets. -/
theorem exists_verticalLoop_monodromyBit_eq_one (s : SpinLift V) (a : PositiveFrame V) :
    ∃ γ : Path a a, (∀ t, (γ t).point = a.point) ∧
      s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) = 1 := by
  obtain ⟨x, y, hxy, hall⟩ := Nat.card_eq_two_iff.mp (s.twoSheets a)
  have hx : s.projection x.1 = a := x.2
  have hy : s.projection y.1 = a := y.2
  have hxPoint : (s.projection x.1).point = a.point := congrArg PositiveFrame.point hx
  have hyPoint : (s.projection y.1).point = a.point := congrArg PositiveFrame.point hy
  obtain ⟨Γ, hΓ⟩ := (s.fiber_isPathConnected a).joinedIn x.1 hxPoint y.1 hyPoint
  let γ : Path a a := (Γ.map s.covering.continuous).cast hx.symm hy.symm
  let g := FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk γ)
  refine ⟨γ, fun t => hΓ t, (s.monodromyBit_eq_one_iff a g).mpr ?_⟩
  have hLift : s.covering.monodromy g x = y := by
    apply s.covering.monodromy_eq_of_map_eq (Path.Homotopic.Quotient.mk Γ)
    change (Path.Homotopic.Quotient.mk (Γ.map s.covering.continuous)) =
      (Path.Homotopic.Quotient.mk γ).cast hx hy
    simp [γ]
  intro z
  have hz : z ∈ ({x, y} : Set (s.projection ⁻¹' {a})) := hall ▸ mem_univ z
  rcases mem_insert_iff.mp hz with hzx | hzy
  · subst z
    exact hLift ▸ hxy.symm
  · have hzy' : z = y := mem_singleton_iff.mp hzy
    subst z
    intro hf
    exact hxy ((s.covering.monodromy_bijective g).injective (hLift.trans hf.symm))

/-- The monodromy bit is additive under concatenation of frame loops. -/
theorem monodromyBit_trans (s : SpinLift V) {a : PositiveFrame V} (γ δ : Path a a) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ.trans δ⟧) =
      s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) +
      s.monodromyBit a (FundamentalGroup.fromPath ⟦δ⟧) := by
  change (s.monodromyCharacter a
      (FundamentalGroup.fromPath ⟦δ⟧ * FundamentalGroup.fromPath ⟦γ⟧)).toAdd = _
  rw [map_mul]
  exact add_comm _ _

end SpinLift

namespace FramedWeightLoop

variable {S : SpinCase}

/-- Appending a vertical loop can change the monodromy by one while keeping
the same projected and transported weight representative. -/
theorem exists_appendVertical (L : FramedWeightLoop S) (s : SpinLift S.host) :
    ∃ (γ : Path L.frame L.frame) (L' : FramedWeightLoop S),
      (∀ t, (γ t).point = L.frame.point) ∧
      L'.frame = L.frame ∧ L'.loop ≍ L.loop.trans γ ∧
      L'.coreClass = L.coreClass ∧ L'.monodromyBit s = L.monodromyBit s + 1 := by
  obtain ⟨γ, hγ, hBit⟩ := s.exists_verticalLoop_monodromyBit_eq_one L.frame
  let f : C(PositiveFrame S.host, S.host.Carrier) := PositiveFrame.projection
  have hConst : γ.map f.continuous = Path.refl (f L.frame) := by
    ext t
    exact hγ t
  have hTrivial : FundamentalGroup.map f L.frame (FundamentalGroup.fromPath ⟦γ⟧) = 1 := by
    change Path.Homotopic.Quotient.mk (γ.map f.continuous) =
      Path.Homotopic.Quotient.mk (Path.refl (f L.frame))
    exact congrArg Path.Homotopic.Quotient.mk hConst
  have hMap : FundamentalGroup.map f L.frame (FundamentalGroup.fromPath ⟦L.loop.trans γ⟧) =
      FundamentalGroup.map f L.frame (FundamentalGroup.fromPath ⟦L.loop⟧) := by
    change FundamentalGroup.map f L.frame
      (FundamentalGroup.fromPath ⟦γ⟧ * FundamentalGroup.fromPath ⟦L.loop⟧) = _
    rw [map_mul, hTrivial, one_mul]
  let L' : FramedWeightLoop S := ⟨L.frame, L.loop.trans γ, L.basePath, by
    rw [hMap]
    exact L.represents⟩
  refine ⟨γ, L', hγ, rfl, HEq.rfl, ?_, ?_⟩
  · exact congrArg (FundamentalGroup.fundamentalGroupMulEquivOfPath L.basePath) hMap
  · change s.monodromyBit L.frame (FundamentalGroup.fromPath ⟦L.loop.trans γ⟧) = _
    rw [s.monodromyBit_trans, hBit]
    rfl

end FramedWeightLoop

end SmoothPoincare.Master3
