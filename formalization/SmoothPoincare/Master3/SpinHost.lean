import SmoothPoincare.Master3.ProductControls
import DifferentialGeometry.Topology.Manifold.ClosedOriented
import DifferentialGeometry.Topology.Homology.EulerCharacteristic
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Data.ZMod.Basic

/-!
# Spin cases and the framing parity test

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The source is §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`), with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`.

The framing label tests the sheet exchange of a specified spin cover. The
comparison with extension over the smooth cap uses the geometric input that
the bounding framing exchanges sheets and that a full turn reverses this bit.
The twist calculation uses the change of monodromy supplied by the geometric
twist construction.
-/

set_option autoImplicit false

noncomputable section

open Bundle Manifold Module Set
open DifferentialGeometry DifferentialGeometry.Topology
open scoped Manifold ContDiff ContinuousMap

namespace SmoothPoincare.Master3

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓘(ℝ, E₄)

/-- An ordered positive linear basis of the tangent space at one host point. -/
structure PositiveFrame (V : ConnectedClosedOrientedManifold.{0} 4) where
  point : V.Carrier
  basis : Basis (Fin 4) ℝ (TangentSpace I₄ point)
  positive : basis.orientation = V.orientation.orientation point

namespace PositiveFrame

variable {V : ConnectedClosedOrientedManifold.{0} 4}

/-- Each column is a vector in the tangent bundle, with its actual basepoint. -/
def columns (a : PositiveFrame V) : Fin 4 → TangentBundle I₄ V.Carrier :=
  fun i => ⟨a.point, a.basis i⟩

instance : TopologicalSpace (PositiveFrame V) :=
  TopologicalSpace.induced columns inferInstance

theorem continuous_columns : Continuous (columns (V := V)) :=
  continuous_induced_dom

/-- The host-point projection of the positive frame bundle. -/
def projection : C(PositiveFrame V, V.Carrier) :=
  ⟨point, (FiberBundle.continuous_proj E₄ (TangentSpace I₄)).comp
    ((continuous_apply (0 : Fin 4)).comp continuous_columns)⟩

@[simp] theorem projection_apply (a : PositiveFrame V) : projection a = a.point := rfl

end PositiveFrame

/-- A specified double covering of the positive linear frame bundle. Over the
frames at each fixed host point, its total space is connected. -/
structure SpinLift (V : ConnectedClosedOrientedManifold.{0} 4) where
  Total : Type
  [topology : TopologicalSpace Total]
  projection : Total → PositiveFrame V
  covering : IsCoveringMap projection
  twoSheets : ∀ a, Nat.card (projection ⁻¹' {a}) = 2
  fiberConnected : ∀ x : V.Carrier, IsConnected {u | (projection u).point = x}

attribute [instance] SpinLift.topology

/-- The orbit of a based group element under conjugation and inversion. -/
def conjugateOrInverseOrbit {G : Type*} [Group G] (g : G) : Set G :=
  {h | IsConj g h ∨ IsConj g⁻¹ h}

/-- The weight condition is independent of the chosen element of the orbit. -/
theorem normalClosure_singleton_eq_of_mem_orbit {G : Type*} [Group G] {g h : G}
    (hh : h ∈ conjugateOrInverseOrbit g) :
    Subgroup.normalClosure {h} = Subgroup.normalClosure {g} := by
  have conjugate_mem {N : Subgroup G} [N.Normal] {a b : G}
      (hab : IsConj a b) (ha : a ∈ N) : b ∈ N := by
    obtain ⟨c, rfl⟩ := isConj_iff.mp hab
    exact Subgroup.Normal.conj_mem inferInstance a ha c
  have mem_normalClosure (a : G) : a ∈ Subgroup.normalClosure ({a} : Set G) :=
    Subgroup.subset_normalClosure (Set.mem_singleton a)
  apply le_antisymm <;> apply Subgroup.normalClosure_le_normal <;>
    apply Set.singleton_subset_iff.mpr
  · rcases hh with hc | hc
    · exact conjugate_mem hc (mem_normalClosure g)
    · exact conjugate_mem hc (inv_mem (mem_normalClosure g))
  · rcases hh with hc | hc
    · exact conjugate_mem hc.symm (mem_normalClosure h)
    · exact inv_mem_iff.mp (conjugate_mem hc.symm (mem_normalClosure h))

/-- A marked spin host of rational Euler characteristic zero. The weight is a set
of based classes, with a witness that it is one orbit and normally generates. -/
structure SpinCase where
  host : ConnectedClosedOrientedManifold.{0} 4
  eulerChar_zero : DifferentialGeometry.Homology.eulerChar ℚ (TopCat.of host.Carrier) = 0
  spin : SpinLift host
  basepoint : host.Carrier
  weight : Set (FundamentalGroup host.Carrier basepoint)
  isWeight : ∃ g, Subgroup.normalClosure {g} = ⊤ ∧ weight = conjugateOrInverseOrbit g

theorem SpinCase.normalClosure_eq_top_of_mem_weight (S : SpinCase)
    {g : FundamentalGroup S.host.Carrier S.basepoint} (hg : g ∈ S.weight) :
    Subgroup.normalClosure {g} = ⊤ := by
  obtain ⟨a, ha, horbit⟩ := S.isWeight
  rw [horbit] at hg
  exact (normalClosure_singleton_eq_of_mem_orbit hg).trans ha

/-- A mod-two character of the actual fundamental group at the given point. -/
abbrev SpinCharacter (X : Type*) [TopologicalSpace X] (x : X) :=
  FundamentalGroup X x →* Multiplicative (ZMod 2)

/-- Conjugating or inverting the based class preserves character evaluation. -/
theorem character_eq_of_mem_orbit {G : Type*} [Group G]
    (α : G →* Multiplicative (ZMod 2)) {g h : G} (hh : h ∈ conjugateOrInverseOrbit g) :
    (α h).toAdd = (α g).toAdd := by
  rcases hh with hc | hc
  · exact congrArg Multiplicative.toAdd (isConj_iff_eq.mp (α.map_isConj hc)).symm
  · rw [← isConj_iff_eq.mp (α.map_isConj hc), map_inv]
    exact ZMod.neg_eq_self_mod_two (α g).toAdd

namespace SpinLift

variable {V : ConnectedClosedOrientedManifold.{0} 4}

private def fiberLabels (s : SpinLift V) (a : PositiveFrame V) :
    (s.projection ⁻¹' {a}) ≃ Fin 2 :=
  (Nat.equivFinOfCardPos (by rw [s.twoSheets a]; decide)).trans
    (finCongr (s.twoSheets a))

private def permFinTwoCharacter : Equiv.Perm (Fin 2) →* Multiplicative (ZMod 2) where
  toFun p := Multiplicative.ofAdd (p 0)
  map_one' := rfl
  map_mul' := by
    have h : ∀ p q : Equiv.Perm (Fin 2), (p * q) 0 = p 0 + q 0 := by decide
    exact fun p q => congrArg Multiplicative.ofAdd (h p q)

/-- The action on the two sheets gives a mod-two character on framed loops. -/
def monodromyCharacter (s : SpinLift V) (a : PositiveFrame V) : SpinCharacter (PositiveFrame V) a :=
  permFinTwoCharacter.comp ((s.fiberLabels a).permCongrHom.toMonoidHom.comp
    (s.covering.monodromyPerm a))

/-- The actual lifted-loop monodromy, written as a bit. -/
def monodromyBit (s : SpinLift V) (a : PositiveFrame V)
    (γ : FundamentalGroup (PositiveFrame V) a) : ZMod 2 :=
  (s.monodromyCharacter a γ).toAdd

/-- Bit one exchanges the sheets, independently of the choice of sheet labels. -/
theorem monodromyBit_eq_one_iff (s : SpinLift V) (a : PositiveFrame V)
    (γ : FundamentalGroup (PositiveFrame V) a) :
    s.monodromyBit a γ = 1 ↔ ∀ u, s.covering.monodromy γ u ≠ u := by
  have h : ∀ p : Equiv.Perm (Fin 2), p 0 = 1 ↔ ∀ i, p i ≠ i := by decide
  change ((s.fiberLabels a).permCongrHom (s.covering.monodromyPerm a γ)) 0 = 1 ↔ _
  rw [h]
  let e := s.fiberLabels a
  constructor
  · intro hs u hu
    apply hs (e u)
    change e (s.covering.monodromy γ (e.symm (e u))) = e u
    rw [e.symm_apply_apply, hu]
  · intro hs i hi
    apply hs (e.symm i)
    apply e.injective
    change e (s.covering.monodromy γ (e.symm i)) = i at hi
    exact hi.trans (e.apply_symm_apply i).symm

end SpinLift

/-- A based loop in the positive frame bundle whose host projection represents
the weight after transport to the auxiliary basepoint. -/
structure FramedWeightLoop (S : SpinCase) where
  frame : PositiveFrame S.host
  loop : Path frame frame
  basePath : Path frame.point S.basepoint
  represents : FundamentalGroup.fundamentalGroupMulEquivOfPath basePath
    (FundamentalGroup.map PositiveFrame.projection frame (FundamentalGroup.fromPath ⟦loop⟧)) ∈ S.weight

namespace FramedWeightLoop

variable {S : SpinCase}

def coreClass (L : FramedWeightLoop S) : FundamentalGroup S.host.Carrier S.basepoint :=
  FundamentalGroup.fundamentalGroupMulEquivOfPath L.basePath
    (FundamentalGroup.map PositiveFrame.projection L.frame (FundamentalGroup.fromPath ⟦L.loop⟧))

theorem coreClass_normallyGenerates (L : FramedWeightLoop S) :
    Subgroup.normalClosure {L.coreClass} = ⊤ :=
  S.normalClosure_eq_top_of_mem_weight L.represents

def monodromyBit (L : FramedWeightLoop S) (s : SpinLift S.host) : ZMod 2 :=
  s.monodromyBit L.frame (FundamentalGroup.fromPath ⟦L.loop⟧)

def evaluate (L : FramedWeightLoop S) (α : SpinCharacter S.host.Carrier S.basepoint) : ZMod 2 :=
  (α L.coreClass).toAdd

theorem evaluate_eq_of_mem_weight (L : FramedWeightLoop S)
    (α : SpinCharacter S.host.Carrier S.basepoint)
    {g : FundamentalGroup S.host.Carrier S.basepoint} (hg : g ∈ S.weight) :
    L.evaluate α = (α g).toAdd := by
  obtain ⟨a, _, horbit⟩ := S.isWeight
  have hL : L.coreClass ∈ conjugateOrInverseOrbit a := horbit ▸ L.represents
  rw [horbit] at hg
  exact (character_eq_of_mem_orbit α hL).trans (character_eq_of_mem_orbit α hg).symm

end FramedWeightLoop

/-- The unique framing label passing the test `m + j = 1`. The reference
framing has label zero and its full normal turn has label one. -/
def spinFramingLabel (m : ZMod 2) : ZMod 2 := 1 - m

theorem spinFraming_iff_eq_label (m j : ZMod 2) :
    m + j = 1 ↔ j = spinFramingLabel m := by
  rw [spinFramingLabel, eq_sub_iff_add_eq, add_comm j m]

theorem existsUnique_spinFramingLabel (m : ZMod 2) : ∃! j, m + j = 1 :=
  ⟨spinFramingLabel m, (spinFraming_iff_eq_label _ _).mpr rfl,
    fun j hj => (spinFraming_iff_eq_label _ j).mp hj⟩

private theorem spinFramingLabel_add : ∀ m d, spinFramingLabel (m + d) = spinFramingLabel m + d :=
  by decide

/-- If the geometric twist adds the character evaluation to monodromy, the
selected framing label changes by the same evaluation. -/
theorem FramedWeightLoop.spinFramingLabel_of_twist {S : SpinCase} (L : FramedWeightLoop S)
    (α : SpinCharacter S.host.Carrier S.basepoint) (s' : SpinLift S.host)
    (hTwist : L.monodromyBit s' = L.monodromyBit S.spin + L.evaluate α) :
    spinFramingLabel (L.monodromyBit s') = spinFramingLabel (L.monodromyBit S.spin) + L.evaluate α := by
  rw [hTwist, spinFramingLabel_add]

section Product

variable {P : Type*} [TopologicalSpace P]

/-- Reduction modulo two of winding in the circle factor of the product. -/
def circleFactorSpinCharacter (p : P) : SpinCharacter (Circle × P) (1, p) :=
  ((Int.castAddHom (ZMod 2)).toMultiplicative.comp fundamentalGroupCircleEquivInt.toMonoidHom).comp
    ((MonoidHom.fst _ _).comp (fundamentalGroupProdEquiv (1 : Circle) p).toMonoidHom)

@[simp] theorem circleFactorSpinCharacter_eval (p : P) :
    (circleFactorSpinCharacter p (circleFactorClass p)).toAdd = 1 := by
  simp [circleFactorSpinCharacter, circleFactorClass]

/-- Arithmetic for the bounding reference bit one on either product. Addition
of the circle character evaluation changes the selected label from zero to one.
The test applies to any second factor, including those with nontrivial π₁. -/
theorem productCircle_referenceFramingLabels (p : P) :
    spinFramingLabel 1 = 0 ∧
    spinFramingLabel (1 + (circleFactorSpinCharacter p (circleFactorClass p)).toAdd) = 1 := by
  rw [circleFactorSpinCharacter_eval]
  decide

end Product

end SmoothPoincare.Master3
