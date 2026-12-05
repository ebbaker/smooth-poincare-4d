import SmoothPoincare.Master3.ConformalRicciCost
import DifferentialGeometry.Analysis.Integration.DivergenceTheorem.Global.CompactSupport

/-!
# Conformal Euler comparison from a divergence

5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. F3-CHI-E01, checkout `7ec81814aea7`, manuscript source
`d47e08f55576`. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49` and
DifferentialGeometry `788efe978944`.

The local input is a smooth vector field whose background divergence is
the difference of the Euler densities expressed in the background volume.
Closed integration gives the physical comparison in NMS `eq:profile-cgb`
and Master 3 §7.2 from this input.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.DivergenceTheorem DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Tensor.RSTensor DifferentialGeometry.Tensor0SBundle
  DifferentialGeometry.Topology MeasureTheory
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3

universe u

variable {M : ConnectedClosedOrientedManifold.{u} 4}

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓡 4

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

local notation "dV" => riemannianVolumeMeasure I₄ M.Carrier

/-- The pointwise supplier for the Euler comparison. The changed density
has the four-dimensional volume factor `exp (4 * u x)`. -/
def HasConformalEulerDivergence (b : SmoothRiemannianMetric I₄ M.Carrier)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) : Prop :=
  ∃ X : Cₛ^∞⟮I₄; E₄, (TangentSpace I₄ : M.Carrier → Type _)⟯,
    ∀ x, divergenceG b X x =
      Real.exp (4 * u x) * intrinsicEulerDensity (conformalMetric b u) x -
        intrinsicEulerDensity b x

/-- The actual curvature, Ricci and scalar quantities give a continuous Euler density. -/
theorem continuous_intrinsicEulerDensity (g : SmoothRiemannianMetric I₄ M.Carrier) :
    Continuous (intrinsicEulerDensity g) := by
  have hRm : Continuous (fun x => normSq0S g x 4 (metricRm04At g x)) := by
    simpa only [metricRm04_apply] using (normSq0S_smooth g (metricRm04 g)).continuous
  have hRic : Continuous (fun x => normSq0S g x 2 (metricRicciAt g x)) := by
    simpa only [metricRicci_apply] using (normSq0S_smooth g (metricRicci g)).continuous
  exact ((hRm.div_const 4).sub hRic).add (((metricScalar_smooth g).continuous.pow 2).div_const 4)

/-- The conformally related metrics have equal Euler integrals in their
respective Riemannian volumes whenever the pointwise divergence is supplied. -/
theorem integral_intrinsicEulerDensity_conformal_of_divergence
    (b : SmoothRiemannianMetric I₄ M.Carrier) (u : C^∞⟮I₄, M.Carrier; ℝ⟯)
    (hdiv : HasConformalEulerDivergence b u) :
    (∫ x, intrinsicEulerDensity (conformalMetric b u) x ∂dV (conformalMetric b u)) =
      ∫ x, intrinsicEulerDensity b x ∂dV b := by
  obtain ⟨X, hX⟩ := hdiv
  let : IsFiniteMeasureOnCompacts (dV b) := riemannianVolumeMeasure_isFiniteMeasureOnCompacts b
  have hBase : Integrable (intrinsicEulerDensity b) (dV b) :=
    (continuous_intrinsicEulerDensity b).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hWeight : Continuous (fun x => Real.exp (4 * u x)) :=
    Real.continuous_exp.comp (continuous_const.mul u.contMDiff.continuous)
  have hChanged : Integrable
      (fun x => Real.exp (4 * u x) * intrinsicEulerDensity (conformalMetric b u) x) (dV b) :=
    (hWeight.mul (continuous_intrinsicEulerDensity (conformalMetric b u)))
      |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hZero := integral_divergence_eq_zero_of_compact b X
  rw [funext hX, integral_sub hChanged hBase] at hZero
  rw [integral_conformalMetric_eq_integral_smul_exp, M.orientation.dimension_eq,
    Nat.cast_ofNat]
  simpa only [smul_eq_mul] using sub_eq_zero.mp hZero

/-- The normalized physical cost comparison in terms of a smooth log factor. -/
theorem conformalRicciCostDifference_log_of_divergence (b g : NormalizedMetric M)
    (u : C^∞⟮I₄, M.Carrier; ℝ⟯) (hg : g.val = conformalMetric b.val u)
    (hdiv : HasConformalEulerDivergence b.val u) :
    12 * (traceFreeRicciCost g - traceFreeRicciCost b) =
      ∫ x, (conformalCoreScalarPolynomial b.val u 1 x ^ 2 - metricScalarAt b.val x ^ 2)
        ∂dV b.val := by
  apply conformalRicciCostDifference_log b g u hg
  rw [hg]
  exact integral_intrinsicEulerDensity_conformal_of_divergence b.val u hdiv

/-- In the positive-factor statement the background volume weight is `(A * f)^4`.
The normalizing constant disappears from the scalar term. -/
theorem conformalRicciCostDifference_of_divergence (b g : NormalizedMetric M)
    (f : C^∞⟮I₄, M.Carrier; ℝ⟯) (hf : ∀ x, 0 < f x) {A : ℝ} (hA : 0 < A)
    (hg : ∀ x (v w : TangentSpace I₄ x),
      g.val.inner x v w = (A * f x) ^ 2 * b.val.inner x v w)
    (X : Cₛ^∞⟮I₄; E₄, (TangentSpace I₄ : M.Carrier → Type _)⟯)
    (hX : ∀ x, divergenceG b.val X x =
      (A * f x) ^ 4 * intrinsicEulerDensity g.val x - intrinsicEulerDensity b.val x) :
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
  have hdiv : HasConformalEulerDivergence b.val u := by
    refine ⟨X, fun x => ?_⟩
    rw [hX, ← hMetric, ← hExp x, ← Real.exp_nat_mul]
    norm_num
  apply conformalRicciCostDifference b g f hf hA hg
  rw [hMetric]
  exact integral_intrinsicEulerDensity_conformal_of_divergence b.val u hdiv

end SmoothPoincare.Master3
