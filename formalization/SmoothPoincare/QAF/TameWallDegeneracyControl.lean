import SmoothPoincare.QAF.TameMovingPrimitive
import SmoothPoincare.QAF.RoundHelicityVolume
import SmoothPoincare.QAF.TameWallPlanes

/-! # Strict interior taming with zero action on a wall atom

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
This unit-ball control isolates the strict wall hypothesis of TAM E30.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory Metric SmoothPoincare.MasterTwo
open scoped ContDiff RealInnerProductSpace

namespace SmoothPoincare.QAF.TameOrthogonalComplex

local notation "V" => PoleModel
local notation "One" => V [⋀^Fin 1]→L[ℝ] ℝ

/-- The primitive is the radial Liouville form times \(1-\|x\|^2/2\). -/
def wallDegeneratePrimitive (j : TameOrthogonalComplex) (x : V) : One :=
  ((2 - ‖x‖ ^ 2) / 4 : ℝ) • j.radialMap (ContinuousLinearMap.id ℝ V) x

theorem wallDegeneratePrimitive_smooth (j : TameOrthogonalComplex) :
    ContDiff ℝ ∞ j.wallDegeneratePrimitive :=
  ((contDiff_const.sub (contDiff_id.norm_sq (𝕜 := ℝ))).div_const _).smul
    (j.radialMap _).contDiff

theorem wallDegeneratePrimitive_smooth_curvature (j : TameOrthogonalComplex) :
    ContDiff ℝ ∞ (extDeriv j.wallDegeneratePrimitive) :=
  contDiffOn_univ.mp <| DifferentialForm.contDiffOn_extDeriv_infty _
    j.wallDegeneratePrimitive_smooth.contDiffOn isOpen_univ

theorem wallDegeneratePrimitive_closed (j : TameOrthogonalComplex) (x : V) :
    extDeriv (extDeriv j.wallDegeneratePrimitive) x = 0 :=
  extDeriv_extDeriv_apply j.wallDegeneratePrimitive_smooth.contDiffAt (by simp)

theorem wallDegeneratePrimitive_integrable (j : TameOrthogonalComplex) :
    IntegrableOn (extDeriv j.wallDegeneratePrimitive) (closedBall 0 1) :=
  j.wallDegeneratePrimitive_smooth_curvature.continuous.continuousOn.integrableOn_compact
    (isCompact_closedBall ..)

/-- The actual unhalved curvature-square measure of the control is finite
on the entire closed unit ball. -/
theorem wallDegeneratePrimitive_closedBall_squareMass_lt_top (j : TameOrthogonalComplex) :
    cartesianCurvatureSquareMeasure j.wallDegeneratePrimitive (closedBall 0 1) < ⊤ := by
  let F := extDeriv j.wallDegeneratePrimitive
  let Q := cartesianCurvatureSquareDensity j.wallDegeneratePrimitive
  have hF : Continuous F := j.wallDegeneratePrimitive_smooth_curvature.continuous
  have hQ : Continuous Q := by
    change Continuous (fun x => (F x ∧[ℝ] F x) (EuclideanSpace.basisFun (Fin 4) ℝ))
    simp only [← wedge_productL_apply]
    fun_prop
  have hQi : IntegrableOn Q (closedBall (0 : V) 1) volume :=
    hQ.continuousOn.integrableOn_compact (isCompact_closedBall (0 : V) 1)
  have hfinite : (∫⁻ x in closedBall (0 : V) 1, ENNReal.ofReal ‖Q x‖) < ⊤ :=
    (hasFiniteIntegral_iff_norm Q).mp hQi.hasFiniteIntegral
  rw [cartesianCurvatureSquareMeasure, withDensity_apply _ measurableSet_closedBall]
  exact lt_of_le_of_lt (lintegral_mono fun x => ENNReal.ofReal_le_ofReal (le_abs_self (Q x))) hfinite

/-- In particular the finite square-mass hypothesis holds on the punctured unit ball. -/
theorem wallDegeneratePrimitive_squareMass_lt_top (j : TameOrthogonalComplex) :
    cartesianCurvatureSquareMeasure j.wallDegeneratePrimitive (roundShell 0 1) < ⊤ :=
  lt_of_le_of_lt (measure_mono fun _ hx => mem_closedBall_zero_iff.mpr hx.2.le)
    j.wallDegeneratePrimitive_closedBall_squareMass_lt_top

theorem wallDegeneratePrimitive_extDeriv (j : TameOrthogonalComplex) (x u v : V) :
    extDeriv j.wallDegeneratePrimitive x ![u, v] =
      (1 - ‖x‖^2 / 2) * ⟪j.I u, v⟫ -
        (⟪x, u⟫ * ⟪j.I x, v⟫ - ⟪x, v⟫ * ⟪j.I x, u⟫) / 2 := by
  let f (z : V) := (2 - ‖z‖ ^ 2) / 4
  have hf := (((hasFDerivAt_id x).norm_sq.const_sub (2 : ℝ)).const_mul (1 / 4 : ℝ))
  have hff : HasFDerivAt f ((1 / 4 : ℝ) • (-((2 : ℕ) • innerSL ℝ x) : V →L[ℝ] ℝ)) x := by
    simpa only [f, div_eq_mul_inv, mul_comm, one_mul, id_eq, ContinuousLinearMap.comp_id] using hf
  have heq : j.wallDegeneratePrimitive =
      fun z => f z • j.radialMap (ContinuousLinearMap.id ℝ V) ((ContinuousLinearMap.id ℝ V) (z - 0)) := by
    funext z
    rw [sub_zero]
    rfl
  rw [heq, j.extDeriv_scalar_radial _ 0 x u v f hff.differentiableAt, hff.fderiv]
  simp only [f, ContinuousLinearMap.id_apply, sub_zero, _root_.smul_apply,
    _root_.neg_apply, two_nsmul, _root_.add_apply, smul_eq_mul, innerSL_apply_apply]
  ring

theorem wallDegeneratePrimitive_complexLine (j : TameOrthogonalComplex) (x v : V) :
    extDeriv j.wallDegeneratePrimitive x ![v, j.I v] =
      (1 - ‖x‖^2 / 2) * ‖v‖^2 - (⟪x, v⟫^2 + ⟪j.I x, v⟫^2) / 2 := by
  rw [j.wallDegeneratePrimitive_extDeriv, j.orth, j.orth, j.skew, real_inner_self_eq_norm_sq]
  ring

/-- The model curvature is Hermitian for the constant complex structure. -/
theorem wallDegeneratePrimitive_invariant (j : TameOrthogonalComplex) (x u v : V) :
    extDeriv j.wallDegeneratePrimitive x ![j.I u, j.I v] =
      extDeriv j.wallDegeneratePrimitive x ![u, v] := by
  rw [j.wallDegeneratePrimitive_extDeriv, j.wallDegeneratePrimitive_extDeriv, j.sq,
    inner_neg_left, j.skew u v, j.skew x u, j.skew x v, j.orth, j.orth]
  ring

theorem wallDegeneratePrimitive_tames_inside (j : TameOrthogonalComplex) {x v : V}
    (hx : ‖x‖ < 1) (hv : v ≠ 0) :
    0 < extDeriv j.wallDegeneratePrimitive x ![v, j.I v] := by
  have h := j.transverse_nonneg x v
  rw [transverse, real_inner_self_eq_norm_sq] at h
  have hp : 0 < (1 - ‖x‖^2) * ‖v‖^2 :=
    mul_pos (by nlinarith [norm_nonneg x]) (sq_pos_of_pos (norm_pos_iff.mpr hv))
  rw [j.wallDegeneratePrimitive_complexLine]
  linarith only [h, hp]

theorem wallDegeneratePrimitive_zero_radial (j : TameOrthogonalComplex) {x : V}
    (hx : ‖x‖ = 1) :
    extDeriv j.wallDegeneratePrimitive x ![x, j.I x] = 0 := by
  have hi : ⟪j.I x, x⟫ = 0 := (real_inner_comm _ _).trans (j.self_skew x)
  rw [j.wallDegeneratePrimitive_complexLine, real_inner_self_eq_norm_sq, hi, hx]
  norm_num

/-- The original test geometry uses the constant complex structure and its
positive Euclidean reference, evaluated as the curvature at the centre. -/
def wallDegenerateGeometry (j : TameOrthogonalComplex) : TameWallGeometry where
  radius := 1
  radius_pos := zero_lt_one
  J := fun _ => j.I
  continuousOn_J := continuousOn_const
  sq_neg := fun _ _ => j.sq
  reference := extDeriv j.wallDegeneratePrimitive 0
  reference_pos := fun _ _ v hv => by
    rw [j.wallDegeneratePrimitive_complexLine]
    simpa using sq_pos_of_pos (norm_pos_iff.mpr hv)

/-- A radial complex line at the wall gives a genuine normalized test of zero
action for this smooth primitive. -/
theorem wallDegeneratePrimitive_wallPointMass (j : TameOrthogonalComplex) {x : V}
    (hx : ‖x‖ = 1) :
    ∃ T : TameWallTest j.wallDegenerateGeometry, T.wallAction j.wallDegeneratePrimitive = 0 := by
  let q : TameWallPlane j.wallDegenerateGeometry.radius :=
    (⟨x, by change x ∈ closedBall (0 : V) 1; rw [mem_closedBall_zero_iff, hx]⟩,
     ⟨x, by rw [mem_sphere_zero_iff_norm]; exact hx⟩)
  let p := j.wallDegenerateGeometry.markPlane q
  have hp : p.point ∈ sphere 0 j.wallDegenerateGeometry.radius := by
    change x ∈ sphere (0 : V) 1
    exact mem_sphere_zero_iff_norm.mpr hx
  refine ⟨TameWallTest.wallPointMass p hp, ?_⟩
  rw [TameWallTest.wallAction, TameWallTest.evaluate_wallPointMass,
    TameWallGeometry.normalizedEvaluation_markPlane]
  change extDeriv j.wallDegeneratePrimitive x ![x, j.I x] / _ = 0
  rw [j.wallDegeneratePrimitive_zero_radial hx, zero_div]

theorem wallDegeneratePrimitive_no_uniform_positive_action (j : TameOrthogonalComplex) :
    ¬ ∃ c : ℝ, 0 < c ∧
      ∀ T : TameWallTest j.wallDegenerateGeometry, c ≤ T.wallAction j.wallDegeneratePrimitive := by
  intro ⟨c, hc, haction⟩
  have hx : ‖EuclideanSpace.single (0 : Fin 4) (1 : ℝ)‖ = 1 := by
    simp
  obtain ⟨T, hT⟩ := j.wallDegeneratePrimitive_wallPointMass hx
  exact (not_le_of_gt hc) (hT ▸ haction T)

end SmoothPoincare.QAF.TameOrthogonalComplex
