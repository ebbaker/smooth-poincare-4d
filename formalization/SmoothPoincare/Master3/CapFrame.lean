import SmoothPoincare.Master3.CapSpin
import Mathlib.Analysis.Quaternion
import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# A global frame for the product cap

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
In the embedded sphere description, a tangent vector at y lies in its
orthogonal complement. The radial line supplies the missing summand.
-/
set_option autoImplicit false
noncomputable section
open DifferentialGeometry.Topology Manifold
open scoped RealInnerProductSpace Quaternion Manifold
namespace SmoothPoincare.Master3.Cap

local notation "E₃" => EuclideanSpace ℝ (Fin 3)
local instance : Fact (Module.finrank ℝ E₃ = 2 + 1) := ⟨by simp⟩

/-- In the embedded product model a cap tangent vector is a disk-plane
vector and a vector perpendicular to the unit sphere position. -/
abbrev TangentModel (y : SphereTwo) := ℂ × (ℝ ∙ (y : E₃))ᗮ

/-- The real disk direction fills the radial line of the sphere in real
three-space, leaving the imaginary disk direction as the fourth coordinate.
At the north pole the two disk coordinates are the quaternionic j,k plane. -/
def frameCoordinates (y : SphereTwo) : TangentModel y ≃ₗ[ℝ] ℍ where
  toFun v := let u := (v.2 : E₃) + v.1.re • (y : E₃)
             ⟨u 1, u 2, u 0, v.1.im⟩
  invFun q := by
    let u : E₃ := !₂[q.imJ, q.re, q.imI]
    let a := ⟪(y : E₃), u⟫
    refine (⟨a, q.imK⟩, ⟨u - a • (y : E₃), ?_⟩)
    rw [Submodule.mem_orthogonal_singleton_iff_inner_right, inner_sub_right, real_inner_smul_right,
      real_inner_self_eq_norm_sq, mem_sphere_zero_iff_norm.mp y.2]
    simp [a]
  left_inv := by
    rintro ⟨⟨a,b⟩, ⟨w,hw⟩⟩
    have hw' := Submodule.mem_orthogonal_singleton_iff_inner_right.mp hw
    have hvec (u : E₃) : !₂[u 0, u 1, u 2] = u := by ext i; fin_cases i <;> rfl
    have h := hvec (w + a • (y : E₃))
    dsimp at h
    apply Prod.ext
    · apply Complex.ext
      · dsimp
        rw [h, inner_add_right, hw', real_inner_smul_right, real_inner_self_eq_norm_sq,
          mem_sphere_zero_iff_norm.mp y.2]
        simp
      · rfl
    · apply Subtype.ext
      dsimp
      rw [h, inner_add_right, hw', real_inner_smul_right, real_inner_self_eq_norm_sq,
        mem_sphere_zero_iff_norm.mp y.2]
      simp
  right_inv := by
    intro q
    dsimp
    simp only [sub_add_cancel]
  map_add' := by
    intro v w
    ext <;> simp [add_smul] <;> abel
  map_smul' := by
    intro a v
    ext <;> simp [mul_smul] <;> ring

/-- The perpendicular plane is the actual image of the derivative of the sphere inclusion. -/
def sphereTangent (y : SphereTwo) : TangentSpace (𝓡 2) y ≃ₗ[ℝ] (ℝ ∙ (y : E₃))ᗮ :=
  let D := mvfderiv (𝓡 2) ((↑) : SphereTwo → E₃) y
  (LinearEquiv.ofInjective D.toLinearMap (injective_mvfderiv_subtypeVal_sphere y)).trans
    (LinearEquiv.ofEq _ _ (range_mvfderiv_subtypeVal y))

theorem sphereTangent_apply (y : SphereTwo) (w : TangentSpace (𝓡 2) y) :
    (sphereTangent y w : E₃) = mvfderiv (𝓡 2) ((↑) : SphereTwo → E₃) y w := rfl

/-- The global frame trivialization varies continuously with the disk
vector, sphere tangent vector and sphere point. -/
theorem continuous_frameCoordinates :
    Continuous (fun p : {u : SphereTwo × (ℂ × E₃) // u.2.2 ∈ (ℝ ∙ (u.1 : E₃))ᗮ} =>
      frameCoordinates p.1.1 (p.1.2.1, ⟨p.1.2.2, p.2⟩)) := by
  apply Quaternion.linearIsometryEquivTuple.toHomeomorph.isInducing.continuous_iff.mpr
  apply (PiLp.continuous_toLp 2 _).comp
  apply continuous_pi
  intro i
  fin_cases i <;> dsimp [frameCoordinates, Quaternion.linearIsometryEquivTuple] <;> fun_prop

/-- Both directions of the cap frame are continuous in the sphere point,
including along the belt. The disk point is a passive product parameter. -/
def frameTrivialization :
    {u : SphereTwo × (ℂ × E₃) // u.2.2 ∈ (ℝ ∙ (u.1 : E₃))ᗮ} ≃ₜ SphereTwo × ℍ where
  toFun u := (u.1.1, frameCoordinates u.1.1 (u.1.2.1, ⟨u.1.2.2, u.2⟩))
  invFun p := let v := (frameCoordinates p.1).symm p.2
              ⟨(p.1, v.1, v.2.1), v.2.2⟩
  left_inv u := by
    apply Subtype.ext
    simp only [LinearEquiv.symm_apply_apply]
  right_inv p := Prod.ext rfl ((frameCoordinates p.1).apply_symm_apply p.2)
  continuous_toFun := (continuous_fst.comp continuous_subtype_val).prodMk continuous_frameCoordinates
  continuous_invFun := by
    apply Continuous.subtype_mk
    let u := fun p : SphereTwo × ℍ => (!₂[p.2.imJ, p.2.re, p.2.imI] : E₃)
    have hu : Continuous u := by
      apply (PiLp.continuous_toLp 2 _).comp
      apply continuous_pi
      intro i
      fin_cases i
      · exact Quaternion.continuous_imJ.comp continuous_snd
      · exact Quaternion.continuous_re.comp continuous_snd
      · exact Quaternion.continuous_imI.comp continuous_snd
    let a := fun p : SphereTwo × ℍ => ⟪(p.1 : E₃), u p⟫
    have hy : Continuous (fun p : SphereTwo × ℍ => (p.1 : E₃)) :=
      continuous_subtype_val.comp continuous_fst
    have ha : Continuous a := hy.inner hu
    apply continuous_fst.prodMk
    apply Continuous.prodMk
    · exact Complex.continuous_ofReal.comp ha |>.add
        ((Complex.continuous_ofReal.comp (Quaternion.continuous_imK.comp continuous_snd)).mul
          (continuous_const (y := Complex.I))) |>.congr (fun p => Complex.re_add_im (⟨a p, p.2.imK⟩ : ℂ))
    · exact hu.sub (ha.smul hy)

def north : SphereTwo :=
  ⟨sphereTwoNorthVector, mem_sphere_zero_iff_norm.mpr norm_sphereTwoNorthVector⟩

/-- The disk columns at the north pole occupy j,k in the global frame. -/
theorem frameCoordinates_north_disk (z : ℂ) :
    frameCoordinates north (z, 0) = (⟨0, 0, z.re, z.im⟩ : ℍ) := by
  change (⟨_, _, _, _⟩ : ℍ) = _
  ext <;> simp [north, sphereTwoNorthVector]

end SmoothPoincare.Master3.Cap
