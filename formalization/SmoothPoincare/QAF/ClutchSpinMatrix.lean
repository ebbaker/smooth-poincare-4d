import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Instances.Matrix
import SmoothPoincare.QAF.ClutchCollar

/-! # The ordered quaternionic clutch action

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
QAF-F09-E02 component B uses checkout `c6c8e6e9` and the framing section at
blob `181c2647`. The bounded execution slot was designated GPT-6.2 Sol/ultra.
Independent serving metadata is unavailable. The result concerns the real action on
the ordered fiber `(1, i, j, k)` and its matrix in the marked collar.
-/

noncomputable section

open Matrix Metric Set
open scoped ContDiff Matrix.Norms.Elementwise Quaternion

namespace SmoothPoincare.QAF

private abbrev spinBasis : Module.Basis (Fin 4) ℝ ℍ :=
  QuaternionAlgebra.basisOneIJK (-1 : ℝ) 0 (-1)

private abbrev clutchSpinLinear (a b : ℍ) : ℍ →ₗ[ℝ] ℍ :=
  LinearMap.mulLeftRight ℝ (a, star b)

/-- Left multiplication by `a` and right multiplication by `star b`, in `(1,i,j,k)`. -/
def clutchSpinMatrix (a b : ℍ) : Matrix (Fin 4) (Fin 4) ℝ :=
  LinearMap.toMatrix spinBasis spinBasis (clutchSpinLinear a b)

theorem clutchSpinMatrix_mulVec (a b v : ℍ) :
    clutchSpinMatrix a b *ᵥ (Quaternion.linearIsometryEquivTuple v : Fin 4 → ℝ) =
      (Quaternion.linearIsometryEquivTuple (a * v * star b) : Fin 4 → ℝ) :=
  (clutchSpinLinear a b).toMatrix_mulVec_repr spinBasis spinBasis v

/-- A unit right factor acts by its inverse in the actual ordered coordinates. -/
theorem clutchSpinMatrix_mulVec_of_unit {a b : ℍ} (hb : ‖b‖ = 1) (v : ℍ) :
    clutchSpinMatrix a b *ᵥ (Quaternion.linearIsometryEquivTuple v : Fin 4 → ℝ) =
      (Quaternion.linearIsometryEquivTuple (a * v * b⁻¹) : Fin 4 → ℝ) := by
  have h : b⁻¹ = star b := by
    rw [Quaternion.inv_def, Quaternion.normSq_eq_norm_mul_self, hb, mul_one, inv_one, one_smul]
  rw [h, clutchSpinMatrix_mulVec]

/-- The matrix depends smoothly on both ambient quaternion factors. -/
theorem clutchSpinMatrix_contDiff :
    ContDiff ℝ ∞ (fun p : ℍ × ℍ => clutchSpinMatrix p.1 p.2) := by
  let conj : ℍ →ₗ[ℝ] ℍ := ⟨⟨star, star_add⟩, Quaternion.star_smul⟩
  have hconj : ContDiff ℝ ∞ (star : ℍ → ℍ) := conj.toContinuousLinearMap.contDiff
  apply contDiff_pi.mpr
  intro i
  apply contDiff_pi.mpr
  intro j
  simp only [clutchSpinMatrix, LinearMap.toMatrix_apply, ← Module.Basis.equivFun_apply,
    clutchSpinLinear, LinearMap.mulLeftRight_apply]
  exact (contDiff_apply ℝ ℝ i).comp (spinBasis.equivFun.toContinuousLinearEquiv.contDiff.comp
    ((contDiff_fst.mul contDiff_const).mul (hconj.comp contDiff_snd)))

private theorem clutchSpinMatrix_det_ne_zero {a b : ℍ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    (clutchSpinMatrix a b).det ≠ 0 := by
  rw [clutchSpinMatrix, LinearMap.det_toMatrix, Ne, LinearMap.det_eq_zero_iff_ker_ne_bot, not_ne_iff]
  apply LinearMap.ker_eq_bot'.mpr
  intro v hv
  have hnorm := congrArg norm hv
  change ‖a * v * star b‖ = ‖(0 : ℍ)‖ at hnorm
  simpa [norm_mul, Quaternion.norm_star, ha, hb] using hnorm

private theorem clutchSpinMatrix_one : clutchSpinMatrix 1 1 = 1 := by
  have h : clutchSpinLinear 1 1 = LinearMap.id := by
    apply LinearMap.ext
    intro v
    simp
  rw [clutchSpinMatrix, h, LinearMap.toMatrix_id]

/-- Unit factors give a positive determinant in the marked collar matrix. -/
theorem clutchSpinMatrix_det_pos {a b : ℍ} (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    0 < (clutchSpinMatrix a b).det := by
  let Q := sphere (0 : ℍ) 1
  let d : ℍ × ℍ → ℝ := fun p => (clutchSpinMatrix p.1 p.2).det
  have hQ : IsPreconnected Q := (isConnected_sphere
    (by rw [Quaternion.rank_eq_four]; norm_num) (0 : ℍ) zero_le_one).isPreconnected
  have htarget : (a, b) ∈ Q ×ˢ Q := ⟨mem_sphere_zero_iff_norm.mpr ha,
    mem_sphere_zero_iff_norm.mpr hb⟩
  have hone : (1, 1) ∈ Q ×ˢ Q := ⟨mem_sphere_zero_iff_norm.mpr norm_one,
    mem_sphere_zero_iff_norm.mpr norm_one⟩
  have hd : ContinuousOn d (Q ×ˢ Q) :=
    clutchSpinMatrix_contDiff.continuous.matrix_det.continuousOn
  by_contra! hle
  obtain ⟨p, hp, hz⟩ := (hQ.prod hQ).intermediate_value₂ htarget hone hd continuousOn_const
    hle (by simp [d, clutchSpinMatrix_one])
  exact clutchSpinMatrix_det_ne_zero (mem_sphere_zero_iff_norm.mp hp.1)
    (mem_sphere_zero_iff_norm.mp hp.2) hz

/-- The reflected factors recover the literal collar matrix in the same ordered basis. -/
theorem clutchSpinMatrix_eq_reflectedClutchMatrix {u : ℍ} (hu : ‖u‖ = 1) :
    clutchSpinMatrix (u * clutchQuaternionK) (-(star u) * clutchQuaternionK) =
      reflectedClutchMatrix u := by
  apply Matrix.ext_iff_mulVec.mpr
  intro w
  let v := Quaternion.linearIsometryEquivTuple.symm (WithLp.toLp 2 w)
  change _ *ᵥ (Quaternion.linearIsometryEquivTuple v : Fin 4 → ℝ) =
    _ *ᵥ (Quaternion.linearIsometryEquivTuple v : Fin 4 → ℝ)
  rw [clutchSpinMatrix_mulVec_of_unit (reflectedClutch_spinLift_unit hu).2,
    reflectedClutchMatrix_mulVec, reflectedClutch_spinLift hu]

end SmoothPoincare.QAF
