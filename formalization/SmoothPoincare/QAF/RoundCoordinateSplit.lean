import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

/-! # A coordinate line in a round four-dimensional chart

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
The product on the source uses three-dimensional Euclidean volume first and
one-dimensional Lebesgue measure second.
-/

open MeasureTheory

namespace SmoothPoincare.QAF

local notation "E3" => EuclideanSpace ℝ (Fin 3)
local notation "E4" => EuclideanSpace ℝ (Fin 4)

/-- Insert the line parameter into coordinate `i`, keeping the other coordinates
in their original order. -/
def roundCoordInsert (i : Fin 4) (t : ℝ) (y : E3) : E4 :=
  WithLp.toLp 2 (i.insertNth t (fun j => y j))

@[simp] theorem roundCoordInsert_apply_same (i : Fin 4) (t : ℝ) (y : E3) :
    roundCoordInsert i t y i = t :=
  Fin.insertNth_apply_same (α := fun _ => ℝ) i t _

@[simp] theorem roundCoordInsert_apply_succAbove (i : Fin 4) (t : ℝ) (y : E3) (j : Fin 3) :
    roundCoordInsert i t y (i.succAbove j) = y j :=
  Fin.insertNth_apply_succAbove (α := fun _ => ℝ) i t _ j

theorem roundCoordInsert_norm_sq (i : Fin 4) (t : ℝ) (y : E3) :
    ‖roundCoordInsert i t y‖ ^ 2 = t ^ 2 + ‖y‖ ^ 2 := by
  rw [EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq,
    Fin.sum_univ_succAbove _ i]
  simp

theorem roundCoordInsert_eq_smul_add (i : Fin 4) (t : ℝ) (y : E3) :
    roundCoordInsert i t y = t • EuclideanSpace.single i 1 + roundCoordInsert i 0 y := by
  ext j
  induction j using Fin.succAboveCases i with
  | x => simp
  | p j => simp [Fin.succAbove_ne]

theorem hasDerivAt_roundCoordInsert (i : Fin 4) (y : E3) (t : ℝ) :
    HasDerivAt (fun s => roundCoordInsert i s y) (EuclideanSpace.single i 1) t := by
  rw [show (fun s => roundCoordInsert i s y) =
    (fun s : ℝ => s • EuclideanSpace.single i 1 + roundCoordInsert i 0 y) from
      funext fun s => roundCoordInsert_eq_smul_add i s y]
  apply (hasDerivAt_add_const_iff (roundCoordInsert i 0 y)).2
  simpa only [one_smul] using (hasDerivAt_id' t).smul_const (EuclideanSpace.single i (1 : ℝ))

private noncomputable def roundCoordIsometry (i : Fin 4) :
    WithLp 2 (E3 × ℝ) ≃ₗᵢ[ℝ] E4 where
  toFun x := roundCoordInsert i x.snd x.fst
  invFun x := WithLp.toLp 2
    ((WithLp.toLp 2 (fun j : Fin 3 => x (i.succAbove j)) : E3), x i)
  left_inv x := by
    apply WithLp.ofLp_injective
    apply Prod.ext
    · ext j
      exact roundCoordInsert_apply_succAbove i x.snd x.fst j
    · exact roundCoordInsert_apply_same i x.snd x.fst
  right_inv x := by
    ext j
    induction j using Fin.succAboveCases i with
    | x => exact roundCoordInsert_apply_same i (x i) _
    | p j => exact roundCoordInsert_apply_succAbove i (x i) _ j
  map_add' x y := by
    ext j
    induction j using Fin.succAboveCases i with
    | x => simp
    | p j => simp
  map_smul' r x := by
    ext j
    induction j using Fin.succAboveCases i with
    | x => simp
    | p j => simp
  norm_map' x := by
    change ‖roundCoordInsert i x.snd x.fst‖ = ‖x‖
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [roundCoordInsert_norm_sq, WithLp.prod_norm_sq_eq_of_L2, Real.norm_eq_abs, sq_abs, add_comm]

/-- The product-coordinate equivalence for integration along coordinate `i`. -/
noncomputable def roundCoordSplit (i : Fin 4) : E3 × ℝ ≃ᵐ E4 :=
  ((WithLp.prodContinuousLinearEquiv 2 ℝ E3 ℝ).symm.toHomeomorph.trans
    (roundCoordIsometry i).toContinuousLinearEquiv.toHomeomorph).toMeasurableEquiv

@[simp] theorem roundCoordSplit_apply (i : Fin 4) (p : E3 × ℝ) :
    roundCoordSplit i p = roundCoordInsert i p.2 p.1 :=
  rfl

/-- Coordinate insertion pushes product Lebesgue measure to standard four-dimensional
Lebesgue measure. -/
theorem roundCoordInsert_measurePreserving (i : Fin 4) :
    MeasurePreserving (fun p : E3 × ℝ => roundCoordInsert i p.2 p.1)
      (volume : Measure (E3 × ℝ)) (volume : Measure E4) :=
  (roundCoordIsometry i).measurePreserving.comp (WithLp.volume_preserving_toLp E3 ℝ)

end SmoothPoincare.QAF
