import SmoothPoincare.MasterTwo.WeightedPrimalChartGerms
import SmoothPoincare.MasterTwo.WeightedPrimalNullInputs
import SmoothPoincare.MasterTwo.WeightedRescaledInteriorEstimate
import SmoothPoincare.MasterTwo.WeightedDeRhamPrimitives
import SmoothPoincare.MasterTwo.WeightedLocalScalarRegularity
import SmoothPoincare.MasterTwo.WeightedCompactDistribution

/-! # Marked inverse from local analytic and cohomological inputs
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a. The external Fredholm and interval theorems refer to the actual complex rD. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set
open CategoryTheory.Limits
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] [CompactSpace M] {p : M} [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {d : RiemannianHodgeContract I g ν p s} {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "mid" => (-(3/2) : ℝ)

/-- Interior ellipticity at the represented primal values on the actual puncture.
The conclusion only concerns Euclidean germs, independent of the weak derivative. -/
def MarkedPrimalInteriorEntry (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C) : Prop :=
  ∀ (z : PoleGaugeSobolevCompletion I e g mid) (V : (x : X) → TangentSpace I x)
    (J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x),
    RepresentsMarkedCovariantJet g e mid z V J → ∀ q : X,
    MarkedPrimalChartEquation d e V q → HasSmoothPrimalChartGerm (g := g) e V q

/-- The two completed midpoint vanishings from chart regularity, annular control
and the vanishing de Rham objects on their respective manifolds. -/
theorem marked_midpoint_nulls_of_interior_inputs
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (primal : MarkedPrimalInteriorEntry d e)
    (scalar : MarkedScalarChartWeakEntry (g := g) e)
    (annular : ∀ a, IsMarkedSmoothPrimalNull d e mid a → A.HasMidpointAnnularEstimate a)
    (compactReg : ∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      ∃ B : DifferentialForm I M 2,
        (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] F ∧ B.exteriorDerivative = 0)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := X) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    (markedGaugeRealization d e mid).ker = ⊥ ∧ (markedGaugeRealization d e mid).rangeᗮ = ⊥ := by
  constructor
  · exact midpoint_primal_kernel_of_regularity_and_primitive A F₀ hn ho
      (fun z V J rep h => smooth_primal_of_euclidean_chart_germs d e rep h (primal z V J rep))
      (exists_function_primitive_of_isZero_deRham_one h₁)
      (fun a F h ha => A.midpoint_primitive_oscillation_of_annularEstimate F₀ hn ho a F h.1 ha (annular a h))
  · exact midpoint_adjoint_rangeOrthogonal_of_L1_compact_suppliers d e A F₀ hn ho
      (midpoint_adjoint_scalar_regular_of_chart_weak_entry d e scalar) compactReg
      (exists_primitive_of_isZero_deRham 1 h₂)

/-- With Theorem 6.2 supplied at one weight and Lemma 7.1 supplied on the closed
segment for the same distributions, the geometric inputs yield the real inverse of D. -/
theorem MarkedFiniteAtlasNorms.inverse_of_interior_inputs (N : MarkedFiniteAtlasNorms d A)
    (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e mid ∧
      N.formalAdjointNullTests δ ⊆ N.formalAdjointNullTests mid)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (primal : MarkedPrimalInteriorEntry d e)
    (scalar : MarkedScalarChartWeakEntry (g := g) e)
    (hpos : 0 < poleTopFrameValue ν F₀)
    (annular : MarkedAnnularEuclideanInputs g C)
    (compactReg : ∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      ∃ B : DifferentialForm I M 2,
        (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] F ∧ B.exteriorDerivative = 0)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := X) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ := by
  obtain ⟨hk, ha⟩ := marked_midpoint_nulls_of_interior_inputs (A := A) F₀ hn ho primal scalar
    (fun a ha => A.midpoint_annularEstimate_of_euclidean d F₀ hn ho hpos annular a ha.2) compactReg h₁ h₂
  exact N.inverse_of_null_distributions δ hl hr fredholm stability hk ha

end SmoothPoincare.MasterTwo
