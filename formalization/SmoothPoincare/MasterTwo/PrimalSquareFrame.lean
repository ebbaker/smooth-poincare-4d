import SmoothPoincare.MasterTwo.PrimalTransposeColumns
import DifferentialGeometry.Analysis.Sobolev.Euclidean.Density
import DifferentialGeometry.Tensor.Exterior.ZeroForm

/-! # Smooth target columns for the marked primal principal square

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `2fe7e31`. Actual serving model and effort unavailable. The construction
is on an ordinary chart of the original Riemannian puncture.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Tensor.Coordinates Set Filter
open DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
  DifferentialGeometry.Analysis.Laplacian.TensorRegularity
open scoped Manifold ContDiff Topology Matrix BigOperators

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p}
  {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

local notation "X" => poleOpen p
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "Idx" => Fin (Module.finrank ℝ PoleModel)
local notation "E₄" => EuclideanSpace ℝ Idx
private local instance : NeZero (Module.finrank ℝ PoleModel) := ⟨by simp [PoleModel]⟩

/-- The Euclidean coordinate differential, regarded as an algebraic covector. -/
abbrev markedPrimalChartCovector (q x : X) (k : Idx) : PoleCovector :=
  (markedChartCoordinateCovector (I := I) q x k).toLinearMap

/-- The original physical metric lowers the ordinary chart tangent frame. -/
def markedPrimalChartLowered (q x : X) (i : Idx) : PoleCovector :=
  ((hₑ).inner x (chartBasisVecFiber (I := I) q i x)).toLinearMap

omit [I.Boundaryless] in
private theorem chart_source_mem_base {q x : X} (hx : x ∈ (extChartAt I q).source) :
    x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet := by
  rw [TangentBundle.trivializationAt_baseSet (I := I)]
  simpa only [extChartAt_source] using hx

omit [I.Boundaryless] in
/-- The coordinate differentials are dual to the chart tangent frame. -/
theorem markedPrimalChartCovector_apply_frame {q x : X}
    (hx : x ∈ (extChartAt I q).source) (k i : Idx) :
    markedPrimalChartCovector (I := I) q x k (chartBasisVecFiber (I := I) q i x) =
      if k = i then 1 else 0 := by
  let T := trivializationAt PoleModel (TangentSpace I) q
  have hT := chart_source_mem_base hx
  change (EuclideanSpace.basisFun Idx ℝ).toBasis.coord k
    (toEuclidean (T.continuousLinearMapAt ℝ x (T.symmL ℝ x (chartModelBasis PoleModel i)))) = _
  rw [T.continuousLinearMapAt_symmL hT, chartModelBasis_apply,
    ContinuousLinearEquiv.apply_symm_apply]
  change (EuclideanSpace.single i (1 : ℝ)) k = _
  simp

omit [I.Boundaryless] in
private theorem markedPrimalChartLowered_sharp (q x : X) (i : Idx) :
    metricSharp hₑ x (markedPrimalChartLowered (g := g) e q x i) =
      chartBasisVecFiber (I := I) q i x := by
  change (metricFlatMap hₑ x).symm ((metricFlatMap hₑ x)
    (chartBasisVecFiber (I := I) q i x)) = _
  exact (metricFlatMap hₑ x).symm_apply_apply _

omit [I.Boundaryless] in
/-- The physical source cometric on two lowered chart frame vectors is the
original chart Gram matrix. -/
theorem markedPrimalChartLowered_pair (q x : X) (i j : Idx) :
    ((d.scale x.val).conformal (e.logFactor x)).dualMetric
      (markedPrimalChartLowered (g := g) e q x i) (markedPrimalChartLowered (g := g) e q x j) =
        chartGramMatrix hₑ q x i j := by
  rw [poleGaugeConformalScale_cometric I d e, markedPrimalChartLowered_sharp,
    markedPrimalChartLowered_sharp]
  rfl

omit [I.Boundaryless] in
/-- In the source cometric, the lowered chart frame and coordinate covectors
pair to the Kronecker delta. -/
theorem markedPrimalChartLowered_covector_pair {q x : X}
    (hx : x ∈ (extChartAt I q).source) (i k : Idx) :
    ((d.scale x.val).conformal (e.logFactor x)).dualMetric
      (markedPrimalChartLowered (g := g) e q x i) (markedPrimalChartCovector (I := I) q x k) =
        if k = i then 1 else 0 := by
  rw [poleGaugeConformalScale_cometric I d e, markedPrimalChartLowered_sharp,
    inner_metricSharp_right]
  exact markedPrimalChartCovector_apply_frame hx k i

omit [I.Boundaryless] in
/-- The source cometric on the coordinate covectors reads the inverse Gram
matrix of the physical metric. -/
theorem markedPrimalChartCovector_pair {q x : X}
    (hx : x ∈ (extChartAt I q).source) (k l : Idx) :
    ((d.scale x.val).conformal (e.logFactor x)).dualMetric
      (markedPrimalChartCovector (I := I) q x k) (markedPrimalChartCovector (I := I) q x l) =
        (chartGramMatrix hₑ q x)⁻¹ k l := by
  rw [poleGaugeConformalScale_cometric I d e, inner_metricSharp]
  rw [metricSharp_eq_chartBasis_sum (I := I) hₑ q
    (markedPrimalChartCovector (I := I) q x l) (chart_source_mem_base hx), map_sum]
  simp only [map_smul, smul_eq_mul, chartInvGramMatrix]
  let T := (chartGramMatrix hₑ q x)⁻¹
  let ξ (a : Idx) := markedPrimalChartCovector (I := I) q x a
  let v (b : Idx) := chartBasisVecFiber (I := I) q b x
  change (∑ a, (∑ b, T a b * ξ l (v b)) * ξ k (v a)) = T k l
  have hframe (a b : Idx) : ξ a (v b) = if a = b then 1 else 0 :=
    markedPrimalChartCovector_apply_frame hx a b
  simp only [hframe, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

omit [I.Boundaryless] in
/-- The scalar part of the test column is constant in the chart. -/
theorem markedPrimalSquareFrame_scalar {q x : X}
    (hx : x ∈ (extChartAt I q).source) (i k : Idx) :
    (markedGaugePrincipalSymbol d e x (markedPrimalChartCovector (I := I) q x k)
      (markedPrimalChartLowered (g := g) e q x i)).1 = -(if k = i then 1 else 0) := by
  rw [(markedGaugePrincipalSymbol_rows d e x _ _).1, markedPrimalChartLowered_sharp,
    markedPrimalChartCovector_apply_frame hx]

private def scalarCoordinates : Idx → E₄ →L[ℝ] ℝ :=
  fun k => ((EuclideanSpace.basisFun Idx ℝ).toBasis.coord k).toContinuousLinearMap

private theorem exists_chart_coordinate_tests (q : X) {r : ℝ}
    (hr : Metric.closedBall (toEuclidean (extChartAt I q q)) r ⊆ Analysis.Laplacian.MetricExtension.chartTargetEuclid (I := I) q) :
    ∃ (χ : C^∞⟮I, X; ℝ⟯) (f : Idx → C^∞⟮I, X; ℝ⟯),
      tsupport (χ : X → ℝ) ⊆ (chartAt H q).source ∧
      ∀ x ∈ (extChartAt I q).source,
        toEuclidean (extChartAt I q x) ∈ Metric.ball (toEuclidean (extChartAt I q q)) r →
        χ x = 1 ∧ ∀ k, (mfderiv I 𝓘(ℝ) (f k) x).toLinearMap =
          markedPrimalChartCovector (I := I) q x k := by
  let z := toEuclidean (extChartAt I q q)
  obtain ⟨δ, η, hδ, _, hη, hc, _, heq, hs⟩ :=
    DifferentialGeometry.Analysis.Sobolev.Euclidean.exists_smooth_cutoff_with_neighborhood
      (isCompact_closedBall z r) (Analysis.Laplacian.MetricExtension.chartTargetEuclid_isOpen (I := I) q) hr
  let χ : C^∞⟮I, X; ℝ⟯ := ⟨chartTestPullback (I := I) q η,
    chartTestPullback_contMDiff q hη hc hs⟩
  let F (k : Idx) (w : E₄) := η w * scalarCoordinates k w
  have hF (k : Idx) : ContDiff ℝ ∞ (F k) := hη.mul (scalarCoordinates k).contDiff
  have hfsub (k : Idx) : tsupport (F k) ⊆ tsupport η := by
    apply closure_mono
    intro w hw hz
    exact hw (by simp [F, hz])
  let f (k : Idx) : C^∞⟮I, X; ℝ⟯ := ⟨chartTestPullback (I := I) q (F k),
    chartTestPullback_contMDiff q (hF k)
      (hc.of_isClosed_subset (isClosed_tsupport _) (hfsub k)) ((hfsub k).trans hs)⟩
  refine ⟨χ, f, chartTestPullback_tsupport_subset_source q hc hs, ?_⟩
  intro x hx hw
  have hsrc : x ∈ (chartAt H q).source := by
    simpa only [extChartAt_source] using hx
  have hηone {w : E₄} (hw : w ∈ Metric.ball z r) : η w = 1 :=
    heq w (Metric.self_subset_cthickening _ (Metric.ball_subset_closedBall hw))
  refine ⟨(chartTestPullback_apply_of_mem q η hsrc).trans (hηone hw), ?_⟩
  intro k
  have hder : fderiv ℝ (F k) (toEuclidean (extChartAt I q x)) = scalarCoordinates k := by
    have hloc : F k =ᶠ[𝓝 (toEuclidean (extChartAt I q x))] (scalarCoordinates k : E₄ → ℝ) := by
      filter_upwards [Metric.isOpen_ball.mem_nhds hw] with w hw'
      simp [F, hηone hw']
    rw [hloc.fderiv_eq, ContinuousLinearMap.fderiv]
  rw [smoothScalar_chartTestPullback_mfderiv (f k) hx (F k) rfl
    ((hF k).differentiable (by simp) _), hder]
  rfl

omit [I.Boundaryless] in
private theorem cutoffGram_smooth (q : X) (χ : C^∞⟮I, X; ℝ⟯)
    (hχ : tsupport (χ : X → ℝ) ⊆ (chartAt H q).source) (i j : Idx) :
    ContMDiff I 𝓘(ℝ) ∞ (fun x : X => χ x * chartGramMatrix hₑ q x i j) := by
  have hgram : ContMDiffOn I 𝓘(ℝ) ∞ (fun x : X => chartGramMatrix hₑ q x i j)
      (chartAt H q).source := by
    simpa only [TangentBundle.trivializationAt_baseSet] using
      chartGramMatrix_entry_contMDiffOn hₑ q i j
  apply contMDiff_of_tsupport
  intro x hx
  have hsub : tsupport (fun x : X => χ x * chartGramMatrix hₑ q x i j) ⊆ tsupport (χ : X → ℝ) := by
    apply closure_mono
    intro y hy hz
    apply hy
    change χ y * chartGramMatrix hₑ q y i j = 0
    rw [hz, zero_mul]
  exact ((χ.contMDiff.contMDiffOn.mul hgram) x (hχ (hsub hx))).contMDiffAt
    ((chartAt H q).open_source.mem_nhds (hχ (hsub hx)))

private def cutoffChartLowered (q : X) (χ : C^∞⟮I, X; ℝ⟯)
    (hχ : tsupport (χ : X → ℝ) ⊆ (chartAt H q).source)
    (f : Idx → C^∞⟮I, X; ℝ⟯) (i : Idx) : DifferentialForm I X 1 :=
  ∑ j, polePotentialMul (fun x => χ x * chartGramMatrix hₑ q x i j)
    (cutoffGram_smooth (g := g) e q χ hχ i j)
    (DifferentialForm.ofFunctionMap (f j)).exteriorDerivative

private theorem cutoffChartLowered_covector (q : X) (χ : C^∞⟮I, X; ℝ⟯)
    (hχ : tsupport (χ : X → ℝ) ⊆ (chartAt H q).source)
    (f : Idx → C^∞⟮I, X; ℝ⟯) (i : Idx) {x : X}
    (hx : x ∈ (extChartAt I q).source) (hone : χ x = 1)
    (hf : ∀ j, (mfderiv I 𝓘(ℝ) (f j) x).toLinearMap = markedPrimalChartCovector (I := I) q x j) :
    polePotentialCovectorAt (cutoffChartLowered (g := g) e q χ hχ f i) x =
      markedPrimalChartLowered (g := g) e q x i := by
  let b := chartBasisFamily (I := I) q (chart_source_mem_base hx)
  apply b.ext
  intro k
  rw [show b k = chartBasisVecFiber (I := I) q k x from chartBasisFamily_apply _ _ _]
  let v := chartBasisVecFiber (I := I) q k x
  change cutoffChartLowered (g := g) e q χ hχ f i x (fun _ : Fin 1 => v) =
    chartGramMatrix hₑ q x i k
  have hcol (j : Idx) : (DifferentialForm.ofFunctionMap (f j)).exteriorDerivative x
      (fun _ : Fin 1 => v) = if j = k then 1 else 0 := by
    change (DifferentialForm.exteriorDerivative
      (DifferentialForm.ofFunction (f j) (f j).contMDiff) x).toFun (fun _ => v) = _
    rw [DifferentialForm.exteriorDerivative_ofFunction_apply, mvfderiv_real_eq_mfderiv]
    exact (DFunLike.congr_fun (hf j) v).trans (markedPrimalChartCovector_apply_frame hx j k)
  let eval : DifferentialForm I X 1 →+ ℝ :=
    { toFun := fun (u : DifferentialForm I X 1) => u x (fun _ : Fin 1 => v)
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  change eval (cutoffChartLowered (g := g) e q χ hχ f i) = _
  unfold cutoffChartLowered
  rw [map_sum]
  trans ∑ j : Idx, chartGramMatrix hₑ q x i j * (if j = k then 1 else 0)
  · apply Finset.sum_congr rfl
    intro j _
    let A : PoleModel [⋀^Fin 1]→L[ℝ] ℝ := (DifferentialForm.ofFunctionMap (f j)).exteriorDerivative x
    change ((χ x * chartGramMatrix hₑ q x i j) • A) (fun _ => v) = _
    have hA : A (fun _ => v) = if j = k then 1 else 0 := hcol j
    rw [ContinuousAlternatingMap.smul_apply, smul_eq_mul, hA, hone, one_mul]
  · simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]

private def chiralDerivative (a : DifferentialForm I X 1) : DifferentialForm I X 2 :=
  (Real.sqrt 2 / 2) • (a.exteriorDerivative -
    (poleGaugeConformalScale_smooth I d e).star I a.exteriorDerivative)

private theorem chiralDerivative_apply (a : DifferentialForm I X 1) (x : X) :
    (chiralDerivative d e a x : PoleTwoForm) =
      (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2 := by
  rw [poleGaugeOperator_snd_conformal, chiralDerivative, DifferentialForm.smul_apply,
    DifferentialForm.sub_apply, SmoothHodgePairings.star_apply,
    PoleFibreScale.normalizedNegativePart]
  congr 1
  let A : PoleTwoForm := a.exteriorDerivative x
  let B : PoleTwoForm := ((d.scale x.val).conformal (e.logFactor x)).formStar A
  change A + (-1 : ℝ) • B = A - B
  exact (congrArg (A + ·) (neg_one_smul ℝ B)).trans (sub_eq_add_neg A B).symm

private def symbolTwoForm (f : C^∞⟮I, X; ℝ⟯) (a : DifferentialForm I X 1) :
    DifferentialForm I X 2 :=
  chiralDerivative d e (polePotentialMul f f.contMDiff a) -
    ⟨fun x => f x • chiralDerivative d e a x, f.contMDiff.smul_section
      (chiralDerivative d e a).contMDiff⟩

private theorem symbolTwoForm_apply (f : C^∞⟮I, X; ℝ⟯) (a : DifferentialForm I X 1) (x : X) :
    (symbolTwoForm d e f a x : PoleTwoForm) = ((markedGaugePrincipalSymbol d e x
      (mfderiv I 𝓘(ℝ) (f : X → ℝ) x).toLinearMap (polePotentialCovectorAt a x)).2 : PoleTwoForm) := by
  rw [symbolTwoForm, DifferentialForm.sub_apply]
  change (chiralDerivative d e (polePotentialMul f f.contMDiff a) x : PoleTwoForm) +
    (-1 : ℝ) • (f x • (chiralDerivative d e a x : PoleTwoForm)) = _
  let A : PoleTwoForm := chiralDerivative d e (polePotentialMul f f.contMDiff a) x
  let B : PoleTwoForm := f x • (chiralDerivative d e a x : PoleTwoForm)
  have hsub : A + (-1 : ℝ) • B = A - B :=
    (congrArg (A + ·) (neg_one_smul ℝ B)).trans (sub_eq_add_neg A B).symm
  change A + (-1 : ℝ) • B = _
  rw [hsub]
  dsimp only [A, B]
  rw [chiralDerivative_apply, chiralDerivative_apply]
  have h := congrArg Prod.snd (markedGaugePrincipalSymbol_leibniz d e f f.contMDiff a x)
  change (poleGaugeOperator I d e.logFactor e.smooth_logFactor
    (polePotentialMul f f.contMDiff a) x).2 =
    f x • (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2 + _ at h
  rw [h, add_sub_cancel_left]

private theorem symbolTwoForm_negative (f : C^∞⟮I, X; ℝ⟯)
    (a : DifferentialForm I X 1) (x : X) :
    (d.scale x.val).formStar (symbolTwoForm d e f a x) = -(symbolTwoForm d e f a x) := by
  rw [symbolTwoForm_apply, ← PoleFibreScale.conformal_formStar (d.scale x.val) (e.logFactor x)]
  exact (((d.scale x.val).conformal (e.logFactor x)).mem_negativeForms _).mp
    (markedGaugePrincipalSymbol d e x _ _).2.property

/-- A relatively compact chart ball admits global smooth negative test columns
that agree there with the physical symbol's two-form components. -/
theorem exists_markedPrimalSquareFrame (q : X) :
    ∃ r : ℝ, 0 < r ∧
      Metric.closedBall (toEuclidean (extChartAt I q q)) r ⊆ Analysis.Laplacian.MetricExtension.chartTargetEuclid (I := I) q ∧
      ∃ B : Idx → Idx → DifferentialForm I X 2,
        (∀ i k x, (d.scale x.val).formStar (B i k x) = -B i k x) ∧
        ∀ i k {w}, w ∈ Metric.ball (toEuclidean (extChartAt I q q)) r →
          let x := (extChartAt I q).symm (toEuclidean.symm w)
          B i k x = ((markedGaugePrincipalSymbol d e x (markedPrimalChartCovector (I := I) q x k)
              (markedPrimalChartLowered (g := g) e q x i)).2 : PoleTwoForm) := by
  let z := toEuclidean (extChartAt I q q)
  have hz : z ∈ Analysis.Laplacian.MetricExtension.chartTargetEuclid (I := I) q :=
    ⟨extChartAt I q q, (extChartAt I q).map_source (mem_extChartAt_source q), rfl⟩
  obtain ⟨R, hR, hsub⟩ := Metric.isOpen_iff.mp (Analysis.Laplacian.MetricExtension.chartTargetEuclid_isOpen (I := I) q) z hz
  let r := R / 2
  have hr : 0 < r := half_pos hR
  have hrc : Metric.closedBall z r ⊆ Analysis.Laplacian.MetricExtension.chartTargetEuclid (I := I) q :=
    (Metric.closedBall_subset_ball (half_lt_self hR)).trans hsub
  obtain ⟨χ, f, hχ, hloc⟩ := exists_chart_coordinate_tests (I := I) q hrc
  let a (i : Idx) := cutoffChartLowered (g := g) e q χ hχ f i
  refine ⟨r, hr, hrc, fun i k => symbolTwoForm d e (f k) (a i),
    fun i k x => symbolTwoForm_negative d e (f k) (a i) x, ?_⟩
  intro i k w hw
  let x := (extChartAt I q).symm (toEuclidean.symm w)
  have hwt := toEuclidean_symm_mem_target (hrc (Metric.ball_subset_closedBall hw))
  have hxs : x ∈ (extChartAt I q).source := (extChartAt I q).map_target hwt
  have hwx : toEuclidean (extChartAt I q x) = w := by
    change toEuclidean (extChartAt I q ((extChartAt I q).symm (toEuclidean.symm w))) = w
    rw [(extChartAt I q).right_inv hwt, ContinuousLinearEquiv.apply_symm_apply]
  obtain ⟨hone, hf⟩ := hloc x hxs (hwx.symm ▸ hw)
  change symbolTwoForm d e (f k) (a i) x = _
  rw [symbolTwoForm_apply, hf k, cutoffChartLowered_covector e q χ hχ f i hxs hone hf]

end SmoothPoincare.MasterTwo
