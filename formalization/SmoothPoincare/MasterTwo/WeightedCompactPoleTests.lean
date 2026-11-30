import SmoothPoincare.MasterTwo.WeightedMidpointGeometry
import SmoothPoincare.MasterTwo.WeightedPhysicalTailMeasure
import DifferentialGeometry.Analysis.Integration.Measure.Parametric.Evaluation
import Mathlib.Analysis.Calculus.FDeriv.Equiv
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-! # The compact marked chart in the adjoint removal argument
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849. Here the metric is the smooth compact metric g at p. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set Metric
open scoped Manifold ContDiff Topology ENNReal
namespace SmoothPoincare.MasterTwo

/-- A globally smooth cutoff which vanishes on the unit ball and equals
one past the ball of radius two. The squared radius is smooth at the pole. -/
def compactPoleUnitCutoff (x : PoleModel) : ℝ := Real.smoothTransition ((‖x‖ ^ 2 - 1) / 3)
theorem compactPoleUnitCutoff_smooth : ContDiff ℝ ∞ compactPoleUnitCutoff :=
  Real.smoothTransition.contDiff.comp (((contDiff_norm_sq ℝ).sub contDiff_const).div_const 3)

theorem compactPoleUnitCutoff_inner {x : PoleModel} (hx : ‖x‖ ≤ 1) : compactPoleUnitCutoff x = 0 := by
  apply Real.smoothTransition.zero_of_nonpos
  nlinarith [norm_nonneg x]
theorem compactPoleUnitCutoff_outer {x : PoleModel} (hx : 2 ≤ ‖x‖) : compactPoleUnitCutoff x = 1 := by
  apply Real.smoothTransition.one_of_one_le
  nlinarith [sq_nonneg (‖x‖ - 2)]

def compactPoleCutoff (ε : ℝ) (x : PoleModel) : ℝ := compactPoleUnitCutoff (ε⁻¹ • x)
theorem compactPoleCutoff_derivative_bound :
    ∃ B ≥ (0 : ℝ), ∀ ε > 0, ∀ x, ‖fderiv ℝ (compactPoleCutoff ε) x‖ ≤ B / ε := by
  have hc : HasCompactSupport (fun x : PoleModel => compactPoleUnitCutoff x - 1) := by
    apply HasCompactSupport.intro (isCompact_closedBall (0 : PoleModel) 2)
    intro x hx
    rw [compactPoleUnitCutoff_outer (by simpa only [mem_closedBall, dist_zero_right, not_le] using (lt_of_not_ge (fun h => hx (mem_closedBall.mpr (by simpa using h)))).le), sub_self]
  have hcs : HasCompactSupport (fderiv ℝ compactPoleUnitCutoff) := by
    convert hc.fderiv (𝕜 := ℝ) using 1
    funext x
    exact (fderiv_sub_const (c := (1 : ℝ))).symm
  obtain ⟨B,hB⟩ := (compactPoleUnitCutoff_smooth.continuous_fderiv (by simp)).norm.bddAbove_range_of_hasCompactSupport hcs.norm
  refine ⟨max 0 B, le_max_left .., fun ε hε x => ?_⟩
  unfold compactPoleCutoff
  rw [fderiv_comp_smul, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hε.le)]
  calc
    _ ≤ ε⁻¹ * max 0 B := mul_le_mul_of_nonneg_left ((hB (mem_range_self _)).trans (le_max_right ..)) (by positivity)
    _ = _ := by ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] {p : M}

/-- Lebesgue density of the smooth metric in the original compact pole chart.
The Haar normalization is retained since the library's chart basis need not
be the standard orthonormal basis. -/
def compactPoleJacobian (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) (x : PoleModel) : ℝ :=
  (Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume : ℝ) * paramDensity g C.chart.symm x

/-- A regular chart ball, with uniform upper bound on the original compact
density. It is the same Jacobian used by the volume change of variables. -/
theorem compactPoleJacobian_ball (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) :
    ∃ R > 0, closedBall (0 : PoleModel) R ⊆ C.chart.target ∧
      ∃ K ≥ (0 : ℝ), ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K := by
  have ht : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  obtain ⟨R,hR,hball⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (C.chart.open_target.mem_nhds ht)
  refine ⟨R,hR,hball,?_⟩
  let Φ := (C.chart.symm.ofLE (show (1 : ℕ∞ω) ≤ ∞ by simp))
  have hc : ContinuousOn (compactPoleJacobian g C) (closedBall 0 R) :=
    continuousOn_const.mul ((paramDensity_contOn g Φ).mono hball)
  obtain ⟨K,hK⟩ := (isCompact_closedBall (0 : PoleModel) R).bddAbove_image hc
  exact ⟨max 0 K, le_max_left .., fun x hx => (hK (mem_image_of_mem _ hx)).trans (le_max_right ..)⟩

/-- The compact chart measure is restricted before the puncture is removed. -/
def compactPoleBallVolume (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) (R : ℝ) :
    Measure PoleModel := (volume.restrict (ball 0 R)).withDensity (fun x => ENNReal.ofReal (compactPoleJacobian g C x))

theorem compactPoleBallVolume_dominated (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    {R K : ℝ} (hK : ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K) :
    compactPoleBallVolume g C R ≤ ENNReal.ofReal K • volume.restrict (ball 0 R) := by
  rw [← withDensity_const]
  apply withDensity_mono
  filter_upwards [ae_restrict_mem measurableSet_ball] with x hx
  exact ENNReal.ofReal_le_ofReal (hK x (ball_subset_closedBall hx))

/-- The mass bound on the compact chart automatically supplies local
inverse-radius integrability, zero mass at the pole, and annulus volume. -/
theorem compactPoleBallVolume_cutoff_estimates (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    {R K : ℝ} (hK : ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K) :
    let μ := compactPoleBallVolume g C R
    (∀ᵐ x ∂μ, x ≠ 0) ∧ Integrable (fun x : PoleModel => ‖x‖⁻¹) μ ∧
      ∀ ε > 0, μ (flatCutoffAnnulus ε) ≠ ⊤ ∧
        μ.real (flatCutoffAnnulus ε) ≤ ((ENNReal.ofReal K).toReal * (8 * Real.pi^2)) * ε^4 := by
  let μ := compactPoleBallVolume g C R
  have hdom := compactPoleBallVolume_dominated g C hK
  refine ⟨?_, midpoint_integrable_inv_radius_of_domination μ _ ENNReal.ofReal_ne_top R hdom,
    midpoint_compact_annulus_of_domination μ _ ENNReal.ofReal_ne_top R hdom⟩
  have hμ : μ ≪ (volume : Measure PoleModel) :=
    (Measure.withDensity_absolutelyContinuous _ _).trans Measure.restrict_le_self.absolutelyContinuous
  exact hμ.ae (by simp)
end SmoothPoincare.MasterTwo
