import SmoothPoincare.Master3.ConformalEulerComparison
import SmoothPoincare.Master3.ConformalEulerBochner
import SmoothPoincare.Master3.ConformalEulerContractions
import SmoothPoincare.Master3.ConformalEulerEinstein
import SmoothPoincare.Master3.NormalizedConformalTrial

/-!
# Closed conformal Euler comparison and physical curvature cost

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex,
lead gpt-6.2-astra / ultra and bounded gpt-6.2-sol / ultra coefficients.
F3-CHI-E01, checkout 7ec81814aea7 and the set 03 pins. The closed-carrier
comparison in NMS `eq:profile-cgb` follows from contracted Bianchi, Bochner
and integration by parts. Each physical integral uses its own metric volume.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Tensor0SBundle
  DifferentialGeometry.Topology FirstOrderTwistor MeasureTheory

open scoped Manifold ContDiff

namespace SmoothPoincare.Master3

universe u
variable {M : ConnectedClosedOrientedManifold.{u} 4}
local notation "I₄" => 𝓡 4
local notation "dV" => riemannianVolumeMeasure I₄ M.Carrier
private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/-- Conformal invariance of the integral of the actual four-dimensional Euler
density on this closed carrier, with no volume restriction on either metric. -/
theorem integral_intrinsicEulerDensity_conformal
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯) :
    (∫ x, intrinsicEulerDensity (conformalMetric b u) x ∂dV (conformalMetric b u)) =
      ∫ x, intrinsicEulerDensity b x ∂dV b := by
  let g := conformalMetric b u
  let E := fun x => 2 * inner0S b x 2 (metricRicciAt b x)
    (hessianSec (metricCov b) (metricCov_smooth b) u u.contMDiff x) -
    metricScalarAt b x * laplacian (LeviCivita b) b u x
  let Q := conformalEulerQuadratic b u
  let T := conformalEulerCubic b u
  let : IsFiniteMeasureOnCompacts (dV b) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b
  have hBase := (continuous_intrinsicEulerDensity b).integrable_of_hasCompactSupport
    (μ := dV b) (HasCompactSupport.of_compactSpace _)
  have hE : Integrable E (dV b) := integrable_conformalEuler_einsteinHessian b u
  have hQ : Integrable (fun x => 2 * Q x) (dV b) :=
    (integrable_conformalEulerQuadratic b u).const_mul 2
  have hT : Integrable (fun x => 2 * T x) (dV b) :=
    (integrable_conformalEulerCubic b u).const_mul 2
  have heq (x : M.Carrier) : Real.exp (4 * u x) * intrinsicEulerDensity g x =
      intrinsicEulerDensity b x + ((E x + 2 * Q x) + 2 * T x) := by
    have h : Real.exp (4 * u x) * intrinsicEulerDensity g x - intrinsicEulerDensity b x =
        (E x + 2 * Q x) + 2 * T x := intrinsicEulerDensity_conformal_eq_polynomial b u x
    linarith only [h]
  rw [integral_conformalMetric_eq_integral_smul_exp, M.orientation.dimension_eq, Nat.cast_ofNat]
  change (∫ x, Real.exp (4 * u x) * intrinsicEulerDensity g x ∂dV b) = _
  simp_rw [heq]
  have h1 := integral_add hBase ((hE.add hQ).add hT)
  have h2 := integral_add (hE.add hQ) hT
  simp only [Pi.add_apply] at h1 h2
  rw [h1, h2, integral_add hE hQ, integral_const_mul, integral_const_mul,
    show (∫ x, E x ∂dV b) = 0 from integral_conformalEuler_einsteinHessian_eq_zero b u,
    show (∫ x, Q x ∂dV b) = 0 from integral_conformalEulerQuadratic_eq_zero b u,
    show (∫ x, T x ∂dV b) = 0 from integral_conformalEulerCubic_eq_zero b u]
  ring

/-- The scalar polynomial gives the difference of physical Ricci costs at
two normalized metrics related by a smooth logarithmic factor. -/
theorem conformalRicciCostDifference_log_closed (b g : NormalizedMetric M)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (hg : g.val = conformalMetric b.val u) :
    12 * (traceFreeRicciCost g - traceFreeRicciCost b) =
      ∫ x, (conformalCoreScalarPolynomial b.val u 1 x ^ 2 - metricScalarAt b.val x ^ 2)
        ∂dV b.val := by
  apply conformalRicciCostDifference_log b g u hg
  rw [hg]
  exact integral_intrinsicEulerDensity_conformal b.val u

/-- Scalar-square subtraction in the two actual metric volumes. -/
theorem conformalRicciCostDifference_scalarIntegrals (b g : NormalizedMetric M)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (hg : g.val = conformalMetric b.val u) :
    12 * (traceFreeRicciCost g - traceFreeRicciCost b) =
      (∫ x, metricScalarAt g.val x ^ 2 ∂dV g.val) -
        ∫ x, metricScalarAt b.val x ^ 2 ∂dV b.val := by
  have hScalar : (∫ x, metricScalarAt g.val x ^ 2 ∂dV g.val) =
      (∫ x, conformalCoreScalarPolynomial b.val u 1 x ^ 2 ∂dV b.val) := by
    simpa only [conformalCoreScalarCost, one_smul, Measure.restrict_univ, ← hg] using
      conformalCore_scalarCost_eq b.val u 1 MeasurableSet.univ
  have hpoly (x : M.Carrier) : conformalCoreScalarPolynomial b.val u 1 x =
      Real.exp (2 * u x) * metricScalarAt g.val x := by
    have h := conformalCore_scalar_quadratic b.val u x 1
    rw [one_smul, ← hg] at h
    change metricScalarAt g.val x = Real.exp (-(2 * (1 * u x))) *
      conformalCoreScalarPolynomial b.val u 1 x at h
    rw [one_mul] at h
    rw [h, ← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]
  have hpc : Continuous (conformalCoreScalarPolynomial b.val u 1) := by
    rw [funext hpoly]
    exact (Real.continuous_exp.comp (continuous_const.mul u.contMDiff.continuous)).mul
      (metricScalar_smooth g.val).continuous
  let : IsFiniteMeasureOnCompacts (dV b.val) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b.val
  have hi := (hpc.pow 2).integrable_of_hasCompactSupport (μ := dV b.val)
    (HasCompactSupport.of_compactSpace _)
  have hj := ((metricScalar_smooth b.val).continuous.pow 2).integrable_of_hasCompactSupport
    (μ := dV b.val) (HasCompactSupport.of_compactSpace _)
  rw [conformalRicciCostDifference_log_closed b g u hg, hScalar]
  exact integral_sub hi hj

/-- Physical subtraction for a positive conformal factor with arbitrary
positive constant normalization. The scalar term is integrated on the background. -/
theorem conformalRicciCostDifference_closed (b g : NormalizedMetric M)
    (f : C^∞⟮I₄, M.Carrier; ℝ⟯) (hf : ∀ x, 0 < f x) {A : ℝ} (hA : 0 < A)
    (hg : ∀ x (v w : TangentSpace I₄ x), g.val.inner x v w = (A * f x) ^ 2 * b.val.inner x v w) :
    12 * (traceFreeRicciCost g - traceFreeRicciCost b) =
      ∫ x, ((metricScalarAt b.val x - 6 * laplacian (LeviCivita b.val) b.val f x / f x) ^ 2 -
        metricScalarAt b.val x ^ 2) ∂dV b.val := by
  let u : C^∞⟮I₄, M.Carrier; ℝ⟯ := ⟨fun x => Real.log (A * f x), fun x =>
    (Real.contDiffAt_log.2 (mul_pos hA (hf x)).ne').contMDiffAt.comp x
      (contMDiffAt_const.mul f.contMDiff.contMDiffAt)⟩
  have hExp (x : M.Carrier) : Real.exp (u x) = A * f x := Real.exp_log (mul_pos hA (hf x))
  have hMetric : g.val = conformalMetric b.val u := by
    apply SmoothRiemannianMetric.ext_inner
    intro x v w
    rw [hg, conformalMetric_inner, ← hExp x, ← Real.exp_nat_mul]
    norm_num
  apply conformalRicciCostDifference b g f hf hA hg
  rw [hMetric]
  exact integral_intrinsicEulerDensity_conformal b.val u

/-- The physical cost of the actual cut-off metric at every positive scale. -/
theorem normalChartTrialMetric_costDifference (b : NormalizedMetric M)
    (p : M.Carrier) {r : ℝ} (hr : 0 < r) :
    let f := smoothNormalChartTrialFactor b p hr
    12 * (traceFreeRicciCost (normalChartTrialMetric b p hr) - traceFreeRicciCost b) =
      ∫ x, ((metricScalarAt b.val x - 6 * laplacian (LeviCivita b.val) b.val f x / f x) ^ 2 -
        metricScalarAt b.val x ^ 2) ∂dV b.val := by
  let f := smoothNormalChartTrialFactor b p hr
  have hf (x : M.Carrier) : 0 < f x := zero_lt_one.trans_le (normalChartTrialFactor_ge_one b p hr x)
  exact conformalRicciCostDifference_closed b (normalChartTrialMetric b p hr) f hf
    (conformalTrialNormalizer_pos b f hf) (normalChartTrialMetric_inner b p hr)

end SmoothPoincare.Master3
