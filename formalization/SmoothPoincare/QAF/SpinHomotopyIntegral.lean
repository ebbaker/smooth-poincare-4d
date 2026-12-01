import SmoothPoincare.QAF.RotationSweep
import SmoothPoincare.QAF.SphereParameterIntegral
import SmoothPoincare.QAF.SphereHomotopy

/-! # The averaged rotation homotopy on the punctured quaternionic model
For Edward B. Baker III on 1 December 2026, with OpenAI Codex.
The bounded Borel choice is pushed forward to its compact generator space.
All spatial differentiations take place there before integrating in time.
-/

noncomputable section
open MeasureTheory Set ContinuousAlternatingMap
open scoped Quaternion ContDiff
attribute [local instance] MeasureTheory.Measure.Subtype.measureSpace

namespace SmoothPoincare.QAF.RoundRotation

set_option backward.isDefEq.respectTransparency false

private local instance : CompactSpace generators := isCompact_iff_compactSpace.mp generators_compact
private local instance : IsProbabilityMeasure (volume : Measure (Icc (0 : ℝ) 1)) where
  measure_univ := by rw [Measure.Subtype.volume_univ measurableSet_Icc.nullMeasurableSet, Real.volume_Icc]; norm_num

def averagedSweep (B : ℍ → Alt ℍ 2) := averageModelForm logLaw (sweepForm B)

private theorem domain_open : IsOpen cylinderDomain := isClosed_singleton.isOpen_compl.prod isOpen_univ

theorem averagedSweep_smooth {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero) :
    ContDiffOn ℝ ∞ (averagedSweep B) cylinderDomain :=
  contDiffOn_averageModelForm generators_compact logLaw domain_open (domain_open.prod isOpen_univ)
    (prod_mono_right (subset_univ _)) (sweepForm_smooth hB)

theorem averagedSweep_closed {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero)
    (hc : ∀ x ∈ offZero, extDeriv B x = 0) (z : Cylinder) (hz : z ∈ cylinderDomain) :
    extDeriv (averagedSweep B) z = 0 :=
  extDeriv_averageModelForm_eq_zero generators_compact logLaw domain_open (domain_open.prod isOpen_univ)
    (prod_mono_right (subset_univ _)) (sweepForm_smooth hB)
    (fun y hy g => sweepForm_closed hB hc g.val y hy) hz

private theorem sweepSlice_continuous {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero)
    {z : Cylinder} (hz : z ∈ cylinderDomain) :
    Continuous (fun g : generators => sweepForm B (z,g.val)) := by
  rw [← continuousOn_univ]
  exact (sweepForm_smooth hB).continuousOn.comp
    (continuousOn_const.prodMk continuous_subtype_val.continuousOn) (fun _ _ => ⟨hz,trivial⟩)

theorem averagedSweep_eval {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero)
    {z : Cylinder} (hz : z ∈ cylinderDomain) (v : Fin 2 → Cylinder) :
    averagedSweep B z v = ∫ g : generators, sweepForm B (z,g.val) v ∂logLaw := by
  let ev := ContinuousAlternatingMap.apply ℝ Cylinder ℝ v
  have hi : Integrable (fun g : generators => sweepForm B (z,g.val)) logLaw :=
    integrableOn_univ.mp ((sweepSlice_continuous hB hz).continuousOn.integrableOn_compact isCompact_univ)
  exact (ev.integral_comp_comm hi).symm

private theorem horiz_eval (A : Alt Cylinder 2) (v : Fin 2 → ℍ) :
    cylinderHorizontal A v = A (fun i => (v i,0)) := rfl

private theorem horiz_sweep (B : ℍ → Alt ℍ 2) (g : Parameters) (x : ℍ) (t : ℝ) (v : Fin 2 → ℍ) :
    sweepForm B ((x,t),g) (fun i => (v i,0)) =
    B (path g.1 g.2 t x) (fun i => path g.1 g.2 t (v i)) := by
  change B _ (fun i => sweepD ((x,t),g) (v i,0)) = _
  simp only [sweepD_space]
  rfl

theorem horizontal_zero {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero)
    {x : ℍ} (hx : x ≠ 0) : cylinderHorizontal (averagedSweep B (x,0)) = B x := by
  ext v
  rw [horiz_eval, averagedSweep_eval hB (show (x,(0:ℝ)) ∈ cylinderDomain from ⟨hx,trivial⟩)]
  exact integral_eq_const (Filter.Eventually.of_forall fun g => by simp [horiz_sweep, path_zero])

theorem horizontal_one_eval {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero)
    {x : ℍ} (hx : x ≠ 0) (v : Fin 2 → ℍ) : cylinderHorizontal (averagedSweep B (x,1)) v =
      ∫ p : UnitQuat × UnitQuat, B (p.1.val*x*p.2.val)
        (fun i => p.1.val * v i * p.2.val) ∂pairHaar := by
  let f := fun g : generators => sweepForm B ((x,(1 : ℝ)),g.val) (fun i => (v i,0))
  have hz : (x,(1:ℝ)) ∈ cylinderDomain := ⟨hx,trivial⟩
  have hcont : Continuous f := (ContinuousAlternatingMap.apply ℝ Cylinder ℝ
    (fun i => (v i,0))).continuous.comp (sweepSlice_continuous hB hz)
  rw [horiz_eval, averagedSweep_eval hB hz]
  change ∫ g, f g ∂(pairHaar.map logs) = _
  rw [integral_map measurable_logs.aemeasurable hcont.aestronglyMeasurable]
  apply integral_congr_ae
  filter_upwards [] with p
  unfold f
  rw [horiz_sweep]
  simp only [logs, path_one_shortPair]

/-- Negative integral of the time contraction with the averaged pullback curvature. -/
def primitive (B : ℍ → Alt ℍ 2) : ℍ → Alt ℍ 1 :=
  (-1 : ℝ) • cylinderHomotopyIntegral (averagedSweep B)

theorem primitive_smooth {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero) :
    ContDiffOn ℝ ∞ (primitive B) offZero :=
  (contDiffOn_cylinderHomotopyIntegral isClosed_singleton.isOpen_compl
    (averagedSweep_smooth hB)).const_smul (-1 : ℝ)

theorem primitive_derivative {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero)
    (hc : ∀ x ∈ offZero, extDeriv B x = 0) {x : ℍ} (hx : x ≠ 0) :
    extDeriv (primitive B) x = B x - cylinderHorizontal (averagedSweep B (x,1)) := by
  rw [primitive, extDeriv_smul, extDeriv_cylinderHomotopyIntegral
    isClosed_singleton.isOpen_compl (averagedSweep_smooth hB) (averagedSweep_closed hB hc) hx,
    neg_one_smul, neg_sub, horizontal_zero hB hx]

theorem primitive_bound {B : ℍ → Alt ℍ 2} (hB : ContDiffOn ℝ ∞ B offZero) {C : ℝ}
    (hC : 0 ≤ C) (hbound : ∀ y : ℍ, ‖y‖ = 1 → ∀ u v : ℍ, |B y ![u,v]| ≤ C * ‖u‖ * ‖v‖)
    {x : ℍ} (hx : ‖x‖ = 1) (v : ℍ) : |primitive B x ![v]| ≤ Real.pi * C * ‖v‖ := by
  have hne : x ≠ 0 := norm_ne_zero_iff.mp (hx.trans_ne one_ne_zero)
  have ht (t : ℝ) : |contractCylinderTime (averagedSweep B (x,t)) ![v]| ≤ Real.pi * C * ‖v‖ := by
    rw [contractCylinderTime_apply, averagedSweep_eval hB (show (x,t) ∈ cylinderDomain from ⟨hne,trivial⟩)]
    simpa only [Real.norm_eq_abs, Measure.real, measure_univ, ENNReal.toReal_one, mul_one] using
      (norm_integral_le_of_norm_le_const (μ := logLaw) (Filter.Eventually.of_forall
        fun g : generators => (Real.norm_eq_abs _).trans_le (sweepForm_mixed_bound hC hbound g hx t v)))
  let f := fun t : Icc (0 : ℝ) 1 => contractCylinderTime (averagedSweep B (x,t.val))
  have hf : Continuous f := by
    apply contractCylinderTime.continuous.comp
    rw [← continuousOn_univ]
    exact (averagedSweep_smooth hB).continuousOn.comp
      (continuousOn_const.prodMk continuous_subtype_val.continuousOn) (fun _ _ => ⟨hne,trivial⟩)
  let ev := ContinuousAlternatingMap.apply ℝ ℍ ℝ ![v]
  have hi : Integrable f volume := integrableOn_univ.mp (hf.continuousOn.integrableOn_compact isCompact_univ)
  have he := ev.integral_comp_comm hi
  change |(-1 : ℝ) * ev (∫ t, f t)| ≤ _
  rw [neg_one_mul, abs_neg, ← he]
  have hp (t : Icc (0:ℝ) 1) : ‖ev (f t)‖ ≤ Real.pi * C * ‖v‖ :=
    (Real.norm_eq_abs _).trans_le (ht t.val)
  simpa only [Real.norm_eq_abs, Measure.real, measure_univ, ENNReal.toReal_one, mul_one] using
    (norm_integral_le_of_norm_le_const (μ := (volume : Measure (Icc (0:ℝ) 1)))
      (f := fun t => ev (f t)) (Filter.Eventually.of_forall hp))

end SmoothPoincare.QAF.RoundRotation
