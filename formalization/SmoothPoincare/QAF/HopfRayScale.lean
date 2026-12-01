import SmoothPoincare.QAF.CartesianRadialPrimitive
import SmoothPoincare.QAF.DyadicCutoff
import SmoothPoincare.QAF.RoundComass
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-! # The smooth ray scale for the exact Hopf profile

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
QAF-F10-E04, following `prop:ball-hopf` in the manuscript at `4e1ddafc`.
-/

noncomputable section

open DifferentialGeometry Manifold Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

private theorem direction_pos_smul {x : PoleModel} (hx : x ≠ 0) {t : ℝ} (ht : 0 < t) :
    cartesianDirection (t • x) = cartesianDirection x := by
  apply Subtype.ext
  rw [cartesianDirection_val (smul_ne_zero ht.ne' hx), cartesianDirection_val hx,
    norm_smul, Real.norm_of_nonneg ht.le, smul_smul]
  congr 1
  field_simp [ht.ne', norm_ne_zero_iff.mpr hx]

/-- A smooth positive scale on the original Cartesian rays, constant near the origin
and equal to the prescribed angular scale for every radius at least `s / 2`. -/
theorem exists_hopfRayScale_with_outer_plateau {s : ℝ} (hs : 0 < s) (h : RoundLink → ℝ)
    (hSmooth : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h) (hPos : ∀ n, 0 < h n) :
    ∃ (k₀ : ℝ) (a : PoleModel → ℝ), 0 < k₀ ∧ ContDiff ℝ ∞ a ∧
      (∀ x, k₀ ≤ a x) ∧ (∀ x, 0 ≤ fderiv ℝ a x x) ∧
      (∀ x, ‖x‖ < s / 4 → a x = k₀) ∧
      ∀ (r : ℝ) (n : RoundLink), s / 2 ≤ r →
        a (shellSphereParameter r n) = Real.sqrt (h n) / s := by
  let profile (n : RoundLink) : ℝ := Real.sqrt (h n) / s
  have hProfileContinuous : Continuous profile :=
    (Real.continuous_sqrt.comp hSmooth.continuous).div_const s
  obtain ⟨lower, hLowerPos, hProfileLower⟩ := isCompact_univ.exists_forall_le'
    hProfileContinuous.continuousOn (a := 0)
    (fun n _ => div_pos (Real.sqrt_pos.2 (hPos n)) hs)
  let k₀ := lower / 2
  have hk₀ : 0 < k₀ := half_pos hLowerPos
  have hkProfile (n : RoundLink) : k₀ ≤ profile n :=
    (half_le_self hLowerPos.le).trans (hProfileLower n (mem_univ _))
  -- Rescale the cutoff so that both plateaus include the required radii.
  have hScale : 0 < s / 4 := by linarith
  let cutoff := dyadicCutoff hScale
  let a (x : PoleModel) : ℝ := k₀ + cutoff ‖x‖ * (profile (cartesianDirection x) - k₀)
  have hInner (x : PoleModel) (hx : ‖x‖ < s / 4) : a x = k₀ := by
    have hZero : cutoff ‖x‖ = 0 := dyadicCutoff_eq_zero hScale (by linarith)
    simp [a, hZero]
  have ha : ContDiff ℝ ∞ a := by
    apply contDiff_iff_contDiffAt.mpr
    intro x
    by_cases hx : x = 0
    · subst x
      have hNear : a =ᶠ[𝓝 (0 : PoleModel)] fun _ => k₀ := by
        have hBall : ball (0 : PoleModel) (s / 4) ∈ 𝓝 (0 : PoleModel) := Metric.ball_mem_nhds _ hScale
        filter_upwards [hBall] with y hy
        exact hInner y (mem_ball_zero_iff.mp hy)
      exact contDiffAt_const.congr_of_eventuallyEq hNear
    · have hDirection : ContMDiffAt 𝓘₄ 𝓘₃ ∞ cartesianDirection x :=
        cartesianDirection_contMDiffOn.contMDiffAt
          (isClosed_singleton.isOpen_compl.mem_nhds hx)
      have hComp : ContDiffAt ℝ ∞ (fun y => h (cartesianDirection y)) x :=
        (hSmooth.contMDiffAt.comp x hDirection).contDiffAt
      have hProfile : ContDiffAt ℝ ∞ (fun y => profile (cartesianDirection y)) x :=
        (hComp.sqrt (hPos _).ne').div_const s
      have hCutoff : ContDiffAt ℝ ∞ (fun y : PoleModel => cutoff ‖y‖) x :=
        (dyadicCutoff_contDiff hScale).contDiffAt.comp x (contDiffAt_norm ℝ hx)
      exact contDiffAt_const.add (hCutoff.mul (hProfile.sub contDiffAt_const))
  have hLower (x : PoleModel) : k₀ ≤ a x := by
    have hNonneg : 0 ≤ cutoff ‖x‖ := (dyadicCutoff_mem_Icc hScale ‖x‖).1
    exact le_add_of_nonneg_right (mul_nonneg hNonneg (sub_nonneg.mpr (hkProfile _)))
  have hRadial (x : PoleModel) : 0 ≤ fderiv ℝ a x x := by
    by_cases hx : x = 0
    · simp [hx]
    -- Extend the positive ray's formula in the scalar parameter to check its derivative at one.
    let ray (t : ℝ) := k₀ + cutoff (t * ‖x‖) * (profile (cartesianDirection x) - k₀)
    have hMono : Monotone ray := by
      intro t u htu
      have hCutoffOrder : cutoff (t * ‖x‖) ≤ cutoff (u * ‖x‖) :=
        (dyadicCutoff_monotone hScale (mul_le_mul_of_nonneg_right htu (norm_nonneg x)))
      exact add_le_add_right
        (mul_le_mul_of_nonneg_right hCutoffOrder (sub_nonneg.mpr (hkProfile _))) k₀
    have hRay : ray =ᶠ[𝓝 (1 : ℝ)] fun t => a (t • x) := by
      filter_upwards [Ioi_mem_nhds (show (0 : ℝ) < 1 by norm_num)] with t ht
      have ht' : 0 < t := ht
      simp only [ray, a, direction_pos_smul hx ht', norm_smul, Real.norm_of_nonneg ht'.le]
    have hPath : HasDerivAt (fun t : ℝ => t • x) x 1 := by
      simpa using (hasDerivAt_id (1 : ℝ)).smul_const x
    have hd : HasDerivAt (fun t : ℝ => a (t • x)) (fderiv ℝ a x x) 1 :=
      (ha.differentiable (by simp) x).hasFDerivAt.comp_hasDerivAt_of_eq 1 hPath (one_smul ℝ x).symm
    rw [← (hd.congr_of_eventuallyEq hRay).deriv]
    exact hMono.deriv_nonneg
  refine ⟨k₀, a, hk₀, ha, hLower, hRadial, hInner, ?_⟩
  intro r n hr
  have hrPos : 0 < r := by linarith
  have hn : ‖n.val‖ = 1 := mem_sphere_zero_iff_norm.mp n.property
  have hNorm : ‖shellSphereParameter r n‖ = r := by
    simp [shellSphereParameter, norm_smul, Real.norm_of_nonneg hrPos.le, hn]
  have hDirection : cartesianDirection (shellSphereParameter r n) = n := by
    apply Subtype.ext
    have hPoint : shellSphereParameter r n ≠ 0 := by
      rw [← norm_ne_zero_iff, hNorm]
      exact hrPos.ne'
    rw [cartesianDirection_val hPoint, hNorm, shellSphereParameter,
      inv_smul_smul₀ hrPos.ne']
  have hOne : cutoff r = 1 := dyadicCutoff_eq_one hScale (by linarith)
  change a (shellSphereParameter r n) = profile n
  simp [a, hNorm, hDirection, hOne]

/-- The ray scale has the prescribed value on the actual gluing sphere. -/
theorem exists_hopfRayScale {s : ℝ} (hs : 0 < s) (h : RoundLink → ℝ)
    (hSmooth : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h) (hPos : ∀ n, 0 < h n) :
    ∃ (k₀ : ℝ) (a : PoleModel → ℝ), 0 < k₀ ∧ ContDiff ℝ ∞ a ∧
      (∀ x, k₀ ≤ a x) ∧ (∀ x, 0 ≤ fderiv ℝ a x x) ∧
      (∀ x, ‖x‖ < s / 4 → a x = k₀) ∧
      ∀ n : RoundLink, a (shellSphereParameter s n) = Real.sqrt (h n) / s := by
  obtain ⟨k₀, a, hk₀, ha, hLower, hRadial, hInner, hOuter⟩ :=
    exists_hopfRayScale_with_outer_plateau hs h hSmooth hPos
  exact ⟨k₀, a, hk₀, ha, hLower, hRadial, hInner, fun n => hOuter s n (by linarith)⟩

end SmoothPoincare.QAF
