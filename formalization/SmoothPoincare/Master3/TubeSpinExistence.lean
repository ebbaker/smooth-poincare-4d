import SmoothPoincare.Master3.CoverPullback
import SmoothPoincare.Master3.TubeSpinExtension
import SmoothPoincare.Master3.CapBoundary
import DifferentialGeometry.Topology.LocallyPathConnected

/-!
# Extending the actual spin cover from the rim across the chosen tube

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
Inputs are §3 of the third master at `0903a26a`, the tube rim map, the
covering comparison by monodromy stabilizers, Lean `v4.35.0-rc3`, Mathlib
`c55e6e786f49` and DifferentialGeometry `788efe978944`.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.Master3.CircleExterior.Chart

open CoverPullback SpinFour

/-- Keep the circle and rotation coordinates of a tube frame and read the rim
at the fixed north direction. -/
def tubeFrameNorth : C(TubeBody × SpinRotation, Cap.Boundary × SpinRotation) where
  toFun w := ((w.1.1,Cap.north),w.2)
  continuous_toFun := ((continuous_fst.comp continuous_fst).prodMk continuous_const).prodMk continuous_snd

private def resetRim : C(Cap.Boundary × SpinRotation, Cap.Boundary × SpinRotation) :=
  tubeFrameNorth.comp tubeFrameRim

private theorem resetRim_piOne (z : Circle) (g : SpinRotation)
    (a : FundamentalGroup (Cap.Boundary × SpinRotation) ((z,Cap.north),g)) :
    FundamentalGroup.map resetRim ((z,Cap.north),g) a = a := by
  let e := fundamentalGroupProdEquiv (z,Cap.north) g
  let e₀ := fundamentalGroupProdEquiv z Cap.north
  apply e.injective
  apply Prod.ext
  · apply e₀.injective
    apply Prod.ext
    · obtain ⟨γ⟩ := a
      rfl
    · exact Subsingleton.elim _ _
  · obtain ⟨γ⟩ := a
    rfl

private theorem tubeFrameNorth_piOne_surjective (z : Circle) (g : SpinRotation) :
    Function.Surjective (FundamentalGroup.map tubeFrameNorth (tubeFrameRim ((z,Cap.north),g))) := by
  intro a
  refine ⟨FundamentalGroup.map tubeFrameRim ((z,Cap.north),g) a,?_⟩
  exact (Path.Homotopic.Quotient.map_comp (g := tubeFrameNorth) (f := tubeFrameRim)).symm.trans
    (resetRim_piOne z g a)

private theorem spinRotation_pathConnected : PathConnectedSpace SpinRotation := by
  let : SimplyConnectedSpace SpinPair := spinPair_simplyConnected
  exact rotationProjection_surjective.pathConnectedSpace continuous_rotationProjection

private theorem circle_locallyPathConnected : LocallyPathConnectedSpace Circle :=
  ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 1)) Circle

private theorem spinRotation_locallyPathConnected : LocallyPathConnectedSpace SpinRotation := by
  let : LocallyPathConnectedSpace SphereThree :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 3)) SphereThree
  let : LocallyPathConnectedSpace UnitQuaternion :=
    unitQuaternionHomeomorphSphereThree.isOpenEmbedding.locallyPathConnectedSpace
  exact (isCoveringMap_rotationProjection.isQuotientMap rotationProjection_surjective).locallyPathConnectedSpace

variable {E : Type} [TopologicalSpace E] {p : E → Cap.Boundary × SpinRotation}

/-- The tube total space of the north pullback of a rim cover. -/
abbrev TubeSpinTotal (p : E → Cap.Boundary × SpinRotation) := GraphCover p tubeFrameNorth

/-- The projection of the actual tube cover to tube frames. -/
def tubeSpinProjection (p : E → Cap.Boundary × SpinRotation) :
    C(TubeSpinTotal p, TubeBody × SpinRotation) := graphProjection tubeFrameNorth

theorem tubeSpinProjection_covering (hp : IsCoveringMap p) :
    IsCoveringMap (tubeSpinProjection p) := graphCovering tubeFrameNorth hp

theorem tubeSpinProjection_twoSheets
    (hs : ∀ b, Nat.card (p ⁻¹' {b}) = 2) (x : TubeBody × SpinRotation) :
    Nat.card (tubeSpinProjection p ⁻¹' {x}) = 2 :=
  (Nat.card_congr (graphFiberEquiv tubeFrameNorth x)).trans (hs _)

theorem tubeSpinTotal_locallyPathConnectedSpace (hp : IsCoveringMap p) :
    LocallyPathConnectedSpace (TubeSpinTotal p) := by
  let : LocallyPathConnectedSpace Circle := circle_locallyPathConnected
  let : LocallyPathConnectedSpace SpinRotation := spinRotation_locallyPathConnected
  let : LocallyPathConnectedSpace (Metric.closedBall (0 : Normal) 1) :=
    (convex_closedBall (0 : Normal) 1).locallyPathConnectedSpace
  exact graphLocallyPathConnected tubeFrameNorth hp

theorem tubeSpinTotal_pathConnectedSpace [PathConnectedSpace E] (hp : IsCoveringMap p) :
    PathConnectedSpace (TubeSpinTotal p) := by
  let : PathConnectedSpace SpinRotation := spinRotation_pathConnected
  let : ContractibleSpace (Metric.closedBall (0 : Normal) 1) := Metric.contractibleSpace_closedBall (by norm_num)
  let z := (1 : Circle)
  let g := rotationProjection 1
  let x := tubeFrameRim ((z,Cap.north),g)
  obtain ⟨e⟩ : Nonempty E := inferInstance
  let δ := PathConnectedSpace.somePath (p e) (tubeFrameNorth x)
  let v := hp.monodromy (Path.Homotopic.Quotient.mk δ) ⟨e,rfl⟩
  exact graphPathConnected tubeFrameNorth hp x v (tubeFrameNorth_piOne_surjective z g)

private theorem tubeFrameRim_embedding : IsEmbedding tubeFrameRim := by
  let direction (u : SphereTwo) : Metric.closedBall (0 : Normal) 1 :=
    ⟨u.1,Metric.sphere_subset_closedBall u.2⟩
  have h : IsEmbedding direction :=
    (IsEmbedding.subtypeVal (p := fun y : Normal => y ∈ Metric.sphere (0 : Normal) 1)).codRestrict
      (Metric.closedBall (0 : Normal) 1) (fun y => Metric.sphere_subset_closedBall y.2)
  exact .prodMap (.prodMap .id h) .id

private def rimGraphHomeomorph :
    GraphCover p resetRim ≃ₜ (tubeSpinProjection p ⁻¹' range tubeFrameRim) := by
  let d := tubeFrameRim_embedding.toHomeomorph
  let rimPoint (w : tubeSpinProjection p ⁻¹' range tubeFrameRim) :
      range tubeFrameRim := ⟨tubeSpinProjection p w.1,w.2⟩
  have hRim (w : tubeSpinProjection p ⁻¹' range tubeFrameRim) :
      tubeFrameRim (d.symm (rimPoint w)) = tubeSpinProjection p w.1 :=
    congrArg Subtype.val (d.apply_symm_apply (rimPoint w))
  refine {
    toFun := fun w => ⟨⟨(tubeFrameRim w.1.1,w.1.2),w.2⟩,⟨w.1.1,rfl⟩⟩
    invFun := fun w => ⟨(d.symm (rimPoint w),w.1.1.2),
      w.1.2.trans (congrArg tubeFrameNorth (hRim w).symm)⟩
    left_inv := ?_
    right_inv := ?_
    continuous_toFun := ?_
    continuous_invFun := ?_ }
  · intro w
    exact Subtype.ext (Prod.ext (d.symm_apply_apply w.1.1) rfl)
  · intro w
    exact Subtype.ext (Subtype.ext (Prod.ext (hRim w) rfl))
  · exact ((tubeFrameRim.continuous.comp (graphProjection (p := p) resetRim).continuous).prodMk
      (graphLift (p := p) resetRim).continuous).subtype_mk _ |>.subtype_mk _
  · have h : Continuous rimPoint := ((tubeSpinProjection p).continuous.comp continuous_subtype_val).subtype_mk _
    exact ((d.symm.continuous.comp h).prodMk
      ((graphLift (p := p) tubeFrameNorth).continuous.comp continuous_subtype_val)).subtype_mk _

/-- A connected two-sheeted cover of the actual rim frames extends over the
tube frames. The restriction homeomorphism intertwines the original rim
projection and the inclusion of the actual rim in the tube. -/
theorem exists_tubeSpinExtension [PathConnectedSpace E] [LocallyPathConnectedSpace E]
    (hp : IsCoveringMap p) (hs : ∀ b, Nat.card (p ⁻¹' {b}) = 2) :
    ∃ H : E ≃ₜ (tubeSpinProjection p ⁻¹' range tubeFrameRim),
      ∀ e, tubeSpinProjection p (H e) = tubeFrameRim (p e) := by
  let : PathConnectedSpace SpinRotation := spinRotation_pathConnected
  let : LocallyPathConnectedSpace Circle := circle_locallyPathConnected
  let : LocallyPathConnectedSpace SphereTwo :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 2)) SphereTwo
  let : LocallyPathConnectedSpace SpinRotation := spinRotation_locallyPathConnected
  let b : Cap.Boundary × SpinRotation := ((1,Cap.north),rotationProjection 1)
  obtain ⟨v⟩ : Nonempty (p ⁻¹' {b}) := by
    obtain ⟨v,w,_,_⟩ := Nat.card_eq_two_iff.mp (hs b)
    exact ⟨v⟩
  let e := graphFiberEquiv (p := p) resetRim b
  let u := e.symm v
  let : PathConnectedSpace (GraphCover p resetRim) :=
    graphPathConnected resetRim hp b v (fun a => ⟨a,resetRim_piOne 1 (rotationProjection 1) a⟩)
  let : LocallyPathConnectedSpace (GraphCover p resetRim) := graphLocallyPathConnected resetRim hp
  obtain ⟨K,_,hK⟩ := exists_coveringHomeomorph_of_monodromyStabilizers hp (graphCovering resetRim hp) v.2 u.2
    (by
      intro a
      obtain ⟨γ⟩ := a
      have ha : Path.Homotopic.Quotient.mk (γ.map resetRim.continuous) = Path.Homotopic.Quotient.mk γ :=
        resetRim_piOne 1 (rotationProjection 1) (Path.Homotopic.Quotient.mk γ)
      have h := (graphMonodromy resetRim hp γ u).trans
        ((congrArg (fun t => hp.monodromy t (e u)) ha).trans
          (congrArg (hp.monodromy (Path.Homotopic.Quotient.mk γ)) (e.apply_symm_apply v)))
      exact ⟨fun hFix => e.injective (h.trans (hFix.trans (e.apply_symm_apply v).symm)),
        fun hFix => h.symm.trans ((congrArg e hFix).trans (e.apply_symm_apply v))⟩)
  exact ⟨K.trans rimGraphHomeomorph,fun x => congrArg tubeFrameRim (congrFun hK x)⟩

/-- The extension inherits exchange of the two sheets on a full vertical turn
from the given cover at the corresponding north frame. -/
theorem tubeSpinProjection_vertical_moves (hp : IsCoveringMap p) (z : Circle)
    (d : Metric.closedBall (0 : Normal) 1)
    (u : tubeSpinProjection p ⁻¹' {((z,d),rotationProjection 1)})
    (h : ∀ v : p ⁻¹' {((z,Cap.north),rotationProjection 1)},
      hp.monodromy (Path.Homotopic.Quotient.mk ((Path.refl (z,Cap.north)).prod fullTurn)) v ≠ v) :
    (tubeSpinProjection_covering hp).monodromy
        (Path.Homotopic.Quotient.mk ((Path.refl (z,d)).prod fullTurn)) u ≠ u := by
  intro hu
  have he := graphMonodromy tubeFrameNorth hp ((Path.refl (z,d)).prod fullTurn) u
  exact h _ (he.symm.trans (congrArg _ hu))

end SmoothPoincare.Master3.CircleExterior.Chart
