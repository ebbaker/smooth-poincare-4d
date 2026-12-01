import SmoothPoincare.MasterTwo.CompactPeriodPrimitive
import SmoothPoincare.MasterTwo.MarkedSingleWeight
import SmoothPoincare.MasterTwo.MarkedWeightInclusions

/-! # The marked inverse and directional decay improvement
Prepared for Edward B. Baker III with Codex assistance, 1 December 2026, at 7c644ba. -/

noncomputable section
open DifferentialGeometry MeasureTheory Filter Set
open scoped Manifold ContDiff Topology ContinuousMap
set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 1500000

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}
variable [SigmaCompactSpace (poleOpen p)] [T2Space (TangentBundle I M)] [CompactSpace M]
  [NoncompactSpace (poleOpen p)]

/-- On each open half of the strip only the inclusion that improves decay
is supplied. Both transport hypotheses are vacuous at the midpoint. -/
theorem MarkedFiniteAtlasNorms.inverse_of_directional_persistence_on_normal_end
    (N : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : (N.complexOperator δ).IsFredholm)
    (primal : -(3/2 : ℝ) < δ →
      (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e (-(3/2) : ℝ))
    (adjoint : δ < -(3/2 : ℝ) →
      (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      N.formalAdjointNullTests δ ⊆ N.formalAdjointNullTests (-(3/2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F)
    (sphereType : M ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) :
    ∃ T : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      T.toContinuousLinearMap = markedGaugeRealization d e δ := by
  apply N.inverse_of_fredholm_persistence_on_normal_end δ hl hr (fun _ => fredholm) _ _ F hn ho hpos sphereType
  · intro clear
    rcases le_or_gt δ (-(3/2) : ℝ) with h | h
    · exact A.primalNullValues_mono h
    · exact primal h clear
  · intro clear
    rcases le_or_gt (-(3/2) : ℝ) δ with h | h
    · exact N.formalAdjointNullTests_antitone h
    · exact adjoint h clear

variable {U₀ V₀ U₁ V₁ : Type*}
  [NormedAddCommGroup U₀] [NormedSpace ℂ U₀] [NormedAddCommGroup V₀] [NormedSpace ℂ V₀]
  [NormedAddCommGroup U₁] [NormedSpace ℂ U₁] [NormedAddCommGroup V₁] [NormedSpace ℂ V₁]

/-- At the self-complementary weight both null comparisons are reflexive.
The two-sided local constructions suffice to invert the original physical map. -/
theorem MarkedFiniteAtlasNorms.midpoint_inverse_of_localParametrices
    (N : MarkedFiniteAtlasNorms d A)
    (core : MarkedLocalParametrix (N.complexOperator (-(3/2) : ℝ)) U₀ V₀)
    (cylinder : MarkedLocalParametrix (N.complexOperator (-(3/2) : ℝ)) U₁ V₁)
    (sourcePartition : core.sourceExtend.comp core.sourceCut +
      cylinder.sourceExtend.comp cylinder.sourceCut = 1)
    (targetPartition : core.targetExtend.comp core.targetCut +
      cylinder.targetExtend.comp cylinder.targetCut = 1)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F)
    (sphereType : M ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) :
    ∃ T : PoleGaugeSobolevCompletion I e g (-(3/2) : ℝ) ≃L[ℝ] PoleGaugeL2Completion I d e (-(3/2) : ℝ),
      T.toContinuousLinearMap = markedGaugeRealization d e (-(3/2) : ℝ) :=
  N.inverse_of_directional_persistence_on_normal_end _ (by norm_num) (by norm_num)
    (N.complexOperator_fredholm_of_localParametrices _ core cylinder sourcePartition targetPartition)
    (fun h => (lt_irrefl _ h).elim) (fun h => (lt_irrefl _ h).elim) F hn ho hpos sphereType

end SmoothPoincare.MasterTwo
