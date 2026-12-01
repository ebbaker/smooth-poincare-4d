import SmoothPoincare.QAF.SingleSphereFilling

/-! # The normalized angular error and its controlled primitive on one given cut

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/
noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold
namespace SmoothPoincare.QAF
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

def pinchError (b : DifferentialForm 𝓘₃ RoundLink 2) (c s : ℝ) : DifferentialForm 𝓘₃ RoundLink 2 :=
  (c*s^2)⁻¹ • b - hopfAlpha.exteriorDerivative

theorem pinchError_closed {b : DifferentialForm 𝓘₃ RoundLink 2} (hb : b.exteriorDerivative = 0) (c s : ℝ) :
    (pinchError b c s).exteriorDerivative = 0 := by
  change DifferentialForm.exteriorDerivativeLinearMap 2 (_ - _) = 0
  rw [map_sub]
  change ((c*s^2)⁻¹ • b).exteriorDerivative - hopfAlpha.exteriorDerivative.exteriorDerivative = 0
  rw [DifferentialForm.exteriorDerivative_smul, hb, smul_zero, DifferentialForm.exteriorDerivative_sq, sub_zero]

theorem pinchError_bound_of_comass {D : DifferentialForm 𝓘₃ RoundLink 2}
    (h : roundComass 1 D ≤ 1/10) : (1/10 : ℝ) ∈ roundBounds 1 D := by
  have hmin := (roundComass_isLeast (roundBounds_nonempty (by norm_num : (0:ℝ)<1) D)).1
  refine ⟨by norm_num,fun n v => (hmin.2 n v).trans (mul_le_mul_of_nonneg_right h ?_)⟩
  exact Finset.prod_nonneg (fun i _ => norm_nonneg _)

theorem exists_pinchErrorPrimitive {b : DifferentialForm 𝓘₃ RoundLink 2} {c s : ℝ}
    (hb : b.exteriorDerivative = 0) (hbound : (1/10 : ℝ) ∈ roundBounds 1 (pinchError b c s)) :
    ∃ η : DifferentialForm 𝓘₃ RoundLink 1, η.exteriorDerivative = pinchError b c s ∧
      Real.pi/10 ∈ roundBounds 1 η := by
  obtain ⟨η,hη,hπ⟩ := exists_roundSphere_primitive_of_bound (by norm_num : (0:ℝ)<1) _
    (pinchError_closed hb c s) hbound
  exact ⟨η,hη,by convert hπ using 1; ring⟩

namespace OrdinaryCut
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

/-- The earlier componentwise comass test supplies the same normalized error
bound, including the full free disk and both tangent slots. -/
theorem pinchError_bound_of_wholeTracePinch (C : OrdinaryCut T q) {c s : ℝ}
    (hs : 0 < s) (hb : closedBall 0 (2*s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (h : C.WholeTracePinch hs hb E c) :
    (1/10 : ℝ) ∈ roundBounds 1 (pinchError (C.wholeTrace hs hb E) c s) := by
  refine ⟨by norm_num,?_⟩
  intro n v
  have hv : v = ![v 0,v 1] := by funext i; fin_cases i <;> rfl
  rw [hv]
  have heq : pinchError (C.wholeTrace hs hb E) c s n ![v 0,v 1] =
      C.traceError hs hb E c n (v 0) (v 1) := by
    let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
    change (c*s^2)⁻¹ * C.wholeTrace hs hb E n ![v 0,v 1] +
      (-1 : ℝ) * hopfAlpha.exteriorDerivative n ![v 0,v 1] = _
    rw [hopfAlpha_curvature]
    change _ + -1 * hopfSigma (J ∘ ![v 0,v 1]) = _
    rw [show J ∘ ![v 0,v 1] = ![J (v 0),J (v 1)] by funext i; fin_cases i <;> rfl,hopfSigma_apply]
    change (c*s^2)⁻¹ * _ + -1 * _ = _ / (c*s^2) -
      (J (v 0) 0*J (v 1) 1-J (v 0) 1*J (v 1) 0+(J (v 0) 2*J (v 1) 3-J (v 0) 3*J (v 1) 2))
    rw [div_eq_inv_mul]
    ring
  rw [heq]
  simp only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, roundLength_eq zero_le_one, one_mul]
  simpa only [mul_assoc] using h.2 n (v 0) (v 1)

end OrdinaryCut
end SmoothPoincare.QAF
