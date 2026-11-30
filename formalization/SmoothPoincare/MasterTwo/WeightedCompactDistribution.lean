import SmoothPoincare.MasterTwo.WeightedCompactNegativeRegularity

/-! # Global integrability of the compact midpoint adjoint extension
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a1b7e40846bdc36cdfca3a49886a755389 and the E03-C return. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Metric Set
open scoped Manifold ContDiff Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "X" => poleOpen p
local notation "μM" => riemannianVolumeMeasure I M g
local notation "μX" => riemannianVolumeMeasure I X (g.restrictOpen X)

/-- Integrability of the compact metric norm together with the two weak Hodge
equations. The tested codifferential follows from `weakNegative.coclosed`. -/
structure CompactPoleL1WeakNegative [SigmaCompactSpace M] (d : RiemannianHodgeContract I g ν p s)
    (F : M → PoleTwoForm) : Prop where
  integrable_norm : Integrable (fun q => Real.sqrt ((d.scale q).formMetric (F q) (F q))) μM
  weakNegative : CompactPoleWeakNegative d F

/-- The weak exterior derivative and codifferential tests use one field,
one smooth test form and the original compact volume. -/
theorem CompactPoleL1WeakNegative.hodgeTests [SigmaCompactSpace M]
    {d : RiemannianHodgeContract I g ν p s} {F : M → PoleTwoForm}
    (h : CompactPoleL1WeakNegative d F) (a : DifferentialForm I M 1) :
    let W := fun q => (d.scale q).formWedge (a.exteriorDerivative q) (F q)
    let J := fun q => (d.scale q).formMetric (a.exteriorDerivative q) (F q)
    (Integrable W μM ∧ (∫ q, W q ∂μM) = 0) ∧ (Integrable J μM ∧ (∫ q, J q ∂μM) = 0) :=
  ⟨h.weakNegative.2 a, h.weakNegative.coclosed a⟩

omit [I.Boundaryless] in
private theorem integrableOn_compactPoleBall_of_pullback [SigmaCompactSpace M]
    (C : SmoothPoleChart I M p) {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {f : M → ℝ} (h : Integrable (f ∘ C.chart.symm) (compactPoleBallVolume g C R)) :
    IntegrableOn f (C.chart.symm '' ball 0 R) μM := by
  let U := C.chart.symm '' ball (0 : PoleModel) R
  let μB := compactPoleBallVolume g C R
  have hB := ball_subset_closedBall.trans hR
  have hU : IsOpen U := image_opens_isOpen C.chart.symm (U := ⟨_, isOpen_ball⟩) hB
  have hUs : U ⊆ C.chart.source := by
    rintro _ ⟨x, hx, rfl⟩
    exact C.chart.map_target (hB hx)
  have hc : AEMeasurable C.chart ((μM).restrict U) :=
    (C.chart.contMDiffOn.continuousOn.mono hUs).aemeasurable hU.measurableSet
  have hsymm : AEMeasurable C.chart.symm μB :=
    ((C.chart.symm.contMDiffOn.continuousOn.mono hB).aemeasurable (μ := volume) measurableSet_ball)
      |>.mono_ac (withDensity_absolutelyContinuous _ _)
  have hae : ∀ᵐ x ∂μB, x ∈ ball (0 : PoleModel) R :=
    (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem measurableSet_ball)
  have hmap : Measure.map C.chart ((μM).restrict U) = μB := by
    rw [← compactPoleBallVolume_map g C hR] at hc ⊢
    rw [AEMeasurable.map_map_of_aemeasurable hc hsymm]
    exact (Measure.map_congr (hae.mono fun x hx => C.chart.right_inv (hB hx))).trans Measure.map_id
  have hroundtrip : (f ∘ C.chart.symm) ∘ C.chart =ᵐ[(μM).restrict U] f :=
    (ae_restrict_mem hU.measurableSet).mono fun q hq => congrArg f (C.chart.left_inv (hUs hq))
  have h' : Integrable (f ∘ C.chart.symm) (Measure.map C.chart ((μM).restrict U)) := hmap.symm ▸ h
  exact (h'.comp_aemeasurable hc).congr hroundtrip

private theorem compactPole_midpoint_norm_integrableOn_puncture_compact [SigmaCompactSpace X]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    {K : Set X} (hK : IsCompact K) :
    IntegrableOn (fun x => Real.sqrt ((d.scale x.val).formMetric (β x) (β x))) K μX := by
  let w (x : X) := (e.radius x)⁻¹ * (d.scale x.val).formMetric (β x) (β x)
  let v (x : X) := Real.sqrt ((d.scale x.val).formMetric (β x) (β x))
  have hw : Integrable w μX := midpoint_weak_adjoint_compact_mass d e β hβ
  have hr : Continuous e.radius := e.smooth.continuous
  let : IsFiniteMeasureOnCompacts μX := riemannianVolumeMeasure_isFiniteMeasureOnCompacts _
  have hri : IntegrableOn e.radius K μX := hr.continuousOn.integrableOn_compact hK
  have hsq (x : X) : w x * e.radius x = (v x)^2 := by
    dsimp only [w, v]
    rw [Real.sq_sqrt ((d.scale x.val).formMetric_nonneg (β x)), mul_comm _ (e.radius x),
      ← mul_assoc, mul_inv_cancel₀ (e.positive x).ne', one_mul]
  have hv : AEStronglyMeasurable v μX := by
    refine (Real.continuous_sqrt.comp_aestronglyMeasurable
      (hw.aestronglyMeasurable.mul hr.measurable.aestronglyMeasurable)).congr ?_
    exact Eventually.of_forall fun x => by
      change Real.sqrt (w x * e.radius x) = v x
      rw [hsq, Real.sqrt_sq (Real.sqrt_nonneg _)]
  apply ((hw.restrict.add hri).const_mul (1/2 : ℝ)).mono' hv.restrict
  exact Eventually.of_forall fun x => by
    change ‖v x‖ ≤ (1/2 : ℝ) * (w x + e.radius x)
    rw [Real.norm_of_nonneg (Real.sqrt_nonneg _)]
    have hrx := e.positive x
    apply (mul_le_mul_iff_right₀ hrx).mp
    nlinarith only [hsq x, sq_nonneg (v x - e.radius x)]

/-- The same zero extension as in the weak wedge theorem has globally
integrable norm for the original compact metric and volume. -/
theorem compactPoleExtendTwoForm_integrable_midpoint_norm [CompactSpace M] [SigmaCompactSpace X]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β) :
    let F := compactPoleExtendTwoForm β
    Integrable (fun q => Real.sqrt ((d.scale q).formMetric (F q) (F q))) μM := by
  let f (q : M) := Real.sqrt ((d.scale q).formMetric (compactPoleExtendTwoForm β q)
    (compactPoleExtendTwoForm β q))
  obtain ⟨R, hRpos, hR, hB⟩ := compactPoleBallVolume_integrable_midpoint_norm d e β hβ
  let U := C.chart.symm '' ball (0 : PoleModel) R
  have hU : IsOpen U := image_opens_isOpen C.chart.symm (U := ⟨_, isOpen_ball⟩)
    (ball_subset_closedBall.trans hR)
  have hp : p ∈ U := by
    refine ⟨0, by simpa using hRpos, ?_⟩
    rw [← C.pole_eq_zero]
    exact C.chart.left_inv C.pole_mem
  have hnear : IntegrableOn f U μM := integrableOn_compactPoleBall_of_pullback C hR hB
  let incl : X → M := Subtype.val
  have he : Topology.IsOpenEmbedding incl := (poleOpen p).isOpen.isOpenEmbedding_subtypeVal
  have hsub : Uᶜ ⊆ X := by
    intro q hq
    change q ≠ p
    rintro rfl
    exact hq hp
  have hsubRange : Uᶜ ⊆ range incl := fun q hq => ⟨⟨q, hsub hq⟩, rfl⟩
  have hK : IsCompact (incl ⁻¹' Uᶜ) := he.isEmbedding.isInducing.isCompact_preimage'
    hU.isClosed_compl.isCompact hsubRange
  have hMi : Measure.map incl ((μX).restrict (incl ⁻¹' Uᶜ)) = (μM).restrict Uᶜ := by
    rw [← he.measurableEmbedding.restrict_map, map_riemannianVolumeMeasure_restrictOpen g X,
      Measure.restrict_restrict hU.measurableSet.compl, inter_eq_self_of_subset_left hsub]
  have hfar : IntegrableOn f Uᶜ μM := by
    change Integrable f ((μM).restrict Uᶜ)
    rw [← hMi, he.measurableEmbedding.integrable_map_iff]
    exact (compactPole_midpoint_norm_integrableOn_puncture_compact d e β hβ hK).congr
      (Eventually.of_forall fun q => by simp only [Function.comp_apply, incl, f,
        compactPoleExtendTwoForm_subtype])
  rw [← integrableOn_univ, ← union_compl_self U]
  exact hnear.union hfar

/-- Global compact integrability and both weak Hodge equations for the
actual scalar-free adjoint extension, all in the original metric. -/
theorem compactPoleL1WeakNegative_of_midpoint_adjoint [CompactSpace M] [SigmaCompactSpace X]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β) :
    CompactPoleL1WeakNegative d (compactPoleExtendTwoForm β) where
  integrable_norm := compactPoleExtendTwoForm_integrable_midpoint_norm d e β hβ
  weakNegative := compactPoleWeakNegative_of_midpoint_adjoint d e β hβ

variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)]

/-- Compact elliptic regularity need only treat an integrable tested field.
Degree-two exactness remains a separate smooth de Rham input. -/
theorem midpoint_adjoint_rangeOrthogonal_of_L1_compact_suppliers
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (A : MarkedCartesianAtlas C e g)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (scalarRegularity : ∀ (f : X → ℝ) (β : X → PoleTwoForm),
      IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
      ∃ F : C^∞⟮I, X; ℝ⟯, f =ᵐ[poleGaugeVolume I e g] F)
    (compactRegularity : ∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[μM] F ∧
        B.exteriorDerivative = 0)
    (deRhamExactness : ∀ B : DifferentialForm I M 2, B.exteriorDerivative = 0 →
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = B) :
    (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥ := by
  apply midpoint_adjoint_rangeOrthogonal_of_regularity_exactness d e A F₀ hn ho scalarRegularity
  intro β hβ
  have hw := compactPoleL1WeakNegative_of_midpoint_adjoint d e β hβ
  obtain ⟨B, hB, hclosed⟩ := compactRegularity _ hw
  exact ⟨B, hB, compactPole_smooth_negative_of_ae_eq d hw.weakNegative.1 B hB,
    deRhamExactness B hclosed⟩

end SmoothPoincare.MasterTwo
