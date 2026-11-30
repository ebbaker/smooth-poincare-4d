import SmoothPoincare.MasterTwo.WeightedPunctureDomains
import Mathlib.Geometry.Manifold.BumpFunction

/-! # Extending the inverted radius from the marked chart
Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
A smooth cutoff supported in the actual chart leaves its entire pole germ unchanged. -/

noncomputable section
open Bundle DifferentialGeometry Filter Function Set
open scoped Topology Manifold ContDiff

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] {p : M}

/-- Every actual marked smooth chart admits a positive smooth global radius on its
puncture, identically one outside a closed subset of that chart. -/
theorem SmoothPoleChart.exists_markedEndRadius (C : SmoothPoleChart I M p) :
    ∃ e : MarkedEndRadius I C, ∃ K : Set M, IsCompact K ∧ K ⊆ C.chart.source ∧
      ∀ x : poleOpen p, (x : M) ∉ K → e.radius x = 1 := by
  obtain ⟨b, -, hb⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := I) p).mem_iff.mp
    (C.chart.open_source.mem_nhds C.pole_mem)
  let L : poleOpen p → ℝ := fun x => -(b x.val * Real.log ‖C.chart x.val‖)
  have hL : ContMDiff I 𝓘(ℝ) ∞ L := by
    intro x
    by_cases hx : x.val ∈ tsupport b
    · have hs := hb hx
      have h0 : C.chart x.val ≠ 0 := by
        intro he
        exact x.property (C.chart.injOn hs C.pole_mem (he.trans C.pole_eq_zero.symm))
      have hc := (C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds hs)).comp x
        (contMDiff_subtype_val (U := poleOpen p) x)
      have hn := (contDiffAt_norm ℝ h0).contMDiffAt.comp x hc
      have hl := (Real.contDiffAt_log.mpr (norm_ne_zero_iff.mpr h0)).contMDiffAt.comp x hn
      exact ((b.contMDiffAt.comp x (contMDiff_subtype_val (U := poleOpen p) x)).mul hl).neg
    · apply (contMDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
      have hz := (isClosed_tsupport (f := (b : M → ℝ))).isOpen_compl.mem_nhds hx
      filter_upwards [continuous_subtype_val.continuousAt.preimage_mem_nhds hz] with z hz
      change -(b z.val * Real.log ‖C.chart z.val‖) = 0
      simp [image_eq_zero_of_notMem_tsupport hz]
  let e : MarkedEndRadius I C :=
    { radius := fun x => Real.exp (L x)
      positive := fun _ => Real.exp_pos _
      smooth := fun x => Real.contDiff_exp.contDiffAt.contMDiffAt.comp x (hL x)
      at_pole := by
        have he := b.eventuallyEq_one
        filter_upwards [Filter.Eventually.comap he (fun x : poleOpen p => x.val),
          Filter.Eventually.comap (C.chart.open_source.mem_nhds C.pole_mem)
            (fun x : poleOpen p => x.val)] with x hx hs
        have hn : C.chart x.val ≠ 0 := by
          intro h
          exact x.property (C.chart.injOn hs C.pole_mem (h.trans C.pole_eq_zero.symm))
        change b x.val = 1 at hx
        simp [L, hx, Real.exp_neg, Real.exp_log (norm_pos_iff.mpr hn)] }
  refine ⟨e, tsupport b, b.hasCompactSupport, hb, ?_⟩
  intro x hx
  change Real.exp (-(b x.val * Real.log ‖C.chart x.val‖)) = 1
  simp [image_eq_zero_of_notMem_tsupport hx]

end SmoothPoincare.MasterTwo
