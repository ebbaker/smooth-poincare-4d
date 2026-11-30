import SmoothPoincare.MasterTwo.WeightedMarkedWeakDomain
import SmoothPoincare.MasterTwo.WeightedEndDual
import Mathlib.MeasureTheory.Function.LpSpace.InfiniteSum

/-! # Physical representatives of the completed marked target

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout bcacf7a and the frozen marked weak-domain module. Actual serving
model and effort are unavailable.

A summable sequence of test increments gives a pointwise limit in each original
fibre. The scalar L² sum of increment lengths controls both its mass and
convergence against the original smooth tests.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Set Filter
set_option backward.isDefEq.respectTransparency false

open scoped ContDiff Manifold Topology Bundle RealInnerProductSpace ENNReal

namespace SmoothPoincare.MasterTwo

private abbrev TargetFibre := ℝ × PoleTwoForm

private def fibreInner (t : PoleFibreScale) (v w : TargetFibre) : ℝ :=
  v.1 * w.1 + t.formMetric v.2 w.2

private def fibreLength (t : PoleFibreScale) (v : TargetFibre) : ℝ :=
  Real.sqrt (fibreInner t v v)

private theorem fibreInner_nonneg (t : PoleFibreScale) (v : TargetFibre) :
    0 ≤ fibreInner t v v :=
  add_nonneg (mul_self_nonneg _) (t.formMetric_nonneg _)

private theorem fibreInner_pos (t : PoleFibreScale) {v : TargetFibre} (hv : v ≠ 0) :
    0 < fibreInner t v v := by
  by_cases h : v.1 = 0
  · exact add_pos_of_nonneg_of_pos (mul_self_nonneg _)
      (t.formMetric_pos _ (fun hz => hv (Prod.ext h hz)))
  · exact add_pos_of_pos_of_nonneg (mul_self_pos.mpr h) (t.formMetric_nonneg _)

private theorem fibreLength_nonneg (t : PoleFibreScale) (v : TargetFibre) :
    0 ≤ fibreLength t v := Real.sqrt_nonneg _

private theorem fibreLength_smul (t : PoleFibreScale) (c : ℝ) (v : TargetFibre) :
    fibreLength t (c • v) = |c| * fibreLength t v := by
  have h : fibreInner t (c • v) (c • v) = c ^ 2 * fibreInner t v v := by
    simp only [fibreInner, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, map_smul,
      smul_apply]
    ring
  rw [fibreLength, h, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq_eq_abs, fibreLength]

private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

private theorem continuous_fibreInner (t : PoleFibreScale) :
    Continuous (fun z : TargetFibre × TargetFibre => fibreInner t z.1 z.2) :=
  (continuous_fst.fst.mul continuous_snd.fst).add
    ((t.formMetric.continuous.comp continuous_fst.snd).clm_apply continuous_snd.snd)

private theorem continuous_fibreLength (t : PoleFibreScale) :
    Continuous (fibreLength t) :=
  Real.continuous_sqrt.comp ((continuous_fibreInner t).comp
    (continuous_id.prodMk continuous_id))

private theorem fibreLength_controls_norm (t : PoleFibreScale) :
    ∃ c : ℝ, 0 < c ∧ ∀ v : TargetFibre, c * ‖v‖ ≤ fibreLength t v := by
  obtain ⟨v, hv, hmin⟩ :=
    (isCompact_sphere (0 : TargetFibre) 1).exists_isMinOn
      ⟨(1, 0), by simp [Prod.norm_def]⟩
      (continuous_fibreLength t).continuousOn
  have hvn : ‖v‖ = 1 := by simpa [Metric.mem_sphere, dist_zero_right] using hv
  refine ⟨fibreLength t v, Real.sqrt_pos_of_pos (fibreInner_pos t ?_), fun w => ?_⟩
  · intro h
    simp [h] at hvn
  · by_cases hw : w = 0
    · simpa [hw] using fibreLength_nonneg t w
    · have hn : 0 < ‖w‖ := norm_pos_iff.mpr hw
      have hs : ‖w‖⁻¹ • w ∈ Metric.sphere (0 : TargetFibre) 1 := by
        simp [norm_smul, hn.ne']
      have hh : fibreLength t v ≤ fibreLength t (‖w‖⁻¹ • w) := hmin hs
      rw [fibreLength_smul, abs_inv, abs_of_nonneg hn.le] at hh
      calc
        _ ≤ ‖w‖ * (‖w‖⁻¹ * fibreLength t w) := by
          rw [mul_comm (fibreLength t v)]
          exact mul_le_mul_of_nonneg_left hh hn.le
        _ = _ := by rw [← mul_assoc, mul_inv_cancel₀ hn.ne', one_mul]

@[instance_reducible] private def fibreInnerCore (t : PoleFibreScale) : InnerProductSpace.Core ℝ TargetFibre where
  inner := fibreInner t
  conj_inner_symm v w := by
    simp only [starRingEnd_apply, star_trivial, fibreInner]
    rw [mul_comm w.1 v.1, t.formMetric_symm w.2 v.2]
  re_inner_nonneg := fibreInner_nonneg t
  add_left u v w := by
    simp only [fibreInner, Prod.fst_add, Prod.snd_add, map_add, add_apply]
    ring
  smul_left u v c := by
    simp only [fibreInner, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, map_smul,
      smul_apply, starRingEnd_apply, star_trivial]
    ring
  definite u h := by
    by_contra hu
    exact (fibreInner_pos t hu).ne' h

@[instance_reducible] private def fibreSeminorm (t : PoleFibreScale) :
    SeminormedAddCommGroup TargetFibre :=
  @InnerProductSpace.Core.toSeminormedAddCommGroup ℝ _ _ _ _ (fibreInnerCore t).toCore

private theorem fibreLength_triangle (t : PoleFibreScale) (u v : TargetFibre) :
    fibreLength t (u + v) ≤ fibreLength t u + fibreLength t v := by
  exact @norm_add_le TargetFibre (fibreSeminorm t).toSeminormedAddGroup u v

private theorem abs_fibreInner_le (t : PoleFibreScale) (u v : TargetFibre) :
    |fibreInner t u v| ≤ fibreLength t u * fibreLength t v := by
  exact @InnerProductSpace.Core.norm_inner_le_norm ℝ TargetFibre _ _ _
    (fibreInnerCore t).toCore u v

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

variable (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

local notation "μ" => poleGaugeVolume I e g
private def targetScale (x : poleOpen p) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)

local notation "τ" => targetScale d e
local notation "ι(" δ ")" => integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ

private def evalTarget (u : poleGaugeTargetTests I d) (x : poleOpen p) : TargetFibre :=
  (u.val.1 x, u.val.2 x)

private def targetFactor (δ : ℝ) (x : poleOpen p) : ℝ :=
  e.radius x ^ (-δ - 1)

omit [IsManifold I ∞ M] [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem targetFactor_pos (δ : ℝ) (x : poleOpen p) : 0 < targetFactor e δ x :=
  Real.rpow_pos_of_pos (e.positive x) _

private def testMagnitude (δ : ℝ) (u : poleGaugeTargetTests I d) (x : poleOpen p) : ℝ :=
  targetFactor e δ x * fibreLength (τ x) (evalTarget d u x)

omit [IsManifold I ∞ M] [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem targetFactor_sq (δ : ℝ) (x : poleOpen p) :
    targetFactor e δ x ^ 2 = e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 := by
  simp only [targetFactor, pow_two, ← Real.rpow_add (e.positive x)]
  congr 1
  ring

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem testMagnitude_sq (δ : ℝ) (u : poleGaugeTargetTests I d) (x : poleOpen p) :
    testMagnitude d e δ u x ^ 2 = (poleGaugeTargetPairing I d e δ).pairing x u u := by
  rw [testMagnitude, mul_pow, targetFactor_sq, fibreLength, Real.sq_sqrt (fibreInner_nonneg _ _),
    poleGaugeTargetPairing_eq]
  rfl

omit [I.Boundaryless] in
private theorem testMagnitude_memLp (δ : ℝ) (u : poleGaugeTargetTests I d) :
    MemLp (testMagnitude d e δ u) 2 μ := by
  let Q := poleGaugeTargetPairing I d e δ
  have h : (fun x => Real.sqrt (Q.pairing x u u)) = testMagnitude d e δ u := by
    funext x
    rw [← testMagnitude_sq, Real.sqrt_sq]
    exact mul_nonneg (targetFactor_pos e δ x).le (fibreLength_nonneg _ _)
  rw [memLp_two_iff_integrable_sq (h ▸
    (Real.continuous_sqrt.comp (Q.continuous u u)).aestronglyMeasurable)]
  exact ((Q.continuous u u).integrable_of_hasCompactSupport (Q.compact u u)).congr
    (Eventually.of_forall fun x => (testMagnitude_sq d e δ u x).symm)

omit [I.Boundaryless] in
private theorem norm_testMagnitude_toLp (δ : ℝ) (u : poleGaugeTargetTests I d) :
    ‖(testMagnitude_memLp d e δ u).toLp _‖ = ‖ι(δ) u‖ := by
  have heq : ‖(testMagnitude_memLp d e δ u).toLp _‖ ^ 2 = ‖ι(δ) u‖ ^ 2 := by
    rw [norm_sq_integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ u,
      ← real_inner_self_eq_norm_sq, MeasureTheory.L2.inner_def]
    apply integral_congr_ae
    filter_upwards [(testMagnitude_memLp d e δ u).coeFn_toLp] with x hx
    simp only [hx, Real.inner_apply, ← pow_two]
    exact testMagnitude_sq d e δ u x
  nlinarith [norm_nonneg ((testMagnitude_memLp d e δ u).toLp _), norm_nonneg (ι(δ) u)]

omit [I.Boundaryless] in
private theorem exists_rapidTargetTests (δ : ℝ) (y : PoleGaugeL2Completion I d e δ) :
    ∃ u : ℕ → poleGaugeTargetTests I d,
      Tendsto (fun n => ι(δ) (u n)) atTop (𝓝 y) ∧
      Summable (fun n => ‖ι(δ) (u (n+1) - u n)‖) := by
  let a : ℝ := 1/2
  have ha : 0 < a := by norm_num [a]
  have ha' : ‖a‖ < 1 := by norm_num [a]
  obtain ⟨u, hu⟩ := Classical.axiomOfChoice (fun n : ℕ =>
    (denseRange_poleGaugeL2Tests I d e δ).exists_dist_lt y (pow_pos ha n))
  have h (n : ℕ) : ‖ι(δ) (u n) - y‖ ≤ a ^ n := by
    rw [← dist_eq_norm, dist_comm]
    exact (hu n).le
  refine ⟨u, ?_, ?_⟩
  · apply tendsto_iff_norm_sub_tendsto_zero.mpr
    exact squeeze_zero (fun _ => norm_nonneg _) h
      (tendsto_pow_atTop_nhds_zero_of_norm_lt_one ha')
  · have hs : Summable (fun n => a ^ n) := summable_geometric_of_norm_lt_one ha'
    refine ((hs.comp_injective Nat.succ_injective).add hs).of_nonneg_of_le
      (fun _ => norm_nonneg _) (fun n => ?_)
    rw [map_sub]
    calc
      ‖ι(δ) (u (n+1)) - ι(δ) (u n)‖ ≤
          ‖ι(δ) (u (n+1)) - y‖ + ‖y - ι(δ) (u n)‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ ≤ _ := add_le_add (h _) (by rw [norm_sub_rev]; exact h _)

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem evalTarget_sub (u v : poleGaugeTargetTests I d) (x : poleOpen p) :
    evalTarget d (u - v) x = evalTarget d u x - evalTarget d v x := by
  let A : poleGaugeTargetTests I d →ₗ[ℝ] TargetFibre :=
    { toFun := fun w => evalTarget d w x
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  exact A.map_sub u v

private theorem fibreLength_sum (t : PoleFibreScale) {ι : Type*}
    (S : Finset ι) (v : ι → TargetFibre) :
    fibreLength t (∑ i ∈ S, v i) ≤ ∑ i ∈ S, fibreLength t (v i) := by
  exact @norm_sum_le ι TargetFibre (fibreSeminorm t) S v

omit [I.Boundaryless] in
private theorem targetSequence_limits (δ : ℝ) (u : ℕ → poleGaugeTargetTests I d)
    (hs : Summable (fun n => ‖ι(δ) (u (n+1) - u n)‖)) :
    ∃ v : poleOpen p → TargetFibre, ∃ bound : poleOpen p → ℝ,
      MemLp bound 2 μ ∧ ∀ᵐ x ∂μ,
        Tendsto (fun n => evalTarget d (u n) x) atTop (𝓝 (v x)) ∧
        (∀ n, testMagnitude d e δ (u n) x ≤ bound x) ∧
        targetFactor e δ x * fibreLength (τ x) (v x) ≤ bound x := by
  let du : ℕ → poleGaugeTargetTests I d := fun n => u (n+1) - u n
  let w (n : ℕ) : Lp ℝ 2 μ := (testMagnitude_memLp d e δ (du n)).toLp _
  have H : ∑' n, ‖w n‖ₑ ≠ ⊤ := by
    apply tsum_enorm_ne_top_iff_summable_norm.mpr
    have heq : (fun n => ‖w n‖) = (fun n => ‖ι(δ) (du n)‖) :=
      funext fun n => norm_testMagnitude_toLp d e δ (du n)
    rw [heq]
    exact hs
  have hA : ∀ᵐ x ∂μ, ∀ n, w n x = testMagnitude d e δ (du n) x :=
    ae_all_iff.mpr fun n => (testMagnitude_memLp d e δ (du n)).coeFn_toLp
  have hB : ∀ᵐ x ∂μ, Summable (fun n => ‖w n x‖) :=
    summable_norm_of_tsum_eLpNorm_ne_top (p := 2) (by norm_num)
      (by simpa only [Lp.enorm_def] using H)
  have hC := Lp.coeFn_tsum H
  let v : poleOpen p → TargetFibre := fun x =>
    evalTarget d (u 0) x + ∑' n, evalTarget d (du n) x
  let bound : poleOpen p → ℝ := fun x => testMagnitude d e δ (u 0) x + (∑' n, w n) x
  refine ⟨v, bound, (testMagnitude_memLp d e δ (u 0)).add (Lp.memLp _), ?_⟩
  filter_upwards [hA, hB, hC] with x hAx hBx hCx
  obtain ⟨c, hc, hnorm⟩ := fibreLength_controls_norm (τ x)
  have hp := targetFactor_pos e δ x
  have hm (n : ℕ) : 0 ≤ testMagnitude d e δ (du n) x :=
    mul_nonneg hp.le (fibreLength_nonneg _ _)
  have hB' : Summable (fun n => testMagnitude d e δ (du n) x) := by
    simpa only [Real.norm_eq_abs, hAx, abs_of_nonneg (hm _)] using hBx
  have hS : Summable (fun n => evalTarget d (du n) x) := by
    apply Summable.of_norm
    refine (hB'.mul_left (targetFactor e δ x * c)⁻¹).of_nonneg_of_le
      (fun _ => norm_nonneg _) (fun n => ?_)
    rw [← div_eq_inv_mul, le_div_iff₀' (mul_pos hp hc)]
    simpa only [testMagnitude, mul_assoc] using
      mul_le_mul_of_nonneg_left (hnorm (evalTarget d (du n) x)) hp.le
  have htel (n : ℕ) : (∑ i ∈ Finset.range n, evalTarget d (du i) x) =
      evalTarget d (u n) x - evalTarget d (u 0) x := by
    simp only [du, evalTarget_sub]
    exact Finset.sum_range_sub (fun n => evalTarget d (u n) x) n
  have hlim : Tendsto (fun n => evalTarget d (u n) x) atTop (𝓝 (v x)) := by
    have h := tendsto_const_nhds.add hS.hasSum.tendsto_sum_nat
      (f := fun _ : ℕ => evalTarget d (u 0) x)
    simpa only [htel, sub_add_cancel, add_comm (evalTarget d (u 0) x), v] using h
  have hdom (n : ℕ) : testMagnitude d e δ (u n) x ≤ bound x := by
    have he : evalTarget d (u n) x =
        evalTarget d (u 0) x + ∑ i ∈ Finset.range n, evalTarget d (du i) x := by
      rw [htel, add_comm, sub_add_cancel]
    have hsum := hB'.sum_le_tsum (Finset.range n) (fun n _ => hm n)
    have hmajor : (∑ i ∈ Finset.range n, testMagnitude d e δ (du i) x) ≤ (∑' n, w n) x := by
      rw [hCx]
      simpa only [hAx] using hsum
    calc
      _ = targetFactor e δ x * fibreLength (τ x)
          (evalTarget d (u 0) x + ∑ i ∈ Finset.range n, evalTarget d (du i) x) := by
        rw [testMagnitude, he]
      _ ≤ _ := (mul_le_mul_of_nonneg_left (fibreLength_triangle _ _ _) hp.le).trans (by
        rw [mul_add]
        apply add_le_add_right
        refine (mul_le_mul_of_nonneg_left (fibreLength_sum _ _ _) hp.le).trans ?_
        rw [Finset.mul_sum]
        exact hmajor)
  have ht : Tendsto (fun n => testMagnitude d e δ (u n) x) atTop
      (𝓝 (targetFactor e δ x * fibreLength (τ x) (v x))) :=
    tendsto_const_nhds.mul ((continuous_fibreLength _).continuousAt.tendsto.comp hlim)
  exact ⟨hlim, hdom, le_of_tendsto ht (Eventually.of_forall hdom)⟩

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem continuous_physical_formPairing (a b : DifferentialForm I (poleOpen p) 2) :
    Continuous (fun x => ((d.scale x.val).conformal (e.logFactor x)).formMetric (a x) (b x)) := by
  apply ContMDiff.continuous (I := I) (I' := 𝓘(ℝ)) (n := ∞)
  intro x₀
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := poleOpen p)) x₀
  have hx₀ : x₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have ha := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (a.contMDiff_toFun x₀)
  have hb := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (b.contMDiff_toFun x₀)
  have h := (((poleGaugeConformalScale_smooth I d e).metric x₀).clm_apply ha).clm_apply hb
  apply h.congr_of_eventuallyEq
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  symm
  change localFormMetric I t x₀ x (E ⟨x, a x⟩).2 (E ⟨x, b x⟩).2 =
    (t x).formMetric (a x) (b x)
  have he (q : PoleFormBundle I x) : E.symmL ℝ x (E ⟨x, q⟩).2 = q := by
    rw [E.symmL_apply hx]
    exact E.symm_apply_apply_mk hx q
  rw [localFormMetric, pullPairing_apply]
  change (t x).formMetric (E.symmL ℝ x (E ⟨x, a x⟩).2)
    (E.symmL ℝ x (E ⟨x, b x⟩).2) = _
  rw [he, he]

omit [IsManifold I ∞ M] [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem continuous_radius_power (c : ℝ) : Continuous (fun x => e.radius x ^ c) := by
  exact continuous_iff_continuousAt.mpr fun x =>
    (e.smooth.continuous.continuousAt).rpow_const (Or.inl (e.positive x).ne')

private def physicalTarget (δ : ℝ) (v : poleOpen p → TargetFibre) (x : poleOpen p) :
    TargetFibre := targetFactor e δ x ^ 2 • v x

omit [I.Boundaryless] in
private theorem weighted_mass_of_physicalTarget (δ : ℝ) (v : poleOpen p → TargetFibre)
    (hv : MemLp (fun x => targetFactor e δ x * fibreLength (τ x) (v x)) 2 μ) :
    WeightedEndL2 μ e.radius 0 (endAdjointWeight δ)
      (fun x => fibreLength (τ x) (physicalTarget e δ v x)) := by
  let a : poleOpen p → ℝ := fun x => targetFactor e δ x * fibreLength (τ x) (v x)
  let b := weightedEndCoefficient e.radius (endAdjointWeight δ)
    (fun x => fibreLength (τ x) (physicalTarget e δ v x))
  have hr : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  have hd : Measurable (cylindricalEndDensity e.radius) :=
    (continuous_radius_power e (-4)).measurable.ennreal_ofReal
  have he (x : poleOpen p) : b x = e.radius x ^ 2 * a x := by
    have hw : e.radius x ^ (-endAdjointWeight δ) * targetFactor e δ x ^ 2 =
        e.radius x ^ (2 : ℕ) * targetFactor e δ x := by
      rw [← Real.rpow_natCast (e.radius x) 2]
      simp only [targetFactor, endAdjointWeight, pow_two, ← Real.rpow_add (e.positive x)]
      congr 1
      ring
    change e.radius x ^ (-endAdjointWeight δ) *
        fibreLength (τ x) (targetFactor e δ x ^ 2 • v x) =
      e.radius x ^ 2 * (targetFactor e δ x * fibreLength (τ x) (v x))
    rw [fibreLength_smul, abs_of_nonneg (sq_nonneg _), ← mul_assoc, hw, mul_assoc]
  have hbm : AEStronglyMeasurable b μ :=
    ((e.smooth.continuous.pow 2).aestronglyMeasurable.mul hv.aestronglyMeasurable).congr
      (Eventually.of_forall fun x => (he x).symm)
  change MemLp b 2 (cylindricalEndMeasure μ e.radius 0)
  rw [cylindricalEndMeasure, physicalEndMeasure, hr, Measure.restrict_univ,
    memLp_two_iff_integrable_sq
      (hbm.mono_ac (withDensity_absolutelyContinuous μ (cylindricalEndDensity e.radius))),
    integrable_withDensity_iff_integrable_smul' hd
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  exact hv.integrable_sq.congr (Eventually.of_forall fun x => by
    change a x ^ 2 = (cylindricalEndDensity e.radius x).toReal * b x ^ 2
    have hc : e.radius x ^ (-4 : ℝ) * (e.radius x ^ (2 : ℕ)) ^ 2 = 1 := by
      rw [← pow_mul, ← Real.rpow_natCast (e.radius x) (2 * 2), ← Real.rpow_add (e.positive x)]
      norm_num
    rw [he, cylindricalEndDensity, ENNReal.toReal_ofReal (Real.rpow_nonneg (e.positive x).le _),
      mul_pow (e.radius x ^ (2 : ℕ)) (a x), ← mul_assoc, hc, one_mul])

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem physicalTarget_pairing (δ : ℝ) (u : poleGaugeTargetTests I d)
    (v : poleOpen p → TargetFibre) (x : poleOpen p) :
    poleGaugeUnweightedPairing d e u (fun x => (physicalTarget e δ v x).1)
        (fun x => (physicalTarget e δ v x).2) x =
      targetFactor e δ x ^ 2 * fibreInner (τ x) (evalTarget d u x) (v x) := by
  simp only [poleGaugeUnweightedPairing, physicalTarget, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul, map_smul, fibreInner, evalTarget, targetScale]
  ring

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem testPairing_eq (δ : ℝ) (u v : poleGaugeTargetTests I d) (x : poleOpen p) :
    (poleGaugeTargetPairing I d e δ).pairing x u v =
      targetFactor e δ x ^ 2 * fibreInner (τ x) (evalTarget d u x) (evalTarget d v x) := by
  rw [poleGaugeTargetPairing_eq, targetFactor_sq]
  rfl

omit [I.Boundaryless] in
/-- Any vector in the original real completed weighted target has a scalar and
negative two-form representative for the physical-volume weak pairing. -/
theorem exists_poleGaugeWeakRepresentative (δ : ℝ) (y : PoleGaugeL2Completion I d e δ) :
    ∃ (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm),
      PoleGaugeWeakRepresentative d e δ y f β := by
  obtain ⟨u, hu, hs⟩ := exists_rapidTargetTests d e δ y
  obtain ⟨v, bound, hb, hlim⟩ := targetSequence_limits d e δ u hs
  let z := physicalTarget e δ v
  let f : poleOpen p → ℝ := fun x => (z x).1
  let β : poleOpen p → PoleTwoForm := fun x => (z x).2
  have hm := hlim.mono fun x hx =>
    tendsto_const_nhds.mul ((continuous_fibreLength (τ x)).continuousAt.tendsto.comp hx.1)
      (f := fun _ : ℕ => targetFactor e δ x)
  have hmass : MemLp (fun x => targetFactor e δ x * fibreLength (τ x) (v x)) 2 μ := by
    apply hb.of_le (aestronglyMeasurable_of_tendsto_ae atTop
      (fun n => (testMagnitude_memLp d e δ (u n)).aestronglyMeasurable) hm)
    filter_upwards [hlim] with x hx
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg
      (targetFactor_pos e δ x).le (fibreLength_nonneg _ _))]
    exact hx.2.2.trans (le_abs_self _)
  have hphysical : ∀ᵐ x ∂μ, Tendsto
      (fun n => (targetFactor e δ x ^ 2 : ℝ) • evalTarget d (u n) x) atTop (𝓝 (z x)) :=
    hlim.mono fun x hx => tendsto_const_nhds.smul hx.1
  have hf : AEStronglyMeasurable f μ := by
    exact aestronglyMeasurable_of_tendsto_ae atTop
      (f := fun n x => targetFactor e δ x ^ 2 * (u n).val.1 x)
      (fun n => (((continuous_radius_power e (-δ - 1)).pow 2).mul
        (u n).val.1.contMDiff.continuous).aestronglyMeasurable)
      (hphysical.mono fun x hx => by
        have ht := continuous_fst.continuousAt.tendsto.comp hx
        change Tendsto (fun n => ((targetFactor e δ x ^ 2 : ℝ) • evalTarget d (u n) x).1)
          atTop (𝓝 (z x).1) at ht
        simpa only [f, Prod.smul_fst, smul_eq_mul, evalTarget] using ht)
  have hβ (b : DifferentialForm I (poleOpen p) 2) :
      AEStronglyMeasurable (fun x => (τ x).formMetric (β x) (b x)) μ := by
    apply aestronglyMeasurable_of_tendsto_ae atTop (f := fun n x =>
      (targetFactor e δ x ^ 2) * (τ x).formMetric ((u n).val.2 x) (b x))
    · intro n
      exact (((continuous_radius_power e (-δ - 1)).pow 2).mul
        (continuous_physical_formPairing d e (u n).val.2 b)).aestronglyMeasurable
    · filter_upwards [hphysical] with x hx
      have ht : Continuous (fun q : PoleTwoForm => (τ x).formMetric q (b x)) :=
        ((τ x).formMetric.continuous.comp continuous_id).clm_apply continuous_const
      have hsnd := ht.continuousAt.tendsto.comp (continuous_snd.continuousAt.tendsto.comp hx)
      change Tendsto (fun n => (τ x).formMetric
        (((targetFactor e δ x ^ 2 : ℝ) • evalTarget d (u n) x).2) (b x))
        atTop (𝓝 ((τ x).formMetric (β x) (b x))) at hsnd
      simpa only [evalTarget, Prod.smul_snd, map_smul, smul_apply, smul_eq_mul] using hsnd
  have hneg : ∀ᵐ x ∂μ, (τ x).formStar (β x) = -β x := by
    filter_upwards [hphysical] with x hx
    have hproj := continuous_snd.continuousAt.tendsto.comp hx
    have ht := (τ x).formStar.continuous.continuousAt.tendsto.comp hproj
    refine tendsto_nhds_unique ht (hproj.neg.congr fun n => ?_)
    change _ = (τ x).formStar (_ • ((u n).val.2 x : PoleTwoForm))
    rw [map_smul, targetScale, PoleFibreScale.conformal_formStar,
      ((mem_poleGaugeTargetTests I d _).mp (u n).property).2 x, smul_neg]
    rfl
  refine ⟨f, β, hneg, hf, hβ, ?_, ?_, ?_⟩
  · convert weighted_mass_of_physicalTarget d e δ v hmass using 3
    simp only [fibreLength, fibreInner, pow_two, f, β, z, targetScale]
  · intro a
    let P := poleGaugeUnweightedPairing d e a f β
    have hp : AEStronglyMeasurable P μ := by
      have hsym : (fun x => (τ x).formMetric (a.val.2 x) (β x)) =
          (fun x => (τ x).formMetric (β x) (a.val.2 x)) :=
        funext fun x => (τ x).formMetric_symm _ _
      exact ((a.val.1.contMDiff.continuous.aestronglyMeasurable.mul hf).add
        (hsym.symm ▸ hβ a.val.2))
    refine ((testMagnitude_memLp d e δ a).integrable_mul hb).mono' hp ?_
    filter_upwards [hlim] with x hx
    change ‖P x‖ ≤ testMagnitude d e δ a x * bound x
    rw [show P x = _ by exact physicalTarget_pairing d e δ a v x, Real.norm_eq_abs, abs_mul,
      abs_of_nonneg (sq_nonneg _)]
    calc
      _ ≤ targetFactor e δ x ^ 2 *
          (fibreLength (τ x) (evalTarget d a x) * fibreLength (τ x) (v x)) :=
        mul_le_mul_of_nonneg_left (abs_fibreInner_le _ _ _) (sq_nonneg _)
      _ = testMagnitude d e δ a x * (targetFactor e δ x * fibreLength (τ x) (v x)) := by
        unfold testMagnitude
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hx.2.2
        (mul_nonneg (targetFactor_pos e δ x).le (fibreLength_nonneg _ _))
  · intro a
    let Q := poleGaugeTargetPairing I d e δ
    let F : ℕ → poleOpen p → ℝ := fun n x => Q.pairing x a (u n)
    have he (n : ℕ) : inner ℝ (ι(δ) a) (ι(δ) (u n)) = ∫ x, F n x ∂μ :=
      integratedTestInclusion_inner Q μ a (u n)
    have ht := ((continuous_const.inner continuous_id).continuousAt :
      ContinuousAt (fun y' : PoleGaugeL2Completion I d e δ => inner ℝ (ι(δ) a) y') y).tendsto.comp hu
    refine tendsto_nhds_unique ht (Tendsto.congr (fun n => (he n).symm) ?_)
    refine tendsto_integral_of_dominated_convergence
      (fun x => testMagnitude d e δ a x * bound x)
      (fun n => (Q.continuous a (u n)).aestronglyMeasurable)
      ((testMagnitude_memLp d e δ a).integrable_mul hb) (fun n => ?_) ?_
    · filter_upwards [hlim] with x hx
      rw [show F n x = _ by exact testPairing_eq d e δ a (u n) x, Real.norm_eq_abs,
        abs_mul, abs_of_nonneg (sq_nonneg _)]
      calc
        _ ≤ targetFactor e δ x ^ 2 *
            (fibreLength (τ x) (evalTarget d a x) * fibreLength (τ x) (evalTarget d (u n) x)) :=
          mul_le_mul_of_nonneg_left (abs_fibreInner_le _ _ _) (sq_nonneg _)
        _ = testMagnitude d e δ a x * testMagnitude d e δ (u n) x := by
          unfold testMagnitude
          ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (hx.2.1 n)
          (mul_nonneg (targetFactor_pos e δ x).le (fibreLength_nonneg _ _))
    · filter_upwards [hlim] with x hx
      simp only [F, Q, testPairing_eq, f, β, z, physicalTarget_pairing]
      exact tendsto_const_nhds.mul (((continuous_fibreInner _).continuousAt.tendsto).comp
        (tendsto_const_nhds.prodMk_nhds hx.1))

/-- Weak midpoint vanishing suffices for the Hilbert adjoint annihilator
because its vectors have physical representatives on the marked puncture. -/
theorem markedGauge_midpoint_adjoint_of_physical_weak
    (vanish : ∀ f β, IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
      ∀ᵐ x ∂μ, f x = 0 ∧ β x = 0) :
    (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥ :=
  markedGauge_midpoint_adjoint_of_weak d e
    (fun y _ => exists_poleGaugeWeakRepresentative d e _ y) vanish

end SmoothPoincare.MasterTwo
