import SmoothPoincare.QAF.TameWallRelativePrimitive
import SmoothPoincare.QAF.TameWallConvolutionClosed
import SmoothPoincare.QAF.TameWallRelativeSmoothing

/-! # The relative convolution has a primitive agreeing on the original collar
Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
-/

noncomputable section
open Set Metric MeasureTheory Filter DifferentialGeometry ContinuousAlternatingMap
open SmoothPoincare.MasterTwo
open scoped Topology ContDiff
namespace SmoothPoincare.QAF
local notation "V" => PoleModel
local notation "One" => V [⋀^Fin 1]→L[ℝ] ℝ

theorem exists_tameWallRelativeSmoothing_primitive {R ε : ℝ} (hR : 0 < R)
    (hε : 0 < ε) (heR : ε < R/16) {G : V → PoleTwoForm} {Ab : V → One} {W : Set V}
    (hW : IsOpen W) (hAb : ContDiffOn ℝ ∞ Ab W) (hK : closedBall 0 R ⊆ W)
    (hDi : IntegrableOn (fun y => G y - extDeriv Ab y) (closedBall (0 : V) R) volume)
    (hcut : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) R), 5*R/8 ≤ ‖y‖ → G y = extDeriv Ab y)
    (hweak : ∀ α : V → One, ContDiff ℝ ∞ α → HasCompactSupport α → tsupport α ⊆ ball 0 R →
      (∫ x in ball 0 R, ((G x - extDeriv Ab x) ∧[ℝ] extDeriv α x) weightedCartesianTangentBasis) = 0) :
    ∃ P : V → One, ContDiffOn ℝ ∞ P W ∧ EqOn P Ab {x | 15*R/16 < ‖x‖} ∧
      EqOn (extDeriv P) (tameWallRelativeSmoothing ε R G Ab) (closedBall 0 R) := by
  let D := tameWallPlaneConvolution ε R (fun y => G y - extDeriv Ab y)
  have hz (y : V) (hy : 5*R/8+ε ≤ ‖y‖) : D y = 0 := by
    have heq := tameWallRelativeSmoothing_eq_outer hε hcut hy
    change extDeriv Ab y + D y = extDeriv Ab y at heq
    exact add_left_cancel (heq.trans (add_zero _).symm)
  have hclosed (x : V) : extDeriv D x = 0 := by
    by_cases h : ‖x‖+ε < R
    · exact extDeriv_tameWallPlaneConvolution_eq_zero hε le_rfl hDi hweak x h
    · have hx : 5*R/8+ε < ‖x‖ := by linarith [le_of_not_gt h]
      have heq : D =ᶠ[𝓝 x] 0 := by
        filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hx] with y hy
        exact hz y hy.le
      rw [heq.extDeriv_eq]
      ext v
      simp [extDeriv,ContinuousAlternatingMap.alternatizeUncurryFin_apply]
  obtain ⟨β,_,_,hsupp,hP,hdP,heP⟩ := exists_primitive_add_compactCurvatureDefect_on
    (b := 3*R/4) (R := 15*R/16) (by exact div_pos (mul_pos (by norm_num) hR) (by norm_num)) (by linarith) Ab hW hAb D
    (contDiff_tameWallPlaneConvolution hε hDi) hclosed (fun y hy => hz y (by linarith))
  refine ⟨Ab+β,hP,?_,fun x hx => hdP (hK hx)⟩
  intro x hx
  exact heP fun h => (not_lt_of_ge (show 15*R/16 ≤ ‖x‖ from le_of_lt hx)) (mem_ball_zero_iff.mp (hsupp h))

end SmoothPoincare.QAF
