import SmoothPoincare.QAF.TameCutoffStokes
import SmoothPoincare.QAF.TameTraceExhaustion
import SmoothPoincare.QAF.TameHermitianTrace
import SmoothPoincare.QAF.TameCutoffError

/-! # Integrable trace from the fixed-wall budget

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E07, master R04. Checkout ef772fc2f015. Independent serving telemetry
is unavailable. Every cutoff and shell uses the original primitive and the
same outer sphere.
-/

noncomputable section

open Metric MeasureTheory Set ContinuousAlternatingMap DifferentialGeometry
open SmoothPoincare.MasterTwo
open scoped ContDiff

namespace SmoothPoincare.QAF

local notation "E" => PoleModel
local notation "e" => weightedCartesianTangentBasis
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

private theorem traceShell_integrable {τ : E → ℝ} {U : Set E} {r R : ℝ}
    (hτ : ContinuousOn τ U) (hsub : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) :
    IntegrableOn τ (roundShell r R) volume := by
  have hK : IsCompact {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} :=
    (isCompact_closedBall (0 : E) R).of_isClosed_subset
      ((isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const))
      (fun _ hx => mem_closedBall_zero_iff.mpr hx.2)
  exact ((hτ.mono hsub).integrableOn_compact hK).mono_set (fun _ hx => ⟨hx.1.le, hx.2.le⟩)

private theorem traceShell_measurable (r R : ℝ) : MeasurableSet (roundShell r R) :=
  ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)).measurableSet

/-- A nonnegative trace density controlled by the invariant radial wedge is
integrable when the anti-invariant radial wedge error is integrable. The bound
uses the curvature flux on the fixed outer wall. -/
theorem integrableOn_tameTrace_of_radial_wedge
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {U : Set E} {τ : E → ℝ} {R c : ℝ}
    (hU : IsOpen U) (hR : 0 < R) (hc : 0 < c)
    (hdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J U) (hτ : ContinuousOn τ U)
    (hcomplex : ∀ x ∈ roundShell 0 R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ roundShell 0 R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < (extDeriv A x) ![v, J x v])
    (hτ_nonneg : ∀ x ∈ roundShell 0 R, 0 ≤ τ x) :
    let η := tameRadialConjugateForm J
    let D := extDeriv η
    let error (x : E) := |(tameAntiInvariantPart (J x) (extDeriv A x) ∧[ℝ] D x) e|
    (∀ x ∈ roundShell 0 R,
      c * τ x ≤ (tameInvariantPart (J x) (extDeriv A x) ∧[ℝ] D x) e) →
    IntegrableOn error (roundShell 0 R) volume →
    IntegrableOn τ (roundShell 0 R) volume ∧
      c * (∫ x in roundShell 0 R, τ x) ≤
      outwardRoundFlux (fun x => (extDeriv A x) ∧[ℝ] η x) R + ∫ x in roundShell 0 R, error x := by
  let η := tameRadialConjugateForm J
  let D := extDeriv η
  let F := extDeriv A
  let error (x : E) := |(tameAntiInvariantPart (J x) (F x) ∧[ℝ] D x) e|
  let bulk (x : E) := (F x ∧[ℝ] D x) e
  let budget := outwardRoundFlux (fun x => F x ∧[ℝ] η x) R + ∫ x in roundShell 0 R, error x
  change (∀ x ∈ roundShell 0 R,
      c * τ x ≤ (tameInvariantPart (J x) (F x) ∧[ℝ] D x) e) →
    IntegrableOn error (roundShell 0 R) volume →
    IntegrableOn τ (roundShell 0 R) volume ∧ c * (∫ x in roundShell 0 R, τ x) ≤ budget
  intro hcoercive herr
  have hη := contDiffOn_tameRadialConjugateForm hJ
  have hbulk : ContinuousOn bulk U :=
    (ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp_continuousOn
      (DifferentialForm.contDiffOn_wedge_product_infty F D
        (DifferentialForm.contDiffOn_extDeriv_infty A hA hU)
        (DifferentialForm.contDiffOn_extDeriv_infty η hη hU)).continuousOn
  have hsub {r : ℝ} (hr : 0 < r) : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U :=
    fun _ hx => hdom ⟨hr.trans_le hx.1, hx.2⟩
  have hsubset {r : ℝ} (hr : 0 < r) : roundShell r R ⊆ roundShell 0 R :=
    fun _ hx => ⟨hr.trans hx.1, hx.2⟩
  suffices hbound : ∀ r, 0 < r → r < R → (∫ x in roundShell r R, τ x) ≤ budget / c by
    have hp := integrableOn_roundShell_of_uniform_inner_integrals volume hR hR
      (hτ.mono fun _ hx => hdom ⟨hx.1, hx.2.le⟩) hτ_nonneg
      (fun _ hr _ => traceShell_integrable hτ (hsub hr))
      (fun r hr hrsmall => hbound r hr (hrsmall.trans_le (min_le_right R R)))
    exact ⟨hp.1, by simpa only [mul_comm c] using (le_div_iff₀ hc).mp hp.2⟩
  intro r hr hrR
  have hr₂ : 0 < r / 2 := by linarith
  have hr₂r : r / 2 < r := by linarith
  have hwall : 4 * (r / 2) ^ 2 ≤ R ^ 2 := by nlinarith [sq_nonneg (R - r)]
  let u (x : E) := tameInnerCutoff (r / 2) (‖x‖ ^ 2)
  let W := roundShell r R
  let V := roundShell (r / 2) R
  have hV : V ⊆ roundShell 0 R := hsubset hr₂
  have hWV : W ⊆ V := fun _ hx => ⟨hr₂r.trans hx.1, hx.2⟩
  have hu : Continuous u := ((tameInnerCutoff_contDiff (r / 2)).comp (contDiff_norm_sq ℝ)).continuous
  have hintτ : IntegrableOn (fun x => u x * (c * τ x)) V volume :=
    traceShell_integrable (hu.continuousOn.mul (continuousOn_const.mul hτ)) (hsub hr₂)
  have hintbulk : IntegrableOn (fun x => u x * bulk x) V volume :=
    traceShell_integrable (hu.continuousOn.mul hbulk) (hsub hr₂)
  have herrV : IntegrableOn error V volume := herr.mono_set hV
  have hpoint (x : E) (hx : x ∈ V) : u x * (c * τ x) ≤ u x * bulk x + error x := by
    let H := tameInvariantPart (J x) (F x)
    let B := tameAntiInvariantPart (J x) (F x)
    have hsplit : (H ∧[ℝ] D x) e + (B ∧[ℝ] D x) e = bulk x := by
      change _ = (F x ∧[ℝ] D x) e
      rw [← ContinuousAlternatingMap.add_apply, ← add_wedge,
        tameInvariantPart_add_antiInvariantPart]
    have hun := tameInnerCutoff_nonneg (r / 2) (‖x‖ ^ 2)
    have hule := tameInnerCutoff_le_one (r / 2) (‖x‖ ^ 2)
    change 0 ≤ u x at hun
    change u x ≤ 1 at hule
    have hco : c * τ x ≤ (H ∧[ℝ] D x) e := hcoercive x (hV hx)
    have herror : -((B ∧[ℝ] D x) e) ≤ error x := neg_le_abs _
    have he_nonneg : 0 ≤ error x := abs_nonneg _
    have hcore : c * τ x ≤ bulk x + error x := by linarith only [hco, hsplit, herror]
    calc
      _ ≤ u x * (bulk x + error x) := mul_le_mul_of_nonneg_left hcore hun
      _ = u x * bulk x + u x * error x := mul_add _ _ _
      _ ≤ _ := add_le_add le_rfl (mul_le_of_le_one_left he_nonneg hule)
  have hcompare : (∫ x in V, u x * (c * τ x)) ≤
      (∫ x in V, u x * bulk x) + ∫ x in V, error x := by
    rw [← integral_add hintbulk herrV]
    exact setIntegral_mono_on hintτ (hintbulk.add herrV) (traceShell_measurable _ _) hpoint
  have hflux : (∫ x in V, u x * bulk x) ≤ outwardRoundFlux (fun x => F x ∧[ℝ] η x) R :=
    integral_roundShell_tameRadialCutoff_le_outwardFlux (tameInnerCutoff (r / 2)) hU hr₂
      (hr₂r.trans hrR) (hsub hr₂) hA hJ (tameInnerCutoff_contDiff _) (tameInnerCutoff_monotone _)
      (tameInnerCutoff_eq_zero le_rfl) (tameInnerCutoff_eq_one hr₂ hwall)
      (fun x hx => hcomplex x (hV hx)) (fun x hx => hpos x (hV hx)) (fun x hx => htame x (hV hx))
  have herror_int : (∫ x in V, error x) ≤ ∫ x in roundShell 0 R, error x :=
    setIntegral_mono_set herr (ae_of_all _ fun _ => abs_nonneg _) (ae_of_all _ hV)
  have hsmall : (∫ x in W, c * τ x) = ∫ x in W, u x * (c * τ x) := by
    apply setIntegral_congr_fun (traceShell_measurable _ _)
    intro x hx
    have hxr : r < ‖x‖ := hx.1
    have hux : u x = 1 := by
      apply tameInnerCutoff_eq_one hr₂
      nlinarith [sq_nonneg (‖x‖ - r)]
    change c * τ x = u x * (c * τ x)
    rw [hux, one_mul]
  have hpositive : 0 ≤ᵐ[volume.restrict V] fun x => u x * (c * τ x) := by
    filter_upwards [ae_restrict_mem (traceShell_measurable (r / 2) R)] with x hx
    exact mul_nonneg (tameInnerCutoff_nonneg _ _) (mul_nonneg hc.le (hτ_nonneg x (hV hx)))
  apply (le_div_iff₀ hc).mpr
  rw [mul_comm, ← integral_const_mul]
  change (∫ x in W, c * τ x) ≤ budget
  rw [hsmall]
  exact (setIntegral_mono_set hintτ hpositive (ae_of_all _ hWV)).trans
    (hcompare.trans (add_le_add hflux herror_int))

/-- Finite unhalved curvature-square volume on the fixed tame punctured ball
gives an integrable Hermitian trace against its own metric volume. The one
positive Levi bound supplies the same constant on every inner shell. -/
theorem integrableOn_tameHermitianTraceDensity_of_finiteVolume
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {U V : Set E} {R c : ℝ}
    (hU : IsOpen U) (hV : IsOpen V) (hR : 0 < R) (hc : 0 < c)
    (hAdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hJdom : closedBall (0 : E) R ⊆ V)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J V)
    (hcomplex : ∀ x ∈ roundShell 0 R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ roundShell 0 R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < (extDeriv A x) ![v, J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤)
    (hLevi : ∀ x ∈ roundShell 0 R, ∀ v,
      c * ‖v‖ ^ 2 ≤ extDeriv (tameRadialConjugateForm J) x ![v, J x v]) :
    let η := tameRadialConjugateForm J
    let D := extDeriv η
    let τ (x : E) := tameHermitianTraceDensity (J x) (extDeriv A x)
    IntegrableOn τ (roundShell 0 R) volume ∧
      c * (∫ x in roundShell 0 R, τ x) ≤
      outwardRoundFlux (fun x => (extDeriv A x) ∧[ℝ] η x) R +
        ∫ x in roundShell 0 R, |(tameAntiInvariantPart (J x) (extDeriv A x) ∧[ℝ] D x) e| := by
  let η := tameRadialConjugateForm J
  let D := extDeriv η
  let F := extDeriv A
  let τ (x : E) := tameHermitianTraceDensity (J x) (F x)
  let W := U ∩ V
  have hW : IsOpen W := hU.inter hV
  have hAW : ContDiffOn ℝ ∞ A W := hA.mono inter_subset_left
  have hJW : ContDiffOn ℝ ∞ J W := hJ.mono inter_subset_right
  have hdomW : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ W :=
    fun _ hx => ⟨hAdom hx, hJdom (mem_closedBall_zero_iff.mpr hx.2)⟩
  have hF : ContDiffOn ℝ ∞ F W := DifferentialForm.contDiffOn_extDeriv_infty A hAW hW
  have hJcont : ContinuousOn J W := hJW.continuousOn
  have hFcont : ContinuousOn F W := hF.continuousOn
  have hJF : ContinuousOn (fun x : E => (J x, F x)) W :=
    hJcont.prodMk hFcont
  have hτ : ContinuousOn τ W := by
    change ContinuousOn (fun x : E =>
      (fun a : (E →L[ℝ] E) × PoleTwoForm => tameHermitianTraceDensity a.1 a.2) (J x, F x)) W
    exact continuous_tameHermitianTraceDensity.comp_continuousOn' hJF
  have hτpos (x : E) (hx : x ∈ roundShell 0 R) : 0 ≤ τ x :=
    (tameHermitianTraceDensity_pos (J x) (hcomplex x hx) (hpos x hx) (F x) (htame x hx)).le
  have hcoercive (x : E) (hx : x ∈ roundShell 0 R) :
      c * τ x ≤ (tameInvariantPart (J x) (F x) ∧[ℝ] D x) e :=
    tameHermitianTraceDensity_le_wedge (J x) (hcomplex x hx) (hpos x hx) (F x) (D x)
      (htame x hx) (tameComplexLine_metric_lowerBound (J x) (hcomplex x hx) (D x) c (hLevi x hx))
  have hDsmooth : ContDiffOn ℝ ∞ D V :=
    DifferentialForm.contDiffOn_extDeriv_infty η (contDiffOn_tameRadialConjugateForm hJ) hV
  have hD : ContinuousOn D (closedBall (0 : E) R) := hDsmooth.continuousOn.mono hJdom
  have herr := integrableOn_tameAntiInvariant_wedge (D := D) hU hA
    (fun _ hx => hAdom ⟨hx.1, hx.2.le⟩) (hJ.continuousOn.mono hJdom) hD hcomplex hpos htame hfinite
  exact integrableOn_tameTrace_of_radial_wedge (A := A) (J := J) (τ := τ)
    hW hR hc hdomW hAW hJW hτ hcomplex hpos htame hτpos hcoercive herr.abs

end SmoothPoincare.QAF
