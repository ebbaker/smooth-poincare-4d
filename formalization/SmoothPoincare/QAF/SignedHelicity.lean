import DifferentialGeometry.Tensor.Exterior.Leibniz

/-! # Aperture comparison and the signed helicity integrand

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
The signed integral consequence takes the Stokes identity on the physical
compact region and its boundary components as supplied data.
-/

open DifferentialGeometry
open scoped Manifold ContDiff

namespace SmoothPoincare.QAF

/-- The two aperture measurements bound a common scale from below.
The real inequality holds for all (k,u). -/
theorem apertureDistortionLowerBound (k u : ℝ) :
    (k ^ 2 - 1) / (k ^ 2 + 1) ≤ max |u - 1| |k ^ 2 * u - 1| := by
  let e := max |u - 1| |k ^ 2 * u - 1|
  have hnegative : -(u - 1) ≤ e := (neg_le_abs _).trans (le_max_left _ _)
  have hpositive : k ^ 2 * u - 1 ≤ e := (le_abs_self _).trans (le_max_right _ _)
  have hproduct := mul_le_mul_of_nonneg_left hnegative (sq_nonneg k)
  change (k ^ 2 - 1) / (k ^ 2 + 1) ≤ e
  rw [div_le_iff₀ (by positivity : 0 < k ^ 2 + 1)]
  calc
    k ^ 2 - 1 = (k ^ 2 * u - 1) + k ^ 2 * (-(u - 1)) := by ring
    _ ≤ e + k ^ 2 * e := add_le_add hpositive hproduct
    _ = e * (k ^ 2 + 1) := by ring

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

/-- The exterior derivative of the helicity integrand is the curvature square. -/
theorem exteriorDerivative_helicity (A : DifferentialForm I M 1) :
    (DifferentialForm.wedge A A.exteriorDerivative).exteriorDerivative =
      DifferentialForm.wedge A.exteriorDerivative A.exteriorDerivative := by
  have h := DifferentialForm.exteriorDerivative_wedge A A.exteriorDerivative
  have hflip : Fin.finAddFlipAssoc (m := 1) (p := 1) (n := 2) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  rw [hflip, DifferentialForm.reindex_refl] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 4)) _ = _ at h
  rw [DifferentialForm.reindex_refl, DifferentialForm.exteriorDerivative_sq] at h
  have hzero : DifferentialForm.wedge A (0 : DifferentialForm I M 3) = 0 := by
    apply ContMDiffSection.ext
    intro x
    change ContinuousAlternatingMap.wedgeProduct (A x) 0 (ContinuousLinearMap.mul ℝ ℝ) = 0
    rw [← ContinuousAlternatingMap.wedge_productL_apply, map_zero]
  rw [hzero, smul_zero, add_zero] at h
  exact h

/-- The flux budget for the same primitive, given Stokes on the actual compact
side with outer boundary sign positive and inner boundary sign negative. -/
theorem helicity_eq_outerFlux_sub_volume_of_signedStokes (A : DifferentialForm I M 1)
    (integralK : DifferentialForm I M 4 → ℝ)
    (integralOuter integralInner : DifferentialForm I M 3 → ℝ) {Φ : ℝ}
    (hStokes : integralK (DifferentialForm.wedge A A.exteriorDerivative).exteriorDerivative =
      integralOuter (DifferentialForm.wedge A A.exteriorDerivative) -
        integralInner (DifferentialForm.wedge A A.exteriorDerivative))
    (hOuter : integralOuter (DifferentialForm.wedge A A.exteriorDerivative) = Φ) :
    integralInner (DifferentialForm.wedge A A.exteriorDerivative) =
      Φ - integralK (DifferentialForm.wedge A.exteriorDerivative A.exteriorDerivative) := by
  rw [exteriorDerivative_helicity, hOuter] at hStokes
  linarith

end SmoothPoincare.QAF
