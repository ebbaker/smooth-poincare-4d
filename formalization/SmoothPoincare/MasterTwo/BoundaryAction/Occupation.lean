import SmoothPoincare.MasterTwo.BoundaryAction.Basic
import Mathlib.Dynamics.Ergodic.EmpiricalMeasure
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

/-! # Occupation measures and minimum orbit averages

M2F-06-E01, 30 November 2026. Use all real shifts of the same physical orbit.
-/

noncomputable section

open Filter MeasureTheory Set
open scoped BoundedContinuousFunction Topology Manifold ContDiff

namespace SmoothPoincare.MasterTwo.BoundaryAction

section Segments

variable {H : Type*} [MetricSpace H] [MeasurableSpace H] [BorelSpace H]

/-- Evaluation of the normalized segment occupation in its original physical clock. -/
theorem occupation_integral (φ : Flow ℝ H) (u : C(H, ℝ)) (T : {r : ℝ // 0 < r}) (x : H) :
    (∫ y, u y ∂(occupation φ T x : Measure H)) = segmentAction φ u T.val x / T.val := by
  let time : FiniteMeasure ℝ := ⟨volume.restrict (Ioc 0 T.val), inferInstance⟩
  have hne : time ≠ 0 := by
    intro h
    have hmass := congrArg (fun ν : FiniteMeasure ℝ => (ν : Measure ℝ) univ) h
    simp [time, Real.volume_Ioc, T.property.not_ge] at hmass
  have ho : Continuous (fun t : ℝ => φ t x) := φ.continuous continuous_id continuous_const
  change (∫ y, u y ∂(time.normalize : Measure ℝ).map (fun t => φ t x)) = _
  rw [integral_map ho.aemeasurable u.continuous.aestronglyMeasurable,
    ← time.average_eq_integral_normalize hne]
  change average (volume.restrict (Ioc 0 T.val)) _ = _
  rw [setAverage_eq, Real.volume_real_Ioc_of_le T.property.le,
    segmentAction, intervalIntegral.integral_of_le T.property.le]
  simp [div_eq_inv_mul]

/-- Translating any segment in either time direction leaves two signed endpoint strips. -/
theorem occupation_translate_bound (φ : Flow ℝ H) (u : H →ᵇ ℝ)
    (T : {r : ℝ // 0 < r}) (x : H) (s : ℝ) :
    |(∫ y, (u ∘ φ s) y ∂(occupation φ T x : Measure H)) -
      ∫ y, u y ∂(occupation φ T x : Measure H)| ≤ 2 * |s| * ‖u‖ / T.val := by
  let v : ℝ → ℝ := fun t => u (φ t x)
  have hv : Continuous v := u.continuous.comp (φ.continuous continuous_id continuous_const)
  let us : C(H, ℝ) := ⟨u ∘ φ s, u.continuous.comp (φ.continuous_toFun s)⟩
  change |(∫ y, us y ∂(occupation φ T x : Measure H)) -
      ∫ y, u.toContinuousMap y ∂(occupation φ T x : Measure H)| ≤ _
  rw [occupation_integral, occupation_integral, ← sub_div, abs_div, abs_of_pos T.prop]
  apply div_le_div_of_nonneg_right _ T.prop.le
  have hshift : segmentAction φ us T.val x = ∫ t in s..T.val + s, v t := by
    change (∫ t in 0..T.val, u (φ s (φ t x))) = _
    simp_rw [← φ.map_add, add_comm s]
    simpa only [zero_add] using (intervalIntegral.integral_comp_add_right (a := 0) (b := T.val) v s)
  rw [hshift]
  change |(∫ t in s..T.val + s, v t) - ∫ t in 0..T.val, v t| ≤ _
  have strips : (∫ t in s..T.val + s, v t) - (∫ t in 0..T.val, v t) =
      (∫ t in T.val..T.val + s, v t) - (∫ t in 0..s, v t) := by
    linarith [intervalIntegral.integral_add_adjacent_intervals (hv.intervalIntegrable (μ := volume) 0 s)
        (hv.intervalIntegrable (μ := volume) s (T.val + s)),
      intervalIntegral.integral_add_adjacent_intervals (hv.intervalIntegrable (μ := volume) 0 T.val)
        (hv.intervalIntegrable (μ := volume) T.val (T.val + s))]
  rw [strips]
  have hb (a b : ℝ) : |∫ t in a..b, v t| ≤ ‖u‖ * |b - a| :=
    intervalIntegral.norm_integral_le_of_norm_le_const (fun t _ => u.norm_coe_le_norm _)
  have hr := hb T.val (T.val + s)
  have hl := hb 0 s
  simp only [add_sub_cancel_left, sub_zero] at hr hl
  linarith [abs_sub (∫ t in T.val..T.val + s, v t) (∫ t in 0..s, v t)]

/-- A single weak limit of long physical segments is invariant in every real time slice. -/
theorem occupation_limit_invariant (φ : Flow ℝ H) (x : ℕ → H)
    (T : ℕ → {r : ℝ // 0 < r}) (μ : ProbabilityMeasure H)
    (hT : Tendsto (fun n => (T n).val) atTop atTop)
    (hμ : Tendsto (fun n => occupation φ (T n) (x n)) atTop (𝓝 μ)) :
    μ ∈ invariantProbabilities φ := by
  intro s
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro u
  rw [ProbabilityMeasure.toMeasure_map, integral_map (φ.continuous_toFun s).aemeasurable
    u.continuous.aestronglyMeasurable]
  apply ProbabilityMeasure.integral_comp_eq_integral_of_mapClusterPt
    (φ.continuous_toFun s) hμ.mapClusterPt
  exact squeeze_zero_norm (fun n => occupation_translate_bound φ u (T n) (x n) s)
    (hT.const_div_atTop _)

end Segments

section Integration

variable {H : Type*} [MetricSpace H] [CompactSpace H] [Nonempty H]
variable [MeasurableSpace H] [BorelSpace H]

omit [CompactSpace H] [Nonempty H] [MeasurableSpace H] [BorelSpace H] in
/-- A fixed-time action depends continuously on its initial point. -/
theorem segmentAction_continuous (φ : Flow ℝ H) (g : C(H, ℝ)) (T : ℝ) :
    Continuous (segmentAction φ g T) :=
  intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (f := fun x t => g (φ t x)) (g.continuous.comp (φ.continuous continuous_snd continuous_fst)) 0 T

omit [CompactSpace H] [Nonempty H] in
theorem integral_invariant_slice (φ : Flow ℝ H) (μ : invariantProbabilities φ)
    (g : C(H, ℝ)) (t : ℝ) :
    (∫ x, g (φ t x) ∂(μ.val : Measure H)) = ∫ x, g x ∂(μ.val : Measure H) := by
  have heq := congrArg ProbabilityMeasure.toMeasure (μ.property t)
  change (μ.val : Measure H).map (φ t) = (μ.val : Measure H) at heq
  rw [← integral_map (φ.continuous_toFun t).measurable.aemeasurable g.continuous.aestronglyMeasurable,
    heq]

omit [Nonempty H] in
/-- Fubini in physical time identifies the space integral of a segment action. -/
theorem invariant_segment_integral (φ : Flow ℝ H) (μ : invariantProbabilities φ)
    (g : C(H, ℝ)) (T : ℝ) :
    (∫ x, segmentAction φ g T x ∂(μ.val : Measure H)) =
      T * ∫ x, g x ∂(μ.val : Measure H) := by
  let F : ℝ → H → ℝ := fun t x => g (φ t x)
  have hF : Continuous (Function.uncurry F) := g.continuous.comp φ.cont'
  let u := ContinuousMap.equivBoundedOfCompact H ℝ g
  let : IsFiniteMeasure (volume.restrict (uIoc 0 T)) := by unfold uIoc; infer_instance
  have hint : Integrable (Function.uncurry F) ((volume.restrict (uIoc 0 T)).prod (μ.val : Measure H)) :=
    (integrable_const ‖u‖).mono' hF.aestronglyMeasurable
      (ae_of_all _ fun p => u.norm_coe_le_norm (φ p.1 p.2))
  change (∫ x, (∫ t in 0..T, F t x) ∂(μ.val : Measure H)) = _
  rw [← intervalIntegral_integral_swap hint]
  simp only [F, integral_invariant_slice]
  simp

omit [MeasurableSpace H] [BorelSpace H] in
theorem exists_spatial_minimum {g : H → ℝ} (hg : Continuous g) :
    ∃ x, g x = ⨅ y, g y := by
  obtain ⟨x, _, hx⟩ := isCompact_univ.exists_isMinOn univ_nonempty hg.continuousOn
  exact ⟨x, (ciInf_eq_of_forall_ge_of_forall_gt_exists_lt
    (fun y => hx (mem_univ y)) (fun w hw => ⟨x, hw⟩)).symm⟩

omit [MeasurableSpace H] [BorelSpace H] [Nonempty H] in
theorem spatial_inf_le {g : H → ℝ} (hg : Continuous g) (x : H) :
    (⨅ y, g y) ≤ g x :=
  ciInf_le ((isCompact_range hg).bddBelow) x

omit [Nonempty H] in
theorem spatial_inf_le_integral {g : H → ℝ} (hg : Continuous g) (μ : ProbabilityMeasure H) :
    (⨅ y, g y) ≤ ∫ y, g y ∂(μ : Measure H) := by
  have hint : Integrable g (μ : Measure H) :=
    (ContinuousMap.equivBoundedOfCompact H ℝ ⟨g,hg⟩).integrable _
  simpa using integral_mono (μ := (μ : Measure H)) (integrable_const (⨅ y, g y)) hint (spatial_inf_le hg)

omit [Nonempty H] in
theorem time_average_le_mean (φ : Flow ℝ H) (g : C(H, ℝ)) (T : ℝ) (hT : 0 < T)
    (μ : invariantProbabilities φ) :
    (⨅ y, segmentAction φ g T y / T) ≤ ∫ y, g y ∂(μ.val : Measure H) := by
  have h := spatial_inf_le_integral ((segmentAction_continuous φ g T).div_const T) μ.val
  simpa [integral_div, invariant_segment_integral, hT.ne', mul_div_cancel_left₀] using h

end Integration

section Minimum

variable {H : Type*} [MetricSpace H] [CompactSpace H] [Nonempty H] [MeasurableSpace H] [BorelSpace H]

omit [Nonempty H] in
/-- Along any divergent sequence of positive real durations a subsequence of segment laws
converges to a law invariant for the whole flow, allowing the starting points to vary. -/
theorem exists_invariant_occupation_subseq (φ : Flow ℝ H) (x : ℕ → H)
    (T : ℕ → {r : ℝ // 0 < r}) (hT : Tendsto (fun n => (T n).val) atTop atTop) :
    ∃ (μ : invariantProbabilities φ) (k : ℕ → ℕ), StrictMono k ∧
      Tendsto (fun n => occupation φ (T (k n)) (x (k n))) atTop (𝓝 μ.val) := by
  obtain ⟨ν, k, hk, hν⟩ := CompactSpace.tendsto_subseq (fun n => occupation φ (T n) (x n))
  exact ⟨⟨ν, occupation_limit_invariant φ (x ∘ k) (T ∘ k) ν (hT.comp hk.tendsto_atTop) hν⟩,
    k, hk, hν⟩

/-- The invariant minimum is attained and spatial minima of segment averages converge to it. -/
theorem timeMinimum [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]
    (D : PhysicalBoundary H) (hg : Continuous (observable D)) :
    (∃ μ : invariantProbabilities D.flow, (∫ x, observable D x ∂(μ.val : Measure H)) = leastAction D) ∧
    Tendsto (fun T : ℝ => ⨅ x : H, segmentAction D.flow (observable D) T x / T)
      atTop (𝓝 (leastAction D)) := by
  classical
  let g : C(H, ℝ) := ⟨observable D, hg⟩
  let mean (μ : ProbabilityMeasure H) : ℝ := ∫ x, g x ∂(μ : Measure H)
  have hm : Continuous mean := ProbabilityMeasure.continuous_integral_continuousMap g
  let unitDurations (n : ℕ) : {r : ℝ // 0 < r} := ⟨(n : ℝ) + 1, by positivity⟩
  have hU : Tendsto (fun n => (unitDurations n).val) atTop atTop :=
    tendsto_atTop_mono (fun n => show (n : ℝ) ≤ n + 1 by linarith) tendsto_natCast_atTop_atTop
  obtain ⟨ν, _⟩ := exists_invariant_occupation_subseq D.flow (fun _ => Classical.arbitrary H)
    unitDurations hU
  let : Nonempty (invariantProbabilities D.flow) := ⟨ν⟩
  obtain ⟨μ, hμ, hmin⟩ := (isCompact_invariantProbabilities D.flow).exists_isMinOn
    ⟨ν.val, ν.property⟩ hm.continuousOn
  let μ₀ : invariantProbabilities D.flow := ⟨μ, hμ⟩
  have h₀ : mean μ₀.val = leastAction D := by
    symm
    apply ciInf_eq_of_forall_ge_of_forall_gt_exists_lt
    · exact fun ρ => hmin ρ.property
    · exact fun z hz => ⟨μ₀, hz⟩
  refine ⟨⟨μ₀, h₀⟩, tendsto_order.2 ⟨?_, ?_⟩⟩
  · intro a ha
    by_contra h
    have bad : ∃ᶠ t : ℝ in atTop, (⨅ x, segmentAction D.flow g t x / t) ≤ a := by
      simpa only [g, ContinuousMap.coe_mk, not_lt] using not_eventually.mp h
    have pick (n : ℕ) := frequently_atTop.mp bad ((n : ℝ) + 1)
    choose t ht hbad using pick
    let T (n : ℕ) : {r : ℝ // 0 < r} := ⟨t n, lt_of_lt_of_le (by positivity) (ht n)⟩
    have hT : Tendsto (fun n => (T n).val) atTop atTop := tendsto_atTop_mono ht hU
    choose x hx using fun n : ℕ =>
      exists_spatial_minimum ((segmentAction_continuous D.flow g (t n)).div_const (t n))
    obtain ⟨ρ, k, _, hρ⟩ := exists_invariant_occupation_subseq D.flow x T hT
    have upper (n : ℕ) : mean (occupation D.flow (T (k n)) (x (k n))) ≤ a := by
      unfold mean
      rw [occupation_integral]
      exact (hx (k n)).le.trans (hbad (k n))
    have := le_of_tendsto (hm.continuousAt.tendsto.comp hρ) (Eventually.of_forall upper)
    exact ha.not_ge (h₀ ▸ (hmin ρ.property).trans this)
  · intro b hb
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    exact (time_average_le_mean D.flow g t ht μ₀).trans_lt (show mean μ₀.val < b from h₀.trans_lt hb)

end Minimum

end SmoothPoincare.MasterTwo.BoundaryAction
