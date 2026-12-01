import SmoothPoincare.QAF.PunctureCubicalDomination

/-! # Strict retractions of the original compact side

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
checkout e4ed8396 and the same-session cubical domination. Independent
serving metadata is unavailable. The endpoint uses the original marked
chart and fixes the entire compact side, including its linking sphere.
-/

open DifferentialGeometry.Topology Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF.MarkedEnd

universe u

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- The annular deformation at time one is a strict retraction of the
actual puncture onto the actual marked compact side. -/
theorem exists_poleOpen_radialRetraction {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) :
    ∃ R : C(poleOpen p, T.compactSide r),
      ∀ x : poleOpen p, (x : M) ∈ T.compactSide r → (R x : M) = x := by
  let φ := T.poleChart.chart.toOpenPartialHomeomorph
  have hpos := T.held_pos.trans hheld
  have hball : closedBall 0 r ⊆ φ.target :=
    (closedBall_subset_closedBall hr).trans T.ball_in_chart
  let d (v : Disk 4) := φ.symm (0 + r • (v : PoleModel))
  let : ChartedSpace PoleModel H := I.toHomeomorph.symm.chartedSpace
  let charts := ChartedSpace.comp PoleModel H M
  let : ChartedSpace PoleModel M := { charts with
    atlas := insert φ charts.atlas
    chart_mem_atlas := fun x => Or.inr (charts.chart_mem_atlas x) }
  have hd : isChartDisk d := ⟨φ, 0, r, Or.inl rfl, hpos, hball, fun _ => rfl⟩
  have hside : T.compactSide r = (d '' diskInterior 4)ᶜ := by
    apply congrArg compl
    ext x
    rw [mem_image_diskInterior_iff hpos hball (fun v => (rfl : d v = _))]
    simp [φ]
  have hcenter : d (diskCenter 4) = p := by
    change T.poleChart.chart.symm (0 + r • (0 : PoleModel)) = p
    rw [smul_zero, add_zero, ← T.poleChart.pole_eq_zero]
    exact T.poleChart.chart.left_inv T.poleChart.pole_mem
  have hne (v : Disk 4) (hv : d v ≠ p) : (v : PoleModel) ≠ 0 :=
    fun h => hv ((congrArg d (Subtype.ext h)).trans hcenter)
  let endpoint (x : M) : M := hd.annulusHomotopy (1, x)
  have hfix (x : M) (hx : x ∈ T.compactSide r) : endpoint x = x := by
    have hx' : x ∈ (d '' diskInterior 4)ᶜ := by rwa [← hside]
    exact hd.annulusHomotopy_of_notMem_image_diskInterior 1 hx'
  have hcont : ContinuousOn endpoint ({p}ᶜ : Set M) := by
    refine continuousOn_of_isClosed_cover (s := range d) (t := T.compactSide r)
      (hd.isClosedEmbedding.isClosed_range) (hside ▸ hd.isOpen_image_diskInterior.isClosed_compl)
      ?_ ?_ ?_
    · intro x _
      by_cases hx : x ∈ d '' diskInterior 4
      · exact Or.inl (image_subset_range _ _ hx)
      · exact Or.inr (hside ▸ hx)
    · refine (hd.continuousOn_annulusHomotopy (S := {v | d v ≠ p}) hne).comp
        (continuous_const.prodMk continuous_id).continuousOn ?_
      rintro x ⟨hx, ⟨v, rfl⟩⟩
      exact ⟨mem_univ _, v, hx, rfl⟩
    · exact continuous_id.continuousOn.congr (fun x hx => hfix x hx.2)
  have hrange (x : poleOpen p) : endpoint x ∈ T.compactSide r := by
    have hx : (x : M) ≠ p := x.property
    rw [hside]
    change hd.annulusHomotopy (1, (x : M)) ∉ d '' diskInterior 4
    by_cases h : (x : M) ∈ range d
    · obtain ⟨v, hv⟩ := h
      have hvne := hne v (hv ▸ hx)
      rw [← hv, hd.annulusHomotopy_apply, hd.injective.mem_set_image, mem_diskInterior]
      rw [norm_annulusDeform_one hvne]
      exact lt_irrefl _
    · rw [hd.annulusHomotopy_of_notMem 1 h]
      exact fun h' => h (image_subset_range _ _ h')
  let R : C(poleOpen p, T.compactSide r) :=
    ⟨fun x => ⟨endpoint x, hrange x⟩,
      (hcont.comp_continuous continuous_subtype_val (fun x : poleOpen p => x.property)).subtype_mk _⟩
  exact ⟨R, fun x hx => hfix x hx⟩

variable [CompactSpace M]

/-- The exact inclusion factorization and the radial endpoint exhibit the same marked
compact side as a strict retract of a finite cubical carrier. Its associated endomorphism
is strictly idempotent. -/
theorem compactSide_cubical_strict_retract
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) :
    ∃ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ))
      (inc : T.compactSide r ≃ₕ poleOpen p)
      (into : C(T.compactSide r, cubicalCarrier mesh cubes))
      (back : C(cubicalCarrier mesh cubes, poleOpen p))
      (R : C(poleOpen p, T.compactSide r)),
      let retract := R.comp back
      let f := into.comp retract
      0 < mesh ∧ IsCompact (cubicalCarrier mesh cubes) ∧
      (∀ x : T.compactSide r, (inc x : M) = x) ∧
      back.comp into = inc.toFun ∧
      R.comp inc.toFun = ContinuousMap.id (T.compactSide r) ∧
      retract.comp into = ContinuousMap.id (T.compactSide r) ∧
      f.comp f = f := by
  obtain ⟨n, mesh, cubes, inc, into, back, hm, hK, hinc, hback, _⟩ :=
    T.poleOpen_cubical_domination sphereType hheld hr
  obtain ⟨R, hfix⟩ := T.exists_poleOpen_radialRetraction hheld hr
  have hR : R.comp inc.toFun = ContinuousMap.id (T.compactSide r) := by
    apply ContinuousMap.ext
    intro x
    apply Subtype.ext
    exact (hfix (inc x) ((hinc x).symm ▸ x.property)).trans (hinc x)
  have hret : (R.comp back).comp into = ContinuousMap.id (T.compactSide r) := by
    change R.comp (back.comp into) = _
    rw [hback, hR]
  refine ⟨n, mesh, cubes, inc, into, back, R, hm, hK, hinc, hback, hR, hret, ?_⟩
  apply ContinuousMap.ext
  intro x
  exact congrArg into (DFunLike.congr_fun hret ((R.comp back) x))

end SmoothPoincare.QAF.MarkedEnd
