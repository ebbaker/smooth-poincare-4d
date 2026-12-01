import SmoothPoincare.QAF.ShellSphereTrace
import SmoothPoincare.MasterTwo.TrianglePullback
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-! # Polar components of the actual dyadic shell error

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E02. The exterior, ordinary chart, and tolerance are the ones used
in the qualifying shell.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- The radial derivative of the same polar parametrization inserts the unit direction. -/
theorem fderiv_shellSphereParameter_radial (n : S³) (r : ℝ) :
    fderiv ℝ (fun t : ℝ => shellSphereParameter t n) r 1 = n.val := by
  let L : ℝ →L[ℝ] PoleModel := (ContinuousLinearMap.id ℝ ℝ).smulRight n.val
  change fderiv ℝ L r 1 = _
  rw [L.fderiv]
  simp [L]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

variable (C : OrdinaryCut T q)

/-- The coordinate curvature of the chosen exterior on the punctured chart. -/
def exteriorCoordinateCurvature (E : MarkedPrimitive T (twicePunctured p q))
    (z : PoleModel) : PoleTwoForm := by
  classical
  exact if hz : z ∈ C.chart.chart.target then
    if hn : z ≠ 0 then C.exteriorCurvature E hz hn else 0
  else 0

theorem exteriorCoordinateCurvature_apply (E : MarkedPrimitive T (twicePunctured p q))
    {z : PoleModel} (hz : z ∈ C.chart.chart.target) (hn : z ≠ 0) :
    C.exteriorCoordinateCurvature E z = C.exteriorCurvature E hz hn := by
  simp [exteriorCoordinateCurvature, hz, hn]

set_option backward.isDefEq.respectTransparency false in
/-- The actual curvature is smooth and closed on the punctured Cartesian chart. -/
theorem exteriorCoordinateCurvature_germ (E : MarkedPrimitive T (twicePunctured p q))
    {z : PoleModel} (hz : z ∈ C.chart.chart.target) (hne : z ≠ 0) :
    ContDiffAt ℝ ∞ (C.exteriorCoordinateCurvature E) z ∧
      extDeriv (C.exteriorCoordinateCurvature E) z = 0 := by
  classical
  let U : Set PoleModel := C.chart.chart.target ∩ {0}ᶜ
  have hU : IsOpen U := C.chart.chart.open_target.inter isClosed_singleton.isOpen_compl
  have hzU : z ∈ U := ⟨hz, hne⟩
  let f (y : PoleModel) : twicePunctured p q :=
    if hy : y ∈ U then C.exteriorPoint hy.1 hy.2 else C.exteriorPoint hz hne
  let g : PoleModel → M := (Subtype.val : poleOpen p → M) ∘ C.chart.chart.symm
  have hfval {y : PoleModel} (hy : y ∈ U) :
      (Subtype.val : twicePunctured p q → M) ∘ f =ᶠ[𝓝 y] g := by
    filter_upwards [hU.mem_nhds hy] with v hv
    change (f v).val = (C.chart.chart.symm v).val
    simp [f, hv, exteriorPoint]
  have hf : ContMDiffOn 𝓘₄ I ∞ f U := by
    intro y hy
    apply ContMDiffAt.contMDiffWithinAt
    apply (ContMDiffAt.subtypeVal_comp_iff (twicePunctured p q) f y).mp
    have hg : ContMDiffAt 𝓘₄ I ∞ g y :=
      (contMDiff_subtype_val (U := poleOpen p) (I := I)).contMDiffAt.comp y
        (C.chart.chart.symm.contMDiffOn.contMDiffAt (C.chart.chart.open_target.mem_nhds hy.1))
    exact hg.congr_of_eventuallyEq (hfval hy)
  have heq : C.exteriorCoordinateCurvature E =ᶠ[𝓝 z]
      coordinatePullback E.form.exteriorDerivative f := by
    filter_upwards [hU.mem_nhds hzU] with y hy
    rw [C.exteriorCoordinateCurvature_apply E hy.1 hy.2, coordinatePullback]
    have hd : mfderiv 𝓘₄ I f y = mfderiv 𝓘₄ I C.chart.chart.symm y := by
      have h₀ := DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓘₄) (J := I) f y
      have h₁ := (hfval hy).mfderiv_eq (I := 𝓘₄) (I' := I)
      have h₂ := DifferentialGeometry.mfderiv_subtypeVal_comp
        (I := 𝓘₄) (J := I) C.chart.chart.symm y
      exact h₀.symm.trans (h₁.trans h₂)
    change (E.form.exteriorDerivative (C.exteriorPoint hy.1 hy.2)).compContinuousLinearMap
        (mfderiv 𝓘₄ I C.chart.chart.symm y) =
      (E.form.exteriorDerivative (f y)).compContinuousLinearMap (mfderiv 𝓘₄ I f y)
    rw [hd, show f y = C.exteriorPoint hy.1 hy.2 from dite_eq_left hy]
  obtain ⟨hsmooth, hclosed⟩ := coordinatePullback_germ E.form.exteriorDerivative hU hf hzU
  refine ⟨hsmooth.congr_of_eventuallyEq heq, ?_⟩
  rw [heq.extDeriv_eq, hclosed, DifferentialForm.exteriorDerivative_sq]
  apply ContinuousAlternatingMap.ext
  intro w
  rfl

variable {s : ℝ}

omit [I.Boundaryless] in
/-- A point of the full closed radial band belongs to the same ordinary chart. -/
theorem dyadicPolarPoint_mem_chart (hs : 0 < s)
    (hb : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)
    {r : ℝ} (hsr : s ≤ r) (hrs : r ≤ 2 * s) (n : S³) :
    shellSphereParameter r n ∈ C.chart.chart.target := by
  have hr := hs.trans_le hsr
  have hn := mem_sphere_zero_iff_norm.mp n.property
  have hx : shellSphereParameter r n ∈ closedBall (0 : PoleModel) (2 * s) := by
    rw [mem_closedBall_zero_iff, shellSphereParameter, norm_smul, Real.norm_eq_abs,
      abs_of_pos hr, hn, mul_one]
    exact hrs
  exact (hb hx).1

/-- The radial and one angular argument of the actual coordinate discrepancy. -/
def dyadicPolarMixedTrace (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (n : S³) (v : TangentSpace 𝓘₃ n) (r : ℝ) : ℝ :=
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
  (C.exteriorCoordinateCurvature E (shellSphereParameter r n) - F₀) ![n.val, r • J v]

/-- The two angular arguments of the actual coordinate discrepancy. -/
def dyadicPolarAngularTrace (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (n : S³) (u v : TangentSpace 𝓘₃ n) (r : ℝ) : ℝ :=
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
  (C.exteriorCoordinateCurvature E (shellSphereParameter r n) - F₀) ![r • J u, r • J v]

/-- Continuity on the full closed radial band follows from the actual chart
curvature and the smooth dependence of the angular slot on the radius. -/
theorem dyadicPolarMixedTrace_continuousOn (hs : 0 < s)
    (hb : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (n : S³) (v : TangentSpace 𝓘₃ n) :
    ContinuousOn (C.dyadicPolarMixedTrace E F₀ n v) (Icc s (2 * s)) := by
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
  have hparam : Continuous (fun r : ℝ => shellSphereParameter r n) :=
    continuous_id.smul continuous_const
  have hF : ContinuousOn
      (fun r => C.exteriorCoordinateCurvature E (shellSphereParameter r n) - F₀)
      (Icc s (2 * s)) := by
    intro r hr
    have hcurv := (C.exteriorCoordinateCurvature_germ E
      (C.dyadicPolarPoint_mem_chart hs hb hr.1 hr.2 n)
      (shellSphereParameter_ne_zero (hs.trans_le hr.1) n)).1.continuousAt
    have hcomp := hcurv.comp (f := fun t : ℝ => shellSphereParameter t n)
      (x := r) hparam.continuousAt
    exact (hcomp.sub continuousAt_const).continuousWithinAt
  have hw : Continuous (fun r : ℝ => (![n.val, r • J v] : Fin 2 → PoleModel)) := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_const
    · exact continuous_id.smul continuous_const
  exact continuous_eval.comp_continuousOn (hF.prodMk hw.continuousOn)

theorem dyadicPolarMixedTrace_intervalIntegrable (hs : 0 < s)
    (hb : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (n : S³) (v : TangentSpace 𝓘₃ n) {r : ℝ} (hsr : s ≤ r) (hrs : r ≤ 2 * s) :
    IntervalIntegrable (C.dyadicPolarMixedTrace E F₀ n v) volume s r :=
  ((C.dyadicPolarMixedTrace_continuousOn hs hb E F₀ n v).mono
    (Icc_subset_Icc_right hrs)).intervalIntegrable_of_Icc hsr

/-- The radial and angular bounds with the same tolerance as the original
four-dimensional exterior measurement. -/
theorem dyadicPolarTrace_bounds (hs : 0 < s)
    (hb : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) {ε r : ℝ}
    (hfull : ∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
      s ≤ ‖z‖ → ‖z‖ ≤ 2 * s → ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε)
    (hsr : s ≤ r) (hrs : r ≤ 2 * s) (n : S³) (u v : TangentSpace 𝓘₃ n) :
    let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
    |C.dyadicPolarMixedTrace E F₀ n v r| ≤ r * ε * ‖J v‖ ∧
      |C.dyadicPolarAngularTrace E F₀ n u v r| ≤ r ^ 2 * ε * ‖J u‖ * ‖J v‖ := by
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
  let F := C.exteriorCoordinateCurvature E (shellSphereParameter r n) - F₀
  have hr := hs.trans_le hsr
  have hn := mem_sphere_zero_iff_norm.mp n.property
  have hnorm : ‖shellSphereParameter r n‖ = r := by
    rw [shellSphereParameter, norm_smul, Real.norm_eq_abs, abs_of_pos hr, hn, mul_one]
  have hε : ‖F‖ ≤ ε := by
    change ‖C.exteriorCoordinateCurvature E (shellSphereParameter r n) - F₀‖ ≤ ε
    rw [C.exteriorCoordinateCurvature_apply E (C.dyadicPolarPoint_mem_chart hs hb hsr hrs n)
      (shellSphereParameter_ne_zero hr n)]
    apply hfull
    · rw [hnorm]
      exact hsr
    · rw [hnorm]
      exact hrs
  have hbnd (a b : PoleModel) : |F ![a,b]| ≤ ε * (‖a‖ * ‖b‖) := by
    refine (show |F ![a,b]| ≤ ‖F‖ * (‖a‖ * ‖b‖) from ?_).trans
      (mul_le_mul_of_nonneg_right hε (mul_nonneg (norm_nonneg _) (norm_nonneg _)))
    have h := F.le_opNorm ![a,b]
    rw [Fin.prod_univ_two, Real.norm_eq_abs] at h
    exact h
  constructor
  · change |F ![n.val, r • J v]| ≤ r * ε * ‖J v‖
    calc
      _ ≤ ε * (‖n.val‖ * ‖r • J v‖) := hbnd _ _
      _ = _ := by rw [hn, one_mul, norm_smul, Real.norm_eq_abs, abs_of_pos hr]; ring
  · change |F ![r • J u, r • J v]| ≤ r ^ 2 * ε * ‖J u‖ * ‖J v‖
    calc
      _ ≤ ε * (‖r • J u‖ * ‖r • J v‖) := hbnd _ _
      _ = _ := by rw [norm_smul, norm_smul, Real.norm_eq_abs, abs_of_pos hr]; ring

/-- Choose the same witness as the qualifying shell for all coordinate,
mixed and angular evaluations on the whole closed band. -/
theorem exists_dyadicPolarTrace_bounds_of_qualifyingShell
    {E : MarkedPrimitive T (twicePunctured p q)} {F₀ : PoleTwoForm}
    (h : QualifyingShell C E F₀ s) :
    ∃ ε ≥ 0, (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀ ∧
      (∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
        s ≤ ‖z‖ → ‖z‖ ≤ 2 * s → ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε) ∧
      ∀ r, s ≤ r → r ≤ 2 * s → ∀ (n : S³) (u v : TangentSpace 𝓘₃ n),
        let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
        |C.dyadicPolarMixedTrace E F₀ n v r| ≤ r * ε * ‖J v‖ ∧
          |C.dyadicPolarAngularTrace E F₀ n u v r| ≤ r ^ 2 * ε * ‖J u‖ * ‖J v‖ := by
  obtain ⟨ε, hε, hstrict, hfull⟩ := h.2.2.2
  exact ⟨ε, hε, hstrict, hfull,
    fun _ hsr hrs => C.dyadicPolarTrace_bounds h.1 h.2.2.1 E F₀ hfull hsr hrs⟩

end OrdinaryCut
end SmoothPoincare.QAF
