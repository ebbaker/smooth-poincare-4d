import SmoothPoincare.MasterTwo.CovariantExteriorBridge
import SmoothPoincare.MasterTwo.ExteriorTopDet
import SmoothPoincare.MasterTwo.HodgeNaturality
import SmoothPoincare.MasterTwo.PoleData
import SmoothPoincare.MasterTwo.PoleInversion
import DifferentialGeometry.Tensor.Exterior.Defs

/-! # The fixed-scale Hodge star on the continuous covariant fibre

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
This identifies the algebraic star with an operation on the actual alternating
form fibre. Metric preservation is explicit; no varying metric bundle map or
identification of the supplied scale with a manifold metric is assumed proved.
-/

noncomputable section
open Module exteriorPower
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

abbrev PoleTwoForm := PoleModel [⋀^Fin 2]→L[ℝ] ℝ

/-- An actual smooth differential form has a canonical algebraic covariant
value in each tangent fibre. This makes no assertion about a bundle Hodge map. -/
def differentialFormCovariantValue {H M : Type*} [TopologicalSpace H]
    [TopologicalSpace M] [ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H)
    [IsManifold I ∞ M] (α : DifferentialGeometry.DifferentialForm I M 2) (x : M) :
    ⋀[ℝ]^2 (Module.Dual ℝ (TangentSpace I x)) :=
  (covariantExteriorBridge (TangentSpace I x) 2).symm (α x)

theorem differentialFormCovariantValue_bridge {H M : Type*} [TopologicalSpace H]
    [TopologicalSpace M] [ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H)
    [IsManifold I ∞ M] (α : DifferentialGeometry.DifferentialForm I M 2) (x : M) :
    covariantExteriorBridge (TangentSpace I x) 2 (differentialFormCovariantValue I α x) =
      α x :=
  (covariantExteriorBridge (TangentSpace I x) 2).apply_symm_apply _

/-- The fixed-scale star conjugated by the canonical covariant pairing. -/
def PoleFibreScale.formStarLinearEquiv (g : PoleFibreScale) : PoleTwoForm ≃ₗ[ℝ] PoleTwoForm :=
  ((covariantExteriorBridge PoleModel 2).symm.trans g.star).trans
    (covariantExteriorBridge PoleModel 2)

/-- The conjugated star and its inverse are continuous at this fixed scale. -/
def PoleFibreScale.formStar (g : PoleFibreScale) : PoleTwoForm ≃L[ℝ] PoleTwoForm := by
  letI : FiniteDimensional ℝ PoleTwoForm :=
    FiniteDimensional.of_surjective (covariantExteriorBridge PoleModel 2).toLinearMap
      (covariantExteriorBridge PoleModel 2).surjective
  exact g.formStarLinearEquiv.toContinuousLinearEquiv

theorem PoleFibreScale.formStar_bridge (g : PoleFibreScale) (η : CovariantPoleTensor) :
    g.formStar (covariantExteriorBridge PoleModel 2 η) =
      covariantExteriorBridge PoleModel 2 (g.star η) := by
  change covariantExteriorBridge PoleModel 2
    (g.star ((covariantExteriorBridge PoleModel 2).symm
      (covariantExteriorBridge PoleModel 2 η))) = _
  rw [LinearEquiv.symm_apply_apply]

/-- Smoothness in the two-form argument only, with the metric scale held fixed. -/
theorem PoleFibreScale.contDiff_formStar (g : PoleFibreScale) :
    ContDiff ℝ ∞ (g.formStar : PoleTwoForm → PoleTwoForm) :=
  g.formStar.toContinuousLinearMap.contDiff

/-- The negative algebraic residue is exactly the negative alternating-form fibre. -/
theorem PoleFibreScale.formStar_negative_iff (g : PoleFibreScale) (η : CovariantPoleTensor) :
    g.formStar (covariantExteriorBridge PoleModel 2 η) =
      -covariantExteriorBridge PoleModel 2 η ↔ η ∈ g.negativeResidue := by
  rw [g.formStar_bridge, ← map_neg, (covariantExteriorBridge PoleModel 2).injective.eq_iff,
    g.mem_negativeResidue]

/-- Fixed-scale Hodge naturality for the actual covariant pullback of forms.
The primitive metric condition is on the dual map, not on tangent bivectors. -/
theorem PoleFibreScale.formStar_pullback (g : PoleFibreScale)
    (A : PoleModel ≃L[ℝ] PoleModel)
    (hA : ∀ u v, g.dualMetric (A.toLinearEquiv.dualMap u)
      (A.toLinearEquiv.dualMap v) = g.dualMetric u v) (α : PoleTwoForm) :
    g.formStar (α.compContinuousLinearMap A.toContinuousLinearMap) =
      LinearMap.det A.toLinearMap •
        (g.formStar α).compContinuousLinearMap A.toContinuousLinearMap := by
  obtain ⟨η, rfl⟩ := (covariantExteriorBridge PoleModel 2).surjective α
  rw [← covariantExteriorBridge_pullback, g.formStar_bridge, g.formStar_bridge]
  have h := hodgeStar_map_det g.dualMetric g.nonsingular g.volume
    (by simp [PoleCovector, PoleModel]) A.toLinearEquiv.dualMap hA η
  change g.star (map 2 A.toLinearMap.dualMap η) =
    LinearMap.det A.toLinearMap.dualMap • map 2 A.toLinearMap.dualMap (g.star η) at h
  rw [LinearMap.det_dualMap] at h
  calc
    _ = covariantExteriorBridge PoleModel 2
        (LinearMap.det A.toLinearMap • map 2 A.toLinearMap.dualMap (g.star η)) :=
      congrArg (covariantExteriorBridge PoleModel 2) h
    _ = _ := by
      rw [map_smul]
      congr 1
      exact covariantExteriorBridge_pullback A.toContinuousLinearMap (g.star η)

/-- A negative determinant is used as an exact sign here, not merely an inequality. -/
theorem PoleFibreScale.formStar_pullback_negates_eigenvalue (g : PoleFibreScale)
    (A : PoleModel ≃L[ℝ] PoleModel)
    (hA : ∀ u v, g.dualMetric (A.toLinearEquiv.dualMap u)
      (A.toLinearEquiv.dualMap v) = g.dualMetric u v)
    (hdet : LinearMap.det A.toLinearMap = -1) (α : PoleTwoForm) (ε : ℝ)
    (hα : g.formStar α = ε • α) :
    g.formStar (α.compContinuousLinearMap A.toContinuousLinearMap) =
      (-ε) • α.compContinuousLinearMap A.toContinuousLinearMap := by
  rw [g.formStar_pullback A hA, hdet, hα]
  change (-1 : ℝ) • ((ContinuousAlternatingMap.compContinuousLinearMapₗ
    A.toContinuousLinearMap) (ε • α)) = _
  rw [map_smul, smul_smul, neg_one_mul]
  rfl

/-- Pullback on two-forms retains exactly two powers of a tangent scalar. -/
theorem poleTwoForm_pullback_smul (α : PoleTwoForm) (c : ℝ)
    (A : PoleModel →L[ℝ] PoleModel) :
    α.compContinuousLinearMap (c • A) = c ^ 2 • α.compContinuousLinearMap A := by
  ext v
  change α (fun i => c • A (v i)) = c ^ 2 • α (fun i => A (v i))
  simpa only [Fin.prod_univ_two, pow_two] using
    α.map_smul_univ (fun _ => c) (fun i => A (v i))

/-- The reflection factor in inversion exchanges the two fixed-scale chiralities,
provided its covector pullback preserves the supplied dual metric. -/
theorem PoleFibreScale.formStar_reflection (g : PoleFibreScale)
    {y : PoleModel} (hy : y ≠ 0)
    (hR : ∀ u v, g.dualMetric ((ℝ ∙ y)ᗮ.reflection.toLinearEquiv.dualMap u)
      ((ℝ ∙ y)ᗮ.reflection.toLinearEquiv.dualMap v) = g.dualMetric u v)
    (α : PoleTwoForm) :
    g.formStar (α.compContinuousLinearMap ((ℝ ∙ y)ᗮ.reflection : PoleModel →L[ℝ] PoleModel)) =
      -(g.formStar α).compContinuousLinearMap ((ℝ ∙ y)ᗮ.reflection : PoleModel →L[ℝ] PoleModel) := by
  have h := g.formStar_pullback (ℝ ∙ y)ᗮ.reflection.toContinuousLinearEquiv hR α
  change g.formStar (α.compContinuousLinearMap
    ((ℝ ∙ y)ᗮ.reflection : PoleModel →L[ℝ] PoleModel)) =
    LinearMap.det (ℝ ∙ y)ᗮ.reflection.toLinearMap •
      (g.formStar α).compContinuousLinearMap
        ((ℝ ∙ y)ᗮ.reflection : PoleModel →L[ℝ] PoleModel) at h
  rw [poleReflection_det hy] at h
  calc
    _ = (-1 : ℝ) • (g.formStar α).compContinuousLinearMap
        ((ℝ ∙ y)ᗮ.reflection : PoleModel →L[ℝ] PoleModel) := h
    _ = _ := by
      ext v
      change (-1 : ℝ) * _ = -_
      ring

/-- The full derivative retains its scale: two-form pullback has the factor
`((‖y‖²)⁻¹)²`, not the determinant of a metric isometry. -/
theorem poleTwoForm_pullback_inversion (α : PoleTwoForm) {y : PoleModel} (hy : y ≠ 0) :
    α.compContinuousLinearMap (fderiv ℝ poleInversion y) =
      ((‖y‖ ^ 2)⁻¹) ^ 2 •
        α.compContinuousLinearMap ((ℝ ∙ y)ᗮ.reflection : PoleModel →L[ℝ] PoleModel) := by
  rw [(hasFDerivAt_poleInversion hy).fderiv, poleTwoForm_pullback_smul]

/-- Conditional form-level chirality reversal for the actual inversion derivative
at the same pole and scale. The reflection metric condition remains explicit. -/
theorem PoleFibreScale.formStar_inversionDerivative (g : PoleFibreScale)
    {y : PoleModel} (hy : y ≠ 0)
    (hR : ∀ u v, g.dualMetric ((ℝ ∙ y)ᗮ.reflection.toLinearEquiv.dualMap u)
      ((ℝ ∙ y)ᗮ.reflection.toLinearEquiv.dualMap v) = g.dualMetric u v)
    (α : PoleTwoForm) :
    g.formStar (α.compContinuousLinearMap (fderiv ℝ poleInversion y)) =
      -(g.formStar α).compContinuousLinearMap (fderiv ℝ poleInversion y) := by
  rw [poleTwoForm_pullback_inversion α hy, map_smul, g.formStar_reflection hy hR,
    poleTwoForm_pullback_inversion (g.formStar α) hy, smul_neg]

end SmoothPoincare.MasterTwo
