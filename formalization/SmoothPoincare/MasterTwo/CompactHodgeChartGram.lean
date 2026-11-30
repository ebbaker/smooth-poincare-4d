import SmoothPoincare.MasterTwo.CompactHodgeSymbol
import DifferentialGeometry.Geometry.Curvature.Riemann.Basic.Field

/-! # Smooth physical cometric and negative two-form Gram in the compact chart

The scalar coefficients use the original metric, the given chart, and the actual
normalized negative projection. The chart coframe is evaluated in the tangent
fibre before taking either pairing.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Curvature Filter Metric
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "Cov" => (PoleModel →L[ℝ] ℝ)

/-- The original coordinate projection pulled back by the physical chart differential. -/
def compactHodgeChartCovector (C : SmoothPoleChart I M z) (x : PoleModel) (i : Fin 4) : Cov :=
  (EuclideanSpace.proj i).comp (mfderiv I 𝓘(ℝ, PoleModel) C.chart (C.chart.symm x))

/-- The cometric evaluated on the actual compact-chart coframe. -/
def compactHodgeChartCometric (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) (x : PoleModel) (i j : Fin 4) : ℝ :=
  (d.scale (C.chart.symm x)).dualMetric (compactHodgeChartCovector C x i).toLinearMap
    (compactHodgeChartCovector C x j).toLinearMap

/-- The Gram of the normalized negative projections of the actual coordinate wedges. -/
def compactHodgeChartNegativeGram (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) (x : PoleModel) (i j k l : Fin 4) : ℝ :=
  let t := d.scale (C.chart.symm x)
  let σ (m : Fin 4) := (compactHodgeChartCovector C x m).toLinearMap
  t.formMetric (t.normalizedNegativePart (physicalPrincipalWedge (σ i) (σ j)))
    (t.normalizedNegativePart (physicalPrincipalWedge (σ k) (σ l)))

private def coordinatePrimitive (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯)
    (i : Fin 4) : C^∞⟮I, M; ℝ⟯ :=
  ⟨fun q => EuclideanSpace.proj i (κ q), (EuclideanSpace.proj i).contMDiff.comp κ.contMDiff⟩

omit [IsManifold I ∞ M] in
private theorem coordinatePrimitive_fderiv (C : SmoothPoleChart I M z)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯)
    {x : PoleModel} (hx : x ∈ C.chart.target)
    (hκ : κ =ᶠ[𝓝 (C.chart.symm x)] C.chart) (i : Fin 4) :
    mfderiv I 𝓘(ℝ) (coordinatePrimitive κ i) (C.chart.symm x) =
      compactHodgeChartCovector C x i := by
  let q := C.chart.symm x
  let a : Cov := EuclideanSpace.proj i
  have hc := C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds (C.chart.map_target hx))
  have ha : ContMDiffAt 𝓘(ℝ, PoleModel) 𝓘(ℝ) ∞ a (C.chart q) := a.contMDiff.contMDiffAt
  have h := mfderiv_comp (I := I) (I' := 𝓘(ℝ, PoleModel)) (I'' := 𝓘(ℝ)) q
    (ha.mdifferentiableAt (by simp)) (hc.mdifferentiableAt (by simp))
  have he : ⇑(coordinatePrimitive κ i) =ᶠ[𝓝 q] a ∘ C.chart := hκ.fun_comp a
  rw [he.mfderiv_eq, h, mfderiv_eq_fderiv, a.fderiv]
  rfl

omit [IsManifold I ∞ M] in
private theorem inverseChart_contMDiffAt (C : SmoothPoleChart I M z)
    {x : PoleModel} (hx : x ∈ C.chart.target) :
    ContMDiffAt 𝓘(ℝ, PoleModel) I ∞ C.chart.symm x :=
  C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds hx)

variable [T2Space M] [SigmaCompactSpace M]

/-- Each physical cometric entry is smooth on the open ball of the given chart. -/
theorem contDiffAt_compactHodgeChartCometric [I.Boundaryless]
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {x : PoleModel} (hx : x ∈ ball 0 R) (i j : Fin 4) :
    ContDiffAt ℝ ∞ (fun y => compactHodgeChartCometric d C y i j) x := by
  obtain ⟨κ, hκ⟩ := exists_compactPoleChartContinuation C hR
  let A (k : Fin 4) := gradG g (coordinatePrimitive κ k)
  have h := CovariantDerivative.metric_inner_contMDiffAt g
    ((A i).contMDiff (C.chart.symm x)) ((A j).contMDiff (C.chart.symm x)) (by simp)
  apply contMDiffAt_iff_contDiffAt.mp
  apply (h.comp x (inverseChart_contMDiffAt C (hR (ball_subset_closedBall hx)))).congr_of_eventuallyEq
  filter_upwards [isOpen_ball.mem_nhds hx] with y hy
  have hyt := hR (ball_subset_closedBall hy)
  have hk := hκ y (ball_subset_closedBall hy)
  simp only [Function.comp_apply, compactHodgeChartCometric, d.dualMetric_eq, A, grad_g_apply, gradFun_def]
  rw [coordinatePrimitive_fderiv C κ hyt hk i, coordinatePrimitive_fderiv C κ hyt hk j]

omit [T2Space M] [SigmaCompactSpace M] in
private theorem continuedTwoForm_eq [I.Boundaryless] (C : SmoothPoleChart I M z)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯)
    {x : PoleModel} (hx : x ∈ C.chart.target)
    (hκ : κ =ᶠ[𝓝 (C.chart.symm x)] C.chart) (i j : Fin 4) :
    let D (k : Fin 4) : DifferentialForm I M 1 := (DifferentialForm.ofFunctionMap (coordinatePrimitive κ k)).exteriorDerivative
    DifferentialForm.wedge (D i) (D j) (C.chart.symm x) =
      physicalPrincipalWedge (compactHodgeChartCovector C x i).toLinearMap
        (compactHodgeChartCovector C x j).toLinearMap := by
  intro D
  let q := C.chart.symm x
  let one := ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel)
    (F := ℝ) (0 : Fin 1)
  have hD (k : Fin 4) : D k q = one (compactHodgeChartCovector C x k) := by
    apply ContinuousAlternatingMap.ext
    intro (v : Fin 1 → _)
    have hv : v = fun _ => v 0 := funext fun n => congrArg v (Subsingleton.elim n 0)
    rw [hv]
    refine (DifferentialForm.exteriorDerivative_ofFunction_apply
      (coordinatePrimitive κ k) (coordinatePrimitive κ k).contMDiff q (v 0)).trans ?_
    change mfderiv I 𝓘(ℝ) (coordinatePrimitive κ k) q (v 0) = _
    rw [coordinatePrimitive_fderiv C κ hx hκ k]
    rfl
  change ContinuousAlternatingMap.wedgeProduct (D i q) (D j q) (ContinuousLinearMap.mul ℝ ℝ) = _
  rw [hD i, hD j]
  exact wedge_oneForms_eq_physicalPrincipalWedge _ _

omit [T2Space M] [SigmaCompactSpace M] in
private theorem formMetric_contMDiffAt (d : RiemannianHodgeContract I g ν p s)
    (a b : DifferentialForm I M 2) (q₀ : M) :
    ContMDiffAt I 𝓘(ℝ) ∞ (fun q => (d.scale q).formMetric (a q) (b q)) q₀ := by
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) q₀
  have hq₀ : q₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have ha := (Bundle.Trivialization.contMDiffAt_section_iff E hq₀).mp (a.contMDiff_toFun q₀)
  have hb := (Bundle.Trivialization.contMDiffAt_section_iff E hq₀).mp (b.contMDiff_toFun q₀)
  apply (((d.smoothPairings.metric q₀).clm_apply ha).clm_apply hb).congr_of_eventuallyEq
  filter_upwards [E.open_baseSet.mem_nhds hq₀] with q hq
  have h (c : PoleTwoForm) : E.symmL ℝ q (E ⟨q, c⟩).2 = c := by
    rw [E.symmL_apply hq]
    exact E.symm_apply_apply_mk hq c
  symm
  change localFormMetric I d.scale q₀ q (E ⟨q, a q⟩).2 (E ⟨q, b q⟩).2 = _
  rw [localFormMetric, pullPairing_apply]
  change (d.scale q).formMetric (E.symmL ℝ q (E ⟨q, a q⟩).2)
    (E.symmL ℝ q (E ⟨q, b q⟩).2) = _
  rw [h, h]

/-- Each actual normalized negative Gram entry is smooth, including at the chart center. -/
theorem contDiffAt_compactHodgeChartNegativeGram [I.Boundaryless] (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {x : PoleModel} (hx : x ∈ ball 0 R) (i j k l : Fin 4) :
    ContDiffAt ℝ ∞ (fun y => compactHodgeChartNegativeGram d C y i j k l) x := by
  obtain ⟨κ, hκ⟩ := exists_compactPoleChartContinuation C hR
  let D (m : Fin 4) : DifferentialForm I M 1 := (DifferentialForm.ofFunctionMap (coordinatePrimitive κ m)).exteriorDerivative
  let b (m n : Fin 4) : DifferentialForm I M 2 := DifferentialForm.wedge (D m) (D n)
  let A (m n : Fin 4) : DifferentialForm I M 2 :=
    (Real.sqrt 2 / 2) • (b m n - d.star I (b m n))
  have ha (m n : Fin 4) (y : PoleModel) (hy : y ∈ ball 0 R) :
      A m n (C.chart.symm y) = (d.scale (C.chart.symm y)).normalizedNegativePart
        (physicalPrincipalWedge (compactHodgeChartCovector C y m).toLinearMap
          (compactHodgeChartCovector C y n).toLinearMap) := by
    let q := C.chart.symm y
    let v : PoleTwoForm := b m n q
    change (Real.sqrt 2 / 2) • (v + (-1 : ℝ) • (d.scale q).formStar v) = _
    have hv : v = physicalPrincipalWedge (compactHodgeChartCovector C y m).toLinearMap
        (compactHodgeChartCovector C y n).toLinearMap :=
      continuedTwoForm_eq C κ (hR (ball_subset_closedBall hy)) (hκ y (ball_subset_closedBall hy)) m n
    rw [hv, PoleFibreScale.normalizedNegativePart]
    congr 1
    apply ContinuousAlternatingMap.ext
    intro w
    simp only [ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply,
      ContinuousAlternatingMap.sub_apply, smul_eq_mul]
    ring
  apply contMDiffAt_iff_contDiffAt.mp
  apply ((formMetric_contMDiffAt d (A i j) (A k l) (C.chart.symm x)).comp x
    (inverseChart_contMDiffAt C (hR (ball_subset_closedBall hx)))).congr_of_eventuallyEq
  filter_upwards [isOpen_ball.mem_nhds hx] with y hy
  simp only [Function.comp_apply, compactHodgeChartNegativeGram, ha _ _ y hy]

end SmoothPoincare.MasterTwo
