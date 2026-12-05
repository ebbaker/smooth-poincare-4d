import SmoothPoincare.Master3.RealTime.ChiralSpinRepresentation

/-! # Complex coordinates on the real half-spin model

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). F3-RTS-B02 successor packet at `4181028aab6d`, using
Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry `788efe978944`.
The issue specifies the bounded `gpt-6.2-sol` / ultra execution. For the
ordered quaternion basis `(1, i, j, k)`, write `q = z + j w` so that right
multiplication by `i` is complex scalar multiplication on both coordinates.
-/

set_option autoImplicit false

noncomputable section

open Manifold InnerProductSpace
open scoped Quaternion Manifold ContDiff

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "F" => EuclideanSpace ℂ (Fin 2)

/-- The real isometry which writes `q = z + j w` in the section model. -/
def complexHalfSpinCoordinates : ℍ ≃ₗᵢ[ℝ] F where
  toFun q := WithLp.toLp 2 ![(⟨q.re, q.imI⟩ : ℂ), ⟨q.imJ, -q.imK⟩]
  invFun z := ⟨(z 0).re, (z 0).im, (z 1).re, -(z 1).im⟩
  left_inv q := by ext <;> simp
  right_inv z := by
    apply WithLp.ofLp_injective 2
    funext i
    fin_cases i <;> apply Complex.ext <;> simp
  map_add' q r := by
    apply WithLp.ofLp_injective 2
    funext i
    fin_cases i <;> apply Complex.ext <;> simp [add_comm]
  map_smul' a q := by
    apply WithLp.ofLp_injective 2
    funext i
    fin_cases i <;> apply Complex.ext <;> simp [smul_eq_mul, Complex.real_smul]
  norm_map' q := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two]
    change ‖(⟨q.re, q.imI⟩ : ℂ)‖ ^ 2 + ‖(⟨q.imJ, -q.imK⟩ : ℂ)‖ ^ 2 = ‖q‖ ^ 2
    rw [Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply,
      pow_two ‖q‖, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
    change q.re * q.re + q.imI * q.imI + (q.imJ * q.imJ + -q.imK * -q.imK) = _
    ring

theorem complexHalfSpinCoordinates_apply (q : ℍ) :
    complexHalfSpinCoordinates q =
      WithLp.toLp 2 ![(⟨q.re, q.imI⟩ : ℂ), ⟨q.imJ, -q.imK⟩] := rfl

theorem complexHalfSpinCoordinates_symm_apply (z : F) :
    complexHalfSpinCoordinates.symm z = (z 0 : ℍ) + axisJ * (z 1 : ℍ) := by
  change (⟨(z 0).re, (z 0).im, (z 1).re, -(z 1).im⟩ : ℍ) = _
  apply Quaternion.ext <;> simp [axisJ]

/-- The fixed right complex structure becomes multiplication by `Complex.I`. -/
theorem complexHalfSpinCoordinates_right_axisI (q : ℍ) :
    complexHalfSpinCoordinates (q * axisI) = Complex.I • complexHalfSpinCoordinates q := by
  apply WithLp.ofLp_injective 2
  funext i
  fin_cases i <;> apply Complex.ext <;>
    simp [complexHalfSpinCoordinates_apply, axisI, smul_eq_mul]

private def transportHalfSpinRepresentation (ρ : ContRepresentation ℝ SpinPair ℍ) :
    ContRepresentation ℝ SpinPair F :=
  let e := complexHalfSpinCoordinates.toContinuousLinearEquiv
  .ofMonoidHom (e.conjContinuousAlgEquiv.toMonoidHom.comp ρ.toMonoidHom)

/-- The positive half-spin representation on the literal complex section model. -/
def positiveComplexHalfSpinRepresentation : ContRepresentation ℝ SpinPair F :=
  transportHalfSpinRepresentation positiveHalfSpinRepresentation

/-- The negative half-spin representation on the literal complex section model. -/
def negativeComplexHalfSpinRepresentation : ContRepresentation ℝ SpinPair F :=
  transportHalfSpinRepresentation negativeHalfSpinRepresentation

theorem positiveComplexHalfSpinRepresentation_apply (p : SpinPair) (z : F) :
    positiveComplexHalfSpinRepresentation p z =
      complexHalfSpinCoordinates (positiveHalfSpinAction p (complexHalfSpinCoordinates.symm z)) :=
  rfl

theorem negativeComplexHalfSpinRepresentation_apply (p : SpinPair) (z : F) :
    negativeComplexHalfSpinRepresentation p z =
      complexHalfSpinCoordinates (negativeHalfSpinAction p (complexHalfSpinCoordinates.symm z)) :=
  rfl

private theorem contMDiff_transportHalfSpinRepresentation {n : ℕ∞ω}
    {ρ : ContRepresentation ℝ SpinPair ℍ}
    (hρ : ContMDiff spinPairModel 𝓘(ℝ, ℍ →L[ℝ] ℍ) n (fun p => ρ p)) :
    ContMDiff spinPairModel 𝓘(ℝ, F →L[ℝ] F) n (fun p => transportHalfSpinRepresentation ρ p) := by
  let e := complexHalfSpinCoordinates.toContinuousLinearEquiv
  exact (e.arrowCongr e).toContinuousLinearMap.contMDiff.comp hρ

theorem contMDiff_positiveComplexHalfSpinRepresentation {n : ℕ∞ω} :
    ContMDiff spinPairModel 𝓘(ℝ, F →L[ℝ] F) n (fun p => positiveComplexHalfSpinRepresentation p) :=
  contMDiff_transportHalfSpinRepresentation contMDiff_positiveHalfSpinRepresentation

theorem contMDiff_negativeComplexHalfSpinRepresentation {n : ℕ∞ω} :
    ContMDiff spinPairModel 𝓘(ℝ, F →L[ℝ] F) n (fun p => negativeComplexHalfSpinRepresentation p) :=
  contMDiff_transportHalfSpinRepresentation contMDiff_negativeHalfSpinRepresentation

private theorem transportHalfSpinRepresentation_inner {ρ : ContRepresentation ℝ SpinPair ℍ}
    (hρ : ∀ p z w, inner ℝ (ρ p z) (ρ p w) = inner ℝ z w) (p : SpinPair) (z w : F) :
    inner ℝ (transportHalfSpinRepresentation ρ p z) (transportHalfSpinRepresentation ρ p w) =
      inner ℝ z w := by
  let e := complexHalfSpinCoordinates
  change inner ℝ (e (ρ p (e.symm z))) (e (ρ p (e.symm w))) = inner ℝ z w
  rw [e.inner_map_map, hρ]
  exact e.symm.inner_map_map z w

theorem positiveComplexHalfSpinRepresentation_inner (p : SpinPair) (z w : F) :
    inner ℝ (positiveComplexHalfSpinRepresentation p z) (positiveComplexHalfSpinRepresentation p w) =
      inner ℝ z w :=
  transportHalfSpinRepresentation_inner positiveHalfSpinRepresentation_inner p z w

theorem negativeComplexHalfSpinRepresentation_inner (p : SpinPair) (z w : F) :
    inner ℝ (negativeComplexHalfSpinRepresentation p z) (negativeComplexHalfSpinRepresentation p w) =
      inner ℝ z w :=
  transportHalfSpinRepresentation_inner negativeHalfSpinRepresentation_inner p z w

private theorem transportHalfSpinRepresentation_complex_smul
    {ρ : ContRepresentation ℝ SpinPair ℍ}
    (hρ : ∀ p q, ρ p (q * axisI) = ρ p q * axisI) (p : SpinPair) (c : ℂ) (z : F) :
    transportHalfSpinRepresentation ρ p (c • z) = c • transportHalfSpinRepresentation ρ p z := by
  let e := complexHalfSpinCoordinates
  let A := transportHalfSpinRepresentation ρ p
  have hI (w : F) : A (Complex.I • w) = Complex.I • A w := by
    have hw : e (e.symm w * axisI) = Complex.I • w := by
      rw [complexHalfSpinCoordinates_right_axisI, e.apply_symm_apply]
    change e (ρ p (e.symm (Complex.I • w))) = Complex.I • e (ρ p (e.symm w))
    rw [← hw, e.symm_apply_apply, hρ, complexHalfSpinCoordinates_right_axisI]
  have hreal (r : ℝ) (w : F) : (r : ℂ) • w = r • w := algebraMap_smul ℂ r w
  change A (c • z) = c • A z
  rw [← Complex.re_add_im c]
  simp only [add_smul, mul_smul, hreal, map_add, map_smul, hI]

/-- The positive transported action is linear for the section model's actual complex scalars. -/
theorem positiveComplexHalfSpinRepresentation_complex_smul (p : SpinPair) (c : ℂ) (z : F) :
    positiveComplexHalfSpinRepresentation p (c • z) = c • positiveComplexHalfSpinRepresentation p z :=
  transportHalfSpinRepresentation_complex_smul (fun p z => positiveHalfSpinAction_right_mul p z _) p c z

/-- The negative transported action is linear for the section model's actual complex scalars. -/
theorem negativeComplexHalfSpinRepresentation_complex_smul (p : SpinPair) (c : ℂ) (z : F) :
    negativeComplexHalfSpinRepresentation p (c • z) = c • negativeComplexHalfSpinRepresentation p z :=
  transportHalfSpinRepresentation_complex_smul (fun p z => negativeHalfSpinAction_right_mul p z _) p c z

private theorem complex_inner_of_real_inner (A : F →L[ℝ] F)
    (hsmul : ∀ (c : ℂ) z, A (c • z) = c • A z)
    (hinner : ∀ z w, inner ℝ (A z) (A w) = inner ℝ z w) (z w : F) :
    inner ℂ (A z) (A w) = inner ℂ z w := by
  let L : F →ₗ[ℂ] F :=
    { toFun := A
      map_add' := A.map_add
      map_smul' := hsmul }
  have hnorm : ∀ u, ‖L u‖ = ‖u‖ := (LinearMap.norm_map_iff_inner_map_map A).mpr hinner
  exact (LinearMap.norm_map_iff_inner_map_map L).mp hnorm z w

/-- The positive action preserves the complex Hermitian inner product. -/
theorem positiveComplexHalfSpinRepresentation_complex_inner (p : SpinPair) (z w : F) :
    inner ℂ (positiveComplexHalfSpinRepresentation p z) (positiveComplexHalfSpinRepresentation p w) =
      inner ℂ z w :=
  complex_inner_of_real_inner (positiveComplexHalfSpinRepresentation p)
    (positiveComplexHalfSpinRepresentation_complex_smul p) (positiveComplexHalfSpinRepresentation_inner p) z w

/-- The negative action preserves the complex Hermitian inner product. -/
theorem negativeComplexHalfSpinRepresentation_complex_inner (p : SpinPair) (z w : F) :
    inner ℂ (negativeComplexHalfSpinRepresentation p z) (negativeComplexHalfSpinRepresentation p w) =
      inner ℂ z w :=
  complex_inner_of_real_inner (negativeComplexHalfSpinRepresentation p)
    (negativeComplexHalfSpinRepresentation_complex_smul p) (negativeComplexHalfSpinRepresentation_inner p) z w

end SmoothPoincare.Master3.RealTime
