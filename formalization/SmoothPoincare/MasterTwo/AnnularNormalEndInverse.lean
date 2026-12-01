import SmoothPoincare.MasterTwo.AnnularPointwiseEmbedding

/-! # Uniform estimates on the marked normal end and the original weighted inverse

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 8b71c689. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section

open DifferentialGeometry Filter Set CategoryTheory.Limits
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

section AnnularData
variable [hT : T2Space (TangentBundle I M)] (F : PoleModel ≃L[ℝ] TangentSpace I p)
  (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
  (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)

/-- Install the four proved Euclidean estimates and the nested cutoffs for this normal end. -/
def markedNormalEndAnnularInputs : MarkedAnnularEuclideanInputs g C :=
  ((markedAnnularEmbeddingInput.toCutoffEmbeddingInputs g C F hn ho).toRemainingInputs
    g C F hn ho).toEuclideanInputs g C

end AnnularData

section Physical
variable {g C} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {e : MarkedEndRadius I C} (A : MarkedCartesianAtlas C e g)

/-- One threshold and one sup/mass constant serve every locally homogeneous physical field. -/
theorem MarkedCartesianAtlas.uniform_midpoint_annularEstimate_on_normal_end [CompactSpace M]
    [SigmaCompactSpace (poleOpen p)] [T2Space (TangentBundle I M)] (d : RiemannianHodgeContract I g ν p s)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F₀) :
    ∃ L K : ℝ, 2 * A.R < L ∧ 0 ≤ K ∧
      ∀ R ≥ L, ∀ a : DifferentialForm I (poleOpen p) 1,
        (∀ q ∈ A.midpointOuterAnnulus R,
          poleGaugeOperator I d e.logFactor e.smooth_logFactor a q = 0) →
        ∀ x : PoleModel, R < ‖x‖ → ‖x‖ < 2 * R →
          Real.sqrt (midpointOneFormSquare (e := e) (g := g) a (A.param x)) ≤
            K * Real.sqrt (A.midpointRescaledMass a R) :=
  A.uniform_midpoint_annularEstimate_of_euclidean d F₀ hn ho hpos
    (markedNormalEndAnnularInputs g C F₀ hn ho)

end Physical

variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g C} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- The marked real inverse under the two cohomology and two global analytic hypotheses. -/
theorem MarkedFiniteAtlasNorms.inverse_of_global_inputs_on_normal_end
    (N₀ : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests (-(3/2) : ℝ))
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_embedding_and_global_inputs δ hl hr fredholm stability F₀ hn ho hpos
    markedAnnularEmbeddingInput h₁ h₂

end SmoothPoincare.MasterTwo
