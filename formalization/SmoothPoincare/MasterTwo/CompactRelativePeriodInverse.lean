import SmoothPoincare.MasterTwo.RelativeBoundaryInverse
import SmoothPoincare.MasterTwo.CompactSimplexRetraction
import SmoothPoincare.MasterTwo.RelativeSimplexSkeleton

/-! # Relative smoothing on the original compact carrier and its marked inverse

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
-/

open AlgebraicTopology CategoryTheory DifferentialGeometry Filter Set
open scoped ContDiff Manifold Simplicial Topology ContinuousMap

namespace SmoothPoincare.MasterTwo

section Compact

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H) (M : Type*) [TopologicalSpace M]
  [ChartedSpace H M] [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] [CompactSpace M] [Nonempty M]

/-- The original smooth two-chain bounding an arbitrary continuous real three-chain
itself bounds a smooth three-chain, with its given coefficients and parametrizations. -/
theorem smoothBoundaryFillingTwo_of_compact : SmoothBoundaryFillingTwo I M := by
  obtain ⟨_,e,U,r,he,hU,heU,hr,hre⟩ := exists_compact_smooth_simplex_retraction (M := M) I
  apply smoothBoundaryFillingTwo_of_finite_replacement
  intro T B
  let zero : RelativeSimplexTracks I M 0 := RelativeSimplexTracks.zero
  obtain ⟨edge,hEdge⟩ := exists_relativeSimplexTracks_one hU e he r hr heU hre zero
  obtain ⟨triangle,hTriangle⟩ := exists_relativeSimplexTracks_succ hU e he r hr heU hre hEdge
  obtain ⟨tetra,hTetra⟩ := exists_relativeSimplexTracks_succ hU e he r hr heU hre hTriangle
  exact ⟨hTetra.finiteSmoothTetrahedra simplexTrackFirstHalf_one T B⟩

/-- Degree-two homology injectivity for the unmodified inclusion of the smooth
singular subcomplex into continuous real singular chains. -/
theorem mono_smoothRealSingularHomologyMap_two_of_compact :
    Mono (HomologicalComplex.homologyMap (smoothRealSingularInclusion I M) 2) :=
  mono_smoothRealSingularHomologyMap_two_iff.mpr (smoothBoundaryFillingTwo_of_compact I M)

/-- The remaining compact input is primitive detection by integrals over smooth cycles. -/
theorem compactDegreeTwoPeriodData_of_detection
    (hdetect : ∀ b : DifferentialForm I M 2, b.exteriorDerivative = 0 →
      (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = b) : CompactDegreeTwoPeriodData I M :=
  compactDegreeTwoPeriodData_of_smoothComparison (mono_smoothRealSingularHomologyMap_two_of_compact I M)
    hdetect

end Compact

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [T2Space (TangentBundle I M)] [CompactSpace M]
  [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- On the original marked realization relative smoothing is supplied internally.
Primitive detection, one-weight Fredholmness and closed-segment null-space persistence
remain separate hypotheses. -/
theorem MarkedFiniteAtlasNorms.inverse_of_period_detection_on_normal_end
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
    (hdetect : ∀ b : DifferentialForm I M 2, b.exteriorDerivative = 0 →
      (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = b) :
    ∃ T : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      T.toContinuousLinearMap = markedGaugeRealization d e δ := by
  let : Nonempty M := ⟨p⟩
  exact N₀.inverse_of_relative_boundary_on_normal_end δ hl hr fredholm stability F₀ hn ho hpos
    sphereType (smoothBoundaryFillingTwo_of_compact I M) hdetect

end SmoothPoincare.MasterTwo
