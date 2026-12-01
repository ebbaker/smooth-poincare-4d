import SmoothPoincare.MasterTwo.SimplexPeriodInverse
import SmoothPoincare.MasterTwo.RelativeSmoothBoundary
import SmoothPoincare.MasterTwo.FiniteFaceReplacement
import SmoothPoincare.MasterTwo.RelativeBoundaryDefect
import SmoothPoincare.MasterTwo.SmoothContractionPrism

/-! # Relative boundary suppliers for the inverse of the original marked realization

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
-/

open AlgebraicTopology CategoryTheory DifferentialGeometry Filter Set
open scoped ContDiff Manifold Simplicial Topology ContinuousMap

namespace SmoothPoincare.MasterTwo

universe u v w

section FiniteReplacement

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- Simultaneous smoothing is needed only on finite sets of actual tetrahedra and prescribed
smooth boundary triangles. No homotopy operator in other degrees enters this implication. -/
theorem smoothBoundaryFillingTwo_of_finite_replacement
    (replace : ∀ (T : Finset ((TopCat.toSSet.obj (TopCat.of M)) _⦋3⦌))
      (B : Finset ((smoothSingularSubcomplex I M : SSet) _⦋2⦌)),
        Nonempty (FiniteSmoothTetrahedra I M T B)) : SmoothBoundaryFillingTwo I M := by
  intro x y h
  let X := TopCat.toSSet.obj (TopCat.of M)
  let S : SSet := smoothSingularSubcomplex I M
  obtain ⟨T, a, ha⟩ := exists_finite_simplex_presentation X (n := 3) y
  obtain ⟨B, z, hz⟩ := exists_finite_simplex_presentation S (n := 2) x
  obtain ⟨F⟩ := replace T B
  refine ⟨∑ σ : T, (S.ιChainComplex (R := compactPeriodRealCoefficients.{u}) (F.tetra σ)) (a σ.val), ?_⟩
  exact (F.boundary_sum a z (by rw [ha, hz]; exact h.symm)).trans hz

/-- The original boundary may cross charts. It suffices that the defect left by
discarding nonsmooth tetrahedra lies in one smoothly contracting support. -/
theorem smooth_boundary_replacement_of_supported_defect
    (c : (continuousRealSingularChains M).X 3) (z : (smoothRealSingularChains I M).X 2)
    (hc : (smoothRealSingularInclusion I M).f 2 z = (continuousRealSingularChains M).d 3 2 c)
    {A : Set M} (hA : SmoothLocalContraction I A)
    (v : (smoothSupportedRealSingularChains I M A).X 2)
    (hv : (smoothSupportedRealSingularInclusion I M A).f 2 v = relativeBoundaryDefect I M c) :
    ∃ w : (smoothRealSingularChains I M).X 3, (smoothRealSingularChains I M).d 3 2 w = z := by
  let L := smoothSupportedRealSingularInclusion I M A
  have hy := nonsmoothRealSingularRemainder_boundary_of_smooth_boundary I M c z hc
  obtain ⟨w, hw, _⟩ := exists_smoothSupported_boundary_two_of_continuous_boundary hA v
    (nonsmoothRealSingularRemainder I M 3 c) (hy.trans (congrArg ((smoothRealSingularInclusion I M).f 2) hv.symm))
  apply (smooth_boundary_replacement_iff_defect_fills I M c z hc).mpr
  refine ⟨L.f 3 w, ?_⟩
  have hcomm := ConcreteCategory.congr_hom (L.comm 3 2) w
  simpa only [ModuleCat.comp_apply, hw, L, hv] using hcomm

end FiniteReplacement

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [T2Space (TangentBundle I M)] [CompactSpace M]
  [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- Given original relative smooth fillings, smooth primitive detection and the two separate
weighted analytic inputs, the inverse acts on the prescribed marked spaces. -/
theorem MarkedFiniteAtlasNorms.inverse_of_relative_boundary_on_normal_end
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
    (hfill : SmoothBoundaryFillingTwo I M)
    (hdetect : ∀ b : DifferentialForm I M 2, b.exteriorDerivative = 0 →
      (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = b) :
    ∃ T : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      T.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_smooth_period_detection_on_normal_end δ hl hr fredholm stability F₀ hn ho hpos sphereType
    (mono_smoothRealSingularHomologyMap_two_iff.mpr hfill) hdetect

end SmoothPoincare.MasterTwo
