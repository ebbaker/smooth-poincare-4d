import SmoothPoincare.QAF.OrdinaryTrace
import SmoothPoincare.MasterTwo.CompactHodgeChartDescent

/-! # The inner angular trace of the measured shell

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E01b/E02, `lem:ball-average` and the first step of `prop:shell`.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- Radial parametrization of the physical coordinate sphere by the unit sphere. -/
def shellSphereParameter (s : ℝ) (n : S³) : PoleModel := s • n.val

theorem shellSphereParameter_smooth (s : ℝ) : ContMDiff 𝓘₃ 𝓘₄ ∞ (shellSphereParameter s) :=
  (s • ContinuousLinearMap.id ℝ PoleModel).contDiff.contMDiff.comp contMDiff_coe_sphere

theorem mfderiv_shellSphereParameter (s : ℝ) (n : S³) :
    mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n =
      s • mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n := by
  let L : PoleModel →L[ℝ] PoleModel := s • ContinuousLinearMap.id ℝ PoleModel
  have hL : ContMDiff 𝓘₄ 𝓘₄ ∞ L := L.contDiff.contMDiff
  have hval : ContMDiff 𝓘₃ 𝓘₄ ∞ (Subtype.val : S³ → PoleModel) := contMDiff_coe_sphere
  change mfderiv 𝓘₃ 𝓘₄ (L ∘ (Subtype.val : S³ → PoleModel)) n = _
  rw [mfderiv_comp n (hL.mdifferentiableAt (by simp)) (hval.mdifferentiableAt (by simp)),
    mfderiv_eq_fderiv, L.fderiv]
  rfl

/-- The constant Cartesian two-form pulled back along the physical coordinate sphere. -/
def shellSphereConstantTrace (s : ℝ) (F₀ : PoleTwoForm) : DifferentialForm 𝓘₃ S³ 2 :=
  (compactHodgeEuclideanForm (fun _ => F₀) contDiff_const).pullback
    (shellSphereParameter s) (shellSphereParameter_smooth s)

theorem shellSphereConstantTrace_closed (s : ℝ) (F₀ : PoleTwoForm) :
    (shellSphereConstantTrace s F₀).exteriorDerivative = 0 := by
  have hconst : (compactHodgeEuclideanForm (fun _ : PoleModel => F₀)
      contDiff_const).exteriorDerivative = 0 := by
    apply ContMDiffSection.ext
    intro x
    rw [compactHodgeEuclideanForm_exteriorDerivative]
    simp [extDeriv, ← alternatizeUncurryFinCLM_apply]
    rfl
  rw [shellSphereConstantTrace, ← DifferentialForm.exteriorDerivative_pullback, hconst]
  apply ContMDiffSection.ext
  intro n
  rw [DifferentialForm.pullback_apply, DifferentialForm.zero_apply, DifferentialForm.zero_apply]
  exact (ContinuousAlternatingMap.compContinuousLinearMapₗ
    (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n)).map_zero

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

variable (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s)
  (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)

include hs in
private theorem norm_shellSphereParameter (n : S³) :
    ‖shellSphereParameter s n‖ = s := by
  rw [shellSphereParameter, norm_smul, Real.norm_eq_abs, abs_of_pos hs,
    mem_sphere_zero_iff_norm.mp n.property, mul_one]

include hs hball in
omit [I.Boundaryless] in
theorem shellSphereParameter_mem_chart (n : S³) :
    shellSphereParameter s n ∈ C.chart.chart.target := by
  have hmem : shellSphereParameter s n ∈ closedBall (0 : PoleModel) (2 * s) := by
    rw [mem_closedBall_zero_iff, norm_shellSphereParameter hs n]
    linarith
  exact (hball hmem).1

include hs in
theorem shellSphereParameter_ne_zero (n : S³) : shellSphereParameter s n ≠ 0 :=
  norm_ne_zero_iff.mp ((norm_shellSphereParameter hs n).trans_ne hs.ne')

omit [I.Boundaryless] in
/-- The chart map defining the whole trace differentiates through the given
inverse chart and the true angular parametrization. -/
theorem mfderiv_sphereMap (n : S³) :
    mfderiv 𝓘₃ I (C.sphereMap hs hball) n =
      (mfderiv 𝓘₄ I C.chart.chart.symm (shellSphereParameter s n)).comp
        (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) := by
  let g : PoleModel → M := (Subtype.val : poleOpen p → M) ∘ C.chart.chart.symm
  have hg : ContMDiffAt 𝓘₄ I ∞ g (shellSphereParameter s n) :=
    (contMDiff_subtype_val (I := I) (U := poleOpen p)).contMDiffAt.comp
    (shellSphereParameter s n) (C.chart.chart.symm.contMDiffOn.contMDiffAt
      (C.chart.chart.open_target.mem_nhds (C.shellSphereParameter_mem_chart hs hball n)))
  have hd : mfderiv 𝓘₄ I g (shellSphereParameter s n) =
      mfderiv 𝓘₄ I C.chart.chart.symm (shellSphereParameter s n) :=
    DifferentialGeometry.mfderiv_subtypeVal_comp C.chart.chart.symm (shellSphereParameter s n)
  rw [← DifferentialGeometry.mfderiv_subtypeVal_comp (C.sphereMap hs hball) n]
  change mfderiv 𝓘₃ I (g ∘ shellSphereParameter s) n = _
  rw [mfderiv_comp n (hg.mdifferentiableAt (by simp))
    ((shellSphereParameter_smooth s).mdifferentiableAt (by simp)), hd]
  rfl

/-- The angular pullback of the same measured shell's curvature error. -/
def shellSphereError (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) :
    DifferentialForm 𝓘₃ S³ 2 :=
  C.wholeTrace hs hball E - shellSphereConstantTrace s F₀

/-- The angular curvature difference is a closed smooth two-form. -/
theorem shellSphereError_closed (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) :
    (C.shellSphereError hs hball E F₀).exteriorDerivative = 0 := by
  change DifferentialForm.exteriorDerivativeLinearMap 2
    (C.wholeTrace hs hball E - shellSphereConstantTrace s F₀) = 0
  rw [map_sub]
  change (C.wholeTrace hs hball E).exteriorDerivative -
    (shellSphereConstantTrace s F₀).exteriorDerivative = 0
  rw [← C.tracePrimitive_curvature hs hball E, DifferentialForm.exteriorDerivative_sq,
    shellSphereConstantTrace_closed, sub_zero]

theorem shellSphereError_apply (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (n : S³) (u v : TangentSpace 𝓘₃ n) :
    let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
    let F := C.exteriorCurvature E (C.shellSphereParameter_mem_chart hs hball n)
      (shellSphereParameter_ne_zero hs n)
    C.shellSphereError hs hball E F₀ n ![u, v] = s ^ 2 * (F - F₀) ![J u, J v] := by
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
  let F := C.exteriorCurvature E (C.shellSphereParameter_mem_chart hs hball n)
    (shellSphereParameter_ne_zero hs n)
  let w : Fin 2 → TangentSpace 𝓘₃ n := ![u, v]
  change C.shellSphereError hs hball E F₀ n w = s ^ 2 * (F - F₀) ![J u, J v]
  have hval : C.shellSphereError hs hball E F₀ n w =
      (F - F₀) (fun i => mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n (w i)) := by
    let d : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
      mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n
    change E.form.exteriorDerivative (C.sphereMap hs hball n)
        (fun i => mfderiv 𝓘₃ I (C.sphereMap hs hball) n (w i)) +
        (-1 : ℝ) * F₀ (fun i => d (w i)) =
      (F - F₀) (fun i => d (w i))
    rw [C.mfderiv_sphereMap hs hball n]
    change F (fun i => d (w i)) + (-1 : ℝ) * F₀ (fun i => d (w i)) =
      (F - F₀) (fun i => d (w i))
    rw [ContinuousAlternatingMap.sub_apply, sub_eq_add_neg, neg_one_mul]
  rw [hval, mfderiv_shellSphereParameter]
  change (F - F₀) (fun i => s • J (w i)) = s ^ 2 * (F - F₀) ![J u, J v]
  rw [show (![J u, J v] : Fin 2 → PoleModel) = (fun i => J (w i)) by
    funext i
    fin_cases i <;> rfl]
  simpa only [Fin.prod_univ_two, pow_two, smul_eq_mul] using
    (F - F₀).map_smul_univ (fun _ => s) (fun i => J (w i))

/-- The inner angular comass bound uses one factor of the radius for each slot. -/
theorem shellSphereError_bound (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    {ε : ℝ}
    (hbound : ∀ n : S³, ‖C.exteriorCurvature E (C.shellSphereParameter_mem_chart hs hball n)
      (shellSphereParameter_ne_zero hs n) - F₀‖ ≤ ε)
    (n : S³) (u v : TangentSpace 𝓘₃ n) :
    let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
    |C.shellSphereError hs hball E F₀ n ![u, v]| ≤ s ^ 2 * ε * ‖J u‖ * ‖J v‖ := by
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
  let B := C.exteriorCurvature E (C.shellSphereParameter_mem_chart hs hball n)
    (shellSphereParameter_ne_zero hs n) - F₀
  change |C.shellSphereError hs hball E F₀ n ![u,v]| ≤ _
  rw [C.shellSphereError_apply hs hball E F₀ n u v, abs_mul, abs_of_nonneg (sq_nonneg s)]
  change s ^ 2 * |B ![J u, J v]| ≤ s ^ 2 * ε * ‖J u‖ * ‖J v‖
  have hop : |B ![J u, J v]| ≤ ‖B‖ * (‖J u‖ * ‖J v‖) := by
    have h := B.le_opNorm (![J u, J v] : Fin 2 → PoleModel)
    rw [Fin.prod_univ_two, Real.norm_eq_abs] at h
    exact h
  have hε := mul_le_mul_of_nonneg_right (hbound n)
    (mul_nonneg (norm_nonneg (J u)) (norm_nonneg (J v)))
  calc
    s ^ 2 * |B ![J u, J v]| ≤ s ^ 2 * (ε * (‖J u‖ * ‖J v‖)) :=
      mul_le_mul_of_nonneg_left (hop.trans hε) (sq_nonneg s)
    _ = s ^ 2 * ε * ‖J u‖ * ‖J v‖ := by ring

/-- The same qualifying shell supplies its closed inner-sphere estimate and
keeps the original strict margin for the same tolerance. -/
theorem exists_shellSphereError_bound_of_qualifyingShell
    {E : MarkedPrimitive T (twicePunctured p q)} {F₀ : PoleTwoForm}
    (h : QualifyingShell C E F₀ s) :
    ∃ ε ≥ 0, (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀ ∧
      ∀ (n : S³) (u v : TangentSpace 𝓘₃ n),
        let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
        |C.shellSphereError h.1 h.2.2.1 E F₀ n ![u, v]| ≤ s ^ 2 * ε * ‖J u‖ * ‖J v‖ := by
  have hs := h.1
  have hb := h.2.2.1
  obtain ⟨ε, hε, hstrict, hbound⟩ := h.2.2.2
  refine ⟨ε, hε, hstrict, C.shellSphereError_bound hs hb E F₀ ?_⟩
  intro n
  apply hbound _ (C.shellSphereParameter_mem_chart hs hb n) (shellSphereParameter_ne_zero hs n)
  · rw [norm_shellSphereParameter hs n]
  · rw [norm_shellSphereParameter hs n]
    linarith

end OrdinaryCut
end SmoothPoincare.QAF
