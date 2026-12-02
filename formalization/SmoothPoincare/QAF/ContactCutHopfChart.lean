import SmoothPoincare.QAF.HopfBallFilling

/-! # The contact cut in the chart of the given ball

Prepared for Edward B. Baker III with OpenAI Codex assistance on 2 December 2026.
M2F-02-E13, checkout `44c03691`, QAF §8.3 and `prop:ball-hopf`. Actual serving
model and effort are unavailable.

The input is the positive chart extending the rim parametrization, with the
contact pullback and curvature identity on the original exterior. The exact
Hopf trace gives a filling on that chart and an open region of literal
agreement with the given marked primitive.
-/

noncomputable section

open DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}

/-- A positive chart at the ordinary point, whose entire measured closed ball
is the specified physical ball in the original puncture. -/
structure ContactBallChart (T : MarkedEnd I p) (q : M) (D : Set M) where
  cut : OrdinaryCut T q
  radius : ℝ
  radius_pos : 0 < radius
  closedBall_subset : closedBall 0 radius ⊆ cut.freeChart
  image_closedBall : (Subtype.val ∘ cut.chart.chart.symm) '' closedBall 0 radius = D

namespace ContactBallChart

variable (C : ContactBallChart T q D)

include C in
omit [I.Boundaryless] in
/-- The chart center belongs to the interior of the given ball. -/
theorem center_mem_interior : q ∈ interior D := by
  let e := C.cut.chart.chart.toOpenPartialHomeomorph
  let U : Set M := Subtype.val '' (e.symm '' ball 0 C.radius)
  have htarget : ball 0 C.radius ⊆ e.target :=
    fun _ hz => (C.closedBall_subset (ball_subset_closedBall hz)).1
  have hopen : IsOpen U := (poleOpen p).isOpen.isOpenMap_subtype_val _
    (e.isOpen_image_symm_of_subset_target isOpen_ball htarget)
  have hsub : U ⊆ D := by
    rw [← C.image_closedBall]
    rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    exact ⟨z, ball_subset_closedBall hz, rfl⟩
  have hqU : q ∈ U := ⟨e.symm 0, ⟨0, mem_ball_self C.radius_pos, rfl⟩,
    congrArg Subtype.val C.cut.inv_zero⟩
  exact interior_mono hsub (hopen.interior_eq.symm ▸ hqU)

/-- The parametrized rim is evaluated on the original twice-punctured exterior. -/
def rimMap : RoundLink → twicePunctured p q :=
  C.cut.chartExteriorMap ∘ C.cut.singleSphereChart C.radius_pos C.closedBall_subset

omit [I.Boundaryless] in
theorem rimMap_smooth : ContMDiff 𝓘₃ I ∞ C.rimMap :=
  C.cut.chartExteriorMap_smooth.comp (C.cut.singleSphereChart_smooth _ _)

/-- The same rim map with codomain restricted to an ambient open collar. -/
def rimMapOn (V : Opens M) (hV : ∀ n, (C.rimMap n).val ∈ V) (n : RoundLink) : V :=
  ⟨(C.rimMap n).val, hV n⟩

omit [I.Boundaryless] in
theorem rimMapOn_smooth {V : Opens M} (hV : ∀ n, (C.rimMap n).val ∈ V) :
    ContMDiff 𝓘₃ I ∞ (C.rimMapOn V hV) := by
  apply (ContMDiff.subtypeVal_comp_iff _ _).mp
  change ContMDiff 𝓘₃ I ∞ ((Subtype.val : twicePunctured p q → M) ∘ C.rimMap)
  exact contMDiff_subtype_val.comp C.rimMap_smooth

/-- The given exterior primitive and its contact collar have the same
tangential curvature on the entire rim, by naturality. -/
theorem singleSphereTrace_eq_contactCurvature (E : MarkedPrimitive T (twicePunctured p q))
    {V : Opens M} (hVX : V ≤ twicePunctured p q) (hV : ∀ n, (C.rimMap n).val ∈ V)
    (α : DifferentialForm I V 1)
    (hcurvature : α.exteriorDerivative = restrictSmoothFormOfLE hVX E.form.exteriorDerivative)
    (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h)
    (hpull : α.pullback (C.rimMapOn V hV) (C.rimMapOn_smooth hV) = hopfProfile h hh) :
    C.cut.singleSphereTrace C.radius_pos C.closedBall_subset E = (hopfProfile h hh).exteriorDerivative := by
  calc
    _ = E.form.exteriorDerivative.pullback C.rimMap C.rimMap_smooth := by
      unfold OrdinaryCut.singleSphereTrace OrdinaryCut.singleSpherePrimitive
        OrdinaryCut.chartExteriorPrimitive rimMap
      rw [DifferentialForm.pullback_comp (IM := 𝓘₃) (IN := 𝓘₄) (IP := I),
        DifferentialForm.exteriorDerivative_pullback C.cut.chartExteriorMap,
        DifferentialForm.exteriorDerivative_pullback (C.cut.singleSphereChart _ _)]
    _ = α.exteriorDerivative.pullback (C.rimMapOn V hV) (C.rimMapOn_smooth hV) := by
      rw [hcurvature, restrictSmoothFormOfLE, ← DifferentialForm.pullback_comp]
      rfl
    _ = (hopfProfile h hh).exteriorDerivative := by
      rw [DifferentialForm.exteriorDerivative_pullback, hpull]

/-- An ambient contact primitive with positive Hopf profile gives the actual
marked replacement and positive Euler germ through the exact Hopf theorem. -/
theorem existsEulerGermFilling_of_contactRim (E : MarkedPrimitive T (twicePunctured p q))
    {V : Opens M} (hVX : V ≤ twicePunctured p q) (hV : ∀ n, (C.rimMap n).val ∈ V)
    (α : DifferentialForm I V 1)
    (hcurvature : α.exteriorDerivative = restrictSmoothFormOfLE hVX E.form.exteriorDerivative)
    (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h) (hp : ∀ n, 0 < h n)
    (hpull : α.pullback (C.rimMapOn V hV) (C.rimMapOn_smooth hV) = hopfProfile h hh) :
    ∃ k > 0, C.cut.HasEulerGermFilling C.radius E (k^2) :=
  C.cut.exists_positiveFilling_of_exactHopfTrace C.radius_pos C.closedBall_subset E h hh hp
    (C.singleSphereTrace_eq_contactCurvature E hVX hV α hcurvature h hh hpull)

omit [I.Boundaryless] in
/-- Every point outside the given closed ball is outside the open chart ball. -/
theorem outsideCut_of_notMem {x : twicePunctured p q} (hx : x.val ∉ D) :
    OutsideCut C.cut C.radius x := by
  rintro ⟨hsource, hball⟩
  apply hx
  rw [← C.image_closedBall]
  exact ⟨_, ball_subset_closedBall hball, congrArg Subtype.val (C.cut.chart.chart.left_inv hsource)⟩

omit [I.Boundaryless] in
private theorem norm_rimParameter (n : RoundLink) :
    ‖shellSphereParameter C.radius n‖ = C.radius := by
  rw [shellSphereParameter, norm_smul, Real.norm_of_nonneg C.radius_pos.le,
    mem_sphere_zero_iff_norm.mp n.property, mul_one]

omit [I.Boundaryless] in
/-- The entire rim also belongs to the region preserved by the replacement. -/
theorem rimMap_outsideCut (n : RoundLink) : OutsideCut C.cut C.radius (C.rimMap n) := by
  let y := C.cut.singleSphereChart C.radius_pos C.closedBall_subset n
  have hy : ‖y.val‖ = C.radius := C.norm_rimParameter n
  rintro ⟨_, hball⟩
  change C.cut.chart.chart (C.cut.chart.chart.symm y.val) ∈ ball 0 C.radius at hball
  have hyball : y.val ∈ ball 0 C.radius := C.cut.chart.chart.right_inv y.property.1 ▸ hball
  exact lt_irrefl _ (hy ▸ (mem_ball_zero_iff.mp hyball))

omit [I.Boundaryless] in
/-- The parametrized sphere is exactly the frontier of the given physical ball. -/
theorem range_rimMap_eq_frontier :
    Set.range (fun n => (C.rimMap n).val) = frontier D := by
  let hq : Nonempty (poleOpen p) := ⟨⟨q, C.cut.distinct⟩⟩
  let e := C.cut.chart.chart.toOpenPartialHomeomorph.symm.trans
    ((poleOpen p).openPartialHomeomorphSubtypeCoe hq)
  have heD : e '' closedBall 0 C.radius = D := C.image_closedBall
  have hsource : closedBall 0 C.radius ⊆ e.source := by
    intro x hx
    simpa [e, OpenPartialHomeomorph.trans_source] using (C.closedBall_subset hx).1
  have htarget : D ⊆ e.target := by
    rw [← heD]
    rintro _ ⟨z, hz, rfl⟩
    exact e.map_source (hsource hz)
  have hclosed : IsClosed D := by
    rw [← heD]
    exact ((isCompact_closedBall 0 C.radius).image_of_continuousOn
      (e.continuousOn.mono hsource)).isClosed
  have himage : e.IsImage (closedBall 0 C.radius) D := by
    apply OpenPartialHomeomorph.IsImage.of_image_eq
    rw [inter_eq_right.mpr hsource, heD, inter_eq_right.mpr htarget]
  have hrange : e '' sphere 0 C.radius = frontier D := by
    have h := himage.frontier.image_eq
    rw [frontier_closedBall 0 C.radius_pos.ne',
      inter_eq_right.mpr (sphere_subset_closedBall.trans hsource),
      inter_eq_right.mpr (hclosed.frontier_subset.trans htarget)] at h
    exact h
  rw [← hrange]
  ext x
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨shellSphereParameter C.radius n, mem_sphere_zero_iff_norm.mpr (C.norm_rimParameter n), rfl⟩
  · rintro ⟨z, hz, rfl⟩
    let n : RoundLink := ⟨C.radius⁻¹ • z, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr C.radius_pos.le),
        mem_sphere_zero_iff_norm.mp hz, inv_mul_cancel₀ C.radius_pos.ne'])⟩
    refine ⟨n, ?_⟩
    have hs : shellSphereParameter C.radius n = z := by
      change C.radius • (C.radius⁻¹ • z) = z
      rw [smul_smul, mul_inv_cancel₀ C.radius_pos.ne', one_smul]
    change e (shellSphereParameter C.radius n) = e z
    rw [hs]

/-- The filled primitive agrees with the specified one at every point outside
`D` and as a smooth form on an open neighborhood of the whole rim. -/
theorem exists_positiveFilling_of_contactRim (E : MarkedPrimitive T (twicePunctured p q))
    {V : Opens M} (hVX : V ≤ twicePunctured p q) (hV : ∀ n, (C.rimMap n).val ∈ V)
    (α : DifferentialForm I V 1)
    (hcurvature : α.exteriorDerivative = restrictSmoothFormOfLE hVX E.form.exteriorDerivative)
    (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h) (hp : ∀ n, 0 < h n)
    (hpull : α.pullback (C.rimMapOn V hV) (C.rimMapOn_smooth hV) = hopfProfile h hh) :
    ∃ (B : MarkedPrimitive T (poleOpen p)) (G : Opens M) (hGX : G ≤ twicePunctured p q),
      frontier D ⊆ (G : Set M) ∧
      restrictSmoothFormOfLE (hGX.trans inf_le_left) B.form = restrictSmoothFormOfLE hGX E.form ∧
      ∀ x : twicePunctured p q, x.val ∉ D → B.form (Opens.inclusion inf_le_left x) = E.form x := by
  obtain ⟨_, _, R, B, _, _, _, _, hagree, houtside, _⟩ :=
    C.existsEulerGermFilling_of_contactRim E hVX hV α hcurvature h hh hp hpull
  refine ⟨B, R.retained, R.retained_in, ?_, hagree, fun x hx => houtside x (C.outsideCut_of_notMem hx)⟩
  rw [← C.range_rimMap_eq_frontier]
  rintro _ ⟨n, rfl⟩
  exact R.retains_outside (C.rimMap n) (C.rimMap_outsideCut n)

end ContactBallChart

/-- On the open exterior of `D`, pointwise matching is literal equality of smooth forms. -/
theorem restrict_eq_of_contactCut_exteriorAgreement
    {B : MarkedPrimitive T (poleOpen p)} {E : MarkedPrimitive T (twicePunctured p q)}
    (h : ∀ x : twicePunctured p q, x.val ∉ D → B.form (Opens.inclusion inf_le_left x) = E.form x)
    {W : Opens M} (hWX : W ≤ twicePunctured p q) (hWD : (W : Set M) ⊆ Dᶜ) :
    restrictSmoothFormOfLE (hWX.trans inf_le_left) B.form = restrictSmoothFormOfLE hWX E.form := by
  apply ContMDiffSection.ext
  intro x
  simpa only [restrictSmoothFormOfLE_apply] using h (Opens.inclusion hWX x) (hWD x.property)

end SmoothPoincare.QAF
