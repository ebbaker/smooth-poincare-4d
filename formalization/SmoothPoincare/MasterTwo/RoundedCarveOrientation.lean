import SmoothPoincare.MasterTwo.RoundedCarveChart
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! # Orientation of CRV's physical shell maps

The inverse identities force the real Jacobian to be nonzero throughout the
extended physical chart. Its sign is fixed on the open stationary overlap
and hence on the whole chart. In the shell with the angle included, that
coordinate is carried by the identity, contributing a factor of one.
-/

open Set
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo.RoundedCarveProfile

variable (P : RoundedCarveProfile ℂ)

/-- The physical expansion and flattening have reciprocal real Jacobians. -/
theorem shellFlatten_det_mul_shellExpand_det (p : ℂ × ℝ) :
    (fderiv ℝ P.shellFlatten (P.shellExpand p)).det * (fderiv ℝ P.shellExpand p).det = 1 := by
  have hcomp : P.shellFlatten ∘ P.shellExpand = id := funext P.shellFlatten_expand
  have hdiff :=
    ((P.contDiff_shellFlatten.differentiable (by simp) (P.shellExpand p)).hasFDerivAt).comp p
      ((P.contDiff_shellExpand.differentiable (by simp) p).hasFDerivAt)
  rw [hcomp] at hdiff
  have hdet := congrArg ContinuousLinearMap.det hdiff.fderiv
  rw [fderiv_id] at hdet
  simpa only [ContinuousLinearMap.det, ContinuousLinearMap.toLinearMap_comp,
    LinearMap.det_comp, ContinuousLinearMap.coe_id, LinearMap.det_id] using hdet.symm

/-- The real determinant of the physical expansion is positive everywhere. -/
theorem shellExpand_det_pos (p : ℂ × ℝ) :
    0 < (fderiv ℝ P.shellExpand p).det := by
  let d (q : ℂ × ℝ) : ℝ := (fderiv ℝ P.shellExpand q).det
  have hcont : Continuous d :=
    ContinuousLinearMap.continuous_det.comp (P.contDiff_shellExpand.continuous_fderiv (by simp))
  have hne (q : ℂ × ℝ) : d q ≠ 0 := by
    intro hzero
    have hdet := P.shellFlatten_det_mul_shellExpand_det q
    change (fderiv ℝ P.shellFlatten (P.shellExpand q)).det * d q = 1 at hdet
    rw [hzero, mul_zero] at hdet
    exact zero_ne_one hdet
  let anchor : ℂ × ℝ := (0, -(3 / 32 : ℝ))
  have hanchor : d anchor = 1 := by
    have hopen : IsOpen {q : ℂ × ℝ | q.2 < -(1 / 16 : ℝ)} :=
      isOpen_lt continuous_snd continuous_const
    have ha : anchor ∈ {q : ℂ × ℝ | q.2 < -(1 / 16 : ℝ)} := by
      norm_num [anchor]
    have hlocal : P.shellExpand =ᶠ[𝓝 anchor] id := by
      filter_upwards [hopen.mem_nhds ha] with q hq
      exact (P.shellMaps_eq_self q (Or.inl hq.le)).1
    change (fderiv ℝ P.shellExpand anchor).det = 1
    rw [hlocal.fderiv_eq, fderiv_id]
    exact LinearMap.det_id
  change 0 < d p
  by_contra! hneg
  obtain ⟨q, hq⟩ := intermediate_value_univ p anchor hcont
    (show (0 : ℝ) ∈ Icc (d p) (d anchor) from ⟨hneg, hanchor ▸ zero_le_one⟩)
  exact hne q hq

/-- The real determinant of the physical flattening is positive everywhere. -/
theorem shellFlatten_det_pos (p : ℂ × ℝ) :
    0 < (fderiv ℝ P.shellFlatten p).det := by
  have hdet := P.shellFlatten_det_mul_shellExpand_det (P.shellFlatten p)
  rw [P.shellExpand_flatten] at hdet
  by_contra! hneg
  have hnonpos := mul_nonpos_of_nonpos_of_nonneg hneg
    (P.shellExpand_det_pos (P.shellFlatten p)).le
  rw [hdet] at hnonpos
  exact not_le_of_gt zero_lt_one hnonpos

private theorem det_fderiv_angle_prod (f : ℂ × ℝ → ℂ × ℝ) (p : ℝ × (ℂ × ℝ))
    (hf : DifferentiableAt ℝ f p.2) :
    (fderiv ℝ (fun q : ℝ × (ℂ × ℝ) => (q.1, f q.2)) p).det =
      (fderiv ℝ f p.2).det := by
  have hd : HasFDerivAt (fun q : ℝ × (ℂ × ℝ) => (q.1, f q.2))
      ((ContinuousLinearMap.id ℝ ℝ).prodMap (fderiv ℝ f p.2)) p :=
    hasFDerivAt_fst.prodMk (hf.hasFDerivAt.comp p hasFDerivAt_snd)
  rw [hd.fderiv]
  change (LinearMap.prodMap (LinearMap.id : ℝ →ₗ[ℝ] ℝ) (fderiv ℝ f p.2).toLinearMap).det = _
  rw [LinearMap.det_prodMap, LinearMap.det_id, one_mul]

/-- In a local angle coordinate, the expanded full shell has positive real determinant. -/
theorem shellExpand_angle_det_pos (p : ℝ × (ℂ × ℝ)) :
    0 < (fderiv ℝ (fun q : ℝ × (ℂ × ℝ) => (q.1, P.shellExpand q.2)) p).det := by
  rw [det_fderiv_angle_prod _ _ (P.contDiff_shellExpand.differentiable (by simp) p.2)]
  exact P.shellExpand_det_pos p.2

/-- In the same angle coordinate, the flattened full shell has positive real determinant. -/
theorem shellFlatten_angle_det_pos (p : ℝ × (ℂ × ℝ)) :
    0 < (fderiv ℝ (fun q : ℝ × (ℂ × ℝ) => (q.1, P.shellFlatten q.2)) p).det := by
  rw [det_fderiv_angle_prod _ _ (P.contDiff_shellFlatten.differentiable (by simp) p.2)]
  exact P.shellFlatten_det_pos p.2

end SmoothPoincare.MasterTwo.RoundedCarveProfile
