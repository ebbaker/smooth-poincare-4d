import Mathlib.Algebra.Module.Prod
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.FinCases

/-!
# Marked slope parity for Master 3

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
F3-FTK-E01 checks the lattice calculation in §4 of
`homotopy_four_spheres_by_cases.tex` (SHA-256 prefix `078c0232dd509cd5`)
against Lean `v4.35.0-rc3` and Mathlib `c55e6e786f49`.

Integral pairs are coordinates in the fixed ordered basis (meridian, longitude).
The following definitions model the boundary functional restricted to the parity
lattice and the arithmetic of its labels. Spin extension and the relative
diffeomorphisms of marked fillings require the geometric arguments of §4.
-/

set_option autoImplicit false

namespace SmoothPoincare.Master3

abbrev SlopeParity := ZMod 2 × ZMod 2

abbrev BoundaryFunctional := SlopeParity →ₗ[ZMod 2] ZMod 2

/-- Two distinct nonzero columns in the rank-two parity lattice. The nonzero
coefficient rows `(1, 0)`, `(0, 1)`, `(1, 1)` give the three possible dependence
relations. Two independent columns span this two-dimensional space. -/
def IsParityBasis (u v : SlopeParity) : Prop := u ≠ 0 ∧ v ≠ 0 ∧ u ≠ v

/-- The two-column basis test agrees with the nonvanishing determinant test. -/
theorem isParityBasis_iff_det_ne_zero (u v : SlopeParity) :
    IsParityBasis u v ↔ u.1 * v.2 - u.2 * v.1 ≠ 0 := by
  obtain ⟨x, y⟩ := u
  obtain ⟨z, t⟩ := v
  fin_cases x <;> fin_cases y <;> fin_cases z <;> fin_cases t <;>
    unfold IsParityBasis <;> decide

private theorem bit_eq_zero_or_one (x : ZMod 2) : x = 0 ∨ x = 1 := by
  fin_cases x
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem parity_add_self (u : SlopeParity) : u + u = 0 := by
  rw [← two_smul (ZMod 2), show (2 : ZMod 2) = 0 by decide, zero_smul]

theorem IsParityBasis.add_ne_zero {u v : SlopeParity} (h : IsParityBasis u v) : u + v ≠ 0 := by
  intro hSum
  have heq : u + v = u + u := hSum.trans (parity_add_self u).symm
  exact h.2.2 (add_left_cancel heq).symm

/-- A label is admissible when its columns both have boundary evaluation one. -/
def AdmissibleLabel (α : BoundaryFunctional) (w : SlopeParity) : Prop :=
  ∃ u v : SlopeParity, IsParityBasis u v ∧ u + v = w ∧ α u = 1 ∧ α v = 1

theorem admissibleLabel_ne_zero {α : BoundaryFunctional} {w : SlopeParity}
    (h : AdmissibleLabel α w) : w ≠ 0 := by
  obtain ⟨u, v, hBasis, rfl, -, -⟩ := h
  exact hBasis.add_ne_zero

/-- For a nonzero label, the finite criterion is the nonzero functional's kernel test. -/
theorem admissibleLabel_iff {α : BoundaryFunctional} {w : SlopeParity} (hw : w ≠ 0) :
    AdmissibleLabel α w ↔ α ≠ 0 ∧ α w = 0 := by
  constructor
  · rintro ⟨u, v, -, rfl, hu, hv⟩
    constructor
    · intro hα
      simp [hα] at hu
    · rw [map_add, hu, hv]
      decide
  · rintro ⟨hα, hKernel⟩
    have hNonzero : ∃ u, α u ≠ 0 := by
      by_contra! h
      exact hα (LinearMap.ext fun u => by simpa using h u)
    obtain ⟨u, hu⟩ := hNonzero
    have huOne : α u = 1 := (bit_eq_zero_or_one (α u)).resolve_left hu
    have hvOne : α (u + w) = 1 := by simp [huOne, hKernel]
    have hBasis : IsParityBasis u (u + w) := by
      refine ⟨?_, ?_, ?_⟩
      · intro hz
        simp [hz] at hu
      · intro hz
        simp [hz] at hvOne
      · intro heq
        exact hw (add_left_cancel (show u + w = u + 0 by simpa using heq.symm))
    exact ⟨u, u + w, hBasis, by rw [← add_assoc, parity_add_self, zero_add], huOne, hvOne⟩

theorem not_admissibleLabel_zeroFunctional (w : SlopeParity) : ¬ AdmissibleLabel 0 w := by
  intro h
  exact ((admissibleLabel_iff (admissibleLabel_ne_zero h)).mp h).1 rfl

theorem admissibleLabel_iff_nonzero {α : BoundaryFunctional} {w : SlopeParity} :
    AdmissibleLabel α w ↔ w ≠ 0 ∧ α ≠ 0 ∧ α w = 0 :=
  ⟨fun h => ⟨admissibleLabel_ne_zero h, (admissibleLabel_iff (admissibleLabel_ne_zero h)).mp h⟩,
    fun ⟨hw, h⟩ => (admissibleLabel_iff hw).mpr h⟩

/-- The coordinate functional evaluates as `p * x + q * y`. -/
def parityFunctional (p q : ZMod 2) : BoundaryFunctional :=
  p • LinearMap.fst (ZMod 2) (ZMod 2) (ZMod 2) + q • LinearMap.snd (ZMod 2) (ZMod 2) (ZMod 2)

@[simp] theorem parityFunctional_apply (p q : ZMod 2) (w : SlopeParity) :
    parityFunctional p q w = p * w.1 + q * w.2 := rfl

theorem parityFunctional_coordinates (α : BoundaryFunctional) :
    α = parityFunctional (α (1, 0)) (α (0, 1)) := by
  apply LinearMap.ext
  rintro ⟨x, y⟩
  have hxy : ((x, y) : SlopeParity) = x • ((1, 0) : SlopeParity) + y • ((0, 1) : SlopeParity) := by
    apply Prod.ext <;> simp
  calc
    α (x, y) = α (x • ((1, 0) : SlopeParity) + y • ((0, 1) : SlopeParity)) := congrArg α hxy
    _ = _ := by
      rw [map_add, map_smul, map_smul]
      simp [mul_comm]

theorem parityFunctional_eq_zero_iff (p q : ZMod 2) :
    parityFunctional p q = 0 ↔ p = 0 ∧ q = 0 := by
  constructor
  · intro h
    exact ⟨by simpa using DFunLike.congr_fun h (1, 0), by simpa using DFunLike.congr_fun h (0, 1)⟩
  · rintro ⟨rfl, rfl⟩
    exact LinearMap.ext fun w => by simp

/-- The complete table for the four functionals and three nonzero labels. -/
theorem admissibleLabel_coordinateTable (p q : ZMod 2) (w : SlopeParity) :
    AdmissibleLabel (parityFunctional p q) w ↔
      (p = 0 ∧ q = 1 ∧ w = (1, 0)) ∨
      (p = 1 ∧ q = 0 ∧ w = (0, 1)) ∨
      (p = 1 ∧ q = 1 ∧ w = (1, 1)) := by
  simp only [admissibleLabel_iff_nonzero, ne_eq, parityFunctional_eq_zero_iff, parityFunctional_apply]
  obtain ⟨x, y⟩ := w
  rcases bit_eq_zero_or_one p with rfl | rfl <;>
    rcases bit_eq_zero_or_one q with rfl | rfl <;>
    rcases bit_eq_zero_or_one x with rfl | rfl <;>
    rcases bit_eq_zero_or_one y with rfl | rfl <;> decide

theorem existsUnique_admissibleLabel {α : BoundaryFunctional} (hα : α ≠ 0) :
    ∃! w, AdmissibleLabel α w := by
  have hCoord := parityFunctional_coordinates α
  generalize α (1, 0) = p at hCoord
  generalize α (0, 1) = q at hCoord
  rw [hCoord] at hα ⊢
  simp only [ne_eq, parityFunctional_eq_zero_iff] at hα
  simp_rw [admissibleLabel_coordinateTable]
  rcases bit_eq_zero_or_one p with rfl | rfl <;> rcases bit_eq_zero_or_one q with rfl | rfl <;>
    simp_all

/-- Reduction of integral slope coordinates in the ordered (meridian, longitude) basis. -/
def reduceSlope : (ℤ × ℤ) →+ SlopeParity where
  toFun κ := ((κ.1 : ZMod 2), (κ.2 : ZMod 2))
  map_zero' := by simp
  map_add' κ ℓ := by apply Prod.ext <;> simp

def integralSlopeDet (κ ℓ : ℤ × ℤ) : ℤ := κ.1 * ℓ.2 - κ.2 * ℓ.1

theorem isParityBasis_reduce_of_det {κ ℓ : ℤ × ℤ}
    (h : integralSlopeDet κ ℓ = 1 ∨ integralSlopeDet κ ℓ = -1) :
    IsParityBasis (reduceSlope κ) (reduceSlope ℓ) := by
  rw [isParityBasis_iff_det_ne_zero]
  have hCast : ((integralSlopeDet κ ℓ : ℤ) : ZMod 2) = 1 := by
    rcases h with h | h <;> rw [h] <;> decide
  change ((κ.1 : ZMod 2) * (ℓ.2 : ZMod 2) - (κ.2 : ZMod 2) * (ℓ.1 : ZMod 2)) ≠ 0
  rw [integralSlopeDet, Int.cast_sub, Int.cast_mul, Int.cast_mul] at hCast
  rw [hCast]
  exact one_ne_zero

/-- The sum of the two reduced integral columns. -/
def integralSlopeLabel (κ ℓ : ℤ × ℤ) : SlopeParity := reduceSlope κ + reduceSlope ℓ

theorem integralSlopeLabel_ne_zero_of_det {κ ℓ : ℤ × ℤ}
    (h : integralSlopeDet κ ℓ = 1 ∨ integralSlopeDet κ ℓ = -1) :
    integralSlopeLabel κ ℓ ≠ 0 := (isParityBasis_reduce_of_det h).add_ne_zero

theorem integralSlopeLabel_exchange (κ ℓ : ℤ × ℤ) :
    integralSlopeLabel ℓ κ = integralSlopeLabel κ ℓ := add_comm _ _

private theorem parity_neg (u : SlopeParity) : -u = u :=
  (eq_neg_of_add_eq_zero_left (parity_add_self u)).symm

theorem integralSlopeLabel_neg_left (κ ℓ : ℤ × ℤ) :
    integralSlopeLabel (-κ) ℓ = integralSlopeLabel κ ℓ := by
  simp [integralSlopeLabel, parity_neg]

theorem integralSlopeLabel_neg_right (κ ℓ : ℤ × ℤ) :
    integralSlopeLabel κ (-ℓ) = integralSlopeLabel κ ℓ := by
  simp [integralSlopeLabel, parity_neg]

private theorem reduceSlope_even_smul (k : ℤ) (κ : ℤ × ℤ) :
    reduceSlope ((2 * k) • κ) = 0 := by
  rw [map_zsmul, mul_zsmul, two_zsmul, parity_add_self]

theorem integralSlopeLabel_even_shear_left (k : ℤ) (κ ℓ : ℤ × ℤ) :
    integralSlopeLabel (κ + (2 * k) • ℓ) ℓ = integralSlopeLabel κ ℓ := by
  unfold integralSlopeLabel
  rw [map_add, reduceSlope_even_smul, add_zero]

theorem integralSlopeLabel_even_shear_right (k : ℤ) (κ ℓ : ℤ × ℤ) :
    integralSlopeLabel κ (ℓ + (2 * k) • κ) = integralSlopeLabel κ ℓ := by
  unfold integralSlopeLabel
  rw [map_add, reduceSlope_even_smul, add_zero]

end SmoothPoincare.Master3
