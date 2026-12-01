import SmoothPoincare.MasterTwo.WeightedCylinderMeasure
import SmoothPoincare.MasterTwo.FrozenCylinderSchur
import Mathlib.Analysis.SpecialFunctions.Pow.Integral

/-! # The middle part of the signed-cylinder Schur estimate

Prepared for Edward B. Baker III with Codex assistance, 1 December 2026.
The punctured Cartesian polar change of measure computes the angular and
logarithmic integral together, including the diagonal singularity.
-/

noncomputable section
open MeasureTheory Set Metric
open scoped ENNReal

namespace SmoothPoincare.MasterTwo

private abbrev UnitLink := sphere (0 : PoleModel) 1

private def inverseCube (x : PoleModel) : ℝ≥0∞ := ENNReal.ofReal (‖x‖ ^ 3)⁻¹

private theorem inverseCube_ball_finite :
    (∫⁻ x in ball (0 : PoleModel) 4, inverseCube x) < ⊤ := by
  have hi : IntegrableOn (fun x : PoleModel => (‖x‖ ^ 3)⁻¹) (ball 0 4) := by
    refine integrableOn_ball_of_norm_le_rpow (C := 1) (α := 3) ?_ ?_ ?_ ?_
    · norm_num [PoleModel]
    · norm_num [PoleModel]
    · filter_upwards with x
      rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), one_mul,
        Real.rpow_neg (norm_nonneg _)]
      norm_cast
    · exact ((continuous_norm.pow 3).measurable.inv.aestronglyMeasurable :
        AEStronglyMeasurable (fun x : PoleModel => (‖x‖ ^ 3)⁻¹) volume)
  exact (hasFiniteIntegral_iff_ofReal (Filter.Eventually.of_forall fun _ => by positivity)).mp
    hi.hasFiniteIntegral

private theorem shifted_inverseCube_shell_le (ω : UnitLink) :
    (∫⁻ x in {y : PoleModel | 1/2 ≤ ‖y‖ ∧ ‖y‖ ≤ 2}, inverseCube (x - ω)) ≤
      ∫⁻ x in ball (0 : PoleModel) 4, inverseCube x := by
  have hω : ‖(ω : PoleModel)‖ = 1 := mem_sphere_zero_iff_norm.mp ω.property
  have hsub : {y : PoleModel | 1/2 ≤ ‖y‖ ∧ ‖y‖ ≤ 2} ⊆ (fun x : PoleModel => x - ω) ⁻¹'
      ball 0 4 := by
    intro x hx
    have h := norm_sub_le x (ω : PoleModel)
    rw [hω] at h
    have hx' : ‖x‖ ≤ 2 := hx.2
    simpa [mem_ball, dist_zero_right] using h.trans_lt (by linarith)
  calc
    _ ≤ ∫⁻ x in (fun x : PoleModel => x - ω) ⁻¹' ball 0 4, inverseCube (x - ω) :=
      lintegral_mono_set hsub
    _ = ∫⁻ x in ball (0 : PoleModel) 4, inverseCube x := by
      rw [← lintegral_indicator measurableSet_ball,
        ← lintegral_indicator (measurable_sub_const (ω : PoleModel) measurableSet_ball)]
      refine Eq.trans (lintegral_congr fun x => ?_) 
        (lintegral_add_right_eq_self ((ball (0 : PoleModel) 4).indicator inverseCube)
          (-(ω : PoleModel)))
      rw [← sub_eq_add_neg]
      classical
      by_cases h : x - (ω : PoleModel) ∈ ball 0 4 <;>
        simp [h, show x ∈ (fun x : PoleModel => x - ω) ⁻¹' ball 0 4 ↔
          x - (ω : PoleModel) ∈ ball 0 4 from Iff.rfl]

def frozenCylinderSchurKernel (δ : ℝ) (θ ω : UnitLink) (t : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (Real.exp (-δ * t) / (2 * Real.pi ^ 2)) *
    inverseCube (Real.exp t • (θ : PoleModel) - ω)

/-- Either sphere direction may be held fixed while the other direction and
the logarithmic difference are integrated over the middle strip. -/
theorem frozenCylinderSchur_middle :
    ∃ C : ℝ≥0∞, C < ⊤ ∧ ∀ (δ : ℝ), -3 < δ → δ < 0 → ∀ ω : UnitLink,
      (∫⁻ θ, ∫⁻ t in Icc (-Real.log 2) (Real.log 2), frozenCylinderSchurKernel δ θ ω t
        ∂volume ∂(volume : Measure PoleModel).toSphere) ≤ C := by
  let J := Icc (-Real.log 2) (Real.log 2)
  refine ⟨ENNReal.ofReal (128 / (2 * Real.pi ^ 2)) *
    (∫⁻ x in ball (0 : PoleModel) 4, inverseCube x),
    ENNReal.mul_lt_top ENNReal.ofReal_lt_top inverseCube_ball_finite, ?_⟩
  intro δ hl hr ω
  let F : UnitLink × ℝ → ℝ≥0∞ := (Prod.snd ⁻¹' J).indicator
    (fun a => frozenCylinderSchurKernel δ a.1 ω a.2)
  have hF : Measurable F := by
    apply Measurable.indicator _ (measurable_snd measurableSet_Icc)
    unfold frozenCylinderSchurKernel inverseCube
    fun_prop
  have hpolar := cylinderPolarEnergy F hF
  simp_rw [← lintegral_indicator measurableSet_Icc]
  have hFapply (θ : UnitLink) (t : ℝ) :
      J.indicator (frozenCylinderSchurKernel δ θ ω) t = F (θ,t) := by
    classical
    by_cases h : t ∈ J <;> simp [F, h]
  have hFInt :
      (∫⁻ θ : UnitLink, ∫⁻ t, (Icc (-Real.log 2) (Real.log 2)).indicator
        (frozenCylinderSchurKernel δ θ ω) t ∂volume ∂(volume : Measure PoleModel).toSphere) =
      ∫⁻ θ, ∫⁻ t, F (θ,t) ∂volume ∂(volume : Measure PoleModel).toSphere := by
    exact lintegral_congr fun θ => lintegral_congr (hFapply θ)
  rw [hFInt, ← hpolar]
  let S := {y : PoleModel | 1/2 ≤ ‖y‖ ∧ ‖y‖ ≤ 2}
  have hS : MeasurableSet S := (isClosed_le continuous_const continuous_norm).inter
    (isClosed_le continuous_norm continuous_const) |>.measurableSet
  let c := ENNReal.ofReal (128 / (2 * Real.pi ^ 2))
  calc
    _ ≤ ∫⁻ x : ({0}ᶜ : Set PoleModel),
        S.indicator (fun y => c * inverseCube (y - ω)) x
          ∂(volume : Measure PoleModel).comap Subtype.val := by
      apply lintegral_mono
      intro x
      change ENNReal.ofReal ((‖(x : PoleModel)‖ ^ 4)⁻¹) *
        F ((homeomorphUnitSphereProd PoleModel x).1, Real.log ‖(x : PoleModel)‖) ≤
          S.indicator (fun y => c * inverseCube (y - ω)) x
      have hx : 0 < ‖(x : PoleModel)‖ := norm_pos_iff.mpr x.property
      by_cases h : Real.log ‖(x : PoleModel)‖ ∈ J
      · have htwo : 0 < (2 : ℝ) := by norm_num
        have hlog : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
        have h₁ : 1/2 ≤ ‖(x : PoleModel)‖ := by
          have h' := Real.exp_le_exp.mpr h.1
          simpa [Real.exp_neg, Real.exp_log htwo, Real.exp_log hx, one_div] using h'
        have h₂ : ‖(x : PoleModel)‖ ≤ 2 := by
          have h' := Real.exp_le_exp.mpr h.2
          simpa [Real.exp_log htwo, Real.exp_log hx] using h'
        have hcart : Real.exp (Real.log ‖(x : PoleModel)‖) •
            ((homeomorphUnitSphereProd PoleModel x).1 : PoleModel) = (x : PoleModel) := by
          rw [Real.exp_log hx]
          rw [homeomorphUnitSphereProd_apply_fst_coe]
          rw [smul_smul, mul_inv_cancel₀ hx.ne', one_smul]
        have hexp : Real.exp (-δ * Real.log ‖(x : PoleModel)‖) ≤ 8 := by
          calc
            _ ≤ Real.exp (3 * Real.log 2) := by
              apply Real.exp_le_exp.mpr
              exact (mul_le_mul_of_nonneg_left h.2 (by linarith)).trans
                (mul_le_mul_of_nonneg_right (by linarith) hlog)
            _ = 8 := by rw [mul_comm, Real.exp_mul, Real.exp_log htwo]; norm_num
        have hpow : (‖(x : PoleModel)‖ ^ 4)⁻¹ ≤ 16 := by
          apply inv_le_of_inv_le₀ (by positivity)
          norm_num
          have hh := pow_le_pow_left₀ (by norm_num) h₁ 4
          norm_num at hh
          exact hh
        rw [show F ((homeomorphUnitSphereProd PoleModel x).1, Real.log ‖(x : PoleModel)‖) =
            frozenCylinderSchurKernel δ (homeomorphUnitSphereProd PoleModel x).1 ω
              (Real.log ‖(x : PoleModel)‖) by exact indicator_of_mem h _]
        rw [indicator_of_mem (show (x : PoleModel) ∈ S from ⟨h₁,h₂⟩)]
        unfold frozenCylinderSchurKernel c
        rw [hcart, ← mul_assoc, ← ENNReal.ofReal_mul (by positivity)]
        gcongr
        rw [← mul_div_assoc]
        apply div_le_div_of_nonneg_right _ (by positivity)
        calc
          _ ≤ 16 * 8 := mul_le_mul hpow hexp (by positivity) (by norm_num)
          _ = _ := by norm_num
      · rw [show F ((homeomorphUnitSphereProd PoleModel x).1, Real.log ‖(x : PoleModel)‖) = 0
            from indicator_of_notMem h _, mul_zero]
        exact zero_le
    _ ≤ ∫⁻ x, S.indicator (fun y => c * inverseCube (y - ω)) x := by
      rw [lintegral_subtype_comap (measurableSet_singleton _).compl]
      exact lintegral_mono' Measure.restrict_le_self le_rfl
    _ = c * (∫⁻ x in S, inverseCube (x - ω)) := by
      rw [lintegral_indicator hS, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    _ ≤ _ := by
      exact mul_le_mul' le_rfl (shifted_inverseCube_shell_le ω)

private theorem link_chord_symm (θ ω : UnitLink) (r : ℝ) :
    ‖r • (θ : PoleModel) - ω‖ = ‖r • (ω : PoleModel) - θ‖ := by
  have hθ := mem_sphere_zero_iff_norm.mp θ.property
  have hω := mem_sphere_zero_iff_norm.mp ω.property
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [norm_sub_sq_real, norm_sub_sq_real, norm_smul, norm_smul,
    real_inner_smul_left, real_inner_smul_left, real_inner_comm _ (θ : PoleModel), hθ, hω]

private theorem radial_majorants (δ t : ℝ) (θ ω : UnitLink) :
    (t ≤ -Real.log 2 →
      frozenCylinderSchurKernel δ θ ω t ≤ ENNReal.ofReal ((8 / (2 * Real.pi ^ 2)) *
        Real.exp (-δ * t))) ∧
    (Real.log 2 < t →
      frozenCylinderSchurKernel δ θ ω t ≤ ENNReal.ofReal ((8 / (2 * Real.pi ^ 2)) *
        Real.exp (-(3 + δ) * t))) := by
  have hθ := mem_sphere_zero_iff_norm.mp θ.property
  have hω := mem_sphere_zero_iff_norm.mp ω.property
  have hscaled : ‖Real.exp t • (θ : PoleModel)‖ = Real.exp t := by
    rw [norm_smul, hθ, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), mul_one]
  have hπ : 0 < 2 * Real.pi ^ 2 := by positivity
  constructor
  · intro ht
    have h := Real.exp_le_exp.mpr ht
    rw [Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 2)] at h
    have hdist : 1/2 ≤ ‖Real.exp t • (θ : PoleModel) - ω‖ := by
      have h' := norm_sub_norm_le (ω : PoleModel) (Real.exp t • (θ : PoleModel))
      rw [hω, hscaled, norm_sub_rev] at h'
      linarith
    have hdist' : 0 < ‖Real.exp t • (θ : PoleModel) - ω‖ :=
      (by norm_num : (0 : ℝ) < 1/2).trans_le hdist
    have hcube : (‖Real.exp t • (θ : PoleModel) - ω‖ ^ 3)⁻¹ ≤ 8 := by
      have hp := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1/2) hdist 3
      calc
        _ ≤ ((1/2 : ℝ)^3)⁻¹ := (inv_le_inv₀ (pow_pos hdist' 3) (by norm_num)).mpr hp
        _ = _ := by norm_num
    unfold frozenCylinderSchurKernel inverseCube
    rw [← ENNReal.ofReal_mul (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    calc
      _ ≤ (Real.exp (-δ * t) / (2 * Real.pi ^ 2)) * 8 :=
        mul_le_mul_of_nonneg_left hcube (by positivity)
      _ = _ := by ring
  · intro ht
    have h := Real.exp_le_exp.mpr ht.le
    rw [Real.exp_log (by norm_num : (0 : ℝ) < 2)] at h
    have hdist : Real.exp t / 2 ≤ ‖Real.exp t • (θ : PoleModel) - ω‖ := by
      have h' := norm_sub_norm_le (Real.exp t • (θ : PoleModel)) (ω : PoleModel)
      rw [hω, hscaled] at h'
      linarith
    have hdist' : 0 < ‖Real.exp t • (θ : PoleModel) - ω‖ :=
      (by positivity : 0 < Real.exp t / 2).trans_le hdist
    have hcube : (‖Real.exp t • (θ : PoleModel) - ω‖ ^ 3)⁻¹ ≤
        ((Real.exp t / 2)^3)⁻¹ :=
      (inv_le_inv₀ (pow_pos hdist' 3) (by positivity)).mpr
        (pow_le_pow_left₀ (by positivity) hdist 3)
    unfold frozenCylinderSchurKernel inverseCube
    rw [← ENNReal.ofReal_mul (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    calc
      _ ≤ (Real.exp (-δ * t) / (2 * Real.pi ^ 2)) * ((Real.exp t / 2)^3)⁻¹ :=
        mul_le_mul_of_nonneg_left hcube (by positivity)
      _ = _ := by
        rw [show -(3 + δ) * t = -δ * t + -(t * 3) by ring, Real.exp_add, Real.exp_neg,
          Real.exp_mul]
        field_simp
        rw [← Real.exp_nat_mul]
        ring_nf

/-- The full logarithmic kernel has uniformly finite row and column masses
at each weight in the open strip. Both radial bounds use the checked
exponential integrals, while the Cartesian polar bound controls the diagonal. -/
theorem frozenCylinderSchur_rows_cols (δ : ℝ) (hl : -3 < δ) (hr : δ < 0) :
    ∃ C : ℝ≥0∞, C < ⊤ ∧
      (∀ (u : ℝ) (θ : UnitLink),
        (∫⁻ ω, ∫⁻ v, frozenCylinderSchurKernel δ θ ω (u - v)
          ∂volume ∂(volume : Measure PoleModel).toSphere) ≤ C) ∧
      (∀ (v : ℝ) (ω : UnitLink),
        (∫⁻ θ, ∫⁻ u, frozenCylinderSchurKernel δ θ ω (u - v)
          ∂volume ∂(volume : Measure PoleModel).toSphere) ≤ C) := by
  let a := Real.log 2
  let d := 8 / (2 * Real.pi ^ 2)
  let low := fun t : ℝ => Real.exp (-δ * t)
  let high := fun t : ℝ => Real.exp (-(3 + δ) * t)
  let μ := (volume : Measure PoleModel).toSphere
  let l := ENNReal.ofReal d * ENNReal.ofReal (Real.exp (δ * a) / (-δ))
  let h := ENNReal.ofReal d * ENNReal.ofReal (Real.exp (-(3 + δ) * a) / (3 + δ))
  obtain ⟨m, hm, hmid⟩ := frozenCylinderSchur_middle
  have hlmass : l < ⊤ := ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top
  have hhmass : h < ⊤ := ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top
  let C := (l + h) * μ univ + m
  have hC : C < ⊤ := ENNReal.add_lt_top.mpr
    ⟨ENNReal.mul_lt_top (ENNReal.add_lt_top.mpr ⟨hlmass, hhmass⟩) (measure_lt_top _ _), hm⟩
  have hlow (θ ω : UnitLink) :
      (∫⁻ t in Iic (-a), frozenCylinderSchurKernel δ θ ω t) ≤ l := by
    calc
      _ ≤ ∫⁻ t in Iic (-a), ENNReal.ofReal (d * low t) := by
        apply lintegral_mono_ae
        filter_upwards [self_mem_ae_restrict measurableSet_Iic] with t ht
        exact (radial_majorants δ t θ ω).1 ht
      _ = _ := by
        simp_rw [ENNReal.ofReal_mul (by dsimp [d]; positivity : 0 ≤ d)]
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        obtain ⟨hi, he⟩ := frozenCylinderSchur_lowerTail δ a hr
        rw [← ofReal_integral_eq_lintegral_ofReal hi (Filter.Eventually.of_forall fun _ => by
          dsimp [low]; positivity), he]
  have hhigh (θ ω : UnitLink) :
      (∫⁻ t in Ioi a, frozenCylinderSchurKernel δ θ ω t) ≤ h := by
    calc
      _ ≤ ∫⁻ t in Ioi a, ENNReal.ofReal (d * high t) := by
        apply lintegral_mono_ae
        filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with t ht
        exact (radial_majorants δ t θ ω).2 ht
      _ = _ := by
        simp_rw [ENNReal.ofReal_mul (by dsimp [d]; positivity : 0 ≤ d)]
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        obtain ⟨hi, he⟩ := frozenCylinderSchur_upperTail δ a hl
        rw [← ofReal_integral_eq_lintegral_ofReal hi (Filter.Eventually.of_forall fun _ => by
          dsimp [high]; positivity), he]
  have hu : (Iic (-a) ∪ Ioi a) ∪ Icc (-a) a = univ := by
    ext t
    simp only [mem_union, mem_Iic, mem_Ioi, mem_Icc, mem_univ, iff_true]
    rcases le_or_gt t (-a) with ht | ht
    · exact Or.inl (Or.inl ht)
    rcases le_or_gt t a with ha | ha
    · exact Or.inr ⟨ht.le, ha⟩
    · exact Or.inl (Or.inr ha)
  have hwhole (ω : UnitLink) :
      (∫⁻ θ, ∫⁻ t, frozenCylinderSchurKernel δ θ ω t ∂volume ∂μ) ≤ C := by
    calc
      _ ≤ ∫⁻ θ, ((l + h) + ∫⁻ t in Icc (-a) a, frozenCylinderSchurKernel δ θ ω t) ∂μ := by
        apply lintegral_mono
        intro θ
        change (∫⁻ t, frozenCylinderSchurKernel δ θ ω t) ≤
          (l + h) + ∫⁻ t in Icc (-a) a, frozenCylinderSchurKernel δ θ ω t
        conv_lhs => rw [← Measure.restrict_univ (μ := (volume : Measure ℝ)), ← hu]
        apply (lintegral_union_le _ _ _).trans
        exact add_le_add ((lintegral_union_le _ _ _).trans
          (add_le_add (hlow θ ω) (hhigh θ ω))) le_rfl
      _ = (l + h) * μ univ + ∫⁻ θ, ∫⁻ t in Icc (-a) a, frozenCylinderSchurKernel δ θ ω t ∂volume ∂μ := by
        rw [lintegral_add_left measurable_const, lintegral_const]
      _ ≤ C := add_le_add_right (hmid δ hl hr ω) _
  refine ⟨C, hC, ?_, ?_⟩
  · intro u θ
    apply le_trans ?_ (hwhole θ)
    apply le_of_eq
    apply lintegral_congr
    intro ω
    have hs (t : ℝ) : frozenCylinderSchurKernel δ θ ω t =
        frozenCylinderSchurKernel δ ω θ t := by
      simp only [frozenCylinderSchurKernel, inverseCube, link_chord_symm θ ω]
    simp_rw [hs]
    let f := frozenCylinderSchurKernel δ ω θ
    calc
      _ = ∫⁻ v : ℝ, f (-v + u) := by simp only [f, sub_eq_add_neg, add_comm u]
      _ = ∫⁻ v : ℝ, f (v + u) := lintegral_neg_eq_self (fun v => f (v + u))
      _ = _ := lintegral_add_right_eq_self f u
  · intro v ω
    apply le_trans ?_ (hwhole ω)
    apply le_of_eq
    apply lintegral_congr
    intro θ
    simp only [sub_eq_add_neg]
    exact lintegral_add_right_eq_self _ (-v)

end SmoothPoincare.MasterTwo
