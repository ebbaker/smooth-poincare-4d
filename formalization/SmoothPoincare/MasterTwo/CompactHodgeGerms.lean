import SmoothPoincare.MasterTwo.WeightedCompactDistribution

/-! # Gluing compact Hodge representatives
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19bfafd8acd4351a652b9194feb419c966d. Actual serving settings unavailable. -/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  Filter Manifold MeasureTheory Set TopologicalSpace
open scoped Bundle ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless]

private local instance : MeasurableSpace M := borel M
private local instance : BorelSpace M := ⟨rfl⟩
private local instance (U : Opens M) : MeasurableSpace U := borel U
private local instance (U : Opens M) : BorelSpace U := ⟨rfl⟩

local notation "μ[" g "]" => riemannianVolumeMeasure I M g

private def extendLocalTwoForm (U : Opens M) (B : DifferentialForm I U 2)
    (q : M) : PoleTwoForm := by
  classical
  exact if hq : q ∈ U then B ⟨q, hq⟩ else 0

omit [I.Boundaryless] in
private theorem extendLocalTwoForm_apply (U : Opens M) (B : DifferentialForm I U 2)
    (q : U) : extendLocalTwoForm U B q.val = (B q : PoleTwoForm) := by
  simp [extendLocalTwoForm, q.property]

omit [IsManifold I ∞ M] in
private theorem subtype_extChartAt_symm_eventuallyEq {U : Opens M} (q x : U)
    (hx : x.val ∈ (extChartAt I q.val).source) :
    (fun z => ((extChartAt I q).symm z).val) =ᶠ[𝓝 (extChartAt I q.val x.val)]
      (extChartAt I q.val).symm := by
  have hx' : x ∈ (extChartAt I q).source := by
    simpa [extChartAt_source, Opens.chartAt_eq] using hx
  have ht : extChartAt I q.val x.val ∈ (extChartAt I q).target :=
    (extChartAt I q).map_source hx'
  filter_upwards [(isOpen_extChartAt_target (I := I) q).mem_nhds ht] with z hz
  have hz' : ((extChartAt I q).symm z).val ∈ (extChartAt I q.val).source :=
    by simpa [extChartAt_source, Opens.chartAt_eq] using (extChartAt I q).map_target hz
  have he : extChartAt I q.val ((extChartAt I q).symm z).val = z :=
    (extChartAt I q).right_inv hz
  exact ((congrArg (extChartAt I q.val).symm he).symm.trans
    ((extChartAt I q.val).left_inv hz')).symm

private theorem subtype_formCoordinates {U : Opens M} (q x : U)
    (hx : x.val ∈ (chartAt H q.val).source) (v : PoleTwoForm) :
    (trivializationAt PoleTwoForm (PoleFormBundle I (M := U)) q ⟨x, v⟩).2 =
      (trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) q.val ⟨x.val, v⟩).2 := by
  rw [continuousAlternatingMap_trivializationAt_apply,
    continuousAlternatingMap_trivializationAt_apply]
  have hx' : x ∈ (chartAt H q).source := by simpa [Opens.chartAt_eq] using hx
  rw [TangentBundle.symmL_trivializationAt_eq_core hx',
    TangentBundle.symmL_trivializationAt_eq_core hx,
    tangentBundleCore_coordChange_achart, tangentBundleCore_coordChange_achart]
  have he : (extChartAt I x ∘ (extChartAt I q).symm) =ᶠ[𝓝 (extChartAt I q.val x.val)]
      (extChartAt I x.val ∘ (extChartAt I q.val).symm) :=
    (subtype_extChartAt_symm_eventuallyEq q x (by simpa using hx)).fun_comp (extChartAt I x.val)
  exact congrArg (fun T : PoleModel →L[ℝ] PoleModel => v.compContinuousLinearMap T)
    (he.fderivWithin_eq_of_nhds (𝕜 := ℝ) (s := range I))

private theorem extendLocalTwoForm_contMDiffAt {U : Opens M} (B : DifferentialForm I U 2)
    (q : U) :
    ContMDiffAt I (I.prod 𝓘(ℝ, PoleTwoForm)) ∞
      (fun x => TotalSpace.mk' (E := PoleFormBundle I (M := M)) PoleTwoForm x
        (extendLocalTwoForm U B x)) q.val := by
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) q.val
  let E' := trivializationAt PoleTwoForm (PoleFormBundle I (M := U)) q
  have hq : q.val ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have hq' : q ∈ E'.baseSet := mem_baseSet_trivializationAt _ _ _
  apply (Trivialization.contMDiffAt_section_iff E hq).mpr
  apply (contMDiffAt_subtype_iff (U := U) (x := q)).mp
  have hloc := (Trivialization.contMDiffAt_section_iff E' hq').mp (B.contMDiff_toFun q)
  apply hloc.congr_of_eventuallyEq
  filter_upwards [(continuous_subtype_val (p := fun x : M => x ∈ U)).continuousAt.preimage_mem_nhds
    ((chartAt H q.val).open_source.mem_nhds (mem_chart_source H q.val))] with x hx
  change (E ⟨x.val, extendLocalTwoForm U B x.val⟩).2 = (E' ⟨x, B x⟩).2
  rw [extendLocalTwoForm_apply]
  exact (subtype_formCoordinates q x hx (B x)).symm

variable [T2Space M] [SigmaCompactSpace M] (g : SmoothRiemannianMetric I M)

/-- A local representative is closed on the open submanifold and agrees almost everywhere
with the original field for the original metric volume restricted to that open set. -/
def CompactHodgeLocalRepresentative (F : M → PoleTwoForm) (U : Opens M)
    (B : DifferentialForm I U 2) : Prop :=
  B.exteriorDerivative = 0 ∧
    ∀ᵐ q ∂(μ[g]).restrict U, ∀ hq : q ∈ U, (B ⟨q, hq⟩ : PoleTwoForm) = F q

/-- Neighborhood representatives at every point of the compact manifold, including the pole. -/
def CompactHodgeHasLocalRepresentatives (F : M → PoleTwoForm) : Prop :=
  ∀ q : M, ∃ (U : Opens M) (_ : q ∈ U) (B : DifferentialForm I U 2),
    CompactHodgeLocalRepresentative g F U B

/-- The restricted ambient volume in a local representative is equivalently the
Riemannian volume of the induced metric on the open subtype. -/
theorem compactHodgeLocalRepresentative_iff_subtype (F : M → PoleTwoForm) (U : Opens M)
    (B : DifferentialForm I U 2) :
    let : SigmaCompactSpace U := isSigmaCompact_iff_sigmaCompactSpace.mp
      (DifferentialGeometry.Geometry.isSigmaCompact_of_isOpen I U.isOpen)
    CompactHodgeLocalRepresentative g F U B ↔
      B.exteriorDerivative = 0 ∧
        (fun x => (B x : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I U (g.restrictOpen U)]
          fun x => F x.val := by
  dsimp only [CompactHodgeLocalRepresentative]
  let : SigmaCompactSpace U := isSigmaCompact_iff_sigmaCompactSpace.mp
    (DifferentialGeometry.Geometry.isSigmaCompact_of_isOpen I U.isOpen)
  rw [← map_riemannianVolumeMeasure_restrictOpen g U]
  have hval : Topology.IsOpenEmbedding (Subtype.val : U → M) :=
    U.isOpen.isOpenEmbedding_subtypeVal
  have hme := hval.measurableEmbedding
  have himp := hme.ae_map_iff
    (μ := riemannianVolumeMeasure I U (g.restrictOpen U))
    (p := fun q => ∀ hq : q ∈ U, (B ⟨q, hq⟩ : PoleTwoForm) = F q)
  rw [himp]
  constructor
  · rintro ⟨hclosed, he⟩
    exact ⟨hclosed, he.mono fun x hx => hx x.property⟩
  · rintro ⟨hclosed, he⟩
    exact ⟨hclosed, he.mono fun _ hx _ => hx⟩

omit [I.Boundaryless] in
private theorem twoFormSection_eqOn_of_ae_eq {f b : M → PoleTwoForm} {U : Set M}
    (hU : IsOpen U) (he : f =ᵐ[(μ[g]).restrict U] b)
    (hf : ∀ q ∈ U, ContMDiffAt I (I.prod 𝓘(ℝ, PoleTwoForm)) ∞
      (fun x => TotalSpace.mk' (E := PoleFormBundle I (M := M)) PoleTwoForm x (f x)) q)
    (hb : ∀ q ∈ U, ContMDiffAt I (I.prod 𝓘(ℝ, PoleTwoForm)) ∞
      (fun x => TotalSpace.mk' (E := PoleFormBundle I (M := M)) PoleTwoForm x (b x)) q) :
    EqOn f b U := by
  let : (μ[g]).IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure g
  intro q hq
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) q
  have hqE : q ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  let repr (v : M → PoleTwoForm) (x : M) := (E ⟨x, v x⟩).2
  have hf' : ContinuousOn (repr f) (U ∩ E.baseSet) := fun x hx =>
    ((Trivialization.contMDiffAt_section_iff E hx.2).mp
      (hf x hx.1)).continuousAt.continuousWithinAt
  have hb' : ContinuousOn (repr b) (U ∩ E.baseSet) := fun x hx =>
    ((Trivialization.contMDiffAt_section_iff E hx.2).mp
      (hb x hx.1)).continuousAt.continuousWithinAt
  have he' : repr f =ᵐ[(μ[g]).restrict (U ∩ E.baseSet)] repr b :=
    (ae_restrict_of_ae_restrict_of_subset inter_subset_left he).mono fun x hx =>
      congrArg (fun v : PoleTwoForm => (E ⟨x, v⟩).2) hx
  have h := Measure.eqOn_open_of_ae_eq he' (hU.inter E.open_baseSet) hf' hb' ⟨hq, hqE⟩
  change (E ⟨q, f q⟩).2 = (E ⟨q, b q⟩).2 at h
  rw [← E.continuousLinearMapAt_apply_of_mem ℝ hqE,
    ← E.continuousLinearMapAt_apply_of_mem ℝ hqE] at h
  have hv := congrArg (E.symmL ℝ q) h
  simpa only [E.symmL_continuousLinearMapAt hqE] using hv

private theorem compactHodge_overlap {F : M → PoleTwoForm} {U V : Opens M}
    {A : DifferentialForm I U 2} {B : DifferentialForm I V 2}
    (hA : CompactHodgeLocalRepresentative g F U A)
    (hB : CompactHodgeLocalRepresentative g F V B)
    {q : M} (hqU : q ∈ U) (hqV : q ∈ V) :
    (A ⟨q, hqU⟩ : PoleTwoForm) = (B ⟨q, hqV⟩ : PoleTwoForm) := by
  have hU := ae_restrict_of_ae_restrict_of_subset
    (inter_subset_left : (U : Set M) ∩ V ⊆ U) hA.2
  have hV := ae_restrict_of_ae_restrict_of_subset
    (inter_subset_right : (U : Set M) ∩ V ⊆ V) hB.2
  have hOpen : IsOpen ((U : Set M) ∩ V) := U.isOpen.inter V.isOpen
  have he : extendLocalTwoForm U A =ᵐ[(μ[g]).restrict ((U : Set M) ∩ V)]
      extendLocalTwoForm V B := by
    filter_upwards [ae_restrict_mem hOpen.measurableSet, hU, hV] with x hx eU eV
    rw [extendLocalTwoForm_apply U A ⟨x, hx.1⟩, extendLocalTwoForm_apply V B ⟨x, hx.2⟩]
    exact (eU hx.1).trans (eV hx.2).symm
  have h := twoFormSection_eqOn_of_ae_eq g hOpen he
    (fun x hx => extendLocalTwoForm_contMDiffAt A ⟨x, hx.1⟩)
    (fun x hx => extendLocalTwoForm_contMDiffAt B ⟨x, hx.2⟩) ⟨hqU, hqV⟩
  rwa [extendLocalTwoForm_apply U A ⟨q, hqU⟩, extendLocalTwoForm_apply V B ⟨q, hqV⟩] at h

omit [SigmaCompactSpace M] [T2Space M] [I.Boundaryless] in
private theorem pullback_openTwoForm_apply {k : ℕ} (U : Opens M)
    (B : DifferentialForm I M k) (q : U) :
    (DifferentialForm.pullback (Subtype.val : U → M) (contMDiff_subtype_val (I := I)) B q :
      PoleModel [⋀^Fin k]→L[ℝ] ℝ) = (B q.val : PoleModel [⋀^Fin k]→L[ℝ] ℝ) := by
  rw [DifferentialForm.pullback_apply]
  apply ContinuousAlternatingMap.ext
  intro v
  change (B q.val).toFun (fun i => mfderiv I I (Subtype.val : U → M) q (v i)) =
    (B q.val).toFun v
  congr 1
  exact funext fun i => mfderiv_subtype_val_apply U q (v i)

omit [I.Boundaryless] in
/-- Smooth representatives of the same compact-volume a.e. field are unique. -/
theorem compactHodge_globalRepresentative_unique {F : M → PoleTwoForm}
    {A B : DifferentialForm I M 2}
    (hA : (fun q => (A q : PoleTwoForm)) =ᵐ[μ[g]] F)
    (hB : (fun q => (B q : PoleTwoForm)) =ᵐ[μ[g]] F) : A = B := by
  apply ContMDiffSection.ext
  intro q
  let a : M → PoleTwoForm := fun x => A x
  let b : M → PoleTwoForm := fun x => B x
  have he : a =ᵐ[(μ[g]).restrict univ] b := ae_restrict_of_ae (hA.trans hB.symm)
  exact twoFormSection_eqOn_of_ae_eq g isOpen_univ he
    (fun x _ => A.contMDiff_toFun x) (fun x _ => B.contMDiff_toFun x) (mem_univ q)

/-- Closed smooth neighborhood representatives glue on a compact manifold to the original
global a.e. field. Conversely the global form restricts to representatives at every point. -/
theorem compactHodge_hasLocalRepresentatives_iff_exists_global [CompactSpace M]
    (F : M → PoleTwoForm) :
    CompactHodgeHasLocalRepresentatives g F ↔
      ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[μ[g]] F ∧
        B.exteriorDerivative = 0 := by
  constructor
  · intro h
    classical
    choose U hmem B hB using h
    let f (x : M) : PoleTwoForm := B x ⟨x, hmem x⟩
    have hagree (q x : M) (hx : x ∈ U q) : f x = (B q ⟨x, hx⟩ : PoleTwoForm) :=
      compactHodge_overlap g (hB x) (hB q) (hmem x) hx
    let A : DifferentialForm I M 2 := ⟨fun x => f x, by
      intro q
      refine (extendLocalTwoForm_contMDiffAt (B q) ⟨q, hmem q⟩).congr_of_eventuallyEq ?_
      filter_upwards [(U q).isOpen.mem_nhds (hmem q)] with x hx
      congr 1
      exact (hagree q x hx).trans (extendLocalTwoForm_apply (U q) (B q) ⟨x, hx⟩).symm⟩
    refine ⟨A, ?_, ?_⟩
    · have hcover : (univ : Set M) ⊆ ⋃ q, ((U q : Opens M) : Set M) :=
        fun q _ => mem_iUnion.mpr ⟨q, hmem q⟩
      obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
        (fun q => (U q : Set M)) (fun q => (U q).isOpen) hcover
      have ht' : ⋃ q ∈ t, (U q : Set M) = univ := eq_univ_of_univ_subset ht
      have hae : (fun q => (A q : PoleTwoForm)) =ᵐ[(μ[g]).restrict (⋃ q ∈ t, (U q : Set M))] F := by
        refine (ae_eq_restrict_biUnion_finset_iff _ _ _ _).mpr fun q _ => ?_
        filter_upwards [ae_restrict_mem (U q).isOpen.measurableSet, (hB q).2] with x hx he
        exact (hagree q x hx).trans (he hx)
      rwa [ht', Measure.restrict_univ] at hae
    · apply ContMDiffSection.ext
      intro q
      let inc : U q → M := Subtype.val
      have hi : ContMDiff I I ∞ inc := contMDiff_subtype_val
      have hres : DifferentialForm.pullback inc hi A = B q := by
        apply ContMDiffSection.ext
        intro x
        exact (pullback_openTwoForm_apply (U q) A x).trans (hagree q x.val x.property)
      have hd := DifferentialForm.exteriorDerivative_pullback inc hi A
      rw [hres, (hB q).1] at hd
      have hv := congrArg (fun T : DifferentialForm I (U q) 3 =>
        (T ⟨q, hmem q⟩ : PoleModel [⋀^Fin 3]→L[ℝ] ℝ)) hd
      change (DifferentialForm.pullback inc hi A.exteriorDerivative ⟨q, hmem q⟩ :
        PoleModel [⋀^Fin 3]→L[ℝ] ℝ) = 0 at hv
      rw [pullback_openTwoForm_apply (U q) A.exteriorDerivative ⟨q, hmem q⟩] at hv
      exact hv
  · rintro ⟨A, hA, hclosed⟩ q
    let U : Opens M := ⟨univ, isOpen_univ⟩
    let inc : U → M := Subtype.val
    have hi : ContMDiff I I ∞ inc := contMDiff_subtype_val
    refine ⟨U, mem_univ q, DifferentialForm.pullback inc hi A, ?_, ?_⟩
    · rw [← DifferentialForm.exteriorDerivative_pullback inc hi A, hclosed]
      apply ContMDiffSection.ext
      intro x
      exact pullback_openTwoForm_apply U (0 : DifferentialForm I M 3) x
    · exact (ae_restrict_of_ae hA).mono fun x hx hmem =>
        (pullback_openTwoForm_apply U A ⟨x, hmem⟩).trans hx

/-- The compact regularity supplier used in the midpoint argument is equivalent to
supplying those same-field closed germs on the original compact manifold. -/
theorem compactHodge_regularSupplier_iff_local [CompactSpace M]
    {p : M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
    (d : RiemannianHodgeContract I g ν p s) :
    (∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[μ[g]] F ∧
        B.exteriorDerivative = 0) ↔
    (∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      CompactHodgeHasLocalRepresentatives g F) := by
  constructor
  · intro h F hF
    exact (compactHodge_hasLocalRepresentatives_iff_exists_global g F).mpr (h F hF)
  · intro h F hF
    exact (compactHodge_hasLocalRepresentatives_iff_exists_global g F).mp (h F hF)

end SmoothPoincare.MasterTwo
