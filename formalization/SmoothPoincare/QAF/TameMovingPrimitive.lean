import SmoothPoincare.QAF.TameMovingPlane
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-! # A regularized radial one-form at a moving centre

Prepared for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The derivative is evaluated on the actual test plane in frozen linear coordinates.
-/
noncomputable section
open ContinuousAlternatingMap SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace ContDiff

namespace SmoothPoincare.QAF
namespace TameOrthogonalComplex

local notation "E" => PoleModel
local notation "One" => E [⋀^Fin 1]→L[ℝ] ℝ

/-- Frozen radial potential without the scalar regularizer. -/
def radialMap (j : TameOrthogonalComplex) (P : E →L[ℝ] E) : E →L[ℝ] One :=
  (ofSubsingletonLIE (𝕜 := ℝ) («E» := E) (F := ℝ) (0 : Fin 1)).toContinuousLinearMap.comp
    ((((ContinuousLinearMap.compL ℝ E E ℝ).flip P).comp (innerSL ℝ)).comp j.I)

/-- The positive radius regularizes the squared distance in the frozen metric. -/
def primitive (j : TameOrthogonalComplex) (P : E →L[ℝ] E) (y : E) (ε : ℝ) (x : E) : One :=
  (1 / (2 * (ε^2 + ‖P (x-y)‖^2))) • j.radialMap P (P (x-y))

theorem primitive_smooth (j : TameOrthogonalComplex) (P : E →L[ℝ] E) (y : E)
    {ε : ℝ} (hε : 0 < ε) : ContDiff ℝ ∞ (j.primitive P y ε) := by
  have hz : ContDiff ℝ ∞ (fun x => P (x-y)) := P.contDiff.comp (contDiff_id.sub contDiff_const)
  exact (contDiff_const.div (contDiff_const.mul (contDiff_const.add (hz.norm_sq (𝕜 := ℝ))))
    (fun _ => by positivity)).smul ((j.radialMap P).contDiff.comp hz)

/-- Product rule for any smooth scalar multiple of the frozen radial one-form. -/
theorem extDeriv_scalar_radial (j : TameOrthogonalComplex) (P : E →L[ℝ] E)
    (y x u v : E) (f : E → ℝ) (hf : DifferentiableAt ℝ f x) :
    extDeriv (fun t => f t • j.radialMap P (P (t-y))) x ![u,v] =
      fderiv ℝ f x u * ⟪j.I (P (x-y)),P v⟫ -
      fderiv ℝ f x v * ⟪j.I (P (x-y)),P u⟫ + 2 * f x * ⟪j.I (P u), P v⟫ := by
  have hz : HasFDerivAt (fun t => P (t-y)) P x := by
    simpa only [map_sub] using (P.hasFDerivAt (x := x)).sub_const (P y)
  have hd := hf.hasFDerivAt.smul ((j.radialMap P).hasFDerivAt.comp x hz)
  change HasFDerivAt (fun t => f t • j.radialMap P (P (t-y))) _ x at hd
  rw [extDeriv, hd.fderiv, alternatizeUncurryFin_apply, Fin.sum_univ_two]
  have h₀ : (0 : Fin 2).removeNth ![u,v] = ![v] := by ext i; fin_cases i; rfl
  have h₁ : (1 : Fin 2).removeNth ![u,v] = ![u] := by ext i; fin_cases i; rfl
  rw [h₀,h₁]
  simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul]
  change f x * ⟪j.I (P u),P v⟫ + fderiv ℝ f x u * ⟪j.I (P (x-y)),P v⟫ -
    (f x * ⟪j.I (P v),P u⟫ + fderiv ℝ f x v * ⟪j.I (P (x-y)),P u⟫) = _
  have h := j.skew (P u) (P v)
  rw [real_inner_comm (j.I (P v)) (P u)] at h
  rw [h]
  ring

/-- Exact pointwise derivative, with the transverse positive form evaluated on
the original plane. -/
theorem primitive_extDeriv (j : TameOrthogonalComplex) (P : E →L[ℝ] E) (y x u v : E)
    {ε : ℝ} (hε : 0 < ε) :
    let z := P (x-y)
    let a := P u
    let b := P v
    extDeriv (j.primitive P y ε) x ![u,v] =
      (ε^2 * ⟪j.I a,b⟫ + j.transverse z a (-j.I b)) / (ε^2+‖z‖^2)^2 := by
  dsimp only
  let z := P (x-y)
  let S := ε^2 + ‖z‖^2
  have hS : 0 < S := by dsimp [S]; positivity
  have hz : HasFDerivAt (fun t => P (t-y)) P x := by
    simpa only [map_sub] using (P.hasFDerivAt (x := x)).sub_const (P y)
  have hden := ((hz.norm_sq).const_add (ε^2)).const_mul 2
  have hf := (hasDerivAt_inv (show 2*S ≠ 0 by positivity)).comp_hasFDerivAt x hden
  change HasFDerivAt (fun t => (2 * (ε^2+‖P (t-y)‖^2))⁻¹) _ x at hf
  change extDeriv (fun t => (1/(2*(ε^2+‖P (t-y)‖^2))) • j.radialMap P (P (t-y))) x ![u,v] = _
  simp only [one_div]
  rw [extDeriv_scalar_radial j P y x u v _ hf.differentiableAt, hf.fderiv]
  simp only [_root_.smul_apply, smul_eq_mul,
    ContinuousLinearMap.comp_apply, innerSL_apply_apply]
  unfold transverse
  simp only [inner_neg_right, j.orth, j.skew, neg_neg]
  dsimp [S,z] at *
  field_simp
  ring

/-- Differentiating the outer cutoff introduces only its fixed differential. -/
theorem cutoff_primitive_extDeriv (j : TameOrthogonalComplex) (P : E →L[ℝ] E) (y x u v : E)
    {ε : ℝ} (hε : 0 < ε) {χ : E → ℝ} (hχ : DifferentiableAt ℝ χ x) :
    extDeriv (fun t => χ t • j.primitive P y ε t) x ![u,v] =
      χ x * extDeriv (j.primitive P y ε) x ![u,v] +
      (fderiv ℝ χ x u * ⟪j.I (P (x-y)),P v⟫ -
       fderiv ℝ χ x v * ⟪j.I (P (x-y)),P u⟫) / (2*(ε^2+‖P (x-y)‖^2)) := by
  let f (t : E) := 1 / (2*(ε^2+‖P (t-y)‖^2))
  have hs : ContDiff ℝ ∞ (fun t => P (t-y)) := P.contDiff.comp (contDiff_id.sub contDiff_const)
  have hf' : ContDiff ℝ ∞ f :=
    contDiff_const.div (contDiff_const.mul (contDiff_const.add (hs.norm_sq (𝕜 := ℝ))))
      (fun _ => by positivity)
  have hf := hf'.differentiable (by simp) x
  change extDeriv (fun t => χ t • f t • j.radialMap P (P (t-y))) x ![u,v] =
    χ x * extDeriv (fun t => f t • j.radialMap P (P (t-y))) x ![u,v] + _
  simp only [smul_smul]
  rw [extDeriv_scalar_radial j P y x u v (fun t => χ t * f t) (hχ.mul hf),
    extDeriv_scalar_radial j P y x u v f hf, fderiv_fun_mul hχ hf]
  simp only [_root_.add_apply, _root_.smul_apply, smul_eq_mul]
  dsimp [f]
  ring

end TameOrthogonalComplex
end SmoothPoincare.QAF
