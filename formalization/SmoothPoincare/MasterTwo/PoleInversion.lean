import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.Geometry.Manifold.Diffeomorph
import Mathlib.Tactic

/-! # The local inversion calculation at the original marked pole

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
This is a Euclidean coordinate calculation, not the global recognition theorem.
Unit inversion is assigned the value zero at zero by mathlib; the conjugated
similarity, unlike inversion itself, is smooth there.
-/

noncomputable section
open EuclideanGeometry Manifold
open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Unit inversion in a Euclidean normal coordinate, with value zero at the origin. -/
def poleInversion (x : E) : E := inversion 0 1 x

theorem poleInversion_eq (x : E) : poleInversion x = (‖x‖ ^ 2)⁻¹ • x := by
  simp [poleInversion, inversion]

@[simp] theorem poleInversion_involutive (x : E) :
    poleInversion (poleInversion x) = x :=
  inversion_inversion 0 (by norm_num) x

theorem poleInversion_orthogonal (Q : E ≃ₗᵢ[ℝ] E) (x : E) :
    poleInversion (Q x) = Q (poleInversion x) := by
  simp [poleInversion_eq]

theorem poleInversion_smul (s : ℝ) (x : E) :
    poleInversion (s • x) = s⁻¹ • poleInversion x := by
  by_cases hs : s = 0
  · simp [hs, poleInversion_eq]
  rw [poleInversion_eq, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
    mul_inv_rev, smul_smul, poleInversion_eq, smul_smul]
  congr 1
  field_simp

/-- The exact compact-coordinate map induced by the tail similarity `x ↦ s • Q x`. -/
theorem poleInversion_similarity (s : ℝ) (Q : E ≃ₗᵢ[ℝ] E) (y : E) :
    poleInversion (s • Q (poleInversion y)) = s⁻¹ • Q y := by
  rw [poleInversion_smul, poleInversion_orthogonal, poleInversion_involutive]

theorem hasFDerivAt_poleInversion {y : E} (hy : y ≠ 0) :
    HasFDerivAt poleInversion
      ((‖y‖ ^ 2)⁻¹ • ((ℝ ∙ y)ᗮ.reflection : E →L[ℝ] E)) y := by
  unfold poleInversion
  simpa [div_pow] using
    (hasFDerivAt_inversion (c := (0 : E)) (R := 1) hy)

/-- The reflection in the inversion derivative reverses orientation. -/
theorem poleReflection_det [FiniteDimensional ℝ E] {y : E} (hy : y ≠ 0) :
    LinearMap.det (ℝ ∙ y)ᗮ.reflection.toLinearMap = -1 := by
  rw [Submodule.det_reflection, Submodule.orthogonal_orthogonal,
    finrank_span_singleton hy]
  norm_num

/-- The actual derivative of inversion has negative determinant. This is the
orientation reversal needed before identifying the two Hodge chiralities. -/
theorem det_fderiv_poleInversion_neg [FiniteDimensional ℝ E]
    {y : E} (hy : y ≠ 0) :
    LinearMap.det (fderiv ℝ poleInversion y).toLinearMap < 0 := by
  rw [(hasFDerivAt_poleInversion hy).fderiv]
  change LinearMap.det ((‖y‖ ^ 2)⁻¹ • (ℝ ∙ y)ᗮ.reflection.toLinearMap) < 0
  rw [LinearMap.det_smul, poleReflection_det hy]
  have h : 0 < (‖y‖ ^ 2)⁻¹ := inv_pos.mpr (pow_pos (norm_pos_iff.mpr hy) 2)
  simpa only [mul_neg_one, neg_lt_zero] using pow_pos h (Module.finrank ℝ E)

/-- The compact-coordinate continuation is an actual smooth diffeomorphism,
including the origin. Its inverse is smooth by construction. -/
def poleSimilarityExtension (s : ℝ) (hs : s ≠ 0) (Q : E ≃ₗᵢ[ℝ] E) :
    E ≃ₘ[ℝ] E where
  toEquiv :=
    { toFun := fun y => s⁻¹ • Q y
      invFun := fun z => s • Q.symm z
      left_inv := by intro y; simp [hs, smul_smul]
      right_inv := by intro z; simp [hs, smul_smul] }
  contMDiff_toFun := ((Q.toContinuousLinearEquiv.toContinuousLinearMap.contDiff).const_smul _).contMDiff
  contMDiff_invFun := ((Q.symm.toContinuousLinearEquiv.toContinuousLinearMap.contDiff).const_smul _).contMDiff

@[simp] theorem poleSimilarityExtension_apply (s : ℝ) (hs : s ≠ 0)
    (Q : E ≃ₗᵢ[ℝ] E) (y : E) :
    poleSimilarityExtension s hs Q y = s⁻¹ • Q y := rfl

theorem poleSimilarityExtension_agrees (s : ℝ) (hs : s ≠ 0)
    (Q : E ≃ₗᵢ[ℝ] E) (y : E) :
    poleSimilarityExtension s hs Q y =
      poleInversion (s • Q (poleInversion y)) :=
  (poleInversion_similarity s Q y).symm

end SmoothPoincare.MasterTwo
