import SmoothPoincare.Master3.HostBoundaryComparison
import SmoothPoincare.Master3.TubeRadialComparison

/-!
# The extending cap label for two supplied boundary framings

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The inputs are §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`), the F3-M2 cap comparison and the full normal turn,
with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49` and DifferentialGeometry
`788efe978944`.

Each boundary map and commuting cover map are supplied, together with an
annulus of host frames whose ends identify the mapped meridian and the
marked core path. Matching means a covering homeomorphism over the full
cap boundary frame space.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Set
open scoped ContinuousMap

namespace SmoothPoincare.Master3.Cap

open SpinFour CircleTube

variable {S : SpinCase}

/-- The comparison cover and radial path data for one candidate framing of a
marked core. The two end identifications compare actual positive-frame paths. -/
structure FramingComparison (L : FramedWeightLoop S) (s : SpinLift S.host)
    (E : Type*) [TopologicalSpace E] where
  boundaryFrameMap : C(Boundary × SpinRotation, PositiveFrame S.host)
  spherePoint : SphereTwo
  projection : E → Boundary × SpinRotation
  covering : IsCoveringMap projection
  twoSheets : Nat.card (projection ⁻¹' {((1, spherePoint), rotationProjection 1)}) = 2
  coverMap : C(E, s.Total)
  coverMap_commutes : ∀ e, s.projection (coverMap e) = boundaryFrameMap (projection e)
  coverMap_injOn : Set.InjOn coverMap (projection ⁻¹' {((1, spherePoint), rotationProjection 1)})
  vertical_homotopic :
    (((Path.refl ((1 : Circle), spherePoint)).prod fullTurn).map boundaryFrameMap.continuous).Homotopic
      (normalFrameTurn (boundaryFrameMap ((1, spherePoint), rotationProjection 1)))
  radialFrames : C(Circle × unitInterval, PositiveFrame S.host)
  coreFrame : radialFrames (1, 0) = L.frame
  core_homotopic :
    ((radialFrameLoop radialFrames 0).cast coreFrame.symm coreFrame.symm).Homotopic L.loop
  meridianFrame : radialFrames (1, 1) = boundaryFrameMap ((1, spherePoint), rotationProjection 1)
  meridian_homotopic :
    ((radialFrameLoop radialFrames 1).cast meridianFrame.symm meridianFrame.symm).Homotopic
      ((framedMeridian spherePoint).map boundaryFrameMap.continuous)

variable {L : FramedWeightLoop S} {s : SpinLift S.host}
variable {E : Type*} [TopologicalSpace E]

/-- An isomorphism with the restriction of the cap cover, over the identity
of the full boundary frame space. -/
def FramingComparison.MatchesCap (D : FramingComparison L s E) : Prop :=
  ∃ H : E ≃ₜ Boundary × SpinPair, boundaryProjection ∘ H = D.projection

private theorem monodromyBit_eq_of_cast_homotopic {a b : PositiveFrame S.host}
    (h : a = b) (γ : Path a a) (δ : Path b b) (hPath : (γ.cast h.symm h.symm).Homotopic δ) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) =
      s.monodromyBit b (FundamentalGroup.fromPath ⟦δ⟧) := by
  subst b
  exact congrArg (fun c => s.monodromyBit a (FundamentalGroup.fromPath c))
    (Quotient.sound hPath)

/-- The cap test can be read on the marked core once its frame path and the
mapped cap meridian are identified at the ends of the radial family. -/
theorem FramingComparison.matchesCap_iff_coreBit
    [PathConnectedSpace E] [LocallyPathConnectedSpace E] (D : FramingComparison L s E) :
    D.MatchesCap ↔ L.monodromyBit s = 1 := by
  have hCore := monodromyBit_eq_of_cast_homotopic (s := s) D.coreFrame _ _ D.core_homotopic
  have hMeridian := monodromyBit_eq_of_cast_homotopic (s := s)
    D.meridianFrame _ _ D.meridian_homotopic
  have hBit := hMeridian.symm.trans ((radialFrameLoop_monodromyBit D.radialFrames s).symm.trans hCore)
  exact (exists_boundarySpinHomeomorph_iff_hostMeridianBit s D.boundaryFrameMap D.covering
    D.spherePoint D.twoSheets D.coverMap D.coverMap_commutes D.coverMap_injOn
    D.vertical_homotopic).trans (congrArg (fun m => m = (1 : ZMod 2)) hBit).to_iff

variable {F : Type*} [TopologicalSpace F]

/-- The reference framing has label zero, and the full turn of the same
marked core has label one. -/
def matchesLabel (reference : FramingComparison L s E)
    (turned : FramingComparison L.normalTurn s F) (j : ZMod 2) : Prop :=
  (j = 0 ∧ reference.MatchesCap) ∨ (j = 1 ∧ turned.MatchesCap)

variable [PathConnectedSpace E] [LocallyPathConnectedSpace E]
variable [PathConnectedSpace F] [LocallyPathConnectedSpace F]

/-- The supplied reference or turned cap comparison matches precisely at the
label selected by the reference core spin bit. -/
theorem matchesLabel_iff_eq_spinFramingLabel
    (reference : FramingComparison L s E) (turned : FramingComparison L.normalTurn s F)
    (j : ZMod 2) : matchesLabel reference turned j ↔ j = spinFramingLabel (L.monodromyBit s) := by
  rw [matchesLabel, reference.matchesCap_iff_coreBit, turned.matchesCap_iff_coreBit,
    L.normalTurn_monodromyBit_eq_add_one, ← spinFraming_iff_eq_label]
  exact (by decide : ∀ m k : ZMod 2,
    (k = 0 ∧ m = 1) ∨ (k = 1 ∧ m + 1 = 1) ↔ m + k = 1) _ _

/-- Exactly one of the supplied reference and turned comparisons matches the
cap restriction. -/
theorem existsUnique_matchingLabel (reference : FramingComparison L s E)
    (turned : FramingComparison L.normalTurn s F) : ∃! j, matchesLabel reference turned j :=
  ⟨spinFramingLabel (L.monodromyBit s), (matchesLabel_iff_eq_spinFramingLabel reference turned _).mpr rfl,
    fun j hj => (matchesLabel_iff_eq_spinFramingLabel reference turned j).mp hj⟩

end SmoothPoincare.Master3.Cap
