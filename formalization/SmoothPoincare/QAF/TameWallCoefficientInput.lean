import SmoothPoincare.QAF.TameCoefficientExtension
import Mathlib.MeasureTheory.SpecificCodomains.Pi

/-! # Euclidean coefficient norms for convolution on the given fixed germ

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The density comparison below keeps the four-dimensional Euclidean convolution
measure distinct from the intrinsic Hermitian volume in the coefficient theorem.
-/
noncomputable section
open ContinuousAlternatingMap MeasureTheory Metric Set DifferentialGeometry
open SmoothPoincare.MasterTwo
open scoped ContDiff ENNReal RealInnerProductSpace
namespace SmoothPoincare.QAF
local notation "V" => PoleModel
local notation "e" => weightedCartesianTangentBasis

/-- With respect to Lebesgue measure the entire anti-invariant two-form is in
L². The estimate uses its six Cartesian coefficients and the bounded density
of the fixed smooth metric on the closed ball. -/
theorem tameAntiInvariant_cartesian_memLp_two
    {A : V → V [⋀^Fin 1]→L[ℝ] ℝ} {J : V → V →L[ℝ] V} {U : Set V} {R : ℝ}
    (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U) (hdom : roundShell 0 R ⊆ U)
    (hJ : ContinuousOn J (closedBall 0 R))
    (hc : ∀ x ∈ closedBall 0 R, ∀ v, J x (J x v) = -v)
    (hp : ∀ x ∈ closedBall 0 R, HasPositivePairedBasis (J x))
    (ht : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤) :
    MemLp (fun x => tameAntiInvariantPart (J x) (extDeriv A x)) 2
      (volume.restrict (ball 0 R)) := by
  let S := roundShell 0 R
  let B (x : V) := tameAntiInvariantPart (J x) (extDeriv A x)
  let ρ (x : V) := tameMetricVolumeDensity (J x) e
  let n (x : V) := tameAntiInvariantNormSq (J x) (extDeriv A x)
  let Q := cartesianCurvatureSquareDensity A
  have hS : MeasurableSet S := ((isOpen_lt continuous_const continuous_norm).inter
      (isOpen_lt continuous_norm continuous_const)).measurableSet
  have sub : S ⊆ closedBall (0 : V) R := fun x hx => mem_closedBall_zero_iff.mpr hx.2.le
  have hF := (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hdom
  have hB : ContinuousOn B S := (continuousOn_const (c := (1/2:ℝ))).smul
    (hF.sub (((continuous_compContinuousLinearMapCLM (ι := Fin 2) (G := ℝ)).comp_continuousOn
      (hJ.mono sub)).clm_apply hF))
  have hQ : ContinuousOn Q S := by
    change ContinuousOn (fun x => ((extDeriv A x ∧[ℝ] extDeriv A x) e)) S
    simp only [← wedge_productL_apply]
    fun_prop
  obtain ⟨C,hC⟩ := (isCompact_closedBall (0 : V) R).exists_bound_of_continuousOn
    (continuous_tameMetricVolumeDensity.comp_continuousOn hJ)
  have pos (x : V) (hx : x ∈ S) : 0 < ρ x ∧ 0 ≤ n x ∧ n x * ρ x ≤ Q x := by
    obtain ⟨b,h1,h3,hd⟩ := hp x (sub hx)
    have hcx := hc x (sub hx)
    have hρ := tameMetricVolumeDensity_cart_pos (J x) hcx (hp x (sub hx))
    have hsq := tame_wedge_square_pos_and_antiInvariant_bound _ _ b hcx h1 h3 (ht x hx) _ hd
    refine ⟨hρ, div_nonneg (tameAntiInvariantPart_wedge_square_nonneg _ _ b hcx h1 h3 _ hd) hρ.le,?_⟩
    exact (tameAntiInvariantNormSq_mul_volume _ _ hcx (hp x (sub hx))).le.trans hsq.2
  have hQi : IntegrableOn Q S volume := by
    refine ⟨hQ.aestronglyMeasurable hS, (hasFiniteIntegral_iff_ofReal ?_).mpr ?_⟩
    · filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx
      exact (mul_nonneg (pos x hx).2.1 (pos x hx).1.le).trans (pos x hx).2.2
    · exact (withDensity_apply _ hS ▸ hfinite : _)
  have hcoords : MemLp (fun x => flatCoordinateFormEquiv (B x)) 2 (volume.restrict S) := by
    apply memLp_pi_iff.mpr
    intro k
    have hm := ((continuous_apply k).comp_continuousOn
      (flatCoordinateFormEquiv.continuous.comp_continuousOn hB)).aestronglyMeasurable (μ := volume) hS
    refine (memLp_two_iff_integrable_sq hm).mpr
      ((hQi.const_mul (576*|C|)).mono' (hm.pow 2) ?_)
    filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx
    obtain ⟨hr,hn,hq⟩ := pos x hx
    have hd : ρ x ≤ |C| := (le_abs_self _).trans ((hC x (sub hx)).trans (le_abs_self _))
    have hh := abs_tameAntiInvariant_cartesianCoefficient_le _ (extDeriv A x) (hc x (sub hx)) (hp x (sub hx)) k
    change |flatCoordinateFormEquiv (B x) k| ≤ 24*Real.sqrt (n x)*ρ x at hh
    have hs := pow_le_pow_left₀ (abs_nonneg _) hh 2
    rw [sq_abs] at hs
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    have hprod := mul_le_mul hq hd hr.le ((mul_nonneg hn hr.le).trans hq)
    change (flatCoordinateFormEquiv (B x) k)^2 ≤ 576 * |C| * Q x
    nlinarith only [hs, hprod, mul_nonneg (mul_nonneg hn hr.le)
      (sub_nonneg.mpr hd), congrArg (fun t : ℝ => 576 * t * (ρ x)^2) (Real.sq_sqrt hn)]
  have h := flatCoordinateFormEquiv.symm.toContinuousLinearMap.comp_memLp' hcoords
  rw [← Measure.restrict_congr_set (roundShell_ae_eq_ball R)]
  change MemLp (fun x => flatCoordinateFormEquiv.symm (flatCoordinateFormEquiv (B x))) 2 (volume.restrict S) at h
  simpa only [ContinuousLinearEquiv.symm_apply_apply] using h

/-- The full-ball current identity and both Euclidean convolution exponents
for a single primitive and variable extending structure. -/
theorem finiteVolume_wallCoefficientInput
    {A : V → V [⋀^Fin 1]→L[ℝ] ℝ} {J : V → V →L[ℝ] V} {U W : Set V} {R : ℝ}
    (hU : IsOpen U) (hW : IsOpen W) (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J W)
    (hAdom : {x : V | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hJdom : closedBall 0 R ⊆ W)
    (hc : ∀ x ∈ closedBall 0 R, ∀ v, J x (J x v) = -v)
    (hp : ∀ x ∈ closedBall 0 R, HasPositivePairedBasis (J x))
    (horth : ∀ u v, ⟪J 0 u,J 0 v⟫ = ⟪u,v⟫)
    (ht : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤)
    {G : V → PoleTwoForm} (hG : EqOn G (extDeriv A) (roundShell 0 R)) :
    IntegrableOn G (ball 0 R) volume ∧
    IntegrableOn (fun x => tameInvariantPart (J x) (G x)) (ball 0 R) volume ∧
    MemLp (fun x => tameAntiInvariantPart (J x) (G x)) 2 (volume.restrict (ball 0 R)) ∧
    ∀ α : V → V [⋀^Fin 1]→L[ℝ] ℝ, ContDiff ℝ ∞ α → HasCompactSupport α →
      tsupport α ⊆ ball 0 R → (∫ x in ball 0 R, (G x ∧[ℝ] extDeriv α x) e) = 0 := by
  obtain ⟨hGi,hweak⟩ := (finiteVolume_tameCoefficientExtension hU hW hR hA hJ hAdom hJdom
    hc hp horth ht hfinite).2.2 G hG
  have hB := tameAntiInvariant_cartesian_memLp_two hU hA
    (fun x hx => hAdom ⟨hx.1,hx.2.le⟩) (hJ.continuousOn.mono hJdom) hc hp ht hfinite
  have hS : MeasurableSet (roundShell 0 R) :=
    ((isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)).measurableSet
  have hB' : MemLp (fun x => tameAntiInvariantPart (J x) (G x)) 2 (volume.restrict (ball 0 R)) := by
    apply hB.ae_eq
    rw [← Measure.restrict_congr_set (roundShell_ae_eq_ball R)]
    filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx
    rw [hG hx]
  let : IsFiniteMeasure (volume.restrict (ball (0 : V) R)) := isFiniteMeasure_restrict.mpr measure_ball_ne_top
  have hsum := hGi.sub (hB'.integrable (by norm_num))
  refine ⟨hGi,?_,hB',hweak⟩
  apply hsum.congr (Filter.Eventually.of_forall fun x => ?_)
  change G x - tameAntiInvariantPart (J x) (G x) = tameInvariantPart (J x) (G x)
  exact sub_eq_iff_eq_add.mpr (tameInvariantPart_add_antiInvariantPart (J x) (G x)).symm

end SmoothPoincare.QAF
