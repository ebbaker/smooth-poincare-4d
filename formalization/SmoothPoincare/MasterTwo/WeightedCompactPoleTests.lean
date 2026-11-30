import SmoothPoincare.MasterTwo.WeightedMidpointGeometry
import SmoothPoincare.MasterTwo.WeightedPhysicalTailMeasure
import DifferentialGeometry.Analysis.Integration.Measure.Parametric.Evaluation
import DifferentialGeometry.Topology.Manifold.PartialDiffeomorph.Basic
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
    have hfar : 2 < ‖x‖ := by simpa only [mem_closedBall, dist_zero_right, not_le] using hx
    rw [compactPoleUnitCutoff_outer hfar.le, sub_self]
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

section Haar
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- Lebesgue density of the smooth metric in the original compact pole chart.
The Haar normalization is retained since the library's chart basis need not
be the standard orthonormal basis. -/
def compactPoleJacobian (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) (x : PoleModel) : ℝ :=
  (Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume : ℝ) * paramDensity g C.chart.symm x

omit [T2Space M] in
/-- A regular chart ball, with uniform upper bound on the original compact
density. It is the same Jacobian used by the volume change of variables. -/
theorem compactPoleJacobian_ball (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) :
    ∃ R > 0, closedBall (0 : PoleModel) R ⊆ C.chart.target ∧
      ∃ K ≥ (0 : ℝ), ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K := by
  have ht : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  obtain ⟨R,hR,hball⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (C.chart.open_target.mem_nhds ht)
  refine ⟨R,hR,hball,?_⟩
  let Φ := (C.chart.symm.ofLE (m := 1) (by simp))
  have hc : ContinuousOn (compactPoleJacobian g C) (closedBall 0 R) :=
    continuousOn_const.mul ((paramDensity_contOn g Φ).mono hball)
  obtain ⟨K,hK⟩ := (isCompact_closedBall (0 : PoleModel) R).bddAbove_image hc
  exact ⟨max 0 K, le_max_left .., fun x hx => (hK (mem_image_of_mem _ hx)).trans (le_max_right ..)⟩

/-- Pullback of the compact physical volume to Lebesgue measure in the same
signed chart, including the model-Haar normalization. -/
theorem compactPoleJacobian_lintegral [SigmaCompactSpace M]
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) (f : M → ℝ≥0∞)
    {B : Set PoleModel} (hB : MeasurableSet B) (hBC : B ⊆ C.chart.target) :
    ∫⁻ q in C.chart.symm '' B, f q ∂riemannianVolumeMeasure I M g =
    ∫⁻ x in B, ENNReal.ofReal (compactPoleJacobian g C x) * f (C.chart.symm x) ∂volume := by
  let Φ := C.chart.symm.ofLE (m := 1) (by simp)
  let c := Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume
  have he := riemVol_param_lint g Φ f hB hBC
  refine he.trans ?_
  rw [(modelHaar (E := PoleModel)).isAddLeftInvariant_eq_smul volume, Measure.restrict_smul, lintegral_smul_measure]
  change (c : ℝ≥0∞) * (∫⁻ x in B, _ ∂volume) = _
  rw [← lintegral_const_mul' _ _ (by simp)]
  apply setLIntegral_congr_fun hB
  intro x _
  change (c : ℝ≥0∞) * (ENNReal.ofReal (paramDensity g Φ x) * f (Φ x)) =
    ENNReal.ofReal ((c : ℝ) * paramDensity g Φ x) * f (Φ x)
  rw [ENNReal.ofReal_mul c.coe_nonneg, ENNReal.ofReal_coe_nnreal, mul_assoc]

end Haar

/-- The compact chart measure is restricted before the puncture is removed. -/
def compactPoleBallVolume (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) (R : ℝ) :
    Measure PoleModel := (volume.restrict (ball 0 R)).withDensity (fun x => ENNReal.ofReal (compactPoleJacobian g C x))

omit [T2Space M] in
theorem compactPoleBallVolume_dominated (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    {R K : ℝ} (hK : ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K) :
    compactPoleBallVolume g C R ≤ ENNReal.ofReal K • volume.restrict (ball 0 R) := by
  rw [← withDensity_const]
  apply withDensity_mono
  filter_upwards [ae_restrict_mem measurableSet_ball] with x hx
  exact ENNReal.ofReal_le_ofReal (hK x (ball_subset_closedBall hx))

omit [T2Space M] in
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
    (withDensity_absolutelyContinuous _ _).trans Measure.restrict_le_self.absolutelyContinuous
  exact hμ.ae_le (volume.ae_ne 0)
omit [T2Space M] in
/-- The compact chart test crosses the pole for the actual radial cutoff.
The error coefficient is paired with its derivative, so the scale bound is
proved rather than supplied. The weak identity for a cutoff chart test still
has to come from the punctured distribution. -/
theorem compactPoleBallVolume_weak_test {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) {R K A L : ℝ}
    (hK : ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K)
    (hA : 0 ≤ A) (hL : 0 ≤ L) (v : PoleModel → ℝ) (f : PoleModel → V)
    (T : PoleModel → (PoleModel →L[ℝ] ℝ) →L[ℝ] V)
    (hv : Integrable (fun x => ‖x‖ * (v x)^2) (compactPoleBallVolume g C R))
    (hf : AEStronglyMeasurable f (compactPoleBallVolume g C R))
    (hfb : ∀ᵐ x ∂compactPoleBallVolume g C R, ‖f x‖ ≤ L * v x)
    (hT : ∀ x, ‖T x‖ ≤ A * v x)
    (hmeas : ∀ ε > 0, AEStronglyMeasurable (fun x => T x (fderiv ℝ (compactPoleCutoff ε) x))
      ((compactPoleBallVolume g C R).restrict (flatCutoffAnnulus ε)))
    (hcut : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      (∫ x, compactPoleCutoff ε x • f x ∂compactPoleBallVolume g C R) +
      (∫ x in flatCutoffAnnulus ε, T x (fderiv ℝ (compactPoleCutoff ε) x)
        ∂compactPoleBallVolume g C R) = 0) :
    Integrable f (compactPoleBallVolume g C R) ∧ (∫ x, f x ∂compactPoleBallVolume g C R) = 0 := by
  obtain ⟨B,hB,hgrad⟩ := compactPoleCutoff_derivative_bound
  obtain ⟨hp,hi,hvol⟩ := compactPoleBallVolume_cutoff_estimates g C hK
  refine midpoint_compact_weak_test (compactPoleBallVolume g C R) (K := A*B) (L := L)
    (B := (ENNReal.ofReal K).toReal * (8 * Real.pi^2))
    (mul_nonneg hA hB) hL hp hv hi hf hfb ?_ ?_ ?_ ?_ ?_ hcut
  · intro ε
    exact (compactPoleUnitCutoff_smooth.continuous.comp (continuous_const_smul _)).measurable
  · exact fun _ _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
  · intro ε x hε hx
    apply compactPoleUnitCutoff_outer
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hε.le), ← div_eq_inv_mul]
    exact (le_div_iff₀ hε).mpr hx.le
  · filter_upwards [self_mem_nhdsWithin] with ε hε
    exact hvol ε hε
  · filter_upwards [self_mem_nhdsWithin] with ε hε
    have he : 0 < ε := hε
    refine ⟨hmeas ε he, fun x _ => ?_⟩
    calc
      ‖T x (fderiv ℝ (compactPoleCutoff ε) x)‖ ≤ ‖T x‖ * ‖fderiv ℝ (compactPoleCutoff ε) x‖ :=
        (T x).le_opNorm _
      _ ≤ (A*v x)*(B/ε) := mul_le_mul (hT x) (hgrad ε he x) (norm_nonneg _)
        ((norm_nonneg (T x)).trans (hT x))
      _ = _ := by ring

end SmoothPoincare.MasterTwo
