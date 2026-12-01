import SmoothPoincare.MasterTwo.CompactRelativePeriodInverse
import SmoothPoincare.MasterTwo.LocalTwoFormPrimitive
import SmoothPoincare.MasterTwo.PeriodOverlapRegularity
import SmoothPoincare.MasterTwo.SmoothPrimitiveDescent

/-! # Smooth primitive detection for the compact degree-two period pairing

Prepared for Edward B. Baker III with Codex assistance, 1 December 2026, at 6945e9e.
-/

open CategoryTheory CategoryTheory.Limits DifferentialGeometry Filter Set TopologicalSpace
open scoped ContDiff Manifold Topology ContinuousMap

namespace SmoothPoincare.MasterTwo

section Compact

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]
  [T2Space M] [CompactSpace M]

/-- A smooth closed two-form whose defined period vanishes on all smoothly
extendible real two-cycles has a global smooth one-form primitive. -/
theorem exists_smoothPrimitive_of_zero_periods (b : DifferentialForm I M 2)
    (hb : b.exteriorDerivative = 0)
    (hperiod : (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0) :
    ∃ a : DifferentialForm I M 1, a.exteriorDerivative = b := by
  obtain ⟨n, U, a, hU, hcover, hc, ha⟩ := exists_finite_contracting_chart_primitive_cover b
    (exists_localTwoFormPrimitive b hb)
  obtain ⟨f, hsm, hd⟩ := exists_smooth_period_overlap_gauges b hperiod U hU hc a ha
  exact exists_smoothPrimitive_of_ambient_overlap_potentials (fun i => ⟨U i, hU i⟩)
    hcover b a ha f hsm hd

/-- The closed form is exact precisely when its periods vanish. Both directions
use the same integration cochain on the original compact manifold. -/
theorem smooth_exact_iff_zero_periods (b : DifferentialForm I M 2) (hb : b.exteriorDerivative = 0) :
    (∃ a : DifferentialForm I M 1, a.exteriorDerivative = b) ↔
      (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 := by
  refine ⟨?_, exists_smoothPrimitive_of_zero_periods b hb⟩
  rintro ⟨a, rfl⟩
  rw [integrateSmoothRealSingularChains_stokes_one, ← Category.assoc,
    HomologicalComplex.iCycles_d, zero_comp]

end Compact

section Comparison

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H) (M : Type*) [TopologicalSpace M]
  [ChartedSpace H M] [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] [CompactSpace M] [Nonempty M]

/-- Simplex Stokes, exact relative smoothing and primitive detection for the
concrete degree-two pairing on the unmodified carrier. -/
theorem compactDegreeTwoPeriodData : CompactDegreeTwoPeriodData I M :=
  compactDegreeTwoPeriodData_of_detection I M exists_smoothPrimitive_of_zero_periods

/-- A topological homotopy equivalence with the four-sphere suffices for vanishing
in the smooth degree-two complex of the original compact manifold. -/
theorem isZero_compact_deRham_two_of_sphereType
    (sphereType : M ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) :
    IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2) :=
  (compactDegreeTwoPeriodData I M).isZero_deRham_two (isZero_compact_singularHomology_two sphereType _)

end Comparison

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [T2Space (TangentBundle I M)] [CompactSpace M]
  [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- The original marked inverse with its single-weight Fredholm and two
closed-segment persistence arguments exposed independently. -/
theorem MarkedFiniteAtlasNorms.inverse_of_fredholm_persistence_on_normal_end
    (N₀ : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (primal : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e (-(3/2) : ℝ))
    (adjoint : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests (-(3/2) : ℝ))
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀)
    (sphereType : M ≃ₕ Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) :
    ∃ T : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      T.toContinuousLinearMap = markedGaugeRealization d e δ := by
  let : Nonempty M := ⟨p⟩
  exact N₀.inverse_of_compact_periods_on_normal_end δ hl hr fredholm
    (fun h => ⟨primal h, adjoint h⟩) F₀ hn ho hpos sphereType (compactDegreeTwoPeriodData I M)

end SmoothPoincare.MasterTwo
