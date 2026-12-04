import SmoothPoincare.Master3.CapCoverComparison
import SmoothPoincare.Master3.CapBoundary

/-!
# Testing a boundary spin cover on the moving meridian

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The input is §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`), with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`.
-/

set_option autoImplicit false

noncomputable section

open Set
open scoped ContinuousMap

namespace SmoothPoincare.Master3

variable {X E F : Type*} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace F]

private def twoSheetLabels {p : E → X} {x : X} (h : Nat.card (p ⁻¹' {x}) = 2) :
    (p ⁻¹' {x}) ≃ Fin 2 :=
  (Nat.equivFinOfCardPos (by rw [h]; decide)).trans (finCongr h)

private def finTwoPermutationCharacter : Equiv.Perm (Fin 2) →* Multiplicative (ZMod 2) where
  toFun p := Multiplicative.ofAdd (p 0)
  map_one' := rfl
  map_mul' := by
    have h : ∀ p q : Equiv.Perm (Fin 2), (p * q) 0 = p 0 + q 0 := by decide
    exact fun p q => congrArg Multiplicative.ofAdd (h p q)

/-- The monodromy character of a covering with two sheets at the marked point. -/
def twoSheetCharacter {p : E → X} (hp : IsCoveringMap p) {x : X}
    (h : Nat.card (p ⁻¹' {x}) = 2) : SpinCharacter X x :=
  finTwoPermutationCharacter.comp ((twoSheetLabels h).permCongrHom.toMonoidHom.comp
    (hp.monodromyPerm x))

/-- The nonzero character value detects the movement of either chosen sheet. -/
theorem twoSheetCharacter_nonzero_iff_moves {p : E → X} (hp : IsCoveringMap p) {x : X}
    (h : Nat.card (p ⁻¹' {x}) = 2) (g : FundamentalGroup X x) (u : p ⁻¹' {x}) :
    (twoSheetCharacter hp h g).toAdd = 1 ↔ hp.monodromy g u ≠ u := by
  let e := twoSheetLabels h
  have test : ∀ (p : Equiv.Perm (Fin 2)) (i : Fin 2), p 0 = 1 ↔ p i ≠ i := by decide
  change (e.permCongrHom (hp.monodromyPerm x g)) 0 = 1 ↔ _
  rw [test _ (e u)]
  change e (hp.monodromy g (e.symm (e u))) ≠ e u ↔ _
  rw [e.symm_apply_apply]
  exact e.injective.ne_iff

/-- Equality of the deck characters of two two-sheeted covers is equivalent
to equality of their based monodromy stabilizers. -/
theorem twoSheetCharacter_eq_iff_same_fixed {p : E → X} {q : F → X}
    (hp : IsCoveringMap p) (hq : IsCoveringMap q) {x : X}
    (hpTwo : Nat.card (p ⁻¹' {x}) = 2) (hqTwo : Nat.card (q ⁻¹' {x}) = 2)
    (u : p ⁻¹' {x}) (v : q ⁻¹' {x}) (g : FundamentalGroup X x) :
    twoSheetCharacter hp hpTwo g = twoSheetCharacter hq hqTwo g ↔
      (hp.monodromy g u = u ↔ hq.monodromy g v = v) := by
  have eqIff : ∀ a b : ZMod 2, a = b ↔ (a = 1 ↔ b = 1) := by decide
  rw [← Multiplicative.toAdd.injective.eq_iff, eqIff,
    twoSheetCharacter_nonzero_iff_moves hp hpTwo g u,
    twoSheetCharacter_nonzero_iff_moves hq hqTwo g v, not_iff_not]

private abbrev mapCoverFiber {p : E → X} {q : F → X} {x : X}
    (H : E → F) (hH : q ∘ H = p) (u : p ⁻¹' {x}) : q ⁻¹' {x} :=
  ⟨H u.1, (congrFun hH u.1).trans u.2⟩

private theorem mapCoverFiber_monodromy {p : E → X} {q : F → X}
    (hp : IsCoveringMap p) (hq : IsCoveringMap q) {x : X}
    (H : C(E, F)) (hH : q ∘ H = p) (g : FundamentalGroup X x) (u : p ⁻¹' {x}) :
    hq.monodromy g (mapCoverFiber H hH u) = mapCoverFiber H hH (hp.monodromy g u) := by
  apply hq.monodromy_eq_of_map_eq ((hp.liftPathQuotient g u).map H)
  rw [← Path.Homotopic.Quotient.map_comp]
  have hcomp : (⟨q, hq.continuous⟩ : C(F, X)).comp H = ⟨p, hp.continuous⟩ :=
    ContinuousMap.ext (congrFun hH)
  have hMap :
      (hp.liftPathQuotient g u).map ((⟨q, hq.continuous⟩ : C(F, X)).comp H) ≍
        (hp.liftPathQuotient g u).map (⟨p, hp.continuous⟩ : C(E, X)) := by
    rw [hcomp]
  exact eq_of_heq (hMap.trans ((heq_of_eq (hp.map_liftPathQuotient g u)).trans
    ((Path.Homotopic.Quotient.cast_heq _ _).trans
      (Path.Homotopic.Quotient.cast_heq _ _).symm)))

/-- A homeomorphism of covering spaces over the identity preserves the
monodromy stabilizer of each sheet that it matches. -/
private theorem coveringHomeomorph_fixed_iff {p : E → X} {q : F → X}
    (hp : IsCoveringMap p) (hq : IsCoveringMap q) {x : X}
    (H : E ≃ₜ F) (hH : q ∘ H = p) (g : FundamentalGroup X x) (u : p ⁻¹' {x}) :
    hp.monodromy g u = u ↔ hq.monodromy g (mapCoverFiber H hH u) = mapCoverFiber H hH u := by
  have h : hq.monodromy g (mapCoverFiber H hH u) = mapCoverFiber H hH (hp.monodromy g u) :=
    mapCoverFiber_monodromy hp hq (⟨H, H.continuous⟩ : C(E, F)) hH g u
  rw [h]
  exact (Function.Injective.eq_iff (f := mapCoverFiber H hH) fun a b he =>
    Subtype.ext (H.injective (congrArg Subtype.val he))).symm

/-- When two generators determine the mod-two characters of the base, two
two-sheeted covers that both exchange sheets on the first generator agree
over the base exactly when they both exchange sheets on the second. The
homeomorphism may be required to match specified sheets. -/
theorem exists_pointedSpinCoverHomeomorph_iff_meridian_moves
    [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    [PathConnectedSpace F] [LocallyPathConnectedSpace F]
    {p : E → X} {q : F → X} (hp : IsCoveringMap p) (hq : IsCoveringMap q) {x : X}
    (hpTwo : Nat.card (p ⁻¹' {x}) = 2) (hqTwo : Nat.card (q ⁻¹' {x}) = 2)
    (u : p ⁻¹' {x}) (v : q ⁻¹' {x}) (vertical moving : FundamentalGroup X x)
    (hExt : ∀ χ ψ : SpinCharacter X x,
      χ vertical = ψ vertical → χ moving = ψ moving → χ = ψ)
    (hpVertical : hp.monodromy vertical u ≠ u) (hqVertical : hq.monodromy vertical v ≠ v)
    (hqMoving : hq.monodromy moving v ≠ v) :
    (∃ H : E ≃ₜ F, H u.1 = v.1 ∧ q ∘ H = p) ↔ hp.monodromy moving u ≠ u := by
  constructor
  · rintro ⟨H, hH, hproj⟩
    have hmapped : mapCoverFiber H hproj u = v := Subtype.ext hH
    have hfixed := coveringHomeomorph_fixed_iff hp hq H hproj moving u
    rw [hmapped] at hfixed
    exact fun hf => hqMoving (hfixed.mp hf)
  · intro hpMoving
    have hverticalEq : twoSheetCharacter hp hpTwo vertical = twoSheetCharacter hq hqTwo vertical :=
      (twoSheetCharacter_eq_iff_same_fixed hp hq hpTwo hqTwo u v vertical).mpr
        (iff_of_false hpVertical hqVertical)
    have hmovingEq : twoSheetCharacter hp hpTwo moving = twoSheetCharacter hq hqTwo moving :=
      (twoSheetCharacter_eq_iff_same_fixed hp hq hpTwo hqTwo u v moving).mpr
        (iff_of_false hpMoving hqMoving)
    have hchar := hExt (twoSheetCharacter hp hpTwo) (twoSheetCharacter hq hqTwo)
      hverticalEq hmovingEq
    apply exists_coveringHomeomorph_of_monodromyStabilizers hp hq u.2 v.2
    intro g
    exact (twoSheetCharacter_eq_iff_same_fixed hp hq hpTwo hqTwo u v g).mp (congrFun (congrArg DFunLike.coe hchar) g)

namespace Cap

open DifferentialGeometry.Topology SpinFour

private theorem unitQuaternion_locallyPathConnectedSpace : LocallyPathConnectedSpace UnitQuaternion := by
  let : LocallyPathConnectedSpace SphereThree :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 3)) SphereThree
  exact unitQuaternionHomeomorphSphereThree.isOpenEmbedding.locallyPathConnectedSpace

private theorem boundarySpin_locallyPathConnectedSpace :
    LocallyPathConnectedSpace (Boundary × SpinPair) := by
  let : LocallyPathConnectedSpace Circle :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 1)) Circle
  let : LocallyPathConnectedSpace SphereTwo :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 2)) SphereTwo
  let : LocallyPathConnectedSpace UnitQuaternion := unitQuaternion_locallyPathConnectedSpace
  infer_instance

/-- The moving meridian character gives the pointed comparison with the
restriction of the bounding cap spin cover. The vertical turn is assumed to
exchange sheets in the given cover. -/
theorem exists_pointedBoundarySpinHomeomorph_iff_framedMeridian_moves
    [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    {P : E → Boundary × SpinRotation} (hP : IsCoveringMap P) (p : SphereTwo)
    (hTwo : Nat.card (P ⁻¹' {((1, p), rotationProjection 1)}) = 2)
    (u : P ⁻¹' {((1, p), rotationProjection 1)})
    (hVertical : hP.monodromy (verticalClass p) u ≠ u) :
    (∃ H : E ≃ₜ Boundary × SpinPair, H u.1 = ((1, p), 1) ∧
      boundaryProjection ∘ H = P) ↔ hP.monodromy ⟦framedMeridian p⟧ u ≠ u := by
  let : SimplyConnectedSpace SpinPair := spinPair_simplyConnected
  let : LocallyPathConnectedSpace (Boundary × SpinPair) := boundarySpin_locallyPathConnectedSpace
  exact exists_pointedSpinCoverHomeomorph_iff_meridian_moves hP boundaryProjection_covering hTwo
    (boundaryProjection_twoSheets _) u ⟨((1, p), 1), rfl⟩ (verticalClass p)
    (FundamentalGroup.fromPath ⟦framedMeridian p⟧) (boundaryCharacter_ext p)
    hVertical (boundaryProjection_vertical_moves p) (boundaryProjection_meridian_moves p)

/-- The isomorphism test over the whole boundary can be evaluated on either
sheet of the given cover. -/
theorem exists_boundarySpinHomeomorph_iff_framedMeridian_moves
    [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    {P : E → Boundary × SpinRotation} (hP : IsCoveringMap P) (p : SphereTwo)
    (hTwo : Nat.card (P ⁻¹' {((1, p), rotationProjection 1)}) = 2)
    (u : P ⁻¹' {((1, p), rotationProjection 1)})
    (hVertical : hP.monodromy (verticalClass p) u ≠ u) :
    (∃ H : E ≃ₜ Boundary × SpinPair, boundaryProjection ∘ H = P) ↔
      hP.monodromy ⟦framedMeridian p⟧ u ≠ u := by
  constructor
  · rintro ⟨H, hH⟩
    let v : boundaryProjection ⁻¹' {((1, p), rotationProjection 1)} := ⟨((1, p), 1), rfl⟩
    let g := FundamentalGroup.fromPath ⟦framedMeridian p⟧
    have hbit := (twoSheetCharacter_nonzero_iff_moves boundaryProjection_covering
      (boundaryProjection_twoSheets _) g v).mpr (boundaryProjection_meridian_moves p)
    have hmove := (twoSheetCharacter_nonzero_iff_moves boundaryProjection_covering
      (boundaryProjection_twoSheets _) g (mapCoverFiber H hH u)).mp hbit
    exact hmove ∘ (coveringHomeomorph_fixed_iff hP boundaryProjection_covering H hH g u).mp
  · intro h
    obtain ⟨H, _, hH⟩ :=
      (exists_pointedBoundarySpinHomeomorph_iff_framedMeridian_moves hP p hTwo u hVertical).mpr h
    exact ⟨H, hH⟩

/-- The loop that holds the cap point fixed while turning the fibre once. -/
def capVerticalClass (b : Body) :
    FundamentalGroup (Body × SpinRotation) (b, rotationProjection 1) :=
  FundamentalGroup.fromPath ⟦(Path.refl b).prod fullTurn⟧

/-- The product cap spin projection exchanges sheets on the vertical turn
at every point of the cap. -/
theorem projection_capVertical_moves (b : Body) :
    projection_covering.monodromy (capVerticalClass b)
      (⟨(b, 1), rfl⟩ : projection ⁻¹' {(b, rotationProjection 1)}) ≠ ⟨(b, 1), rfl⟩ := by
  let u : projection ⁻¹' {(b, rotationProjection 1)} := ⟨(b, 1), rfl⟩
  let v : projection ⁻¹' {(b, rotationProjection 1)} :=
    ⟨(b, (-(1 : UnitQuaternion), -(1 : UnitQuaternion))),
      Prod.ext rfl (Subtype.ext (funext (spinAction_neg_pair 1)))⟩
  have hm : projection_covering.monodromy (capVerticalClass b) u = v := by
    apply projection_covering.monodromy_eq_of_map_eq
      (Path.Homotopic.Quotient.mk ((Path.refl b).prod fullTurnLift))
    rfl
  intro h
  have he := congrArg (fun w : projection ⁻¹' {(b, rotationProjection 1)} => w.1.2) (h.symm.trans hm)
  exact fullTurnLift_opposite_endpoints.1 ((fullTurnLift.source.trans he).trans fullTurnLift.target.symm)

private theorem capCharacter_ext (b : Body)
    (χ ψ : SpinCharacter (Body × SpinRotation) (b, rotationProjection 1))
    (h : χ (capVerticalClass b) = ψ (capVerticalClass b)) : χ = ψ := by
  let : ContractibleSpace Disk := Metric.contractibleSpace_closedBall (by norm_num)
  have : Subsingleton (FundamentalGroup Body b) := by
    obtain ⟨d, p⟩ := b
    exact (fundamentalGroupProdEquiv d p).toEquiv.subsingleton_congr.mpr inferInstance
  let e := fundamentalGroupProdEquiv b (rotationProjection 1)
  ext g
  obtain ⟨⟨a, r⟩, rfl⟩ := e.symm.surjective g
  rw [Subsingleton.elim a 1]
  rcases fundamentalGroup_eq_one_or_fullTurn r with hr | hr
  · rw [hr]
    change χ (e.symm 1) = ψ (e.symm 1)
    rw [e.symm.map_one, χ.map_one, ψ.map_one]
  · rw [hr]
    change χ ((fundamentalGroupProdEquiv b (rotationProjection 1)).symm
        (1, FundamentalGroup.fromPath ⟦fullTurn⟧)) =
      ψ ((fundamentalGroupProdEquiv b (rotationProjection 1)).symm
        (1, FundamentalGroup.fromPath ⟦fullTurn⟧))
    rw [fundamentalGroupProdEquiv_symm_apply]
    exact h

/-- A two-sheeted covering of the whole cap frame space with the spin
vertical monodromy agrees with the product spin projection over the
identity, matching the chosen sheet to the positive diagonal unit. -/
theorem exists_pointedCapSpinHomeomorph
    [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    {P : E → Body × SpinRotation} (hP : IsCoveringMap P) (b : Body)
    (hTwo : Nat.card (P ⁻¹' {(b, rotationProjection 1)}) = 2)
    (u : P ⁻¹' {(b, rotationProjection 1)})
    (hVertical : hP.monodromy (capVerticalClass b) u ≠ u) :
    ∃ H : E ≃ₜ Body × SpinPair, H u.1 = (b, 1) ∧ projection ∘ H = P := by
  let : SimplyConnectedSpace SpinPair := spinPair_simplyConnected
  let : ContractibleSpace Disk := Metric.contractibleSpace_closedBall (by norm_num)
  let : LocallyPathConnectedSpace Disk :=
    (convex_closedBall (0 : ℂ) 1).locallyPathConnectedSpace
  let : LocallyPathConnectedSpace SphereTwo :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 2)) SphereTwo
  let : LocallyPathConnectedSpace UnitQuaternion := unitQuaternion_locallyPathConnectedSpace
  exact (exists_pointedSpinCoverHomeomorph_iff_meridian_moves hP projection_covering hTwo
    (projection_twoSheets _) u ⟨(b, 1), rfl⟩ (capVerticalClass b) (capVerticalClass b)
    (fun χ ψ hv _ => capCharacter_ext b χ ψ hv) hVertical
    (projection_capVertical_moves b) (projection_capVertical_moves b)).mpr hVertical

end Cap

end SmoothPoincare.Master3
