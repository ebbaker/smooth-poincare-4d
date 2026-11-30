import SmoothPoincare.MasterTwo.WeightedFlatSymbol
import SmoothPoincare.MasterTwo.CovariantExteriorBridge
import Mathlib.Tactic.FieldSimp

/-! # The exterior projection in the flat weighted symbol

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The six coordinates are the increasing pairs `01,02,03,12,13,23`.
The standard coordinate orientation is used for the star in this module.
Its positive space represents the geometric negative target on the inverted end.
-/

noncomputable section

open Matrix
open scoped BigOperators RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private abbrev TwoCoefficients := Fin 6 → ℝ

/-- The signed coefficient of the top wedge in the usual Cartesian orientation. -/
def flatCoordinateTopWedge (u v : Fin 6 → ℝ) : ℝ :=
  u 0 * v 5 - u 1 * v 4 + u 2 * v 3 + u 3 * v 2 - u 4 * v 1 + u 5 * v 0

/-- The Hodge action on the six increasing wedge coefficients. -/
def flatCoordinateStar : (Fin 6 → ℝ) →ₗ[ℝ] (Fin 6 → ℝ) where
  toFun u := ![u 5, -u 4, u 3, u 2, -u 1, u 0]
  map_add' u v := by
    funext i
    fin_cases i <;> simp [Pi.add_apply, add_comm]
  map_smul' c u := by
    funext i
    fin_cases i <;> simp [Pi.smul_apply, smul_eq_mul, mul_neg]

/-- The star obeys the defining top-wedge pairing for the Euclidean coefficient metric. -/
theorem flatCoordinateStar_wedge (u v : Fin 6 → ℝ) :
    u ⬝ᵥ flatCoordinateStar v = flatCoordinateTopWedge u v := by
  simp [dotProduct, Fin.sum_univ_succ, flatCoordinateStar, flatCoordinateTopWedge]
  ring

/-- In real Euclidean middle degree the coordinate star is an involution. -/
theorem flatCoordinateStar_star (u : Fin 6 → ℝ) :
    flatCoordinateStar (flatCoordinateStar u) = u := by
  funext i
  fin_cases i <;> simp [flatCoordinateStar]

/-- Projection to the usual coordinate-positive space of two-forms. -/
def flatCoordinatePositiveProjection (u : Fin 6 → ℝ) : Fin 6 → ℝ :=
  (2 : ℝ)⁻¹ • (u + flatCoordinateStar u)

theorem flatCoordinatePositiveProjection_positive (u : Fin 6 → ℝ) :
    flatCoordinateStar (flatCoordinatePositiveProjection u) = flatCoordinatePositiveProjection u := by
  rw [flatCoordinatePositiveProjection, map_smul, map_add, flatCoordinateStar_star, add_comm]

theorem flatCoordinatePositiveProjection_of_positive {u : Fin 6 → ℝ}
    (hu : flatCoordinateStar u = u) : flatCoordinatePositiveProjection u = u := by
  rw [flatCoordinatePositiveProjection, hu, ← two_smul ℝ u, smul_smul,
    inv_mul_cancel₀ (by norm_num : (2 : ℝ) ≠ 0), one_smul]

/-- The opposite coordinate chirality is in the kernel of the projection. -/
theorem flatCoordinatePositiveProjection_of_negative {u : Fin 6 → ℝ}
    (hu : flatCoordinateStar u = -u) : flatCoordinatePositiveProjection u = 0 := by
  simp [flatCoordinatePositiveProjection, hu]

private def flatPositiveRawBasis (j : Fin 3) : TwoCoefficients :=
  ![![1, 0, 0, 0, 0, 1], ![0, 1, 0, 0, -1, 0], ![0, 0, 1, 1, 0, 0]] j

/-- The normalized basis `(01+23, 02−13, 03+12)/√2` in increasing wedge coefficients. -/
def flatCoordinatePositiveBasis (j : Fin 3) : Fin 6 → ℝ :=
  (Real.sqrt 2)⁻¹ • flatPositiveRawBasis j

theorem flatCoordinatePositiveBasis_positive (j : Fin 3) :
    flatCoordinateStar (flatCoordinatePositiveBasis j) = flatCoordinatePositiveBasis j := by
  rw [flatCoordinatePositiveBasis, map_smul]
  congr 1
  funext i
  fin_cases j <;> fin_cases i <;> norm_num [flatCoordinateStar, flatPositiveRawBasis]

/-- Orthonormality in the actual Euclidean space of six increasing coefficients. -/
theorem flatCoordinatePositiveBasis_orthonormal :
    Orthonormal ℝ (fun j => WithLp.toLp 2 (flatCoordinatePositiveBasis j)) := by
  rw [orthonormal_iff_ite]
  intro i j
  rw [EuclideanSpace.inner_toLp_toLp]
  simp only [star_trivial, flatCoordinatePositiveBasis, smul_dotProduct, dotProduct_smul,
    smul_eq_mul, ← mul_assoc, ← pow_two]
  fin_cases i <;> fin_cases j <;> norm_num [flatPositiveRawBasis, dotProduct, Fin.sum_univ_succ]

/-- The three normalized vectors span the coordinate-positive eigenspace. -/
theorem flatCoordinatePositiveBasis_spans {u : Fin 6 → ℝ} (hu : flatCoordinateStar u = u) :
    ∃ c : Fin 3 → ℝ, (∑ j, c j • flatCoordinatePositiveBasis j) = u := by
  refine ⟨fun j => Real.sqrt 2 * ![u 0, u 1, u 2] j, ?_⟩
  have h3 : u 2 = u 3 := congrFun hu 3
  have h4 : -u 1 = u 4 := congrFun hu 4
  have h5 : u 0 = u 5 := congrFun hu 5
  have hscale := mul_inv_cancel₀ (Real.sqrt_ne_zero'.mpr (by norm_num : (0 : ℝ) < 2))
  have hcancel (v : ℝ) : Real.sqrt 2 * v * (Real.sqrt 2)⁻¹ = v := by
    rw [mul_right_comm, hscale, one_mul]
  simp only [flatCoordinatePositiveBasis, smul_smul, hcancel]
  funext k
  fin_cases k <;> simp [flatPositiveRawBasis, Fin.sum_univ_three] <;> linarith

/-- Components against the orthonormal positive coordinate basis. -/
def flatCoordinatePositiveComponents (u : Fin 6 → ℝ) : Fin 3 → ℝ :=
  fun j => flatCoordinatePositiveBasis j ⬝ᵥ u

private theorem flatPositiveRawBasis_dot (u : TwoCoefficients) (j : Fin 3) :
    flatPositiveRawBasis j ⬝ᵥ u = ![u 0 + u 5, u 1 - u 4, u 2 + u 3] j := by
  fin_cases j <;> simp [flatPositiveRawBasis, dotProduct, Fin.sum_univ_succ, sub_eq_add_neg]

private theorem flatPositiveRawBasis_dot_star (u : TwoCoefficients) (j : Fin 3) :
    flatPositiveRawBasis j ⬝ᵥ flatCoordinateStar u = flatPositiveRawBasis j ⬝ᵥ u := by
  rw [flatPositiveRawBasis_dot, flatPositiveRawBasis_dot]
  fin_cases j <;> simp [flatCoordinateStar, add_comm, sub_eq_add_neg]

/-- The `√2` in the operator cancels the normalization of the projected coordinates. -/
theorem flatCoordinatePositiveComponents_project (u : Fin 6 → ℝ) :
    flatCoordinatePositiveComponents (Real.sqrt 2 • flatCoordinatePositiveProjection u) =
      ![u 0 + u 5, u 1 - u 4, u 2 + u 3] := by
  funext j
  unfold flatCoordinatePositiveComponents flatCoordinatePositiveBasis flatCoordinatePositiveProjection
  rw [smul_dotProduct, dotProduct_smul, dotProduct_smul, dotProduct_add,
    flatPositiveRawBasis_dot_star, flatPositiveRawBasis_dot]
  simp only [smul_eq_mul]
  field_simp [Real.sqrt_ne_zero'.mpr (by norm_num : (0 : ℝ) < 2)]
  ring

/-- The six actual determinant coefficients of the decomposable wedge `ξ ∧ a`. -/
def flatCoordinateWedgeCoefficients (ξ a : Fin 4 → ℝ) : Fin 6 → ℝ :=
  ![ξ 0 * a 1 - ξ 1 * a 0, ξ 0 * a 2 - ξ 2 * a 0, ξ 0 * a 3 - ξ 3 * a 0,
    ξ 1 * a 2 - ξ 2 * a 1, ξ 1 * a 3 - ξ 3 * a 1, ξ 2 * a 3 - ξ 3 * a 2]

private abbrev flatCoordinateTangentBasis : Module.Basis (Fin 4) ℝ PoleModel :=
  (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis

/-- The physical covector on the standard Euclidean model with the given Cartesian entries. -/
def flatCoordinateCovector (ξ : Fin 4 → ℝ) : PoleCovector :=
  ∑ j, ξ j • flatCoordinateTangentBasis.dualBasis j

private theorem flatCoordinateCovector_basis (ξ : Fin 4 → ℝ) (j : Fin 4) :
    flatCoordinateCovector ξ (EuclideanSpace.single j 1) = ξ j := by
  calc
    _ = flatCoordinateCovector ξ (flatCoordinateTangentBasis j) := by simp
    _ = ξ j := by simp [flatCoordinateCovector]

private def flatIncreasingPair (k : Fin 6) : Fin 2 → Fin 4 :=
  ![![0, 1], ![0, 2], ![0, 3], ![1, 2], ![1, 3], ![2, 3]] k

private def flatExteriorWedgeBasis (k : Fin 6) : CovariantPoleTensor :=
  exteriorPower.ιMulti ℝ 2 (fun i => flatCoordinateTangentBasis.dualBasis (flatIncreasingPair k i))

/-- Decode increasing coefficients as the corresponding Cartesian exterior tensor. -/
def flatCoordinateExteriorTensor (u : Fin 6 → ℝ) : CovariantPoleTensor :=
  ∑ k, u k • flatExteriorWedgeBasis k

private def flatCoordinateVolume : (⋀[ℝ]^4 PoleCovector) →ₗ[ℝ] ℝ where
  toFun z := covariantExteriorBridge PoleModel 4 z flatCoordinateTangentBasis
  map_add' x y := by rw [map_add]; rfl
  map_smul' c x := by rw [map_smul]; rfl

private def flatExteriorTopPairing : LinearMap.BilinForm ℝ CovariantPoleTensor :=
  (exteriorPower.wedge ℝ PoleCovector 2 2).compr₂ flatCoordinateVolume

private theorem append_coordinatePairs (u v : Fin 2 → Fin 4) (k : Fin 4) :
    Fin.append u v k = ![u 0, u 1, v 0, v 1] k := by
  fin_cases k <;> rfl

private theorem flatExteriorWedge_append {k l : ℕ}
    (f : Fin k → PoleCovector) (g : Fin l → PoleCovector) :
    exteriorPower.wedge ℝ PoleCovector k l (exteriorPower.ιMulti ℝ k f)
      (exteriorPower.ιMulti ℝ l g) = exteriorPower.ιMulti ℝ (k + l) (Fin.append f g) := by
  apply Subtype.ext
  simp only [DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul, exteriorPower.ιMulti_apply_coe,
    ExteriorAlgebra.ιMulti_apply, List.ofFn_add, List.prod_append, Fin.append_left', Fin.append_right]

set_option maxHeartbeats 1000000 in
private theorem flatExteriorTopPairing_basis (i j : Fin 6) :
    flatExteriorTopPairing (flatExteriorWedgeBasis i) (flatExteriorWedgeBasis j) =
      flatCoordinateTopWedge (Pi.single i 1) (Pi.single j 1) := by
  let f (k : Fin 6) : Fin 2 → PoleCovector :=
    fun t => flatCoordinateTangentBasis.dualBasis (flatIncreasingPair k t)
  have hw : exteriorPower.wedge ℝ PoleCovector 2 2
      (flatExteriorWedgeBasis i) (flatExteriorWedgeBasis j) =
      exteriorPower.ιMulti ℝ 4 (Fin.append (f i) (f j)) := flatExteriorWedge_append (f i) (f j)
  change flatCoordinateVolume (exteriorPower.wedge ℝ PoleCovector 2 2
    (flatExteriorWedgeBasis i) (flatExteriorWedgeBasis j)) = _
  rw [hw]
  change covariantExteriorBridge PoleModel 4
    (exteriorPower.ιMulti ℝ 4 (Fin.append (f i) (f j))) flatCoordinateTangentBasis = _
  rw [covariantExteriorBridge_apply_ιMulti]
  have hcoord (r c : Fin 4) :
      Fin.append (f i) (f j) c (flatCoordinateTangentBasis r) =
        if r = Fin.append (flatIncreasingPair i) (flatIncreasingPair j) c then 1 else 0 := by
    fin_cases c <;> exact flatCoordinateTangentBasis.dualBasis_apply_self _ _
  simp_rw [hcoord]
  fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix_apply,
      Fin.succAbove, append_coordinatePairs, flatIncreasingPair, flatCoordinateTopWedge,
      Pi.single_apply]

/-- The signed top-wedge formula is evaluation of the actual exterior wedge in the
positive Cartesian frame. -/
theorem flatCoordinateTopWedge_eq_exterior (u v : Fin 6 → ℝ) :
    flatCoordinateTopWedge u v = covariantExteriorBridge PoleModel 4
      (exteriorPower.wedge ℝ PoleCovector 2 2
        (flatCoordinateExteriorTensor u) (flatCoordinateExteriorTensor v))
      (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis := by
  change flatCoordinateTopWedge u v =
    flatExteriorTopPairing (flatCoordinateExteriorTensor u) (flatCoordinateExteriorTensor v)
  have hleft (z : CovariantPoleTensor) : flatExteriorTopPairing (flatCoordinateExteriorTensor u) z =
      ∑ i, u i * flatExteriorTopPairing (flatExteriorWedgeBasis i) z := by
    change flatExteriorTopPairing.flip z (flatCoordinateExteriorTensor u) = _
    rw [flatCoordinateExteriorTensor, map_sum]
    simp [smul_eq_mul]
  have hright (i : Fin 6) : flatExteriorTopPairing (flatExteriorWedgeBasis i)
      (flatCoordinateExteriorTensor v) =
      ∑ j, v j * flatCoordinateTopWedge (Pi.single i 1) (Pi.single j 1) := by
    rw [flatCoordinateExteriorTensor, map_sum]
    simp [smul_eq_mul, flatExteriorTopPairing_basis]
  simp_rw [hleft, hright, Finset.mul_sum]
  simp [Fin.sum_univ_succ, flatCoordinateTopWedge, Pi.single_apply]
  ring

/-- Increasing evaluations of an actual continuous alternating form in the Cartesian frame. -/
def flatCoordinateFormCoefficients (β : PoleModel [⋀^Fin 2]→L[ℝ] ℝ) : Fin 6 → ℝ :=
  fun k => β (fun j => flatCoordinateTangentBasis (flatIncreasingPair k j))

/-- The numerical wedge agrees with the canonical exterior pairing of the actual covectors. -/
theorem flatCoordinateFormCoefficients_wedge (ξ a : Fin 4 → ℝ) :
    flatCoordinateFormCoefficients (covariantExteriorBridge PoleModel 2
      (exteriorPower.ιMulti ℝ 2 ![flatCoordinateCovector ξ, flatCoordinateCovector a])) =
      flatCoordinateWedgeCoefficients ξ a := by
  funext k
  rw [flatCoordinateFormCoefficients, covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two]
  fin_cases k <;>
    simp [flatCoordinateWedgeCoefficients, flatIncreasingPair, flatCoordinateCovector_basis] <;> ring

/-- The three nonscalar symbol slots are exactly the projected and normalized
coordinates of the wedge in the usual coordinate-positive fibre. -/
theorem flatWeightedSymbol_chiralSlots (ξ a : Fin 4 → ℝ) (j : Fin 3) :
    (flatWeightedSymbol ξ).mulVec a j.succ = flatCoordinatePositiveComponents
      (Real.sqrt 2 • flatCoordinatePositiveProjection (flatCoordinateWedgeCoefficients ξ a)) j := by
  rw [flatWeightedSymbol_mulVec, flatCoordinatePositiveComponents_project]
  fin_cases j <;> rfl

/-- All three chiral slots vanish on a wedge in the coordinate-negative space. -/
theorem flatWeightedSymbol_chiralSlots_of_negative (ξ a : Fin 4 → ℝ)
    (h : flatCoordinateStar (flatCoordinateWedgeCoefficients ξ a) =
      -flatCoordinateWedgeCoefficients ξ a) (j : Fin 3) :
    (flatWeightedSymbol ξ).mulVec a j.succ = 0 := by
  rw [flatWeightedSymbol_chiralSlots, flatCoordinatePositiveProjection_of_negative h, smul_zero]
  simp [flatCoordinatePositiveComponents]

end SmoothPoincare.MasterTwo
