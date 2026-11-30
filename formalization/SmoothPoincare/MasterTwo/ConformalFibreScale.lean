import SmoothPoincare.MasterTwo.PoleData
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.Tactic.Ring

/-! # Conformal change of the normalized covariant four-fibre

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The degree-two metric and the signed wedge functional acquire the same factor.
Their quotient gives the same Hodge star on the identical covariant fibre.
-/

noncomputable section

open Module exteriorPower

namespace SmoothPoincare.MasterTwo

/-- Rescaling a bilinear form multiplies its degree-`n` exterior metric by `c ^ n`. -/
theorem exteriorPower_bilinForm_smul {R V : Type*} [CommRing R] [AddCommGroup V]
    [Module R V] (B : LinearMap.BilinForm R V) (c : R) (n : ℕ) :
    (c • B).exteriorPower n = c ^ n • B.exteriorPower n := by
  classical
  refine linearMap_ext (AlternatingMap.ext fun v => ?_)
  refine linearMap_ext (AlternatingMap.ext fun w => ?_)
  simp only [LinearMap.compAlternatingMap_apply, LinearMap.smul_apply,
    LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply, map_apply_ιMulti,
    pairingDual_ιMulti_ιMulti, Function.comp_apply, smul_eq_mul]
  rw [show (Matrix.of fun i j => c * B (v j) (w i)) =
    c • (Matrix.of fun i j => B (v j) (w i)) by rfl, Matrix.det_smul, Fintype.card_fin]

private theorem poleCovector_finrank : finrank ℝ PoleCovector = 4 := by
  simp [PoleCovector, PoleModel]

private theorem conformal_top_factor (t : ℝ) :
    Real.exp (-(2 * t)) ^ finrank ℝ PoleCovector *
      (Real.exp (4 * t) * Real.exp (4 * t)) = 1 := by
  rw [poleCovector_finrank, ← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add]
  suffices (↑(4 : ℕ) : ℝ) * -(2 * t) + (4 * t + 4 * t) = 0 by rw [this, Real.exp_zero]
  push_cast
  ring

/-- The original signed unit volume and cometric in the tangent scale `exp (2*t)`. -/
def PoleFibreScale.conformal (s : PoleFibreScale) (t : ℝ) : PoleFibreScale where
  dualMetric := Real.exp (-(2 * t)) • s.dualMetric
  symmetric u v := by
    simp only [LinearMap.smul_apply, s.symmetric u v]
  positive u hu := by
    simpa only [LinearMap.smul_apply, smul_eq_mul] using
      mul_pos (Real.exp_pos (-(2 * t))) (s.positive u hu)
  nonsingular := by
    let e := LinearEquiv.smulOfNeZero ℝ (Module.Dual ℝ PoleCovector)
      (Real.exp (-(2 * t))) (Real.exp_ne_zero _)
    exact e.bijective.comp s.nonsingular
  volume := ((LinearEquiv.smulOfNeZero ℝ ℝ
    (Real.exp (4 * t)) (Real.exp_ne_zero _)).trans s.volume.symm).symm
  volume_unit := by
    have hvol : s.volume.symm (Real.exp (4 * t) • (1 : ℝ)) =
        Real.exp (4 * t) • s.volume.symm 1 := map_smul _ _ _
    change ((Real.exp (-(2 * t)) • s.dualMetric).exteriorPower (finrank ℝ PoleCovector))
      (s.volume.symm (Real.exp (4 * t) • (1 : ℝ)))
      (s.volume.symm (Real.exp (4 * t) • (1 : ℝ))) = 1
    rw [exteriorPower_bilinForm_smul, hvol]
    simp only [LinearMap.smul_apply, LinearMap.BilinForm.smul_left,
      LinearMap.BilinForm.smul_right, s.volume_unit, smul_eq_mul, mul_one, conformal_top_factor]

theorem PoleFibreScale.conformal_dualMetric (s : PoleFibreScale) (t : ℝ) :
    (s.conformal t).dualMetric = Real.exp (-(2 * t)) • s.dualMetric := rfl

/-- The signed volume functional acquires the reciprocal of the unit tensor factor. -/
theorem PoleFibreScale.conformal_volume (s : PoleFibreScale) (t : ℝ)
    (x : ⋀[ℝ]^(finrank ℝ PoleCovector) PoleCovector) :
    (s.conformal t).volume x = Real.exp (-(4 * t)) * s.volume x := by
  change (Real.exp (4 * t))⁻¹ * s.volume x = Real.exp (-(4 * t)) * s.volume x
  rw [Real.exp_neg]

theorem PoleFibreScale.conformal_unitVolume (s : PoleFibreScale) (t : ℝ) :
    (s.conformal t).volume.symm 1 = Real.exp (4 * t) • s.volume.symm 1 := by
  change s.volume.symm (Real.exp (4 * t) • (1 : ℝ)) = _
  exact map_smul _ _ _

/-- The conformal exponent for the metric on degree-`n` covariant tensors. -/
theorem PoleFibreScale.conformal_exteriorMetric (s : PoleFibreScale) (t : ℝ) (n : ℕ) :
    (s.conformal t).dualMetric.exteriorPower n =
      Real.exp (-(2 * (n : ℝ) * t)) • s.dualMetric.exteriorPower n := by
  rw [s.conformal_dualMetric, exteriorPower_bilinForm_smul, ← Real.exp_nat_mul]
  congr 2
  ring

private theorem cast_volume_scale {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    {n d : ℕ} (h : n = d) (vol : ⋀[R]^d V →ₗ[R] R) (c : R) :
    (h ▸ (c • vol) : ⋀[R]^n V →ₗ[R] R) = c • (h ▸ vol) := by
  subst d
  rfl

/-- The signed wedge pairing has exactly the same exponent as the degree-two metric. -/
theorem PoleFibreScale.conformal_wedgePairing (s : PoleFibreScale) (t : ℝ)
    (h : 2 + 2 = finrank ℝ PoleCovector) (x y : CovariantPoleTensor) :
    wedgePairing (s.conformal t).volume h x y =
      Real.exp (-(4 * t)) * wedgePairing s.volume h x y := by
  have hvol : (s.conformal t).volume.toLinearMap =
      Real.exp (-(4 * t)) • s.volume.toLinearMap := by
    apply LinearMap.ext
    intro z
    exact s.conformal_volume t z
  change (h ▸ (s.conformal t).volume.toLinearMap : ⋀[ℝ]^(2 + 2) PoleCovector →ₗ[ℝ] ℝ)
      (wedge ℝ PoleCovector 2 2 x y) =
    Real.exp (-(4 * t)) * (h ▸ s.volume.toLinearMap : ⋀[ℝ]^(2 + 2) PoleCovector →ₗ[ℝ] ℝ)
      (wedge ℝ PoleCovector 2 2 x y)
  rw [hvol, cast_volume_scale h, LinearMap.smul_apply, smul_eq_mul]

/-- On the identical covariant two-fibre, the two conformal factors cancel. -/
theorem PoleFibreScale.conformal_star (s : PoleFibreScale) (t : ℝ) :
    (s.conformal t).star = s.star := by
  apply LinearEquiv.ext
  intro x
  apply (s.dualMetric.bijective_exteriorPower 2 s.nonsingular).injective
  apply LinearMap.ext
  intro y
  apply mul_left_cancel₀ (Real.exp_ne_zero (-(4 * t)))
  have h : 2 + 2 = finrank ℝ PoleCovector := by rw [poleCovector_finrank]
  have hs (r : PoleFibreScale) : r.dualMetric.exteriorPower 2 (r.star x) =
      wedgePairing r.volume h x := by
    unfold PoleFibreScale.star
    rw [hodgeStar_apply]
    exact (LinearEquiv.ofBijective _
      (r.dualMetric.bijective_exteriorPower 2 r.nonsingular)).apply_symm_apply _
  have hmetric := s.conformal_exteriorMetric t 2
  norm_num at hmetric
  change (Real.exp (-(4 * t)) • s.dualMetric.exteriorPower 2) ((s.conformal t).star x) y = _
  rw [← hmetric, hs (s.conformal t), s.conformal_wedgePairing t h, hs s]

/-- The algebraic negative residue fibre is identical in both normalized scales. -/
theorem PoleFibreScale.conformal_negativeResidue (s : PoleFibreScale) (t : ℝ) :
    (s.conformal t).negativeResidue = s.negativeResidue := by
  simp only [PoleFibreScale.negativeResidue, s.conformal_star]

end SmoothPoincare.MasterTwo
