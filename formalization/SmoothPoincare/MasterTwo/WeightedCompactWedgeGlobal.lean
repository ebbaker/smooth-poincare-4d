import SmoothPoincare.MasterTwo.WeightedCompactWedgeTransfer

/-! # The scalar-free midpoint wedge identity on the original compact manifold
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 797cedb and the E03-C2 local transfer. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Metric Set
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
local notation "X" => poleOpen p
local notation "μM" => riemannianVolumeMeasure I M g
local notation "μX" => riemannianVolumeMeasure I X (g.restrictOpen X)

private abbrev ModelForm (k : ℕ) := PoleModel [⋀^Fin k]→L[ℝ] ℝ

private def globalPoleWedge (d : RiemannianHodgeContract I g ν p s)
    (β : X → PoleTwoForm) (a : DifferentialForm I M 1) (q : M) : ℝ :=
  (d.scale q).formWedge (a.exteriorDerivative q) (compactPoleExtendTwoForm β q)

omit [T2Space M] in
private theorem globalPoleExteriorDerivative_zero_germ {k : ℕ} (a : DifferentialForm I M k)
    (q : M) (h : ∀ᶠ y in 𝓝 q, a y = 0) : a.exteriorDerivative q = 0 := by
  let c := extChartAt I q
  let E := trivializationAt (ModelForm (k+1))
    (Bundle.continuousAlternatingMap ℝ (Fin (k+1)) PoleModel (TangentSpace I) ℝ
      (Bundle.Trivial M ℝ)) q
  have hE : q ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have hc : Tendsto c.symm (𝓝 (c q)) (𝓝 q) := by
    have ht : c q ∈ c.target := c.map_source (mem_extChartAt_source q)
    have hc := (continuousOn_extChartAt_symm q (I := I)).continuousAt
      ((isOpen_extChartAt_target (I := I) q).mem_nhds ht)
    simpa only [c, extChartAt_to_inv] using hc.tendsto
  let rep := fun y : PoleModel => (trivializationAt (ModelForm k)
    (Bundle.continuousAlternatingMap ℝ (Fin k) PoleModel (TangentSpace I) ℝ
      (Bundle.Trivial M ℝ)) q ⟨c.symm y, a (c.symm y)⟩).2
  have hrep : rep =ᶠ[𝓝 (c q)] fun _ => 0 :=
    (hc.eventually h).mono fun y hy => by
      dsimp only [rep]
      rw [continuousAlternatingMap_trivializationAt_apply]
      change (a (c.symm y) : ModelForm k).compContinuousLinearMap _ = 0
      rw [show (a (c.symm y) : ModelForm k) = 0 from hy]
      rfl
  have hd : extDeriv rep (c q) = 0 := by
    unfold extDeriv
    rw [hrep.fderiv_eq]
    ext v
    simp [ContinuousAlternatingMap.alternatizeUncurryFin_apply]
  have he := DifferentialForm.exteriorDerivative_localRepresentation (IM := I) (x₀ := q)
    a (mem_extChartAt_source q) (BoundarylessManifold.isInteriorPoint (I := I) (M := M) (x := q))
  change (E ⟨q, a.exteriorDerivative q⟩).2 = extDeriv rep (c q) at he
  rw [hd] at he
  rw [← E.symm_apply_apply_mk hE (a.exteriorDerivative q), ← E.symmL_apply (R := ℝ) hE, he, map_zero]

omit [T2Space M] in
private theorem integral_of_supported_test (μ : Measure M) {U : Set M} (hU : MeasurableSet U) {F : M → ℝ}
    (hF : ∀ q ∉ U, F q = 0)
    (h : Integrable F (μ.restrict U) ∧ (∫ q in U, F q ∂μ) = 0) :
    Integrable F μ ∧ (∫ q, F q ∂μ) = 0 := by
  classical
  have he : U.indicator F = F := funext fun q => by
    by_cases hq : q ∈ U
    · exact indicator_of_mem hq _
    · rw [indicator_of_notMem hq, hF q hq]
  rw [← he]
  exact ⟨(integrable_indicator_iff hU).mpr h.1, (integral_indicator hU).trans h.2⟩

section LocalTransfers

variable [SigmaCompactSpace M] [SigmaCompactSpace (poleOpen p)]

omit [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] [SigmaCompactSpace M] [SigmaCompactSpace (poleOpen p)] in
private theorem compactPoleBallImage_data (C : SmoothPoleChart I M p)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    IsOpen (C.chart.symm '' ball (0 : PoleModel) R) ∧
      C.chart.symm '' ball (0 : PoleModel) R ⊆ C.chart.source := by
  refine ⟨image_opens_isOpen C.chart.symm (U := ⟨_, isOpen_ball⟩)
    (ball_subset_closedBall.trans hR), ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact C.chart.map_target (hR (ball_subset_closedBall hx))

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem compactPoleChartIntegral_pull (C : SmoothPoleChart I M p)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) {F : M → ℝ}
    (h : Integrable (F ∘ C.chart.symm) (compactPoleBallVolume g C R) ∧
      (∫ x, F (C.chart.symm x) ∂compactPoleBallVolume g C R) = 0) :
    let U := C.chart.symm '' ball (0 : PoleModel) R
    Integrable F ((μM).restrict U) ∧ (∫ q in U, F q ∂μM) = 0 := by
  let U := C.chart.symm '' ball (0 : PoleModel) R
  let μB := compactPoleBallVolume g C R
  have ⟨hU, hUs⟩ := compactPoleBallImage_data C hR
  have hc : AEMeasurable C.chart ((μM).restrict U) :=
    (C.chart.contMDiffOn.continuousOn.mono hUs).aemeasurable hU.measurableSet
  have hsymm : AEMeasurable C.chart.symm μB :=
    ((C.chart.symm.contMDiffOn.continuousOn.mono (ball_subset_closedBall.trans hR)).aemeasurable
      (μ := volume) measurableSet_ball).mono_ac (withDensity_absolutelyContinuous _ _)
  have haeB : ∀ᵐ x ∂μB, x ∈ ball (0 : PoleModel) R :=
    (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem measurableSet_ball)
  have hforward : Measure.map C.chart.symm μB = (μM).restrict U :=
    compactPoleBallVolume_map g C hR
  have hback : Measure.map C.chart ((μM).restrict U) = μB := by
    rw [← hforward] at hc ⊢
    rw [AEMeasurable.map_map_of_aemeasurable hc hsymm]
    calc
      _ = Measure.map id μB := Measure.map_congr (haeB.mono fun x hx =>
        C.chart.right_inv (hR (ball_subset_closedBall hx)))
      _ = μB := Measure.map_id
  have heq : (F ∘ C.chart.symm) ∘ C.chart =ᵐ[(μM).restrict U] F :=
    (ae_restrict_mem hU.measurableSet).mono fun q hq =>
      congrArg F (C.chart.left_inv (hUs hq))
  have hi : Integrable (F ∘ C.chart.symm) (Measure.map C.chart ((μM).restrict U)) :=
    hback.symm ▸ h.1
  exact ⟨(hi.comp_aemeasurable hc).congr heq, by
    rw [integral_congr_ae heq.symm]
    exact (integral_map hc hi.aestronglyMeasurable).symm.trans
      (hback.symm ▸ h.2)⟩

omit [SigmaCompactSpace M] in
private theorem punctured_midpoint_wedge_integrable
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    (a : DifferentialForm I X 1) (ha : IsCompact (closure {q | a q ≠ 0})) :
    Integrable (fun q => (d.scale q.val).formWedge (a.exteriorDerivative q) (β q)) μX := by
  let t := fun q : X => (d.scale q.val).conformal (e.logFactor q)
  let u := (⟨e.logFactor, e.smooth_logFactor⟩ : C^∞⟮I, X; ℝ⟯)
  let F : X → ℝ := fun q => -Real.sqrt 2 * (t q).formWedge (a.exteriorDerivative q) (β q)
  let μh := riemannianVolumeMeasure I X (poleEndMetric I g p e.logFactor e.smooth_logFactor)
  have htest : Integrable (fun q => (t q).formMetric
      ((t q).normalizedNegativePart (a.exteriorDerivative q)) (β q)) μh := by
    have hh := (hβ.2.2.2.2 a ha).1
    simp only [Pi.zero_apply, mul_zero, zero_add, poleGaugeOperator_snd_conformal] at hh
    exact hh
  have hi : Integrable F μh :=
    htest.congr (hβ.1.mono fun q hq =>
      midpoint_normalized_pairing_eq_wedge (t q) (a.exteriorDerivative q) (β q) hq)
  let w : X → ℝ≥0∞ := fun q =>
    ENNReal.ofReal (Real.exp ((Module.finrank ℝ PoleModel : ℝ) * e.logFactor q))
  have hw : Measurable w :=
    (Real.continuous_exp.comp (continuous_const.mul e.smooth_logFactor.continuous)).measurable.ennreal_ofReal
  change Integrable F (riemannianVolumeMeasure I X (conformalMetric (g.restrictOpen X) u)) at hi
  rw [riemannianVolumeMeasure_conformalMetric] at hi
  change Integrable F ((μX).withDensity w) at hi
  have hi' := (integrable_withDensity_iff_integrable_smul' hw
    (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)).mp hi
  have hscaled : Integrable
      (fun q => -Real.sqrt 2 * (d.scale q.val).formWedge (a.exteriorDerivative q) (β q)) μX := by
    refine hi'.congr (Eventually.of_forall fun q => ?_)
    change (w q).toReal * (-Real.sqrt 2 * (t q).formWedge (a.exteriorDerivative q) (β q)) = _
    dsimp only [w]
    rw [ENNReal.toReal_ofReal (Real.exp_pos _).le, show Module.finrank ℝ PoleModel = 4 by simp [PoleModel]]
    simp only [t, PoleFibreScale.formWedge_apply, PoleFibreScale.conformal_wedgePairing, Nat.cast_ofNat]
    have hcancel : Real.exp (4 * e.logFactor q) * Real.exp (-(4 * e.logFactor q)) = 1 := by
      rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
    calc
      _ = (Real.exp (4 * e.logFactor q) * Real.exp (-(4 * e.logFactor q))) *
          (-Real.sqrt 2 * (d.scale q.val).formWedge (a.exteriorDerivative q) (β q)) := by
        rw [PoleFibreScale.formWedge_apply]
        ring
      _ = _ := by rw [hcancel, one_mul]; rfl
  exact (integrable_const_mul_iff
    (IsUnit.mk0 _ (neg_ne_zero.mpr (Real.sqrt_ne_zero'.mpr (by norm_num)))) _).mp hscaled

private def restrictPoleGlobalTest (a : DifferentialForm I M 1) : DifferentialForm I X 1 :=
  DifferentialForm.pullback (Subtype.val : X → M) (contMDiff_subtype_val (I := I)) a

omit [I.Boundaryless] [SigmaCompactSpace M] [SigmaCompactSpace X] in
private theorem pullback_poleIncl_apply {k : ℕ} (b : DifferentialForm I M k) (q : X) :
    (DifferentialForm.pullback (Subtype.val : X → M) (contMDiff_subtype_val (I := I)) b q :
      ModelForm k) = (b q.val : ModelForm k) := by
  rw [DifferentialForm.pullback_apply]
  apply ContinuousAlternatingMap.ext
  intro v
  change (b q.val).toFun (fun i => mfderiv I I (Subtype.val : X → M) q (v i)) = (b q.val).toFun v
  congr 1
  exact funext fun i => mfderiv_subtype_val_apply X q (v i)

omit [SigmaCompactSpace M] [SigmaCompactSpace X] in
private theorem restrictPoleGlobalTest_d_apply (b : DifferentialForm I M 1) (q : X) :
    ((restrictPoleGlobalTest b).exteriorDerivative q : PoleTwoForm) =
      (b.exteriorDerivative q.val : PoleTwoForm) := by
  have he := DifferentialForm.exteriorDerivative_pullback (Subtype.val : X → M)
    (contMDiff_subtype_val (I := I)) b
  change DifferentialForm.pullback (Subtype.val : X → M) (contMDiff_subtype_val (I := I))
    b.exteriorDerivative = (restrictPoleGlobalTest b).exteriorDerivative at he
  exact (congrArg (fun c : DifferentialForm I X 2 => (c q : PoleTwoForm)) he.symm).trans
    (pullback_poleIncl_apply b.exteriorDerivative q)

omit [I.Boundaryless] [SigmaCompactSpace M] [SigmaCompactSpace X] in
private theorem restrictPoleGlobalTest_compact [CompactSpace M] (b : DifferentialForm I M 1)
    (h : ∀ᶠ q in 𝓝 p, b q = 0) :
    IsCompact (closure {q : X | restrictPoleGlobalTest b q ≠ 0}) := by
  let B : M → ModelForm 1 := fun q => b q
  let K := tsupport B
  have hK : IsCompact K := (isClosed_tsupport _).isCompact
  have hp : p ∉ K := notMem_tsupport_iff_eventuallyEq.mpr h
  have hsub : K ⊆ (X : Set M) := fun q hq he => hp (he ▸ hq)
  have hcomp : IsCompact ((Subtype.val : X → M) ⁻¹' K) :=
    Topology.IsInducing.subtypeVal.isCompact_preimage' hK (by simpa only [Subtype.range_coe] using hsub)
  apply hcomp.of_isClosed_subset isClosed_closure
  apply closure_minimal _ ((isClosed_tsupport B).preimage continuous_subtype_val)
  intro q hq
  apply subset_closure
  exact fun hz => hq ((pullback_poleIncl_apply b q).trans hz)

private theorem globalPoleWedge_of_away_test [CompactSpace M]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    (b : DifferentialForm I M 1) (hb : ∀ᶠ q in 𝓝 p, b q = 0) :
    Integrable (globalPoleWedge d β b) μM ∧ (∫ q, globalPoleWedge d β b q ∂μM) = 0 := by
  classical
  let k := restrictPoleGlobalTest (p := p) b
  let F := globalPoleWedge d β b
  have hcompact := restrictPoleGlobalTest_compact b hb
  have hval : Topology.IsOpenEmbedding (Subtype.val : X → M) := (poleOpen p).isOpen.isOpenEmbedding_subtypeVal
  have hme := hval.measurableEmbedding
  have hm : Measure.map (Subtype.val : X → M) μX = (μM).restrict X :=
    map_riemannianVolumeMeasure_restrictOpen g X
  have he (q : X) : F q.val = (d.scale q.val).formWedge (k.exteriorDerivative q) (β q) := by
    change (d.scale q.val).formWedge (b.exteriorDerivative q.val) (compactPoleExtendTwoForm β q.val) = _
    rw [restrictPoleGlobalTest_d_apply, compactPoleExtendTwoForm_subtype]
  apply integral_of_supported_test μM (poleOpen p).isOpen.measurableSet
  · intro q hq
    have hy : q ∉ X := hq
    change (d.scale q).formWedge (b.exteriorDerivative q) (compactPoleExtendTwoForm β q) = 0
    rw [compactPoleExtendTwoForm, dite_eq_right hy, map_zero]
  · rw [← hm, hme.integrable_map_iff, hme.integral_map F]
    refine ⟨(punctured_midpoint_wedge_integrable d e β hβ k hcompact).congr
      (Eventually.of_forall fun q => (he q).symm), ?_⟩
    exact (integral_congr_ae (Eventually.of_forall he)).trans
      (midpoint_weak_adjoint_wedge_test d e β hβ k hcompact)

end LocalTransfers

variable [SigmaCompactSpace (poleOpen p)]

/-- The scalar-free midpoint negative form satisfies the signed weak exterior
equation against every smooth one-form on the original compact manifold. -/
theorem compactPole_weak_adjoint_wedge_global [CompactSpace M]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : X → PoleTwoForm) (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    (a : DifferentialForm I M 1) :
    let F := fun q => (d.scale q).formWedge (a.exteriorDerivative q) (compactPoleExtendTwoForm β q)
    Integrable F μM ∧ (∫ q, F q ∂μM) = 0 := by
  obtain ⟨R, hRpos, hR, ⟨K, _, hK⟩, hr⟩ := e.exists_compactPoleTestBall (g := g)
  let U := C.chart.symm '' ball (0 : PoleModel) R
  have hU : IsOpen U := (compactPoleBallImage_data C hR).1
  have hp : p ∈ U := by
    refine ⟨0, by simpa using hRpos, ?_⟩
    rw [← C.pole_eq_zero]
    exact C.chart.left_inv C.pole_mem
  obtain ⟨χ, h0, h1, _⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed I hU.isClosed_compl
    (isClosed_singleton (x := p)) (disjoint_left.mpr (fun x hx hy => hx (hy.symm ▸ hp)))
    (n := (⊤ : ℕ∞))
  let b : DifferentialForm I M 1 := ⟨fun q => χ q • a q, χ.contMDiff.smul_section a.contMDiff_toFun⟩
  let c := a - b
  let B : M → ModelForm 1 := fun q => b q
  have hb0 (q : M) (hq : q ∉ U) : ∀ᶠ y in 𝓝 q, b y = 0 := by
    filter_upwards [(nhds_le_nhdsSet (show q ∈ Uᶜ from hq)) h0] with y hy
    change χ y • a y = 0
    rw [hy, zero_smul]
  have hb : closure {q | b q ≠ 0} ⊆ U := by
    intro q hq
    by_contra hn
    have he : B =ᶠ[𝓝 q] 0 := hb0 q hn
    exact ((notMem_tsupport_iff_eventuallyEq (f := B)).mpr he) hq
  have hc : ∀ᶠ q in 𝓝 p, c q = 0 := by
    filter_upwards [(nhds_le_nhdsSet (mem_singleton p)) h1] with q hq
    let v : ModelForm 1 := a q
    have hneg : (-1 : ℝ) • v = -v := neg_one_smul ℝ v
    change v + (-1 : ℝ) • (χ q • v) = 0
    rw [hq, one_smul, hneg, add_neg_cancel]
  have hnear : Integrable (globalPoleWedge d β b) μM ∧
      (∫ q, globalPoleWedge d β b q ∂μM) = 0 := by
    have hbC : IsCompact (closure {q | b q ≠ 0}) := isClosed_closure.isCompact
    have h := compactPoleBallVolume_weak_adjoint_wedge d e β hβ hRpos hR hK hr b hbC hb
    refine integral_of_supported_test μM hU.measurableSet ?_
      (compactPoleChartIntegral_pull C hR (F := globalPoleWedge d β b) h)
    intro q hq
    unfold globalPoleWedge
    rw [globalPoleExteriorDerivative_zero_germ b q (hb0 q hq), map_zero, zero_apply]
  have hfar := globalPoleWedge_of_away_test d e β hβ c hc
  have hsum : b + c = a := by dsimp only [c]; abel
  have hsplit : globalPoleWedge d β a = fun q => globalPoleWedge d β b q + globalPoleWedge d β c q := by
    funext q
    calc
      globalPoleWedge d β a q = globalPoleWedge d β (b + c) q :=
        congrArg (fun t => globalPoleWedge d β t q) hsum.symm
      _ = _ := by
        unfold globalPoleWedge
        rw [DifferentialForm.exteriorDerivative_add, DifferentialForm.add_apply, map_add, add_apply]
  change Integrable (globalPoleWedge d β a) μM ∧ (∫ q, globalPoleWedge d β a q ∂μM) = 0
  rw [hsplit]
  exact ⟨hnear.1.add hfar.1, by rw [integral_add hnear.1 hfar.1, hnear.2, hfar.2, add_zero]⟩

end SmoothPoincare.MasterTwo
