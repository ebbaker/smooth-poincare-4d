import SmoothPoincare.MasterTwo.WeightedCompactAdjointNull

/-! # Compact midpoint weak negativity and independent exactness
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a1b7e40846bdc36cdfca3a49886a755389. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter
open scoped Bundle Manifold ContDiff Topology RealInnerProductSpace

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

/-- The tested closedness equation and negative chirality for the same
coefficient field with the original compact metric and orientation. -/
def CompactPoleWeakNegative [SigmaCompactSpace M] (d : RiemannianHodgeContract I g ν p s)
    (F : M → PoleTwoForm) : Prop :=
  (∀ᵐ q ∂μM, (d.scale q).formStar (F q) = -(F q)) ∧
  ∀ a : DifferentialForm I M 1,
    let T := fun q => (d.scale q).formWedge (a.exteriorDerivative q) (F q)
    Integrable T μM ∧ (∫ q, T q ∂μM) = 0

/-- The degree-two weak codifferential equation follows from weak closure
and negative chirality, with the same compact volume. -/
theorem CompactPoleWeakNegative.coclosed [SigmaCompactSpace M]
    {d : RiemannianHodgeContract I g ν p s} {F : M → PoleTwoForm}
    (h : CompactPoleWeakNegative d F) (a : DifferentialForm I M 1) :
    let T := fun q => (d.scale q).formMetric (a.exteriorDerivative q) (F q)
    Integrable T μM ∧ (∫ q, T q ∂μM) = 0 := by
  obtain ⟨hint, hzero⟩ := h.2 a
  have he : (fun q => (d.scale q).formMetric (a.exteriorDerivative q) (F q)) =ᵐ[μM]
      (fun q => -((d.scale q).formWedge (a.exteriorDerivative q) (F q))) := by
    filter_upwards [h.1] with q hq
    let t := d.scale q
    let v : PoleTwoForm := a.exteriorDerivative q
    have hw := DFunLike.congr_fun (t.formMetric_formStar v) (F q)
    rw [t.formStar_symmetric, hq, map_neg] at hw
    change -(t.formMetric v (F q)) = t.formWedge v (F q) at hw
    change t.formMetric v (F q) = -t.formWedge v (F q)
    rw [← hw, neg_neg]
  refine ⟨hint.neg.congr he.symm, ?_⟩
  exact (integral_congr_ae he).trans (by rw [integral_neg, hzero, neg_zero])

/-- Compact weak negativity is inherited by the actual zero extension of the
scalar-free adjoint. The density change uses its strict positivity. -/
theorem compactPoleWeakNegative_of_midpoint_adjoint [CompactSpace M] [SigmaCompactSpace X]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β) :
    CompactPoleWeakNegative d (compactPoleExtendTwoForm β) := by
  refine ⟨?_, compactPole_weak_adjoint_wedge_global d e β hβ⟩
  let μX := riemannianVolumeMeasure I X (g.restrictOpen X)
  let μh := poleGaugeVolume I e g
  let u : C^∞⟮I, X; ℝ⟯ := ⟨e.logFactor, e.smooth_logFactor⟩
  let w := fun x : X => Real.exp ((Module.finrank ℝ PoleModel : ℝ) * e.logFactor x)
  have hw : Measurable w :=
    (Real.continuous_exp.comp (continuous_const.mul e.smooth_logFactor.continuous)).measurable
  have hAc : μX ≪ μh := by
    change μX ≪ riemannianVolumeMeasure I X (conformalMetric (g.restrictOpen X) u)
    rw [riemannianVolumeMeasure_conformalMetric, ← Measure.ae_le_iff_absolutelyContinuous]
    intro P hP
    exact ((ae_withDensity_iff hw.ennreal_ofReal).mp hP).mono fun x hx =>
      hx (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).ne'
  let P := fun q : M =>
    (d.scale q).formStar (compactPoleExtendTwoForm β q) = -(compactPoleExtendTwoForm β q)
  have hneg : ∀ᵐ x : X ∂μX,
      ((d.scale x.val).conformal (e.logFactor x)).formStar (β x) = -β x := hAc.ae_le hβ.1
  have hsub : ∀ᵐ x : X ∂μX, P x.val := hneg.mono fun x hx => by
    rw [PoleFibreScale.conformal_formStar] at hx
    simpa only [P, compactPoleExtendTwoForm_subtype] using hx
  have hval : Topology.IsOpenEmbedding (Subtype.val : X → M) :=
    (poleOpen p).isOpen.isOpenEmbedding_subtypeVal
  have hme := hval.measurableEmbedding
  have hrestrict : ∀ᵐ q ∂(μM).restrict X, P q := by
    rw [← map_riemannianVolumeMeasure_restrictOpen g X]
    exact (hme.ae_map_iff (μ := μX) (p := P)).mpr hsub
  refine (ae_imp_of_ae_restrict hrestrict).mono fun q hq => ?_
  by_cases hqX : q ∈ X
  · exact hq hqX
  · simp only [compactPoleExtendTwoForm, dite_eq_right hqX, map_zero, neg_zero]

/-- The compact metric norm of the actual extension is integrable across the
pole. Recover its measurability from the midpoint mass away from the null point. -/
theorem compactPoleBallVolume_integrable_midpoint_norm [CompactSpace M] [SigmaCompactSpace X]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β) :
    ∃ R > 0, Metric.closedBall (0 : PoleModel) R ⊆ C.chart.target ∧
      Integrable (compactPoleTestFormNorm d C (compactPoleExtendTwoForm β))
        (compactPoleBallVolume g C R) := by
  obtain ⟨R, hR, hC, ⟨K, _, hK⟩, hr⟩ := e.exists_compactPoleTestBall (g := g)
  let μ := compactPoleBallVolume g C R
  let v := compactPoleTestFormNorm d C (compactPoleExtendTwoForm β)
  have hmass : Integrable (fun x => ‖x‖ * (v x)^2) μ :=
    compactPoleBallVolume_midpoint_mass d e β hβ hC hr
  obtain ⟨h0, hinv, _⟩ := compactPoleBallVolume_cutoff_estimates g C hK
  have hv (x : PoleModel) : 0 ≤ v x := Real.sqrt_nonneg _
  have hvm : AEStronglyMeasurable v μ := by
    have hN : AEStronglyMeasurable (fun x : PoleModel => ‖x‖⁻¹) μ :=
      continuous_norm.measurable.inv.aestronglyMeasurable
    refine (Real.continuous_sqrt.comp_aestronglyMeasurable
      (hmass.aestronglyMeasurable.mul hN)).congr ?_
    filter_upwards [h0] with x hx
    change Real.sqrt ((‖x‖ * (v x)^2) * ‖x‖⁻¹) = v x
    rw [← div_eq_mul_inv, mul_div_cancel_left₀ _ (norm_ne_zero_iff.mpr hx), Real.sqrt_sq (hv x)]
  refine ⟨R, hR, hC, midpoint_integrable_of_compact_mass μ (by norm_num : 0 ≤ (1 : ℝ))
    h0 hmass hinv hvm (Eventually.of_forall fun x => ?_)⟩
  rw [Real.norm_of_nonneg (hv x), one_mul]

omit [I.Boundaryless] in
/-- A smooth representative of an a.e. negative field is negative everywhere.
The comparison uses continuous coordinates in the original two-form bundle. -/
theorem compactPole_smooth_negative_of_ae_eq [SigmaCompactSpace M]
    (d : RiemannianHodgeContract I g ν p s) {F : M → PoleTwoForm}
    (hneg : ∀ᵐ q ∂μM, (d.scale q).formStar (F q) = -(F q))
    (B : DifferentialForm I M 2) (hB : (fun q => (B q : PoleTwoForm)) =ᵐ[μM] F) :
    ∀ q, (d.scale q).formStar (B q) = -(B q) := by
  let S := d.star I B
  have hS (y : M) : (S y : PoleTwoForm) = (d.scale y).formStar (B y) := rfl
  let : (μM).IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure _
  intro q
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) q
  let repr (B : DifferentialForm I M 2) (y : M) := (E ⟨y, B y⟩).2
  have hrepr (B : DifferentialForm I M 2) : ContinuousOn (repr B) E.baseSet := by
    intro y hy
    exact ((Bundle.Trivialization.contMDiffAt_section_iff E hy).mp
      (B.contMDiff_toFun y)).continuousAt.continuousWithinAt
  have hcoord (A : DifferentialForm I M 2) {y : M} (hy : y ∈ E.baseSet) :
      repr A y = E.continuousLinearMapAt ℝ y (A y) :=
    (E.continuousLinearMapAt_apply_of_mem ℝ hy (A y)).symm
  have hm : ∀ᵐ y ∂(μM).restrict E.baseSet, y ∈ E.baseSet :=
    ae_restrict_mem E.open_baseSet.measurableSet
  have hae : repr S =ᵐ[(μM).restrict E.baseSet] fun y => -(repr B y) := by
    filter_upwards [hm, ae_restrict_of_ae hneg, ae_restrict_of_ae hB] with y hy hneg' he
    have hval : (S y : PoleTwoForm) = -(B y : PoleTwoForm) := by
      change (B y : PoleTwoForm) = F y at he
      rw [hS, he, hneg']
    change repr S y = -(repr B y)
    rw [hcoord S hy, hcoord B hy, ← map_neg]
    exact congrArg (E.continuousLinearMapAt ℝ y) hval
  have hq : q ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have he := Measure.eqOn_open_of_ae_eq hae E.open_baseSet (hrepr S) (hrepr B).neg hq
  change repr S q = -(repr B q) at he
  rw [hcoord S hq, hcoord B hq, ← map_neg] at he
  have hval := congrArg (E.symmL ℝ q) he
  rw [E.symmL_continuousLinearMapAt hq, E.symmL_continuousLinearMapAt hq] at hval
  exact (hS q).symm.trans hval

/-- The original global closedness tests persist under a.e. replacement by
a smooth representative. -/
theorem CompactPoleWeakNegative.smooth_wedge_tests [SigmaCompactSpace M]
    {d : RiemannianHodgeContract I g ν p s} {F : M → PoleTwoForm}
    (h : CompactPoleWeakNegative d F)
    (B : DifferentialForm I M 2) (hB : (fun q => (B q : PoleTwoForm)) =ᵐ[μM] F)
    (a : DifferentialForm I M 1) :
    let T := fun q => (d.scale q).formWedge (a.exteriorDerivative q) (B q)
    Integrable T μM ∧ (∫ q, T q ∂μM) = 0 := by
  obtain ⟨hint, hzero⟩ := h.2 a
  have he : (fun q => (d.scale q).formWedge (a.exteriorDerivative q) (B q)) =ᵐ[μM]
      (fun q => (d.scale q).formWedge (a.exteriorDerivative q) (F q)) :=
    hB.mono fun q hq => congrArg
      (fun v : PoleTwoForm => (d.scale q).formWedge (a.exteriorDerivative q) v) hq
  exact ⟨hint.congr he.symm, (integral_congr_ae he).trans hzero⟩

variable [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)]

/-- Interior regularity for the tested compact equation and compact degree-two
de Rham exactness enter the reviewed midpoint annihilator independently.
Pointwise negativity of the smooth representative is a consequence. -/
theorem midpoint_adjoint_rangeOrthogonal_of_separate_compact_suppliers
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (A : MarkedCartesianAtlas C e g)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (scalarRegularity : ∀ (f : X → ℝ) (β : X → PoleTwoForm),
      IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
      ∃ F : C^∞⟮I, X; ℝ⟯, f =ᵐ[poleGaugeVolume I e g] F)
    (compactRegularity : ∀ F : M → PoleTwoForm, CompactPoleWeakNegative d F →
      ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[μM] F ∧
        B.exteriorDerivative = 0)
    (deRhamExactness : ∀ B : DifferentialForm I M 2, B.exteriorDerivative = 0 →
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = B) :
    (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥ := by
  apply midpoint_adjoint_rangeOrthogonal_of_regularity_exactness d e A F₀ hn ho scalarRegularity
  intro β hβ
  have hw := compactPoleWeakNegative_of_midpoint_adjoint d e β hβ
  obtain ⟨B, hB, hclosed⟩ := compactRegularity _ hw
  exact ⟨B, hB, compactPole_smooth_negative_of_ae_eq d hw.1 B hB, deRhamExactness B hclosed⟩

end SmoothPoincare.MasterTwo
