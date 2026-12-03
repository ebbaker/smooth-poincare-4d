import SmoothPoincare.QAF.TameMovingPrimitive
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-! # Uniform adapted coordinates at all interior centres

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The constant reference symplectic form tames the fixed structure on the full
closed ball. Its positivity supplies the lower distortion bound at every centre.
-/
noncomputable section
open Metric Set SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace ContDiff

namespace SmoothPoincare.QAF
namespace TameOrthogonalComplex
local notation "V" => PoleModel

/-- Change to frozen coordinates intertwining the centre's complex structure
with the reference structure. Its lower norm bound follows directly from taming. -/
def adapt (j : TameOrthogonalComplex) (K : V →L[ℝ] V) : V →L[ℝ] V :=
  ContinuousLinearMap.id ℝ V - j.I.comp K

theorem adapt_apply (j : TameOrthogonalComplex) (K : V →L[ℝ] V) (v : V) :
    j.adapt K v = v - j.I (K v) := rfl

theorem norm_le_adapt (j : TameOrthogonalComplex) (K : V →L[ℝ] V)
    (ht : ∀ v, 0 ≤ ⟪j.I v,K v⟫) (v : V) : ‖v‖ ≤ ‖j.adapt K v‖ := by
  have h := real_inner_le_norm v (j.adapt K v)
  rw [adapt_apply, inner_sub_right, real_inner_self_eq_norm_sq, j.skew] at h
  by_cases hv : v = 0
  · simp [hv]
  · by_contra! hn
    rw [adapt_apply] at hn
    nlinarith only [h, ht v, mul_pos (norm_pos_iff.mpr hv) (sub_pos.mpr hn)]


theorem adapt_intertwines (j : TameOrthogonalComplex) (K : V →L[ℝ] V)
    (hK : ∀ v, K (K v) = -v) (v : V) : j.adapt K (K v) = j.I (j.adapt K v) := by
  rw [adapt_apply, adapt_apply, map_sub, hK, j.sq, map_neg]
  abel

/-- Uniform distortion and changed-plane error. Both bounds refer to precisely
the same centre and plane in the original coordinates. -/
theorem exists_adapt_bounds (j : TameOrthogonalComplex) (J : V → V →L[ℝ] V) {R : ℝ}
    (hJ : ContDiffOn ℝ ∞ J (closedBall 0 R))
    (hsq : ∀ y ∈ closedBall 0 R, ∀ v, J y (J y v) = -v)
    (ht : ∀ y ∈ closedBall 0 R, ∀ v, 0 ≤ ⟪j.I v,J y v⟫) :
    ∃ M L : ℝ, 1 ≤ M ∧ 0 ≤ L ∧
      ∀ y ∈ closedBall 0 R, let P := j.adapt (J y)
        (∀ v, ‖v‖ ≤ ‖P v‖ ∧ ‖P v‖ ≤ M * ‖v‖) ∧
        ∀ x ∈ closedBall 0 R, ∀ v, ‖v‖ = 1 →
          ‖P (J x v) - j.I (P v)‖ ≤ L * ‖P (x-y)‖ := by
  obtain ⟨B,hB⟩ := (isCompact_closedBall (0 : V) R).exists_bound_of_continuousOn hJ.continuousOn
  obtain ⟨D,hD⟩ := hJ.exists_lipschitzOnWith (by simp) (convex_closedBall ..) (isCompact_closedBall ..)
  let M := 1 + max B 0
  have hM : 1 ≤ M := by dsimp [M]; linarith [le_max_right B 0]
  refine ⟨M,M*D,hM,mul_nonneg (by linarith) D.coe_nonneg,?_⟩
  have upper (y : V) (hy : y ∈ closedBall (0 : V) R) (v : V) :
      ‖j.adapt (J y) v‖ ≤ M * ‖v‖ := by
    calc
      _ ≤ ‖v‖ + ‖j.I (J y v)‖ := norm_sub_le ..
      _ ≤ ‖v‖ + max B 0 * ‖v‖ := by
        rw [j.norm_I]
        exact add_le_add_right ((J y).le_opNorm v |>.trans
          (mul_le_mul_of_nonneg_right ((hB y hy).trans (le_max_left ..)) (norm_nonneg _))) _
      _ = _ := by dsimp [M]; ring
  intro y hy
  refine ⟨fun v => ⟨j.norm_le_adapt _ (ht y hy) v, upper y hy v⟩, ?_⟩
  intro x hx v hv
  let P := j.adapt (J y)
  have hab : P (J y v) = j.I (P v) := j.adapt_intertwines _ (hsq y hy) v
  change ‖P (J x v) - j.I (P v)‖ ≤ _
  rw [← hab, ← map_sub]
  have hg := hD.dist_le_mul x hx y hy
  rw [dist_eq_norm, dist_eq_norm] at hg
  have hd := (J x - J y).le_opNorm v
  rw [hv,mul_one] at hd
  calc
    _ ≤ M * ‖J x v - J y v‖ := upper y hy _
    _ ≤ M * (D * ‖x-y‖) := mul_le_mul_of_nonneg_left (hd.trans hg) (by linarith)
    _ ≤ _ := by rw [← mul_assoc]; gcongr; exact j.norm_le_adapt _ (ht y hy) _

end TameOrthogonalComplex
end SmoothPoincare.QAF
