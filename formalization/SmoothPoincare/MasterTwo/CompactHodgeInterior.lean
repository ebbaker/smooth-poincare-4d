import SmoothPoincare.MasterTwo.CompactHodgeFourierEntry
import SmoothPoincare.MasterTwo.CompactHodgeGerms
import SmoothPoincare.MasterTwo.CompactHodgeSymbol
import SmoothPoincare.MasterTwo.WeightedPrimalInteriorRegularity

/-! # Compact chart entry and the original marked inverse
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19b with the compact chart, Fourier and gluing results. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set Metric TopologicalSpace
open CategoryTheory.Limits FourierTransform
open scoped Manifold ContDiff Topology SchwartzMap

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p z : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩

/-- Each scalar flux of this same compact field has an order-minus-three
tempered distribution on extending only that coefficient by zero from the ball. -/
theorem CompactPoleL1WeakNegative.flux_memSobolev [SigmaCompactSpace M]
    {F : M → PoleTwoForm} (h : CompactPoleL1WeakNegative d F) (chart : SmoothPoleChart I M z)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ chart.chart.target)
    (A : M → PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))
    (hA : A = (fun q => (d.scale q).formWedge) ∨ A = (fun q => (d.scale q).formMetric))
    (ξ η : PoleModel →L[ℝ] ℝ) :
    let f := fun x => compactHodgeFlux g chart A F x ξ η
    let u := (ball (0 : PoleModel) R).indicator (fun x => (f x : ℂ))
    ∃ hu : Integrable u, TemperedDistribution.MemSobolev (-3) 2
      (hu.toL1 u : 𝓢'(PoleModel, ℂ)) ∧
      (∫ k, (1 + ‖k‖ ^ 2) ^ (-3 : ℝ) * ‖𝓕 u k‖ ^ 2) ≤
        (∫ x in ball (0 : PoleModel) R, ‖f x‖) ^ 2 *
          (∫ k : PoleModel, (1 + ‖k‖ ^ 2) ^ (-3 : ℝ)) := by
  have tests := h.chartTests chart hR
  have hi : IntegrableOn (fun x => compactHodgeFlux g chart A F x ξ η) (ball 0 R) := by
    rcases hA with rfl | rfl
    · exact tests.1.1 ξ η
    · exact tests.2.1 ξ η
  obtain ⟨hs, _, hb⟩ := compactHodgeFourierEntry_onBall hi
  exact ⟨hi.ofReal.integrable_indicator isOpen_ball.measurableSet, hs, hb⟩

local notation "X" => poleOpen p
variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {A : MarkedCartesianAtlas C e g}
local notation "mid" => (-(3/2) : ℝ)

/-- The marked inverse with compact regularity localized to true open-submanifold germs,
including a germ at the pole, for the original volume. -/
theorem MarkedFiniteAtlasNorms.inverse_of_local_compact_hodge_germs (N₀ : MarkedFiniteAtlasNorms d A)
    (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N₀.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e mid ∧
      N₀.formalAdjointNullTests δ ⊆ N₀.formalAdjointNullTests mid)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularEuclideanInputs g C)
    (localReg : ∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      CompactHodgeHasLocalRepresentatives g F)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := X) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  N₀.inverse_of_compact_and_annular_inputs δ hl hr fredholm stability F₀ hn ho hpos annular
    ((compactHodge_regularSupplier_iff_local g d).mpr localReg) h₁ h₂

end SmoothPoincare.MasterTwo
