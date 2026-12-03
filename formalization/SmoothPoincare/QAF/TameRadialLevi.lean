import SmoothPoincare.QAF.TameRadialCutoff

/-! # The radial Levi form near the centre

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E07, checkout `ef772fc2f015`. Effective serving settings are unavailable.
The pointwise input is the trace estimate in master R04 (SHA-256 prefix
`0f371b2609f1`). All norms and inner products use the real Euclidean chart.
-/

noncomputable section

open ContinuousAlternatingMap ContinuousLinearMap Filter SmoothPoincare.MasterTwo
open scoped InnerProductSpace Topology

namespace SmoothPoincare.QAF

private abbrev radialOneForm :=
  (ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)).toContinuousLinearMap

private abbrev radialDifferential : PoleModel →L[ℝ] PoleModel →L[ℝ] ℝ :=
  2 • innerSL ℝ

private theorem tameRadialConjugateForm_eq
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) :
    tameRadialConjugateForm J =
      fun y => radialOneForm (-(radialDifferential y).comp (J y)) := by
  funext y
  rw [tameRadialConjugateForm, fderiv_norm_sq_apply]
  rfl

/-- The derivative of the varying structure does not enter the central value
since the radial differential itself vanishes at the origin. -/
theorem tameRadialLevi_center_apply
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (hdJ : DifferentiableAt ℝ J 0)
    (hJ : ∀ v, J 0 (J 0 v) = -v)
    (horth : ∀ u v, ⟪J 0 u, J 0 v⟫_ℝ = ⟪u, v⟫_ℝ) (u v : PoleModel) :
    extDeriv (tameRadialConjugateForm J) 0 ![u, v] = 4 * ⟪J 0 u, v⟫_ℝ := by
  let C := compL ℝ PoleModel PoleModel ℝ
  have hα : HasFDerivAt radialDifferential radialDifferential 0 :=
    radialDifferential.hasFDerivAt
  have hcomp := hα.clm_comp hdJ.hasFDerivAt
  change HasFDerivAt (fun y => (radialDifferential y).comp (J y))
    ((C (radialDifferential 0)).comp (fderiv ℝ J 0) +
      (C.flip (J 0)).comp radialDifferential) 0 at hcomp
  simp only [_root_.map_zero, zero_comp, zero_add] at hcomp
  have hη : HasFDerivAt (fun y => radialOneForm (-(radialDifferential y).comp (J y)))
      (radialOneForm.comp (-((C.flip (J 0)).comp radialDifferential))) 0 :=
    radialOneForm.hasFDerivAt.comp 0 hcomp.neg
  rw [tameRadialConjugateForm_eq, extDeriv, hη.fderiv, alternatizeUncurryFin_apply, Fin.sum_univ_two]
  have hv : (0 : Fin 2).removeNth ![u, v] = ![v] := by
    funext i
    fin_cases i
    rfl
  have hu : (1 : Fin 2).removeNth ![u, v] = ![u] := by
    funext i
    fin_cases i
    rfl
  rw [hv, hu]
  norm_num
  change -(2 * ⟪u, J 0 v⟫_ℝ) + 2 * ⟪v, J 0 u⟫_ℝ = 4 * ⟪J 0 u, v⟫_ℝ
  have hskew := horth u (J 0 v)
  rw [hJ, inner_neg_right] at hskew
  rw [← hskew, real_inner_comm v (J 0 u)]
  ring

/-- The central lower bound on the actual Levi form in the Euclidean chart. -/
theorem tameRadialLevi_center_complexLine
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (hdJ : DifferentiableAt ℝ J 0)
    (hJ : ∀ v, J 0 (J 0 v) = -v)
    (horth : ∀ u v, ⟪J 0 u, J 0 v⟫_ℝ = ⟪u, v⟫_ℝ) (v : PoleModel) :
    extDeriv (tameRadialConjugateForm J) 0 ![v, J 0 v] = 4 * ‖v‖ ^ 2 := by
  rw [tameRadialLevi_center_apply J hdJ hJ horth, horth, real_inner_self_eq_norm_sq]

private theorem tameRadialLevi_continuousAt
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (x : PoleModel)
    (hJ : ContDiffAt ℝ 1 J x) : ContinuousAt (extDeriv (tameRadialConjugateForm J)) x := by
  have hη : ContDiffAt ℝ 1 (tameRadialConjugateForm J) x := by
    rw [tameRadialConjugateForm_eq]
    exact radialOneForm.contDiff.contDiffAt.comp x
      ((radialDifferential.contDiff.contDiffAt.clm_comp hJ).neg)
  have hf : ContinuousAt (fderiv ℝ (tameRadialConjugateForm J)) x :=
    (hη.fderiv_right (m := 0) (by norm_num)).continuousAt
  exact (alternatizeUncurryFinCLM ℝ PoleModel ℝ).continuous.continuousAt.comp hf

private theorem twoForm_sub_right (F : PoleTwoForm) (v u w : PoleModel) :
    F ![v, u - w] = F ![v, u] - F ![v, w] := by
  let e := ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  have he (z : PoleModel) : e.symm (F.curryLeft v) z = F ![v, z] :=
    DFunLike.congr_fun (e.apply_symm_apply (F.curryLeft v)) ![z]
  rw [← he, ← he, ← he]
  exact (e.symm (F.curryLeft v)).map_sub u w

private theorem twoForm_opNorm_pair (F : PoleTwoForm) (u v : PoleModel) :
    ‖F ![u, v]‖ ≤ ‖F‖ * ‖u‖ * ‖v‖ := by
  simpa [Fin.prod_univ_two, mul_assoc] using F.le_opNorm (![u, v])

/-- One fixed chart ball gives the lower bound on every complex-line evaluation
of the actual radial Levi form. The Euclidean normalization allows constant 2. -/
theorem tameRadialLevi_exists_ball_complexLine_lowerBound
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (hcJ : ContDiffAt ℝ 1 J 0)
    (hJ : ∀ v, J 0 (J 0 v) = -v)
    (horth : ∀ u v, ⟪J 0 u, J 0 v⟫_ℝ = ⟪u, v⟫_ℝ) :
    ∃ r : ℝ, 0 < r ∧ ∀ x : PoleModel, ‖x‖ < r → ∀ v : PoleModel,
      2 * ‖v‖ ^ 2 ≤ extDeriv (tameRadialConjugateForm J) x ![v, J x v] := by
  let D := extDeriv (tameRadialConjugateForm J)
  let error (x : PoleModel) := ‖D x - D 0‖ * ‖J x‖ + ‖D 0‖ * ‖J x - J 0‖
  have hD : ContinuousAt D 0 := tameRadialLevi_continuousAt J 0 hcJ
  have hcont : ContinuousAt error 0 :=
    (((hD.sub continuousAt_const).norm).mul hcJ.continuousAt.norm).add
      (continuousAt_const.mul ((hcJ.continuousAt.sub continuousAt_const).norm))
  have h0 : error 0 < 2 := by simp [error]
  have he : {x | error x < 2} ∈ 𝓝 (0 : PoleModel) :=
    hcont (gt_mem_nhds h0)
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp he
  refine ⟨r, hr, fun x hx v => ?_⟩
  have hε : error x < 2 := hball (mem_ball_zero_iff.mpr hx)
  have hterms : D x ![v, J x v] - D 0 ![v, J 0 v] =
      (D x - D 0) ![v, J x v] + D 0 ![v, (J x - J 0) v] := by
    change _ = (D x - D 0) ![v, J x v] + D 0 ![v, J x v - J 0 v]
    rw [twoForm_sub_right, ContinuousAlternatingMap.sub_apply]
    ring
  have hfirst : ‖(D x - D 0) ![v, J x v]‖ ≤ ‖D x - D 0‖ * ‖J x‖ * ‖v‖ ^ 2 := by
    calc
      _ ≤ ‖D x - D 0‖ * ‖v‖ * ‖J x v‖ := twoForm_opNorm_pair _ _ _
      _ ≤ ‖D x - D 0‖ * ‖v‖ * (‖J x‖ * ‖v‖) := by gcongr; exact (J x).le_opNorm v
      _ = _ := by ring
  have hsecond : ‖D 0 ![v, (J x - J 0) v]‖ ≤ ‖D 0‖ * ‖J x - J 0‖ * ‖v‖ ^ 2 := by
    calc
      _ ≤ ‖D 0‖ * ‖v‖ * ‖(J x - J 0) v‖ := twoForm_opNorm_pair _ _ _
      _ ≤ ‖D 0‖ * ‖v‖ * (‖J x - J 0‖ * ‖v‖) := by gcongr; exact (J x - J 0).le_opNorm v
      _ = _ := by ring
  have hbound : ‖D x ![v, J x v] - D 0 ![v, J 0 v]‖ ≤ 2 * ‖v‖ ^ 2 := by
    rw [hterms]
    calc
      _ ≤ ‖(D x - D 0) ![v, J x v]‖ + ‖D 0 ![v, (J x - J 0) v]‖ := norm_add_le _ _
      _ ≤ error x * ‖v‖ ^ 2 := by
        unfold error
        rw [add_mul]
        exact add_le_add hfirst hsecond
      _ ≤ _ := mul_le_mul_of_nonneg_right hε.le (sq_nonneg _)
  have hcentre : D 0 ![v, J 0 v] = 4 * ‖v‖ ^ 2 :=
    tameRadialLevi_center_complexLine J (hcJ.differentiableAt (by norm_num)) hJ horth v
  rw [Real.norm_eq_abs, hcentre, abs_le] at hbound
  linarith [hbound.1]

end SmoothPoincare.QAF
