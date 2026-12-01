import SmoothPoincare.QAF.DyadicGauge
import SmoothPoincare.QAF.FillingApplication

/-! # A Cartesian dyadic cap in the original ordinary chart

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E02. The given cap is measured in the positive chart at the specified
ordinary point. The exterior data belong to the same twice-punctured open.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

/-- The full open Cartesian ball through the center of the dyadic cap. -/
def dyadicCapBall (s : ℝ) : Opens PoleModel :=
  ⟨ball 0 (2 * s), isOpen_ball⟩

theorem dyadicOpen_le_dyadicCapBall (s : ℝ) : dyadicOpen s ≤ dyadicCapBall s :=
  fun _ h => mem_ball_zero_iff.mpr h.2

/-- A point of the open outer matching band, identified in the dyadic shell. -/
def dyadicCapShellPoint {s : ℝ} (hs : 0 < s) (z : dyadicCapBall s)
    (hr : 15 * s / 8 < ‖z.val‖) : dyadicOpen s :=
  ⟨z.val, by
    refine ⟨?_, mem_ball_zero_iff.mp z.property⟩
    linarith⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

/-- A supplied positive Cartesian cap with literal agreement in the outer band. -/
structure DyadicCartesianCap (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) where
  form : DifferentialForm 𝓘₄ (dyadicCapBall s) 1
  positive : ∀ z : dyadicCapBall s, 0 < orientedSquare (form.exteriorDerivative z)
  agrees : ∀ (z : dyadicCapBall s) (hr : 15 * s / 8 < ‖z.val‖),
    form z = C.dyadicExteriorPrimitive hs hball E (dyadicCapShellPoint hs z hr)


namespace DyadicCartesianCap

set_option backward.isDefEq.respectTransparency false

variable {C : OrdinaryCut T q} {s : ℝ} {hs : 0 < s}
  {hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart}
  {E : MarkedPrimitive T (twicePunctured p q)}

private def chartCapSource (C : OrdinaryCut T q) (s : ℝ) : Opens (poleOpen p) :=
  ⟨C.chart.chart.source ∩ C.chart.chart ⁻¹' (dyadicCapBall s : Set PoleModel),
    C.chart.chart.contMDiffOn.continuousOn.isOpen_inter_preimage C.chart.chart.open_source
      (dyadicCapBall s).isOpen⟩

private def markedCapOpen (C : OrdinaryCut T q) (s : ℝ) : Opens M :=
  ⟨Subtype.val '' (chartCapSource C s : Set (poleOpen p)),
    (poleOpen p).isOpen.isOpenMap_subtype_val _ (chartCapSource C s).isOpen⟩

omit [I.Boundaryless] in
private theorem markedCap_le (C : OrdinaryCut T q) (s : ℝ) : markedCapOpen C s ≤ poleOpen p := by
  rintro x ⟨y, _, rfl⟩
  exact y.property

omit [I.Boundaryless] in
private theorem markedCap_mem_iff (C : OrdinaryCut T q) (s : ℝ) (x : poleOpen p) :
    x.val ∈ markedCapOpen C s ↔ x ∈ chartCapSource C s := by
  constructor
  · rintro ⟨y, h, heq⟩
    exact (Subtype.ext heq : y = x) ▸ h
  · exact fun h => ⟨x, h, rfl⟩

omit [I.Boundaryless] in
private theorem center_mem_markedCap (C : OrdinaryCut T q) (hs : 0 < s) :
    q ∈ markedCapOpen C s := by
  refine ⟨⟨q, C.distinct⟩, ⟨C.chart.pole_mem, ?_⟩, rfl⟩
  change C.chart.chart ⟨q, C.distinct⟩ ∈ ball (0 : PoleModel) (2 * s)
  rw [C.chart.pole_eq_zero]
  exact mem_ball_self (by positivity)

private def closedInnerImage (C : OrdinaryCut T q) (s : ℝ) : Set M :=
  (fun z : PoleModel => (C.chart.chart.symm z).val) '' closedBall 0 (31 * s / 16)

private theorem closedInner_subset_ball (hs : 0 < s) :
    closedBall (0 : PoleModel) (31 * s / 16) ⊆ ball 0 (2 * s) :=
  closedBall_subset_ball (by linarith)

omit [I.Boundaryless] in
private theorem closedInnerImage_isClosed (C : OrdinaryCut T q) (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart) :
    IsClosed (closedInnerImage C s) := by
  apply IsCompact.isClosed
  apply (isCompact_closedBall (0 : PoleModel) (31 * s / 16)).image_of_continuousOn
  exact continuous_subtype_val.comp_continuousOn
    (C.chart.chart.symm.contMDiffOn.continuousOn.mono
      (fun _ hz => (hball (ball_subset_closedBall (closedInner_subset_ball hs hz))).1))

omit [I.Boundaryless] in
private theorem center_mem_closedInner (C : OrdinaryCut T q) (hs : 0 < s) :
    q ∈ closedInnerImage C s := by
  refine ⟨0, mem_closedBall_self (by positivity), ?_⟩
  exact congrArg Subtype.val C.inv_zero

omit [I.Boundaryless] in
private theorem closedInnerImage_subset_cap (C : OrdinaryCut T q) (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart) :
    closedInnerImage C s ⊆ (markedCapOpen C s : Set M) := by
  rintro _ ⟨z, hz, rfl⟩
  have hb := closedInner_subset_ball hs hz
  have htarget := (hball (ball_subset_closedBall hb)).1
  refine ⟨C.chart.chart.symm z, ⟨C.chart.chart.map_target htarget, ?_⟩, rfl⟩
  change C.chart.chart (C.chart.chart.symm z) ∈ ball (0 : PoleModel) (2 * s)
  exact (congrArg (fun u : PoleModel => u ∈ ball (0 : PoleModel) (2 * s))
    (C.chart.chart.right_inv htarget)).mpr hb

private def retainedOpen (C : OrdinaryCut T q) (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart) : Opens M :=
  twicePunctured p q ⊓
    ⟨(closedInnerImage C s)ᶜ, (closedInnerImage_isClosed C hs hball).isOpen_compl⟩

omit [I.Boundaryless] in
private theorem open_cover (C : OrdinaryCut T q) (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart) (x : poleOpen p) :
    x.val ∈ markedCapOpen C s ∨ x.val ∈ retainedOpen C hs hball := by
  by_cases hx : x.val ∈ closedInnerImage C s
  · exact Or.inl (closedInnerImage_subset_cap C hs hball hx)
  · refine Or.inr ⟨⟨x.property, ?_⟩, hx⟩
    intro hq
    exact hx (hq ▸ center_mem_closedInner C hs)

omit [I.Boundaryless] in
private theorem end_le_retained (C : OrdinaryCut T q) (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart) :
    T.neighborhood ≤ retainedOpen C hs hball := by
  intro x hx
  refine ⟨C.end_le hx, ?_⟩
  rintro ⟨z, hz, rfl⟩
  have hfree := (hball (ball_subset_closedBall (closedInner_subset_ball hs hz))).2
  exact hfree (subset_closure hx)

omit [I.Boundaryless] in
private theorem retains_outside (C : OrdinaryCut T q) (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)
    (x : twicePunctured p q) (hx : OutsideCut C (2 * s) x) :
    x.val ∈ retainedOpen C hs hball := by
  refine ⟨x.property, ?_⟩
  intro hinner
  exact hx ((markedCap_mem_iff C s ⟨x.val, x.property.1⟩).mp
    (closedInnerImage_subset_cap C hs hball hinner))

private def capLift (C : OrdinaryCut T q) (s : ℝ) (x : markedCapOpen C s) : poleOpen p :=
  ⟨x.val, markedCap_le C s x.property⟩

omit [I.Boundaryless] in
private theorem capLift_mem (C : OrdinaryCut T q) (s : ℝ) (x : markedCapOpen C s) :
    capLift C s x ∈ chartCapSource C s :=
  (markedCap_mem_iff C s (capLift C s x)).mp x.property

private def capChart (C : OrdinaryCut T q) (s : ℝ) (x : markedCapOpen C s) : dyadicCapBall s :=
  ⟨C.chart.chart (capLift C s x), (capLift_mem C s x).2⟩

omit [I.Boundaryless] in
private theorem capLift_smooth (C : OrdinaryCut T q) (s : ℝ) :
    ContMDiff I I ∞ (capLift C s) :=
  (ContMDiff.subtypeVal_comp_iff _ _).mp contMDiff_subtype_val

omit [I.Boundaryless] in
private theorem capChart_smooth (C : OrdinaryCut T q) (s : ℝ) :
    ContMDiff I 𝓘₄ ∞ (capChart C s) := by
  apply (ContMDiff.subtypeVal_comp_iff _ _).mp
  intro x
  have h := C.chart.chart.contMDiffOn.contMDiffAt
    (C.chart.chart.open_source.mem_nhds (capLift_mem C s x).1)
  exact h.comp x ((capLift_smooth C s) x)

omit [I.Boundaryless] in
private theorem mfderiv_capChart (C : OrdinaryCut T q) (s : ℝ) (x : markedCapOpen C s) :
    mfderiv I 𝓘₄ (capChart C s) x = mfderiv I 𝓘₄ C.chart.chart (capLift C s x) := by
  have h := C.chart.chart.contMDiffOn.contMDiffAt
    (C.chart.chart.open_source.mem_nhds (capLift_mem C s x).1)
  have hLift : mfderiv I I (capLift C s) x = ContinuousLinearMap.id ℝ PoleModel := by
    rw [← DifferentialGeometry.mfderiv_subtypeVal_comp (capLift C s) x]
    exact mfderiv_subtype_val (I := I) _ _
  rw [← DifferentialGeometry.mfderiv_subtypeVal_comp (capChart C s) x]
  change mfderiv I 𝓘₄ (C.chart.chart ∘ capLift C s) x = _
  rw [mfderiv_comp x (h.mdifferentiableAt (by simp))
    ((capLift_smooth C s).mdifferentiableAt (by simp)), hLift]
  rfl

omit [I.Boundaryless] in
private theorem inverse_comp_mfderiv_capChart (C : OrdinaryCut T q)
    (s : ℝ) (x : markedCapOpen C s) :
    (mfderiv 𝓘₄ I C.chart.chart.symm (capChart C s x).val).comp
      (mfderiv I 𝓘₄ (capChart C s) x) = ContinuousLinearMap.id ℝ PoleModel := by
  rw [mfderiv_capChart]
  let y := capLift C s x
  have hy := (capLift_mem C s x).1
  have hchart := C.chart.chart.contMDiffOn.contMDiffAt (C.chart.chart.open_source.mem_nhds hy)
  have hinv := C.chart.chart.symm.contMDiffOn.contMDiffAt
    (C.chart.chart.open_target.mem_nhds (C.chart.chart.map_source hy))
  have he : C.chart.chart.symm ∘ C.chart.chart =ᶠ[𝓝 y] id :=
    eventually_of_mem (C.chart.chart.open_source.mem_nhds hy) fun z hz => C.chart.chart.left_inv hz
  have hd := mfderiv_comp (I := I) (I' := 𝓘₄) (I'' := I) y
    (hinv.mdifferentiableAt (by simp)) (hchart.mdifferentiableAt (by simp))
  exact hd.symm.trans (he.mfderiv_eq.trans (mfderiv_id (I := I) (x := y)))


omit [I.Boundaryless] in
private theorem capChart_left_inv (C : OrdinaryCut T q)
    (s : ℝ) (x : markedCapOpen C s) :
    C.chart.chart.symm (capChart C s x).val = capLift C s x :=
  C.chart.chart.left_inv (capLift_mem C s x).1

omit [I.Boundaryless] in
private theorem mfderiv_dyadicExteriorMap (C : OrdinaryCut T q) (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart) (z : dyadicOpen s) :
    mfderiv 𝓘₄ I (C.dyadicExteriorMap hs hball) z = mfderiv 𝓘₄ I C.chart.chart.symm z.val := by
  let g : PoleModel → M := (Subtype.val : poleOpen p → M) ∘ C.chart.chart.symm
  have htarget : z.val ∈ C.chart.chart.target :=
    (hball (mem_closedBall_zero_iff.mpr z.property.2.le)).1
  have hg : ContMDiffAt 𝓘₄ I ∞ g z.val :=
    (contMDiff_subtype_val (I := I) (U := poleOpen p)).contMDiffAt.comp z.val
      (C.chart.chart.symm.contMDiffOn.contMDiffAt (C.chart.chart.open_target.mem_nhds htarget))
  have hdg : mfderiv 𝓘₄ I g z.val = mfderiv 𝓘₄ I C.chart.chart.symm z.val :=
    DifferentialGeometry.mfderiv_subtypeVal_comp C.chart.chart.symm z.val
  rw [← DifferentialGeometry.mfderiv_subtypeVal_comp (C.dyadicExteriorMap hs hball) z]
  change mfderiv 𝓘₄ I (g ∘ (Subtype.val : dyadicOpen s → PoleModel)) z = _
  rw [mfderiv_comp z (hg.mdifferentiableAt (by simp))
     (hasMFDerivAt_subtype_val (I := 𝓘₄) (dyadicOpen s) z).mdifferentiableAt,
    mfderiv_subtype_val, hdg]
  rfl

private def markedPrimitive (D : DyadicCartesianCap C hs hball E) :
    DifferentialForm I (markedCapOpen C s) 1 :=
  D.form.pullback (capChart C s) (capChart_smooth C s)

private theorem topForm_positive_in_same_frame
    (ν W : PoleModel [⋀^Fin 4]→L[ℝ] ℝ)
    (hν : 0 < ν (EuclideanSpace.basisFun (Fin 4) ℝ))
    (hW : 0 < W (EuclideanSpace.basisFun (Fin 4) ℝ))
    (v : Fin 4 → PoleModel) (hv : 0 < ν v) : 0 < W v := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  have heval (τ : PoleModel [⋀^Fin 4]→L[ℝ] ℝ) : τ v = τ b * b.det v := by
    have hh := DFunLike.congr_fun (τ.toAlternatingMap.eq_smul_basis_det b) v
    exact hh
  change 0 < ν b at hν
  change 0 < W b at hW
  rw [heval ν] at hv
  rw [heval W]
  exact mul_pos hW ((mul_pos_iff_of_pos_left hν).mp hv)

private theorem markedPrimitive_positive (D : DyadicCartesianCap C hs hball E)
    (x : markedCapOpen C s) (v : Fin 4 → TangentSpace I x.val)
    (hv : 0 < T.volume x.val v) :
    0 < (D.markedPrimitive.exteriorDerivative.wedge D.markedPrimitive.exteriorDerivative) x v := by
  let z := capChart C s x
  let S : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘₄ I C.chart.chart.symm z.val
  let L : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘₄ (capChart C s) x
  let F : PoleTwoForm := D.form.exteriorDerivative z
  let ν : PoleModel [⋀^Fin 4]→L[ℝ] ℝ := (T.volume x.val).compContinuousLinearMap S
  let W := wedgeProduct F F (ContinuousLinearMap.mul ℝ ℝ)
  have hSL (w : PoleModel) : S (L w) = w :=
    DFunLike.congr_fun (inverse_comp_mfderiv_capChart C s x) w
  have hν : 0 < ν (EuclideanSpace.basisFun (Fin 4) ℝ) := by
    have hz : z.val ∈ C.chart.chart.target := C.chart.chart.map_source (capLift_mem C s x).1
    have h := C.positive z.val hz
    rw [restrictSmoothForm_apply] at h
    change 0 < T.volume (C.chart.chart.symm z.val).val
      (fun i => S (EuclideanSpace.basisFun (Fin 4) ℝ i)) at h
    rw [capChart_left_inv C s x] at h
    exact h
  have hνv : 0 < ν (fun i => L (v i)) := by
    change 0 < T.volume x.val (fun i => S (L (v i)))
    simpa only [hSL] using hv
  have hW : 0 < W (fun i => L (v i)) :=
    topForm_positive_in_same_frame ν W hν (D.positive z) _ hνv
  have hcurv : D.markedPrimitive.exteriorDerivative x = F.compContinuousLinearMap L := by
    rw [markedPrimitive, ← DifferentialForm.exteriorDerivative_pullback]
    rfl
  change 0 < wedgeProduct (D.markedPrimitive.exteriorDerivative x)
    (D.markedPrimitive.exteriorDerivative x) (ContinuousLinearMap.mul ℝ ℝ) v
  rw [hcurv, ← DifferentialForm.wedge_product_compContinuousLinearMap]
  exact hW

private theorem markedPrimitive_agrees (D : DyadicCartesianCap C hs hball E)
    (x : M) (hx : x ∈ markedCapOpen C s) (hk : x ∈ retainedOpen C hs hball) :
    D.markedPrimitive ⟨x, hx⟩ = E.form ⟨x, hk.1⟩ := by
  let y : markedCapOpen C s := ⟨x, hx⟩
  let z := capChart C s y
  have h31 : 31 * s / 16 < ‖z.val‖ := by
    apply lt_of_not_ge
    intro hr
    apply hk.2
    exact ⟨z.val, mem_closedBall_zero_iff.mpr hr,
      congrArg (fun w : poleOpen p => w.val) (capChart_left_inv C s y)⟩
  have hr : 15 * s / 8 < ‖z.val‖ := by linarith
  let w := dyadicCapShellPoint hs z hr
  have hmap : C.dyadicExteriorMap hs hball w = ⟨x, hk.1⟩ :=
    Subtype.ext (congrArg (fun w : poleOpen p => w.val) (capChart_left_inv C s y))
  let L : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘₄ (capChart C s) y
  let S : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘₄ I C.chart.chart.symm z.val
  have hSL (u : PoleModel) : S (L u) = u :=
    DFunLike.congr_fun (inverse_comp_mfderiv_capChart C s y) u
  change (D.form z).compContinuousLinearMap L = E.form ⟨x, hk.1⟩
  rw [D.agrees z hr, OrdinaryCut.dyadicExteriorPrimitive, DifferentialForm.pullback_apply,
    mfderiv_dyadicExteriorMap, hmap]
  apply ContinuousAlternatingMap.ext
  intro u
  change E.form ⟨x, hk.1⟩ (fun i => S (L (u i))) = E.form ⟨x, hk.1⟩ u
  simp only [hSL]

/-- Transport the supplied cap to the original marked manifold. The overlap
lies in the outer matching band, and the retained open contains the rim. -/
def toLocalBallReplacement (D : DyadicCartesianCap C hs hball E) :
    LocalBallReplacement C (2 * s) E where
  cap := markedCapOpen C s
  retained := retainedOpen C hs hball
  cap_in := markedCap_le C s
  retained_in := inf_le_left
  center := center_mem_markedCap C hs
  cover := open_cover C hs hball
  holds_end := end_le_retained C hs hball
  primitive := D.markedPrimitive
  positive := D.markedPrimitive_positive
  agrees := D.markedPrimitive_agrees
  retains_outside := retains_outside C hs hball

end DyadicCartesianCap
end SmoothPoincare.QAF
