import SmoothPoincare.Master3.BeltExteriorReturn
import SmoothPoincare.Master3.MarkedTurnTransport
import DifferentialGeometry.Topology.FundamentalGroup.HomotopyEquiv
import DifferentialGeometry.Topology.Manifold.Homeomorph.Transport
import DifferentialGeometry.Topology.Manifold.OrientationDiffeomorphTransport

/-!
# Returning the chosen marked spin host

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The inputs are §3 of the third master at `0903a26a`, the chosen topological
return from `BeltExteriorReturn`, Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`
and DifferentialGeometry `788efe978944`.

The return homeomorphism pulls back the host smooth structure, its orientation,
the specified spin cover and the full weight orbit. The spin marking uses
the derivative of that same return map. The construction is relative to these
choices of return and spin cover.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Manifold Set CategoryTheory
open scoped ContinuousMap ContDiff Manifold

namespace SmoothPoincare.Master3

local notation "E₄" => EuclideanSpace ℝ (Fin 4)

namespace PositiveFrame

variable {V W : ConnectedClosedOrientedManifold.{0} 4}
variable (f : V.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ W.Carrier)
variable (hf : f.preservesOrientation V.orientation W.orientation)

private def derivativeMap (a : PositiveFrame V) : PositiveFrame W where
  point := f a.point
  basis := a.basis.map (f.mfderivToContinuousLinearEquiv (by simp) a.point).toLinearEquiv
  positive := by rw [Module.Basis.orientation_map, a.positive, hf]

private theorem derivativeMap_columns (a : PositiveFrame V) (i : Fin 4) :
    (derivativeMap f hf a).columns i = tangentMap (𝓡 4) (𝓡 4) f (a.columns i) := by
  change (⟨f a.point, (a.basis.map (f.mfderivToContinuousLinearEquiv (by simp) a.point).toLinearEquiv) i⟩ :
    TangentBundle (𝓡 4) W.Carrier) = _
  rw [Module.Basis.map_apply]
  rfl

private theorem derivativeMap_continuous : Continuous (derivativeMap f hf) := by
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro i
  exact ((f.contMDiff.continuous_tangentMap (by simp)).comp
    ((continuous_apply i).comp PositiveFrame.continuous_columns)).congr
      (fun a => (derivativeMap_columns f hf a i).symm)

private theorem derivativeMap_symm_apply (a : PositiveFrame V) :
    derivativeMap f.symm (Diffeomorph.preservesOrientation_symm hf) (derivativeMap f hf a) = a := by
  apply columns_injective
  funext i
  rw [derivativeMap_columns, derivativeMap_columns,
    ← tangentMap_comp_at _ (f.symm.mdifferentiable (by simp) _) (f.mdifferentiable (by simp) _)]
  have h : (⇑f.symm ∘ ⇑f) = id := funext f.symm_apply_apply
  rw [h, tangentMap_id]
  rfl

/-- A specified oriented diffeomorphism acts on the entire positive frame
bundle by its actual tangent derivative. -/
def derivativeHomeomorph : PositiveFrame V ≃ₜ PositiveFrame W where
  toFun := derivativeMap f hf
  invFun := derivativeMap f.symm (Diffeomorph.preservesOrientation_symm hf)
  left_inv := derivativeMap_symm_apply f hf
  right_inv := derivativeMap_symm_apply f.symm (Diffeomorph.preservesOrientation_symm hf)
  continuous_toFun := derivativeMap_continuous f hf
  continuous_invFun := derivativeMap_continuous f.symm (Diffeomorph.preservesOrientation_symm hf)

theorem derivativeHomeomorph_columns (a : PositiveFrame V) (i : Fin 4) :
    (derivativeHomeomorph f hf a).columns i = tangentMap (𝓡 4) (𝓡 4) f (a.columns i) :=
  derivativeMap_columns f hf a i

end PositiveFrame

namespace SpinLift

variable {V W : ConnectedClosedOrientedManifold.{0} 4}

/-- Use the same total spin-cover space with its projection transported by the
inverse of the derivative homeomorphism of positive frames. -/
def pullbackByDiffeomorph (s : SpinLift W) (f : V.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ W.Carrier)
    (hf : f.preservesOrientation V.orientation W.orientation) : SpinLift V where
  Total := s.Total
  topology := s.topology
  projection := (PositiveFrame.derivativeHomeomorph f hf).symm ∘ s.projection
  covering := s.covering.homeomorph_comp (PositiveFrame.derivativeHomeomorph f hf).symm
  twoSheets a := by
    let d := PositiveFrame.derivativeHomeomorph f hf
    have h : (d.symm ∘ s.projection) ⁻¹' {a} = s.projection ⁻¹' {d a} := by
      ext u
      change d.symm (s.projection u) = a ↔ s.projection u = d a
      constructor
      · intro hu
        rw [← hu, d.apply_symm_apply]
      · intro hu
        rw [hu, d.symm_apply_apply]
    change Nat.card ((d.symm ∘ s.projection) ⁻¹' {a}) = 2
    rw [h]
    exact s.twoSheets (d a)
  fiberConnected x := by
    let d := PositiveFrame.derivativeHomeomorph f hf
    have h : {u | (d.symm (s.projection u)).point = x} = {u | (s.projection u).point = f x} := by
      ext u
      change f.symm (s.projection u).point = x ↔ (s.projection u).point = f x
      constructor
      · intro hu
        rw [← hu, f.apply_symm_apply]
      · intro hu
        rw [hu, f.symm_apply_apply]
    change IsConnected {u | (d.symm (s.projection u)).point = x}
    rw [h]
    exact s.fiberConnected (f x)

/-- The identity between the chosen total spaces intertwines the projections
over the derivative on every positive tangent column. -/
theorem pullbackByDiffeomorph_columns (s : SpinLift W) (f : V.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ W.Carrier)
    (hf : f.preservesOrientation V.orientation W.orientation) (u : s.Total) (i : Fin 4) :
    (s.projection u).columns i = tangentMap (𝓡 4) (𝓡 4) f
      (((s.pullbackByDiffeomorph f hf).projection u).columns i) := by
  let d := PositiveFrame.derivativeHomeomorph f hf
  change (s.projection u).columns i = tangentMap (𝓡 4) (𝓡 4) f ((d.symm (s.projection u)).columns i)
  rw [← PositiveFrame.derivativeHomeomorph_columns f hf]
  exact congrArg (fun a : PositiveFrame W => a.columns i) (d.apply_symm_apply (s.projection u)).symm

end SpinLift

namespace SpinCase

private theorem exists_preserving_orientation {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [ChartedSpace E₄ X] [ChartedSpace E₄ Y] [IsManifold (𝓡 4) ∞ X] [IsManifold (𝓡 4) ∞ Y]
    (f : X ≃ₘ⟮𝓡 4, 𝓡 4⟯ Y) (O : ManifoldOrientation (𝓡 4) Y 4) :
    ∃ o : ManifoldOrientation (𝓡 4) X 4, f.preservesOrientation o O := by
  obtain ⟨o, ho⟩ := DifferentialGeometry.Topology.Manifold.exists_manifoldOrientation_diffeomorph_map f.symm O
  have hp : f.symm.preservesOrientation O o := by
    let P : Y → Orientation ℝ E₄ (Fin 4) := fun z => Orientation.map (Fin 4)
      (f.symm.mfderivToContinuousLinearEquiv (by simp) z).toLinearEquiv (O.orientation z)
    intro y
    have h := congrFun ho (f.symm y)
    change o.orientation (f.symm y) = P (f (f.symm y)) at h
    change P y = o.orientation (f.symm y)
    exact (congrArg P (f.apply_symm_apply y)).symm.trans h.symm
  exact ⟨o, Diffeomorph.preservesOrientation_symm (f := f.symm) (oM := O) (oN := o) hp⟩

variable (A : SpinCase) {X : Type} [TopologicalSpace X] (F : X ≃ₜ A.host.Carrier)

private abbrev pulledCharts := DifferentialGeometry.Manifold.Homeomorph.pullbackChartedSpace (H := E₄) F

private def pulledDiffeomorph : letI := pulledCharts A F
    X ≃ₘ⟮𝓡 4, 𝓡 4⟯ A.host.Carrier :=
  DifferentialGeometry.Manifold.Homeomorph.pullbackDiffeomorph (I := 𝓡 4) (n := ∞) F

private theorem exists_pullbackOrientation : letI := pulledCharts A F
    letI := DifferentialGeometry.Manifold.Homeomorph.instIsManifoldPullback (I := 𝓡 4) (n := ∞) F
    ∃ o : ManifoldOrientation (𝓡 4) X 4,
      (pulledDiffeomorph A F).preservesOrientation o A.host.orientation := by
  let := pulledCharts A F
  let := DifferentialGeometry.Manifold.Homeomorph.instIsManifoldPullback (I := 𝓡 4) (n := ∞) F
  exact exists_preserving_orientation (pulledDiffeomorph A F) A.host.orientation

private def pulledHost : ConnectedClosedOrientedManifold.{0} 4 where
  Carrier := X
  charts := pulledCharts A F
  smooth := DifferentialGeometry.Manifold.Homeomorph.instIsManifoldPullback (I := 𝓡 4) (n := ∞) F
  hausdorff := F.symm.t2Space
  compact := F.symm.compactSpace
  connected := F.connectedSpace_iff.mpr inferInstance
  orientation := (exists_pullbackOrientation A F).choose

private theorem pulledDiffeomorph_preservesOrientation : letI := pulledCharts A F
    letI := DifferentialGeometry.Manifold.Homeomorph.instIsManifoldPullback (I := 𝓡 4) (n := ∞) F
    (pulledDiffeomorph A F).preservesOrientation (pulledHost A F).orientation A.host.orientation :=
  (exists_pullbackOrientation A F).choose_spec

private def pulledFundamentalGroup :
    FundamentalGroup X (F.symm A.basepoint) ≃* FundamentalGroup A.host.Carrier A.basepoint :=
  fundamentalGroupMulEquivOfHomotopyEquiv F.toHomotopyEquiv (F.symm A.basepoint) A.basepoint
    (F.apply_symm_apply A.basepoint)

private theorem preimage_weightOrbit {G K : Type} [Group G] [Group K] (e : G ≃* K) (w : K) :
    e ⁻¹' conjugateOrInverseOrbit w = conjugateOrInverseOrbit (e.symm w) := by
  ext g
  change (IsConj w (e g) ∨ IsConj w⁻¹ (e g)) ↔ (IsConj (e.symm w) g ∨ IsConj (e.symm w)⁻¹ g)
  constructor
  · rintro (h | h)
    · exact Or.inl (by simpa using e.symm.toMonoidHom.map_isConj h)
    · exact Or.inr (by simpa using e.symm.toMonoidHom.map_isConj h)
  · rintro (h | h)
    · exact Or.inl (by simpa using e.toMonoidHom.map_isConj h)
    · exact Or.inr (by simpa using e.toMonoidHom.map_isConj h)

/-- Pull back the full spin case, retaining its cover over the derivative and
the preimage of its entire conjugacy-and-inversion orbit. -/
def pullbackByHomeomorph : SpinCase where
  host := pulledHost A F
  eulerChar_zero := (DifferentialGeometry.Homology.eulerChar_eq_of_homeomorph ℚ
    (X := TopCat.of X) (Y := TopCat.of A.host.Carrier) F).trans A.eulerChar_zero
  spin := A.spin.pullbackByDiffeomorph (pulledDiffeomorph A F) (pulledDiffeomorph_preservesOrientation A F)
  basepoint := F.symm A.basepoint
  weight := (pulledFundamentalGroup A F) ⁻¹' A.weight
  isWeight := by
    obtain ⟨g, hg, hWeight⟩ := A.isWeight
    let e := pulledFundamentalGroup A F
    refine ⟨e.symm g, ?_, ?_⟩
    · have hPreimage : e ⁻¹' ({g} : Set (FundamentalGroup A.host.Carrier A.basepoint)) = {e.symm g} := by
        ext x
        change e x = g ↔ x = e.symm g
        constructor
        · intro hx; rw [← hx, e.symm_apply_apply]
        · intro hx; rw [hx, e.apply_symm_apply]
      change Subgroup.normalClosure {e.symm g} = ⊤
      rw [← hPreimage, Subgroup.comap_normalClosure, hg, Subgroup.comap_top]
    · change e ⁻¹' A.weight = conjugateOrInverseOrbit (e.symm g)
      rw [hWeight, preimage_weightOrbit]

omit A F in
private theorem map_basing_path {Y : Type} [TopologicalSpace Y] {x b : X}
    (f : C(X,Y)) (p : Path x b) (a : FundamentalGroup X x) :
    FundamentalGroup.map f b (FundamentalGroup.fundamentalGroupMulEquivOfPath p a) =
      FundamentalGroup.fundamentalGroupMulEquivOfPath (p.map f.continuous) (FundamentalGroup.map f x a) := by
  let i := (Groupoid.isoEquivHom (FundamentalGroupoid.mk x) (FundamentalGroupoid.mk b)).symm
    (Path.Homotopic.Quotient.mk p)
  let j := (Groupoid.isoEquivHom (FundamentalGroupoid.mk (f x)) (FundamentalGroupoid.mk (f b))).symm
    (Path.Homotopic.Quotient.mk (p.map f.continuous))
  have hIso : (FundamentalGroupoid.map f).mapIso i = j := Iso.ext (by rfl)
  change (FundamentalGroupoid.map f).map (i.conj a) = j.conj ((FundamentalGroupoid.map f).map a)
  rw [Functor.map_conj, hIso]
  rfl

omit A F in
private theorem mapOfEq_basing_circle {Y : Type} [TopologicalSpace Y] {b : X} {b' : Y}
    (f : C(X,Y)) (c : C(Circle,X)) (h : f b = b') (p : Path (c 1) b) (a : FundamentalGroup Circle (1 : Circle)) :
    FundamentalGroup.mapOfEq f h
        (FundamentalGroup.fundamentalGroupMulEquivOfPath p (FundamentalGroup.map c 1 a)) =
      FundamentalGroup.fundamentalGroupMulEquivOfPath ((p.map f.continuous).cast rfl h.symm)
        (FundamentalGroup.map (f.comp c) 1 a) := by
  subst b'
  rw [FundamentalGroup.mapOfEq_apply, Path.Homotopic.Quotient.cast_rfl_rfl, Path.cast_rfl_rfl]
  change FundamentalGroup.map f b (FundamentalGroup.fundamentalGroupMulEquivOfPath p
    (FundamentalGroup.map c 1 a)) = _
  rw [map_basing_path]
  apply congrArg (FundamentalGroup.fundamentalGroupMulEquivOfPath (p.map f.continuous))
  exact (Path.Homotopic.Quotient.map_comp (p := a)).symm

/-- The full free-circle marking transports through the return homeomorphism,
independently of the basing path used to read either weight class. -/
theorem pullbackByHomeomorph_marksCircle (c : C(Circle,X)) : (A.pullbackByHomeomorph F).marksCircle c ↔
    A.marksCircle ((F : C(X,A.host.Carrier)).comp c) := by
  let f : C(X,A.host.Carrier) := F
  let a := fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ))
  let h : f (F.symm A.basepoint) = A.basepoint := F.apply_symm_apply _
  change (∃ p : Path (c 1) (F.symm A.basepoint), FundamentalGroup.mapOfEq f h
      (FundamentalGroup.fundamentalGroupMulEquivOfPath p (FundamentalGroup.map c 1 a)) ∈ A.weight) ↔
    ∃ q : Path ((f.comp c) 1) A.basepoint, FundamentalGroup.fundamentalGroupMulEquivOfPath q
      (FundamentalGroup.map (f.comp c) 1 a) ∈ A.weight
  constructor
  · rintro ⟨p,hp⟩
    exact ⟨(p.map f.continuous).cast rfl h.symm, (mapOfEq_basing_circle f c h p a) ▸ hp⟩
  · rintro ⟨q,hq⟩
    let p : Path (c 1) (F.symm A.basepoint) :=
      (q.map F.symm.continuous).cast (F.symm_apply_apply (c 1)).symm rfl
    have he : (p.map f.continuous).cast rfl h.symm = q :=
      Path.ext (funext fun t => F.apply_symm_apply (q t))
    refine ⟨p,?_⟩
    rw [mapOfEq_basing_circle, he]
    exact hq

/-- The transported case and the original case are equivalent by the same
ambient return, over its derivative and on every marked free loop. -/
theorem pullbackByHomeomorph_equivalent : (A.pullbackByHomeomorph F).Equivalent A := by
  let f := pulledDiffeomorph A F
  let ho := pulledDiffeomorph_preservesOrientation A F
  refine ⟨f, ho, ⟨Homeomorph.refl A.spin.Total, ?_⟩, A.pullbackByHomeomorph_marksCircle F⟩
  exact SpinLift.pullbackByDiffeomorph_columns (V := pulledHost A F) (W := A.host) A.spin f ho

end SpinCase

namespace CircleExterior.Chart

variable {A : SpinCase} (T : Chart A) (h : Cap.Boundary ≃ₜ Cap.Boundary)

/-- Reattach the removed tube to the exterior recovered from the chosen belt. -/
abbrev ReturnedHost := AdjunctionSpace tubeRim (T.reverseTubeRim h)

/-- The return map that agrees with the original inclusion and tube chart on
their respective pieces. -/
def chosenReturnHomeomorph : T.ReturnedHost h ≃ₜ A.host.Carrier := (T.returnHost h).choose

theorem chosenReturnHomeomorph_exterior (x : T.beltExterior h) :
    T.chosenReturnHomeomorph h (adjunctionLower (T.reverseTubeRim h) x) =
      ((T.beltExteriorHomeomorph h).symm x : A.host.Carrier) := (T.returnHost h).choose_spec.1 x

theorem chosenReturnHomeomorph_tube (x : TubeBody) :
    T.chosenReturnHomeomorph h (adjunctionCell tubeRim (T.reverseTubeRim h) x) = T.tubeInHost x :=
  (T.returnHost h).choose_spec.2 x

/-- The case on the returned host uses the smooth structure and specified spin
cover pulled back along the actual piecewise return. -/
def chosenSpinHostReturn : SpinCase := A.pullbackByHomeomorph (T.chosenReturnHomeomorph h)

/-- The piecewise return, with the chosen pulled-back smooth structure. -/
def chosenReturnDiffeomorph : (T.chosenSpinHostReturn h).host.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ A.host.Carrier :=
  SpinCase.pulledDiffeomorph A (T.chosenReturnHomeomorph h)

@[simp] theorem chosenReturnDiffeomorph_apply (x : T.ReturnedHost h) :
    T.chosenReturnDiffeomorph h x = T.chosenReturnHomeomorph h x := rfl

/-- The marked host inverse, with the original spin cover and full weight
orbit transported by the same smooth return map. -/
theorem chosenSpinHostReturn_equivalent : (T.chosenSpinHostReturn h).Equivalent A :=
  A.pullbackByHomeomorph_equivalent (T.chosenReturnHomeomorph h)

/-- The core of the reattached tube with its original circle parameter. -/
def returnedCoreCircle : C(Circle, T.ReturnedHost h) :=
  (⟨_, continuous_adjunctionCell tubeRim (T.reverseTubeRim h)⟩ : C(TubeBody, T.ReturnedHost h)).comp
    ((ContinuousMap.id _).prodMk (.const _ ⟨0, by simp [Metric.mem_closedBall]⟩))

theorem chosenReturnHomeomorph_core :
    ((T.chosenReturnHomeomorph h : C(T.ReturnedHost h,A.host.Carrier)).comp (T.returnedCoreCircle h)) =
      T.param.comp ((ContinuousMap.id Circle).prodMk (.const _ 0)) :=
  ContinuousMap.ext fun z => T.chosenReturnHomeomorph_tube h (z, ⟨0,by simp [Metric.mem_closedBall]⟩)

/-- The actual reattached tube core represents the full transported marking. -/
theorem chosenSpinHostReturn_marksCore : (T.chosenSpinHostReturn h).marksCircle (T.returnedCoreCircle h) := by
  apply (A.pullbackByHomeomorph_marksCircle (T.chosenReturnHomeomorph h) (T.returnedCoreCircle h)).mpr
  rw [T.chosenReturnHomeomorph_core h]
  exact T.marked

end CircleExterior.Chart

end SmoothPoincare.Master3
