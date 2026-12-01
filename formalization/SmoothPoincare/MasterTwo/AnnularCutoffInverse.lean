import SmoothPoincare.MasterTwo.AnnularCutoffNorm
import SmoothPoincare.MasterTwo.AnnularCutoffRowsBound
import SmoothPoincare.MasterTwo.AnnularCoefficientInverse

/-! # The three fixed cutoff stages of the marked inverse

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 9e102441. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section

open DifferentialGeometry Filter Set CategoryTheory.Limits
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

private theorem norm_of_cutoff_row (n : Fin 3) {u w : AnnularColumn} {B : ℝ} (hB : 0 ≤ B)
    (hu : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y)
    (row : AnnularCutoffRowBound n (annularCutoffSource markedAnnularCutoffs n u) w B) :
    annularSobolevNorm n.val univ w ≤ (10 * B) * (if h : 0 < n.val then
      annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs ⟨n.val - 1, by omega⟩) u)
      else annularSobolevNorm 0 rescaledAnnulus u) := by
  by_cases hn : 0 < n.val
  · rw [dite_eq_left hn]
    obtain ⟨hp, hc⟩ := fixedAnnularCut_smooth_compact ⟨n.val - 1, by omega⟩ u hu
    apply annularSobolevNorm_le_of_partial_bound_order n n.val hB (contDiff_infty.mp hp _) hc
      row.smooth row.compact
    intro k hk ds i x
    have hi := row.partial_bound k hk ds i x
    simp only [annularCutoffSource, dite_eq_left hn] at hi
    have he : 0 ≤ annularJetEnergy n.val (annularCut (markedAnnularCutoffs ⟨n.val-1, by omega⟩) u) x :=
      sq_nonneg _
    simpa only [sq_abs, mul_pow, Real.sq_sqrt he] using pow_le_pow_left₀ (abs_nonneg _) hi 2
  · have hz : n = 0 := Fin.ext (by change n.val = 0; omega)
    subst n
    rw [dite_eq_right hn]
    have h := annularSobolevNorm_zero_cutoff_le hB row.smooth row.compact row.support hu (by
      intro i x
      simpa [annularPartial, coefficientDerivatives, annularCutoffSource] using
        row.partial_bound 0 (le_refl _) Fin.elim0 i x)
    exact h.trans (mul_le_mul_of_nonneg_right (by linarith) (Real.sqrt_nonneg _))

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

/-- The remaining Euclidean input is the order-three interior pointwise estimate. -/
structure MarkedAnnularEmbeddingInput where
  embedConstant : ℝ
  embedNonneg : 0 ≤ embedConstant
  innerEmbedding : ∀ (w : AnnularColumn), ContDiff ℝ ∞ w →
    HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
    ∀ y ∈ rescaledInnerAnnulus,
      Real.sqrt (cartesianEnergy (w y)) ≤ embedConstant * annularSobolevNorm 3 univ w

section NormalEnd
variable [hT : T2Space (TangentBundle I M)] (F : PoleModel ≃L[ℝ] TangentSpace I p)
  (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
  (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)

include hn ho hT

/-- A single constant and a single radius serve all three stages and all locally
smooth columns of the original rescaled operator. -/
theorem exists_markedAnnularCutoffEstimate :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ R : ℝ in atTop, ∀ (n : Fin 3) (u : AnnularColumn),
      (∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) →
      annularSobolevNorm n.val univ
        (rescaledAnnularOperator g C R (annularCut (markedAnnularCutoffs n) u) -
          annularCut (markedAnnularCutoffs n) (rescaledAnnularOperator g C R u)) +
        annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs n) u) ≤
        K * (if h : 0 < n.val then
          annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs ⟨n.val-1, by omega⟩) u)
          else annularSobolevNorm 0 rescaledAnnulus u) := by
  obtain ⟨B,hB,hrows⟩ := exists_annularCutoffRows_bound g C markedAnnularCutoffs
    markedAnnularCutoffs_spec.1 markedAnnularCutoffs_spec.2.1 markedAnnularCutoffs_spec.2.2.1
    markedAnnularCutoffs_spec.2.2.2.1 (1 / 1600)
  refine ⟨20 * B, mul_nonneg (by norm_num) hB, ?_⟩
  filter_upwards [eventually_rescaledAnnularRow_smooth g C F hn ho 2,
    eventually_markedAnnularCoefficientClose g C F hn ho (show 0 < (1:ℝ)/1600 by norm_num)]
    with R hreg hclose
  intro n u hu
  obtain ⟨hc, hu'⟩ := hrows R hclose hreg n u hu
  have h := add_le_add (norm_of_cutoff_row n hB hu hc) (norm_of_cutoff_row n hB hu hu')
  rw [← add_mul, show 10 * B + 10 * B = 20 * B by ring] at h
  exact h

/-- Install the uniform cutoff estimate at its large-radius threshold. -/
def MarkedAnnularEmbeddingInput.toCutoffEmbeddingInputs
    (data : MarkedAnnularEmbeddingInput) : MarkedAnnularCutoffEmbeddingInputs g C := by
  let supplier := exists_markedAnnularCutoffEstimate g C F hn ho
  let K := Classical.choose supplier
  let floor := eventually_atTop.mp (Classical.choose_spec supplier).2
  exact {
    cutoffConstant := K
    cutoffFloor := Classical.choose floor
    cutoffNonneg := (Classical.choose_spec supplier).1
    embedConstant := data.embedConstant
    embedNonneg := data.embedNonneg
    innerEmbedding := data.innerEmbedding
    commutator := fun R hR _ => Classical.choose_spec floor R hR
  }

end NormalEnd

variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g C} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- The original marked inverse with all three fixed-cutoff estimates and the coefficient product supplied. -/
theorem MarkedFiniteAtlasNorms.inverse_of_embedding_and_global_inputs
    (N₀ : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests (-(3/2) : ℝ))
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularEmbeddingInput)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_cutoff_embedding_and_global_inputs δ hl hr fredholm stability F₀ hn ho hpos
    (annular.toCutoffEmbeddingInputs g C F₀ hn ho) h₁ h₂

end SmoothPoincare.MasterTwo
