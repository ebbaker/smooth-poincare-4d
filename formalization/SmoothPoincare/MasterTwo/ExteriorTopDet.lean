import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring

/-! # The determinant action on top covariant exterior powers

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The volume functional is arbitrary; no orientation sign is silently supplied.
-/

noncomputable section
open Module exteriorPower

namespace SmoothPoincare.MasterTwo

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]

/-- Every volume functional evaluates top exterior transport by the determinant. -/
theorem volume_map_top_eq_det
    (vol : ⋀[ℝ]^(finrank ℝ V) V →ₗ[ℝ] ℝ) (A : V →ₗ[ℝ] V)
    (ξ : ⋀[ℝ]^(finrank ℝ V) V) :
    vol (exteriorPower.map (finrank ℝ V) A ξ) = LinearMap.det A * vol ξ := by
  let φ : V [⋀^Fin (finrank ℝ V)]→ₗ[ℝ] ℝ :=
    vol.compAlternatingMap (ιMulti ℝ (finrank ℝ V))
  let b := Module.finBasis ℝ V
  have hφ : φ = φ b • b.det := φ.eq_smul_basis_det b
  have hlin : vol.comp (exteriorPower.map (finrank ℝ V) A) =
      (LinearMap.det A) • vol := by
    apply exteriorPower.linearMap_ext
    apply AlternatingMap.ext
    intro v
    change vol (exteriorPower.map _ A (ιMulti ℝ _ v)) =
      LinearMap.det A * vol (ιMulti ℝ _ v)
    rw [exteriorPower.map_apply_ιMulti]
    change φ (A ∘ v) = LinearMap.det A * φ v
    rw [hφ]
    simp only [AlternatingMap.smul_apply, smul_eq_mul, b.det_comp]
    ring
  exact DFunLike.congr_fun hlin ξ

end SmoothPoincare.MasterTwo
