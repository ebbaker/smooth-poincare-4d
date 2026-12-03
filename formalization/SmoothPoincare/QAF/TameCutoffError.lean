import SmoothPoincare.QAF.TamePuncturedEnergy
import SmoothPoincare.QAF.TameRadialCutoff

/-! # The anti-invariant error in the radial trace test

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The derivative two-form is measured in the original Euclidean chart, while
the anti-invariant coefficient uses the Hermitian metric of the given structure.
-/

noncomputable section

open ContinuousAlternatingMap Module MeasureTheory Set
open SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace ContDiff

namespace SmoothPoincare.QAF

/-- Bound the mixed square in the fixed chart. The factor 12 allows all six
ordered complementary products and the comparison of the Hermitian unit
vectors with their Euclidean lengths. -/
theorem abs_tameAntiInvariant_wedge_le (J : PoleModel →L[ℝ] PoleModel) (F D : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J) :
    |(tameAntiInvariantPart J F ∧[ℝ] D) weightedCartesianTangentBasis| ≤
      12 * ‖D‖ * Real.sqrt (tameAntiInvariantNormSq J F) *
        tameMetricVolumeDensity J weightedCartesianTangentBasis := by
  obtain ⟨b, h1, h3, hd, hg⟩ := exists_tameUnitaryBasis J hJ hpos
  let B := tameAntiInvariantPart J F
  let n := tameAntiInvariantNormSq J F
  have hn : n = tameTwoFormBasisNormSq B b :=
    tameAntiInvariantNormSq_eq_basis_norm_sq J F b hJ h1 h3 hg hd
  have hlen (i : Fin 4) : ‖b i‖ ^ 2 ≤ 2 := by
    have h := hg i i
    simp [tameMetric_eq] at h
    nlinarith [sq_nonneg ‖J (b i)‖]
  have hD (i j : Fin 4) : |D ![b i, b j]| ≤ 2 * ‖D‖ := by
    have h := D.le_opNorm (![b i, b j])
    simp only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,
      Real.norm_eq_abs] at h
    have hh : ‖b i‖ * ‖b j‖ ≤ 2 := by nlinarith [hlen i, hlen j, sq_nonneg (‖b i‖ - ‖b j‖)]
    exact h.trans (by nlinarith [mul_le_mul_of_nonneg_left hh (norm_nonneg D)])
  have pair (i j : Fin 4) : (fun k => b (![i,j] k)) = ![b i,b j] := by
    funext k
    fin_cases k <;> rfl
  have hB (k : Fin 6) : |B (b ∘ increasingPair k)| ≤ Real.sqrt n := by
    apply Real.le_sqrt_of_sq_le
    rw [sq_abs, hn, tameTwoFormBasisNormSq]
    fin_cases k <;> dsimp [increasingPair, Function.comp_def] <;> rw [pair] <;>
      nlinarith only [sq_nonneg (B ![b 0,b 1]), sq_nonneg (B ![b 0,b 2]),
        sq_nonneg (B ![b 0,b 3]), sq_nonneg (B ![b 1,b 2]),
        sq_nonneg (B ![b 1,b 3]), sq_nonneg (B ![b 2,b 3])]
  have hterm (k : Fin 6) (i j : Fin 4) :
      |B (b ∘ increasingPair k) * D ![b i,b j]| ≤ Real.sqrt n * (2 * ‖D‖) := by
    rw [abs_mul]
    exact mul_le_mul (hB k) (hD i j) (abs_nonneg _) (Real.sqrt_nonneg _)
  have hsum : |(B ∧[ℝ] D) b| ≤ 12 * ‖D‖ * Real.sqrt n := by
    rw [tame_wedge_apply_basis]
    have h01 := abs_le.mp (hterm 0 2 3)
    have h02 := abs_le.mp (hterm 1 1 3)
    have h03 := abs_le.mp (hterm 2 1 2)
    have h12 := abs_le.mp (hterm 3 0 3)
    have h13 := abs_le.mp (hterm 4 0 2)
    have h23 := abs_le.mp (hterm 5 0 1)
    dsimp [increasingPair, Function.comp_def] at h01 h02 h03 h12 h13 h23
    simp only [pair] at h01 h02 h03 h12 h13 h23
    apply abs_le.mpr
    constructor <;> linarith only [h01.1, h01.2, h02.1, h02.2, h03.1, h03.2,
      h12.1, h12.2, h13.1, h13.2, h23.1, h23.2]
  have htop : (B ∧[ℝ] D) weightedCartesianTangentBasis =
      (B ∧[ℝ] D) b * b.det weightedCartesianTangentBasis :=
    congrArg (fun g : PoleModel [⋀^Fin 4]→ₗ[ℝ] ℝ => g weightedCartesianTangentBasis)
      ((B ∧[ℝ] D).toAlternatingMap.eq_smul_basis_det b)
  change |(B ∧[ℝ] D) weightedCartesianTangentBasis| ≤ _
  rw [htop, abs_mul, abs_of_pos hd, tameMetricVolumeDensity_eq_det J b hg _ hd]
  exact mul_le_mul_of_nonneg_right hsum hd.le


/-- A test two-form continuous through the centre has an integrable mixed error on
the full punctured ball whenever the original strictly taming curvature has finite square. -/
theorem integrableOn_tameAntiInvariant_wedge {J : PoleModel → PoleModel →L[ℝ] PoleModel}
    {A : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ} {D : PoleModel → PoleTwoForm}
    {U : Set PoleModel} {R : ℝ} (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U)
    (hdom : roundShell 0 R ⊆ U) (hJ : ContinuousOn J (Metric.closedBall 0 R))
    (hD : ContinuousOn D (Metric.closedBall 0 R))
    (hcomplex : ∀ x ∈ roundShell 0 R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ roundShell 0 R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤) :
    IntegrableOn (fun x => (tameAntiInvariantPart (J x) (extDeriv A x) ∧[ℝ] D x)
      weightedCartesianTangentBasis) (roundShell 0 R) volume := by
  let S := roundShell 0 R
  let ρ := fun x => tameMetricVolumeDensity (J x) weightedCartesianTangentBasis
  let Q := cartesianCurvatureSquareDensity A
  have hS : MeasurableSet S := ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)).measurableSet
  have sub : S ⊆ Metric.closedBall (0 : PoleModel) R := fun x hx => by
    simpa [Metric.mem_closedBall, dist_zero_right] using hx.2.le
  have hF := (DifferentialGeometry.DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hdom
  have hpull := (continuous_compContinuousLinearMapCLM
    (ι := Fin 2) (G := ℝ)).comp_continuousOn (hJ.mono sub)
  have hB : ContinuousOn (fun x => tameAntiInvariantPart (J x) (extDeriv A x)) S :=
    (continuousOn_const (c := (1/2 : ℝ))).smul (hF.sub (hpull.clm_apply hF))
  have herr : ContinuousOn (fun x => (tameAntiInvariantPart (J x) (extDeriv A x) ∧[ℝ] D x)
      weightedCartesianTangentBasis) S := by
    have hc := hD.mono sub
    simp only [← wedge_productL_apply]
    fun_prop
  have hQ : ContinuousOn Q S := by
    change ContinuousOn (fun x => ((extDeriv A x) ∧[ℝ] (extDeriv A x)) weightedCartesianTangentBasis) S
    simp only [← wedge_productL_apply]
    fun_prop
  have hρ : ContinuousOn ρ (Metric.closedBall 0 R) :=
    continuous_tameMetricVolumeDensity.comp_continuousOn hJ
  have hK := isCompact_closedBall (0 : PoleModel) R
  have hρint : IntegrableOn ρ S volume := (hρ.integrableOn_compact hK).mono_set sub
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn hD
  have posBound (x : PoleModel) (hx : x ∈ S) :
      0 < Q x ∧ tameAntiInvariantNormSq (J x) (extDeriv A x) * ρ x ≤ Q x := by
    obtain ⟨b, h1, h3, hd⟩ := hpos x hx
    rw [show tameAntiInvariantNormSq (J x) (extDeriv A x) * ρ x = _ from
      tameAntiInvariantNormSq_mul_volume _ _ (hcomplex x hx) (hpos x hx)]
    exact tame_wedge_square_pos_and_antiInvariant_bound _ _ b (hcomplex x hx) h1 h3 (htame x hx) _ hd
  have hQi : IntegrableOn Q S volume := by
    refine ⟨hQ.aestronglyMeasurable hS, (hasFiniteIntegral_iff_ofReal ?_).mpr ?_⟩
    · exact (ae_restrict_mem hS).mono fun x hx => (posBound x hx).1.le
    · exact (withDensity_apply _ hS ▸ hfinite : _)
  refine ((hρint.add hQi).const_mul (12 * |C|)).mono' (herr.aestronglyMeasurable hS) ?_
  filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx
  let n := tameAntiInvariantNormSq (J x) (extDeriv A x)
  have hr : 0 < ρ x := tameMetricVolumeDensity_cart_pos _ (hcomplex x hx) (hpos x hx)
  have hs : Real.sqrt n ≤ 1 + n := by
    by_cases hn : n < 0
    · obtain ⟨b, h1, h3, hd⟩ := hpos x hx
      have hnon := tameAntiInvariantPart_wedge_square_nonneg _ (extDeriv A x) b (hcomplex x hx) h1 h3 _ hd
      exact False.elim (hn.not_ge (div_nonneg hnon hr.le))
    · nlinarith [Real.sq_sqrt (le_of_not_gt hn), sq_nonneg (Real.sqrt n - 1)]
  have hnr : Real.sqrt n * ρ x ≤ ρ x + Q x := by
    have h := mul_le_mul_of_nonneg_right hs hr.le
    linarith only [h, (posBound x hx).2]
  have hbound := abs_tameAntiInvariant_wedge_le (J x) (extDeriv A x) (D x) (hcomplex x hx) (hpos x hx)
  rw [Real.norm_eq_abs]
  change _ ≤ 12 * |C| * (ρ x + Q x)
  calc
    _ ≤ 12 * ‖D x‖ * Real.sqrt n * ρ x := hbound
    _ = (12 * ‖D x‖) * (Real.sqrt n * ρ x) := by ring
    _ ≤ _ := mul_le_mul (by linarith only [hC x (sub hx), le_abs_self C]) hnr
      (mul_nonneg (Real.sqrt_nonneg _) hr.le) (by positivity)

end SmoothPoincare.QAF
