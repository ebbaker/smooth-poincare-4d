import SmoothPoincare.MasterTwo.WeightedMidpointRemoval
import SmoothPoincare.MasterTwo.WeightedTargetRepresentative

/-! # Conditional vanishing of the physical midpoint adjoint
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 797cedb and the integrated scalar and compact weak removal results. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter
open scoped Manifold ContDiff Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} [SigmaCompactSpace (poleOpen p)]
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "X" => poleOpen p

/-- A compact-metric null extension restricts to the same zero coefficient
field almost everywhere for the physical measure on the original puncture. -/
theorem compactPoleExtendTwoForm_ae_zero_to_physical [SigmaCompactSpace M]
    (e : MarkedEndRadius I C) (β : X → PoleTwoForm)
    (h : compactPoleExtendTwoForm β =ᵐ[riemannianVolumeMeasure I M g] 0) :
    β =ᵐ[poleGaugeVolume I e g] 0 := by
  let μg := riemannianVolumeMeasure I X (g.restrictOpen X)
  let incl : X → M := Subtype.val
  have he : Topology.IsOpenEmbedding incl := (poleOpen p).isOpen.isOpenEmbedding_subtypeVal
  have hm : Measure.map incl μg = (riemannianVolumeMeasure I M g).restrict X :=
    map_riemannianVolumeMeasure_restrictOpen g X
  have hmap : compactPoleExtendTwoForm β =ᵐ[Measure.map incl μg] 0 := by
    rw [hm]
    exact ae_restrict_of_ae h
  have hsub : β =ᵐ[μg] 0 :=
    (he.measurableEmbedding.ae_map_iff.mp hmap).mono fun q hq => by
      change compactPoleExtendTwoForm β q.val = 0 at hq
      rw [compactPoleExtendTwoForm_subtype] at hq
      exact hq
  let u : C^∞⟮I, X; ℝ⟯ := ⟨e.logFactor, e.smooth_logFactor⟩
  change β =ᵐ[riemannianVolumeMeasure I X (conformalMetric (g.restrictOpen X) u)] 0
  rw [riemannianVolumeMeasure_conformalMetric]
  exact (withDensity_absolutelyContinuous _ _).ae_le hsub

variable [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace (poleOpen p)]

/-- Punctured scalar regularity and a smooth, negative, exact compact
representative for each scalar-free midpoint weak null imply vanishing of
the actual real completed gauge range annihilator. -/
theorem midpoint_adjoint_rangeOrthogonal_of_regularity_exactness
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (A : MarkedCartesianAtlas C e g)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (scalarRegularity : ∀ (f : X → ℝ) (β : X → PoleTwoForm),
      IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
      ∃ F : C^∞⟮I, X; ℝ⟯, f =ᵐ[poleGaugeVolume I e g] F)
    (compactRegularityExactness : ∀ β : X → PoleTwoForm,
      IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β →
      ∃ B : DifferentialForm I M 2,
        (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] compactPoleExtendTwoForm β ∧
        (∀ q, (d.scale q).formStar (B q) = -B q) ∧
        ∃ a : DifferentialForm I M 1, a.exteriorDerivative = B) :
    (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥ := by
  apply markedGauge_midpoint_adjoint_of_physical_weak d e
  intro f β h
  obtain ⟨F, hF⟩ := scalarRegularity f β h
  have hFzero := midpoint_adjoint_scalar_zero_of_weighted_energy d e A F₀ hn ho F β
    (h.congr_scalar hF)
  have hf0 : f =ᵐ[poleGaugeVolume I e g] 0 := hF.trans (Eventually.of_forall hFzero)
  have hnull0 := h.congr_scalar hf0
  obtain ⟨B, hB, hneg, a, ha⟩ := compactRegularityExactness β hnull0
  have hB0 := compact_adjoint_zero_of_smooth_exact hnull0 B a ha hB hneg
  have hExt : compactPoleExtendTwoForm β =ᵐ[riemannianVolumeMeasure I M g] 0 :=
    hB.symm.trans (Eventually.of_forall fun q => by rw [hB0]; rfl)
  exact hf0.and (compactPoleExtendTwoForm_ae_zero_to_physical e β hExt)

end SmoothPoincare.MasterTwo
