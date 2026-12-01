import SmoothPoincare.MasterTwo.CompactDegreeTwoInverse
import SmoothPoincare.MasterTwo.CompactSimplexStokes
import SmoothPoincare.MasterTwo.TetrahedronStokes

/-! # Compact smooth comparison and the original marked inverse after simplex Stokes

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 6945e9e. Selected lead GPT-6.2 Astra/ultra. Exact serving settings unavailable.
-/

open CategoryTheory DifferentialGeometry Filter Set
open scoped ContDiff Manifold Topology ContinuousMap

namespace SmoothPoincare.MasterTwo

section SmoothComparison

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

/-- The two analytic integration identities are supplied by simplex Stokes.
The remaining smooth comparison consists of relative smoothing in degree two and
detection of a smooth primitive by the periods of a closed two-form. -/
theorem compactDegreeTwoPeriodData_of_smoothComparison
    (hsmoothing : Mono (HomologicalComplex.homologyMap (smoothRealSingularInclusion I M) 2))
    (hdetect : ∀ b : DifferentialForm I M 2, b.exteriorDerivative = 0 →
      (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = b) : CompactDegreeTwoPeriodData I M where
  stokes_one := integrateSmoothRealSingularChains_stokes_one
  stokes_two := integrateSmoothRealSingularChains_stokes_two
  injective_homology_two := hsmoothing
  detect := hdetect

end SmoothComparison

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [T2Space (TangentBundle I M)] [CompactSpace M]
  [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- For the original marked realization only the smooth comparison and the two
distinct weighted analytic suppliers are required beyond the normal-end data. -/
theorem MarkedFiniteAtlasNorms.inverse_of_smooth_period_detection_on_normal_end
    (N₀ : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests (-(3/2) : ℝ))
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀)
    (sphereType : M ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    (hsmoothing : Mono (HomologicalComplex.homologyMap (smoothRealSingularInclusion I M) 2))
    (hdetect : ∀ b : DifferentialForm I M 2, b.exteriorDerivative = 0 →
      (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = b) :
    ∃ T : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      T.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_compact_periods_on_normal_end δ hl hr fredholm stability F₀ hn ho hpos sphereType
    (compactDegreeTwoPeriodData_of_smoothComparison hsmoothing hdetect)

end SmoothPoincare.MasterTwo
