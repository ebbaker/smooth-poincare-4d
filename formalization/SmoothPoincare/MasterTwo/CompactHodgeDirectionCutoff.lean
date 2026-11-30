import SmoothPoincare.MasterTwo.PoleData
import Mathlib.Analysis.Calculus.ContDiff.Comp

/-! # Direction-dependent amplitudes on one compact chart cutoff

Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The direction parameter and the chart coordinate are in the marked Euclidean pole model.
-/

noncomputable section

open Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

/-- The scalar cutoff amplitude in direction `θ` for a symbol in variable order `(x, θ)`. -/
def compactHodgeDirectionAmplitude (χ : PoleModel → ℝ) (W : PoleModel × PoleModel → ℝ)
    (θ x : PoleModel) : ℝ := χ x * W (x, θ)

private theorem amplitude_tsupport_subset (χ : PoleModel → ℝ) (W : PoleModel × PoleModel → ℝ)
    (θ : PoleModel) : tsupport (compactHodgeDirectionAmplitude χ W θ) ⊆ tsupport χ :=
  tsupport_mul_subset_left

/-- Outside the topological support of the cutoff, both the amplitude and its derivative vanish. -/
theorem compactHodgeDirectionAmplitude_offSupport
    {χ : PoleModel → ℝ} (W : PoleModel × PoleModel → ℝ) (θ : PoleModel) {x : PoleModel}
    (hx : x ∉ tsupport χ) :
    compactHodgeDirectionAmplitude χ W θ x = 0 ∧
      fderiv ℝ (compactHodgeDirectionAmplitude χ W θ) x = 0 := by
  have hx' : x ∉ tsupport (compactHodgeDirectionAmplitude χ W θ) :=
    fun h => hx (amplitude_tsupport_subset χ W θ h)
  exact ⟨image_eq_zero_of_notMem_tsupport hx', fderiv_of_notMem_tsupport ℝ hx'⟩

private theorem amplitude_joint_contDiffAt {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ)
    {W : PoleModel × PoleModel → ℝ} {p : PoleModel × PoleModel}
    (hW : ContDiffAt ℝ ∞ W p) : ContDiffAt ℝ ∞ (fun p => χ p.1 * W p) p :=
  (hχ.contDiffAt.comp p contDiffAt_fst).mul hW

/-- A smooth chart cutoff yields a globally smooth amplitude in each unit direction.
Its topological support is contained in the compact support of the cutoff. -/
theorem compactHodgeDirectionAmplitude_smooth
    {R : ℝ} {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ)
    (hSupport : tsupport χ ⊆ Metric.ball (0 : PoleModel) R)
    {W : PoleModel × PoleModel → ℝ}
    (hW : ∀ x ∈ Metric.ball (0 : PoleModel) R, ∀ θ : PoleModel, ‖θ‖ = 1 →
      ContDiffAt ℝ ∞ W (x, θ)) (θ : PoleModel) (hθ : ‖θ‖ = 1) :
    ContDiff ℝ ∞ (compactHodgeDirectionAmplitude χ W θ) ∧
      tsupport (compactHodgeDirectionAmplitude χ W θ) ⊆ tsupport χ ∧
      HasCompactSupport (compactHodgeDirectionAmplitude χ W θ) := by
  have hsub := amplitude_tsupport_subset χ W θ
  refine ⟨contDiff_iff_contDiffAt.2 ?_, hsub, ?_⟩
  · intro x
    by_cases hx : x ∈ tsupport χ
    · have hp := amplitude_joint_contDiffAt hχ (hW x (hSupport hx) θ hθ)
      have hs : ContDiffAt ℝ ∞ (fun y : PoleModel => (y, θ)) x := by fun_prop
      exact hp.comp x hs
    · apply (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
      exact notMem_tsupport_iff_eventuallyEq.1 (fun h => hx (hsub h))
  · exact (isCompact_closedBall (0 : PoleModel) R).of_isClosed_subset (isClosed_tsupport _)
      (hsub.trans (hSupport.trans Metric.ball_subset_closedBall))

/-- One nonnegative constant bounds the first spatial derivative in operator norm for
all unit directions and all chart points, including the transition of the cutoff. -/
theorem compactHodgeDirectionAmplitude_fderiv_bound
    {R : ℝ} {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ)
    (hSupport : tsupport χ ⊆ Metric.ball (0 : PoleModel) R)
    {W : PoleModel × PoleModel → ℝ}
    (hW : ∀ x ∈ Metric.ball (0 : PoleModel) R, ∀ θ : PoleModel, ‖θ‖ = 1 →
      ContDiffAt ℝ ∞ W (x, θ)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ θ : PoleModel, ‖θ‖ = 1 → ∀ x : PoleModel,
      ‖fderiv ℝ (compactHodgeDirectionAmplitude χ W θ) x‖ ≤ C := by
  let K := tsupport χ ×ˢ Metric.sphere (0 : PoleModel) 1
  let A : PoleModel × PoleModel → ℝ := fun p => χ p.1 * W p
  have hK : IsCompact K :=
    ((isCompact_closedBall (0 : PoleModel) R).of_isClosed_subset (isClosed_tsupport χ)
      (hSupport.trans Metric.ball_subset_closedBall)).prod (isCompact_sphere (0 : PoleModel) 1)
  have hA (p : PoleModel × PoleModel) (hp : p ∈ K) : ContDiffAt ℝ ∞ A p :=
    amplitude_joint_contDiffAt hχ (hW p.1 (hSupport hp.1) p.2 (by simpa using hp.2))
  have hD : ContinuousOn (fderiv ℝ A) K := fun p hp =>
    ((hA p hp).continuousAt_fderiv (by simp)).continuousWithinAt
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hD
  refine ⟨max C 0, le_max_right _ _, fun θ hθ x => ?_⟩
  by_cases hx : x ∈ tsupport χ
  · have hp : (x, θ) ∈ K := ⟨hx, by simpa using hθ⟩
    have hDiff := ((hA (x, θ) hp).differentiableAt (by simp)).hasFDerivAt
    have hAlong : HasFDerivAt (fun y : PoleModel => (y, θ))
        (ContinuousLinearMap.inl ℝ PoleModel PoleModel) x := hasFDerivAt_prodMk_left x θ
    have hSlice := (hDiff.comp x hAlong).fderiv
    change fderiv ℝ (compactHodgeDirectionAmplitude χ W θ) x = _ at hSlice
    rw [hSlice]
    apply ContinuousLinearMap.opNorm_le_bound _ (le_max_right _ _)
    intro v
    change ‖(fderiv ℝ A (x, θ)) (v, 0)‖ ≤ max C 0 * ‖v‖
    calc
      _ ≤ ‖fderiv ℝ A (x, θ)‖ * ‖(v, (0 : PoleModel))‖ :=
        (fderiv ℝ A (x, θ)).le_opNorm _
      _ ≤ _ := by
        simpa using mul_le_mul_of_nonneg_right ((hC (x, θ) hp).trans (le_max_left _ _))
          (norm_nonneg v)
  · rw [(compactHodgeDirectionAmplitude_offSupport W θ hx).2, norm_zero]
    exact le_max_right _ _

/-- The same constant bounds all four coordinate derivatives in the marked orthonormal basis. -/
theorem compactHodgeDirectionAmplitude_basis_bound
    {R : ℝ} {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ)
    (hSupport : tsupport χ ⊆ Metric.ball (0 : PoleModel) R)
    {W : PoleModel × PoleModel → ℝ}
    (hW : ∀ x ∈ Metric.ball (0 : PoleModel) R, ∀ θ : PoleModel, ‖θ‖ = 1 →
      ContDiffAt ℝ ∞ W (x, θ)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ θ : PoleModel, ‖θ‖ = 1 → ∀ (x : PoleModel) (i : Fin 4),
      |fderiv ℝ (compactHodgeDirectionAmplitude χ W θ) x (EuclideanSpace.basisFun (Fin 4) ℝ i)| ≤ C := by
  obtain ⟨C, hNonneg, hC⟩ := compactHodgeDirectionAmplitude_fderiv_bound hχ hSupport hW
  refine ⟨C, hNonneg, fun θ hθ x i => ?_⟩
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  have he : ‖e i‖ = 1 := e.orthonormal.norm_eq_one i
  calc
    _ ≤ ‖fderiv ℝ (compactHodgeDirectionAmplitude χ W θ) x‖ * ‖e i‖ := by
      rw [← Real.norm_eq_abs]
      exact (fderiv ℝ (compactHodgeDirectionAmplitude χ W θ) x).le_opNorm (e i)
    _ ≤ C := by simpa only [he, mul_one] using hC θ hθ x

end SmoothPoincare.MasterTwo
