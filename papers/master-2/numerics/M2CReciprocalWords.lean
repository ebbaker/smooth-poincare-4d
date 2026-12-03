import Mathlib.Algebra.Group.Basic

namespace M2CReciprocalWords

variable {G : Type*} [g : Group G]

-- Use the direct inverse projection from the given group structure.
local instance : Inv G := g.toDivInvMonoid.toInv

/-- The signed meridian in the reciprocal guide. -/
def meridian (x y : G) : G := x⁻¹ * y ^ (2 : ℕ) * x * y ^ (-3 : ℤ)

/-- The first guide word before adding its meridian turns. -/
def longitude (x : G) : G := x ^ (-9 : ℤ)

private theorem conjugationMul (a b c : G) :
    a * (b * c) * a⁻¹ = (a * b * a⁻¹) * (a * c * a⁻¹) := by
  simp only [mul_assoc, inv_mul_cancel_left, -eq_self]
  rfl

private theorem conjugationComp (a b c : G) :
    (a * b) * c * (a * b)⁻¹ = a * (b * c * b⁻¹) * a⁻¹ := by
  simp only [mul_inv_rev, mul_assoc, -eq_self]
  rfl

private theorem conjugationPow (a b : G) (n : ℕ) :
    a * b ^ n * a⁻¹ = (a * b * a⁻¹) ^ n := by
  induction n with
  | zero => rw [pow_zero, pow_zero, mul_one, mul_inv_cancel]
  | succ n ih => rw [pow_succ, pow_succ, conjugationMul, ih]

private theorem relationPow (x y : G)
    (relation : y * x ^ (2 : ℕ) * y⁻¹ = x ^ (3 : ℕ)) (n : ℕ) :
    y * x ^ (2 * n) * y⁻¹ = x ^ (3 * n) := by
  rw [pow_mul, conjugationPow, relation, ← pow_mul]

private theorem powCommutesWithBase (x : G) (n : ℕ) : x ^ n * x = x * x ^ n := by
  calc
    _ = x ^ n * x ^ (1 : ℕ) := by rw [pow_one]
    _ = x ^ (1 : ℕ) * x ^ n := pow_mul_comm x n 1
    _ = _ := by rw [pow_one]

private theorem pow18MulNeg27 (x : G) : x ^ (18 : ℕ) * x ^ (-27 : ℤ) = longitude x := by
  unfold longitude
  rw [show x ^ (-27 : ℤ) = (x ^ (27 : ℕ))⁻¹ from zpow_negSucc x 26,
    show x ^ (-9 : ℤ) = (x ^ (9 : ℕ))⁻¹ from zpow_negSucc x 8,
    show x ^ (27 : ℕ) = x ^ (9 : ℕ) * x ^ (18 : ℕ) from pow_add x 9 18,
    mul_inv_rev, mul_inv_cancel_left]

private theorem powNeg27Mul18 (x : G) : x ^ (-27 : ℤ) * x ^ (18 : ℕ) = longitude x := by
  unfold longitude
  rw [show x ^ (-27 : ℤ) = (x ^ (27 : ℕ))⁻¹ from zpow_negSucc x 26,
    show x ^ (-9 : ℤ) = (x ^ (9 : ℕ))⁻¹ from zpow_negSucc x 8,
    show x ^ (27 : ℕ) = x ^ (18 : ℕ) * x ^ (9 : ℕ) from pow_add x 18 9,
    mul_inv_rev, inv_mul_cancel_right]

/-- Conjugation by the meridian sends the 27th power of `x` to its 18th power. -/
theorem meridianConjugation (x y : G)
    (relation : y * x ^ (2 : ℕ) * y⁻¹ = x ^ (3 : ℕ)) :
    meridian x y * x ^ (27 : ℕ) * (meridian x y)⁻¹ = x ^ (18 : ℕ) := by
  have step8 : y * x ^ (8 : ℕ) * y⁻¹ = x ^ (12 : ℕ) := relationPow x y relation 4
  have step12 : y * x ^ (12 : ℕ) * y⁻¹ = x ^ (18 : ℕ) := relationPow x y relation 6
  have step18 : y * x ^ (18 : ℕ) * y⁻¹ = x ^ (27 : ℕ) := relationPow x y relation 9
  have double : y ^ (2 : ℕ) * x ^ (8 : ℕ) * (y ^ (2 : ℕ))⁻¹ = x ^ (18 : ℕ) := by
    rw [pow_two, conjugationComp, step8, step12]
  have triple : y ^ (3 : ℕ) * x ^ (8 : ℕ) * (y ^ (3 : ℕ))⁻¹ = x ^ (27 : ℕ) := by
    rw [show y ^ (3 : ℕ) = y ^ (2 : ℕ) * y from pow_succ y 2,
      conjugationComp, step8]
    rw [pow_two, conjugationComp, step12, step18]
  have inverseTriple : y ^ (-3 : ℤ) * x ^ (27 : ℕ) * (y ^ (-3 : ℤ))⁻¹ = x ^ (8 : ℕ) := by
    rw [show y ^ (-3 : ℤ) = (y ^ (3 : ℕ))⁻¹ from zpow_negSucc y 2, ← triple]
    simp only [inv_inv, mul_assoc, inv_mul_cancel_left, inv_mul_cancel, mul_one, -eq_self]
    rfl
  have inner : x * x ^ (8 : ℕ) * x⁻¹ = x ^ (8 : ℕ) := by
    rw [← powCommutesWithBase x 8, mul_inv_cancel_right]
  unfold meridian
  simp only [conjugationComp, inverseTriple, inner, double, inv_inv, -eq_self]
  rw [mul_assoc, powCommutesWithBase x 18, inv_mul_cancel_left]

/-- The two opposite meridian factors in the specified order. -/
theorem longitudeFactorization (x y : G)
    (relation : y * x ^ (2 : ℕ) * y⁻¹ = x ^ (3 : ℕ)) :
    longitude x = meridian x y * (x ^ (27 : ℕ) * (meridian x y)⁻¹ * x ^ (-27 : ℤ)) := by
  calc
    _ = x ^ (18 : ℕ) * x ^ (-27 : ℤ) := (pow18MulNeg27 x).symm
    _ = (meridian x y * x ^ (27 : ℕ) * (meridian x y)⁻¹) * x ^ (-27 : ℤ) := by
      rw [meridianConjugation x y relation]
    _ = _ := by
      simp only [mul_assoc, -eq_self]
      rfl

/-- The positive single-turn word. -/
theorem longitudeMulMeridian (x y : G)
    (relation : y * x ^ (2 : ℕ) * y⁻¹ = x ^ (3 : ℕ)) :
    longitude x * meridian x y = x ^ (-27 : ℤ) * meridian x y * x ^ (27 : ℕ) := by
  calc
    _ = x ^ (-27 : ℤ) * x ^ (18 : ℕ) * meridian x y := by rw [powNeg27Mul18]
    _ = x ^ (-27 : ℤ) * (meridian x y * x ^ (27 : ℕ) * (meridian x y)⁻¹) *
        meridian x y := by rw [meridianConjugation x y relation]
    _ = _ := by
      simp only [mul_assoc, inv_mul_cancel, mul_one, -eq_self]
      rfl

/-- The negative single-turn word. -/
theorem longitudeMulMeridianInv (x y : G)
    (relation : y * x ^ (2 : ℕ) * y⁻¹ = x ^ (3 : ℕ)) :
    longitude x * (meridian x y)⁻¹ = x ^ (18 : ℕ) * (meridian x y)⁻¹ * x ^ (-18 : ℤ) := by
  have inverse : meridian x y * x ^ (-27 : ℤ) * (meridian x y)⁻¹ = x ^ (-18 : ℤ) := by
    calc
      _ = (meridian x y * x ^ (27 : ℕ) * (meridian x y)⁻¹)⁻¹ := by
        rw [show x ^ (-27 : ℤ) = (x ^ (27 : ℕ))⁻¹ from zpow_negSucc x 26]
        simp only [mul_inv_rev, inv_inv, mul_assoc, -eq_self]
        rfl
      _ = (x ^ (18 : ℕ))⁻¹ := congrArg Inv.inv (meridianConjugation x y relation)
      _ = _ := (zpow_negSucc x 17).symm
  calc
    _ = (x ^ (18 : ℕ) * x ^ (-27 : ℤ)) * (meridian x y)⁻¹ := by rw [pow18MulNeg27]
    _ = x ^ (18 : ℕ) * (meridian x y)⁻¹ *
        (meridian x y * x ^ (-27 : ℤ) * (meridian x y)⁻¹) := by
      simp only [mul_assoc, inv_mul_cancel_left, -eq_self]
      rfl
    _ = _ := by rw [inverse]

end M2CReciprocalWords

#print axioms M2CReciprocalWords.meridianConjugation
#print axioms M2CReciprocalWords.longitudeFactorization
#print axioms M2CReciprocalWords.longitudeMulMeridian
#print axioms M2CReciprocalWords.longitudeMulMeridianInv
