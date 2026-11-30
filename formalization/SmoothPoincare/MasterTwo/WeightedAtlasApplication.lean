import SmoothPoincare.MasterTwo.WeightedLinkChartJet
import SmoothPoincare.MasterTwo.WeightedCoreChartBounds
import SmoothPoincare.MasterTwo.WeightedCoreTargetTrivialization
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

/-- Ordinary uncorrected first jets on each actual compact cutoff support
have a two-sided comparison with the physical first-order form. -/
theorem MarkedFiniteAtlasNorms.coreSourceCoordinates (N : MarkedFiniteAtlasNorms d A)
    (i : N.core.centers) (δ : ℝ) :
    ∃ m > 0, ∃ b > 0, ∀ q ∈ tsupport (N.cutoff (.inl i)), ∀ v : CoreJetArray,
      m * ‖v‖^2 ≤ coreJetQuadratic e g i δ (extChartAt I (i : X) q) v ∧
      coreJetQuadratic e g i δ (extChartAt I (i : X) q) v ≤ b * ‖v‖^2 := by
  let K := tsupport (N.cutoff (.inl i))
  let c := markedCoreChart (I := I) (i : X)
  have hK : IsCompact K := (N.coreSupport i).1
  have hU : K ⊆ c.source := by
    change K ⊆ (extChartAt I (i : X)).source
    simpa only [extChartAt_source] using (N.coreSupport i).2
  have hc : IsCompact (c '' K) := hK.image_of_continuousOn (c.contMDiffOn.continuousOn.mono hU)
  obtain ⟨m,hm,b,hb,h⟩ := coreJetQuadratic_compact_bounds e g i δ hc
    (fun _ ⟨q,hq,he⟩ => he ▸ c.map_source (hU hq))
  exact ⟨m,hm,b,hb,fun q hq => h _ ⟨q,hq,rfl⟩⟩

/-- A smooth negative target readout with its actual bounds on the selected
finite patch. Every original target test may be substituted in the bounds. -/
theorem MarkedFiniteAtlasNorms.coreTargetCoordinates (N : MarkedFiniteAtlasNorms d A)
    (i : N.core.centers) :
    let K := tsupport (N.cutoff (.inl i))
    ∃ (U : Set X) (_ : IsOpen U) (_ : K ⊆ U) (b : Fin 3 → DifferentialForm I X 2),
      (∀ (a : DifferentialForm I X 2) (j : Fin 3),
        ContMDiffOn I 𝓘(ℝ) ∞ (fun x => markedCoreProjectedRead d e b a x j) U) ∧
      ∃ m M : ℝ, 0 < m ∧ 0 < M ∧ ∀ x ∈ K, ∀ u : poleGaugeTargetTests I d,
        let t := (d.scale x.val).conformal (e.logFactor x)
        let phys := (u.val.1 x)^2 + t.formMetric (u.val.2 x) (u.val.2 x)
        let coord := (u.val.1 x)^2 + cartesianEnergy (markedCoreProjectedRead d e b u.val.2 x)
        m * coord ≤ phys ∧ phys ≤ M * coord := by
  let K := tsupport (N.cutoff (.inl i))
  have hK : IsCompact K := (N.coreSupport i).1
  have hU : K ⊆ (markedCoreChart (I := I) (i : X)).source := by
    change K ⊆ (extChartAt I (i : X)).source
    simpa only [extChartAt_source] using (N.coreSupport i).2
  obtain ⟨U,hOpen,hKU,_,b,_,_,hb⟩ := exists_markedCoreProjectedFrame d e i hK.isClosed hU
  refine ⟨U,hOpen,hKU,b,?_,markedCoreProjectedScalarEnergy_bounds d e b hK (fun x hx => hb x (hKU hx))⟩
  intro a j
  apply markedCoreProjectedRead_smoothOn
  intro x hx
  obtain ⟨E,hE⟩ := hb x hx
  exact (markedCoreTargetGram_posDef d e b x E hE).det_pos.ne'

omit [I.Boundaryless] in
/-- The ordinary log/angular source bounds on the actual stationary link
patch, after multiplying the original global potential by its own cutoff. -/
theorem MarkedFiniteAtlasNorms.linkSourceCoordinates (N : MarkedFiniteAtlasNorms d A)
    (i : N.link.centers) :
    let c := extChartAt (𝓡 3) (i : MarkedCrossSection)
    ∃ m > 0, ∃ b > 0, ∀ θ ∈ tsupport (N.link.partition i), ∀ z : ℝ, N.L < Real.exp z →
      ∀ (a : poleGaugeTests I (p := p)) (j : Fin 4),
      let v := markedLocalizedPotential (N.cutoff (.inr i)) a
      let f := fun y => A.potentialValue v.val y j
      let l := Real.exp z • fderiv ℝ f (markedLogChartMap i (z,c θ))
      m * ‖l‖ ≤ ‖fderiv ℝ (f ∘ markedLogChartMap i) (z,c θ)‖ ∧
      ‖fderiv ℝ (f ∘ markedLogChartMap i) (z,c θ)‖ ≤ b * ‖l‖ := by
  let c := extChartAt (𝓡 3) (i : MarkedCrossSection)
  let K := tsupport (N.link.partition i)
  have hK : IsCompact K := (isClosed_tsupport _).isCompact
  have hU : K ⊆ c.source := by simpa only [c,extChartAt_source] using N.link.subordinate i
  have hc : IsCompact (c '' K) := hK.image_of_continuousOn
    ((continuousOn_extChartAt (I := 𝓡 3) (x := (i : MarkedCrossSection))).mono hU)
  obtain ⟨m,hm,b,hb,h⟩ := A.logChartPotential_bounds i hc
    (fun _ ⟨θ,hθ,he⟩ => he ▸ c.map_source (hU hθ))
  exact ⟨m,hm,b,hb,fun θ hθ z hz a j => h _ ⟨θ,hθ,rfl⟩ z (N.exterior.trans_lt hz) _ j⟩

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
