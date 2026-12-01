import SmoothPoincare.MasterTwo.SignedConformalFrame
import SmoothPoincare.MasterTwo.SignedResidual

/-! # Physical volume and the oriented two-form metric on a conformal chart

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 0e13b02. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section
open Bundle Module DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Tensor.Coordinates DifferentialGeometry.Geometry.Operator
  Filter Set MeasureTheory
open scoped Manifold ContDiff Topology ENNReal
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false

variable {H X : Type*} [TopologicalSpace H] [TopologicalSpace X] [ChartedSpace H X]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ X]
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "b₄" => weightedCartesianTangentBasis
variable (c : PartialDiffeomorph I 𝓘₄ X PoleModel ∞)
  (h : SmoothRiemannianMetric I X) (ψ : PoleModel → ℝ)

/-- The metric equation on the inverse chart differential, in the four Cartesian vectors. -/
def SignedChartConformal : Prop :=
  ∀ z ∈ c.target, ∀ i j, h.inner (c.symm z)
    (mfderiv 𝓘₄ I c.symm z (b₄ j)) (mfderiv 𝓘₄ I c.symm z (b₄ i)) =
      signedConformalGram (ψ z) i j

/-- Test the prescribed signed unit volume on this inverse chart's ordered basis. -/
def SignedChartPositive (t : X → PoleFibreScale) : Prop :=
  ∀ z ∈ c.target, 0 < covariantExteriorBridge PoleModel (finrank ℝ PoleCovector)
    ((t (c.symm z)).volume.symm 1) (fun i => mfderiv 𝓘₄ I c.symm z (cartesianTopBasis i))

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩

private theorem chart_density (hg : SignedChartConformal c h ψ) {z : PoleModel} (hz : z ∈ c.target) :
    (Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume : ℝ) *
      paramDensity h c.symm z = Real.exp (4 * ψ z) := by
  let L := mfderiv 𝓘₄ I c.symm z
  let B := (h.inner (c.symm z)).toBilinForm.comp L.toLinearMap L.toLinearMap
  have h₁ : B.toMatrix (chartModelBasis PoleModel) = paramGramMatrix h c.symm z := by
    ext i j
    rw [LinearMap.BilinForm.toMatrix_apply]
    rfl
  have h₂ : B.toMatrix b₄ = Matrix.of (signedConformalGram (ψ z)) := by
    ext i j
    rw [LinearMap.BilinForm.toMatrix_apply]
    exact (h.symm ..).trans (hg z hz i j)
  have hh := modelHaarScalarFactor_mul_sqrt_det_toMatrix B (EuclideanSpace.basisFun (Fin 4) ℝ)
  rw [h₁, h₂, signedConformalGram_det, Real.sqrt_sq (Real.exp_pos _).le] at hh
  exact hh

/-- Transport of the original Riemannian volume on the actual inverse image of
a measurable shell. Includes the model-Haar normalization in orthonormal coordinates. -/
theorem signedChart_shellVolume [MeasurableSpace PoleModel] [BorelSpace PoleModel] [T2Space X] [SigmaCompactSpace X]
    (hg : SignedChartConformal c h ψ) {S : Set PoleModel} (hS : MeasurableSet S) (hs : S ⊆ c.target) :
    let μ := (riemannianVolumeMeasure I X h).restrict (c.symm '' S)
    AEMeasurable c μ ∧ Measure.map c μ = (volume.restrict S).withDensity
      (fun z => ENNReal.ofReal (Real.exp (4 * ψ z))) := by
  borelize PoleModel
  let m := (volume.restrict S).withDensity (fun z => ENNReal.ofReal (Real.exp (4 * ψ z)))
  let μ := riemannianVolumeMeasure I X h
  let T := c.symm '' S
  have hT : T ⊆ c.source := by rintro _ ⟨z,hz,rfl⟩; exact c.map_target (hs hz)
  have hc : AEMeasurable c (μ.restrict T) :=
    (c.contMDiffOn.continuousOn.aemeasurable c.open_source.measurableSet).mono_measure
      (Measure.restrict_mono_set μ hT)
  have hi : AEMeasurable c.symm m :=
    ((c.symm.contMDiffOn.continuousOn.mono hs).aemeasurable (μ := volume) hS).mono_ac
      (withDensity_absolutelyContinuous _ _)
  have harea := map_withDensity_paramDensity h c.open_target hS hs
    (c.symm.contMDiffOn.of_le (m := 1) (by simp)) (c.symm.injOn.mono hs)
  have hm : Measure.map c.symm m = μ.restrict T := by
    refine Eq.trans ?_ harea
    congr 1
    let k := Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume
    rw [(modelHaar (E := PoleModel)).isAddLeftInvariant_eq_smul volume, Measure.restrict_smul]
    change m = ((k : ℝ≥0∞) • volume.restrict S).withDensity _
    rw [withDensity_smul_measure, ← withDensity_smul' _ _ (by simp)]
    apply withDensity_congr_ae
    filter_upwards [ae_restrict_mem (μ := volume) hS] with z hz
    change ENNReal.ofReal _ = (k : ℝ≥0∞) * ENNReal.ofReal _
    rw [← chart_density c h ψ hg (hs hz), ENNReal.ofReal_mul k.coe_nonneg]
    simp [k]
  refine ⟨hc, ?_⟩
  change Measure.map c (μ.restrict T) = m
  rw [← hm] at hc ⊢
  rw [AEMeasurable.map_map_of_aemeasurable hc hi]
  have hmem : ∀ᵐ z ∂m, z ∈ S := (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem hS)
  exact (Measure.map_congr (hmem.mono fun z hz => c.right_inv (hs hz))).trans Measure.map_id

/-- The coordinate vector before taking its Euclidean norm or a signed projection. -/
def signedChartFormCoordinates (β : DifferentialForm I X 2) (z : PoleModel) : EuclideanSpace ℝ (Fin 6) :=
  WithLp.toLp 2 (flatCoordinateFormEquiv ((β (c.symm z)).compContinuousLinearMap (mfderiv 𝓘₄ I c.symm z)))

variable (t : X → PoleFibreScale)
variable (ht : ∀ q a b, (t q).dualMetric a b = a ((metricFlatMap h q).symm b))

include ht in
/-- Covariant squared length for every smooth two-form, in the same physical metric. -/
theorem signedChart_formEnergy (hg : SignedChartConformal c h ψ)
    (β : DifferentialForm I X 2) {z : PoleModel} (hz : z ∈ c.target) :
    (t (c.symm z)).formMetric (β (c.symm z)) (β (c.symm z)) =
      Real.exp (-(4 * ψ z)) * ‖signedChartFormCoordinates c β z‖ ^ 2 := by
  let F := (c.symm.isLocalDiffeomorphAt 𝓘₄ I ∞ hz).mfderivToContinuousLinearEquiv (by simp)
  let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  let u := A (β (c.symm z))
  have hm := signedConformal_formMetric (t (c.symm z)) F _ (ht (c.symm z)) (ψ z)
    (fun i j => (hg z hz i j).symm) u u
  change (t _).formMetric (A.symm (A _)) (A.symm (A _)) = _ at hm
  rw [A.symm_apply_apply] at hm
  rw [EuclideanSpace.real_norm_sq_eq]
  simp only [sq]
  exact hm

include ht in
/-- The physical positive form pulls back to a positive Cartesian two-form. -/
theorem signedChart_formSelfDual (hg : SignedChartConformal c h ψ) (ho : SignedChartPositive c t)
    (β : DifferentialForm I X 2) (hb : ∀ x, (t x).formStar (β x) = β x)
    {z : PoleModel} (hz : z ∈ c.target) :
    flatCoordinateStar (signedChartFormCoordinates c β z).ofLp = (signedChartFormCoordinates c β z).ofLp := by
  let F := (c.symm.isLocalDiffeomorphAt 𝓘₄ I ∞ hz).mfderivToContinuousLinearEquiv (by simp)
  let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  apply signedConformal_selfDual_coordinates (t (c.symm z)) F _ (ht _) (ψ z)
    (fun i j => (hg z hz i j).symm) (A (β (c.symm z))) (ho z hz)
  change (t _).formStar (A.symm (A _)) = A.symm (A _)
  rw [A.symm_apply_apply]
  exact hb _

end SmoothPoincare.MasterTwo
