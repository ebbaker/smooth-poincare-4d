import SmoothPoincare.Master3.NormalizedMetricSpinor
import SmoothPoincare.Variational.ConformalChiralCharges
import SmoothPoincare.Variational.ConformalCoreCosts
import DifferentialGeometry.Geometry.Operator.LaplacianExponential

/-!
# Conformal subtraction of the trace-free Ricci cost

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. F3-CHI-E01 helper gpt-6.2-sol / ultra, lead gpt-6.2-astra / ultra. This checks
NMS `eq:profile-cgb` and the curvature subtraction in Master 3 §7.2 at
source edition `d47e08f55576`, with Lean `v4.35.0-rc3`, Mathlib
`c55e6e786f49` and DifferentialGeometry `788efe978944`.

`intrinsicEulerDensity_eq_modifiedChargeDensity` uses the sum of the
two squared Weyl operator norms. This sum corresponds to a quarter of
the full four-index Weyl square in Chang–Gursky–Yang, (0.4) and Remark 2.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Tensor0SBundle
  DifferentialGeometry.Topology FirstOrderTwistor MeasureTheory SectionsAndConnections
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3

universe u

variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "I₄" => 𝓡 4

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

local notation "dV" => riemannianVolumeMeasure I₄ M.Carrier

private theorem integrable_of_continuous (g : SmoothRiemannianMetric I₄ M.Carrier)
    {d : M.Carrier → ℝ} (hd : Continuous d) : Integrable d (dV g) := by
  let : IsFiniteMeasureOnCompacts (dV g) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts g
  exact hd.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace d)

private def weylDensity (g : SmoothRiemannianMetric I₄ M.Carrier)
    (frame : ∀ x, OrientedOrthonormalFrameAt g M.orientation x) (x : M.Carrier) : ℝ :=
  hilbertSchmidtSq (signedCollarWeylBlock M.orientation g frame .plus x) +
    hilbertSchmidtSq (signedCollarWeylBlock M.orientation g frame .minus x)

private theorem integral_weylDensity_eq (g : NormalizedMetric M)
    (frame : ∀ x, OrientedOrthonormalFrameAt g.val M.orientation x) :
    (∫ x, weylDensity g.val frame x ∂dV g.val) =
      (∫ x, intrinsicEulerDensity g.val x ∂dV g.val) + traceFreeRicciCost g / 2 -
        (∫ x, metricScalarAt g.val x ^ 2 ∂dV g.val) / 24 := by
  have hFull : Continuous (intrinsicCurvatureSq g.val) := by
    change Continuous (fun x => normSq0S g.val x 4 (metricRm04At g.val x))
    simpa only [metricRm04_apply] using normSq0S_cont g.val (metricRm04 g.val)
  have hEuler : Integrable (intrinsicEulerDensity g.val) (dV g.val) := by
    apply integrable_of_continuous g.val
    have h : intrinsicEulerDensity g.val = fun x =>
        intrinsicCurvatureSq g.val x / 4 - intrinsicTraceFreeRicciSq g.val x := by
      funext x
      unfold intrinsicTraceFreeRicciSq
      ring
    rw [h]
    exact (hFull.div_const 4).sub (continuous_intrinsicTraceFreeRicciSq g.val)
  have hRic : Integrable (fun x => intrinsicTraceFreeRicciSq g.val x / 2) (dV g.val) :=
    (integrable_intrinsicTraceFreeRicciSq g).div_const 2
  have hScal : Integrable (fun x => metricScalarAt g.val x ^ 2 / 24) (dV g.val) :=
    (integrable_of_continuous g.val ((metricScalar_smooth g.val).continuous.pow 2)).div_const 24
  calc
    _ = ∫ x, (intrinsicEulerDensity g.val x + intrinsicTraceFreeRicciSq g.val x / 2 -
        metricScalarAt g.val x ^ 2 / 24) ∂dV g.val := by
      apply integral_congr_ae
      refine ae_of_all _ fun x => ?_
      have h := intrinsicEulerDensity_eq_modifiedChargeDensity g.val M.orientation frame x
      rw [← (intrinsicTerminalCharge_eq_modifiedChargeDensity g.val M.orientation frame x).2.1] at h
      change intrinsicEulerDensity g.val x = weylDensity g.val frame x +
        metricScalarAt g.val x ^ 2 / 24 - intrinsicTraceFreeRicciSq g.val x / 2 at h
      linarith only [h]
    _ = _ := by
      rw [show (∫ x, (intrinsicEulerDensity g.val x + intrinsicTraceFreeRicciSq g.val x / 2 -
          metricScalarAt g.val x ^ 2 / 24) ∂dV g.val) = _ from
        integral_sub (hEuler.add hRic) hScal]
      rw [integral_add hEuler hRic, integral_div, integral_div]
      rfl

private theorem integral_weylDensity_conformal (b : SmoothRiemannianMetric I₄ M.Carrier)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (frame : ∀ x, OrientedOrthonormalFrameAt b M.orientation x) :
    (∫ x, weylDensity (conformalMetric b u) (fun y => conformalOrientedFrameAt u (frame y)) x
      ∂dV (conformalMetric b u)) = ∫ x, weylDensity b frame x ∂dV b := by
  rw [integral_conformalMetric_eq_integral_smul_exp, M.orientation.dimension_eq, Nat.cast_ofNat]
  apply integral_congr_ae
  refine ae_of_all _ fun x => ?_
  simp only [weylDensity, signedCollarWeylBlock_conformal, smul_eq_mul, mul_add,
    hilbertSchmidtSq_conformal_cancel]

private theorem scalarPolynomial_eq_weightedScalar (b : SmoothRiemannianMetric I₄ M.Carrier)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (x : M.Carrier) :
    conformalCoreScalarPolynomial b u 1 x =
      Real.exp (2 * u x) * metricScalarAt (conformalMetric b u) x := by
  have h := conformalCore_scalar_quadratic b u x 1
  rw [one_smul] at h
  change metricScalarAt (conformalMetric b u) x =
    Real.exp (-(2 * (1 * u x))) * conformalCoreScalarPolynomial b u 1 x at h
  rw [one_mul] at h
  rw [h, ← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]

/-- The integrated Euler equality is the topological input to the curvature
subtraction. Scalar curvature and both Weyl blocks use their physical measures. -/
theorem conformalRicciCostDifference_log (b g : NormalizedMetric M)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (hg : g.val = conformalMetric b.val u)
    (hEuler : (∫ x, intrinsicEulerDensity g.val x ∂dV g.val) =
      ∫ x, intrinsicEulerDensity b.val x ∂dV b.val) :
    12 * (traceFreeRicciCost g - traceFreeRicciCost b) =
      ∫ x, (conformalCoreScalarPolynomial b.val u 1 x ^ 2 - metricScalarAt b.val x ^ 2)
        ∂dV b.val := by
  let frame := orientedOrthonormalFrameAt b.val M.orientation
  let frame' : ∀ x, OrientedOrthonormalFrameAt g.val M.orientation x :=
    fun x => hg ▸ conformalOrientedFrameAt u (frame x)
  have hW : (∫ x, weylDensity g.val frame' x ∂dV g.val) =
      (∫ x, weylDensity b.val frame x ∂dV b.val) := by
    rcases g with ⟨k, hVolume⟩
    change k = conformalMetric b.val u at hg
    subst k
    exact integral_weylDensity_conformal b.val u frame
  rw [integral_weylDensity_eq g frame', integral_weylDensity_eq b frame] at hW
  have hScalar : (∫ x, metricScalarAt g.val x ^ 2 ∂dV g.val) =
      (∫ x, conformalCoreScalarPolynomial b.val u 1 x ^ 2 ∂dV b.val) := by
    simpa only [conformalCoreScalarCost, one_smul, Measure.restrict_univ, ← hg] using
      conformalCore_scalarCost_eq b.val u 1 MeasurableSet.univ
  have hPoly : Continuous (conformalCoreScalarPolynomial b.val u 1) := by
    simp_rw [funext (scalarPolynomial_eq_weightedScalar b.val u)]
    exact (Real.continuous_exp.comp (continuous_const.mul u.contMDiff.continuous)).mul
      (metricScalar_smooth (conformalMetric b.val u)).continuous
  have hPolyInt : Integrable (fun x => conformalCoreScalarPolynomial b.val u 1 x ^ 2) (dV b.val) :=
    integrable_of_continuous b.val (hPoly.pow 2)
  have hScalInt : Integrable (fun x => metricScalarAt b.val x ^ 2) (dV b.val) :=
    integrable_of_continuous b.val ((metricScalar_smooth b.val).continuous.pow 2)
  rw [integral_sub hPolyInt hScalInt, ← hScalar]
  linarith only [hW, hEuler]

private theorem scalarPolynomial_log_add (b : SmoothRiemannianMetric I₄ M.Carrier)
    (c : ℝ) (h : C^∞⟮I₄, M.Carrier; ℝ⟯) (x : M.Carrier) :
    conformalCoreScalarPolynomial b (.const c + h) 1 x =
      metricScalarAt b x - 6 * laplacian (LeviCivita b) b (fun y => Real.exp (h y)) x /
        Real.exp (h x) := by
  have hDiff := h.contMDiff.mdifferentiable (by simp)
  have hL := laplacian_add_const (LeviCivita b) b c (Filter.Eventually.of_forall hDiff)
    (gradientFun_mdiffAt b h.contMDiff x)
  have hGrad : gradientFun b (fun y => c + h y) x = gradientFun b h x := by
    rw [gradientFun_add b mdifferentiableAt_const (hDiff x), gradientFun_const, zero_add]
  have hExp := laplacian_exp (LeviCivita b) b (h.contMDiff.contMDiffAt.of_le (by simp) :
    ContMDiffAt I₄ 𝓘(ℝ, ℝ) 2 (h : M.Carrier → ℝ) x)
  unfold conformalCoreScalarPolynomial conformalCoreGradientSq
  change metricScalarAt b x - 6 * 1 * laplacian (LeviCivita b) b (fun y => c + h y) x -
      6 * 1 ^ 2 * b.inner x (gradientFun b (fun y => c + h y) x)
        (gradientFun b (fun y => c + h y) x) = _
  rw [hL, hGrad, hExp]
  field_simp [Real.exp_ne_zero]
  ring

/-- For `g = (A f)² b`, the constant normalization factor disappears from
the scalar polynomial. The two metrics already have the prescribed volume. -/
theorem conformalRicciCostDifference (b g : NormalizedMetric M)
    (f : C^∞⟮I₄, M.Carrier; ℝ⟯) (hf : ∀ x, 0 < f x) {A : ℝ} (hA : 0 < A)
    (hg : ∀ x (v w : TangentSpace I₄ x),
      g.val.inner x v w = (A * f x) ^ 2 * b.val.inner x v w)
    (hEuler : (∫ x, intrinsicEulerDensity g.val x ∂dV g.val) =
      ∫ x, intrinsicEulerDensity b.val x ∂dV b.val) :
    12 * (traceFreeRicciCost g - traceFreeRicciCost b) =
      ∫ x, ((metricScalarAt b.val x - 6 * laplacian (LeviCivita b.val) b.val f x / f x) ^ 2 -
        metricScalarAt b.val x ^ 2) ∂dV b.val := by
  let h : C^∞⟮I₄, M.Carrier; ℝ⟯ := ⟨fun x => Real.log (f x), fun x =>
    (Real.contDiffAt_log.2 (hf x).ne').contMDiffAt.comp x f.contMDiff.contMDiffAt⟩
  let u : C^∞⟮I₄, M.Carrier; ℝ⟯ := .const (Real.log A) + h
  have hExp : (fun x => Real.exp (h x)) = (f : M.Carrier → ℝ) :=
    funext fun x => Real.exp_log (hf x)
  have hConformal : g.val = conformalMetric b.val u := by
    apply SmoothRiemannianMetric.ext_inner
    intro x v w
    rw [hg, conformalMetric_inner]
    change _ = Real.exp (2 * (Real.log A + h x)) * b.val.inner x v w
    rw [show 2 * (Real.log A + h x) = (Real.log A + h x) + (Real.log A + h x) by ring,
      Real.exp_add, Real.exp_add (Real.log A), Real.exp_log hA, congrFun hExp x, pow_two]
  rw [conformalRicciCostDifference_log b g u hConformal hEuler]
  apply integral_congr_ae
  refine ae_of_all _ fun x => ?_
  dsimp only
  rw [scalarPolynomial_log_add b.val (Real.log A) h x, hExp, congrFun hExp x]

end SmoothPoincare.Master3
