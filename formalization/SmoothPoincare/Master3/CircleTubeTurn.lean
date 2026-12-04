import SmoothPoincare.Master3.NormalFrameTurn
import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# The smooth normal twist in product tube coordinates

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex. In §3 of the manuscript (SHA-256 prefix 078c0232dd509cd5) the
circle tangent is first, followed by the fixed real axis and the
positively oriented complex normal plane. The norm identity restricts the
map to a tube of any Euclidean radius.
-/

set_option autoImplicit false
noncomputable section
open Manifold
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.CircleTube

abbrev Model := Circle × (ℝ × ℂ)
/-- Product smooth model in the circle, axial and plane coordinates. -/
abbrev tubeModel := ModelWithCorners.prod (𝓡 1) (ModelWithCorners.prod 𝓘(ℝ, ℝ) 𝓘(ℝ, ℂ))
local notation "J" => tubeModel
attribute [local instance] finrank_real_complex_fact'

private theorem smoothTwist (phase : Circle → Circle) (h : ContMDiff (𝓡 1) (𝓡 1) ∞ phase) :
    ContMDiff J J ∞ (fun p : Model => (p.1, p.2.1, (phase p.1 : ℂ) * p.2.2)) := by
  apply contMDiff_fst.prodMk
  apply (contMDiff_fst.comp contMDiff_snd).prodMk
  have hm : ContMDiff ((𝓘(ℝ, ℂ)).prod 𝓘(ℝ, ℂ)) 𝓘(ℝ, ℂ) ∞
      (fun z : ℂ × ℂ => z.1 * z.2) := by
    rw [contMDiff_iff]
    exact ⟨continuous_mul, fun _ _ => contDiff_mul.contDiffOn⟩
  exact hm.comp (((contMDiff_coe_sphere.comp h).comp contMDiff_fst).prodMk
    (contMDiff_snd.comp contMDiff_snd))

/-- One positive turn of the normal three-ball about its real axis along the circle. -/
def twist : Model ≃ₘ⟮J, J⟯ Model where
  toFun p := (p.1, p.2.1, (p.1 : ℂ) * p.2.2)
  invFun p := (p.1, p.2.1, (p.1⁻¹ : Circle) * p.2.2)
  left_inv p := by simp
  right_inv p := by simp
  contMDiff_toFun := smoothTwist id contMDiff_id
  contMDiff_invFun := smoothTwist Inv.inv (contMDiff_inv (𝓡 1) ∞)

theorem twist_preserves_radius (p : Model) :
    (twist p).2.1 ^ 2 + ‖(twist p).2.2‖ ^ 2 = p.2.1 ^ 2 + ‖p.2.2‖ ^ 2 := by
  change p.2.1 ^ 2 + ‖(p.1 : ℂ) * p.2.2‖ ^ 2 = _
  simp

/-- The expression in a real angle coordinate of period one. -/
def inAngle (v : ℝ × (ℝ × ℂ)) : ℝ × (ℝ × ℂ) :=
  (v.1, v.2.1, (Circle.exp (2 * Real.pi * v.1) : ℂ) * v.2.2)

theorem twist_inAngle (v : ℝ × (ℝ × ℂ)) :
    twist (Circle.exp (2 * Real.pi * v.1), v.2) =
      (Circle.exp (2 * Real.pi * (inAngle v).1), (inAngle v).2) := rfl

/-- Along the zero section the base-dependent derivative term vanishes.
On every tangent vector the remaining block is the indicated rotation. -/
theorem fderiv_inAngle_core (t : ℝ) (v : ℝ × (ℝ × ℂ)) :
    fderiv ℝ inAngle (t, 0, 0) v =
      (v.1, v.2.1, (Circle.exp (2 * Real.pi * t) : ℂ) * v.2.2) := by
  let phase := fun p : ℝ × (ℝ × ℂ) => (Circle.exp (2 * Real.pi * p.1) : ℂ)
  have hphase : Differentiable ℝ phase := by
    unfold phase
    simp only [Circle.coe_exp]
    fun_prop
  have h₁ := hasFDerivAt_fst (𝕜 := ℝ) (p := (t, (0 : ℝ), (0 : ℂ)))
  have h₂ := hasFDerivAt_snd (𝕜 := ℝ) (p := (t, (0 : ℝ), (0 : ℂ)))
  have h := h₁.prodMk (h₂.fst.prodMk ((hphase _).hasFDerivAt.mul h₂.snd))
  change fderiv ℝ (fun p : ℝ × (ℝ × ℂ) => (p.1, p.2.1, phase p * p.2.2)) _ v = _
  calc
    _ = _ := DFunLike.congr_fun h.fderiv v
    _ = _ := by simp [phase]

variable {V : DifferentialGeometry.Topology.ConnectedClosedOrientedManifold.{0} 4}

/-- Evaluation of tube-coordinate components in the specified positive host frame. -/
def inFrame (a : PositiveFrame V) (v : ℝ × (ℝ × ℂ)) : TangentSpace (𝓡 4) a.point :=
  v.1 • a.basis 0 + v.2.1 • a.basis 1 + v.2.2.re • a.basis 2 + v.2.2.im • a.basis 3

/-- The derivative of the smooth tube twist induces exactly the normal rotation
on the host frame. This holds on every vector, including the tangent to the core. -/
theorem derivative_inFrame (t : ℝ) (a : PositiveFrame V) (v : ℝ × (ℝ × ℂ)) :
    inFrame a (fderiv ℝ inAngle (t, 0, 0) v) =
      inFrame (PositiveFrame.normalRotate (Circle.exp (2 * Real.pi * t)) a) v := by
  rw [fderiv_inAngle_core]
  simp only [inFrame, Complex.mul_re, Complex.mul_im, PositiveFrame.normalRotate_basis_zero,
    PositiveFrame.normalRotate_basis_one, PositiveFrame.normalRotate_basis_two,
    PositiveFrame.normalRotate_basis_three]
  have algebra (u x y : EuclideanSpace ℝ (Fin 4)) (c s r i : ℝ) :
      u + (c*r - s*i) • x + (c*i + s*r) • y =
        u + r • (c • x + s • y) + i • ((-s) • x + c • y) := by module
  exact algebra _ _ _ _ _ _ _

end SmoothPoincare.Master3.CircleTube
