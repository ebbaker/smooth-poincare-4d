import SmoothPoincare.Master3.AttachingTransverseDerivative

/-!
# The pushed cap reference frame on the full attaching boundary

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
F3-E02, checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix
`078c0232dd509cd5`. Independent serving telemetry is unavailable.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Manifold Set
open scoped ContDiff Manifold Quaternion RealInnerProductSpace ContinuousMap

namespace SmoothPoincare.Master3.Cap

open CircleTube SpinFour

local notation "E₃" => EuclideanSpace ℝ (Fin 3)
local notation "E₄" => EuclideanSpace ℝ (Fin 4)
/-- Coordinates in the fixed ordered real quaternion basis. -/
abbrev quaternionFrameCoordinates := Quaternion.linearIsometryEquivTuple

/-- Disk and sphere velocities in the radial tube coordinates at the rim. -/
def polarCoefficients (b : Boundary) : ℍ →ₗ[ℝ] ℝ × E₃ :=
  let geom := (frameCoordinates b.2).symm.toLinearMap
  let disk := (LinearMap.fst ℝ ℂ _).comp geom
  let sphere := (Submodule.subtype _).comp ((LinearMap.snd ℝ ℂ _).comp geom)
  let diskInPolarAxes := (Algebra.lmul ℝ ℂ ((b.1⁻¹ : Circle) : ℂ)).comp disk
  let angle := (2 * Real.pi)⁻¹ • (Complex.imLm.comp diskInPolarAxes)
  let radial := (Complex.reLm.comp diskInPolarAxes).smulRight (b.2 : E₃)
  angle.prod (radial + sphere)

/-- Resolve the cap plane vector relative to the moving radius and tangent.
The real coefficient gives radial speed, and the imaginary coefficient gives
period-one angular speed. The sphere vector contributes the tangential part
of the three normal Cartesian coordinates. -/
theorem polarCoefficients_apply (b : Boundary) (q : ℍ) :
    let v := (frameCoordinates b.2).symm q
    let d := ((b.1⁻¹ : Circle) : ℂ) * v.1
    polarCoefficients b q = ((2 * Real.pi)⁻¹ * d.im, d.re • (b.2 : E₃) + (v.2 : E₃)) := rfl

/-- The polar input of the pushed frame differentiates back to the cap disk
vector and to the normal Cartesian vector from the radial sphere collar. -/
theorem polarCoefficients_reconstruct (t : ℝ) (y : SphereTwo) (q : ℍ) :
    let z := Circle.exp (2 * Real.pi * t)
    let v := (frameCoordinates y).symm q
    let d := ((z⁻¹ : Circle) : ℂ) * v.1
    fderiv ℝ diskCollarInAngle (t, 0) ((polarCoefficients (z, y) q).1, d.re) = v.1 ∧
      fderiv ℝ (fun a : ℝ × E₃ => (1 + a.1) • a.2) (0, (y : E₃)) (d.re, (v.2 : E₃)) =
        (polarCoefficients (z, y) q).2 := by
  let z := Circle.exp (2 * Real.pi * t)
  let v := (frameCoordinates y).symm q
  let d := ((z⁻¹ : Circle) : ℂ) * v.1
  constructor
  · rw [fderiv_diskCollarInAngle]
    change d.re • (meridianColumns z).1 + (2 * Real.pi * ((2 * Real.pi)⁻¹ * d.im)) •
      (meridianColumns z).2 = v.1
    have hs : 2 * Real.pi * ((2 * Real.pi)⁻¹ * d.im) = d.im := by
      have h : (2 * Real.pi : ℝ) ≠ 0 := by positivity
      rw [← mul_assoc, mul_inv_cancel₀ h, one_mul]
    rw [hs]
    calc
      _ = (z : ℂ) * ((d.re : ℂ) + (d.im : ℂ) * Complex.I) := by
        simp only [meridianColumns, Complex.real_smul]
        ring
      _ = _ := by
        rw [Complex.re_add_im]
        change (z : ℂ) * (((z⁻¹ : Circle) : ℂ) * v.1) = _
        rw [← mul_assoc, ← Circle.coe_mul, mul_inv_cancel, Circle.coe_one, one_mul]
  · exact fderiv_radialSphereCollar (y : E₃) (v.2 : E₃) d.re

private theorem polarCoefficients_injective (b : Boundary) : Function.Injective (polarCoefficients b) := by
  apply LinearMap.ker_eq_bot.mp
  rw [LinearMap.ker_eq_bot']
  intro q hq
  let v := (frameCoordinates b.2).symm q
  let d : ℂ := ((b.1⁻¹ : Circle) : ℂ) * v.1
  have hAngle : (2 * Real.pi)⁻¹ * d.im = 0 := congrArg Prod.fst hq
  have hNormal : d.re • (b.2 : E₃) + (v.2 : E₃) = 0 := congrArg Prod.snd hq
  have hPositive : 0 < (2 * Real.pi)⁻¹ := by positivity
  have hIm : d.im = 0 := (mul_eq_zero.mp hAngle).resolve_left (ne_of_gt hPositive)
  have hOrth : ⟪(b.2 : E₃), (v.2 : E₃)⟫ = 0 := Submodule.mem_orthogonal_singleton_iff_inner_right.mp v.2.2
  have hRe : d.re = 0 := by
    have h := congrArg (fun x : E₃ => ⟪(b.2 : E₃), x⟫) hNormal
    simpa [inner_add_right, real_inner_smul_right, hOrth, real_inner_self_eq_norm_sq,
      mem_sphere_zero_iff_norm.mp b.2.property] using h
  have hD : d = 0 := Complex.ext hRe hIm
  have hDisk : v.1 = 0 := (mul_eq_zero.mp hD).resolve_left (Circle.coe_ne_zero _)
  have hSphere : (v.2 : E₃) = 0 := by simpa [hRe] using hNormal
  apply (frameCoordinates b.2).symm.injective
  rw [map_zero]
  exact Prod.ext hDisk (Subtype.ext hSphere)

private def phaseFactor (turned : Bool) (z : Circle) : ℂ := if turned then z else 1

private def angleCrossTerm (turned : Bool) (b : Boundary) : ℂ :=
  if turned then (((2 * Real.pi : ℝ) : ℂ) * Complex.I) * phaseFactor turned b.1 *
    star (normalCoordinates (b.2 : E₃)).2 else 0

private def attachmentCoefficients (turned : Bool) (b : Boundary) :
    AngleCoordinates →ₗ[ℝ] AngleCoordinates :=
  let angle := LinearMap.fst ℝ ℝ (ℝ × ℂ)
  let normal := LinearMap.snd ℝ ℝ (ℝ × ℂ)
  let axis := (LinearMap.fst ℝ ℝ ℂ).comp normal
  let plane := (LinearMap.snd ℝ ℝ ℂ).comp normal
  let rotated := (Algebra.lmul ℝ ℂ (phaseFactor turned b.1)).comp
    (Complex.conjCLE.toLinearEquiv.toLinearMap.comp plane)
  angle.prod (axis.prod (rotated + angle.smulRight (angleCrossTerm turned b)))

private theorem attachmentCoefficients_apply (turned : Bool) (b : Boundary) (v : AngleCoordinates) :
    attachmentCoefficients turned b v = (v.1, v.2.1,
      phaseFactor turned b.1 * star v.2.2 + v.1 • angleCrossTerm turned b) := rfl

private theorem phaseFactor_ne_zero (turned : Bool) (z : Circle) : phaseFactor turned z ≠ 0 := by
  cases turned <;> simp [phaseFactor]

private theorem attachmentCoefficients_injective (turned : Bool) (b : Boundary) :
    Function.Injective (attachmentCoefficients turned b) := by
  apply LinearMap.ker_eq_bot.mp
  rw [LinearMap.ker_eq_bot']
  intro v h
  rw [attachmentCoefficients_apply] at h
  have hAngle : v.1 = 0 := congrArg Prod.fst h
  have hAxis : v.2.1 = 0 := congrArg (fun p : AngleCoordinates => p.2.1) h
  have hPlane : star v.2.2 = 0 := by
    have hp := congrArg (fun p : AngleCoordinates => p.2.2) h
    change phaseFactor turned b.1 * star v.2.2 + v.1 • angleCrossTerm turned b = 0 at hp
    rw [hAngle, zero_smul, add_zero] at hp
    exact (mul_eq_zero.mp hp).resolve_left (phaseFactor_ne_zero turned b.1)
  exact Prod.ext hAngle (Prod.ext hAxis (star_eq_zero.mp hPlane))

/-- Write the three normal coordinates as an axial scalar and a complex plane. -/
def roundToAxial : (ℝ × E₃) ≃ₗ[ℝ] AngleCoordinates :=
  (LinearEquiv.refl ℝ ℝ).prodCongr normalCoordinates

private def axialToCartesian : AngleCoordinates →ₗ[ℝ] E₄ where
  toFun v := !₂[v.1, v.2.1, v.2.2.re, v.2.2.im]
  map_add' := by intro x y; ext i; fin_cases i <;> rfl
  map_smul' := by intro r x; ext i; fin_cases i <;> simp

private theorem axialToCartesian_injective : Function.Injective axialToCartesian := by
  intro x y h
  exact Prod.ext (congrArg (fun v : E₄ => v 0) h)
    (Prod.ext (congrArg (fun v : E₄ => v 1) h)
      (Complex.ext (congrArg (fun v : E₄ => v 2) h) (congrArg (fun v : E₄ => v 3) h)))

private def coefficientMap (turned : Bool) (b : Boundary) : E₄ →L[ℝ] E₄ :=
  ((axialToCartesian.comp (attachmentCoefficients turned b)).comp
    (roundToAxial.toLinearMap.comp ((polarCoefficients b).comp quaternionFrameCoordinates.symm.toLinearEquiv.toLinearMap))).toContinuousLinearMap

private theorem coefficientMap_injective (turned : Bool) (b : Boundary) :
    Function.Injective (coefficientMap turned b) :=
  axialToCartesian_injective.comp ((attachmentCoefficients_injective turned b).comp
    (roundToAxial.injective.comp ((polarCoefficients_injective b).comp quaternionFrameCoordinates.symm.injective)))

private theorem continuous_polarCoefficients (q : ℍ) : Continuous (fun b : Boundary => polarCoefficients b q) := by
  let v := fun b : Boundary => frameTrivialization.symm (b.2, q)
  have hV : Continuous v := frameTrivialization.symm.continuous.comp (continuous_snd.prodMk continuous_const)
  let d := fun b : Boundary => ((b.1⁻¹ : Circle) : ℂ) * (v b).1.2.1
  have hD : Continuous d := by
    unfold d
    simp only [Circle.coe_inv_eq_conj]
    have hCoe : Continuous ((↑) : Circle → ℂ) := continuous_subtype_val
    exact ((hCoe.comp continuous_fst).star).mul
      (continuous_fst.comp (continuous_snd.comp (continuous_subtype_val.comp hV)))
  have hW : Continuous (fun b : Boundary => (v b).1.2.2) :=
    continuous_snd.comp (continuous_snd.comp (continuous_subtype_val.comp hV))
  change Continuous (fun b : Boundary => ((2 * Real.pi)⁻¹ * (d b).im,
    (d b).re • (b.2 : E₃) + (v b).1.2.2))
  exact (continuous_const.mul (Complex.continuous_im.comp hD)).prodMk
    (((Complex.continuous_re.comp hD).smul (continuous_subtype_val.comp continuous_snd)).add hW)

private theorem continuous_attachmentCoefficients (turned : Bool) :
    Continuous (fun p : Boundary × AngleCoordinates => attachmentCoefficients turned p.1 p.2) := by
  have hPhase : Continuous (fun p : Boundary × AngleCoordinates => phaseFactor turned p.1.1) := by
    cases turned
    · exact continuous_const
    · exact continuous_subtype_val.comp (continuous_fst.comp continuous_fst)
  have hNorm : Continuous (fun p : Boundary × AngleCoordinates => normalCoordinates (p.1.2 : E₃)) :=
    normalCoordinates.toContinuousLinearEquiv.continuous.comp
      (continuous_subtype_val.comp (continuous_snd.comp continuous_fst))
  have hCross : Continuous (fun p : Boundary × AngleCoordinates => angleCrossTerm turned p.1) := by
    cases turned
    · exact continuous_const
    · exact (continuous_const.mul hPhase).mul ((continuous_snd.comp hNorm).star)
  simp only [attachmentCoefficients_apply]
  exact (continuous_fst.comp continuous_snd).prodMk
    ((continuous_fst.comp (continuous_snd.comp continuous_snd)).prodMk
      ((hPhase.mul ((continuous_snd.comp (continuous_snd.comp continuous_snd)).star)).add
        ((continuous_fst.comp continuous_snd).smul hCross)))

set_option maxHeartbeats 600000 in
private theorem continuous_coefficientMap (turned : Bool) : Continuous (coefficientMap turned) := by
  apply continuous_clm_apply.mpr
  intro x
  let v := fun b => roundToAxial (polarCoefficients b (quaternionFrameCoordinates.symm x))
  have hv : Continuous v := roundToAxial.toContinuousLinearEquiv.continuous.comp
    (continuous_polarCoefficients (quaternionFrameCoordinates.symm x))
  let k : Boundary → Boundary × AngleCoordinates := fun b => (b, v b)
  have hk : Continuous k := continuous_id.prodMk hv
  let g : Boundary × AngleCoordinates → AngleCoordinates := fun p => attachmentCoefficients turned p.1 p.2
  have hg : Continuous g := continuous_attachmentCoefficients turned
  have h : Continuous (g ∘ k) := hg.comp hk
  change Continuous (axialToCartesian ∘ g ∘ k)
  exact axialToCartesian.toContinuousLinearMap.continuous.comp h

private theorem roundToAxial_polar_north (z : Circle) (q : ℍ) :
    let d := ((z⁻¹ : Circle) : ℂ) * (⟨q.imJ, q.imK⟩ : ℂ)
    roundToAxial (polarCoefficients (z, north) q) =
      ((2 * Real.pi)⁻¹ * d.im, d.re, (⟨q.re, q.imI⟩ : ℂ)) := by
  let u : E₃ := !₂[q.imJ, q.re, q.imI]
  let j := ⟪(north : E₃), u⟫
  let d : ℂ := ((z⁻¹ : Circle) : ℂ) * ⟨j, q.imK⟩
  change ((2 * Real.pi)⁻¹ * d.im, normalCoordinates (d.re • (north : E₃) + (u - j • (north : E₃)))) = _
  have hj : j = q.imJ := by
    simp [j, north, sphereTwoNorthVector, EuclideanSpace.inner_single_left, u]
  have hu : normalCoordinates u = (q.imJ, (⟨q.re, q.imI⟩ : ℂ)) := rfl
  rw [map_add, map_sub, map_smul, map_smul, normalCoordinates_north, hu]
  simp [d, hj]

private theorem attachmentCoefficients_north (turned : Bool) (z : Circle) (v : AngleCoordinates) :
    attachmentCoefficients turned (z, north) v = (v.1, v.2.1, phaseFactor turned z * star v.2.2) := by
  rw [attachmentCoefficients_apply]
  simp [angleCrossTerm, normalCoordinates_north]

private theorem coefficientMap_north (turned : Bool) (z : Circle) (q : ℍ) :
    let d := ((z⁻¹ : Circle) : ℂ) * (⟨q.imJ, q.imK⟩ : ℂ)
    let w := phaseFactor turned z * star (⟨q.re, q.imI⟩ : ℂ)
    coefficientMap turned (z, north) (quaternionFrameCoordinates q) = !₂[(2 * Real.pi)⁻¹ * d.im, d.re, w.re, w.im] := by
  change axialToCartesian (attachmentCoefficients turned (z, north)
    (roundToAxial (polarCoefficients (z, north) (quaternionFrameCoordinates.symm (quaternionFrameCoordinates q))))) = _
  rw [LinearIsometryEquiv.symm_apply_apply, roundToAxial_polar_north, attachmentCoefficients_north]
  rfl

private theorem coefficientMap_north_base (turned : Bool) :
    coefficientMap turned (1, north) = northCapChange.1 := by
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  have he (q : ℍ) : quaternionFrameCoordinates q = !₂[q.re, q.imI, q.imJ, q.imK] := rfl
  have h0 : quaternionFrameCoordinates (1 : ℍ) = e 0 := by
    rw [he]
    ext i
    fin_cases i <;> norm_num [e, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  have h1 : quaternionFrameCoordinates axisI = e 1 := by
    rw [he]
    ext i
    fin_cases i <;> norm_num [e, axisI, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  have h2 : quaternionFrameCoordinates axisJ = e 2 := by
    rw [he]
    ext i
    fin_cases i <;> norm_num [e, axisJ, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  have h3 : quaternionFrameCoordinates axisK = e 3 := by
    rw [he]
    ext i
    fin_cases i <;> norm_num [e, axisK, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  obtain ⟨k0, k1, k2, k3⟩ := northCapChange_on_basis
  apply ContinuousLinearMap.coe_injective
  show (coefficientMap turned (1, north)).toLinearMap = northCapChange.1.toLinearMap
  apply e.toBasis.ext
  intro i
  fin_cases i
  · change coefficientMap turned (1, north) (e 0) = northCapChange.1 (e 0)
    rw [k0, ← h0, coefficientMap_north]
    cases turned <;> ext j <;> fin_cases j <;>
      norm_num [phaseFactor, e, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  · change coefficientMap turned (1, north) (e 1) = northCapChange.1 (e 1)
    rw [k1, ← h1, coefficientMap_north]
    cases turned <;> ext j <;> fin_cases j <;>
      norm_num [phaseFactor, e, axisI, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  · change coefficientMap turned (1, north) (e 2) = northCapChange.1 (e 2)
    rw [k2, ← h2, coefficientMap_north]
    cases turned <;> ext j <;> fin_cases j <;>
      norm_num [phaseFactor, e, axisJ, EuclideanSpace.basisFun_apply, PiLp.single_apply]
  · change coefficientMap turned (1, north) (e 3) = northCapChange.1 (e 3)
    rw [k3, ← h3, coefficientMap_north]
    cases turned <;> ext j <;> fin_cases j <;>
      norm_num [phaseFactor, e, axisK, EuclideanSpace.basisFun_apply, PiLp.single_apply]

private theorem coefficientMap_det_pos (turned : Bool) (b : Boundary) : 0 < (coefficientMap turned b).det := by
  let detAt := fun p => (coefficientMap turned p).det
  have hBase : 0 < detAt (1, north) := by
    change 0 < (coefficientMap turned (1, north)).det
    rw [coefficientMap_north_base]
    exact northCapChange.2
  have hContinuous : Continuous detAt :=
    ContinuousLinearMap.continuous_det.comp (continuous_coefficientMap turned)
  have hNonzero (p : Boundary) : detAt p ≠ 0 := by
    intro hz
    exact (LinearMap.det_eq_zero_iff_ker_ne_bot.mp hz)
      (LinearMap.ker_eq_bot.mpr (coefficientMap_injective turned p))
  by_contra! hn
  obtain ⟨p, hp⟩ := intermediate_value_univ b (1, north) hContinuous
    (show (0 : ℝ) ∈ Icc (detAt b) (detAt (1, north)) from ⟨hn, hBase.le⟩)
  exact hNonzero p hp

private def positiveCoefficientMap (turned : Bool) : C(Boundary, PositiveFrameMap) :=
  ⟨fun p => ⟨coefficientMap turned p, coefficientMap_det_pos turned p⟩,
    (continuous_coefficientMap turned).subtype_mk _⟩

private def attachedPoint (turned : Bool) : C(Boundary, CircleExterior.Model) :=
  ⟨fun b => let c := attachingDiffeomorph turned b; (c.1, (c.2 : E₃)),
    (continuous_fst.comp (attachingDiffeomorph turned).continuous).prodMk
      (continuous_subtype_val.comp (continuous_snd.comp (attachingDiffeomorph turned).continuous))⟩

/-- The cap's global quaternion reference frame carried to the actual chart
along the selected seam. The coefficient map is positive and invertible at
every boundary point. -/
def capReferenceFrameSection {A : SpinCase} (T : CircleExterior.Chart A) (turned : Bool) :
    C(Boundary, PositiveFrame A.host) :=
  ⟨fun b => changeFrame (T.frame (attachedPoint turned b)) (positiveCoefficientMap turned b),
    continuous_changeFrame.comp ((T.frame.continuous.comp (attachedPoint turned).continuous).prodMk
      (positiveCoefficientMap turned).continuous)⟩

theorem capReferenceFrameSection_point {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (b : Boundary) : (capReferenceFrameSection T turned b).point =
      T.param ((attachingDiffeomorph turned b).1, ((attachingDiffeomorph turned b).2 : E₃)) :=
  (changeFrame_point _ _).trans (T.frame_point _)

private theorem frameReference_axialToCartesian {V : ConnectedClosedOrientedManifold.{0} 4}
    (a : PositiveFrame V) (v : AngleCoordinates) : frameReference a (axialToCartesian v) = inFrame a v := by
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  have hx : axialToCartesian v = ∑ i, (axialToCartesian v) i • e i := by
    simpa only [e, EuclideanSpace.basisFun_repr] using (e.sum_repr (axialToCartesian v)).symm
  have hSum : frameReference a (∑ i, (axialToCartesian v) i • e i) =
      ∑ i, (axialToCartesian v) i • a.basis i := by
    change (frameReference a).toLinearMap (∑ i, (axialToCartesian v) i • e i) = _
    rw [map_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [map_smul]
    exact congrArg (fun x : E₄ => (axialToCartesian v) i • x) (frameReference_basis a i)
  refine (congrArg (frameReference a) hx).trans (hSum.trans ?_)
  rw [Fin.sum_univ_four]
  rfl

private theorem ambientTubeCoordinates_inAngle (u : AngleCoordinates) :
    ambientTubeCoordinates (CircleExterior.angle (CircleExterior.Chart.axialToRound u)) = angleParam u := by
  change (Circle.exp (2 * Real.pi * u.1), normalCoordinates (normalCoordinates.symm u.2)) = _
  rw [normalCoordinates.apply_symm_apply]
  rfl

private theorem attachedPoint_inAngle (turned : Bool) (t : ℝ) (y : SphereTwo) :
    let z := Circle.exp (2 * Real.pi * t)
    let x : AngleCoordinates := (t, normalCoordinates (y : E₃))
    attachedPoint turned (z, y) =
      CircleExterior.angle (CircleExterior.Chart.axialToRound (attachingInAngle turned x)) := by
  let x : AngleCoordinates := (t, normalCoordinates (y : E₃))
  have hStart : ambientTubeCoordinates.symm (angleParam x) = (Circle.exp (2 * Real.pi * t), (y : E₃)) := by
    change (Circle.exp (2 * Real.pi * t), normalCoordinates.symm (normalCoordinates (y : E₃))) = _
    rw [normalCoordinates.symm_apply_apply]
  apply ambientTubeCoordinates.injective
  exact (congrArg (fun b : CircleExterior.Model => ambientTubeCoordinates
    (ambientAttachingDiffeomorph turned b)) hStart.symm).trans
    ((ambientAttachingDiffeomorph_inAngle turned x).trans
      (ambientTubeCoordinates_inAngle (attachingInAngle turned x)).symm)

/-- The pushed quaternion frame evaluates the actual host manifold
derivative on the cap's disk and sphere tangent vectors after the polar
coordinate change. The formula applies at every sphere point. -/
theorem capReferenceFrameSection_mfderiv {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (t : ℝ) (y : SphereTwo) (q : ℍ) :
    let z := Circle.exp (2 * Real.pi * t)
    let x : AngleCoordinates := (t, normalCoordinates (y : E₃))
    mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) x
        (roundToAxial (polarCoefficients (z, y) q)) =
      frameReference (capReferenceFrameSection T turned (z, y)) (quaternionFrameCoordinates q) := by
  let z := Circle.exp (2 * Real.pi * t)
  let b : Boundary := (z, y)
  let x : AngleCoordinates := (t, normalCoordinates (y : E₃))
  let v := roundToAxial (polarCoefficients b q)
  let native := T.frame (attachedPoint turned b)
  have hPoint : attachedPoint turned b =
      CircleExterior.angle (CircleExterior.Chart.axialToRound (attachingInAngle turned x)) :=
    attachedPoint_inAngle turned t y
  have hDeriv : mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) x v =
      inFrame native (attachmentCoefficients turned b v) := by
    refine (T.mfderiv_axialAttachingParam_general turned x v).trans ?_
    exact congrArg (fun p : CircleExterior.Model => (show E₄ from
      inFrame (T.frame p) (attachmentCoefficients turned b v))) hPoint.symm
  refine hDeriv.trans ?_
  change inFrame native (attachmentCoefficients turned b v) =
    frameReference (changeFrame native (positiveCoefficientMap turned b)) (quaternionFrameCoordinates q)
  rw [frameReference_changeFrame]
  change _ = frameReference native (axialToCartesian (attachmentCoefficients turned b
    (roundToAxial (polarCoefficients b (quaternionFrameCoordinates.symm (quaternionFrameCoordinates q))))))
  rw [LinearIsometryEquiv.symm_apply_apply]
  exact (frameReference_axialToCartesian native _).symm

private theorem polarCoefficients_north_disk (z : Circle) (d : ℂ) :
    let u := ((z⁻¹ : Circle) : ℂ) * d
    roundToAxial (polarCoefficients (z, north) (frameCoordinates north (d, 0))) =
      ((2 * Real.pi)⁻¹ * u.im, u.re, 0) := by
  rw [polarCoefficients_apply]
  dsimp only
  rw [(frameCoordinates north).symm_apply_apply]
  change (_, normalCoordinates (_ • (north : E₃) + (0 : E₃))) = _
  rw [add_zero, map_smul, normalCoordinates_north]
  simp

private theorem inv_mul_meridianColumns (z : Circle) :
    ((z⁻¹ : Circle) : ℂ) * (meridianColumns z).1 = 1 ∧
      ((z⁻¹ : Circle) : ℂ) * (meridianColumns z).2 = Complex.I := by
  have h : ((z⁻¹ : Circle) : ℂ) * (z : ℂ) = 1 := by
    rw [← Circle.coe_mul, inv_mul_cancel, Circle.coe_one]
  refine ⟨h, ?_⟩
  change ((z⁻¹ : Circle) : ℂ) * (Complex.I * (z : ℂ)) = Complex.I
  calc
    _ = Complex.I * (((z⁻¹ : Circle) : ℂ) * (z : ℂ)) := by ring
    _ = Complex.I := by rw [h, mul_one]

private theorem polarCoefficients_north_meridian (t : unitInterval) :
    let z := normalTurnCirclePath t
    let g := (framedMeridian north t).2
    let e := EuclideanSpace.basisFun (Fin 4) ℝ
    let v := fun i : Fin 4 => roundToAxial (polarCoefficients (z, north) (g.1 (quaternionFrameCoordinates.symm (e i))))
    v 0 = (0, 0, 1) ∧ v 1 = (0, 0, Complex.I) ∧ v 2 = (0, 1, 0) ∧
      v 3 = ((2 * Real.pi)⁻¹, 0, 0) := by
  let z := normalTurnCirclePath t
  let g := (framedMeridian north t).2
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  have h0 : quaternionFrameCoordinates.symm (e 0) = 1 := by
    ext <;> norm_num [e, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply,
      PiLp.single_apply]
  have h1 : quaternionFrameCoordinates.symm (e 1) = axisI := by
    ext <;> norm_num [e, axisI, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply,
      PiLp.single_apply]
  have h2 : quaternionFrameCoordinates.symm (e 2) = axisJ := by
    ext <;> norm_num [e, axisJ, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply,
      PiLp.single_apply]
  have h3 : quaternionFrameCoordinates.symm (e 3) = axisK := by
    ext <;> norm_num [e, axisK, Quaternion.linearIsometryEquivTuple_symm_apply, EuclideanSpace.basisFun_apply,
      PiLp.single_apply]
  have hUnit : g.1 (1 : ℍ) = 1 := (fullTurnLift_action t).1
  have hAxis : g.1 axisI = axisI := (fullTurnLift_action t).2.1
  obtain ⟨hRadius, hTangent⟩ := framedMeridian_north_columns t
  obtain ⟨hzRad, hzTan⟩ := inv_mul_meridianColumns z
  refine ⟨?_, ?_, ?_, ?_⟩
  · change roundToAxial (polarCoefficients (z, north) (g.1 (quaternionFrameCoordinates.symm (e 0)))) = _
    rw [h0, hUnit, roundToAxial_polar_north]
    simp
    rfl
  · change roundToAxial (polarCoefficients (z, north) (g.1 (quaternionFrameCoordinates.symm (e 1)))) = _
    rw [h1, hAxis, roundToAxial_polar_north]
    simp [axisI]
    rfl
  · change roundToAxial (polarCoefficients (z, north) (g.1 (quaternionFrameCoordinates.symm (e 2)))) = _
    rw [h2]
    exact (congrArg (fun q : ℍ => roundToAxial (polarCoefficients (z, north) q)) hRadius).trans (by
      rw [polarCoefficients_north_disk, hzRad]; simp)
  · change roundToAxial (polarCoefficients (z, north) (g.1 (quaternionFrameCoordinates.symm (e 3)))) = _
    rw [h3]
    exact (congrArg (fun q : ℍ => roundToAxial (polarCoefficients (z, north) q)) hTangent).trans (by
      rw [polarCoefficients_north_disk, hzTan]; simp)

/-- The actual seam map on the cap's full boundary frame space. -/
def attachingFrameMap {A : SpinCase} (T : CircleExterior.Chart A) (turned : Bool) :
    C(Boundary × SpinRotation, PositiveFrame A.host) :=
  frameMapFromSection (capReferenceFrameSection T turned)

/-- The actual seam carries the vertical cap turn to the ordered host-frame turn. -/
theorem attachingFrameMap_vertical {A : SpinCase} (T : CircleExterior.Chart A) (turned : Bool)
    (p : SphereTwo) :
    (((Path.refl ((1 : Circle), p)).prod fullTurn).map (attachingFrameMap T turned).continuous) =
      normalFrameTurn (attachingFrameMap T turned ((1, p), rotationProjection 1)) :=
  frameMapFromSection_vertical (capReferenceFrameSection T turned) p

/-- The actual pushed cap frame along the north meridian agrees pointwise
with the corresponding outward rim of the adapted radial family. -/
theorem attachingFrameMap_northMeridian {A : SpinCase} (T : CircleExterior.Chart A)
    (turned : Bool) (t : unitInterval) :
    attachingFrameMap T turned (framedMeridian north t) =
      northCapAdaptedRadialFrames T turned (normalTurnCirclePath t, 1) := by
  let z := normalTurnCirclePath t
  let g := (framedMeridian north t).2
  let a := capReferenceFrameSection T turned
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  change frameMapFromSection a (framedMeridian north t) = _
  apply frameMapFromSection_meridian_eq_of_columns
  · change (frameMapFromSection a ((z, north), g)).point = T.param (z, (north : E₃))
    rw [frameMapFromSection_point, capReferenceFrameSection_point, attachingDiffeomorph_north]
  · let D := mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) ((t : ℝ), 1, 0)
    let b := frameMapFromSection a ((z, north), g)
    have h (i : Fin 4) : D (roundToAxial (polarCoefficients (z, north) (g.1 (quaternionFrameCoordinates.symm (e i))))) = b.basis i := by
      have h := capReferenceFrameSection_mfderiv T turned (t : ℝ) north (g.1 (quaternionFrameCoordinates.symm (e i)))
      refine h.trans ?_
      change _ = (frameMapFromSection a ((z, north), g)).basis i
      rw [frameMapFromSection_basis, inCoordinates_apply]
      rfl
    obtain ⟨h0, h1, h2, h3⟩ := polarCoefficients_north_meridian t
    change D (0, 0, 1) = b.basis 0 ∧ D (0, 0, Complex.I) = b.basis 1 ∧
      D (0, 1, 0) = b.basis 2 ∧ D ((2 * Real.pi)⁻¹, 0, 0) = b.basis 3
    exact ⟨(congrArg D h0).symm.trans (h 0), (congrArg D h1).symm.trans (h 1),
      (congrArg D h2).symm.trans (h 2), (congrArg D h3).symm.trans (h 3)⟩

/-- The spin cover pulled back along the actual seam frame map matches the
cap restriction exactly for the framing with marked core bit plus label one. -/
theorem attachingSpin_matchesCap_iff {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) (turned : Bool) :
    (∃ H : HostSpinPullback s (attachingFrameMap T turned) ≃ₜ Boundary × SpinPair,
      boundaryProjection ∘ H = HostSpinPullback.projection s (attachingFrameMap T turned)) ↔
      T.framedCore.monodromyBit s + (if turned then 1 else 0) = 1 :=
  frameMapFromSection_matchesCap_iff_coreBit T s turned (capReferenceFrameSection T turned)
    (attachingFrameMap_northMeridian T turned)

/-- Exactly one of the two actual smooth attachments has a cap-compatible
host spin pullback. -/
theorem existsUnique_matchingAttachingLabel {A : SpinCase} (T : CircleExterior.Chart A)
    (s : SpinLift A.host) :
    ∃! turned : Bool, ∃ H : HostSpinPullback s (attachingFrameMap T turned) ≃ₜ Boundary × SpinPair,
      boundaryProjection ∘ H = HostSpinPullback.projection s (attachingFrameMap T turned) :=
  existsUnique_matchingNorthLabel T s (capReferenceFrameSection T) (attachingFrameMap_northMeridian T)

end SmoothPoincare.Master3.Cap
