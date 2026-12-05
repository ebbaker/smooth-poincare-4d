import DifferentialGeometry.Analysis.Integration.DivergenceTheorem.Green.Identities
import DifferentialGeometry.Geometry.Connection.ChartBridge.Scalar.Laplacian
import DifferentialGeometry.Geometry.Curvature.Bochner.Scalar.TensorFormula
import DifferentialGeometry.Geometry.Operator.LaplacianRegularity
import DifferentialGeometry.Topology.Manifold.ClosedOriented

/-! # Integrated quadratic and cubic conformal Euler terms

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. Bounded F3-CHI-E01 revision 3, configured gpt-6.2-sol / ultra.
Independent serving telemetry is unavailable. Input `7ec81814aea7`, Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.

The two integrals are the quadratic and cubic terms of the conformal Euler
comparison used in NMS `eq:profile-cgb` and Master 3 §7.2. All terms use the
background metric, its Levi-Civita connection and its Riemannian measure.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.DivergenceTheorem DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Tensor0SBundle DifferentialGeometry.Topology MeasureTheory
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3

universe u

variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓡 4
local notation "dV" => riemannianVolumeMeasure I₄ M.Carrier

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/-- The quadratic part `Δu² - |Hess u|² - Ric(grad u, grad u)`. -/
def conformalEulerQuadratic (b : SmoothRiemannianMetric I₄ M.Carrier)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (x : M.Carrier) : ℝ :=
  laplacian (LeviCivita b) b u x ^ 2 - normSq0S b x 2 (hessTensorAt b u x) -
    metricRicciAt b x (vec2 (gradientFun b u x) (gradientFun b u x))

/-- The cubic part `|grad u|² Δu + 2 Hess u(grad u, grad u)`. -/
def conformalEulerCubic (b : SmoothRiemannianMetric I₄ M.Carrier)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (x : M.Carrier) : ℝ :=
  normGradSqFun b u x * laplacian (LeviCivita b) b u x +
    2 * hessTensorAt b u x (vec2 (gradientFun b u x) (gradientFun b u x))

private theorem hessianSec_metricCov_eq_hessTensorAt
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (x : M.Carrier) : hessianSec (metricCov b) (metricCov_smooth b) u u.contMDiff x =
      hessTensorAt b u x := by
  ext a
  have ha : a = vec2 (a 0) (a 1) := by
    funext i
    fin_cases i <;> rfl
  rw [ha, hessTensorAt_apply, hessFun_eq_cov_grad b u.contMDiff]
  exact hessSec_inner_cov (metricCov b) (metricCov_smooth b) b
    (LeviCivita_isMetricCompatible b) u u.contMDiff x _ _

/-- Bochner rewrites the quadratic coefficient into a scalar Laplacian,
a gradient pairing and the square of the Laplacian of `u`. -/
theorem conformalEulerQuadratic_eq_bochner
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (x : M.Carrier) :
    conformalEulerQuadratic b u x =
      laplacian (LeviCivita b) b u x ^ 2 -
        (1 / 2 : ℝ) * laplacian (LeviCivita b) b (normGradSqFun b u) x +
        b.inner x (gradientFun b (laplacian (LeviCivita b) b u) x) (gradientFun b u x) := by
  have hq : (fun y => b.inner y (gradientFun b u y) (gradientFun b u y)) =
      normGradSqFun b u := by
    funext y
    rw [normGradSqFun_def, gradient_eq_gradFun]
  have h := laplacian_gradient_norm_sq_eq b u.contMDiff x
  rw [hq, hessianSec_metricCov_eq_hessTensorAt b u x] at h
  change laplacian (LeviCivita b) b (normGradSqFun b u) x =
    2 * normSq0S b x 2 (hessTensorAt b u x) +
    2 * metricRicciAt b x (vec2 (gradientFun b u x) (gradientFun b u x)) +
    2 * b.inner x (gradientFun b u x) (gradientFun b (laplacian (LeviCivita b) b u) x) at h
  rw [b.symm x (gradientFun b u x) (gradientFun b (laplacian (LeviCivita b) b u) x)] at h
  unfold conformalEulerQuadratic
  linarith only [h]

private theorem continuous_gradient_laplace_pairing
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    Continuous (fun x => b.inner x (gradientFun b (laplacian (LeviCivita b) b u) x)
      (gradientFun b u x)) := by
  let l : C^∞⟮I₄, M.Carrier; ℝ⟯ :=
    ⟨_, contMDiff_laplacian_leviCivita b u.contMDiff⟩
  rw [show (fun x => b.inner x (gradientFun b (laplacian (LeviCivita b) b u) x)
      (gradientFun b u x)) = fun x => b.inner x (gradG b l x) (gradG b u x) from by
    funext x
    simp only [gradient_eq_gradFun, grad_g_apply]
    rfl]
  exact (contMDiff_g_inner_of_smooth_sections b (gradG b l) (gradG b u)).continuous

theorem conformalEulerQuadratic_continuous
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    Continuous (conformalEulerQuadratic b u) := by
  rw [funext (conformalEulerQuadratic_eq_bochner b u)]
  exact (((contMDiff_laplacian_leviCivita b u.contMDiff).continuous.pow 2).sub
    (continuous_const.mul (contMDiff_laplacian_leviCivita b
      (normGradSqFun_contMDiff b u.contMDiff)).continuous)).add
    (continuous_gradient_laplace_pairing b u)

theorem integrable_conformalEulerQuadratic
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    Integrable (conformalEulerQuadratic b u) (dV b) := by
  let : IsFiniteMeasureOnCompacts (dV b) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b
  exact (conformalEulerQuadratic_continuous b u).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

/-- On the closed carrier the quadratic term vanishes in the actual
background volume by Bochner and Green's first identity. -/
theorem integral_conformalEulerQuadratic_eq_zero
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    ∫ x, conformalEulerQuadratic b u x ∂dV b = 0 := by
  let l := laplacian (LeviCivita b) b u
  let q := normGradSqFun b u
  let lq := laplacian (LeviCivita b) b q
  let cross := fun x => b.inner x (gradientFun b l x) (gradientFun b u x)
  have hl := contMDiff_laplacian_leviCivita b u.contMDiff
  have hq := normGradSqFun_contMDiff b u.contMDiff
  have hzero : ∫ x, lq x ∂dV b = 0 := by
    have heq : lq = ΔG b ⟨q, hq⟩ := funext (laplacian_levi_eq b hq)
    rw [heq]
    exact integral_divergence_eq_zero_of_compact b (gradG b ⟨q, hq⟩)
  have hgreen : (∫ x, cross x ∂dV b) = - ∫ x, l x ^ 2 ∂dV b := by
    have h := green_first_integral_inner_grad_eq_neg_integral_smul_laplacian b
      hl u.contMDiff (HasCompactSupport.of_compactSpace _)
    change (∫ x, b.inner x (gradFun b l x) (gradFun b u x) ∂dV b) =
      -∫ x, l x * ΔG b u x ∂dV b at h
    have heq : ΔG b u = l := (funext (laplacian_levi_eq b u.contMDiff)).symm
    rw [heq] at h
    simpa only [cross, gradient_eq_gradFun, pow_two] using h
  let : IsFiniteMeasureOnCompacts (dV b) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b
  have hL : Integrable (fun x => l x ^ 2) (dV b) :=
    (hl.continuous.pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hLq : Integrable lq (dV b) :=
    (contMDiff_laplacian_leviCivita b hq).continuous.integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hCross : Integrable cross (dV b) :=
    (continuous_gradient_laplace_pairing b u).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hEq : conformalEulerQuadratic b u = fun x => l x ^ 2 -
      (1 / 2 : ℝ) * lq x + cross x :=
    funext (conformalEulerQuadratic_eq_bochner b u)
  have hHalf := hLq.const_mul (1 / 2 : ℝ)
  have hAdd := integral_add (hL.sub hHalf) hCross
  simp only [Pi.sub_apply] at hAdd
  rw [hEq, hAdd, integral_sub hL hHalf, integral_const_mul, hzero, hgreen]
  ring

/-- The cubic term is the divergence of `|grad u|² grad u`. -/
theorem conformalEulerCubic_eq_divergence
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (x : M.Carrier) :
    conformalEulerCubic b u x =
      divergenceG b (smoothSmul (normGradSqFun b u) (normGradSqFun_contMDiff b u.contMDiff)
        (gradG b u)) x := by
  have hq := normGradSqFun_contMDiff b u.contMDiff
  rw [divergence_g_smoothSmul b (normGradSqFun b u) hq, conformalEulerCubic,
    laplacian_levi_eq b u.contMDiff x, hessTensorAt_apply, hessFun_eq_cov_grad b u.contMDiff x]
  have h := mvfderiv_inner_self b (gradG b u).contMDiff x (gradFun b u x)
  exact congrArg (fun y => normGradSqFun b u x * ΔG b u x + y) h.symm

theorem conformalEulerCubic_continuous
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    Continuous (conformalEulerCubic b u) := by
  rw [funext (conformalEulerCubic_eq_divergence b u)]
  exact (divergence_g_contMDiff b _).continuous

theorem integrable_conformalEulerCubic
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    Integrable (conformalEulerCubic b u) (dV b) := by
  let : IsFiniteMeasureOnCompacts (dV b) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b
  exact (conformalEulerCubic_continuous b u).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

/-- On the closed carrier the cubic term integrates to zero. -/
theorem integral_conformalEulerCubic_eq_zero
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    ∫ x, conformalEulerCubic b u x ∂dV b = 0 := by
  simp_rw [conformalEulerCubic_eq_divergence b u]
  exact integral_divergence_eq_zero_of_compact b _

end SmoothPoincare.Master3
