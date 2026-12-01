import SmoothPoincare.QAF.DyadicGaugeCutoff
import SmoothPoincare.QAF.DyadicMarkedCap
import SmoothPoincare.QAF.DyadicAnnulusForms

/-! # A positive Cartesian cap from the gauged dyadic annulus

Prepared for Edward B. Baker III on 1 December 2026 with OpenAI Codex
assistance. QAF-F10-E02, input `a87852fc`, routed to `gpt-6.2-sol`/ultra.
The fixed positive ordinary chart carries the center, the annulus and both
primitive agreements.
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set
  SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
set_option backward.isDefEq.respectTransparency false

private theorem restriction_d_apply {H X : Type*} [TopologicalSpace H] [TopologicalSpace X]
    [ChartedSpace H X] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ X]
    [I.Boundaryless] (U : Opens X) {k : ℕ} (a : DifferentialForm I X k) (x : U) :
    (restrictSmoothForm U a).exteriorDerivative x = a.exteriorDerivative x.val := by
  unfold restrictSmoothForm
  rw [← DifferentialForm.exteriorDerivative_pullback]
  exact restrictSmoothForm_apply U a.exteriorDerivative x

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

set_option maxHeartbeats 1000000 in
private theorem exists_dyadicCoordinateCap_of_annulus (C : OrdinaryCut T q)
    {s : ℝ} (hs : 0 < s) (hball : closedBall (0 : PoleModel) (2*s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) (h₀ : 0 < orientedSquare F₀)
    (G : DifferentialForm 𝓘₄ (dyadicOpen s) 1)
    (hG : ∀ x : dyadicOpen s, 0 < orientedSquare (G.exteriorDerivative x))
    (hGi : ∀ x : dyadicOpen s, ‖x.val‖ < 9*s/8 → G x = constantEulerPrimitive F₀ x.val)
    (hGo : ∀ x : dyadicOpen s, 15*s/8 < ‖x.val‖ → G x = C.dyadicExteriorPrimitive hs hball E x) :
    ∃ cap : DyadicCartesianCap C hs hball E,
      ∀ x : dyadicCapBall s, ‖x.val‖ < 9*s/8 → cap.form x = constantEulerPrimitive F₀ x.val := by
  let B := dyadicCapBall s
  have hnorm : Continuous (fun z : B => ‖z.val‖) := continuous_subtype_val.norm
  let U : Bool → Opens B
    | true => ⟨{z | ‖z.val‖ < 9*s/8}, isOpen_lt hnorm continuous_const⟩
    | false => ⟨{z | s < ‖z.val‖}, isOpen_lt continuous_const hnorm⟩
  have hcover (z : B) : ∃ i, z ∈ U i := by
    by_cases hz : s < ‖z.val‖
    · exact ⟨false, hz⟩
    · exact ⟨true, by change ‖z.val‖ < 9*s/8; linarith⟩
  let liftShell (z : U false) : dyadicOpen s :=
    ⟨z.val.val, z.property, mem_ball_zero_iff.mp z.val.property⟩
  have hlift : ContMDiff 𝓘₄ 𝓘₄ ∞ liftShell := by
    apply (ContMDiff.subtypeVal_comp_iff _ liftShell).mp
    exact (contMDiff_subtype_val (U := B) (I := 𝓘₄)).comp
      (contMDiff_subtype_val (U := U false))
  have hdlift (z : U false) :
      mfderiv 𝓘₄ 𝓘₄ liftShell z = ContinuousLinearMap.id ℝ PoleModel := by
    rw [← DifferentialGeometry.mfderiv_subtypeVal_comp liftShell z]
    change mfderiv 𝓘₄ 𝓘₄ ((Subtype.val : B → PoleModel) ∘ (Subtype.val : U false → B)) z = _
    rw [mfderiv_comp z ((hasMFDerivAt_subtype_val (I := 𝓘₄) B _).mdifferentiableAt)
      ((hasMFDerivAt_subtype_val (I := 𝓘₄) (U false) _).mdifferentiableAt),
      mfderiv_subtype_val, mfderiv_subtype_val]
    rfl
  let L := constantEulerPrimitive F₀
  let pieces : ∀ i, DifferentialForm 𝓘₄ (U i) 1
    | true => restrictSmoothForm (U true) (restrictSmoothForm B L)
    | false => G.pullback liftShell hlift
  have hInner (z : U true) : pieces true z = L z.val.val := by
    change restrictSmoothForm (U true) (restrictSmoothForm B L) z = _
    rw [restrictSmoothForm_apply, restrictSmoothForm_apply]
  have hOuter (z : U false) : pieces false z = G (liftShell z) := by
    change G.pullback liftShell hlift z = _
    rw [DifferentialForm.pullback_apply, hdlift]
    rfl
  obtain ⟨A, hA⟩ := exists_smoothForm_of_open_cover U hcover pieces (by
    intro i j z
    cases i <;> cases j
    · rfl
    · rw [hOuter, hInner]
      let x : U false := ⟨z.val, z.property.1⟩
      change G (liftShell x) = L z.val.val
      have hx : ‖(liftShell x).val‖ < 9*s/8 := z.property.2
      exact hGi (liftShell x) hx
    · rw [hInner, hOuter]
      let x : U false := ⟨z.val, z.property.2⟩
      change L z.val.val = G (liftShell x)
      have hx : ‖(liftShell x).val‖ < 9*s/8 := z.property.1
      exact (hGi (liftShell x) hx).symm
    · rfl)
  have hloc (i : Bool) (z : U i) : A z.val = pieces i z :=
    (restrictSmoothForm_apply _ _ _).symm.trans (hA i z)
  have hd (i : Bool) (z : U i) : A.exteriorDerivative z.val = (pieces i).exteriorDerivative z := by
    have heq : restrictSmoothForm (U i) A = pieces i :=
      ContMDiffSection.ext (hA i)
    rw [← heq, restriction_d_apply]
  refine ⟨⟨A, ?_, ?_⟩, ?_⟩
  · intro z
    obtain ⟨i, hi⟩ := hcover z
    rw [show A.exteriorDerivative z = (pieces i).exteriorDerivative ⟨z, hi⟩ from hd i ⟨z, hi⟩]
    cases i
    · change 0 < orientedSquare ((G.pullback liftShell hlift).exteriorDerivative ⟨z, hi⟩)
      rw [← DifferentialForm.exteriorDerivative_pullback, DifferentialForm.pullback_apply, hdlift]
      exact hG _
    · change 0 < orientedSquare
        ((restrictSmoothForm (U true) (restrictSmoothForm B L)).exteriorDerivative ⟨z, hi⟩)
      rw [restriction_d_apply, restriction_d_apply]
      change 0 < orientedSquare ((constantEulerPrimitive F₀).exteriorDerivative z.val)
      rw [constantEulerPrimitive_curvature]
      exact h₀
  · intro z hz
    have hz' : z ∈ U false := by change s < ‖z.val‖; linarith
    rw [show A z = pieces false ⟨z, hz'⟩ from hloc false ⟨z, hz'⟩, hOuter]
    exact hGo _ hz
  · intro z hz
    exact (hloc true ⟨z, hz⟩).trans (hInner ⟨z, hz⟩)

/-- The actual dyadic data give a positive Cartesian cap through the center, with
the same exterior on the outer band and the Euler primitive on the inner ball. -/
theorem exists_dyadicCoordinateCap (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2*s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (h₀ : 0 < orientedSquare F₀) {ε : ℝ}
    (hstrict : (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀)
    (hfull : ∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
      s ≤ ‖z‖ → ‖z‖ ≤ 2*s → ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε)
    (a : DifferentialForm 𝓘₄ (dyadicOpen s) 1)
    (hda : a.exteriorDerivative = (C.dyadicExteriorPrimitive hs hball E).exteriorDerivative -
      (restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)).exteriorDerivative)
    (ha : ∀ x : dyadicOpen s, ‖a x‖ ≤ Real.pi * s * ε) :
    ∃ cap : DyadicCartesianCap C hs hball E,
      ∀ x : dyadicCapBall s, ‖x.val‖ < 9*s/8 → cap.form x = constantEulerPrimitive F₀ x.val := by
  have hΩ (x : dyadicOpen s) :
      ‖dyadicFormCurvature (C.dyadicExteriorPrimitive hs hball E) x - F₀‖ ≤ ε := by
    have hz : x.val ∈ C.chart.chart.target :=
      (hball (mem_closedBall_zero_iff.mpr x.property.2.le)).1
    have hn : x.val ≠ 0 := norm_pos_iff.mp (hs.trans x.property.1)
    rw [dyadicFormCurvature, C.dyadicExteriorPrimitive_curvature_apply hs hball E x,
      C.exteriorCoordinateCurvature_apply E hz hn]
    exact hfull _ hz hn x.property.1.le x.property.2.le
  obtain ⟨G, hG, hGi, hGo⟩ :=
    C.exists_dyadicCutoffPrimitive hs hball E F₀ h₀ hstrict hΩ a hda ha
  exact C.exists_dyadicCoordinateCap_of_annulus hs hball E F₀ h₀ G hG hGi hGo

end OrdinaryCut
end SmoothPoincare.QAF
