import SmoothPoincare.MasterTwo.WeightedCompactDistribution

/-! # First-order Hodge tests on a full compact coordinate ball

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19b. The coordinate density includes the metric Jacobian of the original
compact volume. The test function may have support containing the chart center. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set Metric
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩

local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "Pairing" => (PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))
local notation "μM" => riemannianVolumeMeasure I M g

/-- The chart density of the tested two-form paired with two pulled-back covectors. -/
def compactHodgeFlux (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M z)
    (A : M → Pairing) (F : M → PoleTwoForm) (x : PoleModel) (ξ η : Cov) : ℝ :=
  let q := C.chart.symm x
  let D := mfderiv I 𝓘(ℝ, PoleModel) C.chart q
  let one := ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  compactPoleJacobian g C x * A q (ContinuousAlternatingMap.wedgeProduct
    (one (ξ.comp D)) (one (η.comp D)) (ContinuousLinearMap.mul ℝ ℝ)) (F q)

/-- Every constant coordinate coefficient is integrable for Lebesgue measure on the
ball. Each row annihilates differentials of scalar tests supported inside that ball. -/
def CompactHodgeChartTests (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M z)
    (R : ℝ) (A : M → Pairing) (F : M → PoleTwoForm) : Prop :=
  (∀ ξ η, IntegrableOn (fun x => compactHodgeFlux g C A F x ξ η) (ball 0 R)) ∧
  ∀ (ψ : PoleModel → ℝ), ContDiff ℝ ∞ ψ → tsupport ψ ⊆ ball 0 R → ∀ η,
    (∫ x in ball (0 : PoleModel) R, compactHodgeFlux g C A F x (fderiv ℝ ψ x) η) = 0

private abbrev df (φ : C^∞⟮I, M; ℝ⟯) := (DifferentialForm.ofFunctionMap φ).exteriorDerivative

omit [T2Space M] in
private theorem exact_pair (φ u₀ : C^∞⟮I, M; ℝ⟯) :
    (DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) (df u₀)).exteriorDerivative =
      DifferentialForm.wedge (df φ) (df u₀) := by
  have h := DifferentialForm.exteriorDerivative_wedge (DifferentialForm.ofFunctionMap φ) (df u₀)
  have e : Fin.finAddFlipAssoc (m := 0) (p := 1) (n := 1) = Equiv.refl (Fin 2) := by ext i; rfl
  rw [e, DifferentialForm.reindex_refl] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 2)) _ = _ at h
  rw [DifferentialForm.reindex_refl, pow_zero, one_smul,
    show (df u₀).exteriorDerivative = 0 from DifferentialForm.exteriorDerivative_sq _] at h
  apply h.trans
  suffices DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) (0 : DifferentialForm I M 2) = 0 by
    rw [this, add_zero]
  apply ContMDiffSection.ext
  intro q
  change ContinuousAlternatingMap.wedgeProduct _ 0 _ = 0
  exact ((ContinuousAlternatingMap.wedgeProductL (m := 0) (n := 2)
    (ContinuousLinearMap.mul ℝ ℝ)) (DifferentialForm.ofFunctionMap φ q)).map_zero

omit [T2Space M] in
private theorem df_chart (C : SmoothPoleChart I M z) (φ : C^∞⟮I, M; ℝ⟯)
    {u : PoleModel → ℝ} (hu : ContDiff ℝ ∞ u) {x : PoleModel} (hx : x ∈ C.chart.target)
    (hφ : ⇑φ =ᶠ[𝓝 (C.chart.symm x)] u ∘ C.chart) :
    df φ (C.chart.symm x) = ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)
      ((fderiv ℝ u x).comp (mfderiv I 𝓘(ℝ, PoleModel) C.chart (C.chart.symm x))) := by
  let q := C.chart.symm x
  have hc := C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds (C.chart.map_target hx))
  have hd := mfderiv_comp (I := I) (I' := 𝓘(ℝ, PoleModel)) (I'' := 𝓘(ℝ)) q
    (hu.contMDiff.mdifferentiableAt (by simp)) (hc.mdifferentiableAt (by simp))
  apply ContinuousAlternatingMap.ext
  intro (v : Fin 1 → _)
  have ev : v = fun _ => v 0 := funext fun i => congrArg v (Subsingleton.elim i 0)
  rw [ev]
  refine (DifferentialForm.exteriorDerivative_ofFunction_apply φ φ.contMDiff q (v 0)).trans ?_
  change mfderiv I 𝓘(ℝ) φ q (v 0) = _
  rw [hφ.mfderiv_eq (I := I) (I' := 𝓘(ℝ)), hd, mfderiv_eq_fderiv,
    show C.chart q = x from C.chart.right_inv hx]
  rfl

omit [IsManifold I ∞ M] [I.Boundaryless] in
private theorem lift_test (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (ψ : PoleModel → ℝ) (hψ : ContDiff ℝ ∞ ψ) (hs : tsupport ψ ⊆ ball 0 R) :
    ∃ φ : C^∞⟮I, M; ℝ⟯,
      (∀ x ∈ ball (0 : PoleModel) R, ⇑φ =ᶠ[𝓝 (C.chart.symm x)] ψ ∘ C.chart) ∧
      ∀ q ∉ C.chart.symm '' ball (0 : PoleModel) R, ⇑φ =ᶠ[𝓝 q] fun _ => 0 := by
  classical
  let f := fun q : M => if q ∈ C.chart.source then ψ (C.chart q) else 0
  let K := C.chart.symm '' tsupport ψ
  have hcomp : IsCompact (tsupport ψ) := (isCompact_closedBall (0 : PoleModel) R).of_isClosed_subset
    (isClosed_tsupport _) (hs.trans ball_subset_closedBall)
  have hK : IsClosed K := (hcomp.image_of_continuousOn
    (C.chart.symm.contMDiffOn.continuousOn.mono (hs.trans (ball_subset_closedBall.trans hR)))).isClosed
  have inside {q : M} (hq : q ∈ C.chart.source) : f =ᶠ[𝓝 q] ψ ∘ C.chart := by
    filter_upwards [C.chart.open_source.mem_nhds hq] with y hy using ite_eq_left hy
  have outside {q : M} (hq : q ∉ K) : f =ᶠ[𝓝 q] fun _ => 0 := by
    filter_upwards [hK.isOpen_compl.mem_nhds hq] with y hy
    by_cases h : y ∈ C.chart.source
    · rw [show f y = ψ (C.chart y) from ite_eq_left h]
      apply image_eq_zero_of_notMem_tsupport
      exact fun hh => hy ⟨_, hh, C.chart.left_inv h⟩
    · exact ite_eq_right h
  have smooth : ContMDiff I 𝓘(ℝ) ∞ f := by
    intro q
    by_cases h : q ∈ C.chart.source
    · exact ((hψ.contMDiff.contMDiffAt).comp q
        (C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds h))).congr_of_eventuallyEq (inside h)
    · apply contMDiffAt_const.congr_of_eventuallyEq
      apply outside
      rintro ⟨x, hx, rfl⟩
      exact h (C.chart.map_target (hR (ball_subset_closedBall (hs hx))))
  exact ⟨⟨f,smooth⟩, fun x hx => inside (C.chart.map_target (hR (ball_subset_closedBall hx))),
    fun q hq => outside (fun h => hq (image_mono hs h))⟩

variable [SigmaCompactSpace M]

omit [I.Boundaryless] in
private theorem chart_density_pullback (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {f : M → ℝ} (hf : Integrable f μM) :
    let U := C.chart.symm '' ball (0 : PoleModel) R
    let u := fun x => compactPoleJacobian g C x * f (C.chart.symm x)
    IntegrableOn u (ball 0 R) ∧ (∫ x in ball 0 R, u x) = ∫ q in U, f q ∂μM := by
  dsimp only
  let B := ball (0 : PoleModel) R
  let μ := compactPoleBallVolume g C R
  have hb := ball_subset_closedBall.trans hR
  have hm : AEMeasurable C.chart.symm μ :=
    ((C.chart.symm.contMDiffOn.continuousOn.mono hb).aemeasurable (μ := volume) measurableSet_ball)
      |>.mono_ac (withDensity_absolutelyContinuous _ _)
  have hfmap : Integrable f (Measure.map C.chart.symm μ) := by
    rw [compactPoleBallVolume_map g C hR]
    exact hf.integrableOn
  have hi := hfmap.comp_aemeasurable hm
  let J := compactPoleJacobian g C
  let ρ := fun x => ENNReal.ofReal (J x)
  let Φ := C.chart.symm.ofLE (m := 1) (by simp)
  have hJ : ContinuousOn J B := continuousOn_const.mul ((paramDensity_contOn g Φ).mono hb)
  have hρ : AEMeasurable ρ (volume.restrict B) :=
    (hJ.aemeasurable measurableSet_ball).ennreal_ofReal
  have ht : ∀ᵐ x ∂volume.restrict B, ρ x < ⊤ := Eventually.of_forall fun _ => ENNReal.ofReal_lt_top
  have hj (x : PoleModel) : (ρ x).toReal = J x :=
    ENNReal.toReal_ofReal (mul_nonneg (by positivity) (Real.sqrt_nonneg _))
  change Integrable (f ∘ C.chart.symm) ((volume.restrict B).withDensity ρ) at hi
  rw [integrable_withDensity_iff_integrable_smul₀' hρ ht] at hi
  refine ⟨?_, ?_⟩
  · change Integrable _ (volume.restrict B)
    simpa only [hj, smul_eq_mul, Function.comp_apply] using hi
  · rw [← compactPoleBallVolume_map g C hR, integral_map hm hfmap.aestronglyMeasurable]
    change _ = ∫ x, f (C.chart.symm x) ∂((volume.restrict B).withDensity ρ)
    rw [integral_withDensity_eq_integral_toReal_smul₀ hρ ht]
    simp only [hj, smul_eq_mul, B, J]

private theorem chart_tests_of_pairing (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) (A : M → Pairing) (F : M → PoleTwoForm)
    (h : ∀ a : DifferentialForm I M 1, let f := fun q => A q (a.exteriorDerivative q) (F q)
      Integrable f μM ∧ (∫ q, f q ∂μM) = 0) :
    CompactHodgeChartTests g C R A F := by
  obtain ⟨κ,hκ⟩ := exists_compactPoleChartContinuation C hR
  let coord (η : Cov) : C^∞⟮I, M; ℝ⟯ := ⟨fun q => η (κ q), η.contMDiff.comp κ.contMDiff⟩
  have germ (η : Cov) {x : PoleModel} (hx : x ∈ ball 0 R) :
      ⇑(coord η) =ᶠ[𝓝 (C.chart.symm x)] η ∘ C.chart :=
    (hκ x (ball_subset_closedBall hx)).fun_comp η
  let J := compactPoleJacobian g C
  let W (φ : C^∞⟮I, M; ℝ⟯) (η : Cov) (q : M) :=
    A q (DifferentialForm.wedge (df φ) (df (coord η)) q) (F q)
  have hw (φ : C^∞⟮I, M; ℝ⟯) (η : Cov) :
      Integrable (W φ η) μM ∧ ∫ q, W φ η q ∂μM = 0 := by
    simpa only [W, exact_pair] using h
      (DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) (df (coord η)))
  have flux {φ : C^∞⟮I, M; ℝ⟯} {u : PoleModel → ℝ} (hu : ContDiff ℝ ∞ u)
      (η : Cov) {x : PoleModel} (hx : x ∈ ball 0 R)
      (hφ : ⇑φ =ᶠ[𝓝 (C.chart.symm x)] u ∘ C.chart) :
      J x * W φ η (C.chart.symm x) = compactHodgeFlux g C A F x (fderiv ℝ u x) η := by
    have ht := hR (ball_subset_closedBall hx)
    change J x * A _ (ContinuousAlternatingMap.wedgeProduct
      (df φ _) (df (coord η) _) (ContinuousLinearMap.mul ℝ ℝ)) _ = _
    rw [df_chart C φ hu ht hφ, df_chart C (coord η) η.contDiff ht (germ η hx), η.fderiv]
    rfl
  constructor
  · intro ξ η
    apply (chart_density_pullback C hR (hw (coord ξ) η).1).1.congr
    filter_upwards [ae_restrict_mem (μ := volume) (measurableSet_ball (x := (0 : PoleModel)) (ε := R))]
      with x hx
    simpa only [ξ.fderiv] using flux ξ.contDiff η hx (germ ξ hx)
  · intro ψ hψ hs η
    obtain ⟨φ, hφ, hzero⟩ := lift_test C hR ψ hψ hs
    rw [← (setIntegral_congr_fun measurableSet_ball (fun x hx => flux hψ η hx (hφ x hx))),
      (chart_density_pullback C hR (hw φ η).1).2, setIntegral_eq_integral_of_forall_compl_eq_zero]
    · exact (hw φ η).2
    · intro q hq
      have hz : df φ q = 0 := by
        apply ContinuousAlternatingMap.ext
        intro (v : Fin 1 → _)
        have ev : v = fun _ => v 0 := funext fun i => congrArg v (Subsingleton.elim i 0)
        rw [ev]
        refine (DifferentialForm.exteriorDerivative_ofFunction_apply φ φ.contMDiff q (v 0)).trans ?_
        change mfderiv I 𝓘(ℝ) φ q (v 0) = 0
        rw [(hzero q hq).mfderiv_eq, mfderiv_const]
        rfl
      change A q (ContinuousAlternatingMap.wedgeProduct (df φ q) (df (coord η) q)
        (ContinuousLinearMap.mul ℝ ℝ)) (F q) = 0
      rw [hz]
      have hz' : ContinuousAlternatingMap.wedgeProduct (0 : PoleModel [⋀^Fin 1]→L[ℝ] ℝ)
          (df (coord η) q) (ContinuousLinearMap.mul ℝ ℝ) = 0 := by
        rw [← ContinuousAlternatingMap.wedge_productL_apply, map_zero, zero_apply]
      rw [hz', map_zero, zero_apply]

/-- Both flux systems for the original field on every full compact chart ball,
including the ball at the marked pole. The norm need only be integrable. -/
theorem CompactPoleL1WeakNegative.chartTests {d : RiemannianHodgeContract I g ν p s}
    {F : M → PoleTwoForm} (h : CompactPoleL1WeakNegative d F) (C : SmoothPoleChart I M z)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    CompactHodgeChartTests g C R (fun q => (d.scale q).formWedge) F ∧
      CompactHodgeChartTests g C R (fun q => (d.scale q).formMetric) F :=
  ⟨chart_tests_of_pairing C hR _ F (fun a => (h.hodgeTests a).1),
    chart_tests_of_pairing C hR _ F (fun a => (h.hodgeTests a).2)⟩

end SmoothPoincare.MasterTwo
