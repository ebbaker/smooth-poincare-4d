import SmoothPoincare.QAF.RoundShellStokes
import SmoothPoincare.QAF.TameRadialCutoff
import SmoothPoincare.QAF.TamePairedFrame

/-! # The tame radial cutoff and the fixed-wall Stokes budget

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E07, round-shell integration of master R04. Checkout ef772fc2f015.
Independent serving telemetry is unavailable. The unhalved square and the outward
trace use the same positive Cartesian frame.
-/

noncomputable section

open Metric MeasureTheory Set ContinuousAlternatingMap DifferentialGeometry
open SmoothPoincare.MasterTwo
open scoped ContDiff

namespace SmoothPoincare.QAF

local notation "E" => PoleModel
local notation "e" => weightedCartesianTangentBasis
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

private theorem extDeriv_curvature_wedge_one {A θ : E → Alt 1} {U : Set E}
    (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U)
    {x : E} (hx : x ∈ U) :
    extDeriv (fun y => (extDeriv A y) ∧[ℝ] (θ y)) x =
      (extDeriv A x) ∧[ℝ] (extDeriv θ x) := by
  have hAx := hA.contDiffAt (hU.mem_nhds hx)
  have hFx := (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).contDiffAt (hU.mem_nhds hx)
  have hθx := hθ.contDiffAt (hU.mem_nhds hx)
  have hclosed : extDeriv (extDeriv A) x = 0 := extDeriv_extDeriv_apply hAx (by simp)
  have h := DifferentialForm.extDeriv_wedge_at (extDeriv A) θ
    (hFx.differentiableAt (by simp)) (hθx.differentiableAt (by simp))
  have hassoc : finCongr (Nat.add_assoc 2 1 1) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  rw [hassoc, domDomCongr_refl, hclosed] at h
  have hzero : domDomCongr (Fin.finAddFlipAssoc (m := 2) (n := 1) (p := 1))
      (0 : Alt 4) = 0 := by
    apply ContinuousAlternatingMap.ext
    intro v
    simp [domDomCongr_apply]
  simpa [← wedge_productL_apply, hzero] using h

/-- If the cutoff form vanishes on the inner sphere and agrees with the prescribed
form on the outer sphere, its bulk derivative pairs with the given curvature to
give exactly the original outward flux at the fixed wall. -/
theorem integral_roundShell_curvature_wedge_extDeriv_eq_outwardFlux
    {A θ η : E → Alt 1} {U : Set E} {r R : ℝ}
    (hU : IsOpen U) (hr : 0 < r) (hrR : r < R)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U)
    (hinner : EqOn θ 0 (sphere 0 r)) (houter : EqOn θ η (sphere 0 R)) :
    (∫ x in roundShell r R, ((extDeriv A x) ∧[ℝ] (extDeriv θ x)) e) =
      outwardRoundFlux (fun x => (extDeriv A x) ∧[ℝ] (η x)) R := by
  let β (x : E) : Alt 3 := (extDeriv A x) ∧[ℝ] (θ x)
  have hβ : ContDiffOn ℝ ∞ β U := DifferentialForm.contDiffOn_wedge_product_infty (extDeriv A) θ
    (DifferentialForm.contDiffOn_extDeriv_infty A hA hU) hθ
  have hShell : IsOpen (roundShell r R) :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  have hβ_inner : outwardRoundFlux β r = 0 := by
    have htrace : EqOn β 0 (sphere 0 r) := by
      intro x hx
      have hz : θ x = 0 := hinner hx
      simp [β, hz, ← wedge_productL_apply]
    rw [outwardRoundFlux_congr htrace]
    simp [outwardRoundFlux, cartesianFluxCoefficient]
  have hβ_outer : outwardRoundFlux β R =
      outwardRoundFlux (fun x => (extDeriv A x) ∧[ℝ] (η x)) R := by
    apply outwardRoundFlux_congr
    intro x hx
    simp only [β, houter hx]
  calc
    _ = ∫ x in roundShell r R, extDeriv β x e := by
      apply setIntegral_congr_fun hShell.measurableSet
      intro x hx
      dsimp only [β]
      rw [extDeriv_curvature_wedge_one hU hA hθ (hKU ⟨hx.1.le, hx.2.le⟩)]
    _ = _ := by
      change (∫ x in roundShell r R, extDeriv β x (EuclideanSpace.basisFun (Fin 4) ℝ)) = _
      rw [integral_roundShell_extDeriv_eq_outwardFlux_sub hU hr hrR hKU hβ,
        hβ_outer, hβ_inner, sub_zero]

/-- A smooth complex structure gives a smooth radial conjugate one-form. -/
theorem contDiffOn_tameRadialConjugateForm
    {J : E → E →L[ℝ] E} {U : Set E} (hJ : ContDiffOn ℝ ∞ J U) :
    ContDiffOn ℝ ∞ (tameRadialConjugateForm J) U := by
  let toForm := (ofSubsingletonLIE (𝕜 := ℝ) («E» := PoleModel) (F := ℝ)
    (0 : Fin 1)).toContinuousLinearMap
  let radialDifferential : E →L[ℝ] E →L[ℝ] ℝ := 2 • innerSL ℝ
  have heq : tameRadialConjugateForm J =
      fun y => toForm (-(radialDifferential y).comp (J y)) := by
    funext y
    rw [tameRadialConjugateForm, fderiv_norm_sq_apply]
    rfl
  rw [heq]
  exact toForm.contDiff.comp_contDiffOn ((radialDifferential.contDiff.contDiffOn.clm_comp hJ).neg)

private theorem fourForm_change_basis (τ : Alt 4) (b : Module.Basis (Fin 4) ℝ E) :
    τ e = τ b * b.det e :=
  congrArg (fun g : E [⋀^Fin 4]→ₗ[ℝ] ℝ => g e) (τ.toAlternatingMap.eq_smul_basis_det b)

/-- On a closed round shell in the fixed tame germ, dropping the favorable
cutoff term bounds the weighted integral of the original radial derivative by
the flux of that same curvature on the fixed outer wall. -/
theorem integral_roundShell_tameRadialCutoff_le_outwardFlux
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {U : Set E} {r R : ℝ}
    (cutoff : ℝ → ℝ) (hU : IsOpen U) (hr : 0 < r) (hrR : r < R)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J U) (hcutoff : ContDiff ℝ ∞ cutoff)
    (hmonotone : Monotone cutoff) (hcutoff_r : cutoff (r ^ 2) = 0)
    (hcutoff_R : cutoff (R ^ 2) = 1)
    (hJ_sq : ∀ x ∈ roundShell r R, ∀ v, J x (J x v) = -v)
    (hpositive : ∀ x ∈ roundShell r R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell r R, ∀ v ≠ 0, 0 < (extDeriv A x) ![v, J x v]) :
    (∫ x in roundShell r R,
      cutoff (‖x‖ ^ 2) * ((extDeriv A x) ∧[ℝ] extDeriv (tameRadialConjugateForm J) x) e) ≤
      outwardRoundFlux (fun x => (extDeriv A x) ∧[ℝ] (tameRadialConjugateForm J x)) R := by
  let η := tameRadialConjugateForm J
  let θ (x : E) := cutoff (‖x‖ ^ 2) • η x
  let K := {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R}
  have hShell_sub : roundShell r R ⊆ K := fun _ hx => ⟨hx.1.le, hx.2.le⟩
  have hShell : IsOpen (roundShell r R) :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  have hK : IsCompact K := (isCompact_closedBall (0 : E) R).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const))
    (fun _ hx => mem_closedBall_zero_iff.mpr hx.2)
  have hη : ContDiffOn ℝ ∞ η U := contDiffOn_tameRadialConjugateForm hJ
  have hc : ContDiff ℝ ∞ (fun x : E => cutoff (‖x‖ ^ 2)) := hcutoff.comp (contDiff_norm_sq ℝ)
  have hθ : ContDiffOn ℝ ∞ θ U := hc.contDiffOn.smul hη
  have hleft : EqOn θ 0 (sphere 0 r) := by
    intro x hx
    have hn : ‖x‖ = r := by simpa only [mem_sphere, dist_zero_right] using hx
    simp [θ, hn, hcutoff_r]
  have hright : EqOn θ η (sphere 0 R) := by
    intro x hx
    have hn : ‖x‖ = R := by simpa only [mem_sphere, dist_zero_right] using hx
    simp [θ, hn, hcutoff_R]
  rw [← integral_roundShell_curvature_wedge_extDeriv_eq_outwardFlux hU hr hrR hKU hA hθ
    hleft hright]
  have hcont (γ : E → Alt 1) (hγ : ContDiffOn ℝ ∞ γ U) :
      ContinuousOn (fun x => ((extDeriv A x) ∧[ℝ] (extDeriv γ x)) e) U :=
    (ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp_continuousOn
      (DifferentialForm.contDiffOn_wedge_product_infty (extDeriv A) (extDeriv γ)
        (DifferentialForm.contDiffOn_extDeriv_infty A hA hU)
        (DifferentialForm.contDiffOn_extDeriv_infty γ hγ hU)).continuousOn
  apply integral_mono_ae
  · exact ((hc.continuous.continuousOn.mul (hcont η hη)).mono hKU).integrableOn_compact
      hK |>.mono_set hShell_sub
  · exact ((hcont θ hθ).mono hKU).integrableOn_compact hK |>.mono_set hShell_sub
  · filter_upwards [ae_restrict_mem hShell.measurableSet] with x hx
    obtain ⟨b, hb1, hb3, hbpos⟩ := hpositive x hx
    have hdJ := (hJ.contDiffAt (hU.mem_nhds (hKU (hShell_sub hx)))).differentiableAt (by simp)
    have hxbound := tameRadialConjugateForm_cutoff_wedge_lowerBound J x (hJ_sq x hx) hdJ
      cutoff hmonotone (hcutoff.differentiable (by simp) _) (extDeriv A x) (htame x hx)
      b hb1 hb3
    change cutoff (‖x‖ ^ 2) * ((extDeriv A x) ∧[ℝ] (extDeriv η x)) e ≤
      ((extDeriv A x) ∧[ℝ] (extDeriv θ x)) e
    rw [fourForm_change_basis ((extDeriv A x) ∧[ℝ] (extDeriv η x)) b,
      fourForm_change_basis ((extDeriv A x) ∧[ℝ] (extDeriv θ x)) b, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right hxbound hbpos.le

end SmoothPoincare.QAF
