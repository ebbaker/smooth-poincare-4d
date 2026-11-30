import SmoothPoincare.MasterTwo.WeightedInvertedMetric

/-! # Both directions of the marked puncture end
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
A single deleted neighborhood maps bijectively to the full Cartesian exterior;
the radius agrees there and the complement of the filled chart neighborhood is compact. -/
noncomputable section
open Bundle Filter Set
open scoped Topology Manifold ContDiff

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] {p : M}

omit [IsManifold I ∞ M] in
/-- A genuine tail of the given radius, retaining the missing point and every
angular direction. The exterior starts beyond a single uniform threshold. -/
theorem MarkedEndRadius.exists_cartesianTail [CompactSpace M] (C : SmoothPoleChart I M p)
    (e : MarkedEndRadius I C) :
    ∃ (b : ℝ) (U : Set M), 0 < b ∧ IsOpen U ∧ p ∈ U ∧ IsCompact Uᶜ ∧
      U ⊆ C.chart.source ∧
      BijOn (fun z : poleOpen p => poleInversion (C.chart z.val))
        {z | z.val ∈ U} {x : PoleModel | b⁻¹ < ‖x‖} ∧
      (∀ z : poleOpen p, z.val ∈ U → e.radius z = ‖poleInversion (C.chart z.val)‖) ∧
      (∀ x : PoleModel, b⁻¹ < ‖x‖ → poleInversion x ∈ C.chart.target ∧
        C.chart.symm (poleInversion x) ∈ U ∧ C.chart.symm (poleInversion x) ≠ p) := by
  have ht : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hzero : C.chart.symm 0 = p := by rw [← C.pole_eq_zero]; exact C.chart.left_inv C.pole_mem
  have hlim : Tendsto C.chart.symm (𝓝 0) (𝓝 p) := by
    have hc := C.chart.symm.contMDiffOn.continuousOn.continuousAt (C.chart.open_target.mem_nhds ht)
    exact (congrArg (fun z => 𝓝 z) hzero) ▸ hc.tendsto
  have hev := hlim.eventually (Filter.eventually_comap.mp e.at_pole)
  obtain ⟨b, hb, hB⟩ := Metric.mem_nhds_iff.mp ((show ∀ᶠ y in 𝓝 (0 : PoleModel), y ∈ C.chart.target from C.chart.open_target.mem_nhds ht).and hev)
  let U := C.chart.source ∩ C.chart ⁻¹' Metric.ball 0 b
  have hu : IsOpen U := C.chart.contMDiffOn.continuousOn.isOpen_inter_preimage C.chart.open_source Metric.isOpen_ball
  have hU (x : PoleModel) (hx : b⁻¹ < ‖x‖) : poleInversion x ∈ Metric.ball 0 b := by
    rw [Metric.mem_ball, dist_zero_right, norm_poleInversion]
    exact (inv_lt_comm₀ (lt_trans (inv_pos.mpr hb) hx) hb).mpr hx
  have hinv (x : PoleModel) (hx : b⁻¹ < ‖x‖) :
      poleInversion x ∈ C.chart.target ∧ C.chart.symm (poleInversion x) ∈ U ∧
        C.chart.symm (poleInversion x) ≠ p := by
    have hy := (hB (hU x hx)).1
    refine ⟨hy, ⟨C.chart.map_target hy, ?_⟩, ?_⟩
    · change C.chart (C.chart.symm (poleInversion x)) ∈ Metric.ball 0 b
      exact (C.chart.right_inv hy).symm ▸ hU x hx
    · intro h
      have hz : poleInversion x = 0 := (C.chart.right_inv hy).symm.trans ((congrArg C.chart h).trans C.pole_eq_zero)
      have hn := norm_poleInversion x
      rw [hz, norm_zero] at hn
      exact (inv_pos.mpr ((inv_pos.mpr hb).trans hx)).ne' hn.symm
  refine ⟨b, U, hb, hu, ⟨C.pole_mem, by simpa [C.pole_eq_zero] using hb⟩,
    hu.isClosed_compl.isCompact, inter_subset_left, ⟨?_, ?_, ?_⟩, ?_, hinv⟩
  · intro z hz
    have hy : 0 < ‖C.chart z.val‖ := norm_pos_iff.mpr (fun h =>
      z.property (C.chart.injOn hz.1 C.pole_mem (h.trans C.pole_eq_zero.symm)))
    change b⁻¹ < ‖poleInversion (C.chart z.val)‖
    rw [norm_poleInversion]
    exact (inv_lt_inv₀ hb hy).mpr (by simpa using hz.2)
  · intro z hz w hw h
    exact Subtype.ext (C.chart.injOn hz.1 hw.1 ((Function.LeftInverse.injective
      (fun x : PoleModel => poleInversion_involutive x)) h))
  · intro x hx
    obtain ⟨hy, hu, hp⟩ := hinv x hx
    refine ⟨⟨C.chart.symm (poleInversion x), hp⟩, hu, ?_⟩
    change poleInversion (C.chart (C.chart.symm (poleInversion x))) = x
    exact (congrArg poleInversion (C.chart.right_inv hy)).trans (poleInversion_involutive x)
  · intro z hz
    exact ((hB hz.2).2 z (C.chart.left_inv hz.1).symm).trans (norm_poleInversion _).symm

end SmoothPoincare.MasterTwo
