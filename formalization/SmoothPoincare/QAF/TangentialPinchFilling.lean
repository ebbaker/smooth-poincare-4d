import SmoothPoincare.QAF.PinchCapDensity
import SmoothPoincare.QAF.PinchErrorPrimitive

/-! # A marked filling from a single tangentially pinched sphere

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
QAF-F10-E05, pinned R01–R09, `thm:cut`.
-/
noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold
namespace SmoothPoincare.QAF
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

/-- The pre-Moser cap for a closed measured angular two-form has signed density
strictly above c²/14 over the whole chart, literal model germ and the full cut trace. -/
theorem exists_preliminaryPinchCap {s c : ℝ} (hs : 0 < s) (hc : 0 < c)
    (b : DifferentialForm 𝓘₃ RoundLink 2) (hb : b.exteriorDerivative = 0)
    (hbound : (1/10 : ℝ) ∈ roundBounds 1 (pinchError b c s)) :
    ∃ (A : PoleModel → OneForm) (hA : ContDiff ℝ ∞ A),
      (∀ x, c^2/14 < orientedSquare (extDeriv A x)) ∧
      (∀ x, ‖x‖ < s*Real.exp (-5) → A x = c • constantEulerPrimitive hopfSigma x) ∧
      extDeriv A 0 = c • hopfSigma ∧
      (compactHodgeEuclideanForm A hA).exteriorDerivative.pullback (shellSphereParameter s)
        (shellSphereParameter_smooth s) = b := by
  obtain ⟨η,hd,hη⟩ := exists_pinchErrorPrimitive hb hbound
  let A := pinchRadialCapCoefficients hopfSigma η pinchRamp c s
  let hA := pinchRadialCapCoefficients_smooth hopfSigma η pinchRamp_contDiff hs pinchRamp_inner c
  let Ac := pinchRadialCap hopfSigma η pinchRamp pinchRamp_contDiff hs pinchRamp_inner c
  have hcurv (x : PoleModel) : Ac.exteriorDerivative x = extDeriv A x :=
    pinchRadialCap_curvature_coefficients _ _ _ _ _ _ _ _
  have hD : (1/10 : ℝ) ∈ roundBounds 1 η.exteriorDerivative := hd ▸ hbound
  refine ⟨A,hA,fun x => (pinchRadialCap_density_gt η hη hD hs hc x).trans_eq (congrArg orientedSquare (hcurv x)),
    fun x hx => pinchRadialCapCoefficients_center hopfSigma η pinchRamp pinchRamp_inner c hs hx,?_,?_⟩
  · rw [← hcurv]
    exact pinchRadialCap_curvature_center hopfSigma η pinchRamp pinchRamp_contDiff hs pinchRamp_inner c (by simpa using mul_pos hs (Real.exp_pos (-5)))
  · change Ac.exteriorDerivative.pullback _ _ = b
    rw [show Ac.exteriorDerivative.pullback _ _ = (c*s^2) • (shellSphereConstantTrace 1 hopfSigma + η.exteriorDerivative)
      from pinchRadialCap_curvature_trace _ _ _ _ _ _ (pinchRamp_outer 0 (by norm_num)) c]
    rw [← pinchEulerTrace_curvature, pinchEulerTrace_hopf, hd, pinchError, add_sub_cancel,
      smul_smul, mul_inv_cancel₀ (mul_ne_zero hc.ne' (pow_ne_zero _ hs.ne')),one_smul]

namespace OrdinaryCut
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

/-- Inclusive unit-angular comass criterion for the actual same marked exterior.
The closed measured ball is enough to define this trace. -/
theorem exists_positiveFilling_of_tangentialPinch (C : OrdinaryCut T q) {s c : ℝ}
    (hs : 0 < s) (hc : 0 < c) (hb : closedBall 0 s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q))
    (hpinch : roundComass 1 (pinchError (C.singleSphereTrace hs hb E) c s) ≤ 1/10) :
    C.HasEulerGermFilling s E c := by
  obtain ⟨A,hA,hpos,hi,_,ht⟩ := exists_preliminaryPinchCap hs hc (C.singleSphereTrace hs hb E)
    (DifferentialForm.exteriorDerivative_sq _) (pinchError_bound_of_comass hpinch)
  exact C.hasEulerGermFilling_of_preliminary hs hb E A hA
    (fun x => lt_trans (by positivity) (hpos x)) (mul_pos hs (Real.exp_pos _)) hi ht

/-- Apply the same theorem directly to the earlier two-slot whole-trace measurement. -/
theorem hasEulerGermFilling_of_wholeTracePinch (C : OrdinaryCut T q) {s c : ℝ}
    (hs : 0 < s) (hb : closedBall 0 (2*s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (hpinch : C.WholeTracePinch hs hb E c) :
    C.HasEulerGermFilling s E c := by
  apply C.exists_positiveFilling_of_tangentialPinch hs hpinch.1 ((closedBall_subset_closedBall (by linarith)).trans hb) E
  rw [C.singleSphereTrace_eq_wholeTrace hs hb E]
  exact roundComass_le_of_bound (C.pinchError_bound_of_wholeTracePinch hs hb E hpinch)

/-- Prescribe the disk and scale, then measure the disk and complement on the
same exterior. The geometric selection of that exterior remains a separate task. -/
theorem hasEulerGermFilling_of_diskBound (C : OrdinaryCut T q) (D : Set RoundLink)
    {s c : ℝ} (hs : 0 < s) (hb : closedBall 0 (2*s) ⊆ C.freeChart) (hc : 0 < c)
    (E : MarkedPrimitive T (twicePunctured p q))
    (hoff : ∀ n ∉ D, ∀ u v, C.traceError hs hb E c n u v = 0)
    (hdisk : ∀ n ∈ D, C.TracePinchAt hs hb E c n) : C.HasEulerGermFilling s E c :=
  C.hasEulerGermFilling_of_wholeTracePinch hs hb E (C.wholeTracePinch_of_disk_bound hs hb D hc E hoff hdisk)

end OrdinaryCut
end SmoothPoincare.QAF
