import SmoothPoincare.QAF.TameWallPlaneConvolution
import Mathlib.Analysis.Calculus.ContDiff.Convolution

/-! # Smooth convolution of the original coefficients and independence of source radius

Prepared for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The restriction to a closed source ball is a zero extension outside that ball.
Within one kernel radius of the centre of a larger source ball the same kernel
evaluates the same field on all common interior points.
-/
noncomputable section
open MeasureTheory Filter Set Metric SmoothPoincare.MasterTwo
open scoped Convolution ContDiff
namespace SmoothPoincare.QAF
local notation "V" => PoleModel

theorem hasCompactSupport_tameWallConvolutionKernel {ε : ℝ} (hε : 0 < ε) :
    HasCompactSupport (tameWallConvolutionKernel ε) := by
  apply (isCompact_closedBall (0 : V) ε).of_isClosed_subset (isClosed_tsupport _)
  apply closure_minimal _ isClosed_closedBall
  intro z hz
  by_contra h
  exact hz (tameWallConvolutionKernel_eq_zero hε (z := z) (le_of_not_ge (fun a => h (mem_closedBall_zero_iff.mpr a))))

/-- Convolution in the original fixed coefficient space, with the same kernel
and Lebesgue measure as the estimates on marked test lines. -/
theorem tameWallPlaneConvolution_eq_convolution (ε s : ℝ) (G : V → PoleTwoForm) :
    tameWallPlaneConvolution ε s G =
      ((closedBall (0 : V) s).indicator G ⋆[(ContinuousLinearMap.lsmul ℝ ℝ).flip, volume]
        tameWallConvolutionKernel ε) := by
  classical
  funext x
  rw [MeasureTheory.convolution_def,tameWallPlaneConvolution,← integral_indicator measurableSet_closedBall]
  apply integral_congr_ae
  filter_upwards with y
  by_cases h : y ∈ closedBall (0 : V) s
  · simp only [indicator_of_mem h]; rfl
  · simp [indicator_of_notMem h]

theorem contDiff_tameWallPlaneConvolution {ε s : ℝ} (hε : 0 < ε)
    {G : V → PoleTwoForm} (hG : IntegrableOn G (closedBall (0 : V) s) volume) :
    ContDiff ℝ ∞ (tameWallPlaneConvolution ε s G) := by
  rw [tameWallPlaneConvolution_eq_convolution]
  exact (hasCompactSupport_tameWallConvolutionKernel hε).contDiff_convolution_right _
    (hG.integrable_indicator measurableSet_closedBall).locallyIntegrable
    (tameWallConvolutionKernel_contDiff ε)

/-- All smaller evaluation balls use the one convolution from the prescribed
source ball. This includes evaluation on their boundary spheres. -/
theorem tameWallPlaneConvolution_eq_on_inner (G : V → PoleTwoForm)
    {ε δ R : ℝ} (hε : 0 < ε) (hsub : δ + ε ≤ R) :
    EqOn (tameWallPlaneConvolution ε R G) (tameWallPlaneConvolution ε (δ+ε) G)
      (closedBall (0 : V) δ) := by
  intro x hx
  classical
  simp only [tameWallPlaneConvolution,← integral_indicator measurableSet_closedBall]
  apply integral_congr_ae
  filter_upwards with y
  by_cases hy : y ∈ closedBall (0 : V) (δ+ε)
  · simp only [indicator_of_mem hy, indicator_of_mem (closedBall_subset_closedBall hsub hy)]
  · have hout : ε ≤ ‖x-y‖ := by
      have hh := norm_add_le (y-x) x
      rw [sub_add_cancel,norm_sub_rev] at hh
      have hxy := mem_closedBall_zero_iff.mp hx
      have hnot := lt_of_not_ge (fun a => hy (mem_closedBall_zero_iff.mpr a))
      linarith
    by_cases hyR : y ∈ closedBall (0 : V) R <;>
      simp [hy,hyR,tameWallConvolutionKernel_eq_zero hε hout]

end SmoothPoincare.QAF
