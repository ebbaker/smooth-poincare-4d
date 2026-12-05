import SmoothPoincare.Master3.ConformalEulerPolynomial
import DifferentialGeometry.Geometry.Metric.RicciSoliton.TensorForm
import DifferentialGeometry.Geometry.Metric.TensorInner.FiberMetric.Tensor0SMetricCongr

/-!
# Intrinsic contractions in the conformal Euler polynomial

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. F3-CHI-E01 revision 4, checkout `7ec81814aea7`, manuscript
source `d47e08f55576`. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49` and
DifferentialGeometry `788efe978944`.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Tensor0SBundle DifferentialGeometry.Topology FirstOrderTwistor
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3

universe u

variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "I₄" => 𝓡 4

private theorem inner0S_two_eq_frame (b : SmoothRiemannianMetric I₄ M.Carrier)
    (x : M.Carrier) (f : OrientedOrthonormalFrameAt b M.orientation x)
    (A B : Tensor0SSpace 2 I₄ x) :
    inner0S b x 2 A B = ∑ i, ∑ j, A (vec2 (f.basis i) (f.basis j)) *
      B (vec2 (f.basis i) (f.basis j)) := by
  have hinv := metricInverseInBasis_identity_of_orthonormal b f.basis f.orthonormal
  rw [inner0S_identity_eq_sum b x 2 f.basis hinv A B, sum_fin_two_fun]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  have hs : (fun k : Fin 2 => f.basis (if k = 0 then i else j)) =
      vec2 (f.basis i) (f.basis j) := by
    funext k
    fin_cases k <;> rfl
  rw [component0S_apply, component0S_apply, hs]

private theorem tensor_apply_gradient_eq_frame (b : SmoothRiemannianMetric I₄ M.Carrier)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (x : M.Carrier)
    (f : OrientedOrthonormalFrameAt b M.orientation x) (A : Tensor0SSpace 2 I₄ x) :
    let p := gradientFun b u x
    let d := fun i => mvfderiv I₄ (u : M.Carrier → ℝ) x (f.basis i)
    A (vec2 p p) = ∑ i, ∑ j, A (vec2 (f.basis i) (f.basis j)) * d i * d j := by
  intro p d
  have hinv := metricInverseInBasis_identity_of_orthonormal b f.basis f.orthonormal
  have hd (i : Fin 4) : f.basis.repr p i = d i := by
    rw [basis_repr_eq_sum_inv_inner b x f.basis _ hinv p i]
    rw [← show b.inner x p (f.basis i) = d i from inner_gradientFun b u x (f.basis i)]
    simp [identityInvMetric, diagonalInvMetric]
  rw [tensor0S_apply_eq_sum f.basis A (vec2 p p), sum_fin_two_fun]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  have hs : (fun k : Fin 2 => f.basis (if k = 0 then i else j)) =
      vec2 (f.basis i) (f.basis j) := by
    funext k
    fin_cases k <;> rfl
  rw [component0S_apply, hs, Fin.prod_univ_two]
  simp [vec2, Module.Basis.coord_apply, hd, mul_assoc]

/-- The exact physical Euler density of `exp (2*u) b` against the background
volume, minus the original density. All contractions on the right use `b`. -/
theorem intrinsicEulerDensity_conformal_eq_polynomial
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (x : M.Carrier) :
    let p := gradientFun b u x
    let q := normGradSqFun b u x
    let l := laplacian (LeviCivita b) b u x
    let H := hessTensorAt b u x
    let Hs := hessianSec (metricCov b) (metricCov_smooth b) u u.contMDiff x
    Real.exp (4 * u x) * intrinsicEulerDensity (conformalMetric b u) x - intrinsicEulerDensity b x =
      (2 * inner0S b x 2 (metricRicciAt b x) Hs - metricScalarAt b x * l) +
        2 * (l ^ 2 - normSq0S b x 2 H - metricRicciAt b x (vec2 p p)) +
        2 * (q * l + 2 * H (vec2 p p)) := by
  classical
  intro p q l H Hs
  let f := orientedOrthonormalFrameAt b M.orientation x
  let R := metricScalarAt b x
  let r := fun i j => ricciTensor b x (f.basis i) (f.basis j)
  let h := fun i j => hessFun b u x (f.basis i) (f.basis j)
  let d := fun i => mvfderiv I₄ (u : M.Carrier → ℝ) x (f.basis i)
  have hMetric (i j : Fin 4) : metricTensor0S b x (vec2 (f.basis i) (f.basis j)) =
      if i = j then 1 else 0 := by
    rw [metricTensor0S_apply]
    exact f.orthonormal i j
  have hTrace : inner0S b x 2 (metricTensor0S b x) Hs = l := by
    rw [inner0S_two_eq_frame b x f]
    simp only [hMetric, Hs, hessianSec_metricCov_eq_hessFun b u.contMDiff]
    simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
    exact (laplacian_eq_sum_hessFun b u u.contMDiff x f.basis f.orthonormal).symm
  have hEinstein :
      2 * (∑ i, ∑ j, (r i j - R / 2 * (if i = j then 1 else 0)) * h i j) =
        2 * inner0S b x 2 (metricRicciAt b x) Hs - R * l := by
    have hPair := inner0S_two_eq_frame b x f
      (metricRicciAt b x - (R / 2) • metricTensor0S b x) Hs
    rw [inner0S_sub_left, inner0S_smul_left, hTrace] at hPair
    simp only [Tensor0SSpace.sub_apply, Tensor0SSpace.smul_apply, smul_eq_mul,
      metricRicciAt_apply_eq_ricciTensor, hMetric, Hs,
      hessianSec_metricCov_eq_hessFun b u.contMDiff] at hPair
    rw [← hPair]
    ring
  have hSq : normSq0S b x 2 H = ∑ i, ∑ j, h i j ^ 2 := by
    rw [normSq0S_eq_inner, inner0S_two_eq_frame b x f]
    simp only [H, h, hessTensorAt_apply, pow_two]
  have hRicGrad : metricRicciAt b x (vec2 p p) = ∑ i, ∑ j, r i j * d i * d j := by
    simpa only [p, r, d, metricRicciAt_apply_eq_ricciTensor] using
      tensor_apply_gradient_eq_frame b u x f (metricRicciAt b x)
  have hHessGrad : H (vec2 p p) = ∑ i, ∑ j, h i j * d i * d j := by
    simpa only [p, H, h, d, hessTensorAt_apply] using
      tensor_apply_gradient_eq_frame b u x f H
  have hFrame := intrinsicEulerDensity_conformal_eq_framePolynomial b u x f
  dsimp only at hFrame
  rw [hEinstein, ← hSq, ← hRicGrad, ← hHessGrad] at hFrame
  rw [hFrame]
  ring

end SmoothPoincare.Master3
