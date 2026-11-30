import SmoothPoincare.MasterTwo.WeightedAtlasRealization
import SmoothPoincare.MasterTwo.WeightedWeakCovariantJet
import SmoothPoincare.MasterTwo.WeightedFullGreen
import SmoothPoincare.MasterTwo.WeightedMidpointHarmonic
import SmoothPoincare.MasterTwo.WeightedCompactPoleTests

/-! # Physical equations and analytic inputs for the completed atlas operator
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849 and the atlas, jet and Green results of the same milestone. -/
noncomputable section
open DifferentialGeometry MeasureTheory Filter Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "mid" => (-(3/2) : ℝ)

/-- A single physical value and its weak covariant derivative represent the
completed source vector. The kernel is detected by the explicit transpose
of every original compact scalar and negative two-form test. -/
theorem markedGauge_jet_and_transpose (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ (V : (x : X) → TangentSpace I x) (J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x),
      RepresentsMarkedCovariantJet g e δ z V J ∧
      (z ∈ (markedGaugeRealization d e δ).ker ↔ ∀ v : poleGaugeTargetTests I d,
        ∫ x, (hₑ).inner x (V x) (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0) := by
  obtain ⟨V,J,rep⟩ := exists_representsMarkedCovariantJet g e δ z
  exact ⟨V,J,rep,(rep.representsMarkedValue δ).ker_iff_fullTranspose d e δ⟩

variable {e} {A : MarkedCartesianAtlas C e g}

/-- Apply the two external analytic inputs separately to the finite-cover
complex radius-multiplied map and to the same physical null fields.
Both remaining midpoint vanishings and smooth null regularity are visible. -/
theorem MarkedFiniteAtlasNorms.inverse_of_physical_inputs (N : MarkedFiniteAtlasNorms d A) (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights →
      (N.complexOperator δ).IsFredholm)
    (stability : (∀ t ∈ uIcc mid δ, t ∉ flatAngularExceptionalWeights) →
      (∀ a, IsMarkedSmoothPrimalNull d e δ a → IsMarkedSmoothPrimalNull d e mid a) ∧
      (∀ f β, IsPoleGaugeWeakAdjointNull I d e δ f β → IsPoleGaugeWeakAdjointNull I d e mid f β))
    (regularity : ∀ z ∈ (markedGaugeRealization d e δ).ker,
      ∃ a, RepresentsMarkedPotential e δ z a ∧ IsMarkedSmoothPrimalNull d e δ a)
    (primalMid : ∀ a, IsMarkedSmoothPrimalNull d e mid a → a = 0)
    (adjointMid : ∀ f β, IsPoleGaugeWeakAdjointNull I d e mid f β →
      ∀ᵐ x ∂μ, f x = 0 ∧ β x = 0) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  markedInverse_of_complexFredholm_physicalStability d e δ hl hr
    (fun hδ => (N.complexFredholm_iff δ).mp (fredholm hδ)) stability regularity primalMid adjointMid

end SmoothPoincare.MasterTwo
