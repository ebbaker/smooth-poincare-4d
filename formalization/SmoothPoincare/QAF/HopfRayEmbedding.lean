import SmoothPoincare.QAF.HopfRayDensity
import SmoothPoincare.QAF.HopfRayScale
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-! # The global ray embedding extending the measured ball

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/
noncomputable section
open DifferentialGeometry Filter Manifold Metric Set Topology
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold
namespace SmoothPoincare.QAF

/-- The radial derivative of the target radius along a fixed direction. -/
theorem hasDerivAt_hopfRayRadius {a : PoleModel → ℝ} (ha : ContDiff ℝ ∞ a)
    (x : PoleModel) (r : ℝ) :
    HasDerivAt (fun t : ℝ => t*a (t • x))
      (a (r • x) + fderiv ℝ a (r • x) (r • x)) r := by
  have hd : HasDerivAt (fun t : ℝ => a (t • x)) (fderiv ℝ a (r • x) x) r := by
    have hp : HasDerivAt (fun t : ℝ => t • x) x r := by
      simpa using (hasDerivAt_id r).smul_const x
    exact ((ha.differentiable (by simp) _).hasFDerivAt.comp_hasDerivAt r hp)
  have hm := (hasDerivAt_id r).mul hd
  change HasDerivAt (fun t : ℝ => t * a (t • x)) (1 * a (r • x) + r * fderiv ℝ a (r • x) x) r at hm
  simpa only [one_mul, map_smul, smul_eq_mul] using hm

theorem isOpenEmbedding_hopfRayMap {a : PoleModel → ℝ} (ha : ContDiff ℝ ∞ a)
    (hp : ∀ x, 0 < a x) (hd : ∀ x, 0 ≤ fderiv ℝ a x x) :
    IsOpenEmbedding (hopfRayMap a) := by
  have hm (x : PoleModel) : StrictMono (fun t : ℝ => t*a (t • x)) := by
    apply strictMono_of_deriv_pos
    intro r
    rw [(hasDerivAt_hopfRayRadius ha x r).deriv]
    exact add_pos_of_pos_of_nonneg (hp _) (hd _)
  have hi : Function.Injective (hopfRayMap a) := by
    intro x y h
    change a x • x = a y • y at h
    have hy : y = (a x / a y) • x := by
      rw [div_eq_inv_mul, mul_smul, h, inv_smul_smul₀ (hp y).ne']
    have hr : a x/a y = 1 := (hm x).injective (by
      rw [← hy, one_smul, one_mul, div_mul_cancel₀ _ (hp y).ne'])
    simpa [hr] using hy.symm
  have hder (x : PoleModel) : (fderiv ℝ (hopfRayMap a) x).toLinearMap.det ≠ 0 := by
    rw [det_fderiv_hopfRayMap (ha.differentiable (by simp) x)]
    exact (mul_pos (pow_pos (hp x) _) (add_pos_of_pos_of_nonneg (hp x) (hd x))).ne'
  let L (x : PoleModel) := ((fderiv ℝ (hopfRayMap a) x).toLinearMap.equivOfDetNeZero (hder x)).toContinuousLinearEquiv
  have hopen : IsOpenMap (hopfRayMap a) := by
    apply isOpenMap_of_hasStrictFDerivAt_equiv (f' := L)
    intro x
    have hh := (contDiff_hopfRayMap ha).contDiffAt (x := x)
    apply hh.hasStrictFDerivAt' _ (by simp)
    exact (hh.differentiableAt (by simp)).hasFDerivAt
  exact isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr ⟨(contDiff_hopfRayMap ha).continuous,hi,hopen⟩

end SmoothPoincare.QAF
