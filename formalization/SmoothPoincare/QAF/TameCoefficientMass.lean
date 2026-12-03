import SmoothPoincare.QAF.TameCutoffError
import SmoothPoincare.QAF.TameHermitianTrace
import Mathlib.MeasureTheory.SpecificCodomains.Pi

/-! # Cartesian coefficient mass at a tame puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E07, checkout `ef772fc2f015`. Effective serving settings are unavailable.
The inputs are the trace and anti-invariant mass bounds for the original
primitive of master R04 (SHA-256 prefix `0f371b2609f1`).
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory SmoothPoincare.MasterTwo
open scoped ContDiff

namespace SmoothPoincare.QAF

local notation "e" => weightedCartesianTangentBasis

private theorem twoForm_abs_le_metric_on_complexLine
    (J : PoleModel →L[ℝ] PoleModel) (D : PoleTwoForm) (v : PoleModel) :
    |D ![v, J v]| ≤ ‖D‖ * tameMetric J v v := by
  have h := D.le_opNorm (![v, J v])
  simp only [Real.norm_eq_abs, Fin.prod_univ_two, Matrix.cons_val_zero,
    Matrix.cons_val_one] at h
  rw [tameMetric_eq, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq]
  exact h.trans (mul_le_mul_of_nonneg_left
    (by nlinarith only [sq_nonneg (‖v‖ - ‖J v‖)]) (norm_nonneg D))

/-- The operator norm of a test two-form controls its invariant-curvature wedge
against the physical Cartesian trace density. -/
theorem abs_tameInvariant_wedge_le
    (J : PoleModel →L[ℝ] PoleModel) (F D : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J)
    (hF : ∀ v ≠ 0, 0 < F ![v, J v]) :
    |(tameInvariantPart J F ∧[ℝ] D) e| ≤ ‖D‖ * tameHermitianTraceDensity J F := by
  have lower (T : PoleTwoForm) (v : PoleModel) :
      -‖T‖ * tameMetric J v v ≤ T ![v, J v] := by
    rw [neg_mul]
    exact (abs_le.mp (twoForm_abs_le_metric_on_complexLine J T v)).1
  have hl := tameHermitianTraceDensity_le_wedge J hJ hpos F D hF (lower D)
  have hu := tameHermitianTraceDensity_le_wedge J hJ hpos F (-D) hF (lower (-D))
  rw [norm_neg, ← neg_one_smul ℝ D, wedge_smul, ContinuousAlternatingMap.smul_apply,
    smul_eq_mul] at hu
  exact abs_le.mpr ⟨by linarith only [hl], by linarith only [hu]⟩

private def complement (k : Fin 6) : Fin 6 := ![5, 4, 3, 2, 1, 0] k

private def complementaryForm (k : Fin 6) : PoleTwoForm :=
  flatCartesianWedgeForm (complement k)

private theorem flatCoordinateFormEquiv_pair (F : PoleTwoForm) (k : Fin 6) :
    flatCoordinateFormEquiv F k =
      F ![e (increasingPair k 0), e (increasingPair k 1)] := by
  change F (e ∘ increasingPair k) = _
  congr 1
  funext i
  fin_cases i <;> rfl

private theorem abs_wedge_complementaryForm (F : PoleTwoForm) (k : Fin 6) :
    |(F ∧[ℝ] complementaryForm k) e| = |flatCoordinateFormEquiv F k| := by
  rw [tame_wedge_apply_basis]
  have hcoeff (P : PoleTwoForm) :
      P ![e 0, e 1] = flatCoordinateFormEquiv P 0 ∧
      P ![e 0, e 2] = flatCoordinateFormEquiv P 1 ∧
      P ![e 0, e 3] = flatCoordinateFormEquiv P 2 ∧
      P ![e 1, e 2] = flatCoordinateFormEquiv P 3 ∧
      P ![e 1, e 3] = flatCoordinateFormEquiv P 4 ∧
      P ![e 2, e 3] = flatCoordinateFormEquiv P 5 :=
    ⟨(flatCoordinateFormEquiv_pair P 0).symm, (flatCoordinateFormEquiv_pair P 1).symm,
      (flatCoordinateFormEquiv_pair P 2).symm, (flatCoordinateFormEquiv_pair P 3).symm,
      (flatCoordinateFormEquiv_pair P 4).symm, (flatCoordinateFormEquiv_pair P 5).symm⟩
  obtain ⟨h01, h02, h03, h12, h13, h23⟩ := hcoeff F
  obtain ⟨d01, d02, d03, d12, d13, d23⟩ := hcoeff (complementaryForm k)
  simp only [h01, h02, h03, h12, h13, h23, d01, d02, d03, d12, d13, d23]
  simp only [complementaryForm, flatCartesianWedgeForm_coordinates]
  fin_cases k <;> norm_num [complement, Pi.single_apply]

private theorem norm_flatCartesianWedgeForm_le (k : Fin 6) :
    ‖flatCartesianWedgeForm k‖ ≤ 2 := by
  apply ContinuousAlternatingMap.opNorm_le_bound _ (by norm_num)
  intro v
  have hcoord (i : Fin 4) (w : PoleModel) : weightedCartesianTangentBasis.dualBasis i w = w i := by
    rw [Module.Basis.dualBasis_apply, OrthonormalBasis.coe_toBasis_repr_apply,
      EuclideanSpace.basisFun_repr]
  rw [flatCartesianWedgeForm, covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Function.comp_apply, hcoord, Fin.prod_univ_two]
  have hmul (i j : Fin 4) : ‖v 0 i * v 1 j‖ ≤ ‖v 0‖ * ‖v 1‖ := by
    rw [norm_mul]
    exact mul_le_mul (PiLp.norm_apply_le (v 0) i) (PiLp.norm_apply_le (v 1) j)
      (norm_nonneg _) (norm_nonneg _)
  calc
    _ ≤ ‖v 0 (increasingPair k 0) * v 1 (increasingPair k 1)‖ +
        ‖v 0 (increasingPair k 1) * v 1 (increasingPair k 0)‖ := norm_sub_le _ _
    _ ≤ ‖v 0‖ * ‖v 1‖ + ‖v 0‖ * ‖v 1‖ := add_le_add (hmul _ _) (hmul _ _)
    _ = _ := by ring

/-- Each increasing Cartesian coefficient is bounded by twice the Hermitian
trace density. The fixed complementary test has operator norm at most two. -/
theorem abs_tameInvariant_cartesianCoefficient_le_traceDensity
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J)
    (hF : ∀ v ≠ 0, 0 < F ![v, J v]) (k : Fin 6) :
    |flatCoordinateFormEquiv (tameInvariantPart J F) k| ≤
      2 * tameHermitianTraceDensity J F := by
  rw [← abs_wedge_complementaryForm]
  exact (abs_tameInvariant_wedge_le J F (complementaryForm k) hJ hpos hF).trans
    (mul_le_mul_of_nonneg_right (norm_flatCartesianWedgeForm_le (complement k))
      (tameHermitianTraceDensity_pos J hJ hpos F hF).le)

/-- Each increasing Cartesian coefficient of the anti-invariant projection is
controlled in the physical coordinates by its intrinsic norm and volume density. -/
theorem abs_tameAntiInvariant_cartesianCoefficient_le
    (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J) (k : Fin 6) :
    |flatCoordinateFormEquiv (tameAntiInvariantPart J F) k| ≤
      24 * Real.sqrt (tameAntiInvariantNormSq J F) * tameMetricVolumeDensity J e := by
  rw [← abs_wedge_complementaryForm]
  have h := abs_tameAntiInvariant_wedge_le J F (complementaryForm k) hJ hpos
  have hd := tameMetricVolumeDensity_cart_pos J hJ hpos
  exact h.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
    (by have hD : ‖complementaryForm k‖ ≤ 2 := norm_flatCartesianWedgeForm_le _
        linarith only [hD] : 12*‖complementaryForm k‖ ≤ 24)
    (Real.sqrt_nonneg _)) hd.le)

/-- The trace mass and finite unhalved square give integrable actual curvature
coefficients for the original punctured primitive. The trace is measured
against Cartesian volume by its physical density. -/
theorem integrableOn_tameCurvature_of_traceDensity_and_finiteVolume
    {J : PoleModel → PoleModel →L[ℝ] PoleModel}
    {A : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ} {U : Set PoleModel} {R : ℝ}
    (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U) (hdom : roundShell 0 R ⊆ U)
    (hJ : ContinuousOn J (Metric.closedBall 0 R))
    (hcomplex : ∀ x ∈ roundShell 0 R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ roundShell 0 R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < extDeriv A x ![v, J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤)
    (htrace : IntegrableOn (fun x => tameHermitianTraceDensity (J x) (extDeriv A x))
      (roundShell 0 R) volume) :
    IntegrableOn (extDeriv A) (roundShell 0 R) volume := by
  let S := roundShell 0 R
  let F := extDeriv A
  let H (x : PoleModel) := tameInvariantPart (J x) (F x)
  let B (x : PoleModel) := tameAntiInvariantPart (J x) (F x)
  have hS : MeasurableSet S := ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)).measurableSet
  have hsub : S ⊆ Metric.closedBall (0 : PoleModel) R := fun x hx =>
    mem_closedBall_zero_iff.mpr hx.2.le
  have hF : ContinuousOn F S :=
    (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hdom
  have hH : ContinuousOn H S := by
    have hJ' := hJ.mono hsub
    have hpull := (continuous_compContinuousLinearMapCLM
      (ι := Fin 2) (G := ℝ)).comp_continuousOn hJ'
    exact (continuousOn_const (c := (1 / 2 : ℝ))).smul (hF.add (hpull.clm_apply hF))
  have hcoords : IntegrableOn (fun x => flatCoordinateFormEquiv (F x)) S volume := by
    apply integrable_pi_iff.mpr
    intro k
    let D := complementaryForm k
    have hHwedge : ContinuousOn (fun x => (H x ∧[ℝ] D) e) S := by
      simp only [← wedge_productL_apply]
      fun_prop
    have hHi : IntegrableOn (fun x => (H x ∧[ℝ] D) e) S volume := by
      refine (htrace.const_mul ‖D‖).mono' (hHwedge.aestronglyMeasurable hS) ?_
      filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx
      rw [Real.norm_eq_abs]
      exact abs_tameInvariant_wedge_le (J x) (F x) D (hcomplex x hx) (hpos x hx) (htame x hx)
    have hBi : IntegrableOn (fun x => (B x ∧[ℝ] D) e) S volume :=
      integrableOn_tameAntiInvariant_wedge (D := fun _ => D)
        hU hA hdom hJ continuousOn_const hcomplex hpos htame hfinite
    have hsplit : (fun x => (F x ∧[ℝ] D) e) =
        (fun x => (H x ∧[ℝ] D) e) + (fun x => (B x ∧[ℝ] D) e) := by
      funext x
      change (F x ∧[ℝ] D) e = (H x ∧[ℝ] D) e + (B x ∧[ℝ] D) e
      rw [← ContinuousAlternatingMap.add_apply, ← add_wedge]
      rw [show H x + B x = F x from tameInvariantPart_add_antiInvariantPart (J x) (F x)]
    have hint : IntegrableOn (fun x => (F x ∧[ℝ] D) e) S volume := hsplit ▸ (hHi.add hBi)
    have hcoeff : ContinuousOn (fun x => flatCoordinateFormEquiv (F x) k) S :=
      (continuous_apply k).comp_continuousOn
        (flatCoordinateFormEquiv.continuous.comp_continuousOn hF)
    refine hint.norm.mono' (hcoeff.aestronglyMeasurable hS) (Filter.Eventually.of_forall fun x => ?_)
    rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_wedge_complementaryForm]
  have hi := flatCoordinateFormEquiv.symm.toContinuousLinearMap.integrable_comp hcoords
  simpa only [IntegrableOn, Function.comp_apply,
    ContinuousLinearEquiv.coe_coe, ContinuousLinearEquiv.symm_apply_apply, F, S] using hi

end SmoothPoincare.QAF
