import SmoothPoincare.MasterTwo.WeightedAtlasApplication

/-! # Complex Sobolev completion on the global tests
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602. The Riesz model uses the operator norm. Its topology on global
tests is also induced by the sum of the real and imaginary atlas energies. -/
noncomputable section
open MeasureTheory DifferentialGeometry
open scoped Manifold Topology ContDiff RealInnerProductSpace
namespace SmoothPoincare.MasterTwo

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

/-- Real vectors included in the complexification. -/
def hilbertComplexReal : E →L[ℝ] (E →L[ℝ] ℂ) :=
  (ContinuousLinearMap.compL ℝ E ℝ ℂ Complex.ofRealCLM).comp
    (InnerProductSpace.toDual ℝ E).toContinuousLinearEquiv.toContinuousLinearMap

theorem hilbertComplexPair_split (u v : E) :
    hilbertComplexPair u v = hilbertComplexReal u + Complex.I • hilbertComplexReal v := rfl

/-- The complex Riesz norm controls both real parts and is controlled by their sum. -/
theorem hilbertComplexPair_norm_bounds (u v : E) :
    max ‖u‖ ‖v‖ ≤ ‖hilbertComplexPair u v‖ ∧ ‖hilbertComplexPair u v‖ ≤ ‖u‖ + ‖v‖ := by
  let f := hilbertComplexPair u v
  have bound (w : E) (h : ∀ x, |inner ℝ w x| ≤ ‖f x‖) : ‖w‖ ≤ ‖f‖ := by
    rw [← (InnerProductSpace.toDual ℝ E).norm_map w]
    exact ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun x => (h x).trans (f.le_opNorm x)
  refine ⟨max_le (bound u fun x => ?_) (bound v fun x => ?_), ?_⟩
  · simpa [f, hilbertComplexPair_apply] using Complex.abs_re_le_norm (f x)
  · simpa [f, hilbertComplexPair_apply] using Complex.abs_im_le_norm (f x)
  · apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
    intro x
    rw [hilbertComplexPair_apply, add_mul]
    exact (norm_add_le ..).trans (add_le_add
      (by simpa using norm_inner_le_norm u x (𝕜 := ℝ))
      (by simpa [norm_mul] using norm_inner_le_norm v x (𝕜 := ℝ)))

section Tests
variable {X V : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
  [AddCommGroup V] [Module ℝ V] (P : IntegratedTestPairing X V) (μ : Measure X)
  [IsFiniteMeasureOnCompacts μ] [μ.IsOpenPosMeasure]

/-- One real and one imaginary global section determine a complex test. -/
def complexSobolevTest (s : V × V) : IntegratedTestCompletion P μ →L[ℝ] ℂ :=
  hilbertComplexPair (integratedTestInclusion P μ s.1) (integratedTestInclusion P μ s.2)

/-- These tests are dense in the entire complex Banach realization. -/
theorem denseRange_complexSobolevTest : DenseRange (complexSobolevTest P μ) := by
  let i : V → IntegratedTestCompletion P μ := integratedTestInclusion P μ
  have hi : DenseRange i := denseRange_integratedTestInclusion P μ
  let H := hilbertComplexCoordinates (E := IntegratedTestCompletion P μ)
  change DenseRange (H ∘ Prod.map i i)
  exact H.surjective.denseRange.comp (hi.prodMap hi) H.continuous

/-- Quantitative equivalence to the squared Hermitian test energy. -/
theorem complexSobolevTest_energy (a b : V) :
    let S := (∫ x, P.pairing x a a ∂μ) + ∫ x, P.pairing x b b ∂μ
    S ≤ 2 * ‖complexSobolevTest P μ (a,b)‖ ^ 2 ∧
      ‖complexSobolevTest P μ (a,b)‖ ^ 2 ≤ 2 * S := by
  dsimp only
  let i := integratedTestInclusion P μ
  rw [← norm_sq_integratedTestInclusion P μ a, ← norm_sq_integratedTestInclusion P μ b]
  change ‖i a‖^2 + ‖i b‖^2 ≤ _ ∧ ‖hilbertComplexPair (i a) (i b)‖^2 ≤ _
  obtain ⟨hl,hu⟩ := hilbertComplexPair_norm_bounds (i a) (i b)
  have ha := pow_le_pow_left₀ (norm_nonneg (i a)) ((le_max_left ..).trans hl) 2
  have hb := pow_le_pow_left₀ (norm_nonneg (i b)) ((le_max_right ..).trans hl) 2
  have hc := pow_le_pow_left₀ (norm_nonneg _) hu 2
  change _ ≤ 2 * ‖hilbertComplexPair (i a) (i b)‖^2 ∧ _ ≤ 2 * (‖i a‖^2 + ‖i b‖^2)
  constructor <;> nlinarith [sq_nonneg (‖i a‖ - ‖i b‖)]

end Tests

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {d : RiemannianHodgeContract I g ν p s} {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g

/-- The actual complex rD is the unique bounded operator with these values
on both parts of every global test. -/
theorem MarkedFiniteAtlasNorms.complexOperator_unique (N : MarkedFiniteAtlasNorms d A) (δ : ℝ) :
    ∃! T : (IntegratedTestCompletion (N.source δ).pairing μ →L[ℝ] ℂ) →L[ℂ]
        (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ),
      ∀ a b : poleGaugeTests I (p := p),
        let D := (markedTargetShiftTest d e δ (δ+1)).comp (poleGaugeDifferential I d e)
        T (complexSobolevTest (N.source δ).pairing μ (a,b)) =
          complexSobolevTest (N.target (δ+1)).pairing μ (D a,D b) := by
  refine ⟨N.complexOperator δ, N.complexOperator_test δ, ?_⟩
  intro T hT
  apply DFunLike.coe_injective
  apply (denseRange_complexSobolevTest (N.source δ).pairing μ).equalizer T.continuous (N.complexOperator δ).continuous
  funext s
  exact (hT s.1 s.2).trans (N.complexOperator_test δ s.1 s.2).symm

end SmoothPoincare.MasterTwo
