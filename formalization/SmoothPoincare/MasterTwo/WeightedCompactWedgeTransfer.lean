import SmoothPoincare.MasterTwo.WeightedCompactWedgeTest
import DifferentialGeometry.Analysis.Integration.Measure.OpenSubtype
import DifferentialGeometry.Analysis.Integration.Measure.Parametric.Integration

/-! # Transfer of the midpoint negative-form equation in the original chart
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602547e459b0f671792466ac364995da1868 and the E03-C local wedge formula. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set Metric
open scoped Bundle Manifold ContDiff Topology ENNReal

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

open Classical in
/-- The same physical two-form values on the original puncture, extended by
zero at the marked point. This is a coefficient field. -/
def compactPoleExtendTwoForm (β : poleOpen p → PoleTwoForm) (q : M) : PoleTwoForm :=
  if h : q ∈ poleOpen p then β ⟨q, h⟩ else 0

@[simp] theorem compactPoleExtendTwoForm_subtype (β : poleOpen p → PoleTwoForm)
    (q : poleOpen p) : compactPoleExtendTwoForm β q.val = β q := by
  rw [compactPoleExtendTwoForm, dite_eq_left q.property]

omit [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] in
private theorem compactPoleSymm_zero (C : SmoothPoleChart I M p) : C.chart.symm 0 = p := by
  rw [← C.pole_eq_zero]
  exact C.chart.left_inv C.pole_mem

omit [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] in
private theorem compactPoleSymm_ne (C : SmoothPoleChart I M p) {x : PoleModel}
    (hx : x ∈ C.chart.target) (hzero : x ≠ 0) : C.chart.symm x ≠ p := by
  intro he
  exact hzero ((C.chart.right_inv hx).symm.trans ((congrArg C.chart he).trans C.pole_eq_zero))

omit [I.Boundaryless] [T2Space M] in
private theorem compactPoleBallVolume_aeMem (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) (R : ℝ) :
    ∀ᵐ x ∂compactPoleBallVolume g C R, x ∈ ball (0 : PoleModel) R ∧ x ≠ 0 := by
  apply (withDensity_absolutelyContinuous _ _).ae_le
  exact (ae_restrict_mem measurableSet_ball).and
    (Measure.restrict_le_self.absolutelyContinuous.ae_le (volume.ae_ne 0))

omit [I.Boundaryless] [T2Space M] in
private theorem compactPoleBallVolume_symm_aemeasurable (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    AEMeasurable C.chart.symm (compactPoleBallVolume g C R) :=
  ((C.chart.symm.contMDiffOn.continuousOn.mono (ball_subset_closedBall.trans hR)).aemeasurable
    (μ := volume) measurableSet_ball).mono_ac (withDensity_absolutelyContinuous _ _)

omit [I.Boundaryless] in
/-- Push the density of the compact chart ball to the same compact physical
volume. The model-Haar factor is included in the original chart density. -/
theorem compactPoleBallVolume_map [SigmaCompactSpace M]
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    Measure.map C.chart.symm (compactPoleBallVolume g C R) =
      (riemannianVolumeMeasure I M g).restrict (C.chart.symm '' ball 0 R) := by
  let U := C.chart.target
  let B := ball (0 : PoleModel) R
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  have hBU : B ⊆ U := ball_subset_closedBall.trans hR
  have hBorel (m : MeasurableSpace PoleModel) (hm : @BorelSpace PoleModel _ m) :
      letI := m
      letI := hm
      Measure.map C.chart.symm ((b.toBasis.addHaar.restrict B).withDensity
        (fun x => ENNReal.ofReal (compactPoleJacobian g C x))) =
        (riemannianVolumeMeasure I M g).restrict (C.chart.symm '' B) := by
    have hm' : m = borel PoleModel := hm.measurable_eq
    subst m
    let : MeasurableSpace PoleModel := borel _
    let : BorelSpace PoleModel := ⟨rfl⟩
    change Measure.map C.chart.symm ((b.toBasis.addHaar.restrict B).withDensity _) = _
    rw [b.addHaar_eq_volume]
    have harea := map_withDensity_paramDensity g C.chart.open_target measurableSet_ball hBU
      ((C.chart.symm.ofLE (m := 1) (by simp)).contMDiffOn) (C.chart.symm.injOn.mono hBU)
    refine Eq.trans ?_ harea
    congr 1
    let c := Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume
    rw [(modelHaar (E := PoleModel)).isAddLeftInvariant_eq_smul volume, Measure.restrict_smul]
    change _ = ((c : ℝ≥0∞) • volume.restrict B).withDensity _
    rw [withDensity_smul_measure, ← withDensity_smul' _ _ (by simp)]
    apply withDensity_congr_ae
    exact Eventually.of_forall fun x => by
      change ENNReal.ofReal ((c : ℝ) * paramDensity g C.chart.symm x) =
        (c : ℝ≥0∞) * ENNReal.ofReal (paramDensity g C.chart.symm x)
      rw [ENNReal.ofReal_mul c.coe_nonneg, ENNReal.ofReal_coe_nnreal]
  simpa only [compactPoleBallVolume, b.addHaar_eq_volume] using hBorel inferInstance inferInstance

omit [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] in
private theorem isOpen_compactPoleBall_image (C : SmoothPoleChart I M p)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    IsOpen (C.chart.symm '' ball (0 : PoleModel) R) := by
  have heq : C.chart.symm '' ball (0 : PoleModel) R =
      C.chart.source ∩ C.chart ⁻¹' ball (0 : PoleModel) R := by
    ext q
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨C.chart.map_target (hR (ball_subset_closedBall hx)), ?_⟩
      change C.chart (C.chart.symm x) ∈ ball 0 R
      have hc : C.chart (C.chart.symm x) = x := C.chart.right_inv (hR (ball_subset_closedBall hx))
      exact hc.symm ▸ hx
    · rintro ⟨hq, hp⟩
      exact ⟨C.chart q, hp, C.chart.left_inv hq⟩
  rw [heq]
  exact C.chart.contMDiffOn.continuousOn.isOpen_inter_preimage C.chart.open_source isOpen_ball

variable [SigmaCompactSpace M] [SigmaCompactSpace (poleOpen p)]

local notation "μM" => riemannianVolumeMeasure I M g
local notation "μX" => riemannianVolumeMeasure I (poleOpen p) (g.restrictOpen (poleOpen p))

private theorem compactPoleVolume_include :
    Measure.map (Subtype.val : poleOpen p → M) μX = (μM).restrict (poleOpen p) := by
  exact map_riemannianVolumeMeasure_restrictOpen g (poleOpen p)

private theorem compactPoleBallVolume_map_puncture
    (C : SmoothPoleChart I M p) {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    Measure.map C.chart.symm (compactPoleBallVolume g C R) =
      (Measure.map (Subtype.val : poleOpen p → M) μX).restrict (C.chart.symm '' ball 0 R) := by
  have hAE : ∀ᵐ q ∂Measure.map C.chart.symm (compactPoleBallVolume g C R), q ∈ (poleOpen p : Set M) := by
    apply (ae_map_iff (compactPoleBallVolume_symm_aemeasurable g C hR)
      (poleOpen p).isOpen.measurableSet).2
    exact (compactPoleBallVolume_aeMem g C R).mono fun x hx =>
      compactPoleSymm_ne C (hR (ball_subset_closedBall hx.1)) hx.2
  calc
    _ = (Measure.map C.chart.symm (compactPoleBallVolume g C R)).restrict (poleOpen p) :=
      (Measure.restrict_eq_self_of_ae_mem hAE).symm
    _ = _ := by
      rw [compactPoleBallVolume_map g C hR, compactPoleVolume_include]
      rw [Measure.restrict_restrict (poleOpen p).isOpen.measurableSet,
        Measure.restrict_restrict (isOpen_compactPoleBall_image C hR).measurableSet, Set.inter_comm]

private def compactPoleRestrictForm {k : ℕ} (b : DifferentialForm I M k) :
    DifferentialForm I (poleOpen p) k :=
  DifferentialForm.pullback (Subtype.val : poleOpen p → M) (contMDiff_subtype_val (I := I)) b

omit [I.Boundaryless] [SigmaCompactSpace M] [SigmaCompactSpace (poleOpen p)] in
private theorem compactPoleRestrictForm_apply {k : ℕ} (b : DifferentialForm I M k) (q : poleOpen p) :
    (compactPoleRestrictForm b q : PoleModel [⋀^Fin k]→L[ℝ] ℝ) =
      (b q.val : PoleModel [⋀^Fin k]→L[ℝ] ℝ) := by
  rw [compactPoleRestrictForm, DifferentialForm.pullback_apply]
  apply ContinuousAlternatingMap.ext
  intro v
  change (b q.val).toFun (fun i => mfderiv I I (Subtype.val : poleOpen p → M) q (v i)) =
    (b q.val).toFun v
  congr 1
  exact funext fun i => mfderiv_subtype_val_apply (poleOpen p) q (v i)

omit [SigmaCompactSpace M] [SigmaCompactSpace (poleOpen p)] in
private theorem compactPoleRestrictForm_d_apply {k : ℕ} (b : DifferentialForm I M k) (q : poleOpen p) :
    ((compactPoleRestrictForm b).exteriorDerivative q : PoleModel [⋀^Fin (k+1)]→L[ℝ] ℝ) =
      (b.exteriorDerivative q.val : PoleModel [⋀^Fin (k+1)]→L[ℝ] ℝ) := by
  have he : (compactPoleRestrictForm (p := p) b).exteriorDerivative =
      compactPoleRestrictForm (p := p) b.exteriorDerivative :=
    (DifferentialForm.exteriorDerivative_pullback (Subtype.val : poleOpen p → M)
      (contMDiff_subtype_val (I := I)) b).symm
  rw [he, compactPoleRestrictForm_apply]

omit [SigmaCompactSpace M] [SigmaCompactSpace (poleOpen p)] in
private theorem compactPoleSubtype_measurableEmbedding :
    MeasurableEmbedding (Subtype.val : poleOpen p → M) := by
  have hval : Topology.IsOpenEmbedding (Subtype.val : poleOpen p → M) :=
    (poleOpen p).isOpen.isOpenEmbedding_subtypeVal
  exact hval.measurableEmbedding

omit [SigmaCompactSpace M] in
private theorem midpoint_wedge_aestronglyMeasurable
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    (b : DifferentialForm I (poleOpen p) 2) :
    AEStronglyMeasurable (fun x => (d.scale x.val).formWedge (b x) (β x)) μX := by
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  let B := (poleGaugeConformalScale_smooth I d e).star I b
  let u := (⟨e.logFactor, e.smooth_logFactor⟩ : C^∞⟮I, poleOpen p; ℝ⟯)
  let w := fun x : poleOpen p => Real.exp ((Module.finrank ℝ PoleModel : ℝ) * e.logFactor x)
  let μh := poleGaugeVolume I e g
  have hm : AEStronglyMeasurable (fun x => (t x).formMetric (β x) (B x)) μh :=
    hβ.2.2.1 B
  have hw : Measurable w :=
    (Real.continuous_exp.comp (continuous_const.mul e.smooth_logFactor.continuous)).measurable
  have hAc : μX ≪ μh := by
    change μX ≪ riemannianVolumeMeasure I (poleOpen p)
      (conformalMetric (g.restrictOpen (poleOpen p)) u)
    rw [riemannianVolumeMeasure_conformalMetric, ← Measure.ae_le_iff_absolutelyContinuous]
    intro S hS
    have h := (ae_withDensity_iff hw.ennreal_ofReal).mp hS
    exact h.mono fun x hx => hx (by
      exact (ENNReal.ofReal_pos.mpr (Real.exp_pos _)).ne')
  refine (hw.aestronglyMeasurable.mul (hm.mono_ac hAc)).congr (Eventually.of_forall fun x => ?_)
  have hstar : (B x : PoleTwoForm) = (d.scale x.val).formStar (b x) := by
    rw [SmoothHodgePairings.star_apply, PoleFibreScale.conformal_formStar]
  have hpair : (t x).formMetric (β x) (B x) =
      Real.exp (-(4 * e.logFactor x)) * (d.scale x.val).formWedge (b x) (β x) := by
    rw [hstar, (t x).formMetric_symm, PoleFibreScale.formMetric_apply]
    dsimp only [t]
    rw [PoleFibreScale.conformal_exteriorMetric]
    change Real.exp (-(2 * (2 : ℕ) * e.logFactor x)) * _ = _
    rw [← PoleFibreScale.formMetric_apply,
      DFunLike.congr_fun ((d.scale x.val).formMetric_formStar (b x)) (β x)]
    norm_num
  change w x * (t x).formMetric (β x) (B x) = _
  rw [hpair, ← mul_assoc]
  have hn : Module.finrank ℝ PoleModel = 4 := by simp [PoleModel]
  simp [w, hn, ← Real.exp_add]

omit [SigmaCompactSpace M] in
private theorem compactPole_wedge_aestronglyMeasurable_map
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    (b : DifferentialForm I M 2) :
    AEStronglyMeasurable
      (fun q => (d.scale q).formWedge (b q) (compactPoleExtendTwoForm β q))
      (Measure.map (Subtype.val : poleOpen p → M) μX) := by
  apply (compactPoleSubtype_measurableEmbedding (p := p)).aestronglyMeasurable_map_iff.mpr
  refine (midpoint_wedge_aestronglyMeasurable d e β hβ (compactPoleRestrictForm b)).congr
    (Eventually.of_forall fun q => ?_)
  change (d.scale q.val).formWedge (compactPoleRestrictForm b q) (β q) =
    (d.scale q.val).formWedge (b q.val) (compactPoleExtendTwoForm β q.val)
  rw [compactPoleRestrictForm_apply, compactPoleExtendTwoForm_subtype]

/-- Every smooth two-form test of the scalar-free adjoint field has a
measurable signed coefficient in the compact marked ball. -/
theorem compactPoleBallVolume_wedge_aestronglyMeasurable
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) (b : DifferentialForm I M 2) :
    AEStronglyMeasurable
      (fun x => let q := C.chart.symm x
        (d.scale q).formWedge (b q) (compactPoleExtendTwoForm β q))
      (compactPoleBallVolume g C R) := by
  have hF : AEStronglyMeasurable
      (fun q => (d.scale q).formWedge (b q) (compactPoleExtendTwoForm β q))
      (Measure.map C.chart.symm (compactPoleBallVolume g C R)) := by
    rw [compactPoleBallVolume_map_puncture C hR]
    exact (compactPole_wedge_aestronglyMeasurable_map d e β hβ b).mono_ac
      Measure.restrict_le_self.absolutelyContinuous
  exact hF.comp_aemeasurable (compactPoleBallVolume_symm_aemeasurable g C hR)

/-- The existing midpoint mass transfers from the puncture to the original
compact chart, where the inverse marked radius is the coordinate norm. -/
theorem compactPoleBallVolume_midpoint_mass
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (hr : ∀ q : poleOpen p, q.val ∈ C.chart.symm '' ball 0 R →
      e.radius q = ‖C.chart q.val‖⁻¹) :
    Integrable (fun x => ‖x‖ * (compactPoleTestFormNorm d C (compactPoleExtendTwoForm β) x)^2)
      (compactPoleBallVolume g C R) := by
  classical
  let F : M → ℝ := fun q => if h : q ∈ poleOpen p then
    (e.radius ⟨q, h⟩)⁻¹ * (d.scale q).formMetric (β ⟨q, h⟩) (β ⟨q, h⟩) else 0
  have hF : Integrable F (Measure.map (Subtype.val : poleOpen p → M) μX) := by
    apply (compactPoleSubtype_measurableEmbedding (p := p)).integrable_map_iff.mpr
    refine (midpoint_weak_adjoint_compact_mass d e β hβ).congr
      (Eventually.of_forall fun q => ?_)
    change _ = F q.val
    dsimp only [F]
    rw [dite_eq_left q.property]
  have hF' : Integrable F (Measure.map C.chart.symm (compactPoleBallVolume g C R)) := by
    rw [compactPoleBallVolume_map_puncture C hR]
    exact hF.restrict
  refine (hF'.comp_aemeasurable (compactPoleBallVolume_symm_aemeasurable g C hR)).congr ?_
  filter_upwards [compactPoleBallVolume_aeMem g C R] with x hx
  let q : poleOpen p := ⟨C.chart.symm x, compactPoleSymm_ne C (hR (ball_subset_closedBall hx.1)) hx.2⟩
  have hq : e.radius q = ‖x‖⁻¹ := by
    have h := hr q (mem_image_of_mem C.chart.symm hx.1)
    have hc : C.chart q.val = x := C.chart.right_inv (hR (ball_subset_closedBall hx.1))
    rwa [hc] at h
  change F q.val = ‖x‖ * Real.sqrt ((d.scale q.val).formMetric
    (compactPoleExtendTwoForm β q.val) (compactPoleExtendTwoForm β q.val)) ^ 2
  dsimp only [F]
  rw [dite_eq_left q.property, compactPoleExtendTwoForm_subtype, Real.sq_sqrt
    ((d.scale q.val).formMetric_nonneg (β q)), hq, inv_inv]

omit [I.Boundaryless] [SigmaCompactSpace M] [SigmaCompactSpace (poleOpen p)] in
/-- A single positive marked ball on which the radius and the chart volume
hypotheses hold together. -/
theorem MarkedEndRadius.exists_compactPoleTestBall (e : MarkedEndRadius I C) :
    ∃ R > 0, closedBall (0 : PoleModel) R ⊆ C.chart.target ∧
      (∃ K ≥ (0 : ℝ), ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K) ∧
      ∀ q : poleOpen p, q.val ∈ C.chart.symm '' ball 0 R → e.radius q = ‖C.chart q.val‖⁻¹ := by
  obtain ⟨R₀, hR₀, ht₀, K, hK, hb⟩ := compactPoleJacobian_ball g C
  have hzero : (0 : PoleModel) ∈ C.chart.target := ht₀ (by
    rw [mem_closedBall, dist_self]; exact hR₀.le)
  have hlim : Tendsto C.chart.symm (𝓝 0) (𝓝 p) := by
    simpa only [compactPoleSymm_zero C] using
      ((C.chart.symm.contMDiffOn.continuousOn.continuousAt
        (C.chart.open_target.mem_nhds hzero)).tendsto)
  have hmatch := hlim.eventually (Filter.eventually_comap.mp e.at_pole)
  obtain ⟨R₁, hR₁, hrad⟩ := Metric.mem_nhds_iff.mp hmatch
  let R := min R₀ R₁
  have hsub : closedBall (0 : PoleModel) R ⊆ closedBall 0 R₀ :=
    closedBall_subset_closedBall (min_le_left ..)
  refine ⟨R, lt_min hR₀ hR₁, hsub.trans ht₀, ⟨K, hK, fun x hx => hb x (hsub hx)⟩, ?_⟩
  rintro q ⟨x, hx, he⟩
  exact hrad (ball_subset_ball (min_le_right ..) hx) q he.symm

private def localizedPoleCutoff (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯)
    (ε : ℝ) : C^∞⟮I, M; ℝ⟯ :=
  ⟨fun q => compactPoleCutoff ε (κ q),
    (compactPoleUnitCutoff_smooth.comp (contDiff_const_smul _)).contMDiff.comp κ.contMDiff⟩

private def localizedPoleTest (a : DifferentialForm I M 1)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯) (ε : ℝ) : DifferentialForm I M 1 :=
  DifferentialForm.wedge (DifferentialForm.ofFunctionMap (localizedPoleCutoff κ ε)) a

omit [I.Boundaryless] [T2Space M] [SigmaCompactSpace M] in
private theorem localizedPoleTest_eq_zero_of_test_zero (a : DifferentialForm I M 1)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯) (ε : ℝ) {q : M}
    (h : a q = 0) : localizedPoleTest a κ ε q = 0 := by
  change ContinuousAlternatingMap.wedgeProductL (m := 0) (n := 1) (ContinuousLinearMap.mul ℝ ℝ)
    (DifferentialForm.ofFunctionMap (localizedPoleCutoff κ ε) q) (a q) = 0
  rw [h, map_zero]

omit [I.Boundaryless] [T2Space M] [SigmaCompactSpace M] in
private theorem localizedPoleTest_eq_zero_of_inner (a : DifferentialForm I M 1)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯) {ε : ℝ} (hε : 0 < ε) {q : M}
    (hq : ‖κ q‖ < ε) : localizedPoleTest a κ ε q = 0 := by
  have hzero : localizedPoleCutoff κ ε q = 0 := by
    change compactPoleUnitCutoff (ε⁻¹ • κ q) = 0
    apply compactPoleUnitCutoff_inner
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hε.le), ← div_eq_inv_mul]
    exact (div_le_iff₀ hε).mpr (by simpa only [one_mul] using hq.le)
  have hφ : DifferentialForm.ofFunctionMap (localizedPoleCutoff κ ε) q = 0 := by
    apply ContinuousAlternatingMap.ext
    exact fun _ => hzero
  change ContinuousAlternatingMap.wedgeProductL (m := 0) (n := 1) (ContinuousLinearMap.mul ℝ ℝ)
    (DifferentialForm.ofFunctionMap (localizedPoleCutoff κ ε) q) (a q) = 0
  rw [hφ, map_zero, zero_apply]

omit [I.Boundaryless] [SigmaCompactSpace M] in
private theorem localizedPoleTest_restrict_compact (a : DifferentialForm I M 1)
    (ha : IsCompact (closure {q | a q ≠ 0}))
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯) (hκ : κ p = 0) {ε : ℝ} (hε : 0 < ε) :
    IsCompact (closure {q : poleOpen p | compactPoleRestrictForm (localizedPoleTest a κ ε) q ≠ 0}) := by
  let K := closure {q | a q ≠ 0} ∩ {q | ε ≤ ‖κ q‖}
  have hK : IsCompact K := ha.inter_right (isClosed_le continuous_const κ.contMDiff.continuous.norm)
  have hKU : K ⊆ (poleOpen p : Set M) := by
    rintro q ⟨_, hq⟩ (rfl : q = p)
    exact (not_le_of_gt hε) (by simpa [hκ] using hq)
  have hComp : IsCompact ((Subtype.val : poleOpen p → M) ⁻¹' K) :=
    Topology.IsInducing.subtypeVal.isCompact_preimage' hK (by simpa only [Subtype.range_coe] using hKU)
  apply hComp.of_isClosed_subset isClosed_closure
  apply closure_minimal _ (hK.isClosed.preimage continuous_subtype_val)
  intro q hq
  change q.val ∈ K
  refine ⟨subset_closure ?_, ?_⟩
  · exact fun hn => hq ((compactPoleRestrictForm_apply _ q).trans
      (localizedPoleTest_eq_zero_of_test_zero a κ ε hn))
  · change ε ≤ ‖κ q.val‖
    exact le_of_not_gt fun hn => hq ((compactPoleRestrictForm_apply _ q).trans
      (localizedPoleTest_eq_zero_of_inner a κ hε hn))

omit [T2Space M] [SigmaCompactSpace M] in
private theorem exteriorDerivative_eq_zero_of_eventually_zero {k : ℕ}
    (b : DifferentialForm I M k) (q : M)
    (hb : ∀ᶠ x in 𝓝 q, b x = 0) :
    b.exteriorDerivative q = 0 := by
  let c := extChartAt I q
  let E := trivializationAt (PoleModel [⋀^Fin (k+1)]→L[ℝ] ℝ)
    (Bundle.continuousAlternatingMap ℝ (Fin (k+1)) PoleModel (TangentSpace I) ℝ
      (Bundle.Trivial M ℝ)) q
  have hE : q ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have hc : Tendsto c.symm (𝓝 (c q)) (𝓝 q) := by
    have ht : c q ∈ c.target := c.map_source (mem_extChartAt_source q)
    have hc := (continuousOn_extChartAt_symm q (I := I)).continuousAt
      ((isOpen_extChartAt_target (I := I) q).mem_nhds ht)
    simpa only [c, extChartAt_to_inv] using hc.tendsto
  let rep := fun y : PoleModel => (trivializationAt (PoleModel [⋀^Fin k]→L[ℝ] ℝ)
    (Bundle.continuousAlternatingMap ℝ (Fin k) PoleModel (TangentSpace I) ℝ
      (Bundle.Trivial M ℝ)) q ⟨c.symm y, b (c.symm y)⟩).2
  have hrep : rep =ᶠ[𝓝 (c q)] fun _ => 0 :=
    (hc.eventually hb).mono fun y hy => by
      dsimp only [rep]
      rw [continuousAlternatingMap_trivializationAt_apply]
      change (b (c.symm y) : PoleModel [⋀^Fin k]→L[ℝ] ℝ).compContinuousLinearMap _ = 0
      rw [show (b (c.symm y) : PoleModel [⋀^Fin k]→L[ℝ] ℝ) = 0 from hy]
      rfl
  have hd : extDeriv rep (c q) = 0 := by
    unfold extDeriv
    rw [hrep.fderiv_eq]
    ext v
    simp [ContinuousAlternatingMap.alternatizeUncurryFin_apply]
  have he := DifferentialForm.exteriorDerivative_localRepresentation (IM := I) (x₀ := q)
    b (mem_extChartAt_source q) (BoundarylessManifold.isInteriorPoint (I := I) (M := M) (x := q))
  change (E ⟨q, b.exteriorDerivative q⟩).2 = extDeriv rep (c q) at he
  rw [hd] at he
  rw [← E.symm_apply_apply_mk hE (b.exteriorDerivative q)]
  rw [← E.symmL_apply (R := ℝ) hE, he, map_zero]

private theorem compactPoleBallVolume_cutoff_integral
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (a : DifferentialForm I M 1) (ha : IsCompact (closure {q | a q ≠ 0}))
    (haB : closure {q | a q ≠ 0} ⊆ C.chart.symm '' ball (0 : PoleModel) R)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯) (hκ : κ p = 0) {ε : ℝ} (hε : 0 < ε) :
    (∫ x, let q := C.chart.symm x
      (d.scale q).formWedge ((localizedPoleTest a κ ε).exteriorDerivative q)
        (compactPoleExtendTwoForm β q) ∂compactPoleBallVolume g C R) = 0 := by
  let b := localizedPoleTest a κ ε
  let B := C.chart.symm '' ball (0 : PoleModel) R
  let F : M → ℝ := fun q => (d.scale q).formWedge (b.exteriorDerivative q)
    (compactPoleExtendTwoForm β q)
  have hF := compactPole_wedge_aestronglyMeasurable_map d e β hβ b.exteriorDerivative
  have hF' : AEStronglyMeasurable F (Measure.map C.chart.symm (compactPoleBallVolume g C R)) := by
    rw [compactPoleBallVolume_map_puncture C hR]
    exact hF.mono_ac Measure.restrict_le_self.absolutelyContinuous
  have hFb : ∀ q ∉ B, F q = 0 := by
    intro q hq
    let aValue : M → (PoleModel [⋀^Fin 1]→L[ℝ] ℝ) := fun y => a y
    have ha0 : aValue =ᶠ[𝓝 q] (fun _ => 0) :=
      notMem_tsupport_iff_eventuallyEq.mp (fun hy => hq (haB hy))
    have hb0 : ∀ᶠ y in 𝓝 q, b y = 0 :=
      ha0.mono fun y hy => localizedPoleTest_eq_zero_of_test_zero a κ ε hy
    dsimp only [F]
    rw [exteriorDerivative_eq_zero_of_eventually_zero b q hb0, map_zero, zero_apply]
  change (∫ x, F (C.chart.symm x) ∂compactPoleBallVolume g C R) = 0
  calc
    _ = ∫ q, F q ∂Measure.map C.chart.symm (compactPoleBallVolume g C R) :=
      (integral_map (compactPoleBallVolume_symm_aemeasurable g C hR) hF').symm
    _ = ∫ q in B, F q ∂Measure.map (Subtype.val : poleOpen p → M) μX := by
      rw [compactPoleBallVolume_map_puncture C hR]
    _ = ∫ q, F q ∂Measure.map (Subtype.val : poleOpen p → M) μX :=
      setIntegral_eq_integral_of_forall_compl_eq_zero hFb
    _ = ∫ q : poleOpen p, F q.val ∂μX :=
      (compactPoleSubtype_measurableEmbedding (p := p)).integral_map F
    _ = 0 := by
      refine (integral_congr_ae (Eventually.of_forall fun q => ?_)).trans
        (midpoint_weak_adjoint_wedge_test d e β hβ (compactPoleRestrictForm b)
          (localizedPoleTest_restrict_compact a ha κ hκ hε))
      dsimp only [F]
      rw [compactPoleRestrictForm_d_apply, compactPoleExtendTwoForm_subtype]

/-- The scalar-free midpoint negative representative satisfies the uncut
wedge test across the marked pole, for every smooth one-form supported
compactly inside this ball of the original chart. -/
theorem compactPoleBallVolume_weak_adjoint_wedge
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    {R K : ℝ} (hpos : 0 < R) (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (hK : ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K)
    (hr : ∀ q : poleOpen p, q.val ∈ C.chart.symm '' ball 0 R →
      e.radius q = ‖C.chart q.val‖⁻¹)
    (a : DifferentialForm I M 1) (ha : IsCompact (closure {q | a q ≠ 0}))
    (haB : closure {q | a q ≠ 0} ⊆ C.chart.symm '' ball (0 : PoleModel) R) :
    Integrable (compactPoleTestBulk d C a (compactPoleExtendTwoForm β)) (compactPoleBallVolume g C R) ∧
      (∫ x, compactPoleTestBulk d C a (compactPoleExtendTwoForm β) x ∂compactPoleBallVolume g C R) = 0 := by
  obtain ⟨κ, hκ⟩ := exists_compactPoleChartContinuation C hR
  have hκp : κ p = 0 := by
    have he := (hκ 0 (by rw [mem_closedBall, dist_self]; exact hpos.le)).eq_of_nhds
    rwa [compactPoleSymm_zero C, C.pole_eq_zero] at he
  have hf := compactPoleBallVolume_wedge_aestronglyMeasurable d e β hβ hR a.exteriorDerivative
  refine compactPoleBallVolume_wedge_test_of_cutoff d C hR hK a (compactPoleExtendTwoForm β)
    κ hκ (compactPoleBallVolume_midpoint_mass d e β hβ hR hr) hf ?_ ?_
  · intro ε hε
    have hm := compactPoleBallVolume_wedge_aestronglyMeasurable d e β hβ hR
      (localizedPoleTest a κ ε).exteriorDerivative
    have hχ : Measurable (compactPoleCutoff ε) :=
      (compactPoleUnitCutoff_smooth.continuous.comp (continuous_const_smul _)).measurable
    refine ((hm.sub (hχ.aestronglyMeasurable.mul hf)).congr ?_).mono_ac
      Measure.restrict_le_self.absolutelyContinuous
    filter_upwards [compactPoleBallVolume_aeMem g C R] with x hx
    have hclosed := ball_subset_closedBall hx.1
    let q := C.chart.symm x
    let β' := compactPoleExtendTwoForm β
    let w := compactPoleCutoff ε x * compactPoleTestBulk d C a β' x
    let err := compactPoleTestCoefficient d C R a β' x (fderiv ℝ (compactPoleCutoff ε) x)
    have he : (d.scale q).formWedge ((localizedPoleTest a κ ε).exteriorDerivative q) (β' q) =
        w + err :=
      compactPoleTestCutoff_apply d C a β' κ hclosed (hR hclosed) (hκ x hclosed) ε
    change (d.scale q).formWedge ((localizedPoleTest a κ ε).exteriorDerivative q) (β' q) - w = err
    exact (congrArg (fun z : ℝ => z - w) he).trans (by ring)
  · filter_upwards [self_mem_nhdsWithin] with ε hε
    exact compactPoleBallVolume_cutoff_integral d e β hβ hR a ha haB κ hκp hε

end SmoothPoincare.MasterTwo
