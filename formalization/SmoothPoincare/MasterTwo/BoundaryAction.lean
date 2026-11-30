import SmoothPoincare.MasterTwo.BoundaryAction.Clock
import SmoothPoincare.MasterTwo.BoundaryAction.SmoothGauge

/-! # Least action on one outward boundary

M2F-06-E01 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The complete flow is fixed by the outward volume and the restricted ambient form.
-/

noncomputable section

open Filter MeasureTheory Set
open scoped Topology Manifold ContDiff

namespace SmoothPoincare.MasterTwo.BoundaryAction

variable {H : Type*} [MetricSpace H] [CompactSpace H] [Nonempty H]
  [MeasurableSpace H] [BorelSpace H]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]

omit [Nonempty H] in
/-- All-time invariance annihilates the derivative of a smooth primitive correction. -/
theorem integral_generator_zero (D : PhysicalBoundary H) (f : C^∞⟮𝓡 3, H; ℝ⟯)
    (μ : invariantProbabilities D.flow) :
    (∫ x, generator D f x ∂(μ.val : Measure H)) = 0 := by
  let u : C(H, ℝ) := ⟨generator D f, generator_continuous D f⟩
  let h : C(H, ℝ) := ⟨f, f.contMDiff.continuous⟩
  have hx : ∀ x, segmentAction D.flow u 1 x = h (D.flow 1 x) - h x :=
    segmentAction_generator D f 1
  have ha := invariant_segment_integral D.flow μ u 1
  simp only [hx, one_mul] at ha
  have hi {w : H → ℝ} (hw : Continuous w) : Integrable w (μ.val : Measure H) :=
    hw.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hi1 : Integrable (fun x => h (D.flow 1 x)) (μ.val : Measure H) :=
    hi (h.continuous.comp (D.flow.continuous_toFun 1))
  rw [integral_sub hi1 (hi h.continuous),
    integral_invariant_slice, sub_self] at ha
  exact ha.symm

omit [Nonempty H] in
/-- Adding an exact primitive changes the raw segment by its two endpoints. -/
theorem gauge_segment_and_mean (D : PhysicalBoundary H) (f : C^∞⟮𝓡 3, H; ℝ⟯)
    (μ : invariantProbabilities D.flow) :
    (∀ T x, segmentAction D.flow (fun y => observable D y + generator D f y) T x =
        segmentAction D.flow (observable D) T x + (f (D.flow T x) - f x)) ∧
    (∫ x, observable D x + generator D f x ∂(μ.val : Measure H)) =
      ∫ x, observable D x ∂(μ.val : Measure H) := by
  have hg := (observable_contMDiff D).continuous
  have hf := generator_continuous D f
  constructor
  · intro T x
    have ho : Continuous (fun t => D.flow t x) := D.flow.continuous continuous_id continuous_const
    rw [← segmentAction_generator D f]
    exact intervalIntegral.integral_add ((hg.comp ho).intervalIntegrable ..)
      ((hf.comp ho).intervalIntegrable ..)
  · rw [integral_add (hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)),
      integral_generator_zero D f μ, add_zero]

private theorem commonTime_of_timeMinimum (D : PhysicalBoundary H) (hg : Continuous (observable D))
    (hmin : ∃ μ : invariantProbabilities D.flow,
      (∫ x, observable D x ∂(μ.val : Measure H)) = leastAction D)
    (htime : Tendsto (fun T : ℝ => ⨅ x : H, segmentAction D.flow (observable D) T x / T)
      atTop (𝓝 (leastAction D))) :
    (∀ μ : invariantProbabilities D.flow, 0 < ∫ x, observable D x ∂(μ.val : Measure H)) ↔
      ∃ T : ℝ, 0 < T ∧ ∀ x, 0 < segmentAction D.flow (observable D) T x := by
  let g : C(H, ℝ) := ⟨_, hg⟩
  constructor
  · intro hpos
    obtain ⟨μ, hμ⟩ := hmin
    have hm : 0 < leastAction D := hμ ▸ hpos μ
    obtain ⟨T, hT, hgood⟩ := ((eventually_gt_atTop (0 : ℝ)).and
      ((tendsto_order.mp htime).1 _ hm)).exists
    refine ⟨T, hT, fun x => ?_⟩
    have hx := spatial_inf_le ((segmentAction_continuous D.flow g T).div_const T) x
    exact (div_pos_iff_of_pos_right hT).mp (lt_of_lt_of_le hgood hx)
  · rintro ⟨T, hT, hpos⟩ μ
    obtain ⟨x, hx⟩ := exists_spatial_minimum ((segmentAction_continuous D.flow g T).div_const T)
    exact lt_of_lt_of_le (div_pos (hpos x) hT) (hx.le.trans (time_average_le_mean D.flow g T hT μ))

omit [Nonempty H] in
private theorem gaugeSup_of_timeMinimum (D : PhysicalBoundary H) (hg : Continuous (observable D))
    (hgen : ∀ f : C^∞⟮𝓡 3, H; ℝ⟯, Continuous (generator D f))
    (hw : ∀ T : ℝ, 0 < T →
      let f := weightedGauge D.flow (observable D) T
      ContMDiff (𝓡 3) 𝓘(ℝ, ℝ) ∞ f ∧
        ∀ x, observable D x + generator D f x = segmentAction D.flow (observable D) T x / T)
    (hmin : ∃ μ : invariantProbabilities D.flow,
      (∫ x, observable D x ∂(μ.val : Measure H)) = leastAction D)
    (htime : Tendsto (fun T : ℝ => ⨅ x : H, segmentAction D.flow (observable D) T x / T)
      atTop (𝓝 (leastAction D))) :
    (⨆ f : C^∞⟮𝓡 3, H; ℝ⟯, ⨅ x : H, observable D x + generator D f x) = leastAction D := by
  obtain ⟨μ, hμ⟩ := hmin
  apply ciSup_eq_of_forall_le_of_forall_lt_exists_gt
  · intro f
    calc (⨅ x, observable D x + generator D f x)
          ≤ ∫ x, observable D x + generator D f x ∂(μ.val : Measure H) :=
            spatial_inf_le_integral (hg.add (hgen f)) μ.val
      _ = _ := (gauge_segment_and_mean D f μ).2.trans hμ
  · intro lower hlower
    obtain ⟨T, hT, hgood⟩ := ((eventually_gt_atTop (0 : ℝ)).and
      ((tendsto_order.mp htime).1 _ hlower)).exists
    obtain ⟨hsmooth, heval⟩ := hw T hT
    refine ⟨⟨_, hsmooth⟩, ?_⟩
    change lower < ⨅ x, observable D x + generator D (weightedGauge D.flow (observable D) T) x
    simpa only [heval] using hgood

end SmoothPoincare.MasterTwo.BoundaryAction

namespace SmoothPoincare.MasterTwo

open BoundaryAction

variable {H : Type*} [MetricSpace H] [CompactSpace H] [Nonempty H]
  [MeasurableSpace H] [BorelSpace H]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]

/-- Positivity of all invariant means is detected at one time common to the entire boundary. -/
theorem boundaryAction_commonTimeAndGauge (D : PhysicalBoundary H) : CommonTimeAndGauge D := by
  have hg := (observable_contMDiff D).continuous
  obtain ⟨hmin, htime⟩ := timeMinimum D hg
  exact ⟨commonTime_of_timeMinimum D hg hmin htime, weightedGauge_spec D⟩

/-- The least physical action is attained, is the real-time limit of spatial minima,
and equals the supremum of pointwise minima over all smooth primitive corrections. -/
theorem leastBoundaryAction_eq_timeLimit_eq_gaugeSup (D : PhysicalBoundary H) : VariationalFormula D := by
  have hg := (observable_contMDiff D).continuous
  obtain ⟨hmin, htime⟩ := timeMinimum D hg
  exact ⟨hmin, htime, gaugeSup_of_timeMinimum D hg (generator_continuous D)
    (weightedGauge_spec D) hmin htime⟩

omit [MeasurableSpace H] [BorelSpace H] in
/-- The two pointwise infima in the formula are actual spatial minima. -/
theorem boundaryAction_spatialMinima (D : PhysicalBoundary H) (T : {t : ℝ // 0 < t})
    (f : C^∞⟮𝓡 3, H; ℝ⟯) :
    (∃ x, segmentAction D.flow (observable D) T.val x / T.val =
      ⨅ y, segmentAction D.flow (observable D) T.val y / T.val) ∧
    (∃ x, observable D x + generator D f x = ⨅ y, observable D y + generator D f y) := by
  have hg := (observable_contMDiff D).continuous
  exact ⟨exists_spatial_minimum ((segmentAction_continuous D.flow ⟨_, hg⟩ T.val).div_const T.val),
    exists_spatial_minimum (hg.add (generator_continuous D f))⟩

/-- The least action is positive precisely when all starting points pass the same time test. -/
theorem leastBoundaryAction_pos_iff (D : PhysicalBoundary H) :
    0 < leastAction D ↔ ∃ T : ℝ, 0 < T ∧ ∀ x, 0 < segmentAction D.flow (observable D) T x := by
  rw [← (boundaryAction_commonTimeAndGauge D).1]
  have hg := (observable_contMDiff D).continuous
  constructor
  · intro h μ
    apply h.trans_le
    exact ciInf_le ⟨_, Set.forall_mem_range.mpr (fun ν => spatial_inf_le_integral hg ν.val)⟩ μ
  · intro h
    obtain ⟨μ, hμ⟩ := (leastBoundaryAction_eq_timeLimit_eq_gaugeSup D).1
    exact hμ ▸ h μ

/-- For every smooth positive volume factor the new physical boundary exists. Its
invariant laws are exactly the normalized reweightings of the original laws. -/
theorem leastBoundaryAction_clockTransport (D : PhysicalBoundary H) (b : C^∞⟮𝓡 3, H; ℝ⟯)
    (hp : ∀ x, 0 < b x) :
    let D' := rescaledBoundary D b hp
    ∃ e : invariantProbabilities D.flow ≃ invariantProbabilities D'.flow,
      (∀ μ, (e μ).val = reweight b b.contMDiff.continuous hp μ.val) ∧
      (∀ μ, (∫ x, observable D' x ∂((e μ).val : Measure H)) =
        (∫ x, observable D x ∂(μ.val : Measure H)) / ∫ x, b x ∂(μ.val : Measure H)) ∧
      (∀ t x, segmentAction D'.flow (observable D') (elapsed D.flow b x t) x =
        segmentAction D.flow (observable D) t x) ∧
      (0 < leastAction D' ↔ 0 < leastAction D) := by
  let D' := rescaledBoundary D b hp
  obtain ⟨_, hα, hvol, _⟩ := rescaledBoundary_data D b hp
  have hc := b.contMDiff.continuous
  have hfield := field_eq_smul_of_volume D D' b hα hvol
  have hm := clocksMatch_of_volume D D' b hc hp hα hvol
  refine ⟨invariantClockEquiv hc hp hm, fun _ => rfl,
    integral_clockEquiv D D' hc hp hα hfield hm, ?_, ?_⟩
  · intro t x
    rw [show observable D' = (fun y => observable D y / b y) from
      funext (observable_rescale D D' hp hα hfield)]
    exact segmentAction_rescale hc hp (observable_contMDiff D).continuous hm x t
  · change 0 < leastAction D' ↔ 0 < leastAction D
    rw [leastBoundaryAction_pos_iff, leastBoundaryAction_pos_iff,
      ← (boundaryAction_commonTimeAndGauge D').1, ← (boundaryAction_commonTimeAndGauge D).1]
    exact allInvariantMeans_pos_rescale_iff D D' hc hp hα hfield hm

end SmoothPoincare.MasterTwo
