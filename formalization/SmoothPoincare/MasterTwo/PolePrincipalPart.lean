import SmoothPoincare.MasterTwo.CovariantHodge
import Mathlib.Analysis.Calculus.Deriv.Slope

/-! # Uniqueness and change of chart for a supplied quartic principal part

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
Only the vanishing of the order-four rescaled error enters the comparison.
-/

noncomputable section
open Filter Set
open scoped Topology

namespace SmoothPoincare.MasterTwo

/-- The order-zero trace of an inversion pullback. No derivative estimates or existence
of an expansion are built into the ambient class of coordinate fields. -/
def HasPolePrincipalPart (A : PoleModel → PoleTwoForm) (β : PoleTwoForm) : Prop :=
  Tendsto (fun y => ‖y‖ ^ 4 • (A y - β.compContinuousLinearMap (fderiv ℝ poleInversion y)))
    (𝓝[≠] (0 : PoleModel)) (𝓝 0)

private theorem inversionDerivative_smul {a : ℝ} (ha : a ≠ 0) {u : PoleModel} (hu : u ≠ 0) :
    fderiv ℝ poleInversion (a • u) = (a⁻¹ ^ 2) • fderiv ℝ poleInversion u := by
  have he := congrArg (fun K : Submodule ℝ PoleModel => Kᗮ.reflection.toContinuousLinearEquiv.toContinuousLinearMap)
    (Submodule.span_singleton_smul_eq (isUnit_iff_ne_zero.mpr ha) u)
  rw [(hasFDerivAt_poleInversion (smul_ne_zero ha hu)).fderiv,
    (hasFDerivAt_poleInversion hu).fderiv, he,
    norm_smul, Real.norm_eq_abs, mul_pow, sq_abs, smul_smul, mul_inv, inv_pow]

private theorem inversionDerivative_continuousAt {u : PoleModel} (hu : u ≠ 0) :
    ContinuousAt (fderiv ℝ poleInversion) u := by
  have h : ContDiffAt ℝ 1 (poleInversion : PoleModel → PoleModel) u :=
    contDiffAt_const.inversion contDiffAt_const contDiffAt_id hu
  exact h.continuousAt_fderiv (by norm_num)

private theorem formPullback_tendsto {X : Type*} {l : Filter X}
    {B : X → PoleTwoForm} {β : PoleTwoForm}
    {L : X → PoleModel →L[ℝ] PoleModel} {D : PoleModel →L[ℝ] PoleModel}
    (hB : Tendsto B l (𝓝 β)) (hL : Tendsto L l (𝓝 D)) :
    Tendsto (fun x => (B x).compContinuousLinearMap (L x)) l
      (𝓝 (β.compContinuousLinearMap D)) := by
  exact (isBoundedBilinearMap_apply (𝕜 := ℝ) (E := PoleTwoForm) (F := PoleTwoForm)).continuous.continuousAt.tendsto.comp
    ((ContinuousAlternatingMap.continuous_compContinuousLinearMapCLM.continuousAt.tendsto.comp hL).prodMk_nhds hB)

private theorem rescale_ray_eq (A : PoleModel → PoleTwoForm) (β : PoleTwoForm)
    {r : ℝ} (hr : r ≠ 0) {v : PoleModel} (hv : v ≠ 0) :
    r ^ 4 • A (r • v) =
      (‖v‖ ^ 4)⁻¹ • (‖r • v‖ ^ 4 • (A (r • v) -
        β.compContinuousLinearMap (fderiv ℝ poleInversion (r • v)))) +
      β.compContinuousLinearMap (fderiv ℝ poleInversion v) := by
  rw [norm_smul, Real.norm_eq_abs, mul_pow, smul_smul, inversionDerivative_smul hr hv,
    poleTwoForm_pullback_smul, smul_sub, smul_smul]
  have h₁ : (‖v‖ ^ 4)⁻¹ * (|r| ^ 4 * ‖v‖ ^ 4) = r ^ 4 := by
    rw [← abs_pow, abs_of_nonneg (by positivity : 0 ≤ r ^ 4)]
    field_simp [norm_ne_zero_iff.mpr hv]
  rw [h₁, show r ^ 4 * (r⁻¹ ^ 2) ^ 2 = 1 by field_simp, one_smul, sub_add_cancel]

private theorem HasPolePrincipalPart.ray_limit {A : PoleModel → PoleTwoForm} {β : PoleTwoForm}
    (h : HasPolePrincipalPart A β) {v : ℝ → PoleModel} {u : PoleModel} (hu : u ≠ 0)
    (hv : Tendsto v (𝓝[≠] 0) (𝓝 u)) :
    Tendsto (fun r : ℝ => r ^ 4 • A (r • v r)) (𝓝[≠] 0)
      (𝓝 (β.compContinuousLinearMap (fderiv ℝ poleInversion u))) := by
  have he : ∀ᶠ r in 𝓝[≠] 0, v r ≠ 0 := hv.eventually (isOpen_ne.mem_nhds hu)
  have hr : ∀ᶠ r : ℝ in 𝓝[≠] 0, r ≠ 0 := self_mem_nhdsWithin
  have hy : Tendsto (fun r : ℝ => r • v r) (𝓝[≠] 0) (𝓝[≠] 0) := by
    apply tendsto_nhdsWithin_iff.mpr
    exact ⟨by simpa using (tendsto_nhdsWithin_of_tendsto_nhds (s := {0}ᶜ) tendsto_id).smul hv,
      (hr.and he).mono (fun _ h => smul_ne_zero h.1 h.2)⟩
  have hscalar := (hv.norm.pow 4).inv₀ (pow_ne_zero 4 (norm_ne_zero_iff.mpr hu))
  have herr := hscalar.smul (h.comp hy)
  have hmodel := formPullback_tendsto (β := β) tendsto_const_nhds
    ((inversionDerivative_continuousAt hu).tendsto.comp hv)
  apply (show Tendsto _ _ _ from ?_).congr' ((hr.and he).mono
    (fun r h => (rescale_ray_eq A β h.1 h.2).symm))
  simpa only [Function.comp_apply, smul_zero, zero_add] using herr.add hmodel

/-- For the same coordinate field pulled through a centered smooth change of chart,
the numerical principal part scales by the square of the tangent dilation. -/
theorem polePrincipalPart_changeChart {A B : PoleModel → PoleTwoForm} {β γ : PoleTwoForm}
    (hA : HasPolePrincipalPart A β) (hB : HasPolePrincipalPart B γ)
    (T : PoleModel → PoleModel) (h0 : T 0 = 0) (hT : ContDiffAt ℝ 1 T 0)
    {c : ℝ} (hc : c ≠ 0) (hD : fderiv ℝ T 0 = c • ContinuousLinearMap.id ℝ PoleModel)
    (hAB : ∀ᶠ y in 𝓝[≠] 0, A y = (B (T y)).compContinuousLinearMap (fderiv ℝ T y)) :
    γ = c ^ 2 • β := by
  let u : PoleModel := EuclideanSpace.single (0 : Fin 4) 1
  have hnorm : ‖u‖ = 1 := by simp [u]
  have hu : u ≠ 0 := by intro h; simp [h] at hnorm
  let v := fun r : ℝ => r⁻¹ • T (r • u)
  have hder : HasDerivAt (fun r : ℝ => T (r • u)) (c • u) 0 := by
    have hd := (hT.differentiableAt (by norm_num)).hasFDerivAt
    rw [hD] at hd
    simpa [Function.comp_def] using hd.comp_hasDerivAt_of_eq 0 ((hasDerivAt_id' (0 : ℝ)).smul_const u) (by simp)
  have hv : Tendsto v (𝓝[≠] 0) (𝓝 (c • u)) := by
    simpa [v, h0] using hder.tendsto_slope_zero
  have hr : ∀ᶠ r : ℝ in 𝓝[≠] 0, r ≠ 0 := self_mem_nhdsWithin
  have hy₀ : Tendsto (fun r : ℝ => r • u) (𝓝[≠] 0) (𝓝 0) := by
    simpa using (tendsto_nhdsWithin_of_tendsto_nhds (s := {0}ᶜ)
      (tendsto_id (x := 𝓝 (0 : ℝ)))).smul_const u
  have hy : Tendsto (fun r : ℝ => r • u) (𝓝[≠] 0) (𝓝[≠] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨hy₀, hr.mono (fun _ h => smul_ne_zero h hu)⟩
  have hβ := hA.ray_limit hu (v := fun _ => u) tendsto_const_nhds
  have hγ := hB.ray_limit (smul_ne_zero hc hu) hv
  have hlim := formPullback_tendsto hγ ((hT.continuousAt_fderiv (by norm_num)).tendsto.comp hy₀)
  have hcoord : ∀ᶠ r : ℝ in 𝓝[≠] 0,
      (r ^ 4 • B (r • v r)).compContinuousLinearMap (fderiv ℝ T (r • u)) = r ^ 4 • A (r • u) := by
    filter_upwards [hr, hy.eventually hAB] with r hn he
    rw [he]
    simp [v, smul_smul, hn]
    rfl
  have e := tendsto_nhds_unique hβ (hlim.congr' hcoord)
  rw [hD, poleTwoForm_pullback_smul, inversionDerivative_smul hc hu,
    poleTwoForm_pullback_smul] at e
  let R := (ℝ ∙ u)ᗮ.reflection
  have hR : fderiv ℝ poleInversion u = (R : PoleModel →L[ℝ] PoleModel) := by
    rw [(hasFDerivAt_poleInversion hu).fderiv, hnorm]
    simp [R]
  rw [hR] at e
  ext w
  have eq := DFunLike.congr_fun e (fun i => R.symm (w i))
  change β (fun i => R (R.symm (w i))) =
    c ^ 2 * ((c⁻¹ ^ 2) ^ 2 * γ (fun i => R (R.symm (w i)))) at eq
  simp only [LinearIsometryEquiv.apply_symm_apply] at eq
  change γ w = c ^ 2 * β w
  rw [eq]
  field_simp

end SmoothPoincare.MasterTwo
