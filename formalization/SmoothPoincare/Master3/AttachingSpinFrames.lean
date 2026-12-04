import SmoothPoincare.Master3.CircleExterior
import SmoothPoincare.Master3.CircleAttachingMap
import SmoothPoincare.Master3.HostSpinPullback

/-!
# Positive frame loops from the chosen circle tube

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
F3-E02, checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix
`078c0232dd509cd5`. Independent serving telemetry is unavailable.

The chart gives a radial family along the north axis of the actual tube and
a framed loop representing the marked weight. The north-meridian derivative
columns determine its two spin bits. For supplied positive sections on the
whole boundary whose meridians have those columns, the construction gives
the canonical host pullback and the unique compatible cap label.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry.Topology Manifold
open scoped ContDiff Manifold ContinuousMap Topology

namespace SmoothPoincare.Master3.CircleExterior.Chart

open CircleTube

variable {A : SpinCase} (T : Chart A)

/-- The actual derivative frames of the tube chart on the radial annulus
from the marked core to the north meridian. -/
def nativeRadialFrames : C(Circle × unitInterval, PositiveFrame A.host) :=
  T.frame.comp ⟨fun p => (p.1, (p.2 : ℝ) • (Cap.north : Normal)), by fun_prop⟩

@[simp] theorem nativeRadialFrames_apply (z : Circle) (r : unitInterval) :
    T.nativeRadialFrames (z, r) = T.frame (z, (r : ℝ) • (Cap.north : Normal)) := rfl

@[simp] theorem nativeRadialFrames_zero (z : Circle) : T.nativeRadialFrames (z, 0) = T.frame (z, 0) := by
  simp [nativeRadialFrames_apply]

@[simp] theorem nativeRadialFrames_one (z : Circle) :
    T.nativeRadialFrames (z, 1) = T.frame (z, (Cap.north : Normal)) := by
  simp [nativeRadialFrames_apply]

private theorem transport_cast {X : Type*} [TopologicalSpace X] {x y b : X} (h : x = y)
    (p : Path y b) (γ : Path y y) :
    FundamentalGroup.fundamentalGroupMulEquivOfPath (p.cast h rfl)
        (FundamentalGroup.fromPath ⟦γ.cast h h⟧) =
      FundamentalGroup.fundamentalGroupMulEquivOfPath p (FundamentalGroup.fromPath ⟦γ⟧) := by
  subst y
  rfl

/-- The reference radial family gives the chart's framed marked core. -/
def framedCore : FramedWeightLoop A := by
  have hMarked : A.marksCircle T.coreCircle := T.marked
  let p := Classical.choose hMarked
  have hp : FundamentalGroup.fundamentalGroupMulEquivOfPath p
      (FundamentalGroup.map T.coreCircle 1
        (fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ)))) ∈ A.weight :=
    Classical.choose_spec hMarked
  let a := T.nativeRadialFrames (1, 0)
  let L := radialFrameLoop T.nativeRadialFrames 0
  have hPoint : a.point = T.coreCircle 1 := by
    simpa [a] using T.frame_point (1, 0)
  refine ⟨a, L, p.cast hPoint rfl, ?_⟩
  have hGen : fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ)) =
      FundamentalGroup.fromPath ⟦normalTurnCirclePath⟧ := by
    apply fundamentalGroupCircleEquivInt.injective
    rw [MulEquiv.apply_symm_apply, Cap.winding_normalTurn]
  have hProjection : L.map PositiveFrame.projection.continuous =
      (normalTurnCirclePath.map T.coreCircle.continuous).cast hPoint hPoint := by
    apply Path.ext
    funext t
    change (T.nativeRadialFrames (normalTurnCirclePath t, 0)).point = T.coreCircle (normalTurnCirclePath t)
    simpa using T.frame_point (normalTurnCirclePath t, 0)
  have hTransport := (congrArg (fun c : Path a.point a.point =>
    FundamentalGroup.fundamentalGroupMulEquivOfPath (p.cast hPoint rfl)
      (FundamentalGroup.fromPath ⟦c⟧)) hProjection).trans
    (transport_cast hPoint p (normalTurnCirclePath.map T.coreCircle.continuous))
  rw [hGen] at hp
  exact hTransport.symm ▸ hp

/-- The reference axial frames and their full normal turn, sampled in the
same actual chart. The labels agree at circle parameter one. -/
def attachingRadialFrames (turned : Bool) : C(Circle × unitInterval, PositiveFrame A.host) :=
  if turned then PositiveFrame.normalRotateMap.comp
    ((⟨Prod.fst, continuous_fst⟩ : C(Circle × unitInterval, Circle)).prodMk T.nativeRadialFrames)
  else T.nativeRadialFrames

@[simp] theorem attachingRadialFrames_false : T.attachingRadialFrames false = T.nativeRadialFrames := rfl

@[simp] theorem attachingRadialFrames_true_apply (z : Circle) (r : unitInterval) :
    T.attachingRadialFrames true (z, r) = PositiveFrame.normalRotate z (T.nativeRadialFrames (z, r)) := rfl

@[simp] theorem attachingRadialFrames_base (r : unitInterval) :
    T.attachingRadialFrames true (1, r) = T.nativeRadialFrames (1, r) := by simp

theorem attachingRadialFrames_turn_loop (r : unitInterval) :
    (radialFrameLoop (T.attachingRadialFrames true) r).cast
        (T.attachingRadialFrames_base r).symm (T.attachingRadialFrames_base r).symm =
      turnFrameLoop (radialFrameLoop T.nativeRadialFrames r) := by
  apply Path.ext
  funext t
  rfl

/-- Convert axial and complex coordinates to the chart's three real normals. -/
def axialToRound : AngleCoordinates ≃L[ℝ] ℝ × Normal :=
  (ContinuousLinearEquiv.refl ℝ ℝ).prodCongr Cap.normalCoordinates.symm.toContinuousLinearEquiv

theorem smooth_angle : ContMDiff 𝓘(ℝ, ℝ × Normal) model ∞ angle := by
  have hPhase : ContDiff ℝ ∞ (fun q : ℝ × Normal => 2 * Real.pi * q.1) := by fun_prop
  have hNormal : ContDiff ℝ ∞ (fun q : ℝ × Normal => q.2) := by fun_prop
  exact (contMDiff_circleExp.comp hPhase.contMDiff).prodMk hNormal.contMDiff

/-- The supplied chart's derivative, expressed in the axial and complex
coordinates of the actual attaching map. -/
theorem axialAngleFrame (p : AngleCoordinates) :
    IsAngleFrame (T.param ∘ angle ∘ axialToRound) p (T.frame (angle (axialToRound p))) := by
  refine ⟨T.frame_point _, ?_⟩
  intro v
  let x := axialToRound p
  have hHost : MDifferentiableAt 𝓘(ℝ, ℝ × Normal) (𝓡 4) (T.param ∘ angle) x :=
    (T.smooth.comp smooth_angle).mdifferentiableAt (by simp)
  have hCoords : MDifferentiableAt 𝓘(ℝ, AngleCoordinates) 𝓘(ℝ, ℝ × Normal) axialToRound p :=
    (axialToRound.differentiable p).mdifferentiableAt
  have hDerivative : mfderiv 𝓘(ℝ, AngleCoordinates) 𝓘(ℝ, ℝ × Normal) axialToRound p v = axialToRound v :=
    DFunLike.congr_fun (mfderiv_eq_fderiv.trans axialToRound.toContinuousLinearMap.fderiv) v
  have hChain := mfderiv_comp_apply p hHost hCoords v
  have hComp := congrArg (mfderiv 𝓘(ℝ, ℝ × Normal) (𝓡 4) (T.param ∘ angle) x) hDerivative
  have hChart := T.frame_derivative x (axialToRound v)
  have hColumns := congrArg (fun b : TangentBundle (𝓡 4) A.host.Carrier =>
    (show EuclideanSpace ℝ (Fin 4) from b.2)) hChart
  refine hChain.trans (hComp.trans (hColumns.trans ?_))
  let a := T.frame (angle x)
  change (axialToRound v).1 • a.basis 0 +
    ∑ i : Fin 3, (axialToRound v).2 i • a.basis i.succ = inFrame a v
  rw [Fin.sum_univ_three]
  change v.1 • a.basis 0 +
    (v.2.1 • a.basis 1 + v.2.2.re • a.basis 2 + v.2.2.im • a.basis 3) = inFrame a v
  simp only [inFrame, add_assoc]

/-- The actual host chart composed with the chosen smooth collar map, in
real angle, axial and complex plane coordinates. -/
def axialAttachingParam (turned : Bool) : AngleCoordinates → A.host.Carrier :=
  T.param ∘ Cap.ambientAttachingDiffeomorph turned ∘ angle ∘ axialToRound

theorem axialAttachingParam_eq (turned : Bool) :
    T.axialAttachingParam turned = (T.param ∘ angle ∘ axialToRound) ∘ Cap.attachingInAngle turned := by
  funext p
  have h := congrArg (fun q : Model => T.param q) (Cap.ambientTubeCoordinates.injective
    ((Cap.ambientAttachingDiffeomorph_inAngle turned p).trans
      (Cap.ambientTubeCoordinates.apply_symm_apply _).symm))
  exact h

/-- In the chosen host, the actual attaching derivative fixes the angle
and axial directions. On the complex directions it acts by the reflection
and, for the turned attachment, the circle phase. -/
theorem mfderiv_axialAttachingParam (turned : Bool) (t r : ℝ) (v : AngleCoordinates) :
    mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) (t, r, 0) v =
      inFrame (T.frame (angle (axialToRound (t, r, 0))))
        (v.1, v.2.1, (if turned then (Circle.exp (2 * Real.pi * t) : ℂ) else 1) * star v.2.2) := by
  let x : AngleCoordinates := (t, r, 0)
  have hFix : Cap.attachingInAngle turned x = x := by
    cases turned
    · change (t, r, star (0 : ℂ)) = (t, r, 0)
      rw [star_zero]
    · change inAngle (t, r, star (0 : ℂ)) = (t, r, 0)
      rw [star_zero, inAngle_axis]
  have hTurn : Differentiable ℝ inAngle := by
    unfold inAngle
    simp only [Circle.coe_exp]
    fun_prop
  have hAttach : Differentiable ℝ (Cap.attachingInAngle turned) := by
    cases turned
    · exact ContinuousLinearMap.differentiable _
    · exact hTurn.comp (ContinuousLinearMap.differentiable _)
  have hChart : MDifferentiableAt 𝓘(ℝ, AngleCoordinates) (𝓡 4)
      (T.param ∘ angle ∘ axialToRound) x :=
    ((T.smooth.comp smooth_angle).comp axialToRound.contDiff.contMDiff).mdifferentiableAt (by simp)
  rw [T.axialAttachingParam_eq turned]
  refine Eq.trans (mfderiv_comp_apply_of_eq x hChart (hAttach x).mdifferentiableAt hFix v) ?_
  refine Eq.trans ((T.axialAngleFrame x).derivative _) ?_
  exact congrArg (inFrame (T.frame (angle (axialToRound x))))
    ((DFunLike.congr_fun mfderiv_eq_fderiv v).trans (Cap.fderiv_attachingInAngle_axis turned t r v))

end SmoothPoincare.Master3.CircleExterior.Chart

namespace SmoothPoincare.Master3.Cap

open SpinFour

/-- Cartesian point in the cap disk, in a real period-one angle and signed
radial collar coordinate. The boundary has collar coordinate zero. -/
def diskCollarInAngle (p : ℝ × ℝ) : ℂ :=
  (1 + p.2) • (Circle.exp (2 * Real.pi * p.1) : ℂ)

private theorem phase_hasDerivAt (t : ℝ) :
    HasDerivAt (fun u => (Circle.exp (2 * Real.pi * u) : ℂ))
      ((Circle.exp (2 * Real.pi * t) : ℂ) * (((2 * Real.pi : ℝ) : ℂ) * Complex.I)) t := by
  have h := ((((hasDerivAt_id t).const_mul (2 * Real.pi)).ofReal_comp).mul_const Complex.I).cexp
  simpa [Circle.coe_exp] using h

/-- Disk radial speed is normalized to one. The positive unit circle tangent
has period-one angular speed `(2π)⁻¹` in the tube coordinates. -/
theorem fderiv_diskCollarInAngle (t : ℝ) (v : ℝ × ℝ) :
    fderiv ℝ diskCollarInAngle (t, 0) v =
      v.2 • (meridianColumns (Circle.exp (2 * Real.pi * t))).1 +
      (2 * Real.pi * v.1) • (meridianColumns (Circle.exp (2 * Real.pi * t))).2 := by
  let x : ℝ × ℝ := (t, 0)
  have hPhase : HasDerivAt (fun u => (Circle.exp (2 * Real.pi * u) : ℂ))
      ((Circle.exp (2 * Real.pi * x.1) : ℂ) * (((2 * Real.pi : ℝ) : ℂ) * Complex.I)) x.1 :=
    phase_hasDerivAt t
  have hAngle := hPhase.hasFDerivAt.comp x (hasFDerivAt_fst (𝕜 := ℝ) (p := x))
  have hRadius := (hasFDerivAt_const (1 : ℝ) x).add (hasFDerivAt_snd (𝕜 := ℝ) (p := x))
  have h := DFunLike.congr_fun (hRadius.smul hAngle).fderiv v
  calc
    fderiv ℝ diskCollarInAngle (t, 0) v = _ := h
    _ = _ := by
      let z : ℂ := Circle.exp (2 * Real.pi * t)
      change (1 + (0 : ℝ)) • (v.1 • (z * (((2 * Real.pi : ℝ) : ℂ) * Complex.I))) +
        (0 + v.2) • z = v.2 • z + (2 * Real.pi * v.1) • (Complex.I * z)
      simp only [add_zero, zero_add, one_smul, Complex.real_smul, Complex.ofReal_mul]
      ring

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓘(ℝ, E₄)

variable {V : ConnectedClosedOrientedManifold.{0} 4}

/-- Apply the positive coordinate map to the columns of the reference frame. -/
def changeFrame (a : PositiveFrame V) (L : PositiveFrameMap) : PositiveFrame V :=
  ((frameFiberCoordinates a).symm L).1

theorem changeFrame_point (a : PositiveFrame V) (L : PositiveFrameMap) :
    (changeFrame a L).point = a.point := ((frameFiberCoordinates a).symm L).2

theorem changeFrame_basis (a : PositiveFrame V) (L : PositiveFrameMap) (i : Fin 4) :
    (changeFrame a L).basis i =
      frameReference a (L.1 (EuclideanSpace.basisFun (Fin 4) ℝ i)) :=
  frameFiberCoordinates_symm_basis a L i

private theorem changeFrame_basis_sum (a : PositiveFrame V) (L : PositiveFrameMap) (i : Fin 4) :
    (changeFrame a L).basis i =
      ∑ j, (L.1 (EuclideanSpace.basisFun (Fin 4) ℝ i)) j • a.basis j := by
  rw [changeFrame_basis]
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  change frameReference a (L.1 (e i)) = _
  have h (x : E₄) : (∑ j, x j • e j) = x := by
    simpa only [e, EuclideanSpace.basisFun_repr] using e.sum_repr x
  calc
    _ = frameReference a (∑ j, (L.1 (e i)) j • e j) := congrArg (frameReference a) (h _).symm
    _ = _ := by
      simp only [map_sum, map_smul, e, frameReference_basis]
      rfl

theorem continuous_changeFrame :
    Continuous (fun p : PositiveFrame V × PositiveFrameMap => changeFrame p.1 p.2) := by
  apply continuous_induced_rng.2
  apply continuous_pi
  intro i
  apply continuous_iff_continuousAt.mpr
  intro p
  let e := trivializationAt E₄ (TangentSpace I₄) p.1.point
  have hPoint : Continuous (fun q : PositiveFrame V × PositiveFrameMap => q.1.point) :=
    (PositiveFrame.projection (V := V)).continuous.comp continuous_fst
  have hProjection : ContinuousAt (fun q : PositiveFrame V × PositiveFrameMap =>
      (changeFrame q.1 q.2).point) p := by
    simpa only [changeFrame_point] using hPoint.continuousAt
  apply (FiberBundle.continuousAt_totalSpace E₄ _).2
  refine ⟨hProjection, ?_⟩
  have hBase : ∀ᶠ q in 𝓝 p, q.1.point ∈ e.baseSet :=
    hPoint.continuousAt (e.open_baseSet.mem_nhds (mem_baseSet_trivializationAt _ _ _))
  have hCol (j : Fin 4) : ContinuousAt
      (fun q : PositiveFrame V × PositiveFrameMap => (e (q.1.columns j)).2) p := by
    have hContinuous : Continuous (fun q : PositiveFrame V × PositiveFrameMap => q.1.columns j) :=
      (continuous_apply j).comp (PositiveFrame.continuous_columns.comp continuous_fst)
    exact ((FiberBundle.continuousAt_totalSpace E₄ _).mp hContinuous.continuousAt).2
  have hCoefficient (j : Fin 4) : Continuous
      (fun q : PositiveFrame V × PositiveFrameMap =>
        (q.2.1 (EuclideanSpace.basisFun (Fin 4) ℝ i)) j) :=
    (EuclideanSpace.proj j).continuous.comp
      ((continuous_subtype_val.comp continuous_snd).clm_apply continuous_const)
  have hSum : ContinuousAt (fun q : PositiveFrame V × PositiveFrameMap =>
      ∑ j, (q.2.1 (EuclideanSpace.basisFun (Fin 4) ℝ i)) j • (e (q.1.columns j)).2) p := by
    exact tendsto_finsetSum _ fun j _ => (hCoefficient j).continuousAt.smul (hCol j)
  apply hSum.congr
  filter_upwards [hBase] with q hq
  change (∑ j, (q.2.1 (EuclideanSpace.basisFun (Fin 4) ℝ i)) j • (e (q.1.columns j)).2) =
    (e ⟨(changeFrame q.1 q.2).point, (changeFrame q.1 q.2).basis i⟩).2
  have hTotal : (⟨(changeFrame q.1 q.2).point, (changeFrame q.1 q.2).basis i⟩ :
      TangentBundle I₄ V.Carrier) = ⟨q.1.point, (changeFrame q.1 q.2).basis i⟩ := by
    apply Bundle.TotalSpace.ext
    · exact changeFrame_point q.1 q.2
    · rfl
  rw [hTotal]
  simp only [PositiveFrame.columns, changeFrame_basis_sum,
    ← Trivialization.continuousLinearMapAt_apply_of_mem ℝ e hq, map_sum, map_smul]

theorem frameReference_changeFrame (a : PositiveFrame V) (L : PositiveFrameMap) (v : E₄) :
    frameReference (changeFrame a L) v = frameReference a (L.1 v) := by
  have h : (frameReference (changeFrame a L)).toLinearMap =
      (frameReference a).toLinearMap.comp L.1.toLinearMap := by
    apply (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.ext
    intro i
    change frameReference (changeFrame a L) (EuclideanSpace.basisFun (Fin 4) ℝ i) = _
    rw [frameReference_basis, changeFrame_basis]
    rfl
  exact DFunLike.congr_fun h v

private def northCapMatrix : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, (2 * Real.pi)⁻¹; 0, 0, 1, 0; 1, 0, 0, 0; 0, -1, 0, 0]

/-- At the north meridian the moving cap columns, in quaternion order,
correspond to the host chart's first sphere column, reflected second sphere
column, axial radius, and positively rescaled period-one angle tangent. -/
def northCapChange : PositiveFrameMap := by
  let e := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  refine ⟨(northCapMatrix.toLin e e).toContinuousLinearMap, ?_⟩
  change 0 < LinearMap.det (northCapMatrix.toLin e e)
  rw [LinearMap.det_toLin]
  have hDet : northCapMatrix.det = (2 * Real.pi)⁻¹ := by
    have h23 : (3 : Fin 4).succAbove (2 : Fin 3) = (2 : Fin 4) := by decide
    norm_num [northCapMatrix, Matrix.det_succ_row_zero, Fin.sum_univ_succ, h23]
  rw [hDet]
  positivity

theorem northCapChange_on_basis :
    let e := EuclideanSpace.basisFun (Fin 4) ℝ
    northCapChange.1 (e 0) = e 2 ∧ northCapChange.1 (e 1) = -e 3 ∧
      northCapChange.1 (e 2) = e 1 ∧ northCapChange.1 (e 3) = (2 * Real.pi)⁻¹ • e 0 := by
  let e := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  have h (i : Fin 4) : northCapChange.1 (e i) = ∑ j, northCapMatrix j i • e j :=
    Matrix.toLin_self e e northCapMatrix i
  exact ⟨(h 0).trans (by simp [e, northCapMatrix, Fin.sum_univ_succ]),
    (h 1).trans (by simp [e, northCapMatrix, Fin.sum_univ_succ]),
    (h 2).trans (by simp [e, northCapMatrix, Fin.sum_univ_succ]),
    (h 3).trans (by simp [e, northCapMatrix, Fin.sum_univ_succ])⟩

/-- The constant positive change of basis preserves the actual host point. -/
def northCapAdaptedFrame (a : PositiveFrame V) : PositiveFrame V := changeFrame a northCapChange

@[simp] theorem northCapAdaptedFrame_point (a : PositiveFrame V) :
    (northCapAdaptedFrame a).point = a.point := changeFrame_point a northCapChange

theorem northCapAdaptedFrame_basis (a : PositiveFrame V) :
    (northCapAdaptedFrame a).basis 0 = a.basis 2 ∧
    (northCapAdaptedFrame a).basis 1 = -a.basis 3 ∧
    (northCapAdaptedFrame a).basis 2 = a.basis 1 ∧
    (northCapAdaptedFrame a).basis 3 = (2 * Real.pi)⁻¹ • a.basis 0 := by
  have h (i : Fin 4) : (northCapAdaptedFrame a).basis i = ∑ j, northCapMatrix j i • a.basis j := by
    rw [northCapAdaptedFrame, changeFrame_basis_sum]
    let e := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
    apply Finset.sum_congr rfl
    intro j _
    have hEntry := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M j i)
      (LinearMap.toMatrix_toLin e e northCapMatrix)
    rw [LinearMap.toMatrix_apply] at hEntry
    exact congrArg (fun c : ℝ => c • a.basis j) hEntry
  refine ⟨(h 0).trans ?_, (h 1).trans ?_, (h 2).trans ?_, (h 3).trans ?_⟩ <;>
    (simp [northCapMatrix, Fin.sum_univ_succ]; rfl)

/-- Apply the same positive north-meridian change throughout the radial
family, keeping the chart's host points. -/
def northCapAdaptedRadialFrames {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) : C(Circle × unitInterval, PositiveFrame A.host) :=
  ⟨fun p => northCapAdaptedFrame (T.attachingRadialFrames turned p),
    continuous_changeFrame.comp ((T.attachingRadialFrames turned).continuous.prodMk continuous_const)⟩

/-- The actual chart-and-attachment derivative sends the sphere directions,
disk radial and positive disk tangent to the north-meridian frame in that
order. The disk tangent uses the inverse period-one angle scale. -/
theorem mfderiv_northMeridianColumns {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (t : ℝ) :
    let z := Circle.exp (2 * Real.pi * t)
    let a := northCapAdaptedRadialFrames T turned (z, 1)
    let D := mfderiv 𝓘(ℝ, CircleTube.AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) (t, 1, 0)
    D (0, 0, 1) = a.basis 0 ∧ D (0, 0, Complex.I) = a.basis 1 ∧
      D (0, 1, 0) = a.basis 2 ∧ D ((2 * Real.pi)⁻¹, 0, 0) = a.basis 3 := by
  let z := Circle.exp (2 * Real.pi * t)
  let native := T.frame (z, (north : CircleExterior.Normal))
  let framed := T.attachingRadialFrames turned (z, 1)
  let D := mfderiv 𝓘(ℝ, CircleTube.AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) (t, 1, 0)
  have hAxis : CircleExterior.angle (CircleExterior.Chart.axialToRound (t, 1, 0)) =
      (z, (north : CircleExterior.Normal)) := by
    apply Prod.ext
    · rfl
    · apply normalCoordinates.injective
      change normalCoordinates (normalCoordinates.symm (1, 0)) = normalCoordinates (north : _)
      rw [normalCoordinates.apply_symm_apply, normalCoordinates_north]
  have hEval (v : CircleTube.AngleCoordinates) : D v = CircleTube.inFrame native
      (v.1, v.2.1, (if turned then (z : ℂ) else 1) * star v.2.2) := by
    refine (T.mfderiv_axialAttachingParam turned t 1 v).trans ?_
    exact congrArg (fun q : CircleExterior.Model => (show E₄ from CircleTube.inFrame (T.frame q)
      (v.1, v.2.1, (if turned then (z : ℂ) else 1) * star v.2.2))) hAxis
  have hReflect (v : CircleTube.AngleCoordinates) :
      D v = CircleTube.inFrame framed (v.1, v.2.1, star v.2.2) := by
    cases turned
    · have hSame : framed = native := T.nativeRadialFrames_one z
      rw [hSame]
      simpa only [Bool.false_eq_true, ite_false, one_mul] using hEval v
    · have hTurn := CircleTube.derivative_inFrame t native (v.1, v.2.1, star v.2.2)
      rw [CircleTube.fderiv_inAngle_core] at hTurn
      have hSame : framed = PositiveFrame.normalRotate z native :=
        congrArg (PositiveFrame.normalRotate z) (T.nativeRadialFrames_one z)
      rw [hSame]
      exact (hEval v).trans hTurn
  obtain ⟨h0, h1, h2, h3⟩ := northCapAdaptedFrame_basis framed
  change D (0, 0, 1) = (northCapAdaptedFrame framed).basis 0 ∧
    D (0, 0, Complex.I) = (northCapAdaptedFrame framed).basis 1 ∧
    D (0, 1, 0) = (northCapAdaptedFrame framed).basis 2 ∧
    D ((2 * Real.pi)⁻¹, 0, 0) = (northCapAdaptedFrame framed).basis 3
  refine ⟨(hReflect (0, 0, 1)).trans ?_, (hReflect (0, 0, Complex.I)).trans ?_,
    (hReflect (0, 1, 0)).trans ?_, (hReflect ((2 * Real.pi)⁻¹, 0, 0)).trans ?_⟩
  · rw [h0]
    simp [CircleTube.inFrame]
    rfl
  · rw [h1]
    simp [CircleTube.inFrame]
    rfl
  · rw [h2]
    simp [CircleTube.inFrame]
    rfl
  · rw [h3]
    simp [CircleTube.inFrame]
    rfl

private theorem changeFrame_identity (a : PositiveFrame V) : changeFrame a identityPositiveFrameMap = a := by
  change ((frameFiberCoordinates a).symm identityPositiveFrameMap).1 = a
  rw [← frameFiberCoordinates_self a, Homeomorph.symm_apply_apply]

private theorem positiveFrameMap_joined (L : PositiveFrameMap) : Joined identityPositiveFrameMap L := by
  obtain ⟨orthogonal, hPositive, hOrthogonal⟩ := positiveFrameReduction_one L
  obtain ⟨g, hg⟩ := exists_inCoordinates_eq orthogonal hPositive
  have hTarget : inCoordinates g = positiveFrameReduction (1, L) :=
    (Subtype.ext hg).trans hOrthogonal.symm
  let : SimplyConnectedSpace SpinPair := spinPair_simplyConnected
  let : PathConnectedSpace SpinRotation :=
    rotationProjection_surjective.pathConnectedSpace continuous_rotationProjection
  let circlePath := PathConnectedSpace.somePath (rotationProjection 1) g
  let first := (circlePath.map inCoordinates.continuous).cast inCoordinates_identity.symm hTarget.symm
  let second : Path L (positiveFrameReduction (1, L)) := {
    toFun := fun t => positiveFrameReduction (t, L)
    continuous_toFun := positiveFrameReduction.continuous.comp (continuous_id.prodMk continuous_const)
    source' := positiveFrameReduction_zero L
    target' := rfl }
  exact ⟨first.trans second.symm⟩

private theorem bit_eq_of_path_cast {a b : PositiveFrame V} (s : SpinLift V)
    (hab : a = b) (γ : Path a a) (δ : Path b b) (hPath : γ.cast hab.symm hab.symm = δ) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) =
      s.monodromyBit b (FundamentalGroup.fromPath ⟦δ⟧) := by
  subst b
  exact congrArg (fun p : Path a a => s.monodromyBit a (FundamentalGroup.fromPath ⟦p⟧)) hPath

/-- The constant positive change to the cap's north-meridian columns
preserves the spin bit at every sampled radius. The path of change-of-basis
matrices is obtained from Gram–Schmidt and the connected quaternion rotation
group. -/
theorem northCapAdaptedRadialFrames_bit_eq {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) (r : unitInterval) :
    s.monodromyBit (northCapAdaptedRadialFrames T turned (1, r))
        (FundamentalGroup.fromPath ⟦CircleTube.radialFrameLoop (northCapAdaptedRadialFrames T turned) r⟧) =
      s.monodromyBit (T.attachingRadialFrames turned (1, r))
        (FundamentalGroup.fromPath ⟦CircleTube.radialFrameLoop (T.attachingRadialFrames turned) r⟧) := by
  obtain ⟨path⟩ := positiveFrameMap_joined northCapChange
  let frames := T.attachingRadialFrames turned
  let changeFamily : C(Circle × unitInterval, PositiveFrame A.host) :=
    ⟨fun p => changeFrame (frames (p.1, r)) (path p.2), continuous_changeFrame.comp
      ((CircleTube.radialFrameSection frames r).continuous.comp continuous_fst |>.prodMk
        (path.continuous.comp continuous_snd))⟩
  have hZero (z : Circle) : changeFamily (z, 0) = frames (z, r) := by
    change changeFrame (frames (z, r)) (path 0) = _
    rw [path.source, changeFrame_identity]
  have hOne (z : Circle) : changeFamily (z, 1) = northCapAdaptedRadialFrames T turned (z, r) := by
    change changeFrame (frames (z, r)) (path 1) = changeFrame (frames (z, r)) northCapChange
    rw [path.target]
  have hCore : ((CircleTube.radialFrameLoop changeFamily 0).cast (hZero 1).symm (hZero 1).symm) =
      CircleTube.radialFrameLoop frames r := by
    apply Path.ext
    funext t
    exact hZero (normalTurnCirclePath t)
  have hRim : ((CircleTube.radialFrameLoop changeFamily 1).cast (hOne 1).symm (hOne 1).symm) =
      CircleTube.radialFrameLoop (northCapAdaptedRadialFrames T turned) r := by
    apply Path.ext
    funext t
    exact hOne (normalTurnCirclePath t)
  exact ((bit_eq_of_path_cast s (hOne 1) _ _ hRim).symm.trans
    (CircleTube.radialFrameLoop_monodromyBit changeFamily s).symm).trans
      (bit_eq_of_path_cast s (hZero 1) _ _ hCore)

/-- The geometric north-meridian columns have the marked core bit at the
reference attachment and the opposite bit for the turned attachment. -/
theorem northCapAdaptedRadialFrames_bit_eq_core {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) :
    s.monodromyBit (northCapAdaptedRadialFrames T turned (1, 1))
        (FundamentalGroup.fromPath ⟦CircleTube.radialFrameLoop (northCapAdaptedRadialFrames T turned) 1⟧) =
      T.framedCore.monodromyBit s + (if turned then 1 else 0) := by
  refine (northCapAdaptedRadialFrames_bit_eq T s turned 1).trans
    ((CircleTube.radialFrameLoop_monodromyBit (T.attachingRadialFrames turned) s).symm.trans ?_)
  cases turned
  · change T.framedCore.monodromyBit s = T.framedCore.monodromyBit s + 0
    simp
  · refine (bit_eq_of_path_cast s (T.attachingRadialFrames_base 0) _ _
      (T.attachingRadialFrames_turn_loop 0)).trans ?_
    rw [s.turnFrameLoop_monodromyBit, s.normalFrameTurn_monodromyBit_eq_one]
    rfl

/-- Right quaternion action on a continuous section of positive host frames.
With the pushforward of the cap reference frame as section, this is its
extension to all the cap's orthonormal frame coordinates. -/
def frameMapFromSection (a : C(Boundary, PositiveFrame V)) :
    C(Boundary × SpinRotation, PositiveFrame V) :=
  ⟨fun p => changeFrame (a p.1) (inCoordinates p.2),
    continuous_changeFrame.comp ((a.continuous.comp continuous_fst).prodMk
      (inCoordinates.continuous.comp continuous_snd))⟩

theorem frameMapFromSection_point (a : C(Boundary, PositiveFrame V)) (b : Boundary) (g : SpinRotation) :
    (frameMapFromSection a (b, g)).point = (a b).point := changeFrame_point _ _

theorem frameMapFromSection_basis (a : C(Boundary, PositiveFrame V)) (b : Boundary)
    (g : SpinRotation) (i : Fin 4) :
    (frameMapFromSection a (b, g)).basis i =
      frameReference (a b) ((inCoordinates g).1 (EuclideanSpace.basisFun (Fin 4) ℝ i)) :=
  changeFrame_basis _ _ _

@[simp] theorem frameMapFromSection_identity (a : C(Boundary, PositiveFrame V)) (b : Boundary) :
    frameMapFromSection a (b, rotationProjection 1) = a b := by
  change ((frameFiberCoordinates (a b)).symm (inCoordinates (rotationProjection 1))).1 = a b
  rw [inCoordinates_identity, ← frameFiberCoordinates_self (a b), Homeomorph.symm_apply_apply]

private theorem changeFrame_fullTurn (a : PositiveFrame V) (t : unitInterval) :
    changeFrame a (inCoordinates (fullTurn t)) = normalFrameTurn a t := by
  let b : FrameFiber a := ⟨normalFrameTurn a t, normalFrameTurn_point a t⟩
  change ((frameFiberCoordinates a).symm (inCoordinates (fullTurn t))).1 = b.1
  apply congrArg Subtype.val
  apply frameFiber_eq_of_basis
  intro i
  obtain ⟨h0, h1, h2, h3⟩ := inCoordinates_fullTurn_basis t
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  let θ := 2 * Real.pi * (t : ℝ)
  let z := Circle.exp θ
  have hRe : (z : ℂ).re = Real.cos θ := Complex.exp_ofReal_mul_I_re _
  have hIm : (z : ℂ).im = Real.sin θ := Complex.exp_ofReal_mul_I_im _
  change (changeFrame a (inCoordinates (fullTurn t))).basis i =
    (PositiveFrame.normalRotate z a).basis i
  rw [changeFrame_basis]
  fin_cases i
  · change frameReference a ((inCoordinates (fullTurn t)).1 (e 0)) =
      (PositiveFrame.normalRotate z a).basis 0
    rw [h0, frameReference_basis]
    exact (PositiveFrame.normalRotate_basis_zero z a).symm
  · change frameReference a ((inCoordinates (fullTurn t)).1 (e 1)) =
      (PositiveFrame.normalRotate z a).basis 1
    rw [h1, frameReference_basis]
    exact (PositiveFrame.normalRotate_basis_one z a).symm
  · change frameReference a ((inCoordinates (fullTurn t)).1 (e 2)) =
      (PositiveFrame.normalRotate z a).basis 2
    rw [h2, map_add, map_smul, map_smul, frameReference_basis, frameReference_basis,
      PositiveFrame.normalRotate_basis_two, hRe, hIm]
    rfl
  · change frameReference a ((inCoordinates (fullTurn t)).1 (e 3)) =
      (PositiveFrame.normalRotate z a).basis 3
    rw [h3, map_add, map_smul, map_smul, frameReference_basis, frameReference_basis,
      PositiveFrame.normalRotate_basis_three, hRe, hIm]
    rfl

/-- On a fixed cap boundary point the full quaternion turn maps pointwise to
the specified full turn of the last two columns of its image frame. -/
theorem frameMapFromSection_vertical (a : C(Boundary, PositiveFrame V)) (p : SphereTwo) :
    (((Path.refl ((1 : Circle), p)).prod fullTurn).map (frameMapFromSection a).continuous) =
      normalFrameTurn (frameMapFromSection a ((1, p), rotationProjection 1)) := by
  apply Path.ext
  funext t
  change changeFrame (a (1, p)) (inCoordinates (fullTurn t)) =
    normalFrameTurn (frameMapFromSection a ((1, p), rotationProjection 1)) t
  rw [frameMapFromSection_identity, changeFrame_fullTurn]

/-- For the section-induced boundary frame map the reference vertical
normalization required by the host spin pullback is automatic. -/
theorem frameMapFromSection_matchesCap_iff (s : SpinLift V)
    (a : C(Boundary, PositiveFrame V)) (p : SphereTwo) :
    (∃ H : HostSpinPullback s (frameMapFromSection a) ≃ₜ Boundary × SpinPair,
      boundaryProjection ∘ H = HostSpinPullback.projection s (frameMapFromSection a)) ↔
      s.monodromyBit (frameMapFromSection a ((1, p), rotationProjection 1))
      (FundamentalGroup.fromPath ⟦(framedMeridian p).map (frameMapFromSection a).continuous⟧) = 1 := by
  apply HostSpinPullback.matchesCap_iff_hostMeridianBit
  rw [frameMapFromSection_vertical]

/-- A positive frame section whose moving north meridian has the actual
seam derivative columns identifies with the adapted radial family there. -/
theorem frameMapFromSection_meridian_eq_of_columns {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (a : C(Boundary, PositiveFrame A.host)) (t : unitInterval)
    (hPoint : (frameMapFromSection a (framedMeridian north t)).point =
      T.param (normalTurnCirclePath t, (north : CircleExterior.Normal)))
    (hColumns :
      let b := frameMapFromSection a (framedMeridian north t)
      let D := mfderiv 𝓘(ℝ, CircleTube.AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) ((t : ℝ), 1, 0)
      D (0, 0, 1) = b.basis 0 ∧ D (0, 0, Complex.I) = b.basis 1 ∧
        D (0, 1, 0) = b.basis 2 ∧ D ((2 * Real.pi)⁻¹, 0, 0) = b.basis 3) :
    frameMapFromSection a (framedMeridian north t) =
      northCapAdaptedRadialFrames T turned (normalTurnCirclePath t, 1) := by
  let b := frameMapFromSection a (framedMeridian north t)
  let c := northCapAdaptedRadialFrames T turned (normalTurnCirclePath t, 1)
  have hc : c.point = T.param (normalTurnCirclePath t, (north : CircleExterior.Normal)) := by
    change (northCapAdaptedFrame (T.attachingRadialFrames turned (normalTurnCirclePath t, 1))).point = _
    rw [northCapAdaptedFrame_point]
    cases turned
    · simpa only [CircleExterior.Chart.attachingRadialFrames_false,
        CircleExterior.Chart.nativeRadialFrames_one] using T.frame_point (normalTurnCirclePath t, north)
    · simpa only [CircleExterior.Chart.attachingRadialFrames_true_apply, PositiveFrame.normalRotate_point,
        CircleExterior.Chart.nativeRadialFrames_one] using T.frame_point (normalTurnCirclePath t, north)
  let c' : FrameFiber b := ⟨c, hc.trans hPoint.symm⟩
  change b = c'.1
  apply congrArg Subtype.val
  apply frameFiber_eq_of_basis
  intro i
  obtain ⟨b0, b1, b2, b3⟩ := hColumns
  obtain ⟨c0, c1, c2, c3⟩ := mfderiv_northMeridianColumns T turned (t : ℝ)
  fin_cases i
  · exact b0.symm.trans c0
  · exact b1.symm.trans c1
  · exact b2.symm.trans c2
  · exact b3.symm.trans c3

/-- A section giving the indicated derivative columns on the north meridian
passes the cap comparison precisely at the corresponding core bit. The
north-column hypothesis compares actual based frame paths. -/
theorem frameMapFromSection_matchesCap_iff_coreBit {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) (a : C(Boundary, PositiveFrame A.host))
    (hNorth : ∀ t : unitInterval, frameMapFromSection a (framedMeridian north t) =
      northCapAdaptedRadialFrames T turned (normalTurnCirclePath t, 1)) :
    (∃ H : HostSpinPullback s (frameMapFromSection a) ≃ₜ Boundary × SpinPair,
      boundaryProjection ∘ H = HostSpinPullback.projection s (frameMapFromSection a)) ↔
      T.framedCore.monodromyBit s + (if turned then 1 else 0) = 1 := by
  have hBase : frameMapFromSection a ((1, north), rotationProjection 1) =
      northCapAdaptedRadialFrames T turned (1, 1) := by
    simpa only [Path.source] using hNorth 0
  have hLoop : ((framedMeridian north).map (frameMapFromSection a).continuous).cast hBase.symm hBase.symm =
      CircleTube.radialFrameLoop (northCapAdaptedRadialFrames T turned) 1 := by
    apply Path.ext
    funext t
    exact hNorth t
  have hBit := (bit_eq_of_path_cast s hBase _ _ hLoop).trans (northCapAdaptedRadialFrames_bit_eq_core T s turned)
  exact (frameMapFromSection_matchesCap_iff s a north).trans (congrArg (fun m => m = (1 : ZMod 2)) hBit).to_iff

/-- If the two supplied sections realize the indicated north-meridian
columns, the reference and turned attachments have a unique compatible cap. -/
theorem existsUnique_matchingNorthLabel {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (a : Bool → C(Boundary, PositiveFrame A.host))
    (hNorth : ∀ (turned : Bool) (t : unitInterval), frameMapFromSection (a turned) (framedMeridian north t) =
      northCapAdaptedRadialFrames T turned (normalTurnCirclePath t, 1)) :
    ∃! turned : Bool, ∃ H : HostSpinPullback s (frameMapFromSection (a turned)) ≃ₜ Boundary × SpinPair,
      boundaryProjection ∘ H = HostSpinPullback.projection s (frameMapFromSection (a turned)) := by
  simp_rw [frameMapFromSection_matchesCap_iff_coreBit T s _ _ (hNorth _)]
  rcases (by decide : ∀ m : ZMod 2, m = 0 ∨ m = 1) (T.framedCore.monodromyBit s) with h | h
  · rw [h]
    exact ⟨true, by decide, by decide⟩
  · rw [h]
    exact ⟨false, by decide, by decide⟩

end SmoothPoincare.Master3.Cap
