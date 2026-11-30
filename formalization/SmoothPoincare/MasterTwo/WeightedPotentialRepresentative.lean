import SmoothPoincare.MasterTwo.WeightedPrimalDistribution
import DifferentialGeometry.Geometry.Metric.PointwiseInner.Bounds
import Mathlib.MeasureTheory.Function.LpSpace.InfiniteSum

/-! # Physical values of completed marked potentials

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and the frozen primal transposition module. Actual serving model
and effort are unavailable.

A rapidly convergent sequence of original potentials has summable weighted
value increments. The pointwise physical frame is used only inside each fibre.
The scalar increment lengths supply a global square-integrable majorant.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Filter Set
open scoped Bundle Manifold ContDiff Topology RealInnerProductSpace ENNReal

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M)
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "μ" => poleGaugeVolume I e g
local notation "h" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "ι(" δ ")" => integratedTestInclusion (poleGaugePotentialPairing I e g δ) μ

private def value (a : poleGaugeTests I (p := p)) (x : poleOpen p) : TangentSpace I x :=
  polePotentialSharp I h a.val x

omit [SigmaCompactSpace (poleOpen p)] in
private theorem value_sub (a b : poleGaugeTests I (p := p)) (x : poleOpen p) :
    value g e (a - b) x = value g e a x - value g e b x := by
  let L := (ContinuousAlternatingMap.ofSubsingletonLIE
    (𝕜 := ℝ) (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm
  have hs : (a - b).val x = a.val x - b.val x := by
    rw [Submodule.coe_sub, DifferentialForm.sub_apply]
    let u : TangentSpace I x [⋀^Fin 1]→L[ℝ] ℝ := a.val x
    let v : TangentSpace I x [⋀^Fin 1]→L[ℝ] ℝ := b.val x
    change u + (-1 : ℝ) • v = u - v
    exact (congrArg (u + ·) (neg_one_smul ℝ v)).trans (sub_eq_add_neg u v).symm
  change (metricFlatMap h x).symm (L ((a - b).val x)).toLinearMap =
    (metricFlatMap h x).symm (L (a.val x)).toLinearMap -
    (metricFlatMap h x).symm (L (b.val x)).toLinearMap
  rw [hs, map_sub, ContinuousLinearMap.toLinearMap_sub, map_sub]

omit [SigmaCompactSpace (poleOpen p)] in
private theorem value_eq_zero (a : poleGaugeTests I (p := p)) (x : poleOpen p)
    (ha : a.val x = 0) : value g e a x = 0 := by
  unfold value polePotentialSharp metricSharp
  rw [ha, map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero]

private def lengthAt (x : poleOpen p) (v : TangentSpace I x) : ℝ :=
  Real.sqrt ((h).inner x v v)

omit [SigmaCompactSpace (poleOpen p)] in
private theorem lengthAt_eq_coord_norm (x : poleOpen p) (v : TangentSpace I x) :
    lengthAt g e x v = ‖(euclideanNormalFrame h x).symm v‖ := by
  simpa only [lengthAt, ContinuousLinearEquiv.apply_symm_apply] using
    euclideanNormalFrame_sqrt h x ((euclideanNormalFrame h x).symm v)

omit [SigmaCompactSpace (poleOpen p)] in
private theorem value_pairing_continuous (a b : poleGaugeTests I (p := p)) :
    Continuous (fun x => (h).inner x (value g e a x) (value g e b x)) := by
  let A : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨value g e a, contMDiff_polePotentialSharp I h a.val⟩
  let B : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨value g e b, contMDiff_polePotentialSharp I h b.val⟩
  exact TangentBundle.continuous_g_inner_of_smooth_sections h A B

omit [SigmaCompactSpace (poleOpen p)] in
private theorem value_length_small_support (a : poleGaugeTests I (p := p)) :
    HasCompactSupport (fun x => lengthAt g e x (value g e a x)) := by
  refine HasCompactSupport.of_support_subset_isCompact
    ((mem_poleGaugeTests I a.val).mp a.property) ?_
  intro x hx
  by_contra hnot
  have hz : a.val x = 0 := by
    by_contra hne
    exact hnot (subset_closure hne)
  exact hx (by simp [lengthAt, value_eq_zero g e a x hz])

private def valueFactor (δ : ℝ) (x : poleOpen p) : ℝ := e.radius x ^ (-δ - 2)

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem valueFactor_pos (δ : ℝ) (x : poleOpen p) : 0 < valueFactor e δ x :=
  Real.rpow_pos_of_pos (e.positive x) _

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem valueFactor_continuous (δ : ℝ) : Continuous (valueFactor e δ) :=
  e.smooth.continuous.rpow continuous_const (fun x => Or.inl (e.positive x).ne')

private def valueMagnitude (δ : ℝ) (a : poleGaugeTests I (p := p)) (x : poleOpen p) : ℝ :=
  valueFactor e δ x * lengthAt g e x (value g e a x)

private theorem normValue_memLp (δ : ℝ) (a : poleGaugeTests I (p := p)) :
    MemLp (valueMagnitude g e δ a) 2 μ := by
  have hq := Real.continuous_sqrt.comp (value_pairing_continuous g e a a)
  exact ((valueFactor_continuous e δ).mul hq).memLp_of_hasCompactSupport
    ((value_length_small_support g e a).mul_left (f := valueFactor e δ))

private theorem dualNormValue_memLp (δ : ℝ) (b : poleGaugeTests I (p := p)) :
    MemLp (fun x => (valueFactor e δ x)⁻¹ * lengthAt g e x (value g e b x)) 2 μ := by
  have hq := Real.continuous_sqrt.comp (value_pairing_continuous g e b b)
  exact (((valueFactor_continuous e δ).inv₀
    (fun x => (valueFactor_pos e δ x).ne')).mul hq).memLp_of_hasCompactSupport
      ((value_length_small_support g e b).mul_left (f := fun x => (valueFactor e δ x)⁻¹))

private theorem normValue_le_sobolev (δ : ℝ) (a : poleGaugeTests I (p := p)) :
    ‖(normValue_memLp g e δ a).toLp _‖ ≤ ‖ι(δ) a‖ := by
  have hs (x : poleOpen p) : valueMagnitude g e δ a x ^ 2 ≤
      (poleGaugePotentialPairing I e g δ).pairing x a a := by
    have hw : valueFactor e δ x ^ 2 = e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-δ)) ^ 2 := by
      simp only [valueFactor, pow_two, ← Real.rpow_add (e.positive x)]
      congr 1
      ring
    rw [valueMagnitude, mul_pow, hw, lengthAt, Real.sq_sqrt (metric_inner_self_nonneg h x _),
      poleGaugePotentialPairing_eq]
    unfold poleGaugeSobolevIntegrand
    refine le_add_of_nonneg_right (mul_nonneg ?_ ?_)
    · exact mul_nonneg (Real.rpow_nonneg (e.positive x).le _) (sq_nonneg _)
    · exact Finset.sum_nonneg fun _ _ => metric_inner_self_nonneg h x _
  let P := poleGaugePotentialPairing I e g δ
  let w : Lp ℝ 2 μ := (normValue_memLp g e δ a).toLp _
  have hn : ‖w‖ ^ 2 = ∫ x, valueMagnitude g e δ a x ^ 2 ∂μ := by
    rw [← real_inner_self_eq_norm_sq, MeasureTheory.L2.inner_def]
    apply integral_congr_ae
    filter_upwards [(normValue_memLp g e δ a).coeFn_toLp] with x hx
    change w x = _ at hx
    rw [hx, Real.inner_apply, pow_two]
  have hle : ‖w‖ ^ 2 ≤ ‖ι(δ) a‖ ^ 2 := by
    rw [hn, norm_sq_integratedTestInclusion P μ a]
    exact integral_mono (normValue_memLp g e δ a).integrable_sq
      ((P.continuous a a).integrable_of_hasCompactSupport (P.compact a a)) hs
  exact le_of_pow_le_pow_left₀ (by decide : 2 ≠ 0) (norm_nonneg _) hle

private theorem exists_rapidPotentialTests (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ a : ℕ → poleGaugeTests I (p := p),
      Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z) ∧
      Summable (fun n => ‖ι(δ) (a (n+1) - a n)‖) := by
  let r : ℝ := 1/2
  have hp : 0 < r := by norm_num [r]
  have hr : ‖r‖ < 1 := by norm_num [r]
  choose a ha using fun n : ℕ =>
    (denseRange_poleGaugeSobolevTests I e g δ).exists_dist_lt z (pow_pos hp n)
  have he (n : ℕ) : ‖ι(δ) (a n) - z‖ ≤ r ^ n := by
    rw [← dist_eq_norm, dist_comm]
    exact (ha n).le
  refine ⟨a, tendsto_iff_norm_sub_tendsto_zero.mpr
    (squeeze_zero (fun _ => norm_nonneg _) he (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hr)), ?_⟩
  have hs : Summable (fun n => r ^ n) := summable_geometric_of_norm_lt_one hr
  refine ((hs.comp_injective Nat.succ_injective).add hs).of_nonneg_of_le
    (fun _ => norm_nonneg _) (fun n => ?_)
  rw [map_sub]
  calc
    _ ≤ ‖ι(δ) (a (n+1)) - z‖ + ‖z - ι(δ) (a n)‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
    _ ≤ _ := add_le_add (he _) (by rw [norm_sub_rev]; exact he _)

private theorem ae_potentialValue_limit (δ : ℝ) (a : ℕ → poleGaugeTests I (p := p))
    (hs : Summable (fun n => ‖ι(δ) (a (n+1) - a n)‖)) :
    ∃ (A : (x : poleOpen p) → TangentSpace I x) (bound : poleOpen p → ℝ),
      MemLp bound 2 μ ∧ ∀ᵐ x ∂μ,
        Tendsto (fun n => value g e (a n) x) atTop (𝓝 (A x)) ∧
        (∀ n, valueMagnitude g e δ (a n) x ≤ bound x) := by
  let da (n : ℕ) := a (n+1) - a n
  let w (n : ℕ) : Lp ℝ 2 μ := (normValue_memLp g e δ (da n)).toLp _
  have hw : ∑' n, ‖w n‖ₑ ≠ ⊤ := by
    apply tsum_enorm_ne_top_iff_summable_norm.mpr
    exact hs.of_nonneg_of_le (fun _ => norm_nonneg _) (fun n => normValue_le_sobolev g e δ (da n))
  have he : ∀ᵐ x ∂μ, ∀ n, w n x = valueMagnitude g e δ (da n) x :=
    ae_all_iff.mpr fun n => (normValue_memLp g e δ (da n)).coeFn_toLp
  let L (x : poleOpen p) := euclideanNormalFrame h x
  let c (x : poleOpen p) (n : ℕ) := (L x).symm (value g e (a n) x)
  let A (x : poleOpen p) : TangentSpace I x :=
    L x (c x 0 + ∑' n, (c x (n+1) - c x n))
  let bound (x : poleOpen p) : ℝ := valueMagnitude g e δ (a 0) x + (∑' n, w n) x
  refine ⟨A, bound, (normValue_memLp g e δ (a 0)).add (Lp.memLp _), ?_⟩
  filter_upwards [he, Lp.hasSum_coeFn_tsum hw] with x hex hsum
  have hdiff (n : ℕ) : valueMagnitude g e δ (da n) x =
      valueFactor e δ x * ‖c x (n+1) - c x n‖ := by
    simp [valueMagnitude, lengthAt_eq_coord_norm, c, L, da, value_sub]
  have hsum' : HasSum (fun n => valueMagnitude g e δ (da n) x) ((∑' n, w n) x) := by
    simpa only [hex] using hsum
  have hpos := valueFactor_pos e δ x
  have hnorm : Summable (fun n => ‖c x (n+1) - c x n‖) := by
    have ht := hsum'.summable.mul_left (valueFactor e δ x)⁻¹
    simpa only [hdiff, ← mul_assoc, inv_mul_cancel₀ hpos.ne', one_mul] using ht
  have hcs : Summable (fun n => c x (n+1) - c x n) := hnorm.of_norm
  have htel (n : ℕ) : c x 0 + (∑ i ∈ Finset.range n, (c x (i+1) - c x i)) = c x n := by
    rw [Finset.sum_range_sub, add_comm, sub_add_cancel]
  have hlim : Tendsto (c x) atTop (𝓝 (c x 0 + ∑' n, (c x (n+1) - c x n))) := by
    have ht := tendsto_const_nhds.add hcs.hasSum.tendsto_sum_nat (f := fun _ : ℕ => c x 0)
    simpa only [htel] using ht
  refine ⟨?_, fun n => ?_⟩
  · have ht := (L x).continuous.continuousAt.tendsto.comp hlim
    change Tendsto (fun n => L x ((L x).symm (value g e (a n) x))) atTop (𝓝 (A x)) at ht
    simpa only [ContinuousLinearEquiv.apply_symm_apply] using ht
  · rw [valueMagnitude, lengthAt_eq_coord_norm]
    change valueFactor e δ x * ‖c x n‖ ≤ bound x
    rw [← htel n]
    calc
      _ ≤ valueFactor e δ x * (‖c x 0‖ + ∑ i ∈ Finset.range n, ‖c x (i+1) - c x i‖) :=
        mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans
          (add_le_add le_rfl (norm_sum_le _ _))) hpos.le
      _ = valueMagnitude g e δ (a 0) x + ∑ i ∈ Finset.range n, valueMagnitude g e δ (da i) x := by
        rw [mul_add, Finset.mul_sum]
        have h0 : valueFactor e δ x * ‖c x 0‖ = valueMagnitude g e δ (a 0) x := by
          rw [valueMagnitude, lengthAt_eq_coord_norm]
        rw [h0]
        exact congrArg (valueMagnitude g e δ (a 0) x + ·)
          (Finset.sum_congr rfl fun i _ => (hdiff i).symm)
      _ ≤ _ := add_le_add le_rfl (hsum'.tsum_eq ▸
        hsum'.summable.sum_le_tsum _ (fun i _ => by rw [hdiff]; positivity))

/-- Every original completed Sobolev potential has a value representative
for physical-volume transposition against its original compact smooth tests. -/
theorem exists_representsMarkedValue (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ A : (x : poleOpen p) → TangentSpace I x, RepresentsMarkedValue e δ z A := by
  obtain ⟨a, ha, hs⟩ := exists_rapidPotentialTests g e δ z
  obtain ⟨A, bound, hb, hlim⟩ := ae_potentialValue_limit g e δ a hs
  refine ⟨A, a, ha, fun b => ?_⟩
  let P (n : ℕ) (x : poleOpen p) := (h).inner x (value g e (a n) x) (value g e b x)
  let F (x : poleOpen p) := (h).inner x (A x) (value g e b x)
  let G (x : poleOpen p) := (valueFactor e δ x)⁻¹ * lengthAt g e x (value g e b x)
  have hG := hb.integrable_mul (dualNormValue_memLp g e δ b)
  have hP (n : ℕ) : AEStronglyMeasurable (P n) μ :=
    (value_pairing_continuous g e (a n) b).aestronglyMeasurable
  have ht : ∀ᵐ x ∂μ, Tendsto (fun n => P n x) atTop (𝓝 (F x)) := by
    filter_upwards [hlim] with x hx
    have hc : Continuous (fun V : TangentSpace I x => (h).inner x V (value g e b x)) := by
      have hs : (fun V : TangentSpace I x => (h).inner x V (value g e b x)) =
          (h).inner x (value g e b x) := funext fun V => (h).symm x V (value g e b x)
      rw [hs]
      exact ((h).inner x (value g e b x)).continuous
    exact hc.continuousAt.tendsto.comp hx.1
  have hdom : ∀ᵐ x ∂μ, ∀ n, ‖P n x‖ ≤ bound x * G x := by
    filter_upwards [hlim] with x hx n
    have hpos := valueFactor_pos e δ x
    have hg : 0 ≤ G x := mul_nonneg (inv_nonneg.mpr hpos.le) (Real.sqrt_nonneg _)
    calc
      ‖P n x‖ ≤ lengthAt g e x (value g e (a n) x) * lengthAt g e x (value g e b x) :=
        SmoothRiemannianMetric.abs_metric_inner_le_sqrt_metric_quadratic h x _ _
      _ = valueMagnitude g e δ (a n) x * G x := by
        change _ = (valueFactor e δ x * lengthAt g e x (value g e (a n) x)) *
          ((valueFactor e δ x)⁻¹ * lengthAt g e x (value g e b x))
        calc
          _ = (valueFactor e δ x * (valueFactor e δ x)⁻¹) *
              (lengthAt g e x (value g e (a n) x) * lengthAt g e x (value g e b x)) := by
            rw [mul_inv_cancel₀ hpos.ne', one_mul]
          _ = _ := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (hx.2 n) hg
  have hf : AEStronglyMeasurable F μ := aestronglyMeasurable_of_tendsto_ae atTop hP ht
  refine ⟨hG.mono' hf ?_,
    tendsto_integral_of_dominated_convergence (fun x => bound x * G x) hP hG
      (fun n => hdom.mono fun x hx => hx n) ht⟩
  filter_upwards [ht, hdom] with x ht' hd
  exact le_of_tendsto ht'.norm (Eventually.of_forall hd)

end SmoothPoincare.MasterTwo
