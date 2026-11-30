import SmoothPoincare.MasterTwo.WeightedFullGreen
import SmoothPoincare.MasterTwo.WeightedMidpointGeometry
import SmoothPoincare.MasterTwo.WeightedPhysicalEllipticity
import SmoothPoincare.MasterTwo.WeightedMarkedAtlas
import SmoothPoincare.MasterTwo.WeightedCylinderEnergy
import SmoothPoincare.MasterTwo.WeightedFrameEnergy
import SmoothPoincare.MasterTwo.WeightedParametricJet
import DifferentialGeometry.Geometry.Operator.Scalar.Calculus
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-! # Localized primal Stokes on the marked puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602547e459b0f671792466ac364995da1868. The configured bounded helper
is GPT-6.2 Sol/ultra. Actual serving metadata are unavailable. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Integral.DivergenceTheorem
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  MeasureTheory Filter Module Set
open scoped Manifold ContDiff Topology Bundle RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "gₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
private abbrev physicalScale (x : poleOpen p) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)
local notation "tₑ" => physicalScale d e

private theorem wedge_zero_degree_apply {k : ℕ} (c : ℝ)
    (b : PoleModel [⋀^Fin k]→L[ℝ] ℝ) :
    ContinuousAlternatingMap.wedgeProduct
      (ContinuousAlternatingMap.constOfIsEmpty ℝ PoleModel (Fin 0) c) b
      (ContinuousLinearMap.mul ℝ ℝ) =
      ContinuousAlternatingMap.domDomCongr (finCongr (Nat.zero_add k).symm) (c • b) := by
  let η := exteriorPower.ιMulti ℝ 0 (0 : Fin 0 → PoleCovector)
  let ζ := (covariantExteriorBridge PoleModel k).symm b
  have hη : covariantExteriorBridge PoleModel 0 η =
      ContinuousAlternatingMap.constOfIsEmpty ℝ PoleModel (Fin 0) 1 := by
    ext v
    rw [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_zero]
    rfl
  have hζ : covariantExteriorBridge PoleModel k ζ = b :=
    (covariantExteriorBridge PoleModel k).apply_symm_apply b
  have hw : ContinuousAlternatingMap.wedgeProduct
      (ContinuousAlternatingMap.constOfIsEmpty ℝ PoleModel (Fin 0) 1) b
      (ContinuousLinearMap.mul ℝ ℝ) =
      ContinuousAlternatingMap.domDomCongr (finCongr (Nat.zero_add k).symm) b := by
    rw [← hη, ← hζ, ← covariantExteriorBridge_wedge]
    have hcoe : ((exteriorPower.wedge ℝ PoleCovector 0 k η ζ : ⋀[ℝ]^(0 + k) PoleCovector) :
        ExteriorAlgebra ℝ PoleCovector) = (ζ : ExteriorAlgebra ℝ PoleCovector) := by
      simp [SetLike.coe_gMul, η, exteriorPower.ιMulti_apply_coe, ExteriorAlgebra.ιMulti_apply]
    have hcast (n : ℕ) (hn : k = n) :
        (covariantExteriorBridge PoleModel n) (hn ▸ ζ) =
          ContinuousAlternatingMap.domDomCongr (finCongr hn)
            (covariantExteriorBridge PoleModel k ζ) := by
      subst n
      ext v
      rfl
    rw [← hcast _ (Nat.zero_add k).symm]
    congr 1
    apply Subtype.ext
    rw [hcoe]
    have coe_cast (n : ℕ) (hn : k = n) :
        ((hn ▸ ζ : ⋀[ℝ]^n PoleCovector) : ExteriorAlgebra ℝ PoleCovector) =
          (ζ : ExteriorAlgebra ℝ PoleCovector) := by
      subst n
      rfl
    exact (coe_cast _ _).symm
  rw [show ContinuousAlternatingMap.constOfIsEmpty ℝ PoleModel (Fin 0) c =
      c • ContinuousAlternatingMap.constOfIsEmpty ℝ PoleModel (Fin 0) 1 from by
    ext v
    change c = c * 1
    exact (mul_one c).symm]
  rw [ContinuousAlternatingMap.smul_wedge, hw]
  ext v
  rfl

omit [I.Boundaryless] in
private theorem wedge_zero_degree_at {k : ℕ} (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (b : DifferentialForm I (poleOpen p) k) (x : poleOpen p) :
    DifferentialForm.wedge (DifferentialForm.ofFunctionMap χ) b x =
      ContinuousAlternatingMap.domDomCongr (finCongr (Nat.zero_add k).symm) (χ x • b x) :=
  wedge_zero_degree_apply (χ x) (b x)

private def cutoffDifferential (χ : C^∞⟮I, poleOpen p; ℝ⟯) :
    DifferentialForm I (poleOpen p) 1 :=
  (DifferentialForm.ofFunctionMap χ).exteriorDerivative

private def cutoffThreeForm (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : DifferentialForm I (poleOpen p) 1) : DifferentialForm I (poleOpen p) 3 :=
  DifferentialForm.wedge (DifferentialForm.ofFunctionMap χ)
    (DifferentialForm.wedge a a.exteriorDerivative)

private theorem cutoffThreeForm_apply (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    cutoffThreeForm χ a x = χ x • DifferentialForm.wedge a a.exteriorDerivative x := by
  rw [cutoffThreeForm, wedge_zero_degree_at]
  rfl

/-- The signed error coefficient of `dχ ∧ a ∧ da`, with the physical orientation. -/
def midpointPrimalCutoffError (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  markedTopCoefficient d e
    (DifferentialForm.wedge (DifferentialForm.wedge (cutoffDifferential χ) a) a.exteriorDerivative) x

omit [I.Boundaryless] in
private theorem markedTopCoefficient_eq_apply (τ : DifferentialForm I (poleOpen p) 4)
    (x : poleOpen p) :
    markedTopCoefficient d e τ x = (tₑ x).volume
      ((covariantExteriorBridge PoleModel (finrank ℝ PoleCovector)).symm
        (ContinuousAlternatingMap.domDomCongr
          (finCongr (show 4 = finrank ℝ PoleCovector by simp [PoleCovector, PoleModel])) (τ x))) := rfl

omit [I.Boundaryless] in
private theorem markedTopCoefficient_wedge (α β : DifferentialForm I (poleOpen p) 2)
    (x : poleOpen p) :
    markedTopCoefficient d e (DifferentialForm.wedge α β) x =
      (tₑ x).formWedge (α x) (β x) := by
  rw [markedTopCoefficient_eq_apply]
  change (tₑ x).volume ((covariantExteriorBridge PoleModel _).symm
    (ContinuousAlternatingMap.domDomCongr (finCongr _)
      (ContinuousAlternatingMap.wedgeProduct (α x) (β x) (ContinuousLinearMap.mul ℝ ℝ)))) = _
  rw [(tₑ x).wedgeProduct_eq_smul_volume (α x) (β x)]
  simp

private theorem cutoffThreeForm_derivative (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    (cutoffThreeForm χ a).exteriorDerivative x =
      DifferentialForm.wedge (DifferentialForm.wedge (cutoffDifferential χ) a) a.exteriorDerivative x +
        χ x • DifferentialForm.wedge a.exteriorDerivative a.exteriorDerivative x := by
  let η := DifferentialForm.wedge a a.exteriorDerivative
  let f := DifferentialForm.ofFunctionMap χ
  have hη := midpoint_compact_exact_wedge_is_derivative a.exteriorDerivative a rfl
  have h := DifferentialForm.exteriorDerivative_wedge f η
  have hre : Fin.finAddFlipAssoc (m := 0) (p := 1) (n := 3) = Equiv.refl (Fin 4) := by ext i; rfl
  rw [hre, DifferentialForm.reindex_refl, pow_zero, one_smul] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 4)) _ = _ at h
  rw [DifferentialForm.reindex_refl] at h
  have hassoc := DifferentialForm.wedge_assoc (cutoffDifferential χ) a a.exteriorDerivative
  change DifferentialForm.reindex (Equiv.refl (Fin 4)) _ = _ at hassoc
  rw [DifferentialForm.reindex_refl] at hassoc
  change (DifferentialForm.wedge f η).exteriorDerivative x = _
  rw [h]
  change DifferentialForm.wedge (cutoffDifferential χ) η x +
    DifferentialForm.wedge f η.exteriorDerivative x = _
  rw [hassoc, show η.exteriorDerivative = _ from hη]
  rw [show DifferentialForm.wedge f
      (DifferentialForm.wedge a.exteriorDerivative a.exteriorDerivative) x =
      χ x • DifferentialForm.wedge a.exteriorDerivative a.exteriorDerivative x from by
    rw [show f = DifferentialForm.ofFunctionMap χ from rfl, wedge_zero_degree_at]
    rfl]

/-- The signed top coefficient of `da ∧ da` in the physical orientation. -/
def midpointPrimalSignedBulk (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  (tₑ x).formWedge (a.exteriorDerivative x) (a.exteriorDerivative x)

private theorem cutoffThreeForm_signed_derivative (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : DifferentialForm I (poleOpen p) 1)
    (x : poleOpen p) :
    markedTopCoefficient d e (cutoffThreeForm χ a).exteriorDerivative x =
      midpointPrimalCutoffError d e χ a x + χ x * midpointPrimalSignedBulk d e a x := by
  simp only [midpointPrimalCutoffError, midpointPrimalSignedBulk, ← markedTopCoefficient_wedge d e]
  simp only [markedTopCoefficient_eq_apply, cutoffThreeForm_derivative,
    ContinuousAlternatingMap.domDomCongr_add]
  have hs (c : ℝ) (u : PoleModel [⋀^Fin 4]→L[ℝ] ℝ) :
      ContinuousAlternatingMap.domDomCongr
        (finCongr (show 4 = finrank ℝ PoleCovector by simp [PoleCovector, PoleModel])) (c • u) =
      c • ContinuousAlternatingMap.domDomCongr
        (finCongr (show 4 = finrank ℝ PoleCovector by simp [PoleCovector, PoleModel])) u := by
    ext v
    rfl
  rw [hs]
  simp

/-- The physical squared length of the exterior derivative. -/
def midpointPrimalBulk (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  (tₑ x).formMetric (a.exteriorDerivative x) (a.exteriorDerivative x)

omit [I.Boundaryless] in
private theorem continuous_physical_wedge (a b : DifferentialForm I (poleOpen p) 2) :
    Continuous (fun x => (tₑ x).formWedge (a x) (b x)) := by
  apply ContMDiff.continuous (I := I) (I' := 𝓘(ℝ)) (n := ∞)
  intro x₀
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := poleOpen p)) x₀
  have hx₀ : x₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have ha := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (a.contMDiff_toFun x₀)
  have hb := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (b.contMDiff_toFun x₀)
  apply ((((poleGaugeConformalScale_smooth I d e).wedge x₀).clm_apply ha).clm_apply hb).congr_of_eventuallyEq
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  symm
  have he (q : PoleFormBundle I x) : E.symmL ℝ x (E ⟨x, q⟩).2 = q := by
    rw [E.symmL_apply hx]
    exact E.symm_apply_apply_mk hx q
  change localFormWedge I tₑ x₀ x (E ⟨x, a x⟩).2 (E ⟨x, b x⟩).2 = _
  rw [localFormWedge, pullPairing_apply]
  change (tₑ x).formWedge (E.symmL ℝ x (E ⟨x, a x⟩).2)
    (E.symmL ℝ x (E ⟨x, b x⟩).2) = _
  rw [he, he]

private theorem cutoffDifferential_eq_zero_of_eventuallyEq
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) {x : poleOpen p}
    {c : ℝ} (he : (⇑χ) =ᶠ[𝓝 x] (fun _ => c)) : cutoffDifferential χ x = 0 := by
  ext v
  have hv : v = fun _ => v 0 := by
    funext i
    fin_cases i
    rfl
  rw [hv]
  change ((DifferentialForm.ofFunction χ χ.contMDiff).exteriorDerivative x).toFun (fun _ => v 0) = 0
  rw [DifferentialForm.exteriorDerivative_ofFunction_apply χ χ.contMDiff x (v 0),
    mvfderiv_real_eq_mfderiv, he.mfderiv_eq, mfderiv_const]
  simp

/-- The signed cutoff error is continuous on the original puncture. -/
theorem midpointPrimalCutoffError_continuous
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (a : DifferentialForm I (poleOpen p) 1) :
    Continuous (midpointPrimalCutoffError d e χ a) := by
  change Continuous (fun x => markedTopCoefficient d e
    (DifferentialForm.wedge (DifferentialForm.wedge (cutoffDifferential χ) a) a.exteriorDerivative) x)
  simp_rw [markedTopCoefficient_wedge]
  exact continuous_physical_wedge d e _ _

/-- The signed top coefficient is continuous for any smooth correction. -/
theorem midpointPrimalSignedBulk_continuous (a : DifferentialForm I (poleOpen p) 1) :
    Continuous (midpointPrimalSignedBulk d e a) :=
  continuous_physical_wedge d e a.exteriorDerivative a.exteriorDerivative

private theorem midpointPrimalSignedBulk_eq_bulk
    (a : DifferentialForm I (poleOpen p) 1)
    (hdual : ∀ x, (tₑ x).formStar (a.exteriorDerivative x) = a.exteriorDerivative x) :
    midpointPrimalSignedBulk d e a = midpointPrimalBulk d e a := by
  ext x
  unfold midpointPrimalSignedBulk midpointPrimalBulk
  rw [← DFunLike.congr_fun ((tₑ x).formMetric_formStar (a.exteriorDerivative x))
    (a.exteriorDerivative x), hdual x]

omit [I.Boundaryless] in
/-- The physical metric pairing of two smooth two-forms is continuous. -/
theorem continuous_physical_formMetric (a b : DifferentialForm I (poleOpen p) 2) :
    Continuous (fun x => (tₑ x).formMetric (a x) (b x)) := by
  let α := (poleGaugeConformalScale_smooth I d e).star I a
  convert continuous_physical_wedge d e α b using 1
  funext x
  rw [show α x = (tₑ x).formStar (a x) from rfl,
    ← DFunLike.congr_fun ((tₑ x).formMetric_formStar ((tₑ x).formStar (a x))) (b x),
    (tₑ x).formStar_formStar]

variable [SigmaCompactSpace (poleOpen p)]

/-- Compact Stokes on the original puncture for the actual smooth three-form `χ (a ∧ da)`
with the signed bulk coefficient of `da ∧ da`. -/
theorem midpoint_primal_cutoff_stokes_signed
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (hχ : HasCompactSupport (⇑χ))
    (a : DifferentialForm I (poleOpen p) 1) :
    (∫ x, χ x * midpointPrimalSignedBulk d e a x ∂μ) =
      -(∫ x, midpointPrimalCutoffError d e χ a x ∂μ) := by
  let E := midpointPrimalCutoffError d e χ a
  let B := fun x => χ x * midpointPrimalSignedBulk d e a x
  have hτ : HasCompactSupport
      (fun x : poleOpen p => (show PoleModel [⋀^Fin 3]→L[ℝ] ℝ from cutoffThreeForm χ a x)) := by
    apply HasCompactSupport.of_support_subset_isCompact hχ
    intro x hx
    apply subset_tsupport (⇑χ)
    contrapose! hx
    exact Function.notMem_support.mpr (by rw [cutoffThreeForm_apply, Function.notMem_support.mp hx, zero_smul])
  have hs := markedCompactStokes d e (cutoffThreeForm χ a) hτ
  rw [integral_congr_ae (Eventually.of_forall (cutoffThreeForm_signed_derivative d e χ a))] at hs
  change (∫ x, E x + B x ∂μ) = 0 at hs
  have hE : Integrable E μ := by
    apply Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
      (midpointPrimalCutoffError_continuous d e χ a)
    apply HasCompactSupport.of_support_subset_isCompact hχ
    intro x hx
    contrapose! hx
    exact Function.notMem_support.mpr (by
      rw [midpointPrimalCutoffError, markedTopCoefficient_wedge]
      let u : PoleModel [⋀^Fin 1]→L[ℝ] ℝ := cutoffDifferential χ x
      let v : PoleModel [⋀^Fin 1]→L[ℝ] ℝ := a x
      change (tₑ x).formWedge
        (ContinuousAlternatingMap.wedgeProduct u v (ContinuousLinearMap.mul ℝ ℝ))
        (a.exteriorDerivative x) = 0
      rw [show u = 0 from cutoffDifferential_eq_zero_of_eventuallyEq χ
        (notMem_tsupport_iff_eventuallyEq.mp hx),
        ← ContinuousAlternatingMap.wedge_productL_apply, map_zero, zero_apply, map_zero, zero_apply])
  have hB : Integrable B μ := by
    apply Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
      (χ.contMDiff.continuous.mul (midpointPrimalSignedBulk_continuous d e a))
    exact hχ.mul_right
  rw [integral_add hE hB] at hs
  linarith

/-- For self-dual `da` the signed Stokes bulk is its physical squared length. -/
theorem midpoint_primal_cutoff_stokes
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (hχ : HasCompactSupport (⇑χ))
    (a : DifferentialForm I (poleOpen p) 1)
    (hdual : ∀ x, (tₑ x).formStar (a.exteriorDerivative x) = a.exteriorDerivative x) :
    (∫ x, χ x * midpointPrimalBulk d e a x ∂μ) =
      -(∫ x, midpointPrimalCutoffError d e χ a x ∂μ) := by
  rw [← midpointPrimalSignedBulk_eq_bulk d e a hdual]
  exact midpoint_primal_cutoff_stokes_signed d e χ hχ a

private abbrev asCovector (a : PoleModel [⋀^Fin 1]→L[ℝ] ℝ) : PoleCovector :=
  ((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel)
    (F := ℝ) (0 : Fin 1)).symm a).toLinearMap

private theorem principalWedge_normalization (ξ a : PoleCovector) :
    physicalPrincipalWedge ξ a =
      covariantExteriorBridge PoleModel 2 (exteriorPower.ιMulti ℝ 2 ![ξ, a]) := by
  ext v
  rw [physicalPrincipalWedge_apply, covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

private theorem oneFormWedge (α β : PoleModel [⋀^Fin 1]→L[ℝ] ℝ) :
    ContinuousAlternatingMap.wedgeProduct α β (ContinuousLinearMap.mul ℝ ℝ) =
      physicalPrincipalWedge (asCovector α) (asCovector β) := by
  have h (u : PoleModel [⋀^Fin 1]→L[ℝ] ℝ) :
      covariantExteriorBridge PoleModel 1 (exteriorPower.ιMulti ℝ 1 ![asCovector u]) = u := by
    ext v
    rw [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_one]
    change ((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel)
      (F := ℝ) (0 : Fin 1)).symm u) (v 0) = u v
    exact DFunLike.congr_fun ((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel)
      (F := ℝ) (0 : Fin 1)).apply_symm_apply u) v
  rw [← h α, ← h β, ← covariantExteriorBridge_wedge]
  -- The bridge sends increasing decomposable covectors to their determinant.
  rw [show asCovector (covariantExteriorBridge PoleModel 1
      (exteriorPower.ιMulti ℝ 1 ![asCovector α])) = asCovector α from congrArg asCovector (h α),
    show asCovector (covariantExteriorBridge PoleModel 1
      (exteriorPower.ιMulti ℝ 1 ![asCovector β])) = asCovector β from congrArg asCovector (h β),
    principalWedge_normalization]
  congr 1
  apply Subtype.ext
  simp only [exteriorPower.wedge, DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul,
    exteriorPower.ιMulti_apply_coe, ExteriorAlgebra.ιMulti_apply, List.ofFn_succ, List.ofFn_zero,
    List.prod_cons, List.prod_nil, mul_one, Matrix.cons_val_zero]
  rfl

private theorem principalWedge_sq_le (t : PoleFibreScale) (ξ a : PoleCovector) :
    t.formMetric (physicalPrincipalWedge ξ a) (physicalPrincipalWedge ξ a) ≤
      t.dualMetric ξ ξ * t.dualMetric a a := by
  rw [principalWedge_normalization, t.formMetric_apply]
  simp only [LinearEquiv.symm_apply_apply]
  rw [LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply, exteriorPower.map_apply_ιMulti,
    exteriorPower.pairingDual_ιMulti_ιMulti, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Function.comp_apply]
  have hs : t.dualMetric ξ a = t.dualMetric a ξ := t.symmetric ξ a
  rw [hs, ← pow_two]
  exact sub_le_self _ (sq_nonneg _)

@[instance_reducible] private def formMetricCore (t : PoleFibreScale) : InnerProductSpace.Core ℝ PoleTwoForm where
  inner := fun a b => t.formMetric a b
  conj_inner_symm a b := by simpa only [starRingEnd_apply, star_trivial] using t.formMetric_symm b a
  re_inner_nonneg := t.formMetric_nonneg
  add_left := by intro a b c; simp only [map_add, add_apply]
  smul_left := by intro a b c; simp only [map_smul, smul_apply, smul_eq_mul, starRingEnd_apply, star_trivial]
  definite a ha := by
    by_contra hne
    exact (t.formMetric_pos a hne).ne' ha

private theorem formMetric_abs_le (t : PoleFibreScale) (a b : PoleTwoForm) :
    |t.formMetric a b| ≤
      Real.sqrt (t.formMetric a a) * Real.sqrt (t.formMetric b b) :=
  @InnerProductSpace.Core.norm_inner_le_norm ℝ PoleTwoForm _ _ _ (formMetricCore t).toCore a b

/-- Hodge star is an isometry for the physical metric, so the wedge pairing
satisfies Cauchy–Schwarz in that metric. -/
theorem PoleFibreScale.formWedge_abs_le (t : PoleFibreScale) (a b : PoleTwoForm) :
    |t.formWedge a b| ≤
      Real.sqrt (t.formMetric a a) * Real.sqrt (t.formMetric b b) := by
  rw [← DFunLike.congr_fun (t.formMetric_formStar a) b]
  simpa only [t.formStar_symmetric a (t.formStar a), t.formStar_formStar] using
    formMetric_abs_le t (t.formStar a) b

/-- The physical one-form length of the differential of the actual cutoff. -/
def midpointPrimalCutoffDerivativeLength (G : SmoothRiemannianMetric I M)
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (x : poleOpen p) : ℝ :=
  let h := poleEndMetric I G p e.logFactor e.smooth_logFactor
  let v := polePotentialSharp I h (cutoffDifferential χ) x
  Real.sqrt (h.inner x v v)

omit [SigmaCompactSpace (poleOpen p)] in
/-- The physical exterior product estimate has constant one, measured with
the dual metric on the one-form factors and the degree-two metric on `da`. -/
theorem midpoint_primal_cutoff_error_abs_le_signed
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    |midpointPrimalCutoffError d e χ a x| ≤
      midpointPrimalCutoffDerivativeLength e g χ x *
      Real.sqrt ((gₑ).inner x (polePotentialSharp I gₑ a x) (polePotentialSharp I gₑ a x)) *
      Real.sqrt (midpointPrimalBulk d e a x) := by
  let t := tₑ x
  let ξ := asCovector (cutoffDifferential χ x)
  let u := asCovector (a x)
  let b := physicalPrincipalWedge ξ u
  let β := a.exteriorDerivative x
  have herror : midpointPrimalCutoffError d e χ a x = t.formWedge b β := by
    unfold midpointPrimalCutoffError
    rw [markedTopCoefficient_wedge]
    change t.formWedge
      (ContinuousAlternatingMap.wedgeProduct (cutoffDifferential χ x) (a x) (ContinuousLinearMap.mul ℝ ℝ))
      β = _
    rw [oneFormWedge]
  have hx := poleGaugeConformalScale_cometric I d e x ξ ξ
  have hu := poleGaugeConformalScale_cometric I d e x u u
  rw [herror]
  calc
    _ ≤ Real.sqrt (t.formMetric b b) * Real.sqrt (t.formMetric β β) :=
      t.formWedge_abs_le b β
    _ ≤ Real.sqrt (t.dualMetric ξ ξ * t.dualMetric u u) * Real.sqrt (t.formMetric β β) :=
      mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt (principalWedge_sq_le t ξ u)) (Real.sqrt_nonneg _)
    _ = _ := by
      rw [Real.sqrt_mul (by rw [hx]; exact metric_inner_self_nonneg gₑ x _), hx, hu]
      rfl

omit [SigmaCompactSpace (poleOpen p)] in
set_option linter.unusedVariables false in
/-- The physical exterior product bound, in the form used by the primal null argument. -/
theorem midpoint_primal_cutoff_error_abs_le
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p)
    (hdual : (tₑ x).formStar (a.exteriorDerivative x) = a.exteriorDerivative x) :
    |midpointPrimalCutoffError d e χ a x| ≤
      midpointPrimalCutoffDerivativeLength e g χ x *
      Real.sqrt ((gₑ).inner x (polePotentialSharp I gₑ a x) (polePotentialSharp I gₑ a x)) *
      Real.sqrt (midpointPrimalBulk d e a x) :=
  midpoint_primal_cutoff_error_abs_le_signed d e χ a x

private abbrev oneFormLength (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  let v := polePotentialSharp I gₑ a x
  Real.sqrt ((gₑ).inner x v v)

private abbrev covariantEnergy (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  ∑ j,
    let w := leviCivitaConnectionOfMetric (I := I) gₑ (polePotentialSharp I gₑ a) x
      (normalBasis gₑ x j)
    (gₑ).inner x w w

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem covariantEnergy_nonneg (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    0 ≤ covariantEnergy (g := g) e a x :=
  Finset.sum_nonneg fun _ _ => metric_inner_self_nonneg _ _ _

omit [SigmaCompactSpace (poleOpen p)] in
attribute [-instance] DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedAddCommGroup
  DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedSpace in
private theorem midpointPrimalBulk_le_covariantEnergy
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    midpointPrimalBulk d e a x ≤ 2 * covariantEnergy (g := g) e a x := by
  let V : poleOpen p → Type := TangentSpace I
  let : RiemannianBundle V := ⟨(gₑ).toRiemannianMetric⟩
  let b := normalBasis gₑ x
  have hb : Orthonormal ℝ b := orthonormal_iff_ite.mpr fun i j => normalBasis_inner gₑ x i j
  let B := OrthonormalBasis.mk hb (by simp [b])
  let w := fun j => leviCivitaConnectionOfMetric (I := I) gₑ (polePotentialSharp I gₑ a) x (b j)
  let c := fun i j => (gₑ).inner x (w i) (b j)
  have hsum (i) : (∑ j, c i j ^ 2) = (gₑ).inner x (w i) (w i) := by
    have he := B.sum_sq_inner_left (w i)
    rw [← real_inner_self_eq_norm_sq (w i)] at he
    simp only [B, OrthonormalBasis.coe_mk] at he
    change (∑ j, c i j ^ 2) = (gₑ).inner x (w i) (w i) at he
    exact he
  let k := finrank ℝ PoleModel
  have hd (j : Fin 2 → Fin k) :
      a.exteriorDerivative x (fun i => b (j i)) = c (j 0) (j 1) - c (j 1) (j 0) := by
    have he : (fun i => b (j i)) = ![b (j 0), b (j 1)] := by
      funext i
      fin_cases i <;> rfl
    rw [he]
    exact poleExteriorDerivative_eq_covariantAlternation I gₑ a x _ _
  have he := poleGaugeFormMetric_eq_half_frameSum I d e x (a.exteriorDerivative x)
  change 2 * midpointPrimalBulk d e a x = ∑ j : Fin 2 → Fin k, (a.exteriorDerivative x) (fun i => b (j i)) ^ 2 at he
  have hpair : (∑ j : Fin 2 → Fin k, (c (j 0) (j 1) - c (j 1) (j 0)) ^ 2) =
      ∑ i : Fin k, ∑ j : Fin k, (c i j - c j i) ^ 2 := by
    calc
      _ = ∑ q : Fin k × Fin k, (c q.1 q.2 - c q.2 q.1) ^ 2 :=
        Equiv.sum_comp (finTwoArrowEquiv (Fin k)) (fun q => (c q.1 q.2 - c q.2 q.1) ^ 2)
      _ = _ := Fintype.sum_prod_type _
  rw [Finset.sum_congr rfl (fun j _ => congrArg (· ^ 2) (hd j)), hpair] at he
  have hi : (∑ i, ∑ j, (c i j - c j i) ^ 2) ≤ 4 * ∑ i, (gₑ).inner x (w i) (w i) := by
    calc
      _ ≤ ∑ i, ∑ j, 2 * (c i j ^ 2 + c j i ^ 2) := by
        exact Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => by
          nlinarith [sq_nonneg (c i j + c j i)]
      _ = _ := by
        simp only [← Finset.mul_sum, Finset.sum_add_distrib]
        rw [show (∑ i, ∑ j, c j i ^ 2) = ∑ i, ∑ j, c i j ^ 2 from Finset.sum_comm]
        simp only [hsum]
        ring
  change midpointPrimalBulk d e a x ≤ 2 * ∑ j, (gₑ).inner x (w j) (w j)
  linarith only [he, hi]

omit [I.Boundaryless] in
private theorem weightedEndL2_midpoint_integrable (q : poleOpen p → ℝ) (hq : ∀ x, 0 ≤ q x)
    {δ k : ℝ} (hk : -4 - 2 * δ = k)
    (hqL : WeightedEndL2 μ e.radius 0 δ (fun x => Real.sqrt (q x))) :
    Integrable (fun x => e.radius x ^ k * q x) μ := by
  have hρ : Measurable (cylindricalEndDensity e.radius) :=
    (e.smooth.continuous.measurable.pow measurable_const).ennreal_ofReal
  have hu : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  unfold WeightedEndL2 at hqL
  rw [memLp_two_iff_integrable_sq_norm hqL.aestronglyMeasurable, cylindricalEndMeasure,
    physicalEndMeasure, hu, Measure.restrict_univ,
    integrable_withDensity_iff_integrable_smul' hρ
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)] at hqL
  refine hqL.congr (Eventually.of_forall fun x => ?_)
  have hr := e.positive x
  change (ENNReal.ofReal (e.radius x ^ (-4 : ℝ))).toReal *
    ‖e.radius x ^ (-δ) * Real.sqrt (q x)‖ ^ 2 = e.radius x ^ k * q x
  rw [ENNReal.toReal_ofReal (Real.rpow_nonneg hr.le _),
    Real.norm_of_nonneg (mul_nonneg (Real.rpow_nonneg hr.le _) (Real.sqrt_nonneg _)),
    mul_pow, Real.sq_sqrt (hq x), ← mul_assoc, pow_two, ← Real.rpow_add hr, ← Real.rpow_add hr,
    show -4 + (-δ + -δ) = k by linarith]

omit [I.Boundaryless] in
private theorem midpointPrimal_energy_integrable (a : DifferentialForm I (poleOpen p) 1)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a) :
    Integrable (fun x => (oneFormLength (g := g) e a x)^2 / e.radius x + e.radius x * covariantEnergy (g := g) e a x) μ := by
  have hA := weightedEndL2_midpoint_integrable (g := g) e
    (fun x => (gₑ).inner x (polePotentialSharp I gₑ a x) (polePotentialSharp I gₑ a x))
    (fun x => metric_inner_self_nonneg _ _ _) (show -4 - 2 * (-(3/2 : ℝ)) = -1 by norm_num) hfinite.1
  have hJ := weightedEndL2_midpoint_integrable (g := g) e (covariantEnergy (g := g) e a)
    (covariantEnergy_nonneg (g := g) e a) (show -4 - 2 * (-(3/2 : ℝ) - 1) = 1 by norm_num) hfinite.2
  refine (hA.add hJ).congr (Eventually.of_forall fun x => ?_)
  dsimp only [Pi.add_apply, oneFormLength]
  rw [Real.rpow_neg_one, Real.rpow_one, Real.sq_sqrt (metric_inner_self_nonneg _ _ _), div_eq_mul_inv]
  ring

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem midpointPrimal_energy_eq (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    (oneFormLength (g := g) e a x)^2 / e.radius x + e.radius x * covariantEnergy (g := g) e a x =
      poleGaugeSobolevIntegrand I e g (-(3/2)) a a x := by
  have hr := e.positive x
  have h₀ : e.radius x ^ (-4 : ℝ) * (e.radius x ^ (- -(3/2 : ℝ))) ^ 2 = (e.radius x)⁻¹ := by
    rw [pow_two, ← Real.rpow_add hr, ← Real.rpow_add hr,
      show -4 + (- -(3/2 : ℝ) + - -(3/2 : ℝ)) = -1 by norm_num, Real.rpow_neg_one]
  have h₁ : e.radius x ^ (-4 : ℝ) * (e.radius x ^ (- (-(3/2 : ℝ) - 1))) ^ 2 = e.radius x := by
    rw [pow_two, ← Real.rpow_add hr, ← Real.rpow_add hr,
      show -4 + (-( -(3/2 : ℝ) - 1) + -( -(3/2 : ℝ) - 1)) = 1 by norm_num, Real.rpow_one]
  unfold poleGaugeSobolevIntegrand
  dsimp only [oneFormLength, covariantEnergy]
  rw [h₀, h₁, Real.sq_sqrt (metric_inner_self_nonneg _ _ _), div_eq_mul_inv, mul_comm (e.radius x)⁻¹]

/-- The signed error is bounded by the actual midpoint source energy. The
cutoff hypothesis controls its differential in the physical metric. -/
theorem midpoint_primal_cutoff_error_integral_le
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (a : DifferentialForm I (poleOpen p) 1)
    (hdual : ∀ x, (tₑ x).formStar (a.exteriorDerivative x) = a.exteriorDerivative x)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a)
    {K R : ℝ} (hK : 0 ≤ K) (hR : 0 < R)
    (hχ : ∀ x, midpointPrimalCutoffDerivativeLength e g χ x ≤ K/R) :
    ‖∫ x, midpointPrimalCutoffError d e χ a x ∂μ‖ ≤
      (Real.sqrt 2 * K / (2 * R)) * ∫ x, poleGaugeSobolevIntegrand I e g (-(3/2)) a a x ∂μ := by
  let A := oneFormLength (g := g) e a
  let B := fun x => Real.sqrt (covariantEnergy (g := g) e a x)
  have hm : Integrable (fun x => (A x)^2 / e.radius x + e.radius x * (B x)^2) μ := by
    apply (midpointPrimal_energy_integrable (g := g) e a hfinite).congr
    exact Eventually.of_forall fun x => by
      dsimp only [B]
      rw [Real.sq_sqrt (covariantEnergy_nonneg (g := g) e a x)]
  have he : ∀ᵐ x ∂μ, ‖midpointPrimalCutoffError d e χ a x‖ ≤
      (Real.sqrt 2 * K/R) * (A x * B x) := Eventually.of_forall fun x => by
    have hd := Real.sqrt_le_sqrt (midpointPrimalBulk_le_covariantEnergy d e a x)
    rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)] at hd
    rw [Real.norm_eq_abs]
    calc
      _ ≤ midpointPrimalCutoffDerivativeLength e g χ x * A x * Real.sqrt (midpointPrimalBulk d e a x) :=
        midpoint_primal_cutoff_error_abs_le d e χ a x (hdual x)
      _ ≤ (K/R) * A x * (Real.sqrt 2 * B x) :=
        mul_le_mul
          (mul_le_mul_of_nonneg_right (hχ x) (Real.sqrt_nonneg _)) hd
          (Real.sqrt_nonneg _) (mul_nonneg (div_nonneg hK hR.le) (Real.sqrt_nonneg _))
      _ = _ := by ring
  refine (midpointStokesCutoff_bound μ e.radius A B e.positive hm
    (midpointPrimalCutoffError d e χ a) (midpointPrimalCutoffError_continuous d e χ a).aestronglyMeasurable
    (mul_nonneg (Real.sqrt_nonneg _) hK) hR he).trans_eq ?_
  congr 1
  apply integral_congr_ae
  exact Eventually.of_forall fun x => by
    dsimp only [B]
    rw [Real.sq_sqrt (covariantEnergy_nonneg (g := g) e a x), midpointPrimal_energy_eq (g := g) e a x]

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- A smooth cutoff equal to one through radius `R` and zero beyond `2R`
on the original puncture. -/
def midpointPrimalRadialCutoff (R : ℝ) : C^∞⟮I, poleOpen p; ℝ⟯ :=
  ⟨fun x => Real.smoothTransition (2 - e.radius x / R),
    Real.smoothTransition.contDiff.contMDiff.comp
      (contMDiff_const.sub (e.smooth.div_const R))⟩

omit [IsManifold I ∞ M] [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- The radial cutoff has value one on the full inner sublevel. -/
theorem midpointPrimalRadialCutoff_one {R : ℝ} (hR : 0 < R) {x : poleOpen p}
    (hx : e.radius x ≤ R) : midpointPrimalRadialCutoff e R x = 1 := by
  apply Real.smoothTransition.one_of_one_le
  have hh := (div_le_iff₀ hR).mpr (show e.radius x ≤ 1 * R by simpa using hx)
  linarith

omit [IsManifold I ∞ M] [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- The radial cutoff vanishes from twice the cutoff radius onward. -/
theorem midpointPrimalRadialCutoff_zero {R : ℝ} (hR : 0 < R) {x : poleOpen p}
    (hx : 2 * R ≤ e.radius x) : midpointPrimalRadialCutoff e R x = 0 := by
  apply Real.smoothTransition.zero_of_nonpos
  linarith only [(le_div_iff₀ hR).mpr hx]

omit [SigmaCompactSpace (poleOpen p)] in
/-- The cutoff derivative vanishes away from the closed physical annulus. -/
theorem midpointPrimalRadialCutoffDerivativeLength_zero {R : ℝ} (hR : 0 < R) (x : poleOpen p)
    (hx : e.radius x < R ∨ 2 * R < e.radius x) :
    midpointPrimalCutoffDerivativeLength e g (midpointPrimalRadialCutoff e R) x = 0 := by
  let χ := midpointPrimalRadialCutoff e R
  have hdiff : cutoffDifferential χ x = 0 := by
    rcases hx with hi | ho
    · apply cutoffDifferential_eq_zero_of_eventuallyEq χ (c := 1)
      filter_upwards [e.smooth.continuous.continuousAt (x := x).eventually_lt_const hi] with y hy
      exact midpointPrimalRadialCutoff_one e hR hy.le
    · apply cutoffDifferential_eq_zero_of_eventuallyEq χ (c := 0)
      filter_upwards [e.smooth.continuous.continuousAt (x := x).eventually_const_lt ho] with y hy
      exact midpointPrimalRadialCutoff_zero e hR hy.le
  change Real.sqrt ((gₑ).inner x (polePotentialSharp I gₑ (cutoffDifferential χ) x)
    (polePotentialSharp I gₑ (cutoffDifferential χ) x)) = 0
  have hz : polePotentialSharp I gₑ (cutoffDifferential χ) x = 0 := by
    let L := ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ)
      (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)
    have hL : L.symm (cutoffDifferential χ x) = 0 := by rw [hdiff, map_zero]
    unfold polePotentialSharp
    change metricSharp gₑ x (L.symm (cutoffDifferential χ x)).toLinearMap = 0
    rw [hL]
    simp
  rw [hz]
  simp

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- The radial cutoff has compact support on the original marked puncture. -/
theorem midpointPrimalRadialCutoff_compact (A : MarkedCartesianAtlas C e g)
    {R : ℝ} (hR : 0 < R) : HasCompactSupport (⇑(midpointPrimalRadialCutoff e R)) := by
  let L := max A.R (2 * R)
  apply HasCompactSupport.of_support_subset_isCompact (A.compact_core L (le_max_left ..))
  intro x hx
  by_contra hn
  have he : x ∈ A.param '' {y | L < ‖y‖} := by simpa using hn
  obtain ⟨y, hy, rfl⟩ := he
  have hy' : L < ‖y‖ := hy
  have hmark := A.radius_eq y ((le_max_left ..).trans_lt hy')
  have h2 : 2 * R ≤ e.radius (A.param y) := by
    rw [hmark]
    exact (le_max_right ..).trans hy'.le
  exact hx (midpointPrimalRadialCutoff_zero e hR h2)

private theorem midpointPrimalRadialCutoff_bulk_integrable (A : MarkedCartesianAtlas C e g)
    {R : ℝ} (hR : 0 < R) (a : DifferentialForm I (poleOpen p) 1) :
    Integrable (fun x => midpointPrimalRadialCutoff e R x * midpointPrimalBulk d e a x) μ :=
  Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
    ((midpointPrimalRadialCutoff e R).contMDiff.continuous.mul
      (continuous_physical_formMetric d e a.exteriorDerivative a.exteriorDerivative))
    (midpointPrimalRadialCutoff_compact e A hR).mul_right

/-- The actual radial cutoffs exhaust the puncture. Once their differentials
have an order `R⁻¹` physical bound, finite midpoint energy forces `da = 0`. -/
theorem midpoint_primal_exteriorDerivative_zero_of_radial_cutoff_bound
    (A : MarkedCartesianAtlas C e g) (a : DifferentialForm I (poleOpen p) 1)
    (hdual : ∀ x, (tₑ x).formStar (a.exteriorDerivative x) = a.exteriorDerivative x)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a)
    {K : ℝ} (hK : 0 ≤ K)
    (hcut : ∀ᶠ R in atTop, ∀ x, midpointPrimalCutoffDerivativeLength e g
      (midpointPrimalRadialCutoff e R) x ≤ K/R) :
    a.exteriorDerivative = 0 := by
  let B := midpointPrimalBulk d e a
  let bulk (R : ℝ) := fun x => midpointPrimalRadialCutoff e R x * B x
  let E := ∫ x, poleGaugeSobolevIntegrand I e g (-(3/2)) a a x ∂μ
  let k := Real.sqrt 2 * K / 2 * E
  have hB (x : poleOpen p) : 0 ≤ B x := (tₑ x).formMetric_nonneg _
  have hn (R : ℝ) (x : poleOpen p) : 0 ≤ bulk R x :=
    mul_nonneg (Real.smoothTransition.nonneg _) (hB x)
  have hlim : Tendsto (fun R : ℝ => ∫ x, bulk R x ∂μ) atTop (𝓝 0) := by
    apply squeeze_zero' (Eventually.of_forall fun R => integral_nonneg (hn R))
      (g := fun R => k * R⁻¹)
    · filter_upwards [eventually_gt_atTop (0 : ℝ), hcut] with R hR hχ
      let χ := midpointPrimalRadialCutoff e R
      have hs := midpoint_primal_cutoff_stokes d e χ (midpointPrimalRadialCutoff_compact e A hR) a hdual
      have hb := midpoint_primal_cutoff_error_integral_le d e χ a hdual hfinite hK hR hχ
      change (∫ x, bulk R x ∂μ) = _ at hs
      rw [hs]
      calc
        _ ≤ ‖∫ x, midpointPrimalCutoffError d e χ a x ∂μ‖ := neg_le_abs _
        _ ≤ _ := hb.trans_eq (by dsimp [k, E]; ring)
    · simpa using tendsto_inv_atTop_zero.const_mul k
  apply ContMDiffSection.ext
  intro x
  let R₀ := e.radius x + 1
  have hR₀ : 0 < R₀ := by dsimp [R₀]; positivity [e.positive x]
  have hz : (∫ y, bulk R₀ y ∂μ) = 0 := by
    apply le_antisymm _ (integral_nonneg (hn R₀))
    apply le_of_tendsto_of_tendsto tendsto_const_nhds hlim
    filter_upwards [eventually_ge_atTop (2 * R₀)] with R hR
    have hRp : 0 < R := (by positivity : 0 < 2 * R₀).trans_le hR
    apply integral_mono (midpointPrimalRadialCutoff_bulk_integrable d e A hR₀ a)
      (midpointPrimalRadialCutoff_bulk_integrable d e A hRp a)
    intro y
    by_cases hy : e.radius y ≤ 2 * R₀
    · have hone := midpointPrimalRadialCutoff_one e hRp (hy.trans hR)
      change midpointPrimalRadialCutoff e R₀ y * B y ≤ midpointPrimalRadialCutoff e R y * B y
      rw [hone]
      exact mul_le_mul_of_nonneg_right (Real.smoothTransition.le_one _) (hB y)
    · change midpointPrimalRadialCutoff e R₀ y * B y ≤ bulk R y
      rw [midpointPrimalRadialCutoff_zero e hR₀ (le_of_not_ge hy), zero_mul]
      exact hn R y
  let : (μ).IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure _
  have hb : bulk R₀ = 0 := Measure.eq_of_ae_eq
    ((integral_eq_zero_iff_of_nonneg_ae (Eventually.of_forall (hn R₀))
      (midpointPrimalRadialCutoff_bulk_integrable d e A hR₀ a)).mp hz)
    ((midpointPrimalRadialCutoff e R₀).contMDiff.continuous.mul
      (continuous_physical_formMetric d e a.exteriorDerivative a.exteriorDerivative)) continuous_zero
  have hx : midpointPrimalRadialCutoff e R₀ x * B x = 0 := congrFun hb x
  rw [midpointPrimalRadialCutoff_one e hR₀ (by dsimp [R₀]; linarith), one_mul] at hx
  by_contra hne
  exact ((tₑ x).formMetric_pos (a.exteriorDerivative x) hne).ne' hx

private def midpointRadiusMap : C^∞⟮I, poleOpen p; ℝ⟯ := ⟨e.radius, e.smooth⟩

omit [SigmaCompactSpace (poleOpen p)] in
private theorem exists_midpoint_radius_gradient_bound [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ D : ℝ, 0 ≤ D ∧ ∀ x,
      let w := gradientFun gₑ (midpointRadiusMap e) x
      (gₑ).inner x w w ≤ D := by
  let V := gradientFun gₑ (midpointRadiusMap e)
  let E := fun x => (gₑ).inner x (V x) (V x)
  have hcont : Continuous E := by
    let W : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
      ⟨V, gradFun_contMDiff_total_section gₑ (midpointRadiusMap e).contMDiff⟩
    exact TangentBundle.continuous_g_inner_of_smooth_sections gₑ W W
  obtain ⟨R, hR⟩ := eventually_atTop.mp (eventually_comap.mp (markedFibreEnergy_bounds g C F hn ho))
  let L := max A.R R
  let W := A.param '' {x | L < ‖x‖}
  obtain ⟨D, hD⟩ := (A.compact_core L (le_max_left ..)).bddAbove_image hcont.continuousOn
  refine ⟨max 8 D, (by norm_num : 0 ≤ (8 : ℝ)).trans (le_max_left ..), fun q => ?_⟩
  by_cases hq : q ∈ W
  · obtain ⟨x, hx, rfl⟩ := hq
    have hxL : L < ‖x‖ := hx
    have hxA : A.R < ‖x‖ := (le_max_left ..).trans_lt hxL
    let b := parametricCartesianBasis A.param (A.source_mem x hxA)
    let a : Fin 4 → ℝ := fun j => fderiv ℝ (fun y : PoleModel => ‖y‖) x (EuclideanSpace.single j 1)
    have hr : (fun y => midpointRadiusMap e (A.param y)) =ᶠ[𝓝 x] (fun y : PoleModel => ‖y‖) :=
      (show ∀ᶠ y in 𝓝 x, A.R < ‖y‖ from
        (isOpen_lt continuous_const continuous_norm).mem_nhds hxA).mono fun y hy => A.radius_eq y hy
    have hd := mfderiv_comp x
      ((midpointRadiusMap e).contMDiff.mdifferentiable (by simp) (A.param x))
      (A.param.mdifferentiableAt (by simp) (A.source_mem x hxA))
    rw [mfderiv_eq_fderiv] at hd
    have hslot (j : Fin 4) : (gₑ).inner (A.param x) (V (A.param x)) (b j) = a j := by
      have hj := DFunLike.congr_fun hd (EuclideanSpace.single j (1 : ℝ))
      change fderiv ℝ (fun y => midpointRadiusMap e (A.param y)) x (EuclideanSpace.single j 1) =
        mfderiv I 𝓘(ℝ) (midpointRadiusMap e) (A.param x)
          (mfderiv 𝓘(ℝ, PoleModel) I A.param x (EuclideanSpace.single j 1)) at hj
      rw [hr.fderiv_eq] at hj
      change (gₑ).inner (A.param x) (gradientFun gₑ (midpointRadiusMap e) (A.param x)) (b j) = _
      rw [inner_gradientFun, mvfderiv_real_eq_mfderiv]
      change mfderiv I 𝓘(ℝ) (midpointRadiusMap e) (A.param x) (b j) = a j
      rw [show b j = parametricCartesianVector A.param x j from parametricCartesianBasis_apply _ _ _]
      exact hj.symm
    have hQ (j k : Fin 4) :
        invertedCartesianGram g C x j k = (gₑ).inner (A.param x) (b j) (b k) := by
      simp only [b, parametricCartesianBasis_apply]
      exact (A.gram x hxA j k).symm
    have he : E (A.param x) =
        cartesianContraction (cartesianCometric (invertedCartesianGram g C x)) a := by
      dsimp only [E]
      rw [physicalFrameContraction gₑ (A.param x) b _ hQ]
      simp only [hslot, cartesianContraction]
    have ha (j : Fin 4) : |a j| ≤ 1 := by
      have hnorm : ‖fderiv ℝ (fun y : PoleModel => ‖y‖) x‖ ≤ 1 :=
        norm_fderiv_le_of_lipschitz ℝ (@lipschitzWith_one_norm PoleModel _)
      calc
        _ ≤ ‖fderiv ℝ (fun y : PoleModel => ‖y‖) x‖ * ‖(EuclideanSpace.single j (1 : ℝ) : PoleModel)‖ :=
          (fderiv ℝ (fun y : PoleModel => ‖y‖) x).le_opNorm _
        _ ≤ 1 := by simpa using hnorm
    have ha' : cartesianEnergy a ≤ 4 := by
      change (∑ j, (a j)^2) ≤ _
      calc
        _ ≤ ∑ _ : Fin 4, (1 : ℝ)^2 := Finset.sum_le_sum fun j _ => by
          rw [← sq_abs (a j)]
          exact pow_le_pow_left₀ (abs_nonneg _) (ha j) 2
        _ = _ := by simp
    have hb := (hR ‖x‖ ((le_max_right ..).trans hxL.le) x rfl a
      (fun _ : Fin 4 × Fin 4 => 0)).2
    have hb' : cartesianContraction (cartesianCometric (invertedCartesianGram g C x)) a
        ≤ 2 * cartesianEnergy a := by
      simpa [cartesianContraction, cartesianEnergy] using hb
    change E (A.param x) ≤ _
    rw [he]
    exact (hb'.trans (by linarith)).trans (le_max_left ..)
  · exact (hD (mem_image_of_mem E hq)).trans (le_max_right ..)

private theorem exists_smoothTransition_deriv_bound :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ u, |deriv Real.smoothTransition u| ≤ K := by
  have hc := (Real.smoothTransition.contDiff (n := 1)).continuous_deriv (by simp)
  obtain ⟨K, hK⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).bddAbove_image hc.abs.continuousOn
  refine ⟨max 0 K, le_max_left .., fun u => ?_⟩
  by_cases hu : u ∈ Icc (0 : ℝ) 1
  · exact (hK (mem_image_of_mem _ hu)).trans (le_max_right ..)
  have hz : deriv Real.smoothTransition u = 0 := by
    by_cases hlt : u < 0
    · have he : Real.smoothTransition =ᶠ[𝓝 u] fun _ => (0 : ℝ) := by
        filter_upwards [Iio_mem_nhds hlt] with v hv
        exact Real.smoothTransition.zero_of_nonpos hv.le
      rw [he.deriv_eq, deriv_const]
    · have hgt : 1 < u := lt_of_not_ge (fun h => hu ⟨le_of_not_gt hlt, h⟩)
      have he : Real.smoothTransition =ᶠ[𝓝 u] fun _ => (1 : ℝ) := by
        filter_upwards [Ioi_mem_nhds hgt] with v hv
        exact Real.smoothTransition.one_of_one_le hv.le
      rw [he.deriv_eq, deriv_const]
  rw [hz, abs_zero]
  exact le_max_left ..

omit [SigmaCompactSpace (poleOpen p)] in
set_option maxHeartbeats 950000 in
/-- The concrete radial cutoff obeys a uniform inverse-radius derivative bound
on the original puncture, using the marked orthonormal normal germ. -/
theorem exists_midpoint_primal_radial_cutoff_bound [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ R > 0, ∀ x,
      midpointPrimalCutoffDerivativeLength e g (midpointPrimalRadialCutoff e R) x ≤ K/R := by
  obtain ⟨D, hD, hgrad⟩ := exists_midpoint_radius_gradient_bound e A F hn ho
  obtain ⟨K, hK, htrans⟩ := exists_smoothTransition_deriv_bound
  refine ⟨K * Real.sqrt D, mul_nonneg hK (Real.sqrt_nonneg _), fun R hR x => ?_⟩
  let b := fun z : ℝ => Real.smoothTransition (2 - z / R)
  let χ := midpointPrimalRadialCutoff e R
  let f := midpointRadiusMap e
  have hb : ContDiff ℝ ∞ b := Real.smoothTransition.contDiff.comp
    (contDiff_const.sub (contDiff_id.div_const R))
  have hχ : gradientFun gₑ χ x = deriv b (f x) • gradientFun gₑ f x :=
    gradientFun_comp gₑ (hb.differentiable (by simp) _)
      (f.contMDiff.mdifferentiable (by simp) _)
  have hderiv : |deriv b (f x)| ≤ K / R := by
    have hi := (hasDerivAt_const (f x) (2 : ℝ)).sub ((hasDerivAt_id (f x)).div_const R)
    have ho' := ((Real.smoothTransition.contDiff (n := 1)).differentiable (by simp)
      (2 - f x / R)).hasDerivAt
    have hcomp := (ho'.comp (f x) hi).deriv
    change deriv b (f x) = (deriv Real.smoothTransition (2 - f x / R)) * (0 - 1 / R) at hcomp
    rw [hcomp, abs_mul, zero_sub, abs_neg, abs_of_nonneg (by positivity : 0 ≤ 1/R)]
    exact (mul_le_mul_of_nonneg_right (htrans _) (by positivity)).trans_eq (by ring)
  change Real.sqrt ((gₑ).inner x (polePotentialSharp I gₑ (cutoffDifferential χ) x)
    (polePotentialSharp I gₑ (cutoffDifferential χ) x)) ≤ _
  rw [cutoffDifferential, polePotentialSharp_exteriorDerivative_ofFunction gₑ χ, hχ]
  have hs (w : TangentSpace I x) (c : ℝ) :
      (gₑ).inner x (c • w) (c • w) = c^2 * (gₑ).inner x w w := by
    simp only [map_smul, smul_apply, smul_eq_mul]
    ring
  rw [hs, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq_eq_abs]
  exact (mul_le_mul hderiv (Real.sqrt_le_sqrt (hgrad x)) (Real.sqrt_nonneg _) (div_nonneg hK hR.le)).trans_eq (by ring)

/-- The physical midpoint primal chiral equation forces `da = 0` on the
original puncture. This uses its finite Sobolev norm and the given marked
orthonormal normal germ. -/
theorem midpoint_primal_exteriorDerivative_zero [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (a : DifferentialForm I (poleOpen p) 1)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a)
    (hchiral : ∀ x, (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2 = 0) :
    a.exteriorDerivative = 0 := by
  obtain ⟨K, hK, hB⟩ := exists_midpoint_primal_radial_cutoff_bound e A F hn ho
  apply midpoint_primal_exteriorDerivative_zero_of_radial_cutoff_bound d e A a _ hfinite hK
    ((eventually_gt_atTop 0).mono fun R hR => hB R hR)
  intro x
  have h := hchiral x
  rw [poleGaugeOperator_snd_conformal, PoleFibreScale.normalizedNegativePart,
    smul_eq_zero, or_iff_right (by positivity : Real.sqrt 2 / 2 ≠ 0), sub_eq_zero] at h
  exact h.symm

end SmoothPoincare.MasterTwo
