import DifferentialGeometry.Tensor.Exterior.Leibniz
import Mathlib.Analysis.InnerProductSpace.PiL2

/-! # Cartesian flux coefficients of a three-form

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
This is the Cartesian derivative component of QAF-F14-E08. The ordered
orthonormal frame fixes the coordinate volume convention.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry
open scoped ContDiff

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "e" => EuclideanSpace.basisFun (Fin 4) ℝ
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- The signed deleted-slot coefficient of a Cartesian three-form. -/
def cartesianFluxCoefficient (β : E → Alt 3) (j : Fin 4) (x : E) : ℝ :=
  (-1 : ℝ) ^ j.val * β x (j.removeNth e)

/-- The top-degree exterior derivative coefficient is the sum of the coordinate
derivatives of the signed flux coefficients. -/
theorem extDeriv_apply_eq_sum_fderiv_cartesianFluxCoefficient
    {β : E → Alt 3} {x : E} (hβ : DifferentiableAt ℝ β x) :
    extDeriv β x e = ∑ j, fderiv ℝ (cartesianFluxCoefficient β j) x (e j) := by
  rw [extDeriv_apply hβ]
  refine Finset.sum_congr rfl fun j _ => ?_
  change ((-1 : ℤ) ^ j.val) • fderiv ℝ (fun y => β y (j.removeNth e)) x (e j) =
    fderiv ℝ (((-1 : ℝ) ^ j.val) • fun y => β y (j.removeNth e)) x (e j)
  rw [fderiv_const_smul_field]
  simp only [Pi.smul_apply, _root_.smul_apply, smul_eq_mul, zsmul_eq_mul,
    Int.cast_pow, Int.cast_neg, Int.cast_one]

/-- The Cartesian coefficient field of the helicity three-form `a ∧ da`. -/
def cartesianHelicityForm (a : E → Alt 1) (x : E) : Alt 3 :=
  a x ∧[ℝ] (extDeriv a x)

theorem cartesianHelicityForm_contDiffOn {a : E → Alt 1} {U : Set E}
    (hU : IsOpen U) (ha : ContDiffOn ℝ ∞ a U) :
    ContDiffOn ℝ ∞ (cartesianHelicityForm a) U :=
  DifferentialForm.contDiffOn_wedge_product_infty a (extDeriv a) ha
    (DifferentialForm.contDiffOn_extDeriv_infty a ha hU)

/-- The exterior derivative of the Cartesian helicity form is the unhalved
curvature square on the open set where the primitive is smooth. -/
theorem extDeriv_cartesianHelicityForm {a : E → Alt 1} {U : Set E}
    (hU : IsOpen U) (ha : ContDiffOn ℝ ∞ a U) {x : E} (hx : x ∈ U) :
    extDeriv (cartesianHelicityForm a) x = (extDeriv a x) ∧[ℝ] (extDeriv a x) := by
  have hax := ha.contDiffAt (hU.mem_nhds hx)
  have hF := (DifferentialForm.contDiffOn_extDeriv_infty a ha hU).contDiffAt (hU.mem_nhds hx)
  have hclosed : extDeriv (extDeriv a) x = 0 := extDeriv_extDeriv_apply hax (by simp)
  have h := DifferentialForm.extDeriv_wedge_at a (extDeriv a)
    (hax.differentiableAt (by simp)) (hF.differentiableAt (by simp))
  have h_assoc : finCongr (Nat.add_assoc 1 2 1) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  have h_flip : Fin.finAddFlipAssoc (m := 1) (p := 1) (n := 2) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  rw [h_assoc, h_flip, domDomCongr_refl, domDomCongr_refl, hclosed] at h
  unfold cartesianHelicityForm
  simpa only [← wedge_productL_apply, _root_.map_zero, smul_zero, add_zero] using h

/-- The unhalved square density of `da` is the coordinate divergence of the
signed flux coefficients of `a ∧ da` on the same open set. -/
theorem curvatureSquare_apply_eq_sum_fderiv_cartesianHelicityFlux
    {a : E → Alt 1} {U : Set E} (hU : IsOpen U) (ha : ContDiffOn ℝ ∞ a U)
    {x : E} (hx : x ∈ U) :
    ((extDeriv a x) ∧[ℝ] (extDeriv a x)) e =
      ∑ j, fderiv ℝ (cartesianFluxCoefficient (cartesianHelicityForm a) j) x (e j) := by
  rw [← extDeriv_cartesianHelicityForm hU ha hx]
  exact extDeriv_apply_eq_sum_fderiv_cartesianFluxCoefficient
    (((cartesianHelicityForm_contDiffOn hU ha).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp))

end SmoothPoincare.QAF
