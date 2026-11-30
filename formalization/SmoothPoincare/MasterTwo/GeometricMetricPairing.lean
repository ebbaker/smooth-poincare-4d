import SmoothPoincare.MasterTwo.MetricHodgeBundle
import DifferentialGeometry.Geometry.Operator.Gradient.MetricSharpSmoothness

/-! # Smooth determinant metric in the actual two-form bundle chart

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The tangent chart supplies the inverse Gram coefficients. The actual inverse
alternating chart takes the corresponding ordered exterior basis to the
wedge basis of its cotangent frame.
-/

noncomputable section

open Bundle Module exteriorPower Set Set.powersetCard
open DifferentialGeometry
open DifferentialGeometry.Geometry.Connection (trivToE trivFromE trivToE_trivFromE)
open DifferentialGeometry.Geometry.Operator
open DifferentialGeometry.Tensor.Coordinates
open scoped Manifold ContDiff Topology BigOperators

namespace SmoothPoincare.MasterTwo

private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]

private abbrev CoordinateIndex := Fin (finrank ℝ PoleModel)
private abbrev PairIndex := powersetCard CoordinateIndex 2

private def modelCovector (i : CoordinateIndex) : PoleCovector :=
  (chartModelBasis PoleModel).dualBasis i

private def chartCovector (x₀ x : M) (i : CoordinateIndex) :
    Module.Dual ℝ (TangentSpace I x) :=
  (trivToE I x₀ x).toLinearMap.dualMap (modelCovector i)

private theorem chartCovector_on_frame (x₀ x : M)
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) x₀).baseSet) (i j : CoordinateIndex) :
    chartCovector I x₀ x i (chartBasisVecFiber (I := I) x₀ j x) = if j = i then 1 else 0 := by
  change modelCovector i (trivToE I x₀ x (trivFromE I x₀ x (chartModelBasis PoleModel j))) = _
  rw [trivToE_trivFromE I x₀ hx]
  exact (chartModelBasis PoleModel).dualBasis_apply_self i j

/-- Evaluating the sharp of a chart covector in the chart coframe extracts
the corresponding inverse Gram coefficient. -/
private theorem chartCovector_cometric (g : SmoothRiemannianMetric I M) (x₀ x : M)
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) x₀).baseSet) (i j : CoordinateIndex) :
    g.inner x (metricSharp g x (chartCovector I x₀ x i))
      (metricSharp g x (chartCovector I x₀ x j)) = chartInvGramMatrix g x₀ x i j := by
  classical
  rw [inner_metricSharp]
  change modelCovector i (trivToE I x₀ x (metricSharp g x (chartCovector I x₀ x j))) = _
  rw [trivToE_metricSharp (I := I) g x₀ (fun y => chartCovector I x₀ y j) hx]
  simp only [modelCovector, map_sum, map_smul, chartCovector_on_frame I x₀ x hx, mul_ite,
    mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true,
    (chartModelBasis PoleModel).dualBasis_apply_self, smul_eq_mul]

set_option backward.isDefEq.respectTransparency false in
private theorem form_symmL_eq (x₀ x : M)
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) x₀).baseSet) (α : PoleTwoForm) :
    (trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀).symmL ℝ x α =
      α.compContinuousLinearMap (trivToE I x₀ x) := by
  change (((trivializationAt PoleModel (TangentSpace I) x₀).continuousAlternatingMap
    ℝ (Fin 2) (trivializationAt ℝ (Bundle.Trivial M ℝ) x₀)).symmL ℝ x) α = _
  have hscalar : x ∈ (trivializationAt ℝ (Bundle.Trivial M ℝ) x₀).baseSet := by
    change x ∈ (Bundle.Trivial.trivialization M ℝ).baseSet
    simp
  have hform : x ∈ ((trivializationAt PoleModel (TangentSpace I) x₀).continuousAlternatingMap
      ℝ (Fin 2) (trivializationAt ℝ (Bundle.Trivial M ℝ) x₀)).baseSet := ⟨hx, hscalar⟩
  rw [Trivialization.symmL_apply _ hform]
  change (Bundle.Pretrivialization.continuousAlternatingMap ℝ (Fin 2)
    (trivializationAt PoleModel (TangentSpace I) x₀)
    (trivializationAt ℝ (Bundle.Trivial M ℝ) x₀)).symm x α = _
  rw [Pretrivialization.continuousAlternatingMap_symm_apply' ⟨hx, hscalar⟩]
  change ((Bundle.Trivial.trivialization M ℝ).symmL ℝ x).compContinuousAlternatingMap
    (α.compContinuousLinearMap (trivToE I x₀ x)) = _
  rw [Bundle.Trivial.symmL_trivialization]
  ext v
  rfl

private def chartFormBasis : Basis PairIndex ℝ PoleTwoForm :=
  ((chartModelBasis PoleModel).dualBasis.exteriorPower 2).map (covariantExteriorBridge PoleModel 2)

set_option backward.isDefEq.respectTransparency false in
private theorem chartFormBasis_exterior (x₀ x : M)
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) x₀).baseSet) (s : PairIndex) :
    (covariantExteriorBridge (TangentSpace I x) 2).symm
      ((trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀).symmL ℝ x (chartFormBasis s)) =
    exteriorPower.ιMulti ℝ 2 (fun k => chartCovector I x₀ x (ofFinEmbEquiv.symm s k)) := by
  rw [form_symmL_eq I x₀ x hx]
  change (covariantExteriorBridge (TangentSpace I x) 2).symm
    (ContinuousAlternatingMap.compContinuousLinearMap
      (covariantExteriorBridge PoleModel 2 ((chartModelBasis PoleModel).dualBasis.exteriorPower 2 s))
      (trivToE I x₀ x)) = _
  rw [← covariantExteriorBridge_pullback, LinearEquiv.symm_apply_apply,
    exteriorPower.basis_apply, exteriorPower.ιMulti_family, exteriorPower.map_apply_ιMulti]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- In the ordered wedge basis, the pairing entries are degree-two minors
of the inverse Gram matrix of the same Riemannian metric. -/
private theorem chartFormMetric_entry (g : SmoothRiemannianMetric I M)
    (scale : M → PoleFibreScale)
    (hMetric : ∀ x a b, (scale x).dualMetric a b =
      g.inner x (metricSharp g x a) (metricSharp g x b))
    (x₀ x : M) (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) x₀).baseSet)
    (s t : PairIndex) :
    localFormMetric I scale x₀ x (chartFormBasis s) (chartFormBasis t) =
      Matrix.det (Matrix.of fun i j : Fin 2 =>
        chartInvGramMatrix g x₀ x (ofFinEmbEquiv.symm s j) (ofFinEmbEquiv.symm t i)) := by
  let e := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀
  change (scale x).formMetric (e.symmL ℝ x (chartFormBasis s))
    (e.symmL ℝ x (chartFormBasis t)) = _
  rw [PoleFibreScale.formMetric_apply]
  change (scale x).dualMetric.exteriorPower 2
    ((covariantExteriorBridge (TangentSpace I x) 2).symm (e.symmL ℝ x (chartFormBasis s)))
    ((covariantExteriorBridge (TangentSpace I x) 2).symm (e.symmL ℝ x (chartFormBasis t))) = _
  rw [chartFormBasis_exterior I x₀ x hx s, chartFormBasis_exterior I x₀ x hx t]
  let B : LinearMap.BilinForm ℝ (Module.Dual ℝ (TangentSpace I x)) := (scale x).dualMetric
  let u (k : Fin 2) := chartCovector I x₀ x (ofFinEmbEquiv.symm s k)
  let v (k : Fin 2) := chartCovector I x₀ x (ofFinEmbEquiv.symm t k)
  change B.exteriorPower 2 (exteriorPower.ιMulti ℝ 2 u) (exteriorPower.ιMulti ℝ 2 v) = _
  rw [LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply, exteriorPower.map_apply_ιMulti,
    exteriorPower.pairingDual_ιMulti_ιMulti]
  apply congrArg Matrix.det
  ext i j
  change B (u j) (v i) = _
  exact (hMetric x (u j) (v i)).trans (chartCovector_cometric I g x₀ x hx _ _)

/-- The induced two-form metric is smooth in the actual alternating-form
bundle chart whenever the supplied covector metrics agree pointwise with
the cometric of the given smooth Riemannian metric. -/
theorem contMDiffAt_localFormMetric (g : SmoothRiemannianMetric I M)
    (scale : M → PoleFibreScale)
    (hMetric : ∀ x a b, (scale x).dualMetric a b =
      g.inner x (metricSharp g x a) (metricSharp g x b)) (x₀ : M) :
    ContMDiffAt I 𝓘(ℝ, PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) ∞
      (localFormMetric I scale x₀) x₀ := by
  classical
  let e := trivializationAt PoleModel (TangentSpace I) x₀
  have hx₀ : x₀ ∈ e.baseSet := mem_baseSet_trivializationAt _ _ _
  have hEntry (s t : PairIndex) : ContMDiffOn I 𝓘(ℝ) ∞
      (fun x => localFormMetric I scale x₀ x (chartFormBasis s) (chartFormBasis t))
      e.baseSet := by
    refine ContMDiffOn.congr (f := fun x => Matrix.det (Matrix.of fun i j : Fin 2 =>
      chartInvGramMatrix g x₀ x (ofFinEmbEquiv.symm s j) (ofFinEmbEquiv.symm t i)))
      ?_ (fun x hx => chartFormMetric_entry I g scale hMetric x₀ x hx s t)
    simp only [Matrix.det_fin_two, Matrix.of_apply]
    apply ContMDiffOn.sub <;> exact
      (chartInvGramMatrix_entry_contMDiffOn g x₀ _ _).mul
        (chartInvGramMatrix_entry_contMDiffOn g x₀ _ _)
  -- A fixed finite sum of rank-one pairings reconstructs the curried map.
  let coord (s : PairIndex) : PoleTwoForm →L[ℝ] ℝ :=
    LinearMap.toContinuousLinearMap (chartFormBasis.coord s)
  have hcoord (s t : PairIndex) : coord s (chartFormBasis t) = if s = t then 1 else 0 := by
    change chartFormBasis.coord s (chartFormBasis t) = _
    simp [Basis.coord_apply, Finsupp.single_apply, eq_comm]
  let reconstructed (x : M) : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
    ∑ s : PairIndex, ∑ t : PairIndex,
      localFormMetric I scale x₀ x (chartFormBasis s) (chartFormBasis t) •
        (coord s).smulRight (coord t)
  have hReconstructed : ContMDiffOn I 𝓘(ℝ, PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) ∞
      reconstructed e.baseSet := by
    refine contMDiffOn_finsetSum (fun s _ => contMDiffOn_finsetSum (fun t _ => ?_))
    exact (hEntry s t).smul contMDiffOn_const
  have hEquals (x : M) : localFormMetric I scale x₀ x = reconstructed x := by
    apply ContinuousLinearMap.coe_injective
    apply chartFormBasis.ext
    intro s
    change localFormMetric I scale x₀ x (chartFormBasis s) = reconstructed x (chartFormBasis s)
    apply ContinuousLinearMap.coe_injective
    apply chartFormBasis.ext
    intro t
    change localFormMetric I scale x₀ x (chartFormBasis s) (chartFormBasis t) =
      reconstructed x (chartFormBasis s) (chartFormBasis t)
    simp [reconstructed, ContinuousLinearMap.smulRight_apply, smul_eq_mul, hcoord]
  exact (hReconstructed.congr (fun x _ => hEquals x) x₀ hx₀).contMDiffAt
    (e.open_baseSet.mem_nhds hx₀)

end SmoothPoincare.MasterTwo
