import SmoothPoincare.Master3.AttachingSpinFrames

/-!
# The transverse derivative of a reflected circle attachment

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
Input checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix `078c0232dd509cd5`,
Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry
`788efe978944`. Independent serving telemetry is unavailable.

The calculation uses the smooth model in period-one angle coordinates.
The angular derivative includes the complex normal displacement away from
the fixed real axis. The radial collar is differentiated in its ambient
Cartesian space so that the formula applies to sphere tangent vectors.
-/

set_option autoImplicit false

noncomputable section

namespace SmoothPoincare.Master3.Cap

open CircleTube

/-- The angle-coordinate expression as a function on the whole model tube. -/
theorem attachingInAngle_apply (turned : Bool) (x : AngleCoordinates) :
    attachingInAngle turned x =
      (x.1, x.2.1, (if turned then (Circle.exp (2 * Real.pi * x.1) : ℂ) else 1) * star x.2.2) := by
  cases turned
  · simp only [Bool.false_eq_true, ite_false, one_mul]
    rfl
  · rfl

private theorem attachingPhase_hasDerivAt (turned : Bool) (t : ℝ) :
    HasDerivAt (fun u => if turned then (Circle.exp (2 * Real.pi * u) : ℂ) else 1)
      (if turned then ((2 * Real.pi : ℝ) : ℂ) * Complex.I * (Circle.exp (2 * Real.pi * t) : ℂ) else 0) t := by
  cases turned
  · simpa only [Bool.false_eq_true, ite_false] using (hasDerivAt_const t (1 : ℂ))
  · have h := ((((hasDerivAt_id t).const_mul (2 * Real.pi)).ofReal_comp).mul_const Complex.I).cexp
    simpa [Circle.coe_exp, mul_comm] using h

/-- The reference and turned attachments are differentiable in all four
real angle coordinates. -/
theorem attachingInAngle_differentiable (turned : Bool) :
    Differentiable ℝ (attachingInAngle turned) := by
  simp only [funext (attachingInAngle_apply turned)]
  have hPhase : Differentiable ℝ (fun t => if turned then (Circle.exp (2 * Real.pi * t) : ℂ) else 1) :=
    fun t => (attachingPhase_hasDerivAt turned t).differentiableAt
  have hConj : Differentiable ℝ (star : ℂ → ℂ) := Complex.conjCLE.differentiable
  exact differentiable_fst.prodMk (differentiable_snd.fst.prodMk
    ((hPhase.comp differentiable_fst).mul (hConj.comp differentiable_snd.snd)))

/-- Both attachments fix the angle and real axis coordinates. The turned
complex output has the additional derivative with respect to the angle. -/
theorem fderiv_attachingInAngle (turned : Bool) (x v : AngleCoordinates) :
    let phase : ℂ := if turned then (Circle.exp (2 * Real.pi * x.1) : ℂ) else 1
    let angularTerm : ℂ := if turned then ((2 * Real.pi : ℝ) : ℂ) * Complex.I * phase * star x.2.2 else 0
    fderiv ℝ (attachingInAngle turned) x v =
      (v.1, v.2.1, phase * star v.2.2 + v.1 • angularTerm) := by
  let phase : ℝ → ℂ := fun t => if turned then (Circle.exp (2 * Real.pi * t) : ℂ) else 1
  have hFst := hasFDerivAt_fst (𝕜 := ℝ) (p := x)
  have hSnd := hasFDerivAt_snd (𝕜 := ℝ) (p := x)
  have hAngle := (attachingPhase_hasDerivAt turned x.1).hasFDerivAt.comp x hFst
  have hConj := Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp x hSnd.snd
  have h := hFst.prodMk (hSnd.fst.prodMk (hAngle.mul hConj))
  have hFun : attachingInAngle turned = fun p => (p.1, p.2.1, phase p.1 * star p.2.2) :=
    funext (attachingInAngle_apply turned)
  rw [hFun]
  refine (DFunLike.congr_fun h.fderiv v).trans ?_
  cases turned <;> simp [smul_eq_mul]
  ring

/-- In Cartesian normal coordinates the first collar derivative adds the
radial component to the given transverse tangent component. -/
theorem fderiv_radialSphereCollar (y w : EuclideanSpace ℝ (Fin 3)) (α : ℝ) :
    fderiv ℝ (fun p : ℝ × EuclideanSpace ℝ (Fin 3) => (1 + p.1) • p.2)
      (0, y) (α, w) = α • y + w := by
  have hRadial := (hasFDerivAt_const (1 : ℝ) ((0 : ℝ), y)).add
    (hasFDerivAt_fst (𝕜 := ℝ) (p := ((0 : ℝ), y)))
  have hTransverse := hasFDerivAt_snd (𝕜 := ℝ) (p := ((0 : ℝ), y))
  have h := DFunLike.congr_fun (hRadial.smul hTransverse).fderiv (α, w)
  refine h.trans ?_
  change (1 + (0 : ℝ)) • w + (0 + α) • y = α • y + w
  simp [add_comm]

end SmoothPoincare.Master3.Cap

namespace SmoothPoincare.Master3.CircleExterior.Chart

open CircleTube Manifold
open scoped Manifold

variable {A : SpinCase} (T : Chart A)

/-- The manifold derivative of the attachment in the chart is the derivative
of the coordinate attachment evaluated in the host frame at its image. -/
theorem mfderiv_axialAttachingParam_chain (turned : Bool) (x v : AngleCoordinates) :
    mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) x v =
      inFrame (T.frame (angle (axialToRound (Cap.attachingInAngle turned x))))
        (fderiv ℝ (Cap.attachingInAngle turned) x v) := by
  let x' := Cap.attachingInAngle turned x
  have hChart : MDifferentiableAt 𝓘(ℝ, AngleCoordinates) (𝓡 4)
      (T.param ∘ angle ∘ axialToRound) x' :=
    ((T.smooth.comp smooth_angle).comp axialToRound.contDiff.contMDiff).mdifferentiableAt (by simp)
  have hAttach : MDifferentiableAt 𝓘(ℝ, AngleCoordinates) 𝓘(ℝ, AngleCoordinates)
      (Cap.attachingInAngle turned) x :=
    (Cap.attachingInAngle_differentiable turned x).mdifferentiableAt
  rw [T.axialAttachingParam_eq turned]
  refine Eq.trans (mfderiv_comp_apply x hChart hAttach v) ?_
  refine Eq.trans ((T.axialAngleFrame x').derivative _) ?_
  exact congrArg (inFrame (T.frame (angle (axialToRound x')))) (DFunLike.congr_fun mfderiv_eq_fderiv v)

/-- The actual host derivative throughout the tube, including the transverse
term from the angle-dependent normal rotation. -/
theorem mfderiv_axialAttachingParam_general (turned : Bool) (x v : AngleCoordinates) :
    let phase : ℂ := if turned then (Circle.exp (2 * Real.pi * x.1) : ℂ) else 1
    let angularTerm : ℂ := if turned then ((2 * Real.pi : ℝ) : ℂ) * Complex.I * phase * star x.2.2 else 0
    mfderiv 𝓘(ℝ, AngleCoordinates) (𝓡 4) (T.axialAttachingParam turned) x v =
      inFrame (T.frame (angle (axialToRound (Cap.attachingInAngle turned x))))
        (v.1, v.2.1, phase * star v.2.2 + v.1 • angularTerm) :=
  (T.mfderiv_axialAttachingParam_chain turned x v).trans
    (congrArg (inFrame (T.frame (angle (axialToRound (Cap.attachingInAngle turned x)))))
      (Cap.fderiv_attachingInAngle turned x v))

end SmoothPoincare.Master3.CircleExterior.Chart
