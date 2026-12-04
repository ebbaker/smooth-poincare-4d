import SmoothPoincare.Master3.AttachingCapReference
import SmoothPoincare.Master3.CoverPullback

/-!
# Attaching comparison on all positive linear frames

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex. F3-E02, checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix
`078c0232dd509cd5`. Independent serving telemetry is unavailable.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Manifold Set Topology
open scoped ContDiff ContinuousMap Manifold Quaternion

namespace SmoothPoincare.Master3.Cap

open CircleTube SpinFour CoverPullback

local notation "E₃" => EuclideanSpace ℝ (Fin 3)
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

/-- The actual attaching map on all positively ordered cap boundary frames,
using the ordered quaternion frame as reference. -/
def attachingLinearFrameMap {A : SpinCase} (T : CircleExterior.Chart A) (turned : Bool) :
    C(Boundary × PositiveFrameMap, PositiveFrame A.host) :=
  ⟨fun w => changeFrame (capReferenceFrameSection T turned w.1) w.2,
    continuous_changeFrame.comp
      (((capReferenceFrameSection T turned).continuous.comp continuous_fst).prodMk continuous_snd)⟩

theorem attachingLinearFrameMap_point {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (b : Boundary) (L : PositiveFrameMap) :
    (attachingLinearFrameMap T turned (b,L)).point =
      (capReferenceFrameSection T turned b).point :=
  changeFrame_point _ _

/-- The attaching derivative on every cap tangent vector in arbitrary
positive frame coordinates. -/
theorem attachingLinearFrameMap_mfderiv {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (t : ℝ) (y : SphereTwo) (L : PositiveFrameMap) (v : E₄) :
    let b : Boundary := (Circle.exp (2 * Real.pi * t),y)
    let x : AngleCoordinates := (t,normalCoordinates (y : E₃))
    mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) x
      (roundToAxial (polarCoefficients b (quaternionFrameCoordinates.symm (L.1 v)))) =
        frameReference (attachingLinearFrameMap T turned (b,L)) v := by
  simpa only [LinearIsometryEquiv.apply_symm_apply, attachingLinearFrameMap,
    ContinuousMap.coe_mk, frameReference_changeFrame] using
    capReferenceFrameSection_mfderiv T turned t y (quaternionFrameCoordinates.symm (L.1 v))

/-- In particular, every column of the attached positive frame is the actual
derivative of the corresponding column of the cap frame. -/
theorem attachingLinearFrameMap_basis {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (t : ℝ) (y : SphereTwo) (L : PositiveFrameMap) (i : Fin 4) :
    let b : Boundary := (Circle.exp (2 * Real.pi * t),y)
    let x : AngleCoordinates := (t,normalCoordinates (y : E₃))
    let e := EuclideanSpace.basisFun (Fin 4) ℝ
    mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) x
      (roundToAxial (polarCoefficients b (quaternionFrameCoordinates.symm (L.1 (e i))))) =
        (attachingLinearFrameMap T turned (b,L)).basis i := by
  exact (attachingLinearFrameMap_mfderiv T turned t y L _).trans (frameReference_basis _ i)

/-- Orthogonal boundary frames as positive linear boundary frames. -/
def boundaryFrameInclusion : C(Boundary × SpinRotation, Boundary × PositiveFrameMap) :=
  (ContinuousMap.id Boundary).prodMap inCoordinates

/-- The linear attaching map restricts to the existing orthogonal comparison. -/
theorem attachingLinearFrameMap_comp_inclusion {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) :
    (attachingLinearFrameMap T turned).comp boundaryFrameInclusion = attachingFrameMap T turned :=
  rfl

private theorem reduction_inCoordinates (t : unitInterval) (g : SpinRotation) :
    positiveFrameReduction (t,inCoordinates g) = inCoordinates g := by
  obtain ⟨p,rfl⟩ := rotationProjection_surjective g
  let Q := quaternionFrameCoordinates
  let L := Q.symm.trans ((spinIsometry p).trans Q)
  have hL : (inCoordinates (rotationProjection p)).1 =
      L.toContinuousLinearEquiv.toContinuousLinearMap := by
    apply ContinuousLinearMap.ext
    intro v
    exact congrArg Q ((spinIsometry_apply p (Q.symm v)).symm)
  have hPos : 0 < LinearMap.det L.toLinearMap := by
    have h := congrArg ContinuousLinearMap.toLinearMap hL
    change (inCoordinates (rotationProjection p)).1.toLinearMap = L.toLinearMap at h
    rw [← h]
    exact (inCoordinates (rotationProjection p)).2
  have hEq : inCoordinates (rotationProjection p) = positiveFrameMapOfIsometry L hPos :=
    Subtype.ext hL
  rw [hEq]
  exact positiveFrameReduction_fixed t L hPos

private theorem reduction_mem_rotationRange (L : PositiveFrameMap) :
    positiveFrameReduction (1,L) ∈ range inCoordinates := by
  obtain ⟨K,hK,h⟩ := positiveFrameReduction_one L
  obtain ⟨g,hg⟩ := exists_inCoordinates_eq K hK
  exact ⟨g,(Subtype.ext hg).trans h.symm⟩

private def reductionToImage : C(PositiveFrameMap, range inCoordinates) where
  toFun L := ⟨positiveFrameReduction (1,L),reduction_mem_rotationRange L⟩
  continuous_toFun :=
    (positiveFrameReduction.continuous.comp
      (continuous_const.prodMk continuous_id)).subtype_mk reduction_mem_rotationRange

/-- Recover the special orthogonal coordinates of the Gram–Schmidt frame. -/
def frameRotation : C(PositiveFrameMap, SpinRotation) :=
  ⟨fun L => inCoordinates_isEmbedding.toHomeomorph.symm (reductionToImage L),
    inCoordinates_isEmbedding.toHomeomorph.symm.continuous.comp reductionToImage.continuous⟩

theorem inCoordinates_frameRotation (L : PositiveFrameMap) :
    inCoordinates (frameRotation L) = positiveFrameReduction (1,L) :=
  congrArg Subtype.val (inCoordinates_isEmbedding.toHomeomorph.apply_symm_apply (reductionToImage L))

theorem frameRotation_inCoordinates (g : SpinRotation) :
    frameRotation (inCoordinates g) = g :=
  inCoordinates_isEmbedding.injective ((inCoordinates_frameRotation _).trans (reduction_inCoordinates 1 g))

/-- Gram–Schmidt reduction on the linear cap boundary frame coordinates. -/
def boundaryFrameRetraction : C(Boundary × PositiveFrameMap, Boundary × SpinRotation) :=
  (ContinuousMap.id Boundary).prodMap frameRotation

theorem boundaryFrameRetraction_inclusion (q : Boundary × SpinRotation) :
    boundaryFrameRetraction (boundaryFrameInclusion q) = q :=
  Prod.ext rfl (frameRotation_inCoordinates q.2)

/-- The homotopy fixes the orthogonal frames throughout and ends at their
retraction into the full positive linear frame space. -/
def boundaryFrameReduction :
    (ContinuousMap.id (Boundary × PositiveFrameMap)).Homotopy
      (boundaryFrameInclusion.comp boundaryFrameRetraction) where
  toFun w := (w.2.1,positiveFrameReduction (w.1,w.2.2))
  continuous_toFun := (continuous_fst.comp continuous_snd).prodMk
    (positiveFrameReduction.continuous.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))
  map_zero_left q := Prod.ext rfl (positiveFrameReduction_zero q.2)
  map_one_left q := Prod.ext rfl (inCoordinates_frameRotation q.2).symm

theorem boundaryFrameReduction_fixed (t : unitInterval) (q : Boundary × SpinRotation) :
    boundaryFrameReduction (t,boundaryFrameInclusion q) = boundaryFrameInclusion q :=
  Prod.ext rfl (reduction_inCoordinates t q.2)

private def flattenPullback {X Y Z E : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace E]
    (p : E → Z) (f : C(X,Z)) (r : C(Y,X)) :
    GraphCover (graphProjection (p := p) f) r ≃ₜ GraphCover p (f.comp r) where
  toFun w := ⟨(w.1.1,w.1.2.1.2),w.1.2.2.trans (congrArg f w.2)⟩
  invFun w := ⟨(w.1.1,⟨(r w.1.1,w.1.2),w.2⟩),rfl⟩
  left_inv w := Subtype.ext (Prod.ext rfl (Subtype.ext (Prod.ext w.2.symm rfl)))
  right_inv _ := rfl
  continuous_toFun := (continuous_fst.prodMk
    ((graphLift (p := p) f).continuous.comp continuous_snd)).comp continuous_subtype_val |>.subtype_mk _
  continuous_invFun := by
    have hBase := (graphProjection (p := p) (f.comp r)).continuous
    have hSheet := (graphLift (p := p) (f.comp r)).continuous
    exact hBase.prodMk (((r.continuous.comp hBase).prodMk hSheet).subtype_mk _) |>.subtype_mk _

private theorem pullbackMatch_iff_of_retraction {X Y E F : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace E] [TopologicalSpace F]
    (p : C(E,X)) (q : C(F,X)) (r : C(Y,X)) (i : C(X,Y)) (hi : ∀ x, r (i x) = x) :
    (∃ H : GraphCover p r ≃ₜ GraphCover q r, ∀ x, (H x).1.1 = x.1.1) ↔
      ∃ H : E ≃ₜ F, ∀ x, q (H x) = p x := by
  constructor
  · rintro ⟨H,hH⟩
    let liftP (x : E) : GraphCover p r := ⟨(i (p x),x),(hi (p x)).symm⟩
    let liftQ (x : F) : GraphCover q r := ⟨(i (q x),x),(hi (q x)).symm⟩
    have hInv (y : GraphCover q r) : (H.symm y).1.1 = y.1.1 :=
      (hH (H.symm y)).symm.trans (congrArg (fun y : GraphCover q r => y.1.1) (H.apply_symm_apply y))
    let forward (x : E) := (H (liftP x)).1.2
    let reverse (y : F) := (H.symm (liftQ y)).1.2
    have hF (x : E) : q (forward x) = p x :=
      (H (liftP x)).2.trans ((congrArg r (hH (liftP x))).trans (hi (p x)))
    have hR (y : F) : p (reverse y) = q y :=
      (H.symm (liftQ y)).2.trans ((congrArg r (hInv (liftQ y))).trans (hi (q y)))
    have hLiftF (x : E) : liftQ (forward x) = H (liftP x) :=
      Subtype.ext (Prod.ext ((congrArg i (hF x)).trans (hH (liftP x)).symm) rfl)
    have hLiftR (y : F) : liftP (reverse y) = H.symm (liftQ y) :=
      Subtype.ext (Prod.ext ((congrArg i (hR y)).trans (hInv (liftQ y)).symm) rfl)
    have hcontP : Continuous liftP := ((i.continuous.comp p.continuous).prodMk continuous_id).subtype_mk _
    have hcontQ : Continuous liftQ := ((i.continuous.comp q.continuous).prodMk continuous_id).subtype_mk _
    refine ⟨{ toFun := forward
              invFun := reverse
              left_inv := ?_
              right_inv := ?_
              continuous_toFun := (graphLift (p := q) r).continuous.comp (H.continuous.comp hcontP)
              continuous_invFun := (graphLift (p := p) r).continuous.comp (H.symm.continuous.comp hcontQ) },hF⟩
    · intro x
      exact congrArg (fun w : GraphCover p r => w.1.2)
        ((congrArg H.symm (hLiftF x)).trans (H.symm_apply_apply (liftP x)))
    · intro y
      exact congrArg (fun w : GraphCover q r => w.1.2)
        ((congrArg H (hLiftR y)).trans (H.apply_symm_apply (liftQ y)))
  · rintro ⟨H,hH⟩
    have hInv (y : F) : p (H.symm y) = q y :=
      (hH (H.symm y)).symm.trans (congrArg q (H.apply_symm_apply y))
    refine ⟨{ toFun := fun x => ⟨(x.1.1,H x.1.2),(hH x.1.2).trans x.2⟩
              invFun := fun y => ⟨(y.1.1,H.symm y.1.2),(hInv y.1.2).trans y.2⟩
              left_inv := fun x => Subtype.ext (Prod.ext rfl (H.symm_apply_apply x.1.2))
              right_inv := fun y => Subtype.ext (Prod.ext rfl (H.apply_symm_apply y.1.2))
              continuous_toFun := ((graphProjection (p := p) r).continuous.prodMk
                (H.continuous.comp (graphLift (p := p) r).continuous)).subtype_mk _
              continuous_invFun := ((graphProjection (p := q) r).continuous.prodMk
                (H.symm.continuous.comp (graphLift (p := q) r).continuous)).subtype_mk _ }, fun _ => rfl⟩

/-- The bounding cap cover on linear boundary frames, obtained by pulling back
its quaternionic spin cover along Gram–Schmidt reduction. -/
abbrev LinearBoundarySpinTotal := GraphCover boundaryProjection boundaryFrameRetraction

def linearBoundarySpinProjection : C(LinearBoundarySpinTotal, Boundary × PositiveFrameMap) :=
  graphProjection boundaryFrameRetraction

theorem linearBoundarySpinProjection_covering : IsCoveringMap linearBoundarySpinProjection :=
  graphCovering _ boundaryProjection_covering

theorem linearBoundarySpinProjection_twoSheets (b : Boundary × PositiveFrameMap) :
    Nat.card (linearBoundarySpinProjection ⁻¹' {b}) = 2 :=
  (Nat.card_congr (graphFiberEquiv boundaryFrameRetraction b)).trans (boundaryProjection_twoSheets _)

/-- Gram–Schmidt reduction in the cap's global frame coordinates, including
the interior and belt. -/
def bodyFrameRetraction : C(Body × PositiveFrameMap, Body × SpinRotation) :=
  (ContinuousMap.id Body).prodMap frameRotation

/-- The actual quaternionic cap cover pulled back to positive linear frames
on the whole cap. -/
abbrev LinearBodySpinTotal := GraphCover projection bodyFrameRetraction

def linearBodySpinProjection : C(LinearBodySpinTotal, Body × PositiveFrameMap) :=
  graphProjection bodyFrameRetraction

theorem linearBodySpinProjection_covering : IsCoveringMap linearBodySpinProjection :=
  graphCovering _ projection_covering

theorem linearBodySpinProjection_twoSheets (w : Body × PositiveFrameMap) :
    Nat.card (linearBodySpinProjection ⁻¹' {w}) = 2 :=
  (Nat.card_congr (graphFiberEquiv bodyFrameRetraction w)).trans (projection_twoSheets _)

/-- The actual cap boundary inclusion preserves the positive frame coordinates
in the global cap trivialization. -/
def linearBodyFrameInclusion : C(Boundary × PositiveFrameMap, Body × PositiveFrameMap) :=
  inclusion.prodMap (.id PositiveFrameMap)

/-- The cap-body cover restricts on the actual linear boundary frames to the
linear boundary cover used for matching. Its pullback is taken along the
actual cap boundary inclusion in positive linear frame coordinates. -/
def linearBoundarySpinRestriction :
    LinearBoundarySpinTotal ≃ₜ GraphCover linearBodySpinProjection linearBodyFrameInclusion := by
  let bodySheet : C(Boundary × SpinPair, Body × SpinPair) := inclusion.prodMap (.id SpinPair)
  let toBody (w : LinearBoundarySpinTotal) : LinearBodySpinTotal :=
    ⟨(linearBodyFrameInclusion w.1.1,bodySheet w.1.2),congrArg frameInclusion w.2⟩
  let fromBody (w : GraphCover linearBodySpinProjection linearBodyFrameInclusion) : LinearBoundarySpinTotal :=
    ⟨(w.1.1,w.1.1.1,w.1.2.1.2.2), by
      change (w.1.1.1,rotationProjection w.1.2.1.2.2) = (w.1.1.1,frameRotation w.1.1.2)
      have hBase : w.1.2.1.1 = linearBodyFrameInclusion w.1.1 := w.2
      have hSpin : rotationProjection w.1.2.1.2.2 = frameRotation w.1.2.1.1.2 :=
        congrArg (Prod.snd : Body × SpinRotation → SpinRotation) w.1.2.2
      have hLinear : w.1.2.1.1.2 = w.1.1.2 :=
        congrArg (Prod.snd : Body × PositiveFrameMap → PositiveFrameMap) hBase
      exact Prod.ext rfl (hSpin.trans (congrArg frameRotation hLinear))⟩
  refine { toFun := fun w => ⟨(w.1.1,toBody w),rfl⟩
           invFun := fromBody
           left_inv := ?_
           right_inv := ?_
           continuous_toFun := ?_
           continuous_invFun := ?_ }
  · intro w
    have hBody : w.1.2.1 = w.1.1.1 :=
      congrArg (Prod.fst : Boundary × SpinRotation → Boundary) w.2
    exact Subtype.ext (Prod.ext rfl (Prod.ext hBody.symm rfl))
  · intro w
    have hBase : w.1.2.1.1 = linearBodyFrameInclusion w.1.1 := w.2
    have hBody : w.1.2.1.2.1 = w.1.2.1.1.1 :=
      congrArg (Prod.fst : Body × SpinRotation → Body) w.1.2.2
    have hInclusion : w.1.2.1.1.1 = inclusion w.1.1.1 :=
      congrArg (Prod.fst : Body × PositiveFrameMap → Body) hBase
    exact Subtype.ext (Prod.ext rfl (Subtype.ext (Prod.ext hBase.symm
      (Prod.ext (hBody.trans hInclusion).symm rfl))))
  · have hToBody : Continuous toBody :=
      ((linearBodyFrameInclusion.continuous.comp linearBoundarySpinProjection.continuous).prodMk
        (bodySheet.continuous.comp (graphLift (p := boundaryProjection) boundaryFrameRetraction).continuous)
        ).subtype_mk _
    exact (linearBoundarySpinProjection.continuous.prodMk hToBody).subtype_mk _
  · let base := graphProjection (p := linearBodySpinProjection) linearBodyFrameInclusion
    let sheet := graphLift (p := linearBodySpinProjection) linearBodyFrameInclusion
    have hSheet := continuous_snd.comp ((graphLift (p := projection) bodyFrameRetraction).continuous.comp
      sheet.continuous)
    exact (base.continuous.prodMk ((continuous_fst.comp base.continuous).prodMk hSheet)).subtype_mk _

theorem linearBoundarySpinRestriction_commutes (w : LinearBoundarySpinTotal) :
    linearBodySpinProjection ((linearBoundarySpinRestriction w).1.2) =
      linearBodyFrameInclusion (linearBoundarySpinProjection w) :=
  rfl

/-- The canonical host spin pullback on all positive linear boundary frames. -/
abbrev LinearHostSpinPullback {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) :=
  GraphCover s.projection (attachingLinearFrameMap T turned)

def linearHostSpinProjection {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) :
    C(LinearHostSpinPullback T s turned, Boundary × PositiveFrameMap) :=
  graphProjection (attachingLinearFrameMap T turned)

theorem linearHostSpinProjection_covering {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) : IsCoveringMap (linearHostSpinProjection T s turned) :=
  graphCovering _ s.covering

theorem linearHostSpinProjection_twoSheets {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) (b : Boundary × PositiveFrameMap) :
    Nat.card (linearHostSpinProjection T s turned ⁻¹' {b}) = 2 :=
  (Nat.card_congr (graphFiberEquiv (attachingLinearFrameMap T turned) b)).trans (s.twoSheets _)

/-- A cover isomorphism over all linear frames exists exactly when the
orthogonal restriction matches. Both isomorphisms cover the fixed boundary
frame coordinates, including the cap boundary point. -/
theorem attachingLinearSpin_matchesCap_iff_orthogonal {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) :
    (∃ H : LinearHostSpinPullback T s turned ≃ₜ LinearBoundarySpinTotal,
      linearBoundarySpinProjection ∘ H = linearHostSpinProjection T s turned) ↔
    (∃ H : HostSpinPullback s (attachingFrameMap T turned) ≃ₜ Boundary × SpinPair,
      boundaryProjection ∘ H = HostSpinPullback.projection s (attachingFrameMap T turned)) := by
  let a := attachingFrameMap T turned
  let l := attachingLinearFrameMap T turned
  let r := boundaryFrameRetraction
  let q : C(Boundary × SpinPair, Boundary × SpinRotation) :=
    ⟨boundaryProjection,boundaryProjection_covering.continuous⟩
  let step : l.Homotopy (a.comp r) := {
    toContinuousMap := l.comp boundaryFrameReduction.toContinuousMap
    map_zero_left := fun w => congrArg l (boundaryFrameReduction.apply_zero w)
    map_one_left := fun w => congrArg l (boundaryFrameReduction.apply_one w) }
  obtain ⟨K,hK⟩ := homotopyHomeomorph s.projection s.covering step
  let flat := flattenPullback s.projection a r
  let reindexed : LinearHostSpinPullback T s turned ≃ₜ
      GraphCover (HostSpinPullback.projection s a) r := K.trans flat.symm
  have hBase (w : LinearHostSpinPullback T s turned) : (reindexed w).1.1 = w.1.1 := hK w
  have hBaseInv (w : GraphCover (HostSpinPullback.projection s a) r) :
      (reindexed.symm w).1.1 = w.1.1 :=
    (hBase (reindexed.symm w)).symm.trans
      (congrArg (fun u => u.1.1) (reindexed.apply_symm_apply w))
  let matchRetract := pullbackMatch_iff_of_retraction (HostSpinPullback.projection s a) q r
    boundaryFrameInclusion boundaryFrameRetraction_inclusion
  constructor
  · rintro ⟨H,hH⟩
    obtain ⟨G,hG⟩ := matchRetract.mp ⟨reindexed.symm.trans H,fun w =>
      (congrFun hH (reindexed.symm w)).trans (hBaseInv w)⟩
    exact ⟨G,funext hG⟩
  · rintro ⟨G,hG⟩
    obtain ⟨H,hH⟩ := matchRetract.mpr ⟨G,congrFun hG⟩
    exact ⟨reindexed.trans H,funext fun w => (hH (reindexed w)).trans (hBase w)⟩

/-- The marked spin label determines matching on the entire positive linear
boundary frame space. -/
theorem attachingLinearSpin_matchesCap_iff {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) :
    (∃ H : LinearHostSpinPullback T s turned ≃ₜ LinearBoundarySpinTotal,
      linearBoundarySpinProjection ∘ H = linearHostSpinProjection T s turned) ↔
      T.framedCore.monodromyBit s + (if turned then 1 else 0) = 1 :=
  (attachingLinearSpin_matchesCap_iff_orthogonal T s turned).trans (attachingSpin_matchesCap_iff T s turned)

/-- Exactly one of the two actual attaching maps matches the cap cover on all
positively ordered cap boundary frames. -/
theorem existsUnique_matchingLinearAttachingLabel {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) :
    ∃! turned : Bool, ∃ H : LinearHostSpinPullback T s turned ≃ₜ LinearBoundarySpinTotal,
      linearBoundarySpinProjection ∘ H = linearHostSpinProjection T s turned := by
  obtain ⟨j,hj,hUnique⟩ := existsUnique_matchingAttachingLabel T s
  exact ⟨j,(attachingLinearSpin_matchesCap_iff_orthogonal T s j).mpr hj,fun k hk =>
    hUnique k ((attachingLinearSpin_matchesCap_iff_orthogonal T s k).mp hk)⟩

end SmoothPoincare.Master3.Cap
