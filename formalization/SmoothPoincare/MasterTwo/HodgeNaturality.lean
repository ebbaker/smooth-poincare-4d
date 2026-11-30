import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.ExteriorPower.HodgeStar
import SmoothPoincare.MasterTwo.ExteriorTopDet

/-! # Naturality of the algebraic Hodge star on covariant two-tensors -/

noncomputable section

open Module
open exteriorPower

namespace SmoothPoincare.MasterTwo

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- An isometry of a bilinear form preserves its induced form on any exterior power. -/
theorem exteriorPower_bilinForm_map_eq (B : LinearMap.BilinForm ℝ V) (n : ℕ)
    (f : V →ₗ[ℝ] V) (hf : ∀ u v, B (f u) (f v) = B u v) (x y : ⋀[ℝ]^n V) :
    B.exteriorPower n (map n f x) (map n f y) = B.exteriorPower n x y := by
  have h : ((B.exteriorPower n).comp (map n f)).compl₂ (map n f) = B.exteriorPower n := by
    refine linearMap_ext (AlternatingMap.ext fun u => ?_)
    refine linearMap_ext (AlternatingMap.ext fun v => ?_)
    simp only [LinearMap.compAlternatingMap_apply, LinearMap.compl₂_apply, LinearMap.comp_apply,
      LinearMap.BilinForm.exteriorPower, map_apply_ιMulti, pairingDual_ιMulti_ιMulti,
      Function.comp_apply, hf]
  exact DFunLike.congr_fun (DFunLike.congr_fun h x) y

/-- The induced exterior-power maps intertwine the wedge product. -/
theorem exteriorPower_wedge_map (f : V →ₗ[ℝ] V) {k l : ℕ} (x : ⋀[ℝ]^k V) (y : ⋀[ℝ]^l V) :
    map (k + l) f (wedge ℝ V k l x y) = wedge ℝ V k l (map k f x) (map l f y) := by
  apply Subtype.ext
  simp only [coe_map, DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul, map_mul]

private theorem exteriorPower_cast_volume_map {n d : ℕ} (h : n = d)
    (vol : ⋀[ℝ]^d V →ₗ[ℝ] ℝ) (f : V →ₗ[ℝ] V) (σ : ℝ)
    (hvol : ∀ ξ, vol (map d f ξ) = σ * vol ξ) (x : ⋀[ℝ]^n V) :
    (h ▸ vol : ⋀[ℝ]^n V →ₗ[ℝ] ℝ) (map n f x) = σ * (h ▸ vol : ⋀[ℝ]^n V →ₗ[ℝ] ℝ) x := by
  subst d
  exact hvol x

/-- A scalar transformation of the top volume induces the same scalar on wedge pairings. -/
theorem exteriorPower_wedgePairing_map (vol : ⋀[ℝ]^(finrank ℝ V) V ≃ₗ[ℝ] ℝ) {k l : ℕ}
    (hkl : k + l = finrank ℝ V) (f : V →ₗ[ℝ] V) (σ : ℝ)
    (hvol : ∀ ξ, vol (map (finrank ℝ V) f ξ) = σ * vol ξ) (x : ⋀[ℝ]^k V) (y : ⋀[ℝ]^l V) :
    wedgePairing vol hkl (map k f x) (map l f y) = σ * wedgePairing vol hkl x y := by
  change (hkl ▸ vol.toLinearMap : ⋀[ℝ]^(k + l) V →ₗ[ℝ] ℝ)
      (wedge ℝ V k l (map k f x) (map l f y)) =
    σ * (hkl ▸ vol.toLinearMap : ⋀[ℝ]^(k + l) V →ₗ[ℝ] ℝ) (wedge ℝ V k l x y)
  rw [← exteriorPower_wedge_map]
  exact exteriorPower_cast_volume_map hkl vol.toLinearMap f σ hvol _

section MiddleDegree

variable [FiniteDimensional ℝ V]
variable (B : LinearMap.BilinForm ℝ V) (hB : Function.Bijective B)
variable (vol : ⋀[ℝ]^(finrank ℝ V) V ≃ₗ[ℝ] ℝ) (h22 : 2 + 2 = finrank ℝ V)
variable (L : V ≃ₗ[ℝ] V) (hL : ∀ u v, B (L u) (L v) = B u v)

private theorem hodgeStar_inducedPairing (η : ⋀[ℝ]^2 V) :
    B.exteriorPower 2 (hodgeStar B hB vol h22 η) = wedgePairing vol h22 η := by
  rw [hodgeStar_apply]
  exact (LinearEquiv.ofBijective _ (B.bijective_exteriorPower 2 hB)).apply_symm_apply _

include hL

/-- The actual middle-degree Hodge star is natural under a bilinear isometry,
with the scalar by which the isometry transforms the top volume. -/
theorem hodgeStar_map_of_volume (σ : ℝ)
    (hvol : ∀ ξ, vol (map (finrank ℝ V) L.toLinearMap ξ) = σ * vol ξ) (η : ⋀[ℝ]^2 V) :
    hodgeStar B hB vol h22 (map 2 L.toLinearMap η) =
      σ • map 2 L.toLinearMap (hodgeStar B hB vol h22 η) := by
  apply (B.bijective_exteriorPower 2 hB).injective
  apply LinearMap.ext
  intro y
  obtain ⟨x, rfl⟩ := (map_surjective (n := 2) L.surjective) y
  rw [hodgeStar_inducedPairing, exteriorPower_wedgePairing_map vol h22 _ σ hvol]
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
  rw [exteriorPower_bilinForm_map_eq B 2 L.toLinearMap hL,
    hodgeStar_inducedPairing]

/-- The middle-degree transformation factor is the determinant of the covector isometry. -/
theorem hodgeStar_map_det (η : ⋀[ℝ]^2 V) :
    hodgeStar B hB vol h22 (map 2 L.toLinearMap η) =
      LinearMap.det L.toLinearMap • map 2 L.toLinearMap (hodgeStar B hB vol h22 η) :=
  hodgeStar_map_of_volume B hB vol h22 L hL _ (volume_map_top_eq_det vol.toLinearMap _) η

/-- A volume-preserving isometry preserves each Hodge eigenspace. -/
theorem hodgeStar_map_preserves_eigenvalue
    (hvol : ∀ ξ, vol (map (finrank ℝ V) L.toLinearMap ξ) = vol ξ)
    (η : ⋀[ℝ]^2 V) (ε : ℝ) (hη : hodgeStar B hB vol h22 η = ε • η) :
    hodgeStar B hB vol h22 (map 2 L.toLinearMap η) = ε • map 2 L.toLinearMap η := by
  have h := hodgeStar_map_of_volume B hB vol h22 L hL 1 (by simpa using hvol) η
  rw [h, one_smul, hη, map_smul]

/-- A volume-reversing isometry exchanges the positive and negative Hodge eigenspaces. -/
theorem hodgeStar_map_negates_eigenvalue
    (hvol : ∀ ξ, vol (map (finrank ℝ V) L.toLinearMap ξ) = -vol ξ)
    (η : ⋀[ℝ]^2 V) (ε : ℝ) (hη : hodgeStar B hB vol h22 η = ε • η) :
    hodgeStar B hB vol h22 (map 2 L.toLinearMap η) = (-ε) • map 2 L.toLinearMap η := by
  have h := hodgeStar_map_of_volume B hB vol h22 L hL (-1) (by simpa using hvol) η
  rw [h, hη, map_smul, smul_smul, neg_one_mul]

end MiddleDegree

/-- The determinant of an isometry of a nonsingular bilinear form is `1` or `-1`. -/
theorem bilinForm_isometry_det_eq_one_or_neg_one [FiniteDimensional ℝ V]
    (B : LinearMap.BilinForm ℝ V) (hB : Function.Bijective B)
    (vol : ⋀[ℝ]^(finrank ℝ V) V ≃ₗ[ℝ] ℝ)
    (L : V ≃ₗ[ℝ] V) (hL : ∀ u v, B (L u) (L v) = B u v) :
    LinearMap.det L.toLinearMap = 1 ∨ LinearMap.det L.toLinearMap = -1 := by
  let y := vol.symm 1
  obtain ⟨x, hx⟩ := (B.bijective_exteriorPower (finrank ℝ V) hB).surjective vol.toLinearMap
  have hpair : B.exteriorPower (finrank ℝ V) x y = 1 := by
    rw [hx]
    simp [y]
  have htop (z : ⋀[ℝ]^(finrank ℝ V) V) :
      map (finrank ℝ V) L.toLinearMap z = LinearMap.det L.toLinearMap • z := by
    apply vol.injective
    calc
      _ = LinearMap.det L.toLinearMap * vol z := volume_map_top_eq_det vol.toLinearMap _ _
      _ = _ := by rw [map_smul, smul_eq_mul]
  have h := exteriorPower_bilinForm_map_eq B (finrank ℝ V) L.toLinearMap hL x y
  exact mul_self_eq_one_iff.mp <| by
    simpa only [htop, map_smul, LinearMap.smul_apply, smul_eq_mul, hpair, mul_one] using h

end SmoothPoincare.MasterTwo
