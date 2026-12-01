import SmoothPoincare.QAF.RoundComass
import SmoothPoincare.QAF.SpinHomotopyIntegral
import SmoothPoincare.QAF.SphereRotationAverage
import SmoothPoincare.QAF.SphereAmbientRestriction
import SmoothPoincare.MasterTwo.TrianglePullback

/-! # A bounded primitive on every positive-radius round three-sphere
For Edward B. Baker III, 1 December 2026, with OpenAI Codex. The physical
sphere is parametrized by its angular variable under `roundSphereParam`.
The comass uses the derivative of this embedding in every tangent slot.
-/

noncomputable section
open DifferentialGeometry Manifold Metric Set SmoothPoincare.MasterTwo
open scoped Quaternion Manifold ContDiff
namespace SmoothPoincare.QAF

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘ℍ" => 𝓘(ℝ, ℍ)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

set_option backward.isDefEq.respectTransparency false

private abbrev radialLift {k : ℕ} (β : DifferentialForm 𝓘₃ RoundLink k) :=
  coordinatePullback β quatDirection

private theorem radialLift_smooth {k : ℕ} (β : DifferentialForm 𝓘₃ RoundLink k) :
    ContDiffOn ℝ ∞ (radialLift β) RoundRotation.offZero :=
  fun _ hx => ((coordinatePullback_germ β isClosed_singleton.isOpen_compl
    quatDirection_contMDiffOn hx).1).contDiffWithinAt

private theorem radialLift_closed {β : DifferentialForm 𝓘₃ RoundLink 2}
    (hc : β.exteriorDerivative = 0) (x : ℍ) (hx : x ∈ RoundRotation.offZero) :
    extDeriv (radialLift β) x = 0 := by
  rw [(coordinatePullback_germ β isClosed_singleton.isOpen_compl quatDirection_contMDiffOn hx).2, hc]
  rfl

private theorem primitive_lift_derivative {β : DifferentialForm 𝓘₃ RoundLink 2}
    (hc : β.exteriorDerivative = 0) {x : ℍ} (hx : x ≠ 0) :
    extDeriv (RoundRotation.primitive (radialLift β)) x = radialLift β x := by
  let B := radialLift β
  have hB := radialLift_smooth β
  rw [RoundRotation.primitive_derivative hB (radialLift_closed hc) hx,
    RoundRotation.endpointAverage_eq_zero_of_evaluation B _ hx
      (RoundRotation.horizontal_one_eval hB hx), sub_zero]

private theorem radialLift_unit_bound {s C : ℝ} (hs : 0 < s)
    {β : DifferentialForm 𝓘₃ RoundLink 2} (hC : C ∈ roundBounds s β)
    (y : ℍ) (hy : ‖y‖ = 1) (u v : ℍ) :
    |radialLift β y ![u,v]| ≤ (C * s^2) * ‖u‖ * ‖v‖ := by
  let D := mfderiv 𝓘ℍ 𝓘₃ quatDirection y
  let n := quatDirection y
  let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
  have hvec : D ∘ ![u,v] = ![D u,D v] := by funext i; fin_cases i <;> rfl
  change |β n (D ∘ ![u,v])| ≤ _
  rw [hvec]
  have h := hC.2 n ![D u,D v]
  simp only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, roundLength_eq hs.le] at h
  have hu : ‖J (D u)‖ ≤ ‖u‖ := quatDirection_mfderiv_norm_le hy u
  have hv : ‖J (D v)‖ ≤ ‖v‖ := quatDirection_mfderiv_norm_le hy v
  refine h.trans ?_
  calc C * (s * ‖J (D u)‖ * (s * ‖J (D v)‖)) ≤ C * (s * ‖u‖ * (s * ‖v‖)) := by
         exact mul_le_mul_of_nonneg_left (mul_le_mul
           (mul_le_mul_of_nonneg_left hu hs.le) (mul_le_mul_of_nonneg_left hv hs.le)
           (mul_nonneg hs.le (norm_nonneg _)) (mul_nonneg hs.le (norm_nonneg _))) hC.1
       _ = _ := by ring

/-- For each supplied physical comass bound, the primitive produced on that
same sphere has the bound π s C. -/
theorem exists_roundSphere_primitive_of_bound {s C : ℝ} (hs : 0 < s)
    (β : DifferentialForm 𝓘₃ RoundLink 2) (hc : β.exteriorDerivative = 0)
    (hC : C ∈ roundBounds s β) :
    ∃ a : DifferentialForm 𝓘₃ RoundLink 1, a.exteriorDerivative = β ∧
      Real.pi * s * C ∈ roundBounds s a := by
  let B := radialLift β
  let A := RoundRotation.primitive B
  have hA := RoundRotation.primitive_smooth (radialLift_smooth β)
  refine ⟨sphereAmbientRestriction A hA, ?_, mul_nonneg (mul_nonneg Real.pi_pos.le hs.le) hC.1, ?_⟩
  · apply sphereAmbientRestriction_exteriorDerivative_eq_of_unit
    intro x hx
    exact primitive_lift_derivative hc (norm_ne_zero_iff.mp (hx.trans_ne one_ne_zero))
  · intro n v
    let J := mfderiv 𝓘₃ 𝓘ℍ quatInclusion n
    have hn : ‖quatInclusion n‖ = 1 := by
      change ‖Quaternion.linearIsometryEquivTuple.symm n.val‖ = 1
      rw [LinearIsometryEquiv.norm_map, mem_sphere_zero_iff_norm.mp n.property]
    have h := RoundRotation.primitive_bound (radialLift_smooth β) (mul_nonneg hC.1 (sq_nonneg s))
      (radialLift_unit_bound hs hC) hn (J (v 0))
    have hv : v = ![v 0] := by funext i; fin_cases i; rfl
    rw [hv, Fin.prod_univ_one, Matrix.cons_val_zero, roundLength_eq hs.le]
    rw [sphereAmbientRestriction_apply]
    change |A (quatInclusion n) ![J (v 0)]| ≤ _
    dsimp only [J] at h
    rw [quatInclusion_mfderiv_norm] at h
    exact h.trans_eq (by ring)

/-- Every smooth form on the physical compact sphere has finite uniform comass. -/
theorem roundBounds_nonempty {k : ℕ} {s : ℝ} (hs : 0 < s)
    (β : DifferentialForm 𝓘₃ RoundLink k) : (roundBounds s β).Nonempty := by
  have hunit : sphere (0 : ℍ) 1 ⊆ RoundRotation.offZero :=
    fun x hx => norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp hx).trans_ne one_ne_zero)
  obtain ⟨K,hK⟩ := (isCompact_sphere (0 : ℍ) 1).exists_bound_of_continuousOn
    ((radialLift_smooth β).continuousOn.mono hunit)
  let C := max 0 K
  have hC : 0 ≤ C := le_max_left _ _
  refine ⟨C / s^k, div_nonneg hC (pow_nonneg hs.le _), ?_⟩
  intro n v
  let J := mfderiv 𝓘₃ 𝓘ℍ quatInclusion n
  have heq : radialLift β (quatInclusion n) (fun i => J (v i)) = β n v := by
    change β (quatDirection (quatInclusion n)) (fun i =>
      mfderiv 𝓘ℍ 𝓘₃ quatDirection (quatInclusion n) (J (v i))) = β n v
    simp only [J, quatDirection_quatInclusion_mfderiv]
    exact congrArg (fun m : RoundLink => (β m : EuclideanSpace ℝ (Fin 3) [⋀^Fin k]→L[ℝ] ℝ) v)
      (quatDirection_quatInclusion n)
  have h := (radialLift β (quatInclusion n)).le_opNorm (fun i => J (v i))
  rw [heq, Real.norm_eq_abs] at h
  have hk := (hK (quatInclusion n) (mem_sphere_zero_iff_norm.mpr (quatInclusion_norm n))).trans (le_max_right 0 K)
  refine h.trans ((mul_le_mul_of_nonneg_right hk (Finset.prod_nonneg fun _ _ => norm_nonneg _)).trans_eq ?_)
  simp only [roundLength_eq hs.le, J, quatInclusion_mfderiv_norm, Finset.prod_mul_distrib,
    Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← mul_assoc]
  field_simp
  exact mul_comm _ _

/-- Every smooth closed real two-form on the round sphere of radius s has a
smooth primitive with physical uniform comass at most π s times its own. -/
theorem exists_roundSphere_primitive_le_pi_mul {s : ℝ} (hs : 0 < s)
    (β : DifferentialForm 𝓘₃ RoundLink 2) (hc : β.exteriorDerivative = 0) :
    ∃ a : DifferentialForm 𝓘₃ RoundLink 1, a.exteriorDerivative = β ∧
      roundComass s a ≤ Real.pi * s * roundComass s β := by
  obtain ⟨a,ha,hbound⟩ := exists_roundSphere_primitive_of_bound hs β hc
    (roundComass_isLeast (roundBounds_nonempty hs β)).1
  exact ⟨a,ha,roundComass_le_of_bound hbound⟩

end SmoothPoincare.QAF
