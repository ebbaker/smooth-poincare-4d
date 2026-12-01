import SmoothPoincare.QAF.DyadicGauge
import SmoothPoincare.QAF.FillingApplication

/-! # Cartesian caps in the original ordinary chart

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E02 and E03e. The given cap is measured in the positive chart at the specified
ordinary point. The exterior data belong to the same twice-punctured open.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

/-- The open Cartesian ball of physical radius `s` through the cap center. -/
def cartesianCapBall (s : ℝ) : Opens PoleModel :=
  ⟨ball 0 s, isOpen_ball⟩

/-- The full open Cartesian ball through the center of the dyadic cap. -/
def dyadicCapBall (s : ℝ) : Opens PoleModel := cartesianCapBall (2 * s)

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


namespace OrdinaryCut

set_option backward.isDefEq.respectTransparency false

private def chartCapSource (C : OrdinaryCut T q) (s : ℝ) : Opens (poleOpen p) :=
  ⟨C.chart.chart.source ∩ C.chart.chart ⁻¹' (cartesianCapBall s : Set PoleModel),
    C.chart.chart.contMDiffOn.continuousOn.isOpen_inter_preimage C.chart.chart.open_source
      (cartesianCapBall s).isOpen⟩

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
  change C.chart.chart ⟨q, C.distinct⟩ ∈ ball (0 : PoleModel) s
  rw [C.chart.pole_eq_zero]
  exact mem_ball_self hs

private def closedInnerImage (C : OrdinaryCut T q) (r : ℝ) : Set M :=
  (fun z : PoleModel => (C.chart.chart.symm z).val) '' closedBall 0 r

omit [I.Boundaryless] in
private theorem closedInnerImage_isClosed (C : OrdinaryCut T q) {r s : ℝ} (hrs : r < s)
    (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart) :
    IsClosed (closedInnerImage C r) := by
  apply IsCompact.isClosed
  apply (isCompact_closedBall (0 : PoleModel) r).image_of_continuousOn
  exact continuous_subtype_val.comp_continuousOn
    (C.chart.chart.symm.contMDiffOn.continuousOn.mono
      (fun _ hz => (hball (ball_subset_closedBall (closedBall_subset_ball hrs hz))).1))

omit [I.Boundaryless] in
private theorem center_mem_closedInner (C : OrdinaryCut T q) {r : ℝ} (hr : 0 ≤ r) :
    q ∈ closedInnerImage C r := by
  exact ⟨0, mem_closedBall_self hr, congrArg Subtype.val C.inv_zero⟩

omit [I.Boundaryless] in
private theorem closedInnerImage_subset_cap (C : OrdinaryCut T q) {r s : ℝ} (hrs : r < s)
    (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart) :
    closedInnerImage C r ⊆ (markedCapOpen C s : Set M) := by
  rintro _ ⟨z, hz, rfl⟩
  have hb := closedBall_subset_ball hrs hz
  have htarget := (hball (ball_subset_closedBall hb)).1
  refine ⟨C.chart.chart.symm z, ⟨C.chart.chart.map_target htarget, ?_⟩, rfl⟩
  change C.chart.chart (C.chart.chart.symm z) ∈ ball (0 : PoleModel) s
  exact (congrArg (fun u : PoleModel => u ∈ ball (0 : PoleModel) s)
    (C.chart.chart.right_inv htarget)).mpr hb

private def retainedOpen (C : OrdinaryCut T q) {r s : ℝ} (hrs : r < s)
    (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart) : Opens M :=
  twicePunctured p q ⊓
    ⟨(closedInnerImage C r)ᶜ, (closedInnerImage_isClosed C hrs hball).isOpen_compl⟩

omit [I.Boundaryless] in
private theorem open_cover (C : OrdinaryCut T q) {r s : ℝ} (hr : 0 ≤ r) (hrs : r < s)
    (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart) (x : poleOpen p) :
    x.val ∈ markedCapOpen C s ∨ x.val ∈ retainedOpen C hrs hball := by
  by_cases hx : x.val ∈ closedInnerImage C r
  · exact Or.inl (closedInnerImage_subset_cap C hrs hball hx)
  · refine Or.inr ⟨⟨x.property, ?_⟩, hx⟩
    intro hq
    exact hx (hq ▸ center_mem_closedInner C hr)

omit [I.Boundaryless] in
private theorem end_le_retained (C : OrdinaryCut T q) {r s : ℝ} (hrs : r < s)
    (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart) :
    T.neighborhood ≤ retainedOpen C hrs hball := by
  intro x hx
  refine ⟨C.end_le hx, ?_⟩
  rintro ⟨z, hz, rfl⟩
  have hfree := (hball (ball_subset_closedBall (closedBall_subset_ball hrs hz))).2
  exact hfree (subset_closure hx)

omit [I.Boundaryless] in
private theorem retains_outside (C : OrdinaryCut T q) {r s : ℝ} (hrs : r < s)
    (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart)
    (x : twicePunctured p q) (hx : OutsideCut C s x) :
    x.val ∈ retainedOpen C hrs hball := by
  refine ⟨x.property, ?_⟩
  intro hinner
  exact hx ((markedCap_mem_iff C s ⟨x.val, x.property.1⟩).mp
    (closedInnerImage_subset_cap C hrs hball hinner))

private def capLift (C : OrdinaryCut T q) (s : ℝ) (x : markedCapOpen C s) : poleOpen p :=
  ⟨x.val, markedCap_le C s x.property⟩

omit [I.Boundaryless] in
private theorem capLift_mem (C : OrdinaryCut T q) (s : ℝ) (x : markedCapOpen C s) :
    capLift C s x ∈ chartCapSource C s :=
  (markedCap_mem_iff C s (capLift C s x)).mp x.property

private def capChart (C : OrdinaryCut T q) (s : ℝ) (x : markedCapOpen C s) : cartesianCapBall s :=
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

private def markedCapPrimitive (C : OrdinaryCut T q) {s : ℝ}
    (A : DifferentialForm 𝓘₄ (cartesianCapBall s) 1) :
    DifferentialForm I (markedCapOpen C s) 1 :=
  A.pullback (capChart C s) (capChart_smooth C s)

private theorem markedPrimitive_positive (C : OrdinaryCut T q) {s : ℝ}
    (A : DifferentialForm 𝓘₄ (cartesianCapBall s) 1)
    (hA : ∀ z, 0 < orientedSquare (A.exteriorDerivative z))
    (x : markedCapOpen C s) (v : Fin 4 → TangentSpace I x.val)
    (hv : 0 < T.volume x.val v) :
    0 < ((C.markedCapPrimitive A).exteriorDerivative.wedge
      (C.markedCapPrimitive A).exteriorDerivative) x v := by
  let z := capChart C s x
  let S : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘₄ I C.chart.chart.symm z.val
  let L : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘₄ (capChart C s) x
  let F : PoleTwoForm := A.exteriorDerivative z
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
    topForm_positive_in_same_frame ν W hν (hA z) _ hνv
  have hcurv : (C.markedCapPrimitive A).exteriorDerivative x = F.compContinuousLinearMap L := by
    rw [markedCapPrimitive, ← DifferentialForm.exteriorDerivative_pullback]
    rfl
  change 0 < wedgeProduct ((C.markedCapPrimitive A).exteriorDerivative x)
    ((C.markedCapPrimitive A).exteriorDerivative x) (ContinuousLinearMap.mul ℝ ℝ) v
  rw [hcurv, ← DifferentialForm.wedge_product_compContinuousLinearMap]
  exact hW

private theorem cartesianCapOverlap (C : OrdinaryCut T q) {r s : ℝ}
    (hr : 0 ≤ r) (hrs : r < s) (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (A : DifferentialForm 𝓘₄ (cartesianCapBall s) 1)
    (hmatch : ∀ (z : cartesianCapBall s) (hchart : z.val ∈ C.chart.chart.target)
      (hne : z.val ≠ 0), r < ‖z.val‖ →
      A z = (E.form (C.exteriorPoint hchart hne)).compContinuousLinearMap
        (mfderiv 𝓘₄ I C.chart.chart.symm z.val))
    (x : markedCapOpen C s) (hx : x.val ∈ retainedOpen C hrs hball) :
    (A (capChart C s x)).compContinuousLinearMap (mfderiv I 𝓘₄ C.chart.chart (capLift C s x)) =
      E.form ⟨x.val, hx.1⟩ := by
  let z := capChart C s x
  have hnorm : r < ‖z.val‖ := by
    apply lt_of_not_ge
    intro hle
    exact hx.2 ⟨z.val, mem_closedBall_zero_iff.mpr hle,
      congrArg Subtype.val (capChart_left_inv C s x)⟩
  have hchart := (hball (ball_subset_closedBall z.property)).1
  have hne : z.val ≠ 0 := norm_pos_iff.mp (hr.trans_lt hnorm)
  have hpoint : C.exteriorPoint hchart hne = ⟨x.val, hx.1⟩ :=
    Subtype.ext (congrArg (fun w : poleOpen p => w.val) (capChart_left_inv C s x))
  have hcomp := inverse_comp_mfderiv_capChart C s x
  rw [mfderiv_capChart] at hcomp
  rw [hmatch z hchart hne hnorm, hpoint, compContinuousLinearMap_compContinuousLinearMap, hcomp]
  apply ContinuousAlternatingMap.ext
  intro v
  rfl

private def localBallReplacementOfCartesianCap (C : OrdinaryCut T q) {r s : ℝ}
    (hr : 0 ≤ r) (hrs : r < s) (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (A : DifferentialForm 𝓘₄ (cartesianCapBall s) 1)
    (hpos : ∀ z, 0 < orientedSquare (A.exteriorDerivative z))
    (hmatch : ∀ (z : cartesianCapBall s) (hchart : z.val ∈ C.chart.chart.target)
      (hne : z.val ≠ 0), r < ‖z.val‖ →
      A z = (E.form (C.exteriorPoint hchart hne)).compContinuousLinearMap
        (mfderiv 𝓘₄ I C.chart.chart.symm z.val)) : LocalBallReplacement C s E where
  cap := markedCapOpen C s
  retained := retainedOpen C hrs hball
  cap_in := markedCap_le C s
  retained_in := inf_le_left
  center := center_mem_markedCap C (hr.trans_lt hrs)
  cover := open_cover C hr hrs hball
  holds_end := end_le_retained C hrs hball
  primitive := C.markedCapPrimitive A
  positive := markedPrimitive_positive C A hpos
  agrees := fun x hx he => by
    rw [markedCapPrimitive, DifferentialForm.pullback_apply, mfderiv_capChart]
    exact cartesianCapOverlap C hr hrs hball E A hmatch ⟨x, hx⟩ he
  retains_outside := retains_outside C hrs hball

/-- Descend a positive Cartesian cap with literal equality on any open inner
matching band. The retained exterior contains the entire closed outside and
the original held end. The cap and overlap formulas use the specified chart. -/
theorem exists_localBallReplacement_of_cartesianCap (C : OrdinaryCut T q) {s b : ℝ}
    (hs : 0 < s) (hb : 0 < b) (hbs : b < s)
    (hball : closedBall (0 : PoleModel) s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (A : DifferentialForm 𝓘₄ (cartesianCapBall s) 1)
    (hpos : ∀ z, 0 < orientedSquare (A.exteriorDerivative z))
    (hmatch : ∀ (z : cartesianCapBall s) (hz : s - b < ‖z.val‖),
      A z = (E.form (C.exteriorPoint (hball (ball_subset_closedBall z.property)).1
        (norm_pos_iff.mp ((sub_pos.mpr hbs).trans hz)))).compContinuousLinearMap
          (mfderiv 𝓘₄ I C.chart.chart.symm z.val)) :
    ∃ (R : LocalBallReplacement C s E) (φ : R.cap → cartesianCapBall s)
      (hφ : ContMDiff I 𝓘₄ ∞ φ),
      (∀ x, (φ x).val = C.chart.chart (Opens.inclusion R.cap_in x)) ∧
      R.primitive = A.pullback φ hφ ∧
      ∀ (x : R.cap) (hx : x.val ∈ R.retained),
        (A (φ x)).compContinuousLinearMap (mfderiv I 𝓘₄ C.chart.chart (Opens.inclusion R.cap_in x)) =
          E.form ⟨x.val, R.retained_in hx⟩ := by
  let r := s - b / 2
  have hr : 0 ≤ r := by dsimp [r]; linarith only [hs, hbs]
  have hrs : r < s := by dsimp [r]; linarith
  have hcut : s - b < r := by dsimp [r]; linarith
  have hband (z : cartesianCapBall s) (hchart : z.val ∈ C.chart.chart.target)
      (hne : z.val ≠ 0) (hz : r < ‖z.val‖) :
      A z = (E.form (C.exteriorPoint hchart hne)).compContinuousLinearMap
        (mfderiv 𝓘₄ I C.chart.chart.symm z.val) := hmatch z (hcut.trans hz)
  refine ⟨localBallReplacementOfCartesianCap C hr hrs hball E A hpos hband,
    capChart C s, capChart_smooth C s, fun _ => rfl, rfl, ?_⟩
  exact cartesianCapOverlap C hr hrs hball E A hband

end OrdinaryCut

namespace DyadicCartesianCap

variable {C : OrdinaryCut T q} {s : ℝ} {hs : 0 < s}
  {hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart}
  {E : MarkedPrimitive T (twicePunctured p q)}

/-- Transport the supplied dyadic cap to the original marked manifold. The
overlap lies in the outer matching band and the retained open contains the rim. -/
def toLocalBallReplacement (D : DyadicCartesianCap C hs hball E) :
    LocalBallReplacement C (2 * s) E := by
  apply OrdinaryCut.localBallReplacementOfCartesianCap C
    (r := 31 * s / 16) (by positivity) (by linarith) hball E D.form D.positive
  intro z hchart hne hz
  let w := dyadicCapShellPoint hs z (by linarith)
  have hmap : C.dyadicExteriorMap hs hball w = C.exteriorPoint hchart hne := rfl
  change D.form z = (E.form (C.exteriorPoint hchart hne)).compContinuousLinearMap
    (mfderiv 𝓘₄ I C.chart.chart.symm z.val)
  rw [show D.form z = C.dyadicExteriorPrimitive hs hball E w from D.agrees z _,
    OrdinaryCut.dyadicExteriorPrimitive, DifferentialForm.pullback_apply,
    OrdinaryCut.mfderiv_dyadicExteriorMap, hmap]
  rfl

end DyadicCartesianCap
end SmoothPoincare.QAF
