import SmoothPoincare.MasterTwo.WeightedNegativeFrame
import SmoothPoincare.MasterTwo.WeightedPoleOperator
import Mathlib.Geometry.Manifold.LocalDiffeomorph

/-! # The projection frame in the actual inverted marked chart

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
Execution model and effort unavailable. Input checkout `75adc0e`.
The chart is the marked inverse normal chart composed with Euclidean inversion.
The star compared to the physical star is the negative of the usual Cartesian star.
-/

noncomputable section
open Bundle DifferentialGeometry Matrix Module
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

private abbrev CartesianTwo := Fin 6 → ℝ

private def flatCoordinateFormLinearMap : PoleTwoForm →ₗ[ℝ] CartesianTwo where
  toFun := flatCoordinateFormCoefficients
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private theorem flatCoordinateFormLinearMap_surjective :
    Function.Surjective flatCoordinateFormLinearMap := by
  let ξ : Fin 6 → CartesianTwo := fun k => Pi.single k 1
  let p (k : Fin 6) : Fin 2 → Fin 4 :=
    ![![0, 1], ![0, 2], ![0, 3], ![1, 2], ![1, 3], ![2, 3]] k
  let a (k : Fin 6) : PoleTwoForm := covariantExteriorBridge PoleModel 2
    (exteriorPower.ιMulti ℝ 2 ![flatCoordinateCovector (Pi.single (p k 0) 1),
      flatCoordinateCovector (Pi.single (p k 1) 1)])
  have hs (k : Fin 6) : flatCoordinateFormLinearMap (a k) = ξ k := by
    change flatCoordinateFormCoefficients (a k) = ξ k
    dsimp only [a]
    rw [flatCoordinateFormCoefficients_wedge]
    funext i
    fin_cases k <;> fin_cases i <;>
      norm_num [flatCoordinateWedgeCoefficients, p, ξ, Pi.single_apply]
  intro u
  refine ⟨∑ k, u k • a k, ?_⟩
  simp only [map_sum, map_smul, hs]
  funext j
  simp [ξ, Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite]

/-- The six increasing evaluations give coordinates for the actual alternating fibre. -/
def flatCoordinateFormEquiv : PoleTwoForm ≃L[ℝ] CartesianTwo := by
  have hdim : finrank ℝ PoleTwoForm = finrank ℝ CartesianTwo := by
    rw [← (covariantExteriorBridge PoleModel 2).finrank_eq, exteriorPower.finrank_eq]
    norm_num [PoleModel]
    decide
  exact (LinearEquiv.ofBijective flatCoordinateFormLinearMap
    ⟨(LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mpr
      flatCoordinateFormLinearMap_surjective, flatCoordinateFormLinearMap_surjective⟩).toContinuousLinearEquiv

@[simp] theorem flatCoordinateFormEquiv_apply (u : PoleTwoForm) :
    flatCoordinateFormEquiv u = flatCoordinateFormCoefficients u := rfl

private def cartesianPhysicalLimitStar : CartesianTwo →L[ℝ] CartesianTwo :=
  LinearMap.toContinuousLinearMap (-flatCoordinateStar)

@[simp] private theorem cartesianPhysicalLimitStar_apply (u : CartesianTwo) :
    cartesianPhysicalLimitStar u = -flatCoordinateStar u := rfl

/-- Frozen physical star on actual alternating forms in the inverted coordinates.
The usual positive Cartesian space is therefore this operator's negative space. -/
def invertedFlatFormStar : PoleTwoForm →L[ℝ] PoleTwoForm :=
  flatCoordinateFormEquiv.symm.toContinuousLinearMap.comp
    (cartesianPhysicalLimitStar.comp flatCoordinateFormEquiv.toContinuousLinearMap)

theorem invertedFlatFormStar_coordinate (u : PoleTwoForm) :
    flatCoordinateFormEquiv (invertedFlatFormStar u) = -flatCoordinateStar (flatCoordinateFormEquiv u) :=
  flatCoordinateFormEquiv.apply_symm_apply _

theorem invertedFlatFormStar_involutive : Function.Involutive invertedFlatFormStar := by
  intro u
  apply flatCoordinateFormEquiv.injective
  rw [invertedFlatFormStar_coordinate, invertedFlatFormStar_coordinate, map_neg, neg_neg,
    flatCoordinateStar_star]

/-- The frozen source has the usual Cartesian self-dual sign. -/
theorem mem_invertedFlatFormSpace (u : PoleTwoForm) :
    u ∈ negativeHodgeSpace invertedFlatFormStar ↔
      flatCoordinateStar (flatCoordinateFormCoefficients u) = flatCoordinateFormCoefficients u := by
  rw [mem_negativeHodgeSpace, ← flatCoordinateFormEquiv.injective.eq_iff,
    invertedFlatFormStar_coordinate, map_neg, neg_inj, flatCoordinateFormEquiv_apply]

private def frozenCoordinateEquiv : negativeHodgeSpace invertedFlatFormStar ≃ₗ[ℝ] (Fin 3 → ℝ) where
  toFun u j := flatCoordinateFormEquiv u j.castSucc.castSucc.castSucc
  invFun c := ⟨flatCoordinateFormEquiv.symm ![c 0, c 1, c 2, c 2, -c 1, c 0], by
    rw [mem_invertedFlatFormSpace, ← flatCoordinateFormEquiv_apply,
      flatCoordinateFormEquiv.apply_symm_apply]
    funext i
    fin_cases i <;> simp [flatCoordinateStar]⟩
  left_inv u := by
    apply Subtype.ext
    apply flatCoordinateFormEquiv.injective
    change flatCoordinateFormEquiv (flatCoordinateFormEquiv.symm _) = flatCoordinateFormEquiv u
    rw [flatCoordinateFormEquiv.apply_symm_apply]
    have hu := (mem_invertedFlatFormSpace (u : PoleTwoForm)).mp u.property
    rw [← flatCoordinateFormEquiv_apply] at hu
    funext i
    fin_cases i
    · rfl
    · rfl
    · rfl
    · exact congrFun hu (3 : Fin 6)
    · exact congrFun hu (4 : Fin 6)
    · exact congrFun hu (5 : Fin 6)
  right_inv c := by
    funext i
    change flatCoordinateFormEquiv (flatCoordinateFormEquiv.symm _) _ = c i
    rw [flatCoordinateFormEquiv.apply_symm_apply]
    fin_cases i <;> rfl
  map_add' u v := by
    funext i
    change flatCoordinateFormEquiv ((u : PoleTwoForm) + (v : PoleTwoForm)) _ = _
    rw [map_add]
    rfl
  map_smul' c u := by
    funext i
    change flatCoordinateFormEquiv (c • (u : PoleTwoForm)) _ = _
    rw [map_smul]
    rfl

theorem finrank_invertedFlatFormSpace : finrank ℝ (negativeHodgeSpace invertedFlatFormStar) = 3 := by
  rw [frozenCoordinateEquiv.finrank_eq]
  simp

private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

private local instance : NormedAddCommGroup (CartesianTwo →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (CartesianTwo →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

private def cartesianCoefficientMetric : CartesianTwo ≃L[ℝ] (CartesianTwo →L[ℝ] ℝ) :=
  ((Pi.basisFun ℝ (Fin 6)).toDualEquiv.trans LinearMap.toContinuousLinearMap).toContinuousLinearEquiv

private theorem cartesianCoefficientMetric_apply (u v : CartesianTwo) :
    cartesianCoefficientMetric u v = u ⬝ᵥ v := by
  let b := Pi.basisFun ℝ (Fin 6)
  let L : CartesianTwo →ₗ[ℝ] ℝ :=
    { toFun := fun v => u ⬝ᵥ v
      map_add' _ _ := dotProduct_add _ _ _
      map_smul' _ _ := dotProduct_smul _ _ _ }
  have heq : b.toDual u = L := by
    apply b.ext
    intro i
    rw [b.toDual_apply_left]
    change (Pi.basisFun ℝ (Fin 6)).repr u i = u ⬝ᵥ (Pi.basisFun ℝ (Fin 6)) i
    rw [Pi.basisFun_repr, Pi.basisFun_apply, dotProduct_single_one]
  exact DFunLike.congr_fun heq v

/-- The Euclidean two-form metric in the actual alternating coefficient fibre. -/
def invertedFlatFormMetric : PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ) := by
  let A := flatCoordinateFormEquiv
  let D : (CartesianTwo →L[ℝ] ℝ) ≃ₗ[ℝ] (PoleTwoForm →L[ℝ] ℝ) :=
    (LinearMap.toContinuousLinearMap.symm.trans A.toLinearEquiv.dualMap).trans
      LinearMap.toContinuousLinearMap
  exact (A.trans cartesianCoefficientMetric).trans D.toContinuousLinearEquiv

theorem invertedFlatFormMetric_apply (u v : PoleTwoForm) :
    invertedFlatFormMetric u v = flatCoordinateFormEquiv u ⬝ᵥ flatCoordinateFormEquiv v :=
  cartesianCoefficientMetric_apply _ _

/-- The wedge pairing of the inverted Euclidean scale, with standard orientation reversed. -/
def invertedFlatFormWedge : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
  invertedFlatFormMetric.toContinuousLinearMap.comp invertedFlatFormStar

theorem invertedFlatFormWedge_apply (u v : PoleTwoForm) :
    invertedFlatFormWedge u v = -flatCoordinateTopWedge
      (flatCoordinateFormEquiv u) (flatCoordinateFormEquiv v) := by
  change invertedFlatFormMetric (invertedFlatFormStar u) v = _
  rw [invertedFlatFormMetric_apply, invertedFlatFormStar_coordinate, dotProduct_comm,
    dotProduct_neg, flatCoordinateStar_wedge]
  simp only [flatCoordinateTopWedge]
  ring

section Geometry

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

private def poleInversionDifferentialEquiv (x : PoleModel) (hx : x ≠ 0) : PoleModel ≃L[ℝ] PoleModel :=
  (LinearEquiv.smulOfNeZero ℝ PoleModel ((‖x‖ ^ 2)⁻¹)
    (inv_ne_zero (pow_ne_zero 2 (norm_ne_zero_iff.mpr hx)))).toContinuousLinearEquiv.trans
    (ℝ ∙ x)ᗮ.reflection.toContinuousLinearEquiv

private theorem poleInversionDifferentialEquiv_coe (x : PoleModel) (hx : x ≠ 0) :
    (poleInversionDifferentialEquiv x hx).toContinuousLinearMap = fderiv ℝ poleInversion x := by
  rw [(hasFDerivAt_poleInversion hx).fderiv]
  ext v : 1
  exact map_smul ((ℝ ∙ x)ᗮ.reflection : PoleModel →L[ℝ] PoleModel) ((‖x‖ ^ 2)⁻¹) v

/-- The actual inverse-coordinate differential at `x`, where the original normal chart
has coordinate `poleInversion x`. -/
def SmoothPoleChart.invertedDifferential (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) :
    PoleModel ≃L[ℝ] TangentSpace I (C.chart.symm (poleInversion x)) :=
  (poleInversionDifferentialEquiv x hx).trans
    ((C.chart.symm.isLocalDiffeomorphAt 𝓘(ℝ, PoleModel) I ∞ hC).mfderivToContinuousLinearEquiv (by simp))

omit [IsManifold I ∞ M] in
/-- The fibre transport uses the manifold derivative of the actual composed map. -/
theorem SmoothPoleChart.invertedDifferential_coe (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) :
    (C.invertedDifferential x hx hC).toContinuousLinearMap =
      mfderiv 𝓘(ℝ, PoleModel) I (C.chart.symm ∘ poleInversion) x := by
  rw [mfderiv_comp _ (C.chart.symm.mdifferentiableAt (by simp) hC)
    (hasFDerivAt_poleInversion hx).differentiableAt.mdifferentiableAt, mfderiv_eq_fderiv]
  change (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x)).comp
    (poleInversionDifferentialEquiv x hx).toContinuousLinearMap = _
  rw [poleInversionDifferentialEquiv_coe]
  rfl

/-- Pullback from the original tangent fibre to the actual inverted chart's two-form space. -/
def SmoothPoleChart.invertedFormPullback (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) : PoleTwoForm ≃L[ℝ] PoleTwoForm :=
  (C.invertedDifferential x hx hC).symm.continuousAlternatingMapCongrLeft

omit [IsManifold I ∞ M] in
theorem SmoothPoleChart.invertedFormPullback_apply (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (u : PoleTwoForm) :
    C.invertedFormPullback x hx hC u = u.compContinuousLinearMap
      (mfderiv 𝓘(ℝ, PoleModel) I (C.chart.symm ∘ poleInversion) x) := by
  rw [← C.invertedDifferential_coe x hx hC]
  rfl

/-- The physical Hodge star on the actual alternating coefficients of the inverted chart.
Middle-degree conformal invariance allows the original scale of the marked contract. -/
def RiemannianHodgeContract.invertedFormStar (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target) : PoleTwoForm →L[ℝ] PoleTwoForm :=
  let A := C.invertedFormPullback x hx hC
  (A.symm.trans (d.scale (C.chart.symm (poleInversion x))).formStar |>.trans A).toContinuousLinearMap

theorem RiemannianHodgeContract.invertedFormStar_involutive (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target) : Function.Involutive (d.invertedFormStar C x hx hC) := by
  intro u
  let A := C.invertedFormPullback x hx hC
  let t := d.scale (C.chart.symm (poleInversion x))
  change A (t.formStar (A.symm (A (t.formStar (A.symm u))))) = u
  rw [A.symm_apply_apply, t.formStar_formStar, A.apply_symm_apply]

/-- The frame's target in coordinates is precisely the pullback of the actual negative fibre. -/
def RiemannianHodgeContract.invertedNegativePullback (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target) :
    (d.scale (C.chart.symm (poleInversion x))).negativeForms ≃L[ℝ]
      negativeHodgeSpace (d.invertedFormStar C x hx hC) := by
  let A := C.invertedFormPullback x hx hC
  let t := d.scale (C.chart.symm (poleInversion x))
  have heq : t.negativeForms.map A.toLinearEquiv.toLinearMap = negativeHodgeSpace (d.invertedFormStar C x hx hC) := by
    ext u
    rw [Submodule.mem_map_equiv, t.mem_negativeForms, mem_negativeHodgeSpace]
    change t.formStar (A.symm u) = -(A.symm u) ↔ A (t.formStar (A.symm u)) = -u
    rw [← A.injective.eq_iff, map_neg, A.apply_symm_apply]
  let e : t.negativeForms ≃ₗ[ℝ] negativeHodgeSpace (d.invertedFormStar C x hx hC) :=
    (Submodule.equivMapOfInjective A.toLinearEquiv.toLinearMap A.injective t.negativeForms).trans
      (LinearEquiv.ofEq _ _ heq)
  exact LinearEquiv.toContinuousLinearEquiv (𝕜 := ℝ)
    (E := t.negativeForms) (F := negativeHodgeSpace (d.invertedFormStar C x hx hC)) e

theorem RiemannianHodgeContract.finrank_invertedNegativeSpace (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target) :
    finrank ℝ (negativeHodgeSpace (d.invertedFormStar C x hx hC)) = 3 := by
  rw [← (d.invertedNegativePullback C x hx hC).toLinearEquiv.finrank_eq,
    PoleFibreScale.finrank_negativeForms]

/-- The physical negative projection restricted to the frozen coordinate-positive space.
The smallness bound is in the fixed Cartesian alternating-form norm. -/
def RiemannianHodgeContract.invertedNegativeFrame (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target)
    (hsmall : ‖d.invertedFormStar C x hx hC - invertedFlatFormStar‖ / 2 < 1) :
    negativeHodgeSpace invertedFlatFormStar ≃L[ℝ]
      negativeHodgeSpace (d.invertedFormStar C x hx hC) :=
  negativeHodgeFrameEquiv _ _ (d.invertedFormStar_involutive C x hx hC)
    (finrank_invertedFlatFormSpace.trans (d.finrank_invertedNegativeSpace C x hx hC).symm) hsmall

/-- Inverted pullback commutes with the physical projection and retains its normalization. -/
theorem RiemannianHodgeContract.invertedFormProjection_normalized
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (u : PoleTwoForm) :
    C.invertedFormPullback x hx hC ((d.scale (C.chart.symm (poleInversion x))).normalizedNegativePart u) =
      Real.sqrt 2 • negativeHodgeProjection (d.invertedFormStar C x hx hC)
        (C.invertedFormPullback x hx hC u) := by
  let A := C.invertedFormPullback x hx hC
  let t := d.scale (C.chart.symm (poleInversion x))
  change A ((Real.sqrt 2 / 2) • (u - t.formStar u)) =
    Real.sqrt 2 • ((2 : ℝ)⁻¹ • (A u - A (t.formStar (A.symm (A u)))))
  rw [A.symm_apply_apply, map_smul, map_sub, smul_smul, div_eq_mul_inv]

/-- A pointwise quadratic decay estimate gives a radius where both frame norms
are uniformly controlled, with the same inverted marked chart at every point. -/
theorem RiemannianHodgeContract.invertedNegativeFrame_eventually
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p)
    (R K : ℝ) (hchart : ∀ x : PoleModel, R < ‖x‖ → poleInversion x ∈ C.chart.target)
    (hdecay : ∀ (x : PoleModel) (hx : x ≠ 0) (h : R < ‖x‖),
      ‖d.invertedFormStar C x hx (hchart x h) - invertedFlatFormStar‖ / 2 ≤ K / ‖x‖ ^ 2) :
    ∃ (R' : ℝ) (hR' : R ≤ R'), ∀ (x : PoleModel) (hx : x ≠ 0) (h : R' < ‖x‖),
      ‖d.invertedFormStar C x hx (hchart x (lt_of_le_of_lt hR' h)) - invertedFlatFormStar‖ / 2 ≤
        1 / 2 := by
  refine ⟨max R (max 1 (2 * K)), le_max_left _ _, ?_⟩
  intro x hx h
  refine (hdecay x hx ((le_max_left _ _).trans_lt h)).trans ?_
  have h₁ : 1 ≤ ‖x‖ := le_of_lt ((le_max_left 1 (2 * K)).trans_lt ((le_max_right R _).trans_lt h))
  have hK : 2 * K < ‖x‖ := (le_max_right 1 (2 * K)).trans_lt ((le_max_right R _).trans_lt h)
  apply (div_le_iff₀ (pow_pos (norm_pos_iff.mpr hx) 2)).mpr
  nlinarith [mul_nonneg (norm_nonneg x) (sub_nonneg.mpr h₁)]

theorem RiemannianHodgeContract.invertedNegativeFrame_opNorm (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target) {ε : ℝ}
    (hε : ‖d.invertedFormStar C x hx hC - invertedFlatFormStar‖ / 2 ≤ ε) (hsmall : ε < 1) :
    let J := d.invertedNegativeFrame C x hx hC (hε.trans_lt hsmall)
    ‖J.toContinuousLinearMap‖ ≤ 1 + ε ∧ ‖J.symm.toContinuousLinearMap‖ ≤ (1 - ε)⁻¹ :=
  negativeHodgeFrameEquiv_opNorm _ _ _ _ hε hsmall

/-- The degree-two metric pairing in the inverted chart, using the end metric's conformal scale. -/
def RiemannianHodgeContract.invertedFormMetric (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target) (φ : ℝ) :
    PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
  pullPairing ((d.scale (C.chart.symm (poleInversion x))).conformal φ).formMetric.toContinuousLinearMap
    (C.invertedFormPullback x hx hC).symm.toContinuousLinearMap

/-- The wedge pairing in the same coordinates and the same oriented end scale. -/
def RiemannianHodgeContract.invertedFormWedge (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (x : PoleModel) (hx : x ≠ 0)
    (hC : poleInversion x ∈ C.chart.target) (φ : ℝ) :
    PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
  pullPairing ((d.scale (C.chart.symm (poleInversion x))).conformal φ).formWedge.toContinuousLinearMap
    (C.invertedFormPullback x hx hC).symm.toContinuousLinearMap

theorem RiemannianHodgeContract.invertedFormMetric_isInvertible
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (φ : ℝ) :
    (d.invertedFormMetric C x hx hC φ).IsInvertible :=
  pullPairing_isInvertible _ _

theorem RiemannianHodgeContract.invertedFormMetric_comp_star
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (φ : ℝ) :
    (d.invertedFormMetric C x hx hC φ).comp (d.invertedFormStar C x hx hC) =
      d.invertedFormWedge C x hx hC φ := by
  let A := C.invertedFormPullback x hx hC
  let t := d.scale (C.chart.symm (poleInversion x))
  ext u v
  change (t.conformal φ).formMetric (A.symm (A (t.formStar (A.symm u)))) (A.symm v) =
    (t.conformal φ).formWedge (A.symm u) (A.symm v)
  rw [A.symm_apply_apply, ← PoleFibreScale.conformal_formStar t φ, PoleFibreScale.formMetric_formStar]

/-- The coordinate star is the inverse-metric application to the signed wedge pairing. -/
theorem RiemannianHodgeContract.invertedFormStar_eq_pairingInverse
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (φ : ℝ) :
    d.invertedFormStar C x hx hC = pairingInverse (d.invertedFormMetric C x hx hC φ)
      (d.invertedFormWedge C x hx hC φ) :=
  eq_pairingInverse_of_pairing_eq (d.invertedFormMetric_isInvertible C x hx hC φ)
    fun u => DFunLike.congr_fun (d.invertedFormMetric_comp_star C x hx hC φ) u

/-- The marked end star estimate in terms of primitive signed pairing estimates. -/
theorem RiemannianHodgeContract.invertedFormStar_diff_le_of_pairings
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (φ ε : ℝ)
    (hε : ‖invertedFlatFormMetric.symm.toContinuousLinearMap‖ *
      ‖d.invertedFormMetric C x hx hC φ - invertedFlatFormMetric.toContinuousLinearMap‖ ≤ ε)
    (hsmall : ε < 1) :
    ‖d.invertedFormStar C x hx hC - invertedFlatFormStar‖ ≤
      ((1 - ε)⁻¹ * ‖invertedFlatFormMetric.symm.toContinuousLinearMap‖) *
        (‖d.invertedFormWedge C x hx hC φ - invertedFlatFormWedge‖ +
          ‖d.invertedFormMetric C x hx hC φ - invertedFlatFormMetric.toContinuousLinearMap‖ *
            ‖invertedFlatFormStar‖) := by
  obtain ⟨G, hG⟩ := d.invertedFormMetric_isInvertible C x hx hC φ
  rw [← hG] at hε ⊢
  have hS : G.toContinuousLinearMap.comp (d.invertedFormStar C x hx hC) =
      d.invertedFormWedge C x hx hC φ := hG ▸ d.invertedFormMetric_comp_star C x hx hC φ
  exact (hodgeStar_diff_le_of_pairings G _ _ _ _ _ hS rfl).trans
    (mul_le_mul_of_nonneg_right (metricPairing_inverse_norm_le G invertedFlatFormMetric hε hsmall)
      (by positivity))

/-- The standard Cartesian tangent frame reindexed to the contract's top degree. -/
def cartesianTopBasis : Basis (Fin (Module.finrank ℝ PoleCovector)) ℝ PoleModel :=
  (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.reindex (finCongr (by simp [PoleCovector, PoleModel]))

/-- Inversion changes the signed top coefficient by its actual negative determinant. -/
theorem SmoothPoleChart.invertedTopCoefficient_eq_mul_det (C : SmoothPoleChart I M p)
    (x : PoleModel) (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) :
    ν (C.chart.symm (poleInversion x)) (fun i => C.invertedDifferential x hx hC (cartesianTopBasis i)) =
      LinearMap.det (fderiv ℝ poleInversion x).toLinearMap *
        ν (C.chart.symm (poleInversion x)) (fun i =>
          mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x) (cartesianTopBasis i)) := by
  let a : PoleModel [⋀^Fin (Module.finrank ℝ PoleCovector)]→L[ℝ] ℝ :=
    (ν (C.chart.symm (poleInversion x))).compContinuousLinearMap
    (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x))
  let B := fderiv ℝ poleInversion x
  have hA : (C.invertedDifferential x hx hC).toContinuousLinearMap =
      (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x)).comp B := by
    rw [C.invertedDifferential_coe, mfderiv_comp _ (C.chart.symm.mdifferentiableAt (by simp) hC)
      (hasFDerivAt_poleInversion hx).differentiableAt.mdifferentiableAt, mfderiv_eq_fderiv]
    rfl
  change ν (C.chart.symm (poleInversion x))
    (fun i => (C.invertedDifferential x hx hC).toContinuousLinearMap (cartesianTopBasis i)) = _
  rw [hA]
  change a.toAlternatingMap (B.toLinearMap ∘ cartesianTopBasis) = B.toLinearMap.det * a cartesianTopBasis
  conv_lhs => rw [a.toAlternatingMap.eq_smul_basis_det cartesianTopBasis,
    AlternatingMap.smul_apply, smul_eq_mul, cartesianTopBasis.det_comp, cartesianTopBasis.det_self]
  rw [mul_one, mul_comm]
  rfl

/-- If the marked compact coordinate has positive volume at this point, the actual
inverted differential has negative signed top coefficient. Positive conformal scaling preserves
the inequality. -/
theorem SmoothPoleChart.invertedTopCoefficient_neg (C : SmoothPoleChart I M p)
    (x : PoleModel) (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target)
    (hpos : 0 < ν (C.chart.symm (poleInversion x)) (fun i =>
      mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x) (cartesianTopBasis i))) (φ : ℝ) :
    Real.exp (4 * φ) * ν (C.chart.symm (poleInversion x))
      (fun i => C.invertedDifferential x hx hC (cartesianTopBasis i)) < 0 := by
  rw [C.invertedTopCoefficient_eq_mul_det]
  exact mul_neg_of_pos_of_neg (Real.exp_pos _) (mul_neg_of_neg_of_pos (det_fderiv_poleInversion_neg hx) hpos)

end Geometry

end SmoothPoincare.MasterTwo
