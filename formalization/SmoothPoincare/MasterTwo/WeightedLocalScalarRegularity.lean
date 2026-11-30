import SmoothPoincare.MasterTwo.WeightedMidpointGeometry
import DifferentialGeometry.Analysis.Elliptic.DistributionalSupersolution
import DifferentialGeometry.Analysis.Elliptic.Euclidean.Regularity.HigherOrder
import DifferentialGeometry.Analysis.Integration.Measure.ChartIntegral
import DifferentialGeometry.Analysis.Integration.Measure.Chart.Null
import DifferentialGeometry.Analysis.Sobolev.Euclidean.Embedding.Iterated

/-! # Local scalar regularity for the physical midpoint adjoint

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a1b7e40846bdc36cdfca3a49886a755389, E03-I. The configured bounded
helper is GPT-6.2 Sol/ultra. Actual serving metadata are unavailable.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure MeasureTheory Filter Set Manifold
open DifferentialGeometry.Analysis.Laplacian.DistributionalSupersolution
  DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
  DifferentialGeometry.Analysis.Laplacian.TensorRegularity
  DifferentialGeometry.Analysis.Sobolev.EuclideanIteratedEmbedding
open scoped Manifold ContDiff Topology ENNReal

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s)
  (e : MarkedEndRadius I C)

local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "gₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : NeZero (Module.finrank ℝ PoleModel) := ⟨by simp [PoleModel]⟩

local notation "E₄" => EuclideanSpace ℝ (Fin (Module.finrank ℝ PoleModel))
local notation "κ" => toEuclidean (E := PoleModel)

omit [I.Boundaryless] in
/-- Smooth scalar representatives on open neighborhoods glue in the physical
volume. Positivity on open sets gives pointwise agreement on overlaps.
Countable localization gives global almost-everywhere agreement. -/
theorem exists_smooth_midpoint_scalar_of_local (f : X → ℝ)
    (hloc : ∀ x : X, ∃ (U : Set X) (F : X → ℝ), IsOpen U ∧ x ∈ U ∧
      ContMDiffOn I 𝓘(ℝ, ℝ) ∞ F U ∧ f =ᵐ[(μ).restrict U] F) :
    ∃ F : C^∞⟮I, X; ℝ⟯, f =ᵐ[μ] F := by
  classical
  choose U F hU hxU hF hae using hloc
  have hglobal (x : X) : ∀ᵐ y ∂μ, y ∈ U x → f y = F x y :=
    (ae_restrict_iff' (hU x).measurableSet).mp (hae x)
  have hoverlap (x z y : X) (hx : y ∈ U x) (hz : y ∈ U z) : F x y = F z y := by
    have hx' := ae_restrict_of_ae_restrict_of_subset
      (inter_subset_left : U x ∩ U z ⊆ U x) (hae x)
    have hz' := ae_restrict_of_ae_restrict_of_subset
      (inter_subset_right : U x ∩ U z ⊆ U z) (hae z)
    exact Measure.eqOn_open_of_ae_eq (EventuallyEq.trans (EventuallyEq.symm hx') hz')
      ((hU x).inter (hU z))
      ((hF x).continuousOn.mono inter_subset_left)
      ((hF z).continuousOn.mono inter_subset_right) ⟨hx, hz⟩
  let G (x : X) := F x x
  have hG (x y : X) (hy : y ∈ U x) : G y = F x y := hoverlap y x y (hxU y) hy
  have hGs : ContMDiff I 𝓘(ℝ, ℝ) ∞ G := by
    intro x
    exact ((hF x).contMDiffAt ((hU x).mem_nhds (hxU x))).congr_of_eventuallyEq
      (mem_of_superset ((hU x).mem_nhds (hxU x)) (fun _ => hG x _))
  let : LocallyCompactSpace X := Manifold.locallyCompact_of_finiteDimensional I
  let : SecondCountableTopology H := I.secondCountableTopology
  let : SecondCountableTopology X := ChartedSpace.secondCountable_of_sigmaCompact H X
  obtain ⟨J, hJ, hcover⟩ := isLindelof_univ.elim_countable_subcover U hU
    (fun x _ => mem_iUnion_of_mem x (hxU x))
  let : Countable J := hJ.to_subtype
  have hJae : ∀ᵐ y ∂μ, ∀ x : J, y ∈ U x → f y = F x y :=
    ae_all_iff.mpr fun x => hglobal x
  refine ⟨⟨G, hGs⟩, ?_⟩
  filter_upwards [hJae] with y hy
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hcover (mem_univ y))
  obtain ⟨hxJ, hyU⟩ := mem_iUnion.mp hx
  exact (hy ⟨x, hxJ⟩ hyU).trans (hG x y hyU).symm

omit [SigmaCompactSpace X] in
private theorem scalar_test_laplacian_support (φ : C^∞⟮I, X; ℝ⟯) :
    tsupport (ΔG gₑ φ) ⊆ tsupport (⇑φ) := by
  refine closure_minimal ?_ (isClosed_tsupport _)
  intro x hx
  by_contra hn
  have heq : (⇑φ : X → ℝ) =ᶠ[𝓝 x] fun _ => 0 :=
    notMem_tsupport_iff_eventuallyEq.mp hn
  have hlap := Δ_g_congr_of_eventuallyEq (I := I) gₑ φ.contMDiff
    (contMDiff_const : ContMDiff I 𝓘(ℝ, ℝ) ∞ (fun _ : X => (0 : ℝ))) heq
  have hφ : (⟨(φ : X → ℝ), φ.contMDiff⟩ : C^∞⟮I, X; ℝ⟯) = φ := by ext; rfl
  have hzero : ΔG gₑ φ x = 0 := by
    rw [← hφ, hlap]
    exact Δ_g_const (I := I) gₑ 0 x
  exact hx hzero

omit [I.Boundaryless] in
private theorem scalar_test_chart_integral (q : X) {L : X → ℝ}
    (hL : Integrable L μ) (hK : HasCompactSupport L) (hs : tsupport L ⊆ (chartAt H q).source) :
    let A := fun y : E₄ => densityOnEuclid (I := I) gₑ q y *
      L ((extChartAt I q).symm ((κ).symm y))
    IntegrableOn A (chartTargetEuclid (I := I) q) ∧
      (∫ y in chartTargetEuclid (I := I) q, A y) = ∫ x, L x ∂μ := by
  let c := extChartAt I q
  let m := (modelHaar (E := PoleModel)).restrict c.target
  let ρ (y : PoleModel) := chartDensity gₑ q (c.symm y)
  let w := fun y => ENNReal.ofReal (ρ y)
  let A := fun y : PoleModel => ρ y * L (c.symm y)
  have hmap : chartLocalMeasure gₑ q = (m.withDensity w).map c.symm := rfl
  have hmeas : AEMeasurable c.symm (m.withDensity w) :=
    (aemeasurable_extChartAt_symm_restrict_target (I := I) q).mono_ac
      (withDensity_absolutelyContinuous m w)
  have hw : AEMeasurable w m := aemeasurable_chartDensity_symm_pullback (I := I) gₑ q
  have hρ : ∀ᵐ y ∂m, (w y).toReal = ρ y := by
    filter_upwards [ae_restrict_mem (measurableSet_extChartAt_target (I := I) q)] with y hy
    apply ENNReal.toReal_ofReal
    have h := c.map_target hy
    rw [extChartAt_source, ← TangentBundle.trivializationAt_baseSet (I := I)] at h
    exact (chartDensity_pos gₑ q h).le
  have hlocal : Integrable L (chartLocalMeasure gₑ q) := by
    have hi := hL.integrableOn (s := tsupport L)
    change Integrable L ((riemannianVolumeMeasure I X gₑ).restrict (tsupport L)) at hi
    rw [riemannianVolumeMeasure_restrict_eq_chartLocalMeasure_restrict gₑ q hK hs] at hi
    exact IntegrableOn.integrable_of_forall_notMem_eq_zero hi fun _ =>
      image_eq_zero_of_notMem_tsupport
  have hi : Integrable A m := by
    rw [hmap] at hlocal
    have hh := (integrable_map_measure hlocal.aestronglyMeasurable hmeas).mp hlocal
    have hi := (integrable_withDensity_iff_integrable_smul₀' hw
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)).mp hh
    exact hi.congr (hρ.mono fun y h => by
      change (w y).toReal * L (c.symm y) = ρ y * L (c.symm y)
      rw [h])
  have hv := integral_riemannianVolumeMeasure_eq_chartDensity_of_tsupport_subset
    gₑ q hK hs hlocal.aestronglyMeasurable
  have hemb : MeasurableEmbedding ((κ) : PoleModel → E₄) :=
    (κ).toHomeomorph.measurableEmbedding
  have hm : (Measure.map κ m) = volume.restrict (chartTargetEuclid (I := I) q) := by
    have he : κ ⁻¹' (chartTargetEuclid (I := I) q) = c.target :=
      Set.preimage_image_eq _ (κ).injective
    change (Measure.map κ ((modelHaar (E := PoleModel)).restrict c.target)) = _
    rw [← he, ← hemb.restrict_map, map_toEuclidean_modelHaar_eq_volume]
  constructor
  · change Integrable _ (volume.restrict (chartTargetEuclid (I := I) q))
    rw [← hm, hemb.integrable_map_iff]
    simpa only [Function.comp_def, densityOnEuclid, ContinuousLinearEquiv.symm_apply_apply]
      using hi
  · change ∫ y, _ ∂volume.restrict (chartTargetEuclid (I := I) q) = _
    rw [← hm, hemb.integral_map]
    simpa only [m, c, poleGaugeVolume, Function.comp_def, densityOnEuclid,
      ContinuousLinearEquiv.symm_apply_apply]
      using hv.symm

/-- The scalar weak null equation localized to every compact smooth chart test.
The test extends by zero to the original puncture, and the physical density
combines with the Laplacian to give the weighted inverse-Gram divergence. -/
theorem midpoint_weak_adjoint_scalar_chart_test (f : X → ℝ) (β : X → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β) (q : X)
    (ψ : E₄ → ℝ) (hψ : ContDiff ℝ ∞ ψ) (hcs : HasCompactSupport ψ)
    (hct : tsupport ψ ⊆ chartTargetEuclid (I := I) q) :
    let L := fun y : E₄ => f ((extChartAt I q).symm ((κ).symm y)) *
      ∑ i, euclidPartial (E := PoleModel) i (laplacianChartTestFlux (I := I) gₑ q ψ i) y
    IntegrableOn L (chartTargetEuclid (I := I) q) ∧
      (∫ y in chartTargetEuclid (I := I) q, L y) = 0 := by
  let φ : C^∞⟮I, X; ℝ⟯ := ⟨chartTestPullback (I := I) q ψ,
    chartTestPullback_contMDiff (I := I) q hψ hcs hct⟩
  have hφ : HasCompactSupport (⇑φ) := HasCompactSupport.of_support_subset_isCompact
    (euclTestLift_isCompact (I := I) q hcs hct)
    (chartTestPullback_support_subset (I := I) q ψ)
  let L : X → ℝ := fun x => ΔG gₑ φ x * f x
  obtain ⟨hL, hzero⟩ := midpoint_weak_adjoint_scalar_test d e f β hnull φ hφ
  have hLs : tsupport L ⊆ tsupport (⇑φ) :=
    tsupport_mul_subset_left.trans (scalar_test_laplacian_support e φ)
  have hK : HasCompactSupport L :=
    hφ.of_isClosed_subset (isClosed_tsupport _) hLs
  obtain ⟨hi, he⟩ := scalar_test_chart_integral e q hL hK
    (hLs.trans (chartTestPullback_tsupport_subset_source (I := I) q hcs hct))
  have hf : (fun y => densityOnEuclid (I := I) gₑ q y * L ((extChartAt I q).symm ((κ).symm y))) =ᵐ[
      (volume : Measure E₄).restrict (chartTargetEuclid (I := I) q)]
      (fun y => f ((extChartAt I q).symm ((κ).symm y)) *
        ∑ i, euclidPartial (E := PoleModel) i (laplacianChartTestFlux (I := I) gₑ q ψ i) y) := by
    filter_upwards [ae_restrict_mem (chartTargetEuclid_isOpen (I := I) q).measurableSet]
      with y hy
    have hh := laplacian_chart_divergence (I := I) gₑ q hψ hcs hct hy
    change densityOnEuclid (I := I) gₑ q y * (ΔG gₑ φ _ * f _) = _
    rw [← mul_assoc, hh, mul_comm]
  exact ⟨hi.congr hf, (integral_congr_ae hf.symm).trans (he.trans hzero)⟩

omit [I.Boundaryless] in
private theorem scalar_local_rep_of_chart (q : X) (f : X → ℝ)
    {V : Set E₄} (hV : IsOpen V)
    (hqV : κ (extChartAt I q q) ∈ V) (G : E₄ → ℝ) (hG : ContDiffOn ℝ ∞ G V)
    (hae : (fun y => f ((extChartAt I q).symm ((κ).symm y))) =ᵐ[volume.restrict V] G) :
    ∃ (U : Set X) (F : X → ℝ), IsOpen U ∧ q ∈ U ∧
      ContMDiffOn I 𝓘(ℝ, ℝ) ∞ F U ∧ f =ᵐ[(μ).restrict U] F := by
  let c := extChartAt I q
  let k : X → E₄ := fun x => κ (c x)
  let W := c.source ∩ k ⁻¹' V
  let F : X → ℝ := G ∘ k
  have hc : ContMDiffOn I 𝓘(ℝ, PoleModel) ∞ c c.source := by
    simpa only [c, extChartAt_source] using
      (contMDiffOn_extChartAt (I := I) (n := ∞) (x := q))
  have hks : ContMDiffOn I 𝓘(ℝ, E₄) ∞ k c.source :=
    (κ).contDiff.contMDiff.comp_contMDiffOn hc
  have hW : IsOpen W := hks.continuousOn.isOpen_inter_preimage (isOpen_extChartAt_source q) hV
  have hqW : q ∈ W := ⟨mem_extChartAt_source q, hqV⟩
  let : LocallyCompactSpace X := Manifold.locallyCompact_of_finiteDimensional I
  obtain ⟨K, hK, hqK, hKW⟩ := exists_compact_subset hW hqW
  have hs : K ⊆ (chartAt H q).source := by
    intro x hx
    simpa only [c, extChartAt_source] using (hKW hx).1
  have hF : ContMDiffOn I 𝓘(ℝ, ℝ) ∞ F (interior K) :=
    hG.contMDiffOn.comp (hks.mono (interior_subset.trans fun _ hx => (hKW hx).1))
      (fun x hx => (hKW (interior_subset hx)).2)
  have hvol : ∀ᵐ y ∂(volume : Measure E₄), y ∈ V →
      f (c.symm ((κ).symm y)) = G y :=
    (ae_restrict_iff' hV.measurableSet).mp hae
  have hemb : MeasurableEmbedding ((κ) : PoleModel → E₄) :=
    (κ).toHomeomorph.measurableEmbedding
  rw [← map_toEuclidean_modelHaar_eq_volume (E := PoleModel), hemb.ae_map_iff] at hvol
  have hhaar : ∀ᵐ y ∂modelHaar (E := PoleModel), κ y ∈ V → f (c.symm y) = G (κ y) := by
    simpa only [ContinuousLinearEquiv.symm_apply_apply] using hvol
  have hbad : (modelHaar (E := PoleModel))
      {y | ¬ (κ y ∈ V → f (c.symm y) = G (κ y))} = 0 :=
    measure_eq_zero_iff_ae_notMem.mpr (hhaar.mono fun _ h hn => hn h)
  have hnull : chartLocalMeasure gₑ q {x | x ∈ K ∧ f x ≠ F x} = 0 := by
    apply DifferentialGeometry.Geometry.Measure.chartLocalMeasure_null_of_chart_image_null
    refine measure_mono_null ?_ hbad
    rintro _ ⟨x, ⟨⟨hxK, hne⟩, _⟩, rfl⟩
    change ¬ (κ (c x) ∈ V → f (c.symm (c x)) = G (κ (c x)))
    rw [c.left_inv (hKW hxK).1]
    exact fun h => hne (h (hKW hxK).2)
  have hKae : f =ᵐ[(μ).restrict K] F := by
    change f =ᵐ[(riemannianVolumeMeasure I X gₑ).restrict K] F
    rw [riemannianVolumeMeasure_restrict_eq_chartLocalMeasure_restrict gₑ q hK hs]
    apply (ae_restrict_iff' hK.measurableSet).mpr
    have hh := measure_eq_zero_iff_ae_notMem.mp hnull
    filter_upwards [hh] with x hn hx
    by_contra hne
    exact hn ⟨hx, hne⟩
  exact ⟨interior K, F, isOpen_interior, hqK, hF,
    ae_restrict_of_ae_restrict_of_subset interior_subset hKae⟩

private theorem scalar_midpoint_memLp_on_compact (f : X → ℝ) (β : X → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β) {K : Set X} (hK : IsCompact K) :
    MemLp f 2 ((μ).restrict K) := by
  let Q (x : X) := f x ^ 2 +
    ((d.scale x.val).conformal (e.logFactor x)).formMetric (β x) (β x)
  have hQ (x : X) : 0 ≤ Q x :=
    add_nonneg (sq_nonneg _) (((d.scale x.val).conformal (e.logFactor x)).formMetric_nonneg _)
  have hmem : MemLp (weightedEndCoefficient e.radius (-(3/2 : ℝ))
      (fun x => Real.sqrt (Q x))) 2 (cylindricalEndMeasure μ e.radius 0) := by
    have h : endAdjointWeight (-(3/2 : ℝ)) = -(3/2 : ℝ) := by norm_num [endAdjointWeight]
    simpa only [WeightedEndL2, poleGaugeVolume, h, Q] using hnull.2.2.2.1
  have hρ : Measurable (cylindricalEndDensity e.radius) :=
    (e.smooth.continuous.measurable.pow measurable_const).ennreal_ofReal
  have hu : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  rw [memLp_two_iff_integrable_sq_norm hmem.aestronglyMeasurable, cylindricalEndMeasure,
    physicalEndMeasure, hu, Measure.restrict_univ, integrable_withDensity_iff_integrable_smul' hρ
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)] at hmem
  have hQint : Integrable (fun x => (e.radius x)⁻¹ * Q x) μ := by
    refine hmem.congr (Eventually.of_forall fun x => ?_)
    have hp := e.positive x
    change (ENNReal.ofReal (e.radius x ^ (-4 : ℝ))).toReal *
      ‖e.radius x ^ (- -(3/2 : ℝ)) * Real.sqrt (Q x)‖ ^ 2 = (e.radius x)⁻¹ * Q x
    rw [ENNReal.toReal_ofReal (Real.rpow_nonneg hp.le _),
      Real.norm_of_nonneg (mul_nonneg (Real.rpow_nonneg hp.le _) (Real.sqrt_nonneg _)),
      mul_pow, Real.sq_sqrt (hQ x), ← mul_assoc, pow_two, ← Real.rpow_add hp, ← Real.rpow_add hp,
      show -4 + (- -(3/2 : ℝ) + - -(3/2 : ℝ)) = -1 by norm_num, Real.rpow_neg_one]
  obtain ⟨R, hR⟩ := hK.bddAbove_image e.smooth.continuous.continuousOn
  have hfs : AEStronglyMeasurable f ((μ).restrict K) :=
    (show AEStronglyMeasurable f μ from hnull.2.1).restrict
  rw [memLp_two_iff_integrable_sq hfs]
  have hb : Integrable (fun x => R * ((e.radius x)⁻¹ * Q x)) ((μ).restrict K) :=
    (hQint.const_mul R).integrableOn
  apply hb.mono' (hfs.pow 2)
  filter_upwards [ae_restrict_mem hK.measurableSet] with x hx
  change ‖f x ^ 2‖ ≤ _
  rw [Real.norm_of_nonneg (sq_nonneg (f x))]
  calc
    f x ^ 2 ≤ Q x := le_add_of_nonneg_right
      (((d.scale x.val).conformal (e.logFactor x)).formMetric_nonneg _)
    _ = e.radius x * ((e.radius x)⁻¹ * Q x) := by
      rw [← mul_assoc, mul_inv_cancel₀ (e.positive x).ne', one_mul]
    _ ≤ R * ((e.radius x)⁻¹ * Q x) := mul_le_mul_of_nonneg_right
      (hR ⟨x, hx, rfl⟩) (mul_nonneg (inv_nonneg.mpr (e.positive x).le) (hQ x))

/-- The physical midpoint scalar has square-integrable chart values on any
measurable subset whose closure is compact and lies in the chart target. -/
theorem scalar_midpoint_chart_memLp (f : X → ℝ) (β : X → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β) (q : X)
    {Ω : Set E₄} (ho : MeasurableSet Ω) (hc : IsCompact (closure Ω))
    (ht : closure Ω ⊆ chartTargetEuclid (I := I) q) :
    MemLp (fun y => f ((extChartAt I q).symm ((κ).symm y))) 2 (volume.restrict Ω) := by
  let target := chartTargetEuclid (I := I) q
  let c := extChartAt I q
  let inv : E₄ → X := fun z => c.symm ((κ).symm z)
  let K := inv '' closure Ω
  have hi : ContinuousOn inv target := (continuousOn_extChartAt_symm q).comp
    (κ).symm.continuous.continuousOn (fun _ hz => toEuclidean_symm_mem_target (I := I) hz)
  have hK : IsCompact K := hc.image_of_continuousOn (hi.mono ht)
  let a := K.indicator f
  have ha : MemLp a 2 μ := (memLp_indicator_iff_restrict hK.measurableSet).mpr
    (scalar_midpoint_memLp_on_compact d e f β hnull hK)
  let u := ha.toLp a
  let v := chartRestrictionLp gₑ q ho hc ht 2 u
  have hv : (v : E₄ → ℝ) =ᵐ[volume.restrict Ω] f ∘ inv := by
    refine (chartRestrictionLp_coeFn gₑ q ho hc ht 2 u).trans ?_
    have he := ae_chartInverse_of_ae gₑ q ho hc ht
      (show (u : X → ℝ) =ᵐ[μ] a from ha.coeFn_toLp)
    filter_upwards [he, ae_restrict_mem ho] with z hz hzΩ
    have hm : inv z ∈ K := ⟨z, subset_closure hzΩ, rfl⟩
    exact hz.trans (Set.indicator_of_mem hm f)
  exact (memLp_congr_ae hv).mp (Lp.memLp v)

/-- Local distributional-to-weak entry for the scalar metric Laplacian.
The premise takes the (L^2) value and its order-two homogeneous equation
in the chart. It returns the first-derivative Sobolev weak equation on a
relatively compact ball for the specified normalized coefficient. -/
def MarkedScalarChartWeakEntry : Prop :=
  ∀ (q : X) (u : E₄ → ℝ) (z : E₄) (r : ℝ), 0 < r →
    closure (Metric.ball z r) ⊆ chartTargetEuclid (I := I) q →
    MemLp u 2 (volume.restrict (Metric.ball z r)) →
    (∀ ψ : E₄ → ℝ, ContDiff ℝ ∞ ψ → HasCompactSupport ψ →
      tsupport ψ ⊆ chartTargetEuclid (I := I) q →
      let L := fun y => u y *
        ∑ i, euclidPartial (E := PoleModel) i (laplacianChartTestFlux (I := I) gₑ q ψ i) y
      IntegrableOn L (chartTargetEuclid (I := I) q) ∧
        (∫ y in chartTargetEuclid (I := I) q, L y) = 0) →
    ∀ (A : DeGiorgi.EllipticCoeff (Module.finrank ℝ PoleModel) (Metric.ball z r)) (k : ℝ),
      0 < k →
      (∀ y ∈ Metric.ball z r, ∀ i j,
        A.a y i j = k * weightedInvGramOnEuclid (I := I) gₑ q i j y) →
      DeGiorgi.IsSolution A u

/-- First-order weak equations on inner chart balls give a smooth physical
representative. The solution premise can use the larger ball for local
estimates before the elliptic bootstrap on the inner ball. -/
theorem midpoint_adjoint_scalar_regular_of_nested_solutions (f : X → ℝ)
    (hentry : ∀ (q : X) (z : E₄) (r R : ℝ), 0 < r → r < R →
      closure (Metric.ball z R) ⊆ chartTargetEuclid (I := I) q →
      ∀ (A : DeGiorgi.EllipticCoeff (Module.finrank ℝ PoleModel) (Metric.ball z r)) (k : ℝ),
        0 < k →
        (∀ y ∈ Metric.ball z r, ∀ i j,
          A.a y i j = k * weightedInvGramOnEuclid (I := I) gₑ q i j y) →
        DeGiorgi.IsSolution A (fun y => f ((extChartAt I q).symm ((κ).symm y)))) :
    ∃ F : C^∞⟮I, X; ℝ⟯, f =ᵐ[μ] F := by
  apply exists_smooth_midpoint_scalar_of_local e f
  intro q
  let c := extChartAt I q
  let z : E₄ := κ (c q)
  let u : E₄ → ℝ := fun y => f (c.symm ((κ).symm y))
  have hz : z ∈ chartTargetEuclid (I := I) q :=
    ⟨c q, c.map_source (mem_extChartAt_source q), rfl⟩
  obtain ⟨R₀, hR₀, hball⟩ := Metric.isOpen_iff.mp (chartTargetEuclid_isOpen (I := I) q) z hz
  let R := R₀ / 2
  have hR : 0 < R := half_pos hR₀
  let r := R / 2
  have hr : 0 < r := half_pos hR
  have hrR : r < R := half_lt_self hR
  have houter : closure (Metric.ball z R) ⊆ chartTargetEuclid (I := I) q :=
    Metric.closure_ball_subset_closedBall.trans
      ((Metric.closedBall_subset_ball (half_lt_self hR₀)).trans hball)
  have hlim : closure (Metric.ball z r) ⊆ chartTargetEuclid (I := I) q :=
    (closure_mono (Metric.ball_subset_ball hrR.le)).trans houter
  have hcompact : IsCompact (closure (Metric.ball z r)) :=
    (isCompact_closedBall z r).of_isClosed_subset isClosed_closure
      Metric.closure_ball_subset_closedBall
  obtain ⟨A, k, hk, hA⟩ :=
    exists_normalizedEllipticCoeff_eq_smul_weightedInvGramOnEuclid (I := I) gₑ q hr hlim
  have hsol : DeGiorgi.IsSolution A.1 u := hentry q z r R hr hrR houter A.1 k hk hA
  obtain ⟨_, _, _, _, _, B, hB, _⟩ := exists_chart_metric_bilinearForm (I := I) gₑ q hcompact hlim
  have hsmall : closure (Metric.ball z (r/2)) ⊆ Metric.ball z r :=
    Metric.closure_ball_subset_closedBall.trans (Metric.closedBall_subset_ball (half_lt_self hr))
  have hcompact' : IsCompact (closure (Metric.ball z (r/2))) :=
    (isCompact_closedBall z (r/2)).of_isClosed_subset isClosed_closure
      Metric.closure_ball_subset_closedBall
  obtain ⟨G, hG, hGa⟩ :=
    exists_contDiffOn_ae_eq_of_forall_memWkp_two Metric.isOpen_ball
      (fun n => hsol.memWkp n Metric.isOpen_ball Metric.isOpen_ball hcompact' hsmall B hk.ne'
        (fun y hy i j => (hA y hy i j).trans (by rw [hB y (subset_closure hy) i j])))
  exact scalar_local_rep_of_chart e q f Metric.isOpen_ball
    (Metric.mem_ball_self (half_pos hr)) G hG hGa

/-- Distributional entry to the first-derivative weak equation suffices
for a global smooth representative of the actual midpoint scalar slot. -/
theorem midpoint_adjoint_scalar_regular_of_chart_weak_entry
    (entry : MarkedScalarChartWeakEntry (g := g) e) (f : X → ℝ) (β : X → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β) :
    ∃ F : C^∞⟮I, X; ℝ⟯, f =ᵐ[μ] F := by
  apply midpoint_adjoint_scalar_regular_of_nested_solutions e f
  intro q z r R hr hrR houter A k hk hA
  have hlim := (closure_mono (Metric.ball_subset_ball hrR.le)).trans houter
  have hcompact : IsCompact (closure (Metric.ball z r)) :=
    (isCompact_closedBall z r).of_isClosed_subset isClosed_closure
      Metric.closure_ball_subset_closedBall
  exact entry q _ z r hr hlim
    (scalar_midpoint_chart_memLp d e f β hnull q Metric.isOpen_ball.measurableSet hcompact hlim)
    (midpoint_weak_adjoint_scalar_chart_test d e f β hnull q) A k hk hA

end SmoothPoincare.MasterTwo
