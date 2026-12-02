import SmoothPoincare.QAF.OrdinaryContactCut

/-! # The compact region of the ordinary contact cut

For Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
M2F-02-E13 and QAF-F-E06, checkout `da84286b`. Actual serving settings unavailable.
The two given coordinate balls determine the frontier and local sides of the
original region. The statements are ambient topological and local sign results.
-/

noncomputable section

open DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

open SecondPuncture

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

omit [T2Space M] in
private theorem chartImage_subset_target (e : OpenPartialHomeomorph PoleModel M)
    {s : Set PoleModel} (hs : s ⊆ e.source) : e '' s ⊆ e.target := by
  rintro _ ⟨z, hz, rfl⟩
  exact e.map_source (hs hz)

omit [T2Space M] in
private theorem chart_isImage (e : OpenPartialHomeomorph PoleModel M)
    {s : Set PoleModel} (hs : s ⊆ e.source) : e.IsImage s (e '' s) := by
  apply OpenPartialHomeomorph.IsImage.of_image_eq
  rw [inter_eq_right.mpr hs, inter_eq_right.mpr (chartImage_subset_target e hs)]

private theorem chartImage_closedBall_isClosed (e : OpenPartialHomeomorph PoleModel M)
    {r : ℝ} (hs : closedBall 0 r ⊆ e.source) : IsClosed (e '' closedBall 0 r) :=
  ((isCompact_closedBall 0 r).image_of_continuousOn (e.continuousOn.mono hs)).isClosed

omit [T2Space M] in
private theorem chartImage_closedBall_interior (e : OpenPartialHomeomorph PoleModel M)
    {r : ℝ} (hr : 0 < r) (hs : closedBall 0 r ⊆ e.source) :
    interior (e '' closedBall 0 r) = e '' ball 0 r := by
  have h := (chart_isImage e hs).interior.image_eq
  rw [interior_closedBall 0 hr.ne', inter_eq_right.mpr (ball_subset_closedBall.trans hs),
    inter_eq_right.mpr (interior_subset.trans (chartImage_subset_target e hs))] at h
  exact h.symm

private theorem chartImage_ball_closure (e : OpenPartialHomeomorph PoleModel M)
    {r : ℝ} (hr : 0 < r) (hs : closedBall 0 r ⊆ e.source) :
    closure (e '' ball 0 r) = e '' closedBall 0 r := by
  apply subset_antisymm
  · exact closure_minimal (image_mono ball_subset_closedBall) (chartImage_closedBall_isClosed e hs)
  · have h := (chart_isImage e (ball_subset_closedBall.trans hs)).closure.image_eq
    rw [closure_ball 0 hr.ne', inter_eq_right.mpr hs] at h
    exact h.le.trans inter_subset_right

omit [I.Boundaryless] in
/-- The interior of the given ordinary ball is dense in the whole ball. -/
theorem ContactBallChart.closure_interior_eq {T : MarkedEnd I p} {D : Set M}
    (B : ContactBallChart T q D) : closure (interior D) = D := by
  let hq : Nonempty (poleOpen p) := ⟨⟨q, B.cut.distinct⟩⟩
  let e := B.cut.chart.chart.toOpenPartialHomeomorph.symm.trans
    ((poleOpen p).openPartialHomeomorphSubtypeCoe hq)
  have heD : e '' closedBall 0 B.radius = D := B.image_closedBall
  have hs : closedBall 0 B.radius ⊆ e.source := by
    intro z hz
    simpa [e, OpenPartialHomeomorph.trans_source] using (B.closedBall_subset hz).1
  rw [← heD, chartImage_closedBall_interior e B.radius_pos hs,
    chartImage_ball_closure e B.radius_pos hs]

variable (T : MarkedEnd I p)

private abbrev openPoleBall : Set M := T.poleChart.chart.symm '' ball 0 (T.held / 2)
private abbrev closedPoleBall : Set M := T.poleChart.chart.symm '' closedBall 0 (T.held / 2)

omit [T2Space M] [I.Boundaryless] in
private theorem poleBall_in_chart : closedBall 0 (T.held / 2) ⊆ T.poleChart.chart.target :=
  (closedBall_subset_closedBall (by linarith [T.held_pos, T.margin])).trans T.ball_in_chart

omit [T2Space M] [I.Boundaryless] in
private theorem openPoleBall_isOpen : IsOpen (openPoleBall T) :=
  T.poleChart.chart.toOpenPartialHomeomorph.isOpen_image_symm_of_subset_target isOpen_ball
    (ball_subset_closedBall.trans (poleBall_in_chart T))

omit [I.Boundaryless] in
private theorem closedPoleBall_isClosed : IsClosed (closedPoleBall T) :=
  chartImage_closedBall_isClosed T.poleChart.chart.toOpenPartialHomeomorph.symm (poleBall_in_chart T)

omit [I.Boundaryless] in
private theorem openPoleBall_closure : closure (openPoleBall T) = closedPoleBall T :=
  chartImage_ball_closure T.poleChart.chart.toOpenPartialHomeomorph.symm
    (by linarith [T.held_pos]) (poleBall_in_chart T)

omit [T2Space M] [I.Boundaryless] in
private theorem mem_openPoleBall_center : p ∈ openPoleBall T := by
  refine ⟨0, mem_ball_self (by linarith [T.held_pos]), ?_⟩
  exact (congrArg T.poleChart.chart.symm T.poleChart.pole_eq_zero).symm.trans
    (T.poleChart.chart.left_inv T.poleChart.pole_mem)

omit [I.Boundaryless] in
private theorem mem_end_of_mem_closedPoleBall {x : M} (hx : x ∈ closedPoleBall T) (hp : x ≠ p) :
    x ∈ T.neighborhood := by
  obtain ⟨z, hz, rfl⟩ := hx
  have hzchart := poleBall_in_chart T hz
  refine ⟨hp, T.poleChart.chart.map_target hzchart, ?_⟩
  change T.poleChart.chart (T.poleChart.chart.symm z) ∈ ball 0 T.outer
  have hright : T.poleChart.chart (T.poleChart.chart.symm z) = z :=
    T.poleChart.chart.right_inv hzchart
  rw [hright]
  exact closedBall_subset_ball (by linarith [T.held_pos, T.margin]) hz

omit [I.Boundaryless] in
private theorem disjoint_closedPoleBall {D : Set M} (hD : IsClosed D)
    (hDX : D ⊆ (poleOpen p : Set M)) (hclear : T.neighborhood ≤ exterior p D hD) :
    Disjoint D (closedPoleBall T) := by
  refine Set.disjoint_left.mpr ?_
  intro x hxD hxball
  exact (hclear (mem_end_of_mem_closedPoleBall T hxball (hDX hxD))).2 hxD

omit [T2Space M] [I.Boundaryless] in
/-- The region is closed in the original ambient manifold. -/
theorem contactCobordismRegion_isClosed (D : Set M) : IsClosed (contactCobordismRegion T D) :=
  (isOpen_interior.union (openPoleBall_isOpen T)).isClosed_compl

omit [T2Space M] [I.Boundaryless] in
/-- Compactness of the original closed ambient manifold restricts to the region. -/
theorem contactCobordismRegion_isCompact [CompactSpace M] (D : Set M) :
    IsCompact (contactCobordismRegion T D) :=
  (contactCobordismRegion_isClosed T D).isCompact

omit [I.Boundaryless] in
/-- The region excludes both marked punctures. -/
theorem contactCobordismRegion_subset_twicePunctured {D : Set M} (hq : q ∈ interior D) :
    contactCobordismRegion T D ⊆ (twicePunctured p q : Set M) := by
  intro x hx
  exact ⟨fun hp => hx (Or.inr (hp ▸ mem_openPoleBall_center T)),
    fun he => hx (Or.inl (he ▸ hq))⟩

omit [I.Boundaryless] in
/-- The named outer contact germ sits on the actual image of the marked coordinate sphere. -/
theorem contactOuterGerm_sphere_eq_image (a : Fin 3 → ℝ) :
    (contactOuterGerm T a).sphere = T.poleChart.chart.symm '' sphere 0 (T.held / 2) := by
  ext x
  constructor
  · rintro ⟨hx, hr⟩
    exact ⟨_, mem_sphere_zero_iff_norm.mpr hr, T.poleChart.chart.left_inv hx.2.1⟩
  · rintro ⟨z, hz, rfl⟩
    have hzchart := poleBall_in_chart T (sphere_subset_closedBall hz)
    have hp : T.poleChart.chart.symm z ≠ p := by
      intro he
      have hz0 : z = 0 := (T.poleChart.chart.right_inv hzchart).symm.trans
        ((congrArg T.poleChart.chart he).trans T.poleChart.pole_eq_zero)
      have hr := mem_sphere_zero_iff_norm.mp hz
      rw [hz0, norm_zero] at hr
      linarith [T.held_pos]
    refine ⟨mem_end_of_mem_closedPoleBall T ⟨z, sphere_subset_closedBall hz, rfl⟩ hp, ?_⟩
    change ‖T.poleChart.chart (T.poleChart.chart.symm z)‖ = T.held / 2
    have hright : T.poleChart.chart (T.poleChart.chart.symm z) = z :=
      T.poleChart.chart.right_inv hzchart
    rw [hright]
    exact mem_sphere_zero_iff_norm.mp hz

omit [I.Boundaryless] in
/-- The named outer sphere lies in the held tail of the original marking. -/
theorem contactOuterGerm_sphere_subset_heldTail (a : Fin 3 → ℝ) :
    (contactOuterGerm T a).sphere ⊆ T.heldTail := by
  rintro x ⟨hx, hr⟩
  exact ⟨⟨hx.1, hx.2.1⟩, mem_closedBall_zero_iff.mpr (by linarith [T.held_pos])⟩

omit [I.Boundaryless] in
private theorem openPoleBall_frontier (a : Fin 3 → ℝ) :
    frontier (openPoleBall T) = (contactOuterGerm T a).sphere := by
  let e := T.poleChart.chart.toOpenPartialHomeomorph.symm
  have hs : closedBall 0 (T.held / 2) ⊆ e.source := poleBall_in_chart T
  have hfront : frontier (e '' ball 0 (T.held / 2)) ⊆ e.target :=
    frontier_subset_closure.trans
      ((openPoleBall_closure T).le.trans (chartImage_subset_target e hs))
  have h := (chart_isImage e (ball_subset_closedBall.trans hs)).frontier.image_eq
  rw [frontier_ball 0 (by linarith [T.held_pos] : T.held / 2 ≠ 0),
    inter_eq_right.mpr (sphere_subset_closedBall.trans hs),
    inter_eq_right.mpr hfront] at h
  exact h.symm.trans (contactOuterGerm_sphere_eq_image T a).symm

omit [I.Boundaryless] in
/-- The frontier of the intervening region consists of the given ordinary rim
and the actual outer contact sphere. -/
theorem contactCobordismRegion_frontier {D : Set M} (hD : IsClosed D)
    (hDX : D ⊆ (poleOpen p : Set M)) (hclear : T.neighborhood ≤ exterior p D hD)
    (B : ContactBallChart T q D) (a : Fin 3 → ℝ) :
    frontier (contactCobordismRegion T D) = frontier D ∪ (contactOuterGerm T a).sphere := by
  change frontier (interior D ∪ openPoleBall T)ᶜ = _
  rw [frontier_compl, (isOpen_interior.union (openPoleBall_isOpen T)).frontier_eq,
    closure_union, B.closure_interior_eq, openPoleBall_closure T, hD.frontier_eq,
    ← openPoleBall_frontier T a, (openPoleBall_isOpen T).frontier_eq, openPoleBall_closure T]
  have hsub : openPoleBall T ⊆ closedPoleBall T := image_mono ball_subset_closedBall
  ext x
  simp only [mem_sdiff, mem_union]
  have hdis := (Set.disjoint_left.mp (disjoint_closedPoleBall T hD hDX hclear)) (a := x)
  have hdi : x ∈ interior D → x ∈ D := fun hx => interior_subset hx
  have hbi : x ∈ openPoleBall T → x ∈ closedPoleBall T := fun hx => hsub hx
  tauto

omit [I.Boundaryless] in
/-- The given ordinary rim and the marked outer sphere are disjoint. -/
theorem contactCobordismRegion_frontier_disjoint {D : Set M} (hD : IsClosed D)
    (hclear : T.neighborhood ≤ exterior p D hD) (a : Fin 3 → ℝ) :
    Disjoint (frontier D) (contactOuterGerm T a).sphere := by
  refine Set.disjoint_left.mpr ?_
  intro x hxD hxouter
  exact (hclear ((contactOuterGerm T a).sphere_in hxouter)).2 (hD.frontier_subset hxD)

omit [I.Boundaryless] in
/-- On the original marked end, the region is the side with larger
compactifying radius. -/
theorem mem_contactCobordismRegion_iff_norm_of_mem_end {D : Set M} (hD : IsClosed D)
    (hclear : T.neighborhood ≤ exterior p D hD) {x : M} (hx : x ∈ T.neighborhood) :
    x ∈ contactCobordismRegion T D ↔ T.held / 2 ≤ ‖T.poleChart.chart x‖ := by
  have hball : x ∈ openPoleBall T ↔ ‖T.poleChart.chart x‖ < T.held / 2 := by
    let e := T.poleChart.chart.toOpenPartialHomeomorph
    have htarget : ball 0 (T.held / 2) ⊆ e.target :=
      ball_subset_closedBall.trans (poleBall_in_chart T)
    change (x ∈ e.symm '' ball 0 (T.held / 2)) ↔ _
    rw [e.symm_image_eq_source_inter_preimage htarget]
    change (x ∈ T.poleChart.chart.source ∧ T.poleChart.chart x ∈ ball 0 (T.held / 2)) ↔ _
    rw [mem_ball_zero_iff, and_iff_right hx.2.1]
  change x ∉ interior D ∪ openPoleBall T ↔ _
  rw [mem_union, not_or, hball, not_lt]
  exact and_iff_right (fun hxD => (hclear hx).2 (interior_subset hxD))

namespace OutwardContactCut

variable {T} {D : Set M} {A : DifferentialForm I (twicePunctured p q) 1}

/-- On a collar of the entire original inner rim, the region is the
nonnegative side of the supplied level function. -/
theorem contactCobordismRegion_inner_collar (C : OutwardContactCut T D A)
    (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hclear : T.neighborhood ≤ exterior p D hD) :
    ∃ (U : Opens M) (hU : U ≤ C.collar), frontier D ⊆ (U : Set M) ∧
      ∀ x : U, x.val ∈ contactCobordismRegion T D ↔ 0 ≤ C.level (Opens.inclusion hU x) := by
  let U : Opens M := C.collar ⊓ ⟨(closedPoleBall T)ᶜ, (closedPoleBall_isClosed T).isOpen_compl⟩
  refine ⟨U, inf_le_left, ?_, ?_⟩
  · intro x hx
    exact ⟨C.rim_in hx, Set.disjoint_left.mp (disjoint_closedPoleBall T hD hDX hclear)
      (hD.frontier_subset hx)⟩
  · intro x
    let y : C.collar := Opens.inclusion (show U ≤ C.collar from inf_le_left) x
    have hclosed : x.val ∉ closedPoleBall T := x.property.2
    change x.val ∉ interior D ∪ openPoleBall T ↔ 0 ≤ C.level y
    rw [mem_union, not_or, and_iff_left (fun hb => hclosed (image_mono ball_subset_closedBall hb)),
      ← self_sdiff_frontier, mem_sdiff, C.inside y, C.rim y]
    exact ⟨fun hn => le_of_not_gt (fun h => hn ⟨h.le, h.ne⟩),
      fun h hn => hn.2 (le_antisymm hn.1 h)⟩

end OutwardContactCut

end SmoothPoincare.QAF
