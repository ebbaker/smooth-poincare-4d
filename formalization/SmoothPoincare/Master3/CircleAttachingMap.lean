import SmoothPoincare.Master3.CapFrame
import SmoothPoincare.Master3.TubeAxisDerivative

/-!
# Smooth attaching maps of the circle tube

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex
assistance. Input checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix
`078c0232dd509cd5`, Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`. Independent serving telemetry is unavailable.

The reference map reflects the second direction of the complex normal plane.
The turned map follows this reflection by the axial twist. Both restrict from
the smooth product tube to the unit boundary and preserve its radial parameter.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Manifold
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.Cap

local notation "E₃" => EuclideanSpace ℝ (Fin 3)
local instance : Fact (Module.finrank ℝ E₃ = 2 + 1) := ⟨by simp⟩

/-- The first real coordinate is the axis. Coordinates one and two give the
real and imaginary parts of the oriented normal plane. -/
def normalCoordinates : E₃ ≃ₗ[ℝ] ℝ × ℂ where
  toFun x := (x 0, ⟨x 1, x 2⟩)
  invFun u := !₂[u.1, u.2.re, u.2.im]
  left_inv x := by ext i; fin_cases i <;> rfl
  right_inv := by rintro ⟨r, ⟨a, b⟩⟩; rfl
  map_add' := by intro x y; rfl
  map_smul' := by
    intro r x
    apply Prod.ext
    · rfl
    · exact Complex.ext (by simp) (by simp)

theorem normalCoordinates_sq_norm (x : E₃) :
    (normalCoordinates x).1 ^ 2 + ‖(normalCoordinates x).2‖ ^ 2 = ‖x‖ ^ 2 := by
  rw [EuclideanSpace.real_norm_sq_eq, Complex.sq_norm, Complex.normSq_apply]
  change x 0 ^ 2 + (x 1 * x 1 + x 2 * x 2) = _
  simp [Fin.sum_univ_succ, pow_two]

/-- The boundary as a product of the unit circle and the unit two-sphere. -/
abbrev boundaryModel := ModelWithCorners.prod (𝓡 1) (𝓡 2)

/-- The ambient round tube before its radius is restricted. -/
abbrev ambientTubeModel := ModelWithCorners.prod (𝓡 1) 𝓘(ℝ, E₃)

/-- Smooth conversion from round tube coordinates to the axial and complex
coordinates in `CircleTube.twist`. -/
def ambientTubeCoordinates : (Circle × E₃) ≃ₘ⟮ambientTubeModel, CircleTube.tubeModel⟯
    CircleTube.Model where
  toFun p := (p.1, normalCoordinates p.2)
  invFun p := (p.1, normalCoordinates.symm p.2)
  left_inv p := Prod.ext rfl (normalCoordinates.symm_apply_apply _)
  right_inv p := Prod.ext rfl (normalCoordinates.apply_symm_apply _)
  contMDiff_toFun := by
    have h : ContDiff ℝ ∞ normalCoordinates := normalCoordinates.toContinuousLinearEquiv.contDiff
    exact contMDiff_fst.prodMk ((h.fst.contMDiff.comp contMDiff_snd).prodMk
      (h.snd.contMDiff.comp contMDiff_snd))
  contMDiff_invFun := by
    have h : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, ℂ)) 𝓘(ℝ, E₃) ∞ normalCoordinates.symm := by
      rw [← modelWithCornersSelf_prod, chartedSpaceSelf_prod]
      exact normalCoordinates.symm.toContinuousLinearEquiv.contDiff.contMDiff
    exact contMDiff_fst.prodMk (h.comp contMDiff_snd)

private def productReference : CircleTube.Model ≃ₘ⟮CircleTube.tubeModel, CircleTube.tubeModel⟯
    CircleTube.Model :=
  (Diffeomorph.refl (𝓡 1) Circle ∞).prodCongr
    ((Diffeomorph.refl 𝓘(ℝ, ℝ) ℝ ∞).prodCongr Complex.conjCLE.toDiffeomorph)

private def productAttaching (turned : Bool) :
    CircleTube.Model ≃ₘ⟮CircleTube.tubeModel, CircleTube.tubeModel⟯ CircleTube.Model :=
  if turned then productReference.trans CircleTube.twist else productReference

/-- The attaching diffeomorphism extended radially on the ambient round tube.
The reference map has label `false`, and the full-turn map has label `true`. -/
def ambientAttachingDiffeomorph (turned : Bool) :
    (Circle × E₃) ≃ₘ⟮ambientTubeModel, ambientTubeModel⟯ (Circle × E₃) :=
  (ambientTubeCoordinates.trans (productAttaching turned)).trans ambientTubeCoordinates.symm

theorem ambientAttachingDiffeomorph_apply (turned : Bool) (p : Circle × E₃) :
    ambientTubeCoordinates (ambientAttachingDiffeomorph turned p) =
      (p.1, (normalCoordinates p.2).1,
        (if turned then (p.1 : ℂ) else 1) * star (normalCoordinates p.2).2) := by
  change ambientTubeCoordinates (ambientTubeCoordinates.symm
    (productAttaching turned (ambientTubeCoordinates p))) = _
  rw [ambientTubeCoordinates.apply_symm_apply]
  cases turned
  · simp only [Bool.false_eq_true, ite_false, one_mul]
    rfl
  · simp only [ite_true]
    rfl

/-- The ambient map preserves the round normal norm, hence the unit sphere
and the tubular collar at any fixed radius. -/
theorem ambientAttachingDiffeomorph_norm (turned : Bool) (p : Circle × E₃) :
    ‖(ambientAttachingDiffeomorph turned p).2‖ = ‖p.2‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [← normalCoordinates_sq_norm, ← normalCoordinates_sq_norm p.2]
  change (ambientTubeCoordinates (ambientAttachingDiffeomorph turned p)).2.1 ^ 2 +
    ‖(ambientTubeCoordinates (ambientAttachingDiffeomorph turned p)).2.2‖ ^ 2 = _
  rw [ambientAttachingDiffeomorph_apply]
  cases turned <;> simp

private def includeBoundary (p : Boundary) : Circle × E₃ := (p.1, p.2)

private theorem smooth_includeBoundary : ContMDiff boundaryModel ambientTubeModel ∞ includeBoundary :=
  contMDiff_fst.prodMk (contMDiff_coe_sphere.comp contMDiff_snd)

private def restrictBoundary (f : (Circle × E₃) → Circle × E₃)
    (hNorm : ∀ p, ‖(f p).2‖ = ‖p.2‖) (p : Boundary) : Boundary :=
  ((f (includeBoundary p)).1, ⟨(f (includeBoundary p)).2,
    mem_sphere_zero_iff_norm.mpr
      ((hNorm (includeBoundary p)).trans (mem_sphere_zero_iff_norm.mp p.2.property))⟩)

private theorem smooth_restrictBoundary {f : (Circle × E₃) → Circle × E₃}
    (hf : ContMDiff ambientTubeModel ambientTubeModel ∞ f)
    (hNorm : ∀ p, ‖(f p).2‖ = ‖p.2‖) :
    ContMDiff boundaryModel boundaryModel ∞ (restrictBoundary f hNorm) := by
  have h := hf.comp smooth_includeBoundary
  exact h.fst.prodMk (h.snd.codRestrict_sphere _)

private theorem includeBoundary_injective : Function.Injective includeBoundary := by
  intro x y h
  exact Prod.ext (congrArg (fun p : Circle × E₃ => p.1) h)
    (Subtype.ext (congrArg (fun p : Circle × E₃ => p.2) h))

/-- The actual smooth attaching map on `S¹ × S²`. Its inverse is the
restriction of the inverse ambient map. -/
def attachingDiffeomorph (turned : Bool) : Boundary ≃ₘ⟮boundaryModel, boundaryModel⟯ Boundary := by
  let f := ambientAttachingDiffeomorph turned
  have hNorm (p : Circle × E₃) : ‖(f p).2‖ = ‖p.2‖ :=
    ambientAttachingDiffeomorph_norm turned p
  have hInvNorm (p : Circle × E₃) : ‖(f.symm p).2‖ = ‖p.2‖ := by
    simpa only [f.apply_symm_apply] using (hNorm (f.symm p)).symm
  exact {
    toFun := restrictBoundary f hNorm
    invFun := restrictBoundary f.symm hInvNorm
    left_inv := fun p => includeBoundary_injective (f.symm_apply_apply (includeBoundary p))
    right_inv := fun p => includeBoundary_injective (f.apply_symm_apply (includeBoundary p))
    contMDiff_toFun := smooth_restrictBoundary f.contMDiff hNorm
    contMDiff_invFun := smooth_restrictBoundary f.symm.contMDiff hInvNorm }

/-- Reference attachment with the reflected complex component. -/
def referenceAttachingDiffeomorph : Boundary ≃ₘ⟮boundaryModel, boundaryModel⟯ Boundary :=
  attachingDiffeomorph false

/-- Attachment through the same reflection followed by the full turn. -/
def turnedAttachingDiffeomorph : Boundary ≃ₘ⟮boundaryModel, boundaryModel⟯ Boundary :=
  attachingDiffeomorph true

/-- The boundary homeomorphism underlying the chosen smooth attachment. -/
def attachingHomeomorph (turned : Bool) : Boundary ≃ₜ Boundary :=
  (attachingDiffeomorph turned).toHomeomorph

/-- The sphere restriction has the actual pointwise axial reflection and, for
label `true`, rotation by the displayed circle coordinate. -/
theorem attachingDiffeomorph_apply (turned : Bool) (p : Boundary) :
    ((attachingDiffeomorph turned p).1, normalCoordinates ((attachingDiffeomorph turned p).2 : E₃)) =
      (p.1, (normalCoordinates (p.2 : E₃)).1,
        (if turned then (p.1 : ℂ) else 1) * star (normalCoordinates (p.2 : E₃)).2) :=
  ambientAttachingDiffeomorph_apply turned (includeBoundary p)

/-- In radial collar coordinates the smooth ambient extension leaves the
collar parameter unchanged, including on either side of radius one. -/
theorem ambientAttachingDiffeomorph_collar (turned : Bool) (p : Boundary) (u : ℝ) :
    ambientAttachingDiffeomorph turned (p.1, (1 + u) • (p.2 : E₃)) =
      ((attachingDiffeomorph turned p).1, (1 + u) • ((attachingDiffeomorph turned p).2 : E₃)) := by
  apply ambientTubeCoordinates.injective
  change ambientTubeCoordinates (ambientAttachingDiffeomorph turned _) = ambientTubeCoordinates _
  rw [ambientAttachingDiffeomorph_apply]
  let q : ℂ := if turned then (p.1 : ℂ) else 1
  change (p.1, (normalCoordinates ((1 + u) • (p.2 : E₃))).1,
    q * star (normalCoordinates ((1 + u) • (p.2 : E₃))).2) =
      ((attachingDiffeomorph turned p).1, normalCoordinates ((1 + u) • _))
  have h := attachingDiffeomorph_apply turned p
  have hFirst : (attachingDiffeomorph turned p).1 = p.1 :=
    congrArg (fun a : CircleTube.Model => a.1) h
  have hSecond : normalCoordinates ((attachingDiffeomorph turned p).2 : E₃) =
      ((normalCoordinates (p.2 : E₃)).1, q * star (normalCoordinates (p.2 : E₃)).2) :=
    congrArg (fun a : CircleTube.Model => a.2) h
  rw [map_smul, map_smul, hFirst, hSecond]
  simp only [Prod.smul_mk, Prod.smul_fst, Prod.smul_snd, star_smul, star_trivial,
    Algebra.mul_smul_comm]

theorem normalCoordinates_north : normalCoordinates (north : E₃) = (1, 0) := by
  change ((sphereTwoNorthVector : E₃) 0,
    (⟨sphereTwoNorthVector 1, sphereTwoNorthVector 2⟩ : ℂ)) = (1, 0)
  apply Prod.ext
  · norm_num [sphereTwoNorthVector]
  · apply Complex.ext <;> norm_num [sphereTwoNorthVector]

/-- The radial collar over the north meridian lies on the axis used in the
angle derivative, with radius one at the seam. -/
theorem ambientTubeCoordinates_collar_north (z : Circle) (u : ℝ) :
    ambientTubeCoordinates (z, (1 + u) • (north : E₃)) = (z, 1 + u, 0) := by
  change (z, normalCoordinates ((1 + u) • (north : E₃))) = _
  rw [map_smul, normalCoordinates_north]
  simp

@[simp] theorem attachingDiffeomorph_north (turned : Bool) (z : Circle) :
    attachingDiffeomorph turned (z, north) = (z, north) := by
  have h := attachingDiffeomorph_apply turned (z, north)
  rw [normalCoordinates_north] at h
  apply Prod.ext
  · exact congrArg (fun a : CircleTube.Model => a.1) h
  · apply Subtype.ext
    apply normalCoordinates.injective
    rw [normalCoordinates_north]
    simpa using congrArg (fun a : CircleTube.Model => a.2) h

open CircleTube

private def reflectAngleLinear : AngleCoordinates →L[ℝ] AngleCoordinates :=
  (ContinuousLinearMap.id ℝ ℝ).prodMap
    ((ContinuousLinearMap.id ℝ ℝ).prodMap Complex.conjCLE.toContinuousLinearMap)

/-- The angle-coordinate expression of the reflected attachment. The turned
label follows the reflection by the already specified smooth tube twist. -/
def attachingInAngle (turned : Bool) : AngleCoordinates → AngleCoordinates :=
  if turned then inAngle ∘ reflectAngleLinear else reflectAngleLinear

/-- The real angle expression describes the actual round ambient attaching map. -/
theorem ambientAttachingDiffeomorph_inAngle (turned : Bool) (p : AngleCoordinates) :
    ambientTubeCoordinates (ambientAttachingDiffeomorph turned
      (ambientTubeCoordinates.symm (angleParam p))) = angleParam (attachingInAngle turned p) := by
  change ambientTubeCoordinates (ambientTubeCoordinates.symm (productAttaching turned
    (ambientTubeCoordinates (ambientTubeCoordinates.symm (angleParam p))))) = _
  rw [ambientTubeCoordinates.apply_symm_apply, ambientTubeCoordinates.apply_symm_apply]
  cases turned <;> rfl

/-- The ambient derivative in the real angle coordinates at every point of
the real normal axis. Radius one is the north meridian of the seam. -/
theorem fderiv_attachingInAngle_axis (turned : Bool) (t r : ℝ) (v : AngleCoordinates) :
    fderiv ℝ (attachingInAngle turned) (t, r, 0) v =
      (v.1, v.2.1, (if turned then (Circle.exp (2 * Real.pi * t) : ℂ) else 1) * star v.2.2) := by
  cases turned
  · change fderiv ℝ reflectAngleLinear (t, r, 0) v = _
    simp only [ContinuousLinearMap.fderiv, Bool.false_eq_true, ite_false, one_mul]
    rfl
  · have hTurn : Differentiable ℝ inAngle := by
      unfold inAngle
      simp only [Circle.coe_exp]
      fun_prop
    change fderiv ℝ (inAngle ∘ reflectAngleLinear) (t, r, 0) v = _
    rw [fderiv_comp _ (hTurn _) reflectAngleLinear.differentiableAt,
      ContinuousLinearMap.comp_apply, ContinuousLinearMap.fderiv]
    change fderiv ℝ inAngle (t, r, star (0 : ℂ)) (v.1, v.2.1, star v.2.2) = _
    rw [star_zero, fderiv_inAngle_axis]
    rfl

/-- The real matrix of the sphere-plane part of the attachment in the north
meridian coordinates ordered by complex real part and imaginary part. -/
def attachingPlaneMatrix (turned : Bool) (z : Circle) : Matrix (Fin 2) (Fin 2) ℝ :=
  let q : ℂ := if turned then z else 1
  !![q.re, q.im; q.im, -q.re]

theorem attachingPlaneMatrix_apply (turned : Bool) (z : Circle) (w : ℂ) :
    let q : ℂ := if turned then z else 1
    (attachingPlaneMatrix turned z).mulVec ![w.re, w.im] = ![(q * star w).re, (q * star w).im] := by
  cases turned <;> funext i <;> fin_cases i <;>
    simp [attachingPlaneMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      Complex.mul_re, Complex.mul_im]
  ring

/-- In the real angle coordinates the angle and radius directions are
fixed and the sphere-plane determinant is minus one for both labels. -/
theorem det_attachingPlaneMatrix (turned : Bool) (z : Circle) :
    (attachingPlaneMatrix turned z).det = -1 := by
  let q : ℂ := if turned then z else 1
  have hNorm : Complex.normSq q = 1 := by
    cases turned <;> simp [q]
  rw [Complex.normSq_apply] at hNorm
  change (!![q.re, q.im; q.im, -q.re] : Matrix (Fin 2) (Fin 2) ℝ).det = -1
  simp [Matrix.det_fin_two]
  linarith

end SmoothPoincare.Master3.Cap
