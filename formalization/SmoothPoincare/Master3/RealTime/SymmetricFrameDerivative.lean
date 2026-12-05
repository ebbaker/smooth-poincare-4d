import SmoothPoincare.Master3.RealTime.SymmetricFrameContinuity
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic.NoncommRing

/-! # Initial derivative of the symmetric frame comparison

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. Input cut
`1c7c4dc8b301` with the companion frame comparison and continuity modules.
The initial derivative supplies the matrix coefficient in the frame term of
equation (1) of the transverse-gap note (`e0e9d59b9cfa`).
-/

namespace SmoothPoincare.Master3.RealTime

open Filter
open scoped MatrixOrder Matrix.Norms.L2Operator Topology

local notation "M₄" => Matrix (Fin 4) (Fin 4) ℝ

private theorem symmetricFrameMatrix_mul_self_mul {G : M₄} (hG : G.PosDef) :
    symmetricFrameMatrix G * symmetricFrameMatrix G * G = 1 := by
  let A := CFC.sqrt G
  have hA : IsUnit A := (CFC.isUnit_sqrt_iff G hG.posSemidef.nonneg).mpr hG.isUnit
  have hAdet : IsUnit A.det := A.isUnit_iff_isUnit_det.mp hA
  have hAsq : A * A = G := CFC.sqrt_mul_sqrt_self G hG.posSemidef.nonneg
  change A⁻¹ * A⁻¹ * G = 1
  rw [← hAsq, mul_assoc A⁻¹, Matrix.nonsing_inv_mul_cancel_left _ _ hAdet,
    Matrix.nonsing_inv_mul A hAdet]

/-- At the identity metric, the initial derivative of the inverse positive
square root is minus one half of the metric derivative. -/
theorem hasDerivAt_symmetricFrameMatrix (G : ℝ → M₄) {H : M₄}
    (hG : HasDerivAt G H 0) (hzero : G 0 = 1)
    (hpos : ∀ᶠ t in 𝓝 (0 : ℝ), (G t).PosDef) :
    HasDerivAt (fun t => symmetricFrameMatrix (G t)) ((-(1 / 2 : ℝ)) • H) 0 := by
  let B (t : ℝ) := symmetricFrameMatrix (G t)
  have hBzero : B 0 = 1 := by simp [B, hzero, symmetricFrameMatrix_one]
  have hB : ContinuousAt B 0 := by
    have hGzero : (G 0).PosDef := hzero ▸ Matrix.PosDef.one
    exact (symmetricFrameMatrix_continuousOn (G 0) hGzero).tendsto.comp
      (tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within G hG.continuousAt hpos)
  have hDet : ((B 0 + 1).det : ℝ) ≠ 0 := by
    rw [hBzero]
    exact ((Matrix.PosDef.one : (1 : M₄).PosDef).add Matrix.PosDef.one).det_pos.ne'
  have hInv : ContinuousAt (fun t => (B t + 1)⁻¹) 0 := by
    have hAdd : ContinuousAt (fun t => B t + 1) 0 := hB.add continuousAt_const
    have hInvAt : ContinuousAt (Inv.inv : M₄ → M₄) (B 0 + 1) := by
      apply continuousAt_matrix_inv
      rw [Ring.inverse_eq_inv']
      exact continuousAt_inv₀ hDet
    exact hInvAt.comp_of_eq hAdd rfl
  have hInvOne : ((1 + 1 : M₄)⁻¹) = (1 / 2 : ℝ) • (1 : M₄) := by
    apply Matrix.inv_eq_right_inv
    rw [Matrix.mul_smul, add_mul, one_mul, ← two_smul ℝ (1 : M₄), smul_smul]
    norm_num
  let F (t : ℝ) := -(B t + 1)⁻¹ * (B t * B t)
  have hF : ContinuousAt F 0 := hInv.neg.mul (hB.mul hB)
  have hFzero : F 0 * H = (-(1 / 2 : ℝ)) • H := by
    simp [F, hBzero, hInvOne, ← neg_smul]
  have hLimit := (hF.tendsto.mono_left nhdsWithin_le_nhds).mul hG.tendsto_slope
  rw [hFzero] at hLimit
  apply hasDerivAt_iff_tendsto_slope.mpr
  apply hLimit.congr'
  filter_upwards [hpos.filter_mono (nhdsWithin_le_nhds : 𝓝[≠] (0 : ℝ) ≤ 𝓝 0)] with t ht
  have hSquare : B t * B t * G t = 1 := symmetricFrameMatrix_mul_self_mul ht
  have hFactor : (B t + 1) * (B t - 1) = -(B t * B t) * (G t - 1) := by
    have hLeft : (B t + 1) * (B t - 1) = B t * B t - 1 := by noncomm_ring
    rw [hLeft, neg_mul, mul_sub, hSquare, mul_one, neg_sub]
  have hUnit : IsUnit (B t + 1).det :=
    (B t + 1).isUnit_iff_isUnit_det.mp
      (((symmetricFrameMatrix_spec (G t) ht).2.1).add Matrix.PosDef.one).isUnit
  have hSub : B t - 1 = F t * (G t - 1) := calc
    _ = (B t + 1)⁻¹ * ((B t + 1) * (B t - 1)) :=
      (Matrix.nonsing_inv_mul_cancel_left _ _ hUnit).symm
    _ = _ := by simp [hFactor, F, mul_assoc]
  change F t * slope G 0 t = slope B 0 t
  rw [slope_def_module, slope_def_module, hzero, hBzero, hSub, Matrix.mul_smul]

end SmoothPoincare.Master3.RealTime
