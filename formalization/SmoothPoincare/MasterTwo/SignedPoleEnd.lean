import SmoothPoincare.MasterTwo.MarkedConformalComparison
import SmoothPoincare.MasterTwo.SignedChartGeometry

/-! # Nonvanishing on the marked pole end and its signed complement

Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
Input 0e13b02. Configured bounded proof helper GPT-6.2 Sol/ultra.
Actual serving settings unavailable. -/

noncomputable section

open Bundle DifferentialGeometry Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

private theorem norm_poleTwoForm_isometricPullback (β : PoleTwoForm)
    (R : PoleModel ≃ₗᵢ[ℝ] PoleModel) :
    ‖β.compContinuousLinearMap R.toContinuousLinearEquiv.toContinuousLinearMap‖ = ‖β‖ := by
  let pullback (S : PoleModel ≃ₗᵢ[ℝ] PoleModel) (a : PoleTwoForm) : PoleTwoForm :=
    a.compContinuousLinearMap S.toContinuousLinearEquiv.toContinuousLinearMap
  have hle (S : PoleModel ≃ₗᵢ[ℝ] PoleModel) (a : PoleTwoForm) :
      ‖pullback S a‖ ≤ ‖a‖ := by
    simpa [pullback] using a.norm_compContinuousLinearMap_le
      S.toContinuousLinearEquiv.toContinuousLinearMap
  have hcancel : pullback R.symm (pullback R β) = β := by
    ext v
    change β (fun i => R (R.symm (v i))) = β v
    simp
  have hrev := hle R.symm (pullback R β)
  rw [hcancel] at hrev
  exact le_antisymm (hle R β) hrev

/-- Both alternating slots contribute the inverse-square derivative scale, and
the remaining pullback is by a Euclidean isometry. -/
theorem norm_rescaled_poleInversion_pullback (β : PoleTwoForm) {y : PoleModel} (hy : y ≠ 0) :
    ‖‖y‖ ^ 4 • β.compContinuousLinearMap (fderiv ℝ poleInversion y)‖ = ‖β‖ := by
  let R := (ℝ ∙ y)ᗮ.reflection
  rw [(hasFDerivAt_poleInversion hy).fderiv, poleTwoForm_pullback_smul, smul_smul,
    show ‖y‖ ^ 4 * ((‖y‖ ^ 2)⁻¹) ^ 2 = 1 by field_simp [norm_ne_zero_iff.mpr hy],
    one_smul]
  exact norm_poleTwoForm_isometricPullback β R

/-- A nonzero marked coefficient bounds the rescaled form uniformly in direction. -/
theorem HasPolePrincipalPart.eventually_norm_lower {A : PoleModel → PoleTwoForm} {β : PoleTwoForm}
    (h : HasPolePrincipalPart A β) (hβ : β ≠ 0) :
    ∀ᶠ y in 𝓝[≠] (0 : PoleModel), ‖β‖ / 2 < ‖‖y‖ ^ 4 • A y‖ := by
  have ht := tendsto_zero_iff_norm_tendsto_zero.mp h
  have hs := ht.eventually (Iio_mem_nhds (half_pos (norm_pos_iff.mpr hβ)))
  filter_upwards [hs, self_mem_nhdsWithin] with y hsmall (hy : y ≠ 0)
  change ‖‖y‖ ^ 4 • (A y - β.compContinuousLinearMap (fderiv ℝ poleInversion y))‖ <
    ‖β‖ / 2 at hsmall
  rw [smul_sub] at hsmall
  have hb := norm_le_insert (‖y‖ ^ 4 • A y)
    (‖y‖ ^ 4 • β.compContinuousLinearMap (fderiv ℝ poleInversion y))
  rw [norm_rescaled_poleInversion_pullback β hy] at hb
  linarith

theorem HasPolePrincipalPart.eventually_ne_zero {A : PoleModel → PoleTwoForm} {β : PoleTwoForm}
    (h : HasPolePrincipalPart A β) (hβ : β ≠ 0) :
    ∀ᶠ y in 𝓝[≠] (0 : PoleModel), A y ≠ 0 := by
  filter_upwards [h.eventually_norm_lower hβ] with y hy
  intro hz
  rw [hz, smul_zero, norm_zero] at hy
  exact (not_lt_of_ge (by positivity : 0 ≤ ‖β‖ / 2)) hy

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T1Space M] {p : M}

/-- The part of the original deleted manifold within radius `r` in the marked chart. -/
def SmoothPoleChart.markedPoleEnd (C : SmoothPoleChart I M p) (r : ℝ) : Set (poleOpen p) :=
  {q | q.val ∈ C.chart.source ∧ C.chart q.val ∈ Metric.ball (0 : PoleModel) r}

omit [IsManifold I ∞ M] in
private theorem SmoothPoleChart.chart_ne_zero (C : SmoothPoleChart I M p)
    {q : poleOpen p} (hq : q.val ∈ C.chart.source) : C.chart q.val ≠ 0 :=
  fun hz => q.property (C.chart.injOn hq C.pole_mem (hz.trans C.pole_eq_zero.symm))

private theorem SmoothPoleChart.formCoordinates_eq_zero (C : SmoothPoleChart I M p)
    {α : DifferentialForm I (poleOpen p) 2} {q : poleOpen p}
    (hq : q.val ∈ C.chart.source) (hz : α q = 0) : C.formCoordinates α (C.chart q.val) = 0 := by
  classical
  let x := C.chart.symm (C.chart q.val)
  let L : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (C.chart q.val)
  let value (z : M) : PoleTwoForm := if h : z ≠ p then α ⟨z, h⟩ else 0
  let pullback : PoleTwoForm →ₗ[ℝ] PoleTwoForm := ContinuousAlternatingMap.compContinuousLinearMapₗ L
  have hvalue : value x = 0 := by
    have hl : x = q.val := C.chart.left_inv hq
    rw [hl]
    have hv : value q.val = α q := dite_eq_left (show q.val ≠ p from q.property)
    exact hv.trans hz
  change pullback (value x) = 0
  rw [hvalue, pullback.map_zero]

/-- A positive radius works for the actual inverse chart and all punctured
points in the coordinate ball of that radius. -/
theorem SmoothPoleChart.HasMarkedPrincipalPart.exists_markedPoleEnd
    {C : SmoothPoleChart I M p} {F : PoleModel ≃L[ℝ] TangentSpace I p}
    {α : DifferentialForm I (poleOpen p) 2} {u : CovariantPoleTensor}
    (h : C.HasMarkedPrincipalPart F α u) (hu : u ≠ 0) :
    ∃ r > 0, Metric.ball (0 : PoleModel) r ⊆ C.chart.target ∧
      ∀ q ∈ C.markedPoleEnd r, α q ≠ 0 := by
  let β := covariantExteriorBridge PoleModel 2 u
  have hβ : β.compContinuousLinearMap F.toContinuousLinearMap ≠ 0 := by
    intro hz
    apply hu
    have hz' : β = 0 := by
      ext v
      change β v = 0
      have hv := DFunLike.congr_fun hz (fun i => F.symm (v i))
      change β (fun i => F (F.symm (v i))) = 0 at hv
      have hvec : (fun i => F (F.symm (v i))) = v := funext (fun i => F.apply_symm_apply (v i))
      exact (congrArg β hvec).symm.trans hv
    exact (covariantExteriorBridge PoleModel 2).injective
      (hz'.trans (covariantExteriorBridge PoleModel 2).map_zero.symm)
  have hcoord := HasPolePrincipalPart.eventually_ne_zero h hβ
  obtain ⟨r₁, hr₁, h₁⟩ := Metric.mem_nhdsWithin_iff.mp hcoord
  have h0 : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  obtain ⟨r₂, hr₂, h₂⟩ := Metric.mem_nhds_iff.mp (C.chart.open_target.mem_nhds h0)
  refine ⟨min r₁ r₂, lt_min hr₁ hr₂, (Metric.ball_subset_ball (min_le_right ..)).trans h₂, ?_⟩
  intro q hq hz
  have hy := h₁ ⟨Metric.ball_subset_ball (min_le_left r₁ r₂) hq.2, C.chart_ne_zero hq.1⟩
  exact hy (C.formCoordinates_eq_zero hq.1 hz)

/-- The marked expansion gives nonvanishing eventually in the physical
puncture, using the ambient neighborhoods of the marked point. -/
theorem SmoothPoleChart.HasMarkedPrincipalPart.eventually_ne_zero
    {C : SmoothPoleChart I M p} {F : PoleModel ≃L[ℝ] TangentSpace I p}
    {α : DifferentialForm I (poleOpen p) 2} {u : CovariantPoleTensor}
    (h : C.HasMarkedPrincipalPart F α u) (hu : u ≠ 0) :
    ∀ᶠ q in comap (fun q : poleOpen p => q.val) (𝓝 p), α q ≠ 0 := by
  obtain ⟨r, hr, _, hn⟩ := h.exists_markedPoleEnd hu
  let U := C.chart.source ∩ C.chart ⁻¹' Metric.ball (0 : PoleModel) r
  have hU : IsOpen U :=
    C.chart.contMDiffOn.continuousOn.isOpen_inter_preimage C.chart.open_source Metric.isOpen_ball
  have hp : p ∈ U := ⟨C.pole_mem, by simpa [C.pole_eq_zero] using hr⟩
  exact (Eventually.comap (hU.mem_nhds hp) (fun q : poleOpen p => q.val)).mono hn

omit [IsManifold I ∞ M] in
/-- The exact complement of a positive-radius marked end is compact on a
compact ambient manifold. -/
theorem SmoothPoleChart.isCompact_markedPoleEnd_compl [CompactSpace M]
    (C : SmoothPoleChart I M p) {r : ℝ} (hr : 0 < r) : IsCompact (C.markedPoleEnd r)ᶜ := by
  let U := C.chart.source ∩ C.chart ⁻¹' Metric.ball (0 : PoleModel) r
  have hU : IsOpen U :=
    C.chart.contMDiffOn.continuousOn.isOpen_inter_preimage C.chart.open_source Metric.isOpen_ball
  have hp : p ∈ U := ⟨C.pole_mem, by simpa [C.pole_eq_zero] using hr⟩
  have hsub : Uᶜ ⊆ range (fun q : poleOpen p => q.val) := by
    intro x hx
    exact ⟨⟨x, fun he => hx (he.symm ▸ hp)⟩, rfl⟩
  exact Topology.IsEmbedding.subtypeVal.isInducing.isCompact_preimage'
    hU.isClosed_compl.isCompact hsub

/-- A strictly positive chart projection detects a nonzero value of the
same physical form at the inverse chart point. -/
theorem ne_zero_of_signedChartFormCoordinates_pos
    (c : PartialDiffeomorph I 𝓘(ℝ, PoleModel) (poleOpen p) PoleModel ∞)
    (α : DifferentialForm I (poleOpen p) 2) (z : PoleModel) (γ : EuclideanSpace ℝ (Fin 6))
    (h : 0 < inner ℝ (signedChartFormCoordinates c α z) γ) : α (c.symm z) ≠ 0 := by
  intro hz
  let L : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘(ℝ, PoleModel) I c.symm z
  let pullback : PoleTwoForm →ₗ[ℝ] PoleTwoForm := ContinuousAlternatingMap.compContinuousLinearMapₗ L
  let a : PoleTwoForm := α (c.symm z)
  have ha : a = 0 := hz
  change 0 < inner ℝ (WithLp.toLp 2 (flatCoordinateFormEquiv (pullback a))) γ at h
  rw [ha, pullback.map_zero, flatCoordinateFormEquiv.map_zero, WithLp.toLp_zero, inner_zero_left] at h
  exact (lt_irrefl 0) h

/-- A zero-free marked end has a compact complementary core. A positive signed
chart cover of that entire core certifies global nonvanishing for this same form. -/
theorem SmoothPoleChart.HasMarkedPrincipalPart.exists_end_with_signedCover [CompactSpace M]
    {C : SmoothPoleChart I M p} {F : PoleModel ≃L[ℝ] TangentSpace I p}
    {α : DifferentialForm I (poleOpen p) 2} {u : CovariantPoleTensor}
    (h : C.HasMarkedPrincipalPart F α u) (hu : u ≠ 0) :
    ∃ r > 0, Metric.ball (0 : PoleModel) r ⊆ C.chart.target ∧
      (∀ q ∈ C.markedPoleEnd r, α q ≠ 0) ∧
      IsCompact (C.markedPoleEnd r)ᶜ ∧
      ∀ {ι : Type*}
        (c : ι → PartialDiffeomorph I 𝓘(ℝ, PoleModel) (poleOpen p) PoleModel ∞)
        (D : ι → Set PoleModel) (γ : ι → EuclideanSpace ℝ (Fin 6)),
        (∀ i, D i ⊆ (c i).target) →
        ((C.markedPoleEnd r)ᶜ ⊆ ⋃ i, (c i).symm '' D i) →
        (∀ i z, z ∈ D i → 0 < inner ℝ (signedChartFormCoordinates (c i) α z) (γ i)) →
        ∀ q, α q ≠ 0 := by
  obtain ⟨r, hr, hball, hn⟩ := h.exists_markedPoleEnd hu
  refine ⟨r, hr, hball, hn, C.isCompact_markedPoleEnd_compl hr, fun c D γ _ hcover hpos q => ?_⟩
  by_cases he : q ∈ C.markedPoleEnd r
  · exact hn q he
  · obtain ⟨i, z, hz, rfl⟩ := Set.mem_iUnion.mp (hcover he)
    exact ne_zero_of_signedChartFormCoordinates_pos (c i) α z (γ i) (hpos i z hz)

end SmoothPoincare.MasterTwo
