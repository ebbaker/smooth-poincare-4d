import SmoothPoincare.QAF.CartesianRadialPrimitive
import SmoothPoincare.QAF.DyadicAnnulusForms
import SmoothPoincare.QAF.DyadicShellFilling

/-! # The bounded Cartesian primitive of the marked exterior curvature error
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Filter Manifold MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped Quaternion ContDiff Manifold Topology

namespace SmoothPoincare.QAF
set_option backward.isDefEq.respectTransparency false
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘ℍ" => 𝓘(ℝ, ℍ)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- The angular projection divides physical tangent lengths by at most the radius. -/
theorem cartesianDirection_mfderiv_norm_le {x : PoleModel} (hx : x ≠ 0) (v : PoleModel) :
    ‖mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) (cartesianDirection x)
      (mfderiv 𝓘₄ 𝓘₃ cartesianDirection x v)‖ ≤ ‖x‖⁻¹ * ‖v‖ := by
  let Q := Quaternion.linearIsometryEquivTuple
  let c := ‖x‖⁻¹
  have hc : 0 < c := inv_pos.mpr (norm_pos_iff.mpr hx)
  let L : PoleModel →L[ℝ] ℍ := c • Q.symm.toContinuousLinearEquiv.toContinuousLinearMap
  have hL (z : PoleModel) : L z = c • Q.symm z := rfl
  have hnorm (z : PoleModel) : ‖L z‖ = c * ‖z‖ := by
    rw [hL, norm_smul, Real.norm_of_nonneg hc.le, Q.symm.norm_map]
  have hy : ‖L x‖ = 1 := (hnorm x).trans (inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx))
  have hy0 : L x ≠ 0 := norm_pos_iff.mp (by rw [hy]; norm_num)
  let Nq := (Subtype.val : RoundLink → PoleModel) ∘ quatDirection
  let Nc := (Subtype.val : RoundLink → PoleModel) ∘ cartesianDirection
  have hv : ContMDiff 𝓘₃ 𝓘₄ ∞ (Subtype.val : RoundLink → PoleModel) := contMDiff_coe_sphere
  have hd := cartesianDirection_contMDiffOn.contMDiffAt
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({0} : Set PoleModel)ᶜ from hx))
  have hq := quatDirection_contMDiffOn.contMDiffAt
    (isClosed_singleton.isOpen_compl.mem_nhds (show L x ∈ ({0} : Set ℍ)ᶜ from hy0))
  have hdcomp := mfderiv_comp x (hv.mdifferentiableAt (by simp)) (hd.mdifferentiableAt (by simp))
  have hqcomp := mfderiv_comp (L x) (hv.mdifferentiableAt (by simp)) (hq.mdifferentiableAt (by simp))
  rw [mfderiv_eq_fderiv] at hdcomp hqcomp
  have heq : Nq ∘ L =ᶠ[𝓝 x] Nc := by
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds
      (show x ∈ ({0} : Set PoleModel)ᶜ from hx)] with z hz
    have hz₀ : z ≠ 0 := hz
    have hzL : L z ≠ 0 := norm_pos_iff.mp ((hnorm z).symm ▸ mul_pos hc (norm_pos_iff.mpr hz₀))
    change (quatDirection (L z)).val = (cartesianDirection z).val
    rw [quatDirection_val hzL, cartesianDirection_val hz₀]
    change Q (‖L z‖⁻¹ • L z) = _
    rw [hnorm, hL, smul_smul, map_smul, Q.apply_symm_apply, mul_inv_rev, mul_assoc,
      inv_mul_cancel₀ hc.ne', mul_one]
  have hchain := fderiv_comp x ((hv.contMDiffAt.comp (L x) hq).contDiffAt.differentiableAt
    (by simp) : DifferentiableAt ℝ Nq (L x)) L.differentiableAt
  rw [heq.fderiv_eq, L.fderiv] at hchain
  calc
    _ = ‖fderiv ℝ Nc x v‖ := congrArg norm (DFunLike.congr_fun hdcomp v).symm
    _ = ‖fderiv ℝ Nq (L x) (L v)‖ := congrArg norm (DFunLike.congr_fun hchain v)
    _ ≤ ‖L v‖ := by
      exact (congrArg norm (DFunLike.congr_fun hqcomp (L v))).le.trans
        (quatDirection_mfderiv_norm_le hy (L v))
    _ = _ := hnorm v

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut
variable (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s)
  (hball : closedBall (0 : PoleModel) (2*s) ⊆ C.freeChart)

include hs hball in
/-- Evaluation on a Cartesian vector recovers exactly the marked ray integral. -/
theorem cartesianRadialPrimitive_apply (E : MarkedPrimitive T (twicePunctured p q))
    (F₀ : PoleTwoForm) (inner : DifferentialForm 𝓘₃ RoundLink 1) (x : dyadicOpen s)
    (v : PoleModel) :
    C.cartesianRadialPrimitive E F₀ s inner x.val ![v] =
      inner (cartesianDirection x.val) ![mfderiv 𝓘₄ 𝓘₃ cartesianDirection x.val v] +
      ∫ t in s..‖x.val‖, C.dyadicPolarMixedTrace E F₀ (cartesianDirection x.val)
        (mfderiv 𝓘₄ 𝓘₃ cartesianDirection x.val v) t := by
  have hx : x.val ≠ 0 := norm_pos_iff.mp (hs.trans x.property.1)
  let n := cartesianDirection x.val
  let u := mfderiv 𝓘₄ 𝓘₃ cartesianDirection x.val v
  let η := C.cartesianPolarError E F₀
  have htuple : (fun i => (fderiv ℝ cartesianRadialSection x.val (![v] i)).1) = ![v] := by
    funext i
    exact fderiv_cartesianRadialSection_fst hx _
  change (cartesianInnerLift inner x.val + radialIncrement η s (x.val, ‖x.val‖))
      (fun i => (fderiv ℝ cartesianRadialSection x.val (![v] i)).1) = _
  rw [htuple, ContinuousAlternatingMap.add_apply]
  congr 1
  · change inner n ((mfderiv 𝓘₄ 𝓘₃ cartesianDirection x.val) ∘ ![v]) = inner n ![u]
    congr 1
    funext i
    fin_cases i
    rfl
  · let ev := ContinuousAlternatingMap.apply ℝ PoleModel ℝ ![v]
    have hc : ContinuousOn (fun t => contractCylinderTime (η (x.val, t))) (Icc s ‖x.val‖) :=
      (contractCylinderTime (E := PoleModel)).continuous.comp_continuousOn
        ((C.cartesianPolarError_smooth hball E F₀).continuousOn.comp
          (continuous_const.prodMk continuous_id).continuousOn
          (fun t ht => ⟨hx, hs.trans_le ht.1, ht.2.trans_lt x.property.2⟩))
    change ev (∫ t in s..‖x.val‖, contractCylinderTime (η (x.val,t))) = _
    rw [← ev.intervalIntegral_comp_comm (hc.intervalIntegrable_of_Icc x.property.1.le)]
    apply intervalIntegral.integral_congr
    intro t _
    change contractCylinderTime (η (x.val,t)) ![v] = _
    rw [contractCylinderTime_apply]
    let B := C.exteriorCoordinateCurvature E (shellSphereParameter t n) - F₀
    change B (fderiv ℝ polarCartesian (x.val,t) ∘ ![(0,1),(v,0)]) =
      B ![n.val, t • mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n u]
    apply congrArg B
    funext i
    fin_cases i
    · exact fderiv_polarCartesian_radial hx t
    · exact fderiv_polarCartesian_space hx t v

/-- The same bounded one-form has the full marked curvature discrepancy as its derivative. -/
theorem exists_boundedDyadicRadialForm {E : MarkedPrimitive T (twicePunctured p q)}
    {F₀ : PoleTwoForm} (h : QualifyingShell C E F₀ s) :
    ∃ ε ≥ 0, (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀ ∧
      (∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
        s ≤ ‖z‖ → ‖z‖ ≤ 2*s → ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε) ∧
      ∃ a : DifferentialForm 𝓘₄ (dyadicOpen s) 1,
        a.exteriorDerivative = (C.dyadicExteriorPrimitive h.1 h.2.2.1 E).exteriorDerivative -
          (restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)).exteriorDerivative ∧
        ∀ x : dyadicOpen s, ‖a x‖ ≤ Real.pi * s * ε := by
  obtain ⟨ε,hε,hstrict,hfull,inner,hi,hray⟩ := C.exists_dyadicRadialTracePrimitive h
  let a := openCartesianForm (dyadicOpen s) (C.cartesianRadialPrimitive E F₀ s inner)
    (C.contDiffOn_cartesianRadialPrimitive h.1 h.2.2.1 E F₀ inner)
  refine ⟨ε,hε,hstrict,hfull,a,?_,fun x => ?_⟩
  · apply ContMDiffSection.ext
    intro x
    have heuler : (restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)).exteriorDerivative x = F₀ := by
      unfold restrictSmoothForm
      rw [← DifferentialForm.exteriorDerivative_pullback]
      change restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀).exteriorDerivative x = F₀
      rw [restrictSmoothForm_apply, constantEulerPrimitive_curvature]
    change (openCartesianForm _ _ _).exteriorDerivative x =
      (C.dyadicExteriorPrimitive h.1 h.2.2.1 E).exteriorDerivative x +
        (-1 : ℝ) • (restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)).exteriorDerivative x
    rw [openCartesianForm_exteriorDerivative, C.extDeriv_cartesianRadialPrimitive h.1 h.2.2.1 E F₀
      inner hi x.property, C.dyadicExteriorPrimitive_curvature_apply, heuler]
    change C.exteriorCoordinateCurvature E x.val - F₀ = C.exteriorCoordinateCurvature E x.val + (-1 : ℝ) • F₀
    exact (sub_eq_add_neg _ _).trans (congrArg (fun B : PoleTwoForm =>
      C.exteriorCoordinateCurvature E x.val + B) (neg_one_smul ℝ F₀).symm)
  · let r := ‖x.val‖
    have hr : 0 < r := h.1.trans x.property.1
    have hk : 0 ≤ Real.pi * s * ε := mul_nonneg (mul_nonneg Real.pi_pos.le h.1.le) hε
    apply ContinuousAlternatingMap.opNorm_le_bound _ hk
    intro V
    let v := V 0
    have hV : V = ![v] := by funext i; fin_cases i; rfl
    have hbound := (hray r x.property.1.le x.property.2.le (cartesianDirection x.val)
      (mfderiv 𝓘₄ 𝓘₃ cartesianDirection x.val v)).2
    rw [← C.cartesianRadialPrimitive_apply h.1 h.2.2.1 E F₀ inner x v] at hbound
    rw [Fin.prod_univ_one, Real.norm_eq_abs]
    change |C.cartesianRadialPrimitive E F₀ s inner x.val V| ≤ _ * ‖v‖
    rw [hV]
    refine ((div_le_iff₀ hr).mp hbound).trans ?_
    have hd := cartesianDirection_mfderiv_norm_le (norm_pos_iff.mp hr) v
    calc
      _ ≤ (Real.pi*s*ε * (r⁻¹ * ‖v‖)) * r :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hd hk) hr.le
      _ = _ := by field_simp [hr.ne']

end OrdinaryCut
end SmoothPoincare.QAF
