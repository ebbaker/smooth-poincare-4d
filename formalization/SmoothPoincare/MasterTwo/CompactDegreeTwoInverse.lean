import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods
import SmoothPoincare.MasterTwo.CompactSphereHomology
import SmoothPoincare.MasterTwo.PuncturedPoleInverse

/-! # Smooth compact periods for the original marked inverse

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 31ec30b9, selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

open DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology ContinuousMap

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]

variable {I} {p : M} [T2Space (TangentBundle I M)] [CompactSpace M]
  [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- The original completed operator on a marked homotopy four-sphere, given smooth degree-two
period comparison, single-weight Fredholmness and closed-segment null-space stability. -/
theorem MarkedFiniteAtlasNorms.inverse_of_compact_periods_on_normal_end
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
    (P : CompactDegreeTwoPeriodData I M) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ := by
  exact N₀.inverse_of_homotopySphere_on_normal_end δ hl hr fredholm stability F₀ hn ho hpos
    sphereType (P.isZero_deRham_two (isZero_compact_singularHomology_two sphereType _))

end SmoothPoincare.MasterTwo
