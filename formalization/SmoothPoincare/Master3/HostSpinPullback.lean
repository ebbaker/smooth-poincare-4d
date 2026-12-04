import SmoothPoincare.Master3.CoverPullback
import SmoothPoincare.Master3.CapFramingChoice
import DifferentialGeometry.Topology.LocallyPathConnected

/-!
# Pulling the host spin cover back to the cap boundary frames

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The inputs are §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`), the F3-M2 boundary comparison and the extending-label
theorem, with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49` and DifferentialGeometry
`788efe978944`.

For a supplied boundary frame map, the host spin cover pulls back to a
two-sheeted covering. The vertical normalization makes this pullback
connected and lets us apply the cap criterion to it.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.Master3.Cap

open SpinFour CircleTube

variable {V : ConnectedClosedOrientedManifold.{0} 4}
variable (s : SpinLift V) (f : C(Boundary × SpinRotation, PositiveFrame V))

/-- Pullback of the specified host spin cover over the boundary frame map. -/
abbrev HostSpinPullback := {w : (Boundary × SpinRotation) × s.Total // s.projection w.2 = f w.1}

namespace HostSpinPullback

/-- Projection to the full cap boundary frame space. -/
def projection : C(HostSpinPullback s f, Boundary × SpinRotation) :=
  ⟨fun w => w.1.1, continuous_fst.comp continuous_subtype_val⟩

/-- The commuting map to the specified host spin lift. -/
def lift : C(HostSpinPullback s f, s.Total) :=
  ⟨fun w => w.1.2, continuous_snd.comp continuous_subtype_val⟩

theorem lift_commutes (w : HostSpinPullback s f) : s.projection (lift s f w) = f (projection s f w) :=
  w.2

/-- Over a fixed boundary frame the second coordinate identifies the pullback
fibre with the corresponding fibre of the host cover. -/
def fiberEquiv (b : Boundary × SpinRotation) :
    (projection s f ⁻¹' {b}) ≃ (s.projection ⁻¹' {f b}) :=
  CoverPullback.graphFiberEquiv f b

theorem twoSheets (b : Boundary × SpinRotation) : Nat.card (projection s f ⁻¹' {b}) = 2 :=
  (Nat.card_congr (fiberEquiv s f b)).trans (s.twoSheets (f b))

theorem lift_injOn (b : Boundary × SpinRotation) : Set.InjOn (lift s f) (projection s f ⁻¹' {b}) := by
  intro u hu v hv h
  exact Subtype.ext (Prod.ext (hu.trans hv.symm) h)

/-- An evenly covered host neighbourhood pulls back to an evenly covered
neighbourhood of each boundary frame. -/
theorem covering : IsCoveringMap (projection s f) :=
  CoverPullback.graphCovering f s.covering

private theorem boundaryFrames_locallyPathConnectedSpace : LocallyPathConnectedSpace (Boundary × SpinRotation) := by
  let : LocallyPathConnectedSpace Circle :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 1)) Circle
  let : LocallyPathConnectedSpace SphereTwo :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 2)) SphereTwo
  let : LocallyPathConnectedSpace SphereThree :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 3)) SphereThree
  let : LocallyPathConnectedSpace UnitQuaternion :=
    unitQuaternionHomeomorphSphereThree.isOpenEmbedding.locallyPathConnectedSpace
  let : LocallyPathConnectedSpace SpinRotation :=
    (isCoveringMap_rotationProjection.isQuotientMap rotationProjection_surjective).locallyPathConnectedSpace
  infer_instance

/-- The pullback is locally path connected because its projection is a local
homeomorphism to the locally path-connected boundary frame space. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (HostSpinPullback s f) := by
  let : LocallyPathConnectedSpace (Boundary × SpinRotation) := boundaryFrames_locallyPathConnectedSpace
  have hLocal := (covering s f).isLocalHomeomorph
  choose chart hSource _ using hLocal
  refine locallyPathConnectedSpace_of_openCover (fun x => (chart x).source)
    (fun x => (chart x).open_source) (fun x => ⟨x, hSource x⟩) ?_
  intro x
  exact ((chart x).open_target.isOpenEmbedding_subtypeVal.comp
    (chart x).toHomeomorphSourceTarget.isOpenEmbedding).locallyPathConnectedSpace

private theorem boundaryFrames_pathConnectedSpace : PathConnectedSpace (Boundary × SpinRotation) := by
  let : SimplyConnectedSpace SpinPair := spinPair_simplyConnected
  let : PathConnectedSpace SpinRotation :=
    rotationProjection_surjective.pathConnectedSpace continuous_rotationProjection
  infer_instance

/-- The normalized vertical loop lifts to a path between the two reference
sheets. Path lifting from every point to that fibre then joins the pullback. -/
theorem pathConnectedSpace (p : SphereTwo)
    (hVertical : (((Path.refl ((1 : Circle), p)).prod fullTurn).map f.continuous).Homotopic
      (normalFrameTurn (f ((1, p), rotationProjection 1)))) : PathConnectedSpace (HostSpinPullback s f) := by
  let : PathConnectedSpace (Boundary × SpinRotation) := boundaryFrames_pathConnectedSpace
  let b := (((1 : Circle), p), rotationProjection 1)
  let vertical : Path b b := (Path.refl ((1 : Circle), p)).prod fullTurn
  let hostVertical := vertical.map f.continuous
  have hClass : FundamentalGroup.fromPath ⟦hostVertical⟧ =
      FundamentalGroup.fromPath ⟦normalFrameTurn (f b)⟧ := Quotient.sound hVertical
  have hBit : s.monodromyBit (f b) (FundamentalGroup.fromPath ⟦hostVertical⟧) = 1 :=
    hClass.symm ▸ s.normalFrameTurn_monodromyBit_eq_one (f b)
  obtain ⟨u, v, _, hAll⟩ := Nat.card_eq_two_iff.mp (s.twoSheets (f b))
  let w := s.covering.monodromy ⟦hostVertical⟧ u
  have hMoves : w ≠ u := (s.monodromyBit_eq_one_iff _ _).mp hBit u
  have hEither (x : s.projection ⁻¹' {f b}) : x = u ∨ x = v := by
    have h : x ∈ ({u, v} : Set (s.projection ⁻¹' {f b})) := hAll.symm ▸ mem_univ x
    simpa only [mem_insert_iff, mem_singleton_iff] using h
  have hw : w = v := (hEither w).resolve_left hMoves
  let point (x : s.projection ⁻¹' {f b}) : HostSpinPullback s f := ⟨(b, x), x.2⟩
  let startEquation : hostVertical 0 = s.projection u := hostVertical.source.trans u.2.symm
  let hostPath := s.covering.liftPath hostVertical u startEquation
  let turn : Path (point u) (point w) :=
    { toFun := fun t => ⟨(vertical t, hostPath t), congrFun (s.covering.liftPath_lifts _ _ _) t⟩
      continuous_toFun := (vertical.continuous.prodMk hostPath.continuous).subtype_mk _
      source' := Subtype.ext (Prod.ext vertical.source (s.covering.liftPath_zero _ _ _))
      target' := Subtype.ext (Prod.ext vertical.target rfl) }
  have hJoinFibre (x : projection s f ⁻¹' {b}) : Joined (point u) x.1 := by
    let sheet := fiberEquiv s f b x
    have hx : point sheet = x.1 := congrArg Subtype.val ((fiberEquiv s f b).symm_apply_apply x)
    rw [← hx]
    rcases hEither sheet with h | h
    · rw [h]
    · rw [h, ← hw]
      exact ⟨turn⟩
  have hJoin (x : HostSpinPullback s f) : Joined (point u) x := by
    let δ := PathConnectedSpace.somePath (projection s f x) b
    let q := Path.Homotopic.Quotient.mk δ
    let x₀ : projection s f ⁻¹' {projection s f x} := ⟨x, rfl⟩
    let y := (covering s f).monodromy q x₀
    exact (hJoinFibre y).trans ⟨((covering s f).liftPathQuotient q x₀).out.symm⟩
  exact ⟨⟨point u⟩, fun x y => (hJoin x).symm.trans (hJoin y)⟩

/-- With only the boundary frame map and the vertical normalization supplied,
its canonical host pullback matches the cap exactly for meridian bit one. -/
theorem matchesCap_iff_hostMeridianBit (p : SphereTwo)
    (hVertical : (((Path.refl ((1 : Circle), p)).prod fullTurn).map f.continuous).Homotopic
      (normalFrameTurn (f ((1, p), rotationProjection 1)))) :
    (∃ H : HostSpinPullback s f ≃ₜ Boundary × SpinPair, boundaryProjection ∘ H = projection s f) ↔
      s.monodromyBit (f ((1, p), rotationProjection 1))
        (FundamentalGroup.fromPath ⟦(framedMeridian p).map f.continuous⟧) = 1 := by
  let : LocallyPathConnectedSpace (HostSpinPullback s f) := locallyPathConnectedSpace s f
  let : PathConnectedSpace (HostSpinPullback s f) := pathConnectedSpace s f p hVertical
  exact exists_boundarySpinHomeomorph_iff_hostMeridianBit s f (covering s f) p (twoSheets s f _)
    (lift s f) (lift_commutes s f) (lift_injOn s f _) hVertical

end HostSpinPullback

/-- The canonical comparison cover requires no supplied total space or cover
map. The radial-family and vertical hypotheses refer to the actual paths. -/
def FramingComparison.ofHostPullback {S : SpinCase} (L : FramedWeightLoop S) (s : SpinLift S.host)
    (f : C(Boundary × SpinRotation, PositiveFrame S.host)) (p : SphereTwo)
    (hVertical : (((Path.refl ((1 : Circle), p)).prod fullTurn).map f.continuous).Homotopic
      (normalFrameTurn (f ((1, p), rotationProjection 1))))
    (frames : C(Circle × unitInterval, PositiveFrame S.host))
    (hCoreFrame : frames (1, 0) = L.frame)
    (hCore : ((radialFrameLoop frames 0).cast hCoreFrame.symm hCoreFrame.symm).Homotopic L.loop)
    (hMeridianFrame : frames (1, 1) = f ((1, p), rotationProjection 1))
    (hMeridian : ((radialFrameLoop frames 1).cast hMeridianFrame.symm hMeridianFrame.symm).Homotopic
      ((framedMeridian p).map f.continuous)) : FramingComparison L s (HostSpinPullback s f) where
  boundaryFrameMap := f
  spherePoint := p
  projection := HostSpinPullback.projection s f
  covering := HostSpinPullback.covering s f
  twoSheets := HostSpinPullback.twoSheets s f _
  coverMap := HostSpinPullback.lift s f
  coverMap_commutes := HostSpinPullback.lift_commutes s f
  coverMap_injOn := HostSpinPullback.lift_injOn s f _
  vertical_homotopic := hVertical
  radialFrames := frames
  coreFrame := hCoreFrame
  core_homotopic := hCore
  meridianFrame := hMeridianFrame
  meridian_homotopic := hMeridian

end SmoothPoincare.Master3.Cap
