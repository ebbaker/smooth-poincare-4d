import SmoothPoincare.Master3.CircleTubeTurn

/-!
# The normal twist along the axis of a parametrized tube

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. Input checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix
`078c0232dd509cd5`, Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`. Independent serving telemetry is unavailable.

The fixed axis is sampled in period-one angle coordinates. A supplied host
parametrization and its actual positive derivative frame determine the
twisted frame along this axis, including the core at radius zero.
-/

set_option autoImplicit false

noncomputable section

open Manifold DifferentialGeometry.Topology
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.CircleTube

/-- Real angle, real normal axis and oriented complex normal plane. -/
abbrev AngleCoordinates := ℝ × (ℝ × ℂ)

local notation "Iₐ" => 𝓘(ℝ, AngleCoordinates)

/-- The period-one angle parametrization of the smooth product tube. -/
def angleParam (p : AngleCoordinates) : Model := (Circle.exp (2 * Real.pi * p.1), p.2)

theorem contMDiff_angleParam : ContMDiff Iₐ tubeModel ∞ angleParam := by
  have hAngle : ContDiff ℝ ∞ (fun p : AngleCoordinates => 2 * Real.pi * p.1) := by fun_prop
  have hAxis : ContDiff ℝ ∞ (fun p : AngleCoordinates => p.2.1) := by fun_prop
  have hPlane : ContDiff ℝ ∞ (fun p : AngleCoordinates => p.2.2) := by fun_prop
  exact (contMDiff_circleExp.comp hAngle.contMDiff).prodMk
    (hAxis.contMDiff.prodMk hPlane.contMDiff)

@[simp] theorem inAngle_axis (t r : ℝ) : inAngle (t, r, 0) = (t, r, 0) := by
  simp [inAngle]

private theorem differentiable_inAngle : Differentiable ℝ inAngle := by
  unfold inAngle
  simp only [Circle.coe_exp]
  fun_prop

/-- The derivative on the entire fixed axis is the same block rotation as on the core. -/
theorem fderiv_inAngle_axis (t r : ℝ) (v : AngleCoordinates) :
    fderiv ℝ inAngle (t, r, 0) v =
      (v.1, v.2.1, (Circle.exp (2 * Real.pi * t) : ℂ) * v.2.2) := by
  let phase := fun p : AngleCoordinates => (Circle.exp (2 * Real.pi * p.1) : ℂ)
  have hPhase : Differentiable ℝ phase := by
    unfold phase
    simp only [Circle.coe_exp]
    fun_prop
  have hAngle := hasFDerivAt_fst (𝕜 := ℝ) (p := (t, r, (0 : ℂ)))
  have hNormal := hasFDerivAt_snd (𝕜 := ℝ) (p := (t, r, (0 : ℂ)))
  have h := hAngle.prodMk (hNormal.fst.prodMk ((hPhase _).hasFDerivAt.mul hNormal.snd))
  change fderiv ℝ (fun p : AngleCoordinates => (p.1, p.2.1, phase p * p.2.2)) _ v = _
  calc
    _ = _ := DFunLike.congr_fun h.fderiv v
    _ = _ := by simp [phase]

variable {V : ConnectedClosedOrientedManifold.{0} 4}

/-- A frame over the image of a real angle point, identifying the derivative
of the supplied parametrization with evaluation on its four columns. -/
structure IsAngleFrame (f : AngleCoordinates → V.Carrier) (x : AngleCoordinates)
    (a : PositiveFrame V) : Prop where
  point_eq : a.point = f x
  derivative : ∀ v : AngleCoordinates, mfderiv Iₐ (𝓡 4) f x v = inFrame a v

/-- The manifold derivative of the twisted host parametrization acts on the
supplied positive derivative frame by the normal turn at every axial point. -/
theorem isAngleFrame_twist_axis (φ : Model → V.Carrier) (t r : ℝ)
    (hφ : ContMDiffAt tubeModel (𝓡 4) ∞ φ (angleParam (t, r, 0)))
    {a : PositiveFrame V} (ha : IsAngleFrame (φ ∘ angleParam) (t, r, 0) a) :
    IsAngleFrame (φ ∘ twist ∘ angleParam) (t, r, 0)
      (PositiveFrame.normalRotate (Circle.exp (2 * Real.pi * t)) a) := by
  let x : AngleCoordinates := (t, r, 0)
  have hFixed : inAngle x = x := inAngle_axis t r
  have hComp : (φ ∘ twist ∘ angleParam) = (φ ∘ angleParam) ∘ inAngle := by
    funext p
    exact congrArg φ (twist_inAngle p)
  have hHost : MDifferentiableAt Iₐ (𝓡 4) (φ ∘ angleParam) x :=
    (hφ.comp x contMDiff_angleParam.contMDiffAt).mdifferentiableAt (by simp)
  have hAngle : MDifferentiableAt Iₐ Iₐ inAngle x :=
    (differentiable_inAngle x).mdifferentiableAt
  constructor
  · change a.point = (φ ∘ twist ∘ angleParam) x
    rw [hComp, Function.comp_apply, hFixed]
    exact ha.point_eq
  · intro v
    change mfderiv Iₐ (𝓡 4) (φ ∘ twist ∘ angleParam) x v = _
    have hDeriv : mfderiv Iₐ Iₐ inAngle x v = fderiv ℝ inAngle (t, 0, 0) v := by
      calc
        _ = fderiv ℝ inAngle (t, r, 0) v :=
          DFunLike.congr_fun mfderiv_eq_fderiv v
        _ = _ := by rw [fderiv_inAngle_axis, fderiv_inAngle_core]
    refine Eq.trans (congrArg (fun f => mfderiv Iₐ (𝓡 4) f x v) hComp) ?_
    refine Eq.trans (mfderiv_comp_apply_of_eq x hHost hAngle hFixed v) ?_
    refine Eq.trans (ha.derivative _) ?_
    exact (congrArg (inFrame a) hDeriv).trans (derivative_inFrame t a v)

/-- When the reference loop consists of the actual derivative frames of the
untwisted host parametrization at an axial radius, its pointwise full turn
consists of the derivative frames of the twisted parametrization there. -/
theorem isAngleFrame_turnFrameLoop_axis (φ : Model → V.Carrier) (r : ℝ)
    {a : PositiveFrame V} (γ : Path a a)
    (hφ : ∀ t : unitInterval, ContMDiffAt tubeModel (𝓡 4) ∞ φ (angleParam ((t : ℝ), r, 0)))
    (hγ : ∀ t : unitInterval, IsAngleFrame (φ ∘ angleParam) ((t : ℝ), r, 0) (γ t))
    (t : unitInterval) :
    IsAngleFrame (φ ∘ twist ∘ angleParam) ((t : ℝ), r, 0) (turnFrameLoop γ t) := by
  rw [turnFrameLoop_apply]
  exact isAngleFrame_twist_axis φ (t : ℝ) r (hφ t) (hγ t)

end SmoothPoincare.Master3.CircleTube
