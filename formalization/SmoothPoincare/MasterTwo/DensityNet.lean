import Mathlib.Data.Finset.Max
import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.Instances.Real.Lemmas

/-! # One admissible scale controls the limiting density at every center -/

open Filter Set
open scoped Topology NNReal

namespace SmoothPoincare.MasterTwo

private theorem exists_scale_with_uniform_upper_bound {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    {sStar threshold : ℝ} (hsStar : 0 < sStar) {D : ℝ → X → ℝ} {D0 : X → ℝ}
    (hContinuous : ∀ s ∈ Ioo 0 sStar, Continuous (D s))
    (hMonotone : ∀ x, MonotoneOn (fun s => D s x) (Ioo 0 sStar))
    (hLimit : ∀ x, Tendsto (fun s => D s x) (𝓝[Ioo 0 sStar] 0) (𝓝 (D0 x)))
    (hBelow : ∀ x, D0 x < threshold) :
    ∃ s ∈ Ioo 0 sStar, ∀ x, D s x < threshold := by
  classical
  let U (s : Ioo (0 : ℝ) sStar) : Set X := {x | D s x < threshold}
  have hOpen (s) : IsOpen (U s) := isOpen_lt (hContinuous s s.property) continuous_const
  have hCover : (univ : Set X) ⊆ ⋃ s, U s := by
    intro x _
    have : NeBot (𝓝[Ioo (0 : ℝ) sStar] 0) := left_nhdsWithin_Ioo_neBot hsStar
    have hAdmissible : ∀ᶠ s in 𝓝[Ioo (0 : ℝ) sStar] 0, s ∈ Ioo 0 sStar :=
      self_mem_nhdsWithin
    have hSmall : ∀ᶠ s in 𝓝[Ioo (0 : ℝ) sStar] 0, D s x < threshold :=
      (hLimit x).eventually (Iio_mem_nhds (hBelow x))
    obtain ⟨s, hs, hx⟩ := (hAdmissible.and hSmall).exists
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hx⟩
  obtain ⟨scales, hScales⟩ := isCompact_univ.elim_finite_subcover U hOpen hCover
  have hNonempty : scales.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨s, hs, _⟩ := mem_iUnion₂.mp (hScales (mem_univ x))
    exact ⟨s, hs⟩
  let s := scales.min' hNonempty
  refine ⟨s, s.property, fun x => ?_⟩
  obtain ⟨t, ht, hx⟩ := mem_iUnion₂.mp (hScales (mem_univ x))
  have hst : s ≤ t := scales.min'_le t ht
  exact (hMonotone x s.property t.property hst).trans_lt hx

/-- A finite net with a strict Lipschitz margin bounds the limiting density at every center.
Conversely, a constant limiting density gives such a net at one admissible scale. -/
theorem densityNetCriterion {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    {sStar : ℝ} (hsStar : 0 < sStar) {D : ℝ → X → ℝ} {D0 : X → ℝ} {K : ℝ → ℝ≥0}
    (hContinuous : ∀ s ∈ Ioo 0 sStar, Continuous (D s))
    (hMonotone : ∀ x, MonotoneOn (fun s => D s x) (Ioo 0 sStar))
    (hLimit : ∀ x, Tendsto (fun s => D s x) (𝓝[Ioo 0 sStar] 0) (𝓝 (D0 x)))
    (hLipschitz : ∀ s ∈ Ioo 0 sStar, LipschitzWith (K s) (D s))
    {d ε : ℝ} (hε : 0 < ε) :
    (∀ s ∈ Ioo 0 sStar, ∀ (r : ℝ) (net : Finset X) (hne : net.Nonempty),
      (∀ x, ∃ y ∈ net, dist x y ≤ r) →
      net.sup' hne (D s) + (K s : ℝ) * r < d + ε →
      ∀ x, D0 x < d + ε) ∧
    ((∀ x, D0 x = d) →
      ∃ s ∈ Ioo 0 sStar, ∃ r > 0, ∃ (net : Finset X) (hne : net.Nonempty),
        (∀ x, ∃ y ∈ net, dist x y ≤ r) ∧
        net.sup' hne (D s) + (K s : ℝ) * r < d + ε) := by
  classical
  constructor
  · intro s hs r net hne hNet hMargin x
    have : NeBot (𝓝[Ioo (0 : ℝ) sStar] 0) := left_nhdsWithin_Ioo_neBot hsStar
    have hScale : D0 x ≤ D s x := by
      apply le_of_tendsto (hLimit x)
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hs.1)]
        with t ht hts
      exact hMonotone x ht hs (le_of_lt hts)
    obtain ⟨y, hy, hxy⟩ := hNet x
    have hDist := (hLipschitz s hs).dist_le_mul_of_le hxy
    rw [Real.dist_eq] at hDist
    have hSample : D s x ≤ D s y + (K s : ℝ) * r := by
      rw [add_comm]
      exact sub_le_iff_le_add.mp ((le_abs_self _).trans hDist)
    exact (hScale.trans (hSample.trans (add_le_add_left (Finset.le_sup' (D s) hy) _))).trans_lt
      hMargin
  · intro hConstant
    have hHalf : 0 < ε / 2 := half_pos hε
    have hBelow (x) : D0 x < d + ε / 2 := by
      rw [hConstant x]
      exact lt_add_of_pos_right d hHalf
    obtain ⟨s, hs, hUniform⟩ :=
      exists_scale_with_uniform_upper_bound hsStar hContinuous hMonotone hLimit hBelow
    let r := (ε / 2) / ((K s : ℝ) + 1)
    have hDenom : 0 < (K s : ℝ) + 1 := add_pos_of_nonneg_of_pos (K s).property zero_lt_one
    have hr : 0 < r := div_pos hHalf hDenom
    have hAllowance : (K s : ℝ) * r < ε / 2 := by
      calc
        (K s : ℝ) * r < ((K s : ℝ) + 1) * r :=
          mul_lt_mul_of_pos_right (lt_add_of_pos_right _ zero_lt_one) hr
        _ = ε / 2 := by rw [mul_comm, div_mul_cancel₀ _ (ne_of_gt hDenom)]
    obtain ⟨centers, _, hFinite, hCover⟩ :=
      (isCompact_univ : IsCompact (univ : Set X)).finite_cover_balls hr
    let net := hFinite.toFinset
    have hNet (x) : ∃ y ∈ net, dist x y ≤ r := by
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hCover (mem_univ x))
      exact ⟨y, hFinite.mem_toFinset.mpr hy, le_of_lt (Metric.mem_ball.mp hxy)⟩
    have hne : net.Nonempty := by
      obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨y, hy, _⟩ := hNet x
      exact ⟨y, hy⟩
    have hMax : net.sup' hne (D s) < d + ε / 2 := by
      rw [Finset.sup'_lt_iff]
      exact fun y _ => hUniform y
    refine ⟨s, hs, r, hr, net, hne, hNet, ?_⟩
    calc
      net.sup' hne (D s) + (K s : ℝ) * r < (d + ε / 2) + ε / 2 := add_lt_add hMax hAllowance
      _ = d + ε := by rw [add_assoc, add_halves]

end SmoothPoincare.MasterTwo
