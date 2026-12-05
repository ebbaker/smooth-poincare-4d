import SmoothPoincare.Master3.NormalizedMetricSpinor
import DifferentialGeometry.Analysis.Elliptic.ConnectionLaplacian.IntegrationByParts.WeightedDivergence
import DifferentialGeometry.Analysis.Integration.DivergenceTheorem.Green.Identities
import DifferentialGeometry.Geometry.Curvature.Bochner.Scalar.Basic
import DifferentialGeometry.Geometry.Operator.Laplacian.LeviCivitaIdentification
import DifferentialGeometry.Geometry.Operator.Laplacian.TensorInner

/-! # The integrated Einstein–Hessian coefficient of the conformal Euler change

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
F3-CHI-E01 revision 3 at `7ec81814aea7`, manuscript edition `d47e08f55576`.
The issue specifies gpt-6.2-sol / ultra. The background connection is
Levi–Civita and the scalar Laplacian is `div grad`. Contracted Bianchi uses
the actual Ricci tensor with divergence equal to one half of `dR`.
-/

set_option autoImplicit false
noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Analysis.Elliptic
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Curvature
  DifferentialGeometry.Geometry.Operator DifferentialGeometry.Integral.DivergenceTheorem
  DifferentialGeometry.Integral.Measure DifferentialGeometry.PDE.RicciFlow
  DifferentialGeometry.Tensor.RSTensor DifferentialGeometry.Tensor0SBundle
  DifferentialGeometry.Topology MeasureTheory
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3

universe u

variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "I₄" => 𝓡 4

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

local notation "dV" => riemannianVolumeMeasure I₄ M.Carrier

private theorem covDiv0SField_metricRicci (b : SmoothRiemannianMetric I₄ M.Carrier)
    (x : M.Carrier) :
    covDiv0SField b (s := 1) (metricRicci b) x =
      (1/2 : ℝ) • differential1FormFun (metricScalarAt b) x := by
  apply tensor0SSpace_ext
  intro v
  have hv : (fun _ : Fin 1 => v 0) = v := by
    funext i
    fin_cases i
    rfl
  have h := metricRicci_divergence b x (v 0)
  rw [hv] at h
  rw [covDiv0SField, metricTraceFirstTwoField_apply, metricTraceFirstTwo0STensor_apply]
  exact h

private theorem integrable_einsteinHessian_terms
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    Integrable (fun x => inner0S b x 2 (metricRicciAt b x)
      (hessianSec (metricCov b) (metricCov_smooth b) u u.contMDiff x)) (dV b) ∧
    Integrable (fun x => metricScalarAt b x * laplacian (LeviCivita b) b u x) (dV b) := by
  let : IsFiniteMeasureOnCompacts (dV b) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b
  constructor
  · simp_rw [← metricRicci_apply]
    exact (inner0S_contMDiff b (metricRicci b) (hessianSec (metricCov b) (metricCov_smooth b) u
      u.contMDiff)).continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  · simp_rw [laplacian_levi_eq b u.contMDiff]
    exact ((metricScalar_smooth b).continuous.mul (Δ_g_contMDiff b u).continuous)
      |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

/-- Integrability of the Einstein–Hessian coefficient in the background volume. -/
theorem integrable_conformalEuler_einsteinHessian
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    Integrable (fun x => 2 * inner0S b x 2 (metricRicciAt b x)
      (hessianSec (metricCov b) (metricCov_smooth b) u u.contMDiff x) -
      metricScalarAt b x * laplacian (LeviCivita b) b u x) (dV b) := by
  obtain ⟨hPair, hProduct⟩ := integrable_einsteinHessian_terms b u
  exact (hPair.const_mul 2).sub hProduct

/-- The term linear in the Hessian in the physical conformal Euler change
integrates to zero against the background Riemannian measure. -/
theorem integral_conformalEuler_einsteinHessian_eq_zero
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    (∫ x, (2 * inner0S b x 2 (metricRicciAt b x)
        (hessianSec (metricCov b) (metricCov_smooth b) u u.contMDiff x) -
        metricScalarAt b x * laplacian (LeviCivita b) b u x) ∂dV b) = 0 := by
  let R := metricScalarAt b
  let H := hessianSec (metricCov b) (metricCov_smooth b) u u.contMDiff
  let χ : C^∞⟮I₄, M.Carrier; ℝ⟯ := .const 1
  have htensor := integral_weighted_covDiv0SField_eq_neg_metricNabla0S_of_hasCompactSupport
    b 1 χ (HasCompactSupport.of_compactSpace _) (duSec u u.contMDiff) (metricRicci b)
  dsimp only at htensor
  have hχ (x : M.Carrier) : mvfderiv I₄ (χ : M.Carrier → ℝ) x = 0 :=
    mvfderiv_const 1
  have hzero (x : M.Carrier) : inner0S b x 2 0 (metricRicci b x) = 0 := by
    simpa only [zero_smul, zero_mul] using
      (inner0S_smul_left b x 2 0 0 (metricRicci b x))
  simp only [show ∀ x : M.Carrier, χ x = 1 from fun _ => rfl, one_mul, hχ,
    ContinuousLinearMap.zero_smulRight, map_zero, TensorRSSpace.zero_apply, hzero,
    integral_zero, sub_zero] at htensor
  have hBianchi (x : M.Carrier) :
      inner0S b x 1 (covDiv0SField b (s := 1) (metricRicci b) x) (duSec u u.contMDiff x) =
        (1/2 : ℝ) * b.inner x (gradientFun b R x) (gradientFun b u x) := by
    rw [covDiv0SField_metricRicci b x, duSec_apply, inner0S_smul_left,
      inner0S_differential1FormFun_pair_eq_grad_inner]
  have hHessian (x : M.Carrier) :
      inner0S b x 2 (metricNabla0S b (duSec u u.contMDiff) x) (metricRicci b x) =
        inner0S b x 2 (metricRicciAt b x) (H x) := by
    rw [← metricRicci_apply]
    exact inner0S_symm b x _ _
  rw [integral_congr_ae (ae_of_all _ hBianchi), integral_const_mul,
    integral_congr_ae (ae_of_all _ hHessian)] at htensor
  have hscalar := green_first_integral_inner_grad_eq_neg_integral_smul_laplacian b
    (metricScalar_smooth b) u.contMDiff (HasCompactSupport.of_compactSpace _)
  have hgreen : (∫ x, b.inner x (gradientFun b R x) (gradientFun b u x) ∂dV b) =
      -∫ x, R x * laplacian (LeviCivita b) b u x ∂dV b := by
    rw [show (fun x => R x * laplacian (LeviCivita b) b u x) = fun x => R x * ΔG b u x from
      funext fun x => congrArg (R x * ·) (laplacian_levi_eq b u.contMDiff x)]
    exact hscalar
  rw [hgreen] at htensor
  obtain ⟨hPair, hProduct⟩ := integrable_einsteinHessian_terms b u
  rw [integral_sub (hPair.const_mul 2) hProduct, integral_const_mul]
  linarith only [htensor]

end SmoothPoincare.Master3
