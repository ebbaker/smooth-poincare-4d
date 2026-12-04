import SmoothPoincare.Master3.CircleClosingInvariants
import SmoothPoincare.Master3.CapCoverComparison
import SmoothPoincare.Master3.SpinFourTurn

/-! # Extending an isomorphism of spin covers from the tube rim

For Edward B. Baker III on 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02 at `0903a26a`. The circle and rotation coordinates are retained on both
sides of the unit rim. The radial direction contributes no based fundamental group.
-/
noncomputable section
open Set DifferentialGeometry.Topology
open scoped ContinuousMap
namespace SmoothPoincare.Master3.CircleExterior.Chart
open SpinFour

/-- Inclusion of the rim into the tube, in its oriented orthonormal frame coordinates. -/
def tubeFrameRim : C(Cap.Boundary × SpinRotation, TubeBody × SpinRotation) :=
  (⟨tubeRim,continuous_fst.prodMk ((continuous_subtype_val.comp continuous_snd).subtype_mk _)⟩ :
    C(Cap.Boundary,TubeBody)).prodMap (.id _)

private def dropDirection {S : Type} [TopologicalSpace S] :
    C((Circle × S) × SpinRotation, Circle × SpinRotation) :=
  (ContinuousMap.fst.comp ContinuousMap.fst).prodMk ContinuousMap.snd

private theorem dropDirection_bijective {S : Type} [TopologicalSpace S] [SimplyConnectedSpace S]
    (z : Circle) (s : S) (g : SpinRotation) :
    Function.Bijective (FundamentalGroup.map (dropDirection (S := S)) ((z,s),g)) := by
  let e := fundamentalGroupProdEquiv (z,s) g
  let e' := fundamentalGroupProdEquiv z g
  let e₀ := fundamentalGroupProdEquiv z s
  let Φ := FundamentalGroup.map (dropDirection (S := S)) ((z,s),g)
  have h (a : FundamentalGroup ((Circle × S) × SpinRotation) ((z,s),g)) :
      e' (Φ a) = ((e₀ (e a).1).1,(e a).2) := by
    obtain ⟨a⟩ := a
    rfl
  constructor
  · intro a b hab
    have H := (h a).symm.trans ((congrArg e' hab).trans (h b))
    exact e.injective (Prod.ext (e₀.injective (Prod.ext (Prod.mk.inj H).1 (Subsingleton.elim _ _))) (Prod.mk.inj H).2)
  · intro b
    refine ⟨e.symm (e₀.symm ((e' b).1,1),(e' b).2),e'.injective ?_⟩
    rw [h,e.apply_symm_apply,e₀.apply_symm_apply]

/-- The actual restriction is an isomorphism on fundamental groups, including
the vertical rotation factor used by the spin cover. -/
def tubeFrameRimFundamentalGroup (b : Cap.Boundary × SpinRotation) :
    FundamentalGroup (Cap.Boundary × SpinRotation) b ≃*
      FundamentalGroup (TubeBody × SpinRotation) (tubeFrameRim b) := by
  let : ContractibleSpace (Metric.closedBall (0 : Normal) 1) := Metric.contractibleSpace_closedBall (by norm_num)
  let f := FundamentalGroup.map tubeFrameRim b
  have he := dropDirection_bijective b.1.1 b.1.2 b.2
  have hd := dropDirection_bijective (tubeRim b.1).1 (tubeRim b.1).2 b.2
  have h (a : FundamentalGroup (Cap.Boundary × SpinRotation) b) :
      FundamentalGroup.map dropDirection (tubeFrameRim b) (f a) = FundamentalGroup.map dropDirection b a := by
    obtain ⟨a⟩ := a
    rfl
  apply MulEquiv.ofBijective f
  constructor
  · intro a c H
    exact he.1 ((h a).symm.trans ((congrArg _ H).trans (h c)))
  · intro a
    obtain ⟨c,hc⟩ := he.2 (FundamentalGroup.map dropDirection (tubeFrameRim b) a)
    exact ⟨c,hd.1 ((h c).trans hc)⟩

/-- Every mod-two character on the rim frames extends uniquely to tube frames. -/
theorem existsUnique_tubeSpinCharacter (b : Cap.Boundary × SpinRotation)
    (χ : SpinCharacter (Cap.Boundary × SpinRotation) b) :
    ∃! ψ : SpinCharacter (TubeBody × SpinRotation) (tubeFrameRim b),
      ψ.comp (FundamentalGroup.map tubeFrameRim b) = χ := by
  let e := tubeFrameRimFundamentalGroup b
  refine ⟨χ.comp e.symm.toMonoidHom,?_,?_⟩
  · ext a; exact congrArg χ (e.symm_apply_apply a)
  · intro ψ hp
    ext a
    obtain ⟨x,rfl⟩ := e.surjective a
    exact (DFunLike.congr_fun hp x).trans (congrArg χ (e.symm_apply_apply x).symm)

/-- Restriction to the rim detects isomorphism of connected covers in the
tube frame coordinates. The hypothesis compares endpoint stabilizers after
inclusion on the rim only. The resulting homeomorphism covers the identity
on every tube frame and carries the specified initial sheet to its partner. -/
theorem exists_tubeCoverHomeomorph_of_rimStabilizers
    {E F : Type*} [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    [TopologicalSpace F] [PathConnectedSpace F] [LocallyPathConnectedSpace F]
    {p : E → TubeBody × SpinRotation} {q : F → TubeBody × SpinRotation}
    (hp : IsCoveringMap p) (hq : IsCoveringMap q) (b : Cap.Boundary × SpinRotation)
    (u : p ⁻¹' {tubeFrameRim b}) (v : q ⁻¹' {tubeFrameRim b})
    (h : ∀ γ : FundamentalGroup (Cap.Boundary × SpinRotation) b,
      hp.monodromy (FundamentalGroup.map tubeFrameRim b γ) u = u ↔
      hq.monodromy (FundamentalGroup.map tubeFrameRim b γ) v = v) :
    ∃ H : E ≃ₜ F, H u.1 = v.1 ∧ q ∘ H = p := by
  apply exists_coveringHomeomorph_of_monodromyStabilizers hp hq u.2 v.2
  intro γ
  obtain ⟨a,rfl⟩ := (tubeFrameRimFundamentalGroup b).surjective γ
  exact h a

private theorem rim_monodromy_fixed_iff {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    {p : E → TubeBody × SpinRotation} {q : F → TubeBody × SpinRotation}
    (hp : IsCoveringMap p) (hq : IsCoveringMap q)
    (L : (p ⁻¹' range tubeFrameRim) ≃ₜ (q ⁻¹' range tubeFrameRim))
    (hL : ∀ x, q (L x) = p x) (b : Cap.Boundary × SpinRotation)
    (u : p ⁻¹' {tubeFrameRim b}) (v : q ⁻¹' {tubeFrameRim b})
    (h₀ : (L ⟨u,⟨b,u.2.symm⟩⟩ : F) = v) (γ : Path b b) :
    hp.monodromy ⟦γ.map tubeFrameRim.continuous⟧ u = u ↔
      hq.monodromy ⟦γ.map tubeFrameRim.continuous⟧ v = v := by
  let δ := γ.map tubeFrameRim.continuous
  let P := hp.liftPath δ u.1 (δ.source.trans u.2.symm)
  let Q := hq.liftPath δ v.1 (δ.source.trans v.2.symm)
  have hl (t : unitInterval) : p (P t) = tubeFrameRim (γ t) :=
    congrFun (hp.liftPath_lifts δ u.1 _) t
  let P' : C(unitInterval,p ⁻¹' range tubeFrameRim) :=
    ⟨fun t => ⟨P t,⟨γ t,(hl t).symm⟩⟩,P.continuous.subtype_mk _⟩
  let start : p ⁻¹' range tubeFrameRim := ⟨u,⟨b,u.2.symm⟩⟩
  have hstart : P' 0 = start := Subtype.ext (hp.liftPath_zero ..)
  let moved : C(unitInterval,F) := ⟨fun t => (L (P' t)).1,
    continuous_subtype_val.comp (L.continuous.comp P'.continuous)⟩
  have hQ : moved = Q := by
    apply (hq.eq_liftPath_iff' _).mpr
    refine ⟨funext (fun t => (hL (P' t)).trans (hl t)),?_⟩
    change (L (P' 0)).1 = v.1
    rw [hstart]; exact h₀
  have eq₁ : (L (P' 1)).1 = Q 1 := DFunLike.congr_fun hQ 1
  constructor
  · intro he
    have h_end : P 1 = u.1 := congrArg (fun x : p ⁻¹' {tubeFrameRim b} => x.1) he
    have end_eq : P' 1 = start := Subtype.ext h_end
    exact Subtype.ext (eq₁.symm.trans ((congrArg (fun x => (L x).1) end_eq).trans h₀))
  · intro he
    have he' : Q 1 = v.1 := congrArg Subtype.val he
    have end_eq : P' 1 = start := L.injective (Subtype.ext (eq₁.trans (he'.trans h₀.symm)))
    exact Subtype.ext (congrArg (fun x : p ⁻¹' range tubeFrameRim => x.1) end_eq)

/-- An isomorphism of two covers on the actual tube rim extends across the
tube in frame coordinates. When the restricted total space is connected,
the extension agrees with the specified boundary isomorphism on every sheet. -/
theorem extendTubeCoverHomeomorph
    {E F : Type*} [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    [TopologicalSpace F] [PathConnectedSpace F] [LocallyPathConnectedSpace F]
    {p : E → TubeBody × SpinRotation} {q : F → TubeBody × SpinRotation}
    (hp : IsCoveringMap p) (hq : IsCoveringMap q) [PreconnectedSpace (p ⁻¹' range tubeFrameRim)]
    (L : (p ⁻¹' range tubeFrameRim) ≃ₜ (q ⁻¹' range tubeFrameRim))
    (hL : ∀ x, q (L x) = p x) (b : Cap.Boundary × SpinRotation) (u : p ⁻¹' {tubeFrameRim b}) :
    ∃! H : E ≃ₜ F, q ∘ H = p ∧ ∀ x : p ⁻¹' range tubeFrameRim, H x = (L x : F) := by
  let start : p ⁻¹' range tubeFrameRim := ⟨u,⟨b,u.2.symm⟩⟩
  let v : q ⁻¹' {tubeFrameRim b} := ⟨L start,(hL start).trans u.2⟩
  obtain ⟨H,hbase,hpH⟩ := exists_tubeCoverHomeomorph_of_rimStabilizers hp hq b u v (by
    intro γ
    obtain ⟨γ⟩ := γ
    exact rim_monodromy_fixed_iff hp hq L hL b u v rfl γ)
  have same : (fun x : p ⁻¹' range tubeFrameRim => H x) = (fun x => (L x : F)) := by
    apply hq.eq_of_comp_eq (H.continuous.comp continuous_subtype_val) (continuous_subtype_val.comp L.continuous) _ start hbase
    exact funext (fun x => (congrFun hpH x.1).trans (hL x).symm)
  refine ⟨H,⟨hpH,congrFun same⟩,?_⟩
  intro G hG
  exact Homeomorph.ext (congrFun (hq.eq_of_comp_eq G.continuous H.continuous
    (hG.1.trans hpH.symm) u.1 ((hG.2 start).trans hbase.symm)))

end SmoothPoincare.Master3.CircleExterior.Chart
