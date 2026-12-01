import Mathlib.Analysis.Normed.Algebra.QuaternionExponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Group.Integral

/-! # Bounded rotations for the round primitive
For Edward B. Baker III, 1 December 2026, with OpenAI Codex.
The two unit-quaternion factors act by left and right multiplication.
Simultaneously negating both factors preserves their action on every point.
-/

noncomputable section

open scoped Quaternion
open MeasureTheory Metric NormedSpace

namespace SmoothPoincare.QAF.RoundRotation

abbrev UnitQuat := sphere (0 : ℍ) 1

scoped instance : MeasurableSpace ℍ := borel _
scoped instance : BorelSpace ℍ := ⟨rfl⟩

private def axisI : ℍ := ⟨0, 1, 0, 0⟩

private theorem norm_axisI : ‖axisI‖ = 1 := by
  rw [norm_eq_sqrt_real_inner, Quaternion.inner_self, Quaternion.normSq_def']
  norm_num [axisI]

def angle (q : UnitQuat) : ℝ := Real.arccos (q.val.re)

private def axis (q : UnitQuat) : ℍ := by
  classical
  exact if q.val.im = 0 then axisI else ‖q.val.im‖⁻¹ • q.val.im

private theorem norm_axis (q : UnitQuat) : ‖axis q‖ = 1 := by
  unfold axis
  split_ifs with h
  · exact norm_axisI
  · rw [norm_smul, Real.norm_of_nonneg (by positivity), inv_mul_cancel₀ (norm_ne_zero_iff.mpr h)]

private theorem axis_re (q : UnitQuat) : (axis q).re = 0 := by
  unfold axis
  split_ifs <;> simp [axisI, Quaternion.re_im, smul_eq_mul]

/-- A total, Borel logarithm of the unit quaternion, including the negative real unit. -/
def spinLog (q : UnitQuat) : ℍ := angle q • axis q

theorem spinLog_re (q : UnitQuat) : (spinLog q).re = 0 := by
  simp [spinLog, axis_re]

theorem norm_spinLog (q : UnitQuat) : ‖spinLog q‖ = angle q := by
  rw [spinLog, norm_smul, norm_axis, mul_one]
  exact Real.norm_of_nonneg (Real.arccos_nonneg _)

theorem measurable_spinLog : Measurable spinLog := by
  have hr : Measurable (fun q : UnitQuat => q.val.re) := (Quaternion.continuous_re.comp continuous_subtype_val).measurable
  have hi : Measurable (fun q : UnitQuat => q.val.im) := (Quaternion.continuous_im.comp continuous_subtype_val).measurable
  exact (Real.continuous_arccos.measurable.comp hr).smul
    (Measurable.ite (hi (measurableSet_singleton 0)) measurable_const (hi.norm.inv.smul hi))

private theorem imag_norm (q : UnitQuat) :
    ‖q.val.im‖ ^ 2 = 1 - q.val.re ^ 2 := by
  have h := Quaternion.normSq_eq_norm_mul_self q.val
  rw [mem_sphere_zero_iff_norm.mp q.property, one_mul, Quaternion.normSq_def'] at h
  rw [sq, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
  simp only [Quaternion.re_im, Quaternion.imI_im, Quaternion.imJ_im, Quaternion.imK_im]
  nlinarith

theorem exp_spinLog (q : UnitQuat) : exp (spinLog q) = q.val := by
  have him := imag_norm q
  have hsin : Real.sin (angle q) = ‖q.val.im‖ := by
    rw [angle, Real.sin_arccos, ← him, Real.sqrt_sq (norm_nonneg _)]
  have hcos : Real.cos (angle q) = q.val.re := by
    apply Real.cos_arccos <;> nlinarith [sq_nonneg ‖q.val.im‖]
  rw [Quaternion.exp_of_re_eq_zero _ (spinLog_re q), norm_spinLog, hcos]
  refine Eq.trans ?_ (Quaternion.re_add_im q.val)
  apply congrArg (fun v : ℍ => (q.val.re : ℍ) + v)
  change (Real.sin (angle q) / angle q) • (angle q • axis q) = q.val.im
  by_cases ha : angle q = 0
  · have hz : q.val.im = 0 := norm_eq_zero.mp (by simpa [ha] using hsin.symm)
    simp [ha, hz]
  rw [smul_smul, div_mul_cancel₀ _ ha, hsin, axis]
  split_ifs with h
  · simp [h]
  · rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr h), one_smul]

/-- Choose the simultaneous signs before logarithms so the two angular lengths sum to at most π. -/
def shortPair (p : UnitQuat × UnitQuat) : UnitQuat × UnitQuat :=
  if angle p.1 + angle p.2 ≤ Real.pi then p else (-p.1, -p.2)

theorem measurable_shortPair : Measurable shortPair := by
  have h : Continuous angle := Real.continuous_arccos.comp
    (Quaternion.continuous_re.comp continuous_subtype_val)
  apply Measurable.ite (measurableSet_le ((h.comp continuous_fst).add
    (h.comp continuous_snd)).measurable measurable_const) measurable_id
  exact (continuous_fst.neg.prodMk continuous_snd.neg).measurable

theorem shortPair_length (p : UnitQuat × UnitQuat) :
    ‖spinLog (shortPair p).1‖ + ‖spinLog (shortPair p).2‖ ≤ Real.pi := by
  rw [norm_spinLog, norm_spinLog, shortPair]
  split_ifs with h
  · exact h
  · change Real.arccos (-p.1.val.re) + Real.arccos (-p.2.val.re) ≤ Real.pi
    simp only [Real.arccos_neg]
    unfold angle at h
    linarith

def path (L R : ℍ) (t : ℝ) (x : ℍ) : ℍ := exp (t • L) * x * exp (t • R)

theorem path_zero (L R x : ℍ) : path L R 0 x = x := by simp [path]

theorem path_one_shortPair (p : UnitQuat × UnitQuat) (x : ℍ) :
    path (spinLog (shortPair p).1) (spinLog (shortPair p).2) 1 x = p.1.val * x * p.2.val := by
  simp only [path, one_smul, exp_spinLog, shortPair]
  split_ifs <;> simp

private theorem norm_exp_pure {L : ℍ} (h : L.re = 0) (t : ℝ) : ‖exp (t • L)‖ = 1 := by
  simp [Quaternion.norm_exp, h]

theorem path_norm {L R : ℍ} (hL : L.re = 0) (hR : R.re = 0) (t : ℝ) (x : ℍ) :
    ‖path L R t x‖ = ‖x‖ := by
  simp [path, norm_mul, norm_exp_pure hL, norm_exp_pure hR]

theorem path_speed {L R : ℍ} (hL : L.re = 0) (hR : R.re = 0) (t : ℝ) (x : ℍ) :
    ‖deriv (fun u => path L R u x) t‖ ≤ (‖L‖ + ‖R‖) * ‖x‖ := by
  have hd := ((hasDerivAt_exp_smul_const L t).mul_const x).mul (hasDerivAt_exp_smul_const R t)
  change ‖deriv ((fun y => exp (y • L) * x) * fun u => exp (u • R)) t‖ ≤ _
  rw [hd.deriv]
  apply (norm_add_le _ _).trans
  simp only [norm_mul, norm_exp_pure hL, norm_exp_pure hR, mul_one, one_mul]
  exact le_of_eq (by ring)

/-- Haar probability normalized on the entire compact unit quaternion group. -/
def unitHaar : Measure UnitQuat := Measure.haarMeasure ⊤

instance : IsProbabilityMeasure unitHaar where
  measure_univ := by
    change Measure.haarMeasure _ _ = 1
    simpa only [TopologicalSpace.PositiveCompacts.coe_top] using
      (Measure.haarMeasure_self (K₀ := (⊤ : TopologicalSpace.PositiveCompacts UnitQuat)))

/-- Right Haar in the left factor and left Haar in the right factor give
invariance under precomposition of the action `x ↦ l x r`. -/
def pairHaar : Measure (UnitQuat × UnitQuat) := unitHaar.inv.prod unitHaar

instance : IsProbabilityMeasure unitHaar.inv where
  measure_univ := by simp [Measure.inv_apply]

instance : IsProbabilityMeasure pairHaar := by
  unfold pairHaar
  infer_instance

/-- Compact logarithm parameters keep the spatial derivatives under one finite measure. -/
def generators := {p : ℍ × ℍ | p.1.re = 0 ∧ p.2.re = 0 ∧ ‖p.1‖ + ‖p.2‖ ≤ Real.pi}

theorem generators_compact : IsCompact generators := by
  have hc : IsClosed generators := (isClosed_eq (Quaternion.continuous_re.comp continuous_fst)
    continuous_const).inter ((isClosed_eq (Quaternion.continuous_re.comp continuous_snd)
    continuous_const).inter (isClosed_le (continuous_fst.norm.add continuous_snd.norm) continuous_const))
  apply (isCompact_closedBall (0 : ℍ × ℍ) Real.pi).of_isClosed_subset hc
  intro p hp
  rw [mem_closedBall_zero_iff, Prod.norm_def, max_le_iff]
  exact ⟨(le_add_of_nonneg_right (norm_nonneg _)).trans hp.2.2,
    (le_add_of_nonneg_left (norm_nonneg _)).trans hp.2.2⟩

def logs (p : UnitQuat × UnitQuat) : generators :=
  ⟨(spinLog (shortPair p).1, spinLog (shortPair p).2),
    spinLog_re _, spinLog_re _, shortPair_length p⟩

theorem measurable_logs : Measurable logs :=
  ( (measurable_spinLog.comp measurable_shortPair.fst).prodMk
    (measurable_spinLog.comp measurable_shortPair.snd)).subtype_mk

def logLaw : Measure generators := pairHaar.map logs

instance : IsProbabilityMeasure logLaw := (Measure.isProbabilityMeasure_map_iff measurable_logs.aemeasurable).mpr inferInstance

end SmoothPoincare.QAF.RoundRotation
