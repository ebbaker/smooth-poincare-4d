import Mathlib.Analysis.Real.Sqrt
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Topology.Order.IntermediateValue

/-! # Exact-period obstruction for the positive-chiral product projection

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
On the oriented product cap, the unit test form is the sum of the factor
areas divided by `√2`. The fibre restriction of the self-dual form is its
scalar projection divided by `√2` times the physical area form.
-/

namespace SmoothPoincare.MasterTwo

open MeasureTheory

variable {S : Type*} [TopologicalSpace S] [MeasurableSpace S]
  {μ : Measure S} [Measure.IsOpenPosMeasure μ] {f : S → ℝ}

/-- A nontrivial continuous projection with zero oriented period has
both signs on the fibre. The period is the physical area integral of the
vertical coefficient. The geometric restriction and Stokes supply it. -/
theorem signedProductProjection_signs_of_zeroPeriod
    (hcontinuous : Continuous f) (hintegrable : Integrable f μ)
    (hperiod : (∫ n, f n / Real.sqrt 2 ∂μ) = 0)
    (hnonzero : ∃ n, f n ≠ 0) :
    (∃ n, f n < 0) ∧ (∃ n, 0 < f n) := by
  have hmean : (∫ n, f n ∂μ) = 0 := by
    rw [integral_div] at hperiod
    exact (div_eq_zero_iff.mp hperiod).resolve_right (by positivity)
  obtain ⟨n, hn⟩ := hnonzero
  constructor
  · by_contra h
    push Not at h
    exact (integral_pos_of_integrable_nonneg_nonzero hcontinuous hintegrable h hn).ne' hmean
  · by_contra h
    push Not at h
    have hneg : 0 ≤ -f := fun n => neg_nonneg.mpr (h n)
    have hpos := integral_pos_of_integrable_nonneg_nonzero
      hcontinuous.neg hintegrable.neg hneg (neg_ne_zero.mpr hn)
    change 0 < ∫ n, -f n ∂μ at hpos
    rw [integral_neg, hmean, neg_zero] at hpos
    exact (lt_irrefl _ hpos)

/-- Every connected nonempty fibre of the product cap contains a zero
of the signed projection when the oriented fibre period vanishes. -/
theorem signedProductProjection_exists_zero_of_zeroPeriod
    [ConnectedSpace S] (hcontinuous : Continuous f) (hintegrable : Integrable f μ)
    (hperiod : (∫ n, f n / Real.sqrt 2 ∂μ) = 0) :
    ∃ n, f n = 0 := by
  obtain ⟨n⟩ := (inferInstance : Nonempty S)
  by_cases hn : f n = 0
  · exact ⟨n, hn⟩
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ :=
    signedProductProjection_signs_of_zeroPeriod hcontinuous hintegrable hperiod ⟨n, hn⟩
  obtain ⟨z, hz⟩ := intermediate_value_univ a b hcontinuous
    (show (0 : ℝ) ∈ Set.Icc (f a) (f b) from ⟨ha.le, hb.le⟩)
  exact ⟨z, hz⟩

end SmoothPoincare.MasterTwo
