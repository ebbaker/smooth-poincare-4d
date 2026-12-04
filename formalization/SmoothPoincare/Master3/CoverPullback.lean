import Mathlib.Topology.Homotopy.Lifting
import DifferentialGeometry.Topology.LocallyPathConnected

/-! # Pullback covers used in the tube and cap comparisons

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
F3-E02 at `0903a26a`. The pullback retains the actual projection and sheet.
-/
set_option autoImplicit false
noncomputable section
open DifferentialGeometry.Topology Set Topology
open scoped ContinuousMap
namespace SmoothPoincare.Master3.CoverPullback

abbrev GraphCover {X Y E : Type*} (p : E → Y) (f : X → Y) :=
  {w : X × E // p w.2 = f w.1}

section Graph

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E]
variable {p : E → Y} (f : C(X,Y))

def graphProjection : C(GraphCover p f, X) :=
  ⟨fun w => w.1.1, continuous_fst.comp continuous_subtype_val⟩

def graphLift : C(GraphCover p f, E) :=
  ⟨fun w => w.1.2, continuous_snd.comp continuous_subtype_val⟩

def graphFiberEquiv (x : X) :
    (graphProjection (p := p) f ⁻¹' {x}) ≃ (p ⁻¹' {f x}) where
  toFun u := ⟨u.1.1.2, u.1.2.trans (congrArg f u.2)⟩
  invFun v := ⟨⟨(x,v.1),v.2⟩,rfl⟩
  left_inv u := Subtype.ext (Subtype.ext (Prod.ext u.2.symm rfl))
  right_inv _ := rfl

theorem graphCovering (hp : IsCoveringMap p) : IsCoveringMap (graphProjection (p := p) f) := by
  intro x
  obtain ⟨hDiscrete,U,hx,hU,_,H,hH⟩ := hp (f x)
  let original (w : graphProjection (p := p) f ⁻¹' (f ⁻¹' U)) : p ⁻¹' U :=
    ⟨graphLift f w.1, by
      change p w.1.1.2 ∈ U
      rw [w.1.2]
      exact w.2⟩
  let coords (w : (f ⁻¹' U) × (p ⁻¹' {f x})) : U × (p ⁻¹' {f x}) := (⟨f w.1,w.1.2⟩,w.2)
  let toFun (w : graphProjection (p := p) f ⁻¹' (f ⁻¹' U)) :
      (f ⁻¹' U) × (p ⁻¹' {f x}) := (⟨graphProjection f w.1,w.2⟩,(H (original w)).2)
  let invFun (w : (f ⁻¹' U) × (p ⁻¹' {f x})) : graphProjection (p := p) f ⁻¹' (f ⁻¹' U) :=
    ⟨⟨(w.1,H.symm (coords w)), by simpa [coords] using (hH (H.symm (coords w))).symm⟩,w.1.2⟩
  have hCoords (w : graphProjection (p := p) f ⁻¹' (f ⁻¹' U)) : H (original w) = coords (toFun w) :=
    Prod.ext (Subtype.ext ((hH (original w)).trans w.1.2)) rfl
  have hOriginal (w : (f ⁻¹' U) × (p ⁻¹' {f x})) : original (invFun w) = H.symm (coords w) := rfl
  refine IsEvenlyCovered.to_isEvenlyCovered_preimage (I := p ⁻¹' {f x}) ?_
  refine ⟨hDiscrete,f ⁻¹' U,hx,hU.preimage f.continuous,
    (hU.preimage f.continuous).preimage (graphProjection (p := p) f).continuous,
    ⟨{ toFun := toFun
       invFun := invFun
       left_inv := ?_
       right_inv := ?_
       continuous_toFun := ?_
       continuous_invFun := ?_ },fun _ => rfl⟩⟩
  · intro w
    apply Subtype.ext
    apply Subtype.ext
    refine Prod.ext rfl ?_
    change (H.symm (coords (toFun w))).1 = w.1.1.2
    rw [← hCoords,H.symm_apply_apply]
    rfl
  · intro w
    refine Prod.ext rfl ?_
    change (H (original (invFun w))).2 = w.2
    rw [hOriginal,H.apply_symm_apply]
  · have hOriginalContinuous : Continuous original :=
      ((graphLift (p := p) f).continuous.comp continuous_subtype_val).subtype_mk _
    exact ((graphProjection (p := p) f).continuous.comp continuous_subtype_val).subtype_mk _ |>.prodMk
      (continuous_snd.comp (H.continuous.comp hOriginalContinuous))
  · have hCoordsContinuous : Continuous coords :=
      ((f.continuous.comp (continuous_subtype_val.comp continuous_fst)).subtype_mk _).prodMk continuous_snd
    exact ((continuous_subtype_val.comp continuous_fst).prodMk
      (continuous_subtype_val.comp (H.symm.continuous.comp hCoordsContinuous))).subtype_mk _ |>.subtype_mk _

set_option backward.isDefEq.respectTransparency.types false in
theorem graphMonodromy (hp : IsCoveringMap p) {x y : X} (γ : Path x y)
    (u : graphProjection (p := p) f ⁻¹' {x}) :
    graphFiberEquiv f y ((graphCovering f hp).monodromy (Path.Homotopic.Quotient.mk γ) u) =
      hp.monodromy (Path.Homotopic.Quotient.mk (γ.map f.continuous)) (graphFiberEquiv f x u) := by
  let δ := γ.map f.continuous
  let v := graphFiberEquiv f x u
  let w := hp.monodromy ⟦δ⟧ v
  let u' := (graphFiberEquiv f y).symm w
  let path := hp.liftPath δ v.1 (δ.source.trans v.2.symm)
  let Ω : Path u.1 u'.1 := {
    toFun t := ⟨(γ t,path t),congrFun (hp.liftPath_lifts δ v.1 _) t⟩
    continuous_toFun := (γ.continuous.prodMk path.continuous).subtype_mk _
    source' := Subtype.ext (Prod.ext (γ.source.trans u.2.symm) (hp.liftPath_zero δ v.1 _))
    target' := Subtype.ext (Prod.ext γ.target rfl) }
  have hΩ := (graphCovering f hp).monodromy_eq_of_map_eq (ex := u) (ey := u')
    (γ := Path.Homotopic.Quotient.mk γ) (Path.Homotopic.Quotient.mk Ω) (by
      rw [← Path.Homotopic.Quotient.mk_cast,← Path.Homotopic.Quotient.mk_map]
      apply congrArg Path.Homotopic.Quotient.mk
      exact Path.ext (funext fun _ => rfl))
  exact (congrArg (graphFiberEquiv f y) hΩ).trans ((graphFiberEquiv f y).apply_symm_apply w)

theorem graphLocallyPathConnected [LocallyPathConnectedSpace X] (hp : IsCoveringMap p) :
    LocallyPathConnectedSpace (GraphCover p f) := by
  have hLocal := (graphCovering f hp).isLocalHomeomorph
  choose chart hSource _ using hLocal
  refine locallyPathConnectedSpace_of_openCover (fun x => (chart x).source)
    (fun x => (chart x).open_source) (fun x => ⟨x,hSource x⟩) ?_
  intro x
  exact ((chart x).open_target.isOpenEmbedding_subtypeVal.comp
    (chart x).toHomeomorphSourceTarget.isOpenEmbedding).locallyPathConnectedSpace

set_option backward.isDefEq.respectTransparency.types false in
theorem graphPathConnected [PathConnectedSpace X] [PathConnectedSpace E] (hp : IsCoveringMap p)
    (x : X) (v : p ⁻¹' {f x}) (hSurj : Function.Surjective (FundamentalGroup.map f x)) :
    PathConnectedSpace (GraphCover p f) := by
  let e := graphFiberEquiv (p := p) f x
  let u := e.symm v
  let hP := graphCovering f hp
  have hFibre (w : graphProjection (p := p) f ⁻¹' {x}) : Joined u.1 w.1 := by
    let w' := e w
    let γ := PathConnectedSpace.somePath v.1 w'.1
    let q := ((γ.map hp.continuous).cast v.2.symm w'.2.symm)
    have hMove : hp.monodromy (Path.Homotopic.Quotient.mk q) v = w' := by
      apply hp.monodromy_eq_of_map_eq (Path.Homotopic.Quotient.mk γ)
      rw [← Path.Homotopic.Quotient.mk_cast,← Path.Homotopic.Quotient.mk_map]
      apply congrArg Path.Homotopic.Quotient.mk
      exact Path.ext (funext fun _ => rfl)
    obtain ⟨a,ha⟩ := hSurj (FundamentalGroup.fromPath ⟦q⟧)
    obtain ⟨δ⟩ := a
    have hδ : Path.Homotopic.Quotient.mk (δ.map f.continuous) = Path.Homotopic.Quotient.mk q := ha
    have hEnd : hP.monodromy (Path.Homotopic.Quotient.mk δ) u = w := by
      apply e.injective
      exact (graphMonodromy f hp δ u).trans ((congrArg (fun t => hp.monodromy t (e u)) hδ).trans
        ((congrArg (hp.monodromy (Path.Homotopic.Quotient.mk q)) (e.apply_symm_apply v)).trans hMove))
    exact ⟨(hP.liftPathQuotient ⟦δ⟧ u).out.cast rfl (congrArg Subtype.val hEnd.symm)⟩
  have hJoin (w : GraphCover p f) : Joined u.1 w := by
    let q := Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath (graphProjection f w) x)
    let w₀ : graphProjection (p := p) f ⁻¹' {graphProjection f w} := ⟨w,rfl⟩
    exact (hFibre (hP.monodromy q w₀)).trans ⟨(hP.liftPathQuotient q w₀).out.symm⟩
  exact ⟨⟨u.1⟩,fun w w' => (hJoin w).symm.trans (hJoin w')⟩

end Graph

/-- Homotopic maps pull a covering back to isomorphic covers over the same
base. The isomorphism transports each sheet along the specified homotopy. -/
theorem homotopyHomeomorph {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E]
    {f g : C(X,Y)} (p : E → Y) (hp : IsCoveringMap p) (h : f.Homotopy g) :
    ∃ H : GraphCover p f ≃ₜ GraphCover p g, ∀ u, (H u).1.1 = u.1.1 := by
  let sheet (x : X) : p ⁻¹' {f x} ≃ p ⁻¹' {g x} :=
    Equiv.ofBijective _ (hp.monodromy_bijective (.mk (h.evalAt x)))
  let F : GraphCover p f → GraphCover p g := fun u =>
    ⟨(u.1.1,(sheet u.1.1 ⟨u.1.2,u.2⟩).1),(sheet u.1.1 ⟨u.1.2,u.2⟩).2⟩
  let B : C(unitInterval × GraphCover p f,Y) :=
    h.toContinuousMap.comp (ContinuousMap.fst.prodMk ((graphProjection f).comp ContinuousMap.snd))
  have h₀ (u : GraphCover p f) : B (0,u) = p (graphLift f u) := (h.apply_zero u.1.1).trans u.2.symm
  let L := hp.liftHomotopy B (graphLift f) h₀
  have hcont : Continuous F := by
    apply Continuous.subtype_mk
    exact (graphProjection f).continuous.prodMk (L.continuous.comp (continuous_const.prodMk continuous_id))
  let inv : GraphCover p g → GraphCover p f := fun u =>
    ⟨(u.1.1,((sheet u.1.1).symm ⟨u.1.2,u.2⟩).1),((sheet u.1.1).symm ⟨u.1.2,u.2⟩).2⟩
  let e : GraphCover p f ≃ GraphCover p g := {
    toFun := F
    invFun := inv
    left_inv := fun u => Subtype.ext (Prod.ext rfl
      (congrArg Subtype.val ((sheet u.1.1).symm_apply_apply ⟨u.1.2,u.2⟩)))
    right_inv := fun u => Subtype.ext (Prod.ext rfl
      (congrArg Subtype.val ((sheet u.1.1).apply_symm_apply ⟨u.1.2,u.2⟩))) }
  have hc : IsLocalHomeomorph (graphProjection (p := p) g ∘ F) := (graphCovering f hp).isLocalHomeomorph
  exact ⟨(hc.of_comp (graphCovering g hp).isLocalHomeomorph hcont).toHomeomorphOfBijective e.bijective,fun _ => rfl⟩

end SmoothPoincare.Master3.CoverPullback
