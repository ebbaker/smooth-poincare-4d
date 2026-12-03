import SmoothPoincare
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-! Flat normalization control for owner 14, 3 December 2026.
Prepared for Edward B. Baker III with OpenAI Codex assistance. -/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory
open SmoothPoincare.MasterTwo
open scoped ContDiff

namespace SmoothPoincare.QAF.FlatRoundFluxReplay

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "e" => EuclideanSpace.basisFun (Fin 4) ℝ
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- The standard radial primitive of `dx⁰ ∧ dx¹ + dx² ∧ dx³`. -/
def primitive : E →L[ℝ] Alt 1 := (1/2 : ℝ) • hopfSigma.curryLeft

theorem primitive_apply_vector (x v : E) :
    primitive x ![v] = (x 0 * v 1 - x 1 * v 0 + (x 2 * v 3 - x 3 * v 2)) / 2 := by
  rw [primitive, _root_.smul_apply, ContinuousAlternatingMap.smul_apply,
    curryLeft_apply_apply, hopfSigma_apply]
  ring

theorem primitive_curvature (x : E) : extDeriv (fun y => primitive y) x = hopfSigma := by
  rw [← compactHodgeEuclideanForm_exteriorDerivative primitive primitive.contDiff]
  exact constantEulerPrimitive_curvature hopfSigma x

theorem curvature_square (x : E) :
    ((extDeriv (fun y => primitive y) x) ∧[ℝ] (extDeriv (fun y => primitive y) x)) e = 2 := by
  rw [primitive_curvature]
  exact orientedSquare_hopfSigma

theorem helicity_derivative (x : E) : extDeriv (cartesianHelicityForm primitive) x e = 2 := by
  rw [extDeriv_cartesianHelicityForm isOpen_univ primitive.contDiff.contDiffOn (Set.mem_univ x)]
  exact curvature_square x

/-- The actual bulk integral of the unhalved helicity derivative on the round ball. -/
theorem integral_ball_helicity_derivative {R : ℝ} (hR : 0 ≤ R) :
    (∫ x in Metric.ball (0 : E) R, extDeriv (cartesianHelicityForm primitive) x e) =
      Real.pi ^ 2 * R ^ 4 := by
  simp_rw [helicity_derivative]
  rw [setIntegral_const, measureReal_def,
    InnerProductSpace.volume_ball_of_dim_even (k := 2) (by simp) (0 : E) R,
    ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hR]
  norm_num [Nat.factorial, ENNReal.toReal_ofReal (show 0 ≤ Real.pi ^ 2 / 2 by positivity)]
  ring

/-- The actual outward flux of the flat model is the unhalved square integral. -/
theorem outward_flux {R : ℝ} (hR : 0 ≤ R) :
    outwardRoundFlux (cartesianHelicityForm primitive) R = Real.pi ^ 2 * R ^ 4 := by
  calc
    _ = ∫ x in Metric.ball (0 : E) R, extDeriv (cartesianHelicityForm primitive) x e :=
      (integral_ball_extDeriv_eq_outwardRoundFlux isOpen_univ (Set.subset_univ _)
        (cartesianHelicityForm_contDiffOn isOpen_univ primitive.contDiff.contDiffOn)).symm
    _ = _ := integral_ball_helicity_derivative hR

theorem outward_flux_zero : outwardRoundFlux (cartesianHelicityForm primitive) 0 = 0 := by
  simpa using outward_flux (R := 0) le_rfl

/-- Apply signed shell Stokes using smoothness on the punctured chart. -/
theorem integral_roundShell_helicity_derivative {r R : ℝ} (hr : 0 < r) (hrR : r < R) :
    (∫ x in roundShell r R, extDeriv (cartesianHelicityForm primitive) x e) =
      Real.pi ^ 2 * (R ^ 4 - r ^ 4) := by
  have hU : IsOpen ({0}ᶜ : Set E) := isClosed_singleton.isOpen_compl
  have hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ ({0}ᶜ : Set E) := by
    intro x hx
    have hne : x ≠ 0 := norm_pos_iff.mp (hr.trans_le hx.1)
    simpa using hne
  rw [integral_roundShell_extDeriv_eq_outwardFlux_sub hU hr hrR hKU
    (cartesianHelicityForm_contDiffOn hU primitive.contDiff.contDiffOn),
    outward_flux (hr.trans hrR).le, outward_flux hr.le]
  ring

end SmoothPoincare.QAF.FlatRoundFluxReplay
