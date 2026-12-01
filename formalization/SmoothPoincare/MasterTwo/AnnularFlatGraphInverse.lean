import SmoothPoincare.MasterTwo.AnnularFlatGraph
import SmoothPoincare.MasterTwo.CompactHodgeAnnularCutoffs
import SmoothPoincare.MasterTwo.CompactHodgeRegularity

/-! # The marked inverse with the annular cutoffs and flat graph supplied

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `0e13b02f16fa92df595e5daab4e13a3df39ae233` and the same-session flat graph
proof, M2F-01-B02/flat-graph. Selected lead GPT-6.2 Astra/ultra, bounded helper
configured GPT-6.2 Sol/ultra. Actual serving settings unavailable.
-/

noncomputable section

open DifferentialGeometry Filter Set CategoryTheory.Limits
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- A single fixed choice of the three nested Euclidean annular cutoffs. -/
def markedAnnularCutoffs : Fin 3 → PoleModel → ℝ :=
  Classical.choose exists_markedAnnularEuclideanCutoffs

theorem markedAnnularCutoffs_spec :
    (∀ j, ContDiff ℝ ∞ (markedAnnularCutoffs j)) ∧
    (∀ j, HasCompactSupport (markedAnnularCutoffs j)) ∧
    (∀ j, tsupport (markedAnnularCutoffs j) ⊆ rescaledAnnulus) ∧
    (tsupport (markedAnnularCutoffs 1) ⊆ interior {y | markedAnnularCutoffs 0 y = 1} ∧
      tsupport (markedAnnularCutoffs 2) ⊆ interior {y | markedAnnularCutoffs 1 y = 1}) ∧
    (∀ y ∈ rescaledInnerAnnulus, markedAnnularCutoffs 2 y = 1) :=
  Classical.choose_spec exists_markedAnnularEuclideanCutoffs

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

/-- The coefficient, commutator and embedding estimates for the chosen annuli,
with the absorption condition specialized to flat graph constant one. -/
structure MarkedAnnularRemainingInputs where
  cutoffConstant : ℝ
  embedConstant : ℝ
  coefficientConstant : ℝ
  radiusFloor : ℝ
  tolerance : ℝ
  cutoffNonneg : 0 ≤ cutoffConstant
  embedNonneg : 0 ≤ embedConstant
  radiusFloorPos : 0 < radiusFloor
  tolerancePos : 0 < tolerance
  coefficientNonneg : 0 ≤ coefficientConstant
  absorptionSmall : coefficientConstant * tolerance ≤ 1 / 2
  coefficientProduct : ∀ R ≥ radiusFloor, MarkedAnnularCoefficientClose g C R tolerance →
    ∀ (n : Fin 3) (w : AnnularColumn), ContDiff ℝ ∞ w →
    HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
    annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w) ≤
      annularSobolevNorm n.val univ (rescaledAnnularOperator g C R w) +
        (coefficientConstant * tolerance) * annularSobolevNorm (n.val+1) univ w
  commutator : ∀ R ≥ radiusFloor, MarkedAnnularCoefficientClose g C R tolerance →
    ∀ (n : Fin 3) (u : AnnularColumn), (∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) →
    annularSobolevNorm n.val univ
        (rescaledAnnularOperator g C R (annularCut (markedAnnularCutoffs n) u) -
          annularCut (markedAnnularCutoffs n) (rescaledAnnularOperator g C R u)) +
      annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs n) u) ≤
      cutoffConstant * (if h : 0 < n.val then
        annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs ⟨n.val-1, by omega⟩) u)
        else annularSobolevNorm 0 rescaledAnnulus u)
  innerEmbedding : ∀ (w : AnnularColumn), ContDiff ℝ ∞ w →
    HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
    ∀ y ∈ rescaledInnerAnnulus,
      Real.sqrt (cartesianEnergy (w y)) ≤ embedConstant * annularSobolevNorm 3 univ w

/-- Assemble the original annular input from the remaining estimates and the
proved fixed cutoff and graph fields. -/
def MarkedAnnularRemainingInputs.toEuclideanInputs (data : MarkedAnnularRemainingInputs g C) :
    MarkedAnnularEuclideanInputs g C where
  cut := markedAnnularCutoffs
  cutSmooth := markedAnnularCutoffs_spec.1
  cutCompact := markedAnnularCutoffs_spec.2.1
  cutSupport := markedAnnularCutoffs_spec.2.2.1
  nested := markedAnnularCutoffs_spec.2.2.2.1
  innerOne := markedAnnularCutoffs_spec.2.2.2.2
  graphConstant := 1
  cutoffConstant := data.cutoffConstant
  embedConstant := data.embedConstant
  coefficientConstant := data.coefficientConstant
  radiusFloor := data.radiusFloor
  tolerance := data.tolerance
  graphNonneg := zero_le_one
  cutoffNonneg := data.cutoffNonneg
  embedNonneg := data.embedNonneg
  radiusFloorPos := data.radiusFloorPos
  tolerancePos := data.tolerancePos
  coefficientNonneg := data.coefficientNonneg
  absorptionSmall := by simpa only [one_mul] using data.absorptionSmall
  flatGraph := annularFlatGraph
  coefficientProduct := data.coefficientProduct
  commutator := data.commutator
  innerEmbedding := data.innerEmbedding

variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g C} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- The original marked inverse with the fixed cutoffs, flat graph estimate
and compact Hodge regularity supplied. -/
theorem MarkedFiniteAtlasNorms.inverse_of_remaining_annular_and_global_inputs
    (N₀ : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests (-(3/2) : ℝ))
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularRemainingInputs g C)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_annular_and_global_inputs δ hl hr fredholm stability F₀ hn ho hpos
    (annular.toEuclideanInputs g C) h₁ h₂

end SmoothPoincare.MasterTwo
