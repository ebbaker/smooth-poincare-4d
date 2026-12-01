import SmoothPoincare.QAF.CollarInverseCap
import SmoothPoincare.QAF.DyadicGauge
import Mathlib.LinearAlgebra.Matrix.SchurComplement

/-! # The Cartesian density of a Hopf ray cap

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
The cap uses the Euler primitive of an arbitrary constant real two-form.
-/

noncomputable section

open ContinuousAlternatingMap SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ

private def eulerCoefficient (F : PoleTwoForm) (x : PoleModel) : OneForm :=
  constantEulerPrimitive F x

/-- The Cartesian ray map with scalar factor `a`. -/
def hopfRayMap (a : PoleModel → ℝ) (x : PoleModel) : PoleModel := a x • x

/-- The Euler primitive rescaled by the square of the ray factor. -/
def hopfRayCap (F : PoleTwoForm) (a : PoleModel → ℝ) (x : PoleModel) : OneForm :=
  a x ^ 2 • constantEulerPrimitive F x

theorem contDiff_hopfRayMap {a : PoleModel → ℝ} (ha : ContDiff ℝ ∞ a) :
    ContDiff ℝ ∞ (hopfRayMap a) := ha.smul contDiff_id

private theorem contDiff_constantEulerPrimitive (F : PoleTwoForm) :
    ContDiff ℝ ∞ (eulerCoefficient F) :=
  ((1 / 2 : ℝ) • F.curryLeft).contDiff

theorem contDiff_hopfRayCap (F : PoleTwoForm) {a : PoleModel → ℝ} (ha : ContDiff ℝ ∞ a) :
    ContDiff ℝ ∞ (hopfRayCap F a) :=
  (ha.pow 2).smul (contDiff_constantEulerPrimitive F)

theorem fderiv_hopfRayMap {a : PoleModel → ℝ} {x : PoleModel}
    (ha : DifferentiableAt ℝ a x) :
    fderiv ℝ (hopfRayMap a) x =
      a x • ContinuousLinearMap.id ℝ PoleModel + (fderiv ℝ a x).smulRight x :=
  (ha.hasFDerivAt.smul (hasFDerivAt_id x)).fderiv

/-- The rank-one term in the ray differential drops out of the primitive by alternation. -/
theorem hopfRayCap_eq_pullback (F : PoleTwoForm) {a : PoleModel → ℝ}
    (ha : ContDiff ℝ ∞ a) :
    hopfRayCap F a = fun x => (eulerCoefficient F (hopfRayMap a x)).compContinuousLinearMap
      (fderiv ℝ (hopfRayMap a) x) := by
  funext x
  apply ContinuousAlternatingMap.ext
  intro v
  let f := (ContinuousAlternatingMap.ofSubsingleton ℝ PoleModel ℝ (0 : Fin 1)).symm
    (F.curryLeft x)
  have hzero : f x = 0 := by
    change F (Matrix.vecCons x (fun _ : Fin 1 => x)) = 0
    exact F.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
  have heval (w : Fin 1 → PoleModel) : F.curryLeft x w = f (w 0) := by
    change F.curryLeft x w = F.curryLeft x (fun _ : Fin 1 => w 0)
    congr 1
    funext i
    rw [Subsingleton.elim i 0]
  rw [fderiv_hopfRayMap ((ha.differentiable (by simp)).differentiableAt)]
  change a x ^ 2 * ((1 / 2 : ℝ) * F.curryLeft x v) =
    (1 / 2 : ℝ) * F.curryLeft (a x • x)
      (fun i => a x • v i + (fderiv ℝ a x (v i)) • x)
  rw [map_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul, heval, heval,
    map_add, map_smul, map_smul, hzero]
  simp only [smul_eq_mul]
  ring

/-- The exterior derivative of the cap is the constant curvature pulled back by the ray map. -/
theorem extDeriv_hopfRayCap (F : PoleTwoForm) {a : PoleModel → ℝ}
    (ha : ContDiff ℝ ∞ a) (x : PoleModel) :
    extDeriv (hopfRayCap F a) x = F.compContinuousLinearMap (fderiv ℝ (hopfRayMap a) x) := by
  rw [hopfRayCap_eq_pullback F ha, extDeriv_pullback
    (((contDiff_constantEulerPrimitive F).differentiable (by simp)).differentiableAt)
    (contDiff_hopfRayMap ha).contDiffAt (by simp [minSmoothness_of_isRCLikeNormedField])]
  have h := constantEulerPrimitive_curvature F (hopfRayMap a x)
  rw [constantEulerPrimitive, compactHodgeEuclideanForm_exteriorDerivative] at h
  exact congrArg (fun G : PoleTwoForm => G.compContinuousLinearMap (fderiv ℝ (hopfRayMap a) x)) h

open Matrix in
private theorem det_smul_one_add_vecMulVec {ι : Type*} [Fintype ι] [DecidableEq ι] [Nontrivial ι]
    (c : ℝ) (u v : ι → ℝ) :
    (c • (1 : Matrix ι ι ℝ) + vecMulVec u v).det =
      c ^ (Fintype.card ι - 1) * (c + v ⬝ᵥ u) := by
  by_cases hc : c = 0
  · have hcard : Fintype.card ι - 1 ≠ 0 := Nat.ne_of_gt (Nat.sub_pos_of_lt Fintype.one_lt_card)
    simp [hc, hcard, det_vecMulVec]
  · have hfactor : c • (1 : Matrix ι ι ℝ) + vecMulVec u v =
        c • (1 + vecMulVec (c⁻¹ • u) v) := by
      ext i j
      simp [Matrix.smul_apply, Matrix.add_apply, vecMulVec_apply, mul_add, ← mul_assoc, hc]
    rw [hfactor, Matrix.det_smul, vecMulVec_eq Unit, det_one_add_replicateCol_mul_replicateRow,
      dotProduct_smul, smul_eq_mul]
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_ne_zero : Fintype.card ι ≠ 0)
    rw [hn, pow_succ]
    simp only [Nat.succ_sub_one]
    field_simp

/-- The signed Jacobian of a scalar ray map in the oriented four-dimensional chart. -/
theorem det_fderiv_hopfRayMap {a : PoleModel → ℝ} {x : PoleModel}
    (ha : DifferentiableAt ℝ a x) :
    (fderiv ℝ (hopfRayMap a) x).toLinearMap.det = a x ^ 3 * (a x + fderiv ℝ a x x) := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  let d := (fderiv ℝ a x).toLinearMap
  rw [fderiv_hopfRayMap ha, ← LinearMap.det_toMatrix b]
  change ((a x • LinearMap.id + d.smulRight x).toMatrix b b).det = _
  rw [map_add, map_smul, LinearMap.toMatrix_id, LinearMap.toMatrix_smulRight,
    det_smul_one_add_vecMulVec]
  have h : (d ∘ b) ⬝ᵥ (b.repr x) = d x := by
    calc
      _ = ∑ i, b.repr x i * d (b i) := Finset.sum_congr rfl fun i _ => mul_comm _ _
      _ = d (∑ i, b.repr x i • b i) := by rw [_root_.map_sum]; simp only [map_smul, smul_eq_mul]
      _ = d x := congrArg d (b.sum_repr x)
  rw [h]
  rfl

/-- Pointwise oriented square of the Hopf ray cap, including at the Cartesian center. -/
theorem orientedSquare_hopfRayCap (F : PoleTwoForm) {a : PoleModel → ℝ}
    (ha : ContDiff ℝ ∞ a) (x : PoleModel) :
    orientedSquare (extDeriv (hopfRayCap F a) x) =
      a x ^ 3 * (a x + fderiv ℝ a x x) * orientedSquare F := by
  rw [extDeriv_hopfRayCap F ha, orientedSquare_compContinuousLinearMap,
    det_fderiv_hopfRayMap ((ha.differentiable (by simp)).differentiableAt)]

end SmoothPoincare.QAF
