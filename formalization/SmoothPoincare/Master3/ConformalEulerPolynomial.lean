import SmoothPoincare.Master3.ConformalRicciCost
import DifferentialGeometry.Geometry.Metric.Conformal.Curvature
import DifferentialGeometry.Geometry.Operator.OrthonormalTrace
import DifferentialGeometry.Geometry.Curvature.Naturality.Pullback.LocalCross

/-!
# The pointwise conformal Euler polynomial

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. F3-CHI-E01 revision 2, checkout `7ec81814aea7`, manuscript
source `d47e08f55576`. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49` and
DifferentialGeometry `788efe978944`. The normalization is the one in NMS
`eq:profile-cgb` and Chang–Gursky–Yang (0.4), Remark 2.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Tensor0SBundle DifferentialGeometry.Topology
  FirstOrderTwistor SectionsAndConnections
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3

universe u

variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "I₄" => 𝓡 4

private def entrySquare (A : Fin 4 → Fin 4 → ℝ) : ℝ := ∑ i, ∑ j, A i j ^ 2

private theorem frameEulerPolynomial (r H : Fin 4 → Fin 4 → ℝ) (p : Fin 4 → ℝ) :
    let R := ∑ i, r i i
    let l := ∑ i, H i i
    let q := ∑ i, p i ^ 2
    let r' := fun i j => r i j - 2 * H i j + 2 * p i * p j -
      (l + 2 * q) * (if i = j then 1 else 0)
    ((R - 6 * l - 6 * q) ^ 2 - R ^ 2) / 6 - (entrySquare r' - entrySquare r) / 2 =
      2 * (∑ i, ∑ j, (r i j - R / 2 * (if i = j then 1 else 0)) * H i j) +
        2 * (l ^ 2 - entrySquare H - (∑ i, ∑ j, r i j * p i * p j) + q * l +
          2 * (∑ i, ∑ j, H i j * p i * p j)) := by
  dsimp only [entrySquare]
  simp only [Fin.sum_univ_four]
  norm_num
  ring

private theorem ricciNormSq_eq_frame (g : SmoothRiemannianMetric I₄ M.Carrier) (x : M.Carrier)
    (f : OrientedOrthonormalFrameAt g M.orientation x) :
    normSq0S g x 2 (metricRicciAt g x) =
      entrySquare (fun i j => ricciTensor g x (f.basis i) (f.basis j)) := by
  have hinv := metricInverseInBasis_identity_of_orthonormal g f.basis f.orthonormal
  rw [normSq0S_identity_eq_sum_sq _ _ _ _ hinv, sum_fin_two_fun, entrySquare]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  have hSlots : (fun k : Fin 2 => f.basis (if k = 0 then i else j)) =
      vec2 (f.basis i) (f.basis j) := by
    funext k
    fin_cases k <;> rfl
  rw [component0S_apply, hSlots, metricRicciAt_apply_eq_ricciTensor]

private def frameWeylSquare (g : SmoothRiemannianMetric I₄ M.Carrier)
    (frame : ∀ x, OrientedOrthonormalFrameAt g M.orientation x) (x : M.Carrier) : ℝ :=
  hilbertSchmidtSq (signedCollarWeylBlock M.orientation g frame .plus x) +
    hilbertSchmidtSq (signedCollarWeylBlock M.orientation g frame .minus x)

private theorem intrinsicEulerDensity_eq_weyl_ricci_scalar
    (g : SmoothRiemannianMetric I₄ M.Carrier)
    (frame : ∀ x, OrientedOrthonormalFrameAt g M.orientation x) (x : M.Carrier) :
    intrinsicEulerDensity g x = frameWeylSquare g frame x -
      normSq0S g x 2 (metricRicciAt g x) / 2 + metricScalarAt g x ^ 2 / 6 := by
  have h := intrinsicEulerDensity_eq_modifiedChargeDensity g M.orientation frame x
  rw [← (intrinsicTerminalCharge_eq_modifiedChargeDensity g M.orientation frame x).2.1,
    intrinsicTraceFreeRicciSq_eq_ricciNormSq_sub_scalarSq] at h
  change intrinsicEulerDensity g x = frameWeylSquare g frame x + metricScalarAt g x ^ 2 / 24 -
    (normSq0S g x 2 (metricRicciAt g x) - metricScalarAt g x ^ 2 / 4) / 2 at h
  linarith only [h]

/-- The weighted Euler density difference in any actual oriented orthonormal
frame of the background. Every entry is evaluated using the background metric. -/
theorem intrinsicEulerDensity_conformal_eq_framePolynomial
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (x : M.Carrier) (f : OrientedOrthonormalFrameAt b M.orientation x) :
    let r := fun i j => ricciTensor b x (f.basis i) (f.basis j)
    let H := fun i j => hessFun b u x (f.basis i) (f.basis j)
    let p := fun i => mvfderiv I₄ (u : M.Carrier → ℝ) x (f.basis i)
    let R := metricScalarAt b x
    let l := laplacian (LeviCivita b) b u x
    let q := normGradSqFun b u x
    Real.exp (4 * u x) * intrinsicEulerDensity (conformalMetric b u) x - intrinsicEulerDensity b x =
      2 * (∑ i, ∑ j, (r i j - R / 2 * (if i = j then 1 else 0)) * H i j) +
        2 * (l ^ 2 - (∑ i, ∑ j, H i j ^ 2) - (∑ i, ∑ j, r i j * p i * p j) + q * l +
          2 * (∑ i, ∑ j, H i j * p i * p j)) := by
  classical
  intro r H p R l q
  let g := conformalMetric b u
  let f' := conformalOrientedFrameAt u f
  let frame : ∀ y, OrientedOrthonormalFrameAt b M.orientation y := orientedOrthonormalFrameAt b M.orientation
  let frame' : ∀ y, OrientedOrthonormalFrameAt g M.orientation y := fun y => conformalOrientedFrameAt u (frame y)
  let r' : Fin 4 → Fin 4 → ℝ := fun i j => r i j - 2 * H i j + 2 * p i * p j -
    (l + 2 * q) * (if i = j then 1 else 0)
  have hW : Real.exp (4 * u x) * frameWeylSquare g frame' x = frameWeylSquare b frame x := by
    simp only [g, frameWeylSquare, frame', mul_add, signedCollarWeylBlock_conformal,
      hilbertSchmidtSq_conformal_cancel]
  have hExp : Real.exp (4 * u x) * Real.exp (-(2 * u x)) ^ 2 = 1 := by
    rw [← Real.exp_nat_mul, ← Real.exp_add]
    convert Real.exp_zero using 2
    norm_num
    ring
  have hGrad : gradientFun b u = gradFun b u := funext (gradient_eq_gradFun b u)
  have hRic (i j : Fin 4) : ricciTensor g x (f.basis i) (f.basis j) = r' i j := by
    rw [ricciTensor_conformalMetric, f.orthonormal, hGrad,
      ← hessFun_eq_cov_grad b u.contMDiff x (f.basis i) (f.basis j)]
    change r i j - ((Module.finrank ℝ (EuclideanSpace ℝ (Fin 4)) : ℝ) - 2) * H i j -
      l * (if i = j then 1 else 0) + ((Module.finrank ℝ (EuclideanSpace ℝ (Fin 4)) : ℝ) - 2) *
        (p i * p j - q * (if i = j then 1 else 0)) = r' i j
    simp only [finrank_euclideanSpace_fin, Nat.cast_ofNat, r']
    ring
  have hRic' (i j : Fin 4) : ricciTensor g x (f'.basis i) (f'.basis j) =
      Real.exp (-(2 * u x)) * r' i j := by
    simp only [g, f', conformalOrientedFrameAt_basis, map_smul, smul_apply, smul_eq_mul]
    change Real.exp (-u x) * (Real.exp (-u x) * ricciTensor g x (f.basis i) (f.basis j)) = _
    rw [hRic, ← mul_assoc, ← Real.exp_add]
    congr 2
    ring
  have hRicSq : Real.exp (4 * u x) * normSq0S g x 2 (metricRicciAt g x) = entrySquare r' := by
    rw [ricciNormSq_eq_frame g x f', entrySquare, Finset.mul_sum, entrySquare]
    simp_rw [Finset.mul_sum, hRic', mul_pow, ← mul_assoc, hExp, one_mul]
  have hScalar : metricScalarAt g x = Real.exp (-(2 * u x)) * (R - 6 * l - 6 * q) := by
    simpa only [g, R, l, q, normGradSqFun, gradient_eq_gradFun, one_smul, one_mul, one_pow, mul_one] using
      conformalCore_scalar_quadratic b u x 1
  have hScalarSq : Real.exp (4 * u x) * metricScalarAt g x ^ 2 = (R - 6 * l - 6 * q) ^ 2 := by
    rw [hScalar, mul_pow, ← mul_assoc, hExp, one_mul]
  have hR : R = ∑ i, r i i := metricScalarAt_eq_orthonormal_trace b x f.basis f.orthonormal
  have hl : l = ∑ i, H i i := laplacian_eq_sum_hessFun b u u.contMDiff x f.basis f.orthonormal
  have hq : q = ∑ i, p i ^ 2 := inner_gradFun_self_eq_sum_sq b u x f.basis f.orthonormal
  calc
    _ = (Real.exp (4 * u x) * metricScalarAt g x ^ 2 - R ^ 2) / 6 -
        (Real.exp (4 * u x) * normSq0S g x 2 (metricRicciAt g x) -
          normSq0S b x 2 (metricRicciAt b x)) / 2 := by
      change Real.exp (4 * u x) * intrinsicEulerDensity g x - intrinsicEulerDensity b x = _
      rw [intrinsicEulerDensity_eq_weyl_ricci_scalar g frame',
        intrinsicEulerDensity_eq_weyl_ricci_scalar b frame]
      change _ = (Real.exp (4 * u x) * metricScalarAt g x ^ 2 - metricScalarAt b x ^ 2) / 6 - _
      rw [mul_add, mul_sub, hW]
      ring
    _ = _ := by
      rw [hScalarSq, hRicSq, ricciNormSq_eq_frame b x f]
      change ((R - 6 * l - 6 * q) ^ 2 - R ^ 2) / 6 - (entrySquare r' - entrySquare r) / 2 = _
      dsimp only [r']
      rw [hR, hl, hq]
      exact frameEulerPolynomial r H p

end SmoothPoincare.Master3
