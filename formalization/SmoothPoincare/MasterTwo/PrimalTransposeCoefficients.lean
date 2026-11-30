import SmoothPoincare.MasterTwo.PrimalTransposeColumns
import SmoothPoincare.MasterTwo.PrimalChartPairing

/-! # Density-weighted Euclidean coefficients of the actual primal transpose
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Actual serving model and effort unavailable. Input checkout `2fe7e31`. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Tensor.Coordinates DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Integral.DivergenceTheorem
  DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

local notation "Y" => poleOpen p
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "Idx" => Fin (Module.finrank ℝ PoleModel)
local notation "One" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ
private abbrev Eucl := EuclideanSpace ℝ Idx
private local instance : NeZero (Module.finrank ℝ PoleModel) := ⟨by simp [PoleModel]⟩

/-- Read the raised physical covector in one coordinate, with the original chart
volume density. This map is linear in the one-form argument. -/
def markedTransposeChartRead (q : Y) (y : PoleModel) (j : Idx) : One →ₗ[ℝ] ℝ :=
  let x := (extChartAt I q).symm y
  let E := (trivializationAt PoleModel (TangentSpace I (M := Y)) q).continuousLinearMapAt ℝ x
  let R := (ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel)
    (F := ℝ) (0 : Fin 1)).symm.toLinearEquiv.toLinearMap
  chartDensityOnE hₑ q y • (chartModelBasis PoleModel).coord j ∘ₗ
    (E.toLinearMap ∘ₗ ((metricFlatMap hₑ x).symm.toLinearMap ∘ₗ
      (ContinuousLinearMap.coeLM ℝ ∘ₗ R)))

omit [I.Boundaryless] in
theorem markedTransposeChartRead_form (q : Y) (y : PoleModel) (j : Idx)
    (a : DifferentialForm I Y 1) :
    markedTransposeChartRead (g := g) e q y j (poleFormValue a ((extChartAt I q).symm y)) =
      chartDensityOnE hₑ q y * markedPrimalVectorComponent (polePotentialSharp I hₑ a) q y j := rfl

/-- Principal gradient coefficients of the exact compact transpose, expressed
in the pinned Euclidean readout. -/
def markedTransposeEuclideanPrincipalCoeff (q : Y) (k : ℝ) (b : DifferentialForm I Y 2)
    (j l : Idx) (y : Eucl) : ℝ :=
  let z := (toEuclidean (E := PoleModel)).symm y
  let x := (extChartAt I q).symm z
  markedTransposeChartRead (g := g) e q z j
    (markedTransposeChartCoefficient d e q x k (b x) l)

/-- The lower-order term differentiates the actual negative column. Its
coordinate is taken after the physical sharp and the physical density. -/
def markedTransposeEuclideanLowerCoeff (q : Y) (b : DifferentialForm I Y 2)
    (j : Idx) (y : Eucl) : ℝ :=
  let z := (toEuclidean (E := PoleModel)).symm y
  let x := (extChartAt I q).symm z
  markedTransposeChartRead (g := g) e q z j
    (Real.sqrt 2 • poleFormValue (markedNegativeCodifferential d e b) x)

set_option maxRecDepth 1200 in
theorem markedTransposeEuclideanLowerCoeff_contDiffOn (q : Y) (b : DifferentialForm I Y 2) (j : Idx) :
    ContDiffOn ℝ ∞ (markedTransposeEuclideanLowerCoeff d e q b j) (chartTargetEuclid (I := I) q) := by
  let a : DifferentialForm I Y 1 := Real.sqrt 2 • markedNegativeCodifferential d e b
  let F : Cₛ^∞⟮I; PoleModel, (TangentSpace I : Y → Type _)⟯ :=
    ⟨polePotentialSharp I hₑ a, contMDiff_polePotentialSharp I hₑ a⟩
  let T : PoleModel ≃L[ℝ] Eucl := toEuclidean
  have hmap : Set.MapsTo T.symm (chartTargetEuclid (I := I) q) (extChartAt I q).target := by
    rintro y ⟨z, hz, rfl⟩
    change T.symm (T z) ∈ (extChartAt I q).target
    rwa [T.symm_apply_apply]
  have hsm := (chartCoeffOnE_mul_chartDensityOnE_contDiffOn hₑ q F j).comp
    T.symm.contDiff.contDiffOn hmap
  apply hsm.congr
  intro y hy
  let z := T.symm y
  let x := (extChartAt I q).symm z
  have hx := extChartAt_symm_mem_trivializationAt_baseSet (I := I) q (hmap hy)
  change markedTransposeChartRead (g := g) e q z j (poleFormValue a x) =
    chartCoeffOnE (I := I) q F j z * chartDensityOnE hₑ q z
  rw [markedTransposeChartRead_form]
  let E := trivializationAt PoleModel (TangentSpace I (M := Y)) q
  change chartDensityOnE hₑ q z * (chartModelBasis PoleModel).equivFun
      (E.continuousLinearMapAt ℝ x (F x)) j =
    (chartModelBasis PoleModel).repr (E ⟨x, F x⟩).2 j * chartDensityOnE hₑ q z
  rw [E.continuousLinearMapAt_apply_of_mem ℝ hx]
  exact mul_comm _ _

set_option maxRecDepth 1200 in
/-- Coefficients of the in-chart compact transpose with Euclidean base measure. -/
theorem markedTransposeEuclidean_testColumn (φ : C^∞⟮I, Y; ℝ⟯)
    (k : ℝ) (b : DifferentialForm I Y 2) (v : poleGaugeTargetTests I d)
    (hcol : ∀ x : Y, (v.val.1 x, v.val.2 x) = (φ x * k, φ x • (b x : PoleTwoForm)))
    (q : Y) (ψ : Eucl → ℝ) (hφ : (φ : Y → ℝ) = chartTestPullback (I := I) q ψ)
    (hψ : Differentiable ℝ ψ) {y : Eucl} (hy : y ∈ chartTargetEuclid (I := I) q) (j : Idx) :
    let z := (toEuclidean (E := PoleModel)).symm y
    chartDensityOnE hₑ q z * markedPrimalChartTranspose d e q v z j =
      ψ y * markedTransposeEuclideanLowerCoeff d e q b j y +
        ∑ l : Idx, fderiv ℝ ψ y (EuclideanSpace.basisFun _ ℝ l) *
          markedTransposeEuclideanPrincipalCoeff d e q k b j l y := by
  let T : PoleModel ≃L[ℝ] Eucl := toEuclidean
  let z := T.symm y
  let c := extChartAt I q
  let x := c.symm z
  have hz : z ∈ c.target := by
    rcases hy with ⟨w, hw, rfl⟩
    change T.symm (T w) ∈ c.target
    rwa [T.symm_apply_apply]
  have hx : x ∈ c.source := c.map_target hz
  have he : T (c x) = y := (congrArg T (c.right_inv hz)).trans (T.apply_symm_apply _)
  have hh := markedFullTranspose_testColumn_chart_apply d e φ k b v hcol hx ψ hφ (hψ _)
  change poleFormValue (markedFullTranspose d e v).val x =
      ψ (T (c x)) • (Real.sqrt 2 • poleFormValue (markedNegativeCodifferential d e b) x) +
        ∑ l : Idx, (fderiv ℝ ψ (T (c x)) (EuclideanSpace.basisFun _ ℝ l)) •
          markedTransposeChartCoefficient d e q x k (b x) l at hh
  rw [he] at hh
  change chartDensityOnE hₑ q z * markedPrimalChartTranspose d e q v z j = _
  unfold markedPrimalChartTranspose
  rw [← markedTransposeChartRead_form, hh, map_add, map_smul, map_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro l _
  rw [map_smul, smul_eq_mul]
  rfl

end SmoothPoincare.MasterTwo
