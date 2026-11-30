import SmoothPoincare.MasterTwo.CompactHodgeGerms
import SmoothPoincare.MasterTwo.WeightedCompactWedgeTransfer
import SmoothPoincare.MasterTwo.PositiveNormalPoleChart

/-! # Descent of closed Cartesian representatives

Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The coordinate and physical representatives use the same chart and original metric measure.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  Filter Manifold MeasureTheory Metric Set TopologicalSpace
open scoped Bundle ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "Alt" k => PoleModel [⋀^Fin k]→L[ℝ] ℝ

private theorem euclidean_alternating_trivialization (k : ℕ) (x y : PoleModel) (a : Alt k) :
    (trivializationAt (Alt k) (Bundle.continuousAlternatingMap ℝ (Fin k) PoleModel
      (TangentSpace 𝓘₄) ℝ (Bundle.Trivial PoleModel ℝ)) x ⟨y, a⟩).2 = a := by
  rw [continuousAlternatingMap_trivializationAt_apply, TangentBundle.symmL_model_space]
  ext v
  rfl

/-- A smooth Euclidean alternating coefficient field is a form in the model manifold. -/
def compactHodgeEuclideanForm {k : ℕ} (b : PoleModel → Alt k) (hb : ContDiff ℝ ∞ b) :
    DifferentialForm 𝓘₄ PoleModel k := by
  refine ⟨b, fun x => ?_⟩
  let e := trivializationAt (Alt k) (Bundle.continuousAlternatingMap ℝ (Fin k) PoleModel
    (TangentSpace 𝓘₄) ℝ (Bundle.Trivial PoleModel ℝ)) x
  apply (Trivialization.contMDiffAt_section_iff e (mem_baseSet_trivializationAt _ _ _)).mpr
  have h := hb.contMDiff.contMDiffAt (x := x)
  exact h.congr_of_eventuallyEq (Eventually.of_forall fun y =>
    euclidean_alternating_trivialization k x y (b y))

@[simp]
theorem compactHodgeEuclideanForm_apply {k : ℕ} (b : PoleModel → Alt k)
    (hb : ContDiff ℝ ∞ b) (x : PoleModel) :
    (compactHodgeEuclideanForm b hb x : Alt k) = b x := rfl

/-- The exterior derivative of the model form is the Cartesian exterior derivative. -/
theorem compactHodgeEuclideanForm_exteriorDerivative {k : ℕ} (b : PoleModel → Alt k)
    (hb : ContDiff ℝ ∞ b) (x : PoleModel) :
    ((compactHodgeEuclideanForm b hb).exteriorDerivative x : Alt (k + 1)) = extDeriv b x := by
  have hsource : x ∈ (extChartAt 𝓘₄ x).source := by simp
  have hInterior : ModelWithCorners.IsInteriorPoint 𝓘₄ x :=
    BoundarylessManifold.isInteriorPoint
  have h := DifferentialForm.exteriorDerivative_localRepresentation
    (compactHodgeEuclideanForm b hb) hsource hInterior
  simp only [euclidean_alternating_trivialization, extChartAt_model_space_eq_id,
    PartialEquiv.refl_symm, PartialEquiv.refl_coe, id_eq, compactHodgeEuclideanForm_apply] at h
  exact h

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {z : M}

/-- The actual open submanifold obtained from the original inverse chart and centered ball. -/
def compactHodgeChartBall (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) : Opens M :=
  ⟨C.chart.symm '' ball (0 : PoleModel) R,
    image_opens_isOpen C.chart.symm (U := ⟨_, isOpen_ball⟩) (ball_subset_closedBall.trans hR)⟩

private local instance : MeasurableSpace M := borel M
private local instance : BorelSpace M := ⟨rfl⟩

omit [IsManifold I ∞ M] in
private theorem inverse_chart_deriv_comp (C : SmoothPoleChart I M z) {q : M}
    (hq : q ∈ C.chart.source) :
    (mfderiv 𝓘₄ I C.chart.symm (C.chart q)).comp (mfderiv I 𝓘₄ C.chart q) =
      ContinuousLinearMap.id ℝ (TangentSpace I q) := by
  have hchart := C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds hq)
  have hinv := C.chart.symm.contMDiffOn.contMDiffAt
    (C.chart.open_target.mem_nhds (C.chart.map_source hq))
  have he : C.chart.symm ∘ C.chart =ᶠ[𝓝 q] id :=
    eventually_of_mem (C.chart.open_source.mem_nhds hq) fun y hy => C.chart.left_inv hy
  have hd := mfderiv_comp (I := I) (I' := 𝓘₄) (I'' := I) q
    (hinv.mdifferentiableAt (by simp)) (hchart.mdifferentiableAt (by simp))
  exact hd.symm.trans (he.mfderiv_eq.trans (mfderiv_id (I := I) (x := q)))

variable [I.Boundaryless] [T2Space M] [SigmaCompactSpace M]

/-- A smooth closed Euclidean representative descends to the original chart ball and agrees
almost everywhere with the original field in the original restricted metric volume. -/
theorem compactHodgeLocalRepresentative_of_chart
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {F : M → PoleTwoForm} {b : PoleModel → PoleTwoForm} (hb : ContDiff ℝ ∞ b)
    (hclosed : ∀ x ∈ ball (0 : PoleModel) R, extDeriv b x = 0)
    (hae : b =ᵐ[volume.restrict (ball (0 : PoleModel) R)] fun x =>
      (F (C.chart.symm x)).compContinuousLinearMap (mfderiv 𝓘₄ I C.chart.symm x)) :
    ∃ B : DifferentialForm I (compactHodgeChartBall C hR) 2,
      CompactHodgeLocalRepresentative g F (compactHodgeChartBall C hR) B := by
  let T := ball (0 : PoleModel) R
  let U := compactHodgeChartBall C hR
  let μ := (riemannianVolumeMeasure I M g).restrict U
  let μT := compactPoleBallVolume g C R
  have hsub : T ⊆ C.chart.target := ball_subset_closedBall.trans hR
  have hsource : (U : Set M) ⊆ C.chart.source := by
    rintro _ ⟨x, hx, rfl⟩
    exact C.chart.map_target (hsub hx)
  have hchart_mem {q : M} (hq : q ∈ U) : C.chart q ∈ T := by
    obtain ⟨x, hx, rfl⟩ := hq
    have he : C.chart (C.chart.symm x) = x := C.chart.right_inv (hsub hx)
    exact he.symm ▸ hx
  obtain ⟨κ, hκ⟩ := exists_compactPoleChartContinuation C hR
  let f : U → PoleModel := κ ∘ Subtype.val
  have hf : ContMDiff I 𝓘₄ ∞ f := κ.contMDiff.comp contMDiff_subtype_val
  let β := compactHodgeEuclideanForm b hb
  let B : DifferentialForm I U 2 := DifferentialForm.pullback f hf β
  have hκq (q : U) : κ =ᶠ[𝓝 q.val] C.chart := by
    have h := hκ (C.chart q.val) (ball_subset_closedBall (hchart_mem q.property))
    have he : C.chart.symm (C.chart q.val) = q.val := C.chart.left_inv (hsource q.property)
    exact he ▸ h
  have hf_eq (q : U) : f q = C.chart q.val := (hκq q).eq_of_nhds
  have hf_deriv (q : U) : (mfderiv I 𝓘₄ f q : PoleModel →L[ℝ] PoleModel) =
      mfderiv I 𝓘₄ C.chart q.val := by
    rw [mfderiv_comp (I := I) (I' := I) (I'' := 𝓘₄) q (κ.contMDiff.mdifferentiableAt (by simp))
      ((contMDiff_subtype_val (I := I) (n := ∞) (U := U)).mdifferentiableAt (by simp))]
    rw [(hκq q).mfderiv_eq (I := I) (I' := 𝓘₄)]
    ext v
    simp only [ContinuousLinearMap.comp_apply, mfderiv_subtype_val_apply, tangentSpaceCast]
    rfl
  refine ⟨B, ?_, ?_⟩
  · rw [← DifferentialForm.exteriorDerivative_pullback]
    apply ContMDiffSection.ext
    intro q
    rw [DifferentialForm.pullback_apply]
    have hx : f q ∈ T := by rw [hf_eq]; exact hchart_mem q.property
    have he : β.exteriorDerivative (f q) = 0 :=
      (compactHodgeEuclideanForm_exteriorDerivative b hb (f q)).trans (hclosed _ hx)
    rw [he]
    ext v
    rfl
  · have hm : AEMeasurable C.chart μ :=
      (C.chart.contMDiffOn.continuousOn.mono hsource).aemeasurable U.isOpen.measurableSet
    have hi : AEMeasurable C.chart.symm μT :=
      ((C.chart.symm.contMDiffOn.continuousOn.mono hsub).aemeasurable (μ := volume) measurableSet_ball)
        |>.mono_ac (withDensity_absolutelyContinuous _ _)
    have hmem : ∀ᵐ x ∂μT, x ∈ T :=
      (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem measurableSet_ball)
    have hmap : Measure.map C.chart μ = μT := by
      rw [show μ = Measure.map C.chart.symm μT from (compactPoleBallVolume_map g C hR).symm] at hm ⊢
      rw [AEMeasurable.map_map_of_aemeasurable hm hi]
      exact (Measure.map_congr (hmem.mono fun x hx => C.chart.right_inv (hsub hx))).trans Measure.map_id
    have hcoord : ∀ᵐ q ∂μ,
        b (C.chart q) = (F (C.chart.symm (C.chart q))).compContinuousLinearMap
          (mfderiv 𝓘₄ I C.chart.symm (C.chart q)) := by
      apply ae_of_ae_map (p := fun x => b x = (F (C.chart.symm x)).compContinuousLinearMap
        (mfderiv 𝓘₄ I C.chart.symm x)) hm
      rw [hmap]
      exact (withDensity_absolutelyContinuous _ _).ae_le hae
    filter_upwards [hcoord] with q hq hqU
    rw [DifferentialForm.pullback_apply, hf_eq, compactHodgeEuclideanForm_apply, hf_deriv]
    change (b (C.chart q)).compContinuousLinearMap (mfderiv I 𝓘₄ C.chart q) = F q
    rw [hq, ContinuousAlternatingMap.compContinuousLinearMap_compContinuousLinearMap,
      inverse_chart_deriv_comp C (hsource hqU)]
    have he : C.chart.symm (C.chart q) = q := C.chart.left_inv (hsource hqU)
    change (F (C.chart.symm (C.chart q))).compContinuousLinearMap
      (ContinuousLinearMap.id ℝ PoleModel) = F q
    rw [he]
    ext v
    rfl

omit [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] [SigmaCompactSpace M] in
/-- Every smooth centered chart contains a positive closed ball in its target. -/
theorem compactHodgeChartBall_exists_radius (C : SmoothPoleChart I M z) :
    ∃ R > 0, closedBall (0 : PoleModel) R ⊆ C.chart.target := by
  have hzero : (0 : PoleModel) ∈ C.chart.target := by
    rw [← C.pole_eq_zero]
    exact C.chart.map_source C.pole_mem
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (C.chart.open_target.mem_nhds hzero)
  exact ⟨r / 2, half_pos hr, (closedBall_subset_ball (half_lt_self hr)).trans hball⟩

omit [IsManifold I ∞ M] [I.Boundaryless] [T2Space M] [SigmaCompactSpace M] in
/-- The original chart center lies in the descended open ball of positive radius. -/
theorem compactHodgeChartBall_center_mem (C : SmoothPoleChart I M z) {R : ℝ} (hpos : 0 < R)
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) : z ∈ compactHodgeChartBall C hR := by
  refine ⟨0, mem_ball_self hpos, ?_⟩
  rw [← C.pole_eq_zero]
  exact C.chart.left_inv C.pole_mem

/-- Representatives on centered normal charts supply the local representatives required for
physical gluing, including at the marked point if it is among the chart centers. -/
theorem compactHodgeHasLocalRepresentatives_of_normalCharts [T2Space (TangentBundle I M)]
    (g : SmoothRiemannianMetric I M) (F : M → PoleTwoForm)
    (h : ∀ q : M, let C := framedNormalPoleChart g q (ContinuousLinearEquiv.refl ℝ PoleModel)
      ∃ R > 0, closedBall (0 : PoleModel) R ⊆ C.chart.target ∧
        ∃ b : PoleModel → PoleTwoForm, ContDiff ℝ ∞ b ∧
          (∀ x ∈ ball (0 : PoleModel) R, extDeriv b x = 0) ∧
          b =ᵐ[volume.restrict (ball (0 : PoleModel) R)] fun x =>
            (F (C.chart.symm x)).compContinuousLinearMap (mfderiv 𝓘₄ I C.chart.symm x)) :
    CompactHodgeHasLocalRepresentatives g F := by
  intro q
  obtain ⟨R, hpos, hR, b, hb, hclosed, hae⟩ := h q
  let C := framedNormalPoleChart g q (ContinuousLinearEquiv.refl ℝ PoleModel)
  obtain ⟨B, hB⟩ := compactHodgeLocalRepresentative_of_chart g C hR hb hclosed hae
  exact ⟨compactHodgeChartBall C hR, compactHodgeChartBall_center_mem C hpos hR, B, hB⟩

end SmoothPoincare.MasterTwo
