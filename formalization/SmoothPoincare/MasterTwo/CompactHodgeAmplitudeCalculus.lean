import SmoothPoincare.MasterTwo.CompactHodgeDirectionCutoff

/-! # Amplitudes preserved by repeated testing of the compact equation
For Edward B. Baker III with OpenAI assistance, 30 November 2026. Input a3373c7d.
Only the spatial slice is differentiated. The direction stays fixed throughout.
-/
noncomputable section
open Set Metric
open scoped ContDiff
namespace SmoothPoincare.MasterTwo

/-- Joint regularity on the compact spatial set and unit directions, with a
common spatial support for every unit direction. -/
structure CompactHodgeAmplitudeOn (K : Set PoleModel) (a : PoleModel × PoleModel → ℝ) : Prop where
  smoothAt : ∀ x ∈ K, ∀ θ : PoleModel, ‖θ‖ = 1 → ContDiffAt ℝ ∞ a (x, θ)
  support : ∀ θ : PoleModel, ‖θ‖ = 1 → tsupport (fun x => a (x, θ)) ⊆ K

variable {K : Set PoleModel} {a : PoleModel × PoleModel → ℝ}

/-- The spatial slice is globally smooth even across the edge of its support. -/
theorem CompactHodgeAmplitudeOn.slice (ha : CompactHodgeAmplitudeOn K a)
    {θ : PoleModel} (hθ : ‖θ‖ = 1) : ContDiff ℝ ∞ (fun x => a (x, θ)) := by
  apply contDiff_iff_contDiffAt.mpr
  intro x
  by_cases hx : x ∈ K
  · exact (ha.smoothAt x hx θ hθ).comp x (by fun_prop : ContDiffAt ℝ ∞ (fun y => (y, θ)) x)
  · apply (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
    exact notMem_tsupport_iff_eventuallyEq.1 (fun h => hx (ha.support θ hθ h))

/-- A common bound over all spatial slices follows from compactness. -/
theorem CompactHodgeAmplitudeOn.bound (ha : CompactHodgeAmplitudeOn K a) (hK : IsCompact K) :
    ∃ B ≥ (0 : ℝ), ∀ θ : PoleModel, ‖θ‖ = 1 → ∀ x, |a (x, θ)| ≤ B := by
  have hc : ContinuousOn a (K ×ˢ sphere 0 1) := fun y hy =>
    (ha.smoothAt y.1 hy.1 y.2 (by simpa using hy.2)).continuousAt.continuousWithinAt
  obtain ⟨C, hC⟩ := (hK.prod (isCompact_sphere (0 : PoleModel) 1)).exists_bound_of_continuousOn hc
  refine ⟨max C 0, le_max_right _ _, fun θ ht x => ?_⟩
  by_cases hx : x ∈ K
  · exact (hC (x, θ) ⟨hx, by simpa using ht⟩).trans (le_max_left _ _)
  · have hz : a (x, θ) = 0 := image_eq_zero_of_notMem_tsupport (f := fun y => a (y, θ)) (fun h => hx (ha.support θ ht h))
    simpa only [hz, abs_zero] using le_max_right C 0

/-- Multiplying a localized amplitude by an actual smooth symbol keeps its support. -/
theorem CompactHodgeAmplitudeOn.mul (ha : CompactHodgeAmplitudeOn K a)
    {w : PoleModel × PoleModel → ℝ}
    (hw : ∀ x ∈ K, ∀ θ : PoleModel, ‖θ‖ = 1 → ContDiffAt ℝ ∞ w (x, θ)) :
    CompactHodgeAmplitudeOn K (fun y => a y * w y) :=
  ⟨fun x hx θ ht => (ha.smoothAt x hx θ ht).mul (hw x hx θ ht),
    fun θ ht => tsupport_mul_subset_left.trans (ha.support θ ht)⟩

/-- Differentiating in a fixed spatial direction preserves joint smoothness and
the common spatial support. This is the derivative in the measured cutoff error. -/
theorem CompactHodgeAmplitudeOn.spatialDerivative (ha : CompactHodgeAmplitudeOn K a) (b : PoleModel) :
    CompactHodgeAmplitudeOn K (fun y => fderiv ℝ (fun x => a (x, y.2)) y.1 b) := by
  refine ⟨fun x hx θ ht => ?_, fun θ ht => (tsupport_fderiv_apply_subset ℝ (f := fun y => a (y, θ)) b).trans (ha.support θ ht)⟩
  let f (z : PoleModel × PoleModel) (v : PoleModel) := a (v, z.2)
  let T := fun q : (PoleModel × PoleModel) × PoleModel => (q.2, q.1.2)
  have hT : ContDiff ℝ ∞ T := contDiff_snd.prodMk (contDiff_snd.comp contDiff_fst)
  have h := (ha.smoothAt x hx θ ht).comp (f := T) ((x, θ), x) hT.contDiffAt
  change ContDiffAt ℝ ∞ (Function.uncurry f) ((x, θ), x) at h
  exact (h.fderiv (g := Prod.fst) contDiffAt_fst (by simp)).clm_apply contDiffAt_const

end SmoothPoincare.MasterTwo
