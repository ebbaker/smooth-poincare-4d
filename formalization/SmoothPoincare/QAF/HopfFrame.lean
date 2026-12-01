import SmoothPoincare.QAF.HopfSphere

/-! # The outward orthonormal Hopf frame of the measured sphere

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/
noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold RealInnerProductSpace

namespace SmoothPoincare.QAF
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

/-- Right quaternion multiplication gives the columns (n,in,jn,kn). -/
def hopfFrame (n : RoundLink) : Fin 4 → PoleModel :=
  let x := n.val
  ![x, WithLp.toLp 2 ![-x 1,x 0,-x 3,x 2],
    WithLp.toLp 2 ![-x 2,x 3,x 0,-x 1], WithLp.toLp 2 ![-x 3,-x 2,x 1,x 0]]

private theorem normSum (n : RoundLink) :
    n.val 0*n.val 0+n.val 1*n.val 1+n.val 2*n.val 2+n.val 3*n.val 3=1 := by
  have h := real_inner_self_eq_norm_sq n.val
  rw [mem_sphere_zero_iff_norm.mp n.property, PiLp.inner_apply] at h
  simpa [PiLp.inner_apply, Fin.sum_univ_succ, Real.inner_apply, pow_two, add_assoc] using h

theorem hopfFrame_orthonormal (n : RoundLink) : Orthonormal ℝ (hopfFrame n) := by
  rw [orthonormal_iff_ite]
  intro i j
  rw [PiLp.inner_apply]
  have h := normSum n
  fin_cases i <;> fin_cases j <;>
    norm_num [hopfFrame, PiLp.inner_apply, Fin.sum_univ_succ, Real.inner_apply, PiLp.toLp_apply] <;>
    linarith

/-- The differential of the actual inclusion, with the physical Cartesian norm. -/
abbrev hopfInclusionD (n : RoundLink) : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
  mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n

private theorem exists_hopfAngular (n : RoundLink) (i : Fin 3) :
    ∃ v, hopfInclusionD n v = hopfFrame n i.succ := by
  change hopfFrame n i.succ ∈ (hopfInclusionD n).range
  rw [show (hopfInclusionD n).range = (ℝ ∙ n.val)ᗮ from range_mvfderiv_subtypeVal n,
    Submodule.mem_orthogonal_singleton_iff_inner_right]
  change ⟪hopfFrame n 0, hopfFrame n i.succ⟫ = 0
  rw [orthonormal_iff_ite.mp (hopfFrame_orthonormal n)]
  exact ite_eq_right (Ne.symm (Fin.succ_ne_zero i))

def hopfAngular (n : RoundLink) (i : Fin 3) : TangentSpace 𝓘₃ n :=
  (exists_hopfAngular n i).choose

@[simp] theorem hopfInclusionD_angular (n : RoundLink) (i : Fin 3) :
    hopfInclusionD n (hopfAngular n i) = hopfFrame n i.succ :=
  (exists_hopfAngular n i).choose_spec

def hopfAngularBasis (n : RoundLink) : Module.Basis (Fin 3) ℝ (TangentSpace 𝓘₃ n) :=
  basisOfLinearIndependentOfCardEqFinrank
    (by
      apply LinearIndependent.of_comp (hopfInclusionD n).toLinearMap
      change LinearIndependent ℝ ((hopfInclusionD n) ∘ hopfAngular n)
      have he : hopfInclusionD n ∘ hopfAngular n = hopfFrame n ∘ Fin.succ := by
        funext i; exact hopfInclusionD_angular n i
      rw [he]
      exact (hopfFrame_orthonormal n).linearIndependent.comp _ (Fin.succ_injective 3))
    (by change _ = Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)); simp)

@[simp] theorem hopfAngularBasis_apply (n : RoundLink) (i : Fin 3) :
    hopfAngularBasis n i = hopfAngular n i := by
  unfold hopfAngularBasis
  exact congrFun (coe_basisOfLinearIndependentOfCardEqFinrank _ _) i

theorem hopfSigma_frame (n : RoundLink) (i j : Fin 4) :
    hopfSigma ![hopfFrame n i,hopfFrame n j] =
      (![![0,1,0,0],![-1,0,0,0],![0,0,0,1],![0,0,-1,0]] : Fin 4 → Fin 4 → ℝ) i j := by
  rw [hopfSigma_apply]
  have h := normSum n
  fin_cases i <;> fin_cases j <;> norm_num [hopfFrame, PiLp.toLp_apply] <;> linarith

theorem hopfAlpha_angular (n : RoundLink) (i : Fin 3) :
    hopfAlpha n ![hopfAngular n i] = (![1/2,0,0] : Fin 3 → ℝ) i := by
  change ((1/2 : ℝ) • hopfSigma.curryLeft n.val) (hopfInclusionD n ∘ ![hopfAngular n i]) = _
  rw [ContinuousAlternatingMap.smul_apply, curryLeft_apply_apply]
  change (1/2 : ℝ) * hopfSigma ![hopfFrame n 0, hopfInclusionD n (hopfAngular n i)] = _
  rw [hopfInclusionD_angular, hopfSigma_frame]
  fin_cases i <;> norm_num

theorem hopfAlpha_curvature_angular (n : RoundLink) (i j : Fin 3) :
    hopfAlpha.exteriorDerivative n ![hopfAngular n i,hopfAngular n j] =
      (![![0,0,0],![0,0,1],![0,-1,0]] : Fin 3 → Fin 3 → ℝ) i j := by
  rw [hopfAlpha_curvature]
  have h : hopfInclusionD n ∘ ![hopfAngular n i, hopfAngular n j] =
      ![hopfFrame n i.succ,hopfFrame n j.succ] := by
    funext k; fin_cases k <;> exact hopfInclusionD_angular _ _
  change hopfSigma (hopfInclusionD n ∘ _) = _
  rw [h, hopfSigma_frame]
  fin_cases i <;> fin_cases j <;> rfl

end SmoothPoincare.QAF
