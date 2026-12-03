import SmoothPoincare.QAF.TameRadialLevi

/-! # Frozen complex lines and the moving-centre mass test

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
All inner products here are Euclidean in coordinates adapted at the moving centre.
-/

noncomputable section
open SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace

namespace SmoothPoincare.QAF

local notation "E" => PoleModel

/-- The frozen Euclidean Hermitian structure in adapted coordinates. -/
structure TameOrthogonalComplex where
  I : E →L[ℝ] E
  sq v : I (I v) = -v
  orth u v : ⟪I u, I v⟫ = ⟪u, v⟫

namespace TameOrthogonalComplex

theorem skew (j : TameOrthogonalComplex) (u v : E) : ⟪u, j.I v⟫ = -⟪j.I u, v⟫ := by
  have h := j.orth u (j.I v)
  rwa [j.sq, inner_neg_right, eq_comm] at h

theorem norm_I (j : TameOrthogonalComplex) (v : E) : ‖j.I v‖ = ‖v‖ := by
  have h := j.orth v v
  rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq] at h
  nlinarith [norm_nonneg (j.I v), norm_nonneg v]

theorem self_skew (j : TameOrthogonalComplex) (z : E) : ⟪z,j.I z⟫ = 0 := by
  have h := j.skew z z
  linarith [real_inner_comm (j.I z) z]

/-- The part of the Hermitian product transverse to the complex radial line,
multiplied by the squared radius. This definition is regular at the centre. -/
def transverse (j : TameOrthogonalComplex) (z u v : E) : ℝ :=
  ‖z‖ ^ 2 * ⟪u,v⟫ - ⟪z,u⟫ * ⟪z,v⟫ - ⟪j.I z,u⟫ * ⟪j.I z,v⟫

theorem transverse_nonneg (j : TameOrthogonalComplex) (z v : E) :
    0 ≤ j.transverse z v v := by
  let a := ⟪z,v⟫
  let b := ⟪j.I z,v⟫
  have h := real_inner_mul_inner_self_le (a • z + b • j.I z) v
  rw [inner_add_left, real_inner_smul_left, real_inner_smul_left] at h
  have hs : ⟪j.I z,z⟫ = 0 := (real_inner_comm _ _).trans (j.self_skew z)
  simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
    j.orth, j.self_skew, hs, mul_zero, add_zero, zero_add] at h
  change (a * a + b * b) * (a * a + b * b) ≤ _ at h
  rw [real_inner_self_eq_norm_sq z] at h
  unfold transverse
  change 0 ≤ ‖z‖ ^ 2 * ⟪v,v⟫ - a * a - b * b
  by_contra! hh
  have hnv : 0 ≤ ⟪v,v⟫ := real_inner_self_nonneg
  have hp : 0 < a*a+b*b := by nlinarith [mul_nonneg (sq_nonneg ‖z‖) hnv]
  nlinarith only [h, mul_pos hp (show 0 < (a*a+b*b)-‖z‖^2*⟪v,v⟫ by linarith)]

/-- Completing the transverse Hermitian square retains a *quadratic* loss. -/
theorem transverse_changed (j : TameOrthogonalComplex) (z a d : E) :
    -(‖z‖^2 * ‖d‖^2) / 4 ≤ j.transverse z a (a + d) := by
  have hp := j.transverse_nonneg z (a + (1/2 : ℝ) • d)
  simp only [transverse, inner_add_left, inner_add_right, real_inner_smul_left,
    real_inner_smul_right, real_inner_comm d a, real_inner_self_eq_norm_sq] at hp ⊢
  norm_num [norm_smul] at hp
  nlinarith only [hp, mul_self_nonneg ⟪z,d⟫, mul_self_nonneg ⟪j.I z,d⟫]

end TameOrthogonalComplex
end SmoothPoincare.QAF
