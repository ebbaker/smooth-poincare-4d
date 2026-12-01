import SmoothPoincare.QAF.ShellSphereTrace
import Mathlib.Topology.Order.Monotone

/-! # Physical uniform comass in angular coordinates
For Edward B. Baker III, 1 December 2026, with OpenAI Codex.
The tangent length is that of the differential of the actual radius-s embedding.
-/
noncomputable section
open DifferentialGeometry Manifold Metric Set SmoothPoincare.MasterTwo
open scoped Manifold ContDiff
namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

abbrev RoundLink := Metric.sphere (0 : PoleModel) 1
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- The angular coordinate on the full sphere of any positive physical radius. -/
def roundSphereParam {s : ℝ} (hs : 0 < s) : RoundLink ≃ₜ sphere (0 : PoleModel) s where
  toFun n := ⟨s • n.val, by simp [norm_smul,
    Real.norm_of_nonneg hs.le, mem_sphere_zero_iff_norm.mp n.property]⟩
  invFun n := ⟨s⁻¹ • n.val, by simp [norm_smul,
    Real.norm_of_nonneg (inv_nonneg.mpr hs.le), mem_sphere_zero_iff_norm.mp n.property, hs.ne']⟩
  left_inv n := Subtype.ext (inv_smul_smul₀ hs.ne' n.val)
  right_inv n := Subtype.ext (smul_inv_smul₀ hs.ne' n.val)
  continuous_toFun := (continuous_subtype_val.const_smul s).subtype_mk _
  continuous_invFun := (continuous_subtype_val.const_smul s⁻¹).subtype_mk _

@[simp] theorem roundSphereParam_coe {s : ℝ} (hs : 0 < s) (n : RoundLink) :
    (roundSphereParam hs n).val = shellSphereParameter s n := rfl

/-- Round length of a tangent vector, measured after the physical embedding. -/
def roundLength (s : ℝ) (n : RoundLink) (v : TangentSpace 𝓘₃ n) : ℝ :=
  ‖mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n v‖

theorem roundLength_eq {s : ℝ} (hs : 0 ≤ s) (n : RoundLink) (v : TangentSpace 𝓘₃ n) :
    roundLength s n v = s * ‖mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n v‖ := by
  rw [roundLength, mfderiv_shellSphereParameter]
  change ‖s • (mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n v)‖ = _
  rw [norm_smul, Real.norm_of_nonneg hs]

/-- All nonnegative uniform comass bounds on this physical sphere. -/
def roundBounds {k : ℕ} (s : ℝ) (β : DifferentialForm 𝓘₃ RoundLink k) : Set ℝ :=
  {C | 0 ≤ C ∧ ∀ n : RoundLink, ∀ v : Fin k → TangentSpace 𝓘₃ n,
    |β n v| ≤ C * ∏ i, roundLength s n (v i)}

/-- Uniform physical comass as the least valid constant. -/
def roundComass {k : ℕ} (s : ℝ) (β : DifferentialForm 𝓘₃ RoundLink k) : ℝ :=
  sInf (roundBounds s β)

theorem roundBounds_closed {k : ℕ} (s : ℝ) (β : DifferentialForm 𝓘₃ RoundLink k) :
    IsClosed (roundBounds s β) := by
  have e : roundBounds s β = Ici 0 ∩ ⋂ n : RoundLink, ⋂ v : Fin k → TangentSpace 𝓘₃ n,
      {C : ℝ | |β n v| ≤ C * ∏ i, roundLength s n (v i)} := by
    ext C
    simp [roundBounds]
  rw [e]
  exact isClosed_Ici.inter (isClosed_iInter fun n => isClosed_iInter fun v =>
    isClosed_le continuous_const (continuous_id.mul continuous_const))

theorem roundComass_isLeast {k : ℕ} {s : ℝ} {β : DifferentialForm 𝓘₃ RoundLink k}
    (h : (roundBounds s β).Nonempty) : IsLeast (roundBounds s β) (roundComass s β) :=
  (roundBounds_closed s β).isLeast_csInf h ⟨0, fun _ hc => hc.1⟩

theorem roundComass_le_of_bound {k : ℕ} {s C : ℝ} {β : DifferentialForm 𝓘₃ RoundLink k}
    (h : C ∈ roundBounds s β) : roundComass s β ≤ C :=
  (roundComass_isLeast ⟨C,h⟩).2 h

end SmoothPoincare.QAF
