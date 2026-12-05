import SmoothPoincare.Master3.RealTime.SpinHalfDensity
import SmoothPoincare.Variational.AttainedRecognition
import DifferentialGeometry.Analysis.Integration.Measure.VolumeDensityFamily

/-! # Half-density comparison on smooth sections over the marked round carrier

For Edward B. Baker III with OpenAI Codex, 4 December 2026. Lead
configuration `gpt-6.2-astra` / ultra at `1c7c4dc8b301`. Child 09
`eq:transport` (source 8cddb6a89115), gap note (1) (0139f71115a8).
The varying rank-two bundle family and its unitary frame comparison are
inputs. The relative density comes from the metrics on the original sphere.
-/

noncomputable section

open Bundle Manifold DifferentialGeometry FirstOrderTwistor MeasureTheory
open DifferentialGeometry.Integral.Measure DifferentialGeometry.Tensor.Coordinates
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3.RealTime

local instance : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 5)) = 4 + 1) := ⟨by simp⟩
local notation "M" => StandardFourSphere
local notation "F" => EuclideanSpace ℂ (Fin 2)
local notation "Met" => SmoothRiemannianMetric (𝓡 4) M
local notation "IS" => ModelWithCorners.prod (𝓡 4) 𝓘(ℝ, F)

variable {S : Met → M → Type*} [∀ q x, NormedAddCommGroup (S q x)]
  [∀ q x, NormedSpace ℂ (S q x)]
  [∀ q, TopologicalSpace (TotalSpace F (S q))] [∀ q, FiberBundle F (S q)]
  [∀ q, VectorBundle ℝ F (S q)]
variable (g : ℝ → Met) (β : ∀ t x, S (g 0) x ≃ₗᵢ[ℂ] S (g t) x)

/-- A supplied unitary comparison over the identity must act smoothly on the
total spaces in the direction in which the spinors are being compared. -/
def SmoothSpinPullbackAt (t : ℝ) : Prop :=
  ContMDiff IS IS ∞ (fun z : TotalSpace F (S (g t)) =>
    (⟨z.1, (β t z.1).symm z.2⟩ : TotalSpace F (S (g 0))))

/-- The inverse unitary frame identification on smooth sections along the
metric path, before the change of volume measure. -/
def framePullbackSection (t : ℝ) (hβt : SmoothSpinPullbackAt g β t)
    (ψ : Cₛ^∞⟮𝓡 4; F, S (g t)⟯) : Cₛ^∞⟮𝓡 4; F, S (g 0)⟯ where
  toFun x := (β t x).symm (ψ x)
  contMDiff_toFun := ContMDiff.comp hβt ψ.contMDiff

/-- Apply the inverse frame comparison to a smooth section and multiply by
the actual half-density relative to the unit round metric. -/
def roundHalfDensitySection (t : ℝ) (hβt : SmoothSpinPullbackAt g β t)
    (ψ : Cₛ^∞⟮𝓡 4; F, S (g t)⟯) : Cₛ^∞⟮𝓡 4; F, S (g 0)⟯ where
  toFun x := Real.sqrt (riemannianVolumeDensity standardRoundFourMetric (g t) x) •
    (β t x).symm (ψ x)
  contMDiff_toFun := by
    have hweight : ContMDiff (𝓡 4) 𝓘(ℝ, ℝ) ∞
        (fun x => Real.sqrt (riemannianVolumeDensity standardRoundFourMetric (g t) x)) := by
      intro x
      apply (Real.contDiffAt_sqrt (riemannianVolumeDensity_pos standardRoundFourMetric (g t) x).ne').contMDiffAt.comp x
      exact riemannianVolumeDensity_contMDiff standardRoundFourMetric (g t) x
    exact hweight.smul_section (framePullbackSection g β t hβt ψ).contMDiff

/-- The square of the comparison weight converts the moving spin norm into
the integrand for the fixed round measure. -/
theorem normSq_roundHalfDensitySection (t : ℝ) (hβt : SmoothSpinPullbackAt g β t)
    (ψ : Cₛ^∞⟮𝓡 4; F, S (g t)⟯) (x : M) :
    ‖roundHalfDensitySection g β t hβt ψ x‖ ^ 2 =
      riemannianVolumeDensity standardRoundFourMetric (g t) x * ‖ψ x‖ ^ 2 := by
  change ‖Real.sqrt _ • (β t x).symm (ψ x)‖ ^ 2 = _
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (Real.sqrt_nonneg _),
    (β t x).symm.norm_map, mul_pow, Real.sq_sqrt]
  exact (riemannianVolumeDensity_pos _ _ _).le

/-- Integration uses the two actual Riemannian measures on the same sphere. -/
theorem integral_normSq_roundHalfDensitySection (t : ℝ) (hβt : SmoothSpinPullbackAt g β t)
    (ψ : Cₛ^∞⟮𝓡 4; F, S (g t)⟯) :
    (∫ x, ‖roundHalfDensitySection g β t hβt ψ x‖ ^ 2
      ∂(riemannianVolumeMeasure (𝓡 4) M standardRoundFourMetric)) =
    ∫ x, ‖ψ x‖ ^ 2 ∂(riemannianVolumeMeasure (𝓡 4) M (g t)) := by
  rw [integral_riemannianVolumeMeasure_eq_integral_volumeDensity_smul
    standardRoundFourMetric (g t)]
  exact integral_congr_ae (Filter.Eventually.of_forall (normSq_roundHalfDensitySection g β t hβt ψ))

/-- Along a locally smooth path of Gram matrices starting at the round metric,
the pointwise time derivative of the compared smooth section has the trace
quarter correction. The time derivative of the unweighted spin pullback is
the frame velocity. -/
theorem hasDerivAt_roundHalfDensitySection
    (hround : g 0 = standardRoundFourMetric) (hβsmooth : ∀ t, SmoothSpinPullbackAt g β t)
    (hβ0 : ∀ x, β 0 x = LinearIsometryEquiv.refl ℂ (S (g 0) x))
    (ψ : ∀ t, Cₛ^∞⟮𝓡 4; F, S (g t)⟯)
    {J : Set ℝ} (hJ : IsOpen J) (h0 : 0 ∈ J)
    (hg : ∀ (a : M) (i j : Fin (Module.finrank ℝ (EuclideanSpace ℝ (Fin 4)))),
      ContMDiffOn (𝓘(ℝ, ℝ).prod (𝓡 4)) 𝓘(ℝ, ℝ) ∞
        (fun p : ℝ × M => chartGramMatrix (g p.1) a p.2 i j)
        (J ×ˢ (trivializationAt (EuclideanSpace ℝ (Fin 4)) (TangentSpace (𝓡 4)) a).baseSet))
    (x : M) (ζ : S (g 0) x)
    (hframe : HasDerivAt (fun t => (β t x).symm (ψ t x)) ζ 0) :
    HasDerivAt (fun t => roundHalfDensitySection g β t (hβsmooth t) (ψ t) x)
      (ζ + (traceTimeDerivMetric (𝓡 4) g 0 x / 4) • ψ 0 x) 0 := by
  have hρ : riemannianVolumeDensity standardRoundFourMetric (g 0) x = 1 := by
    rw [hround, riemannianVolumeDensity_self]
  have hdρ := hasDerivAt_riemannianVolumeDensity_of_chartGram_contMDiffOn
    standardRoundFourMetric hJ hg h0 x
  rw [hρ, mul_one, one_div, inv_mul_eq_div] at hdρ
  exact hasDerivAt_halfDensitySpinPullback (fun t => β t x)
    (fun t => riemannianVolumeDensity standardRoundFourMetric (g t) x)
    (fun t => ψ t x) (hβ0 x) hρ hdρ hframe

end SmoothPoincare.Master3.RealTime
