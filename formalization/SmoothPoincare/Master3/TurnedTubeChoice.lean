import SmoothPoincare.Master3.SmoothCircleClosing
import SmoothPoincare.Master3.AttachingCapReference
import DifferentialGeometry.Topology.Manifold.LocalDiffeomorph.Coordinates

/-!
# Swapping the spin surgery label by changing the reference tube

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
F3-E02, checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix
`078c0232dd509cd5`. Independent serving telemetry is unavailable.

The native positive turn identifies the old full-turn attachment with the
new reference attachment. Its inverse gives the other exact label change.
The quotient comparison uses these equalities on the entire radial collar.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Manifold Set
open scoped ContDiff Manifold ContinuousMap

namespace SmoothPoincare.Master3.CircleExterior.Chart

/-- The turn from the fixed reflected attachment to its full-turn version,
written on the ambient round tube. -/
def nativeFullTurn : Model ≃ₘ⟮model, model⟯ Model :=
  (Cap.ambientAttachingDiffeomorph false).symm.trans (Cap.ambientAttachingDiffeomorph true)

/-- Take the native turn when the old label is true and the inverse turn
when the old label is false. In either case the chosen attachment matches
pointwise after swapping the label. -/
def turnToSwap (oldLabel : Bool) : Model ≃ₘ⟮model, model⟯ Model :=
  if oldLabel then nativeFullTurn else nativeFullTurn.symm

@[simp] theorem turnToSwap_attachment (j : Bool) (p : Model) :
    turnToSwap j (Cap.ambientAttachingDiffeomorph (!j) p) = Cap.ambientAttachingDiffeomorph j p := by
  cases j
  · exact congrArg (Cap.ambientAttachingDiffeomorph false)
      ((Cap.ambientAttachingDiffeomorph true).symm_apply_apply p)
  · exact congrArg (Cap.ambientAttachingDiffeomorph true)
      ((Cap.ambientAttachingDiffeomorph false).symm_apply_apply p)

theorem turnToSwap_norm (j : Bool) (p : Model) : ‖(turnToSwap j p).2‖ = ‖p.2‖ := by
  obtain ⟨q, rfl⟩ := (Cap.ambientAttachingDiffeomorph (!j)).surjective p
  change ‖(turnToSwap j (Cap.ambientAttachingDiffeomorph (!j) q)).2‖ =
    ‖(Cap.ambientAttachingDiffeomorph (!j) q).2‖
  rw [turnToSwap_attachment, Cap.ambientAttachingDiffeomorph_norm, Cap.ambientAttachingDiffeomorph_norm]

/-- In the native complex normal coordinates this is multiplication by the
circle coordinate for the positive turn, and by its inverse for the reverse
turn. The axis and the circle coordinate are fixed. -/
theorem turnToSwap_apply (j : Bool) (p : Model) :
    Cap.ambientTubeCoordinates (turnToSwap j p) =
      (p.1, (Cap.normalCoordinates p.2).1,
        (if j then (p.1 : ℂ) else ((p.1⁻¹ : Circle) : ℂ)) * (Cap.normalCoordinates p.2).2) := by
  obtain ⟨q, rfl⟩ := (Cap.ambientAttachingDiffeomorph (!j)).surjective p
  let v := Cap.ambientAttachingDiffeomorph (!j) q
  change Cap.ambientTubeCoordinates (turnToSwap j (Cap.ambientAttachingDiffeomorph (!j) q)) =
    (v.1, (Cap.normalCoordinates v.2).1,
      (if j then (v.1 : ℂ) else ((v.1⁻¹ : Circle) : ℂ)) * (Cap.normalCoordinates v.2).2)
  rw [turnToSwap_attachment, Cap.ambientAttachingDiffeomorph_apply]
  have h := Cap.ambientAttachingDiffeomorph_apply (!j) q
  have h₁ : v.1 = q.1 := congrArg (fun u : CircleTube.Model => u.1) h
  have h₂ : Cap.normalCoordinates v.2 = ((Cap.normalCoordinates q.2).1,
      (if !j then (q.1 : ℂ) else 1) * star (Cap.normalCoordinates q.2).2) :=
    congrArg (fun u : CircleTube.Model => u.2) h
  rw [h₁, h₂]
  cases j
  · simp only [Bool.not_false, Bool.false_eq_true, ite_false, ite_true, one_mul]
    rw [← mul_assoc, ← Circle.coe_mul, inv_mul_cancel, Circle.coe_one, one_mul]
  · simp

variable {A : SpinCase} (T U : Chart A) (j : Bool)

/-- The two charts differ by the native turn of the indicated sign on the
whole open product tube, including its radial margin. -/
def ReparametrizedByTurn : Prop := ∀ p, U.param p = T.param (turnToSwap j p)

private theorem tubeImage_eq (h : T.ReparametrizedByTurn U j) (P : ℝ → Prop) :
    U.param '' {p : Model | P ‖p.2‖} = T.param '' {p : Model | P ‖p.2‖} := by
  ext x
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact ⟨turnToSwap j p, by simpa only [mem_ofPred_eq, turnToSwap_norm] using hp, (h p).symm⟩
  · rintro ⟨q, hq, rfl⟩
    obtain ⟨p, rfl⟩ := (turnToSwap j).surjective q
    change P ‖(turnToSwap j p).2‖ at hq
    exact ⟨p, by simpa only [mem_ofPred_eq, turnToSwap_norm] using hq, h p⟩

theorem turnExterior_eq (h : T.ReparametrizedByTurn U j) : T.exterior = U.exterior :=
  congrArg Set.compl ((T.tubeImage_eq U j h (fun r => r < 1)).symm)

private theorem outside_eq (h : T.ReparametrizedByTurn U j) :
    (T.outside : Set A.host.Carrier) = (U.outside : Set A.host.Carrier) := by
  ext x
  change (¬ ∃ p : TubeBody, T.param (p.1, p.2) = x) ↔ (¬ ∃ p : TubeBody, U.param (p.1, p.2) = x)
  have hBody (W : Chart A) : (∃ p : TubeBody, W.param (p.1, p.2) = x) ↔
      x ∈ W.param '' {q : Model | ‖q.2‖ ≤ 1} := by
    constructor
    · rintro ⟨⟨z,v⟩, he⟩
      exact ⟨(z, v), mem_closedBall_zero_iff.mp v.property, he⟩
    · rintro ⟨⟨z,v⟩, hv, he⟩
      exact ⟨(z, ⟨v, mem_closedBall_zero_iff.mpr hv⟩), he⟩
  rw [hBody T, hBody U, T.tubeImage_eq U j h (fun r => r ≤ 1)]

/-- A change of reference turn keeps the exterior points themselves fixed. -/
def turnExteriorHomeomorph (h : T.ReparametrizedByTurn U j) : T.exterior ≃ₜ U.exterior :=
  Homeomorph.setCongr (T.turnExterior_eq U j h)

private def turnOutsideDiffeomorph (h : T.ReparametrizedByTurn U j) : U.outside ≃ₘ⟮𝓡 4, 𝓡 4⟯ T.outside where
  toFun x := ⟨x, (congrArg (fun K : Set A.host.Carrier => (x : A.host.Carrier) ∈ K)
    (T.outside_eq U j h).symm).mp x.property⟩
  invFun x := ⟨x, (congrArg (fun K : Set A.host.Carrier => (x : A.host.Carrier) ∈ K)
    (T.outside_eq U j h)).mp x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  contMDiff_toFun := (ContMDiff.subtypeVal_comp_iff T.outside _).mp contMDiff_subtype_val
  contMDiff_invFun := (ContMDiff.subtypeVal_comp_iff U.outside _).mp contMDiff_subtype_val

private theorem attachedPoint_eq (h : T.ReparametrizedByTurn U j) (p : Cap.Boundary) :
    T.turnExteriorHomeomorph U j h (T.attach (Cap.attachingHomeomorph j) p) =
      U.attach (Cap.attachingHomeomorph (!j)) p := by
  apply Subtype.ext
  change (T.rim (Cap.attachingHomeomorph j p) : A.host.Carrier) =
    (U.rim (Cap.attachingHomeomorph (!j) p) : A.host.Carrier)
  rw [T.rim_apply, U.rim_apply]
  change T.param (Cap.ambientAttachingDiffeomorph j (p.1, p.2)) =
    U.param (Cap.ambientAttachingDiffeomorph (!j) (p.1, p.2))
  rw [h, turnToSwap_attachment]

private theorem collarTransition_ambient (k : Bool) (b : ℂ × SphereTwo) :
    collarTransition (Cap.attachingHomeomorph k) b = Cap.ambientAttachingDiffeomorph k
      (DifferentialGeometry.Topology.Manifold.sphereDirection (1 : Circle) b.1, ‖b.1‖ • (b.2 : Normal)) := by
  let p : Cap.Boundary := (DifferentialGeometry.Topology.Manifold.sphereDirection (1 : Circle) b.1, b.2)
  have hr : 1 + (‖b.1‖ - 1) = ‖b.1‖ := by ring
  have hCollar := Cap.ambientAttachingDiffeomorph_collar k p (‖b.1‖ - 1)
  rw [hr] at hCollar
  exact hCollar.symm

private theorem collarTransition_agrees (h : T.ReparametrizedByTurn U j) (b : ℂ × SphereTwo) :
    T.param (collarTransition (Cap.attachingHomeomorph j) b) =
      U.param (collarTransition (Cap.attachingHomeomorph (!j)) b) := by
  rw [collarTransition_ambient, collarTransition_ambient, h, turnToSwap_attachment]

private theorem contMDiff_of_samePatches {X : Type*} [TopologicalSpace X]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) X] (C : T.SmoothAtlas j) (F : T.Closing (Cap.attachingHomeomorph j) → X)
    (he : ContMDiff (𝓡 4) (𝓡 4) ∞ (F ∘ T.openExterior (Cap.attachingHomeomorph j)))
    (hc : ContMDiff capModel (𝓡 4) ∞ (F ∘ T.openCap (Cap.attachingHomeomorph j))) :
    letI := C.charts; ContMDiff (𝓡 4) (𝓡 4) ∞ F := by
  let := C.charts
  intro p
  rcases (T.open_patches_cover (Cap.attachingHomeomorph j)).symm.subset (mem_univ p) with ⟨x,rfl⟩ | ⟨x,rfl⟩
  · exact (C.exterior_local x).contMDiffAt_of_comp he.contMDiffAt
  · exact (C.cap_local x).contMDiffAt_of_comp hc.contMDiffAt

/-- When the reference tube is changed by the indicated turn, swapping the
label gives the same smooth closing, with the same actual cap and exterior
coordinates and the same marked belt. -/
theorem exists_turnClosingDiffeomorph (h : T.ReparametrizedByTurn U j)
    (C : T.SmoothAtlas j) (D : U.SmoothAtlas (!j)) :
    letI := C.charts; letI := D.charts
    ∃ F : T.Closing (Cap.attachingHomeomorph j) ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.Closing (Cap.attachingHomeomorph (!j)),
      (∀ p, F (T.capMap (Cap.attachingHomeomorph j) p) = U.capMap (Cap.attachingHomeomorph (!j)) p) ∧
      F '' T.belt (Cap.attachingHomeomorph j) = U.belt (Cap.attachingHomeomorph (!j)) ∧
      ∀ p, F (T.exteriorMap (Cap.attachingHomeomorph j) p) =
        U.exteriorMap (Cap.attachingHomeomorph (!j)) (T.turnExteriorHomeomorph U j h p) := by
  let := C.charts
  let := D.charts
  let H := Cap.attachingHomeomorph j
  let H' := Cap.attachingHomeomorph (!j)
  let X := T.turnExteriorHomeomorph U j h
  let g := (T.turnOutsideDiffeomorph U j h).symm
  obtain ⟨F, hX, hC, hBelt⟩ := T.exists_closingHomeomorph_of_commuting H U H' (Equiv.refl _)
    (Homeomorph.refl _) X (fun _ => rfl) (T.attachedPoint_eq U j h) (by simp)
  have hFcap (q : OpenBody) : F (T.openCap H q) = U.openCap H' q := by
    by_cases hr : ‖(q.1 : ℂ)‖ ≤ 1
    · rw [T.openCap_inner H q hr, U.openCap_inner H' q hr]
      exact hC _
    · have ht := le_of_not_ge hr
      rw [T.openCap_outer H q ht, U.openCap_outer H' q ht, hX]
      exact congrArg (U.exteriorMap H') (Subtype.ext (T.collarTransition_agrees U j h _))
  have hFext (x : T.outside) : F (T.openExterior H x) = U.openExterior H' (g x) := hX _
  have hs : ContMDiff (𝓡 4) (𝓡 4) ∞ F := contMDiff_of_samePatches T j C F
    ((D.exterior_local.contMDiff.comp g.contMDiff).congr hFext) (D.cap_local.contMDiff.congr hFcap)
  have hs' : ContMDiff (𝓡 4) (𝓡 4) ∞ F.symm := contMDiff_of_samePatches U (!j) D F.symm
    ((C.exterior_local.contMDiff.comp g.symm.contMDiff).congr
      (fun x => F.injective (((hFext _).trans (congrArg (U.openExterior H') (g.apply_symm_apply x))).trans
        (F.apply_symm_apply _).symm).symm))
    (C.cap_local.contMDiff.congr (fun x => F.injective ((hFcap x).trans (F.apply_symm_apply _).symm).symm))
  exact ⟨{F.toEquiv with contMDiff_toFun := hs, contMDiff_invFun := hs'}, hC, hBelt, hX⟩

end SmoothPoincare.Master3.CircleExterior.Chart

namespace SmoothPoincare.Master3.CircleExterior.Chart

open CircleTube

private theorem angle_roundCoordinates (p : AngleCoordinates) :
    Cap.ambientTubeCoordinates (angle (axialToRound p)) = angleParam p := by
  change (Circle.exp (2 * Real.pi * p.1), Cap.normalCoordinates (Cap.normalCoordinates.symm p.2)) = _
  rw [Cap.normalCoordinates.apply_symm_apply]
  rfl

private theorem turnToSwap_true_angle (p : AngleCoordinates) :
    turnToSwap true (angle (axialToRound p)) = angle (axialToRound (inAngle p)) := by
  apply Cap.ambientTubeCoordinates.injective
  change Cap.ambientTubeCoordinates (turnToSwap true (angle (axialToRound p))) =
    Cap.ambientTubeCoordinates (angle (axialToRound (inAngle p)))
  rw [turnToSwap_apply, angle_roundCoordinates]
  change (_, (Cap.normalCoordinates (Cap.normalCoordinates.symm p.2)).1,
    _ * (Cap.normalCoordinates (Cap.normalCoordinates.symm p.2)).2) = _
  rw [Cap.normalCoordinates.apply_symm_apply]
  rfl

private theorem axialFrame_unique {V : ConnectedClosedOrientedManifold.{0} 4}
    {f : AngleCoordinates → V.Carrier} {p : AngleCoordinates} {a b : PositiveFrame V}
    (ha : IsAngleFrame f p a) (hb : IsAngleFrame f p b) : a = b := by
  let b' : FrameFiber a := ⟨b, hb.point_eq.trans ha.point_eq.symm⟩
  have he : (⟨a, rfl⟩ : FrameFiber a) = b' := by
    apply frameFiber_eq_of_basis
    intro i
    have h (v : AngleCoordinates) : inFrame a v = inFrame b v := (ha.derivative v).symm.trans (hb.derivative v)
    fin_cases i
    · simpa [inFrame] using h (1, 0, 0)
    · simpa [inFrame] using h (0, 1, 0)
    · simpa [inFrame] using h (0, 0, 1)
    · simpa [inFrame] using h (0, 0, Complex.I)
  exact congrArg Subtype.val he

variable {A : SpinCase} (T U : Chart A)

/-- A positive turn of the actual parametrization applies the specified
native normal rotation to its core derivative frames. -/
theorem forwardTurn_coreFrame (h : T.ReparametrizedByTurn U true) (z : Circle) :
    U.frame (z, 0) = PositiveFrame.normalRotate z (T.frame (z, 0)) := by
  obtain ⟨θ, hθ⟩ := Circle.exp_surjective z
  let t := θ / (2 * Real.pi)
  let x : AngleCoordinates := (t, 0, 0)
  have hz : Circle.exp (2 * Real.pi * t) = z := by
    convert hθ using 2
    dsimp [t]
    field_simp
  have hx : angle (axialToRound x) = (z, (0 : Normal)) := by
    apply Prod.ext
    · exact hz
    · change Cap.normalCoordinates.symm (0, 0) = 0
      exact Cap.normalCoordinates.symm.map_zero
  have hU : IsAngleFrame (U.param ∘ angle ∘ axialToRound) x (U.frame (z, 0)) := by
    simpa only [hx] using U.axialAngleFrame x
  let φ : CircleTube.Model → A.host.Carrier := T.param ∘ Cap.ambientTubeCoordinates.symm
  have hφ : ContMDiff tubeModel (𝓡 4) ∞ φ := T.smooth.comp Cap.ambientTubeCoordinates.symm.contMDiff
  have hφeq : φ ∘ angleParam = T.param ∘ angle ∘ axialToRound := by
    funext p
    exact congrArg T.param (Cap.ambientTubeCoordinates.symm_apply_eq.mpr (angle_roundCoordinates p).symm)
  have hT : IsAngleFrame (φ ∘ angleParam) x (T.frame (z, 0)) := by
    rw [hφeq]
    simpa only [hx] using T.axialAngleFrame x
  have hTurn := isAngleFrame_twist_axis φ t 0 hφ.contMDiffAt hT
  have hparam : U.param ∘ angle ∘ axialToRound = φ ∘ twist ∘ angleParam := by
    funext p
    change U.param (angle (axialToRound p)) = φ (twist (angleParam p))
    rw [h, turnToSwap_true_angle]
    change T.param (angle (axialToRound (inAngle p))) = φ (angleParam (inAngle p))
    exact (congrFun hφeq (inAngle p)).symm
  rw [hparam] at hU
  exact (axialFrame_unique hU hTurn).trans
    (congrArg (fun w => PositiveFrame.normalRotate w (T.frame (z, 0))) hz)

private theorem bit_eq_of_cast {V : ConnectedClosedOrientedManifold.{0} 4} (s : SpinLift V)
    {a b : PositiveFrame V} (e : a = b) (γ : Path a a) (δ : Path b b)
    (h : γ.cast e.symm e.symm = δ) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) =
      s.monodromyBit b (FundamentalGroup.fromPath ⟦δ⟧) := by
  subst b
  exact congrArg (fun c : Path a a => s.monodromyBit a (FundamentalGroup.fromPath ⟦c⟧)) h

private theorem bit_forward (h : T.ReparametrizedByTurn U true) (s : SpinLift A.host) :
    U.framedCore.monodromyBit s = T.framedCore.monodromyBit s + 1 := by
  let L := T.framedCore
  let K := U.framedCore
  have hBase : K.frame = L.frame := by
    change U.nativeRadialFrames (1, 0) = T.nativeRadialFrames (1, 0)
    rw [nativeRadialFrames_zero, nativeRadialFrames_zero, T.forwardTurn_coreFrame U h,
      PositiveFrame.normalRotate_one]
  have hp : K.loop.cast hBase.symm hBase.symm = turnFrameLoop L.loop := by
    apply Path.ext
    funext t
    change U.nativeRadialFrames (normalTurnCirclePath t, 0) =
      PositiveFrame.normalRotate (normalTurnCirclePath t) (T.nativeRadialFrames (normalTurnCirclePath t, 0))
    rw [nativeRadialFrames_zero, nativeRadialFrames_zero, T.forwardTurn_coreFrame U h]
  exact (bit_eq_of_cast s hBase K.loop (turnFrameLoop L.loop) hp).trans
    (L.normalTurn_monodromyBit_eq_add_one s)

/-- Both directions of the actual tube turn change the spin bit by one. -/
theorem framedCore_bit_of_turn (j : Bool) (h : T.ReparametrizedByTurn U j) (s : SpinLift A.host) :
    U.framedCore.monodromyBit s = T.framedCore.monodromyBit s + 1 := by
  cases j
  · have hInv : U.ReparametrizedByTurn T true := by
      intro p
      change T.param p = U.param (nativeFullTurn p)
      rw [h]
      change T.param p = T.param (nativeFullTurn.symm (nativeFullTurn p))
      rw [nativeFullTurn.symm_apply_apply]
    have hBit := U.bit_forward T hInv s
    rw [hBit]
    exact (by decide : ∀ k : ZMod 2, k = k + 1 + 1) _
  · exact T.bit_forward U h s

/-- Either turn sign swaps the compatibility of both actual attaching labels. -/
theorem matchingLabel_of_turn (j k : Bool) (h : T.ReparametrizedByTurn U j) (s : SpinLift A.host) :
    (∃ H : Cap.HostSpinPullback s (Cap.attachingFrameMap T k) ≃ₜ Cap.Boundary × SpinFour.SpinPair,
      Cap.boundaryProjection ∘ H = Cap.HostSpinPullback.projection s (Cap.attachingFrameMap T k)) ↔
    (∃ H : Cap.HostSpinPullback s (Cap.attachingFrameMap U (!k)) ≃ₜ Cap.Boundary × SpinFour.SpinPair,
      Cap.boundaryProjection ∘ H = Cap.HostSpinPullback.projection s (Cap.attachingFrameMap U (!k))) := by
  rw [Cap.attachingSpin_matchesCap_iff, Cap.attachingSpin_matchesCap_iff, T.framedCore_bit_of_turn U j h s]
  exact (by decide : ∀ (m : ZMod 2) (b : Bool), m + (if b then 1 else 0) = 1 ↔
    m + 1 + (if !b then 1 else 0) = 1) _ _

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "Iₐ" => 𝓘(ℝ, AngleCoordinates)
local notation "Iᵣ" => 𝓘(ℝ, ℝ × Normal)

private def frequency (j : Bool) : ℝ := if j then 2 * Real.pi else -(2 * Real.pi)

private def signedAngleTurn (j : Bool) (p : AngleCoordinates) : AngleCoordinates :=
  (p.1, p.2.1, (Circle.exp (frequency j * p.1) : ℂ) * p.2.2)

private def signedPhase (j : Bool) (z : Circle) : ℂ := if j then z else (z⁻¹ : Circle)

private theorem signedPhase_angle (j : Bool) (t : ℝ) :
    signedPhase j (Circle.exp (2 * Real.pi * t)) = (Circle.exp (frequency j * t) : ℂ) := by
  cases j <;> simp [signedPhase, frequency, Circle.exp_neg, neg_mul]

private theorem turnToSwap_angle (j : Bool) (p : AngleCoordinates) :
    turnToSwap j (angle (axialToRound p)) = angle (axialToRound (signedAngleTurn j p)) := by
  apply Cap.ambientTubeCoordinates.injective
  change Cap.ambientTubeCoordinates (turnToSwap j (angle (axialToRound p))) =
    Cap.ambientTubeCoordinates (angle (axialToRound (signedAngleTurn j p)))
  rw [turnToSwap_apply, angle_roundCoordinates]
  change (Circle.exp (2 * Real.pi * p.1), (Cap.normalCoordinates (Cap.normalCoordinates.symm p.2)).1,
    signedPhase j (Circle.exp (2 * Real.pi * p.1)) * (Cap.normalCoordinates (Cap.normalCoordinates.symm p.2)).2) = _
  rw [Cap.normalCoordinates.apply_symm_apply, signedPhase_angle]
  rfl

private theorem turnToSwap_core (j : Bool) (z : Circle) : turnToSwap j (z, 0) = (z, 0) := by
  apply Cap.ambientTubeCoordinates.injective
  change Cap.ambientTubeCoordinates (turnToSwap j (z, 0)) = (z, Cap.normalCoordinates 0)
  rw [turnToSwap_apply, map_zero]
  simp

private theorem differentiable_signedAngleTurn (j : Bool) : Differentiable ℝ (signedAngleTurn j) := by
  unfold signedAngleTurn
  simp only [Circle.coe_exp]
  fun_prop

private theorem fderiv_signedAngleTurn (j : Bool) (x v : AngleCoordinates) :
    let phase : ℂ := Circle.exp (frequency j * x.1)
    fderiv ℝ (signedAngleTurn j) x v =
      (v.1, v.2.1, phase * v.2.2 + v.1 • (((frequency j : ℝ) : ℂ) * Complex.I * phase * x.2.2)) := by
  let k := frequency j
  have hPhase : HasDerivAt (fun t => (Circle.exp (k * t) : ℂ))
      ((k : ℂ) * Complex.I * (Circle.exp (k * x.1) : ℂ)) x.1 := by
    have h := ((((hasDerivAt_id x.1).const_mul k).ofReal_comp).mul_const Complex.I).cexp
    simpa [Circle.coe_exp, mul_comm] using h
  have hFst := hasFDerivAt_fst (𝕜 := ℝ) (p := x)
  have hSnd := hasFDerivAt_snd (𝕜 := ℝ) (p := x)
  have hAngle := hPhase.hasFDerivAt.comp x hFst
  have h := hFst.prodMk (hSnd.fst.prodMk (hAngle.mul hSnd.snd))
  refine (DFunLike.congr_fun h.fderiv v).trans ?_
  simp [smul_eq_mul]
  ring

private def angularCross (j : Bool) (q : Model) : ℂ :=
  (frequency j : ℂ) * Complex.I * signedPhase j q.1 * (Cap.normalCoordinates q.2).2

private def turnLinear (j : Bool) (q : Model) : AngleCoordinates →ₗ[ℝ] AngleCoordinates :=
  let angle := LinearMap.fst ℝ ℝ (ℝ × ℂ)
  let normal := LinearMap.snd ℝ ℝ (ℝ × ℂ)
  let axis := (LinearMap.fst ℝ ℝ ℂ).comp normal
  let plane := (LinearMap.snd ℝ ℝ ℂ).comp normal
  let rotated := (Algebra.lmul ℝ ℂ (signedPhase j q.1)).comp plane
  angle.prod (axis.prod (rotated + angle.smulRight (angularCross j q)))

private theorem turnLinear_apply (j : Bool) (q : Model) (v : AngleCoordinates) :
    turnLinear j q v = (v.1, v.2.1, signedPhase j q.1 * v.2.2 + v.1 • angularCross j q) := rfl

private theorem turnLinear_injective (j : Bool) (q : Model) : Function.Injective (turnLinear j q) := by
  apply LinearMap.ker_eq_bot.mp
  rw [LinearMap.ker_eq_bot']
  intro v h
  rw [turnLinear_apply] at h
  have hAngle : v.1 = 0 := congrArg Prod.fst h
  have hAxis : v.2.1 = 0 := congrArg (fun p : AngleCoordinates => p.2.1) h
  have hPlane : v.2.2 = 0 := by
    have hp := congrArg (fun p : AngleCoordinates => p.2.2) h
    change signedPhase j q.1 * v.2.2 + v.1 • angularCross j q = 0 at hp
    rw [hAngle, zero_smul, add_zero] at hp
    have hn : signedPhase j q.1 ≠ 0 := by cases j <;> simp [signedPhase]
    exact (mul_eq_zero.mp hp).resolve_left hn
  exact Prod.ext hAngle (Prod.ext hAxis hPlane)

private theorem continuous_turnLinear (j : Bool) : Continuous (fun p : Model × AngleCoordinates => turnLinear j p.1 p.2) := by
  have hz : Continuous (fun p : Model × AngleCoordinates => (p.1.1 : ℂ)) :=
    continuous_subtype_val.comp (continuous_fst.comp continuous_fst)
  have hp : Continuous (fun p : Model × AngleCoordinates => signedPhase j p.1.1) := by
    cases j
    · simp only [signedPhase, Bool.false_eq_true, ite_false, Circle.coe_inv_eq_conj]
      exact Complex.continuous_conj.comp hz
    · exact hz
  have hNorm : Continuous (fun p : Model × AngleCoordinates => Cap.normalCoordinates p.1.2) :=
    Cap.normalCoordinates.toContinuousLinearEquiv.continuous.comp (continuous_snd.comp continuous_fst)
  have hCross : Continuous (fun p : Model × AngleCoordinates => angularCross j p.1) :=
    (continuous_const.mul hp).mul (continuous_snd.comp hNorm)
  simp only [turnLinear_apply]
  exact (continuous_fst.comp continuous_snd).prodMk
    ((continuous_fst.comp (continuous_snd.comp continuous_snd)).prodMk
      ((hp.mul (continuous_snd.comp (continuous_snd.comp continuous_snd))).add
        ((continuous_fst.comp continuous_snd).smul hCross)))

private theorem fderiv_turnLinear (j : Bool) (x v : AngleCoordinates) :
    fderiv ℝ (signedAngleTurn j) x v = turnLinear j (angle (axialToRound x)) v := by
  rw [fderiv_signedAngleTurn, turnLinear_apply]
  have h : Cap.normalCoordinates (angle (axialToRound x)).2 = x.2 :=
    Cap.normalCoordinates.apply_symm_apply x.2
  change _ = (v.1, v.2.1, signedPhase j (Circle.exp (2 * Real.pi * x.1)) * v.2.2 +
    v.1 • ((frequency j : ℂ) * Complex.I * signedPhase j (Circle.exp (2 * Real.pi * x.1)) *
      (Cap.normalCoordinates (angle (axialToRound x)).2).2))
  rw [h, signedPhase_angle]

private def cartesianToAxial : E₄ ≃ₗ[ℝ] AngleCoordinates where
  toFun v := (v 0, v 1, ⟨v 2, v 3⟩)
  invFun v := !₂[v.1, v.2.1, v.2.2.re, v.2.2.im]
  left_inv v := by ext i; fin_cases i <;> rfl
  right_inv := by rintro ⟨t, a, ⟨b, c⟩⟩; rfl
  map_add' := by intro x y; rfl
  map_smul' := by
    intro r x
    apply Prod.ext
    · rfl
    · exact Prod.ext rfl (Complex.ext (by simp) (by simp))

private def cartesianTurn (j : Bool) (q : Model) : E₄ →L[ℝ] E₄ :=
  (cartesianToAxial.symm.toLinearMap.comp ((turnLinear j q).comp cartesianToAxial.toLinearMap)).toContinuousLinearMap

private theorem continuous_cartesianTurn (j : Bool) : Continuous (cartesianTurn j) := by
  apply continuous_clm_apply.mpr
  intro x
  let g : Model × AngleCoordinates → AngleCoordinates := fun p => turnLinear j p.1 p.2
  let k : Model → Model × AngleCoordinates := fun p => (p, cartesianToAxial x)
  have hg : Continuous g := continuous_turnLinear j
  have hk : Continuous k := continuous_id.prodMk continuous_const
  change Continuous (cartesianToAxial.symm ∘ g ∘ k)
  exact cartesianToAxial.symm.toContinuousLinearEquiv.continuous.comp (hg.comp hk)

private theorem cartesianTurn_det_pos (j : Bool) (q : Model) : 0 < (cartesianTurn j q).det := by
  have hBase : cartesianTurn j (1, 0) = ContinuousLinearMap.id ℝ E₄ := by
    apply ContinuousLinearMap.ext
    intro x
    have hVanishing (v : AngleCoordinates) : turnLinear j (1, 0) v = v := by
      rw [turnLinear_apply]
      cases j <;> simp [signedPhase, angularCross]
    change cartesianToAxial.symm (turnLinear j (1, 0) (cartesianToAxial x)) = x
    rw [hVanishing, cartesianToAxial.symm_apply_apply]
  let d := fun q => (cartesianTurn j q).det
  have hPos : 0 < d (1, 0) := by
    change 0 < (cartesianTurn j (1, 0)).det
    rw [hBase]
    change 0 < LinearMap.det (LinearMap.id : E₄ →ₗ[ℝ] E₄)
    rw [LinearMap.det_id]
    exact zero_lt_one
  have hCont : Continuous d := ContinuousLinearMap.continuous_det.comp (continuous_cartesianTurn j)
  have hInj (q : Model) : Function.Injective (cartesianTurn j q) :=
    cartesianToAxial.symm.injective.comp ((turnLinear_injective j q).comp cartesianToAxial.injective)
  by_contra! hn
  obtain ⟨p, hp⟩ := intermediate_value_univ q (1, 0) hCont (show (0 : ℝ) ∈ Icc (d q) (d (1, 0)) from ⟨hn, hPos.le⟩)
  exact (LinearMap.det_eq_zero_iff_ker_ne_bot.mp hp) (LinearMap.ker_eq_bot.mpr (hInj p))

private def turnCoordinateChange (j : Bool) : C(Model, PositiveFrameMap) :=
  ⟨fun q => ⟨cartesianTurn j q, cartesianTurn_det_pos j q⟩, (continuous_cartesianTurn j).subtype_mk _⟩

private theorem frameReference_cartesianToAxial {V : ConnectedClosedOrientedManifold.{0} 4}
    (a : PositiveFrame V) (v : AngleCoordinates) :
    frameReference a (cartesianToAxial.symm v) = inFrame a v := by
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  let x := cartesianToAxial.symm v
  have hx : x = ∑ i, x i • e i := by
    simpa only [e, EuclideanSpace.basisFun_repr] using (e.sum_repr x).symm
  have hSum : frameReference a (∑ i, x i • e i) = ∑ i, x i • a.basis i := by
    change (frameReference a).toLinearMap (∑ i, x i • e i) = _
    rw [map_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [map_smul]
    exact congrArg (fun w : E₄ => x i • w) (frameReference_basis a i)
  refine (congrArg (frameReference a) hx).trans (hSum.trans ?_)
  rw [Fin.sum_univ_four]
  rfl

private def reparamFrame (j : Bool) : C(Model, PositiveFrame A.host) :=
  ⟨fun q => Cap.changeFrame (T.frame (turnToSwap j q)) (turnCoordinateChange j q),
    Cap.continuous_changeFrame.comp
      ((T.frame.continuous.comp (turnToSwap j).continuous).prodMk (turnCoordinateChange j).continuous)⟩

private def reparamMap (j : Bool) : C(Model, A.host.Carrier) :=
  T.param.comp ⟨turnToSwap j, (turnToSwap j).continuous⟩

private theorem reparamFrame_axial (j : Bool) (x : AngleCoordinates) :
    IsAngleFrame (T.reparamMap j ∘ angle ∘ axialToRound) x (T.reparamFrame j (angle (axialToRound x))) := by
  let q := angle (axialToRound x)
  let y := signedAngleTurn j x
  let a := T.frame (turnToSwap j q)
  have hTurn : turnToSwap j q = angle (axialToRound y) := turnToSwap_angle j x
  have ha : IsAngleFrame (T.param ∘ angle ∘ axialToRound) y a := by
    rw [show a = T.frame (angle (axialToRound y)) from congrArg T.frame hTurn]
    exact T.axialAngleFrame y
  refine ⟨(Cap.changeFrame_point _ _).trans (T.frame_point _), ?_⟩
  intro v
  have hParam : T.reparamMap j ∘ angle ∘ axialToRound =
      (T.param ∘ angle ∘ axialToRound) ∘ signedAngleTurn j := by
    funext p
    exact congrArg T.param (turnToSwap_angle j p)
  have hf : MDifferentiableAt Iₐ (𝓡 4) (T.param ∘ angle ∘ axialToRound) y :=
    ((T.smooth.comp smooth_angle).comp axialToRound.contDiff.contMDiff).mdifferentiableAt (by simp)
  have hg : MDifferentiableAt Iₐ Iₐ (signedAngleTurn j) x :=
    (differentiable_signedAngleTurn j x).mdifferentiableAt
  rw [hParam]
  refine (mfderiv_comp_apply x hf hg v).trans ((ha.derivative _).trans ?_)
  have hDeriv : mfderiv Iₐ Iₐ (signedAngleTurn j) x v = turnLinear j q v :=
    (DFunLike.congr_fun mfderiv_eq_fderiv v).trans (fderiv_turnLinear j x v)
  refine (congrArg (inFrame a) hDeriv).trans ?_
  let b := Cap.changeFrame a (turnCoordinateChange j q)
  change inFrame a (turnLinear j q v) = inFrame b v
  rw [← frameReference_cartesianToAxial b v, Cap.frameReference_changeFrame]
  change _ = frameReference a (cartesianToAxial.symm (turnLinear j q (cartesianToAxial (cartesianToAxial.symm v))))
  rw [cartesianToAxial.apply_symm_apply, frameReference_cartesianToAxial]

private theorem reparamFrame_round (j : Bool) (q v : ℝ × Normal) :
    tangentMap Iᵣ (𝓡 4) (T.reparamMap j ∘ angle) ⟨q, v⟩ =
      ⟨(T.reparamFrame j (angle q)).point, v.1 • (T.reparamFrame j (angle q)).basis 0 +
        ∑ i : Fin 3, v.2 i • (T.reparamFrame j (angle q)).basis i.succ⟩ := by
  let p := axialToRound.symm q
  let w := axialToRound.symm v
  let a := T.reparamFrame j (angle q)
  have hq : axialToRound p = q := axialToRound.apply_symm_apply q
  have hv : axialToRound w = v := axialToRound.apply_symm_apply v
  have hAxial : IsAngleFrame (T.reparamMap j ∘ angle ∘ axialToRound) p a := by
    simpa only [hq] using T.reparamFrame_axial j p
  have hSmooth : ContMDiff Iᵣ (𝓡 4) ∞ (T.reparamMap j ∘ angle) :=
    (T.smooth.comp (turnToSwap j).contMDiff).comp smooth_angle
  have hf : MDifferentiableAt Iᵣ (𝓡 4) (T.reparamMap j ∘ angle) q :=
    hSmooth.mdifferentiableAt (by simp)
  have hg : MDifferentiableAt Iₐ Iᵣ axialToRound p := (axialToRound.differentiable p).mdifferentiableAt
  have hDeriv : mfderiv Iₐ Iᵣ axialToRound p w = v :=
    (DFunLike.congr_fun (mfderiv_eq_fderiv.trans axialToRound.toContinuousLinearMap.fderiv) w).trans hv
  have hInner := congrArg (mfderiv Iᵣ (𝓡 4) (T.reparamMap j ∘ angle) q) hDeriv
  have hChain := mfderiv_comp_apply_of_eq p hf hg hq w
  have hEval : mfderiv Iᵣ (𝓡 4) (T.reparamMap j ∘ angle) q v = inFrame a w :=
    hInner.symm.trans (hChain.symm.trans (hAxial.derivative w))
  apply Bundle.TotalSpace.ext
  · change T.reparamMap j (angle q) = (T.reparamFrame j (angle q)).point
    exact ((Cap.changeFrame_point (T.frame (turnToSwap j (angle q))) (turnCoordinateChange j (angle q))).trans
      (T.frame_point (turnToSwap j (angle q)))).symm
  · apply heq_of_eq
    refine hEval.trans ?_
    rw [Fin.sum_univ_three]
    change inFrame a w = v.1 • a.basis 0 +
      (v.2 0 • a.basis 1 + v.2 1 • a.basis 2 + v.2 2 • a.basis 3)
    change v.1 • a.basis 0 + v.2 0 • a.basis 1 + v.2 1 • a.basis 2 + v.2 2 • a.basis 3 = _
    simp only [add_assoc]

/-- The actual reparametrized chart. Its derivative basis is pushed through
the signed normal turn, including the angle derivative off the axis. -/
def turnedTube (j : Bool) : Chart A where
  param := T.reparamMap j
  openEmbedding := T.openEmbedding.comp (turnToSwap j).toHomeomorph.isOpenEmbedding
  localDiffeomorph := by
    change IsLocalDiffeomorph model (𝓡 4) ∞ (T.param ∘ turnToSwap j)
    exact DifferentialGeometry.isLocalDiffeomorph_comp (f := turnToSwap j) (g := T.param)
      T.localDiffeomorph (turnToSwap j).isLocalDiffeomorph
  marked := by
    have heq : (T.reparamMap j).comp ((ContinuousMap.id Circle).prodMk (.const _ 0)) = T.coreCircle := by
      ext z
      change T.param (turnToSwap j (z, 0)) = T.param (z, 0)
      rw [turnToSwap_core]
    rw [heq]
    exact T.marked
  frame := T.reparamFrame j
  frame_point q := (Cap.changeFrame_point _ _).trans (T.frame_point (turnToSwap j q))
  frame_derivative := T.reparamFrame_round j

theorem turnedTube_reparametrized (j : Bool) : T.ReparametrizedByTurn (T.turnedTube j) j := fun _ => rfl

/-- The native turn of the indicated sign switches the two geometric labels
and preserves the selected smooth marked filling. Both atlases are the ones
constructed on the actual quotients. -/
theorem exists_turnedTube_spinSelectedClosing (j : Bool)
    (h : ∃ H : Cap.HostSpinPullback A.spin (Cap.attachingFrameMap T j) ≃ₜ Cap.Boundary × SpinFour.SpinPair,
      Cap.boundaryProjection ∘ H = Cap.HostSpinPullback.projection A.spin (Cap.attachingFrameMap T j)) :
    let U := T.turnedTube j
    let H := Cap.attachingHomeomorph j
    let H' := Cap.attachingHomeomorph (!j)
    letI := (T.smoothAtlas j).charts
    letI := (U.smoothAtlas (!j)).charts
    (∃ Hs : Cap.HostSpinPullback A.spin (Cap.attachingFrameMap U (!j)) ≃ₜ Cap.Boundary × SpinFour.SpinPair,
      Cap.boundaryProjection ∘ Hs = Cap.HostSpinPullback.projection A.spin (Cap.attachingFrameMap U (!j))) ∧
    ∃ F : T.Closing H ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.Closing H',
      (∀ p, F (T.capMap H p) = U.capMap H' p) ∧ F '' T.belt H = U.belt H' := by
  exact ⟨(T.matchingLabel_of_turn (T.turnedTube j) j j (T.turnedTube_reparametrized j) A.spin).mp h, by
    obtain ⟨F, hC, hB, _⟩ := T.exists_turnClosingDiffeomorph (T.turnedTube j) j
      (T.turnedTube_reparametrized j) (T.smoothAtlas j) ((T.turnedTube j).smoothAtlas (!j))
    exact ⟨F, hC, hB⟩⟩

end SmoothPoincare.Master3.CircleExterior.Chart
