import DifferentialGeometry.Geometry.Metric.Construction.Finite
import DifferentialGeometry.Analysis.Integration.Measure.Riemannian.Scaling
import DifferentialGeometry.Topology.Manifold.ClosedOriented
import SmoothPoincare.Variational.RecognitionFromAttainment
import SmoothPoincare.Variational.TerminalChargeTransfer

/-!
# The metric domain and curvature cost of normalized competitors

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex assistance. Lead gpt-6.2-astra / ultra, bounded metric proofs gpt-6.2-sol / ultra. This
checks the metric component of NMS `eq:costs` and Master 3 §7.2 at source
edition `d47e08f55576`, on implementation baseline `288c32d8244f` with Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49` and DifferentialGeometry `788efe978944`.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry DifferentialGeometry.Geometry.Curvature
  DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Topology FirstOrderTwistor MeasureTheory
open scoped Manifold ContDiff ENNReal

namespace SmoothPoincare

universe u

/-- Forget the homotopy equivalence and keep the underlying smooth oriented manifold. -/
abbrev OrientedHomotopyFourSphere.toConnectedClosedOrientedManifold
    (M : OrientedHomotopyFourSphere.{u}) : ConnectedClosedOrientedManifold.{u} 4 where
  Carrier := M.Carrier
  topology := M.topology
  charts := M.atlas
  smooth := M.smooth
  hausdorff := M.hausdorff
  compact := M.compact
  orientation := M.orientation
  connected := M.connected

namespace Master3

variable {M : ConnectedClosedOrientedManifold.{u} 4}

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/-- All smooth metrics with the volume of the unit round four-sphere. -/
def NormalizedMetric (M : ConnectedClosedOrientedManifold.{u} 4) :=
  {g : SmoothRiemannianMetric (𝓡 4) M.Carrier //
    riemannianVolumeMeasure (𝓡 4) M.Carrier g Set.univ =
      ENNReal.ofReal (8 * Real.pi ^ 2 / 3)}

/-- By positive constant rescaling, any smooth metric on the fixed carrier
has a representative of volume `8 * π ^ 2 / 3`. -/
theorem exists_normalizedMetric_homothety (g : SmoothRiemannianMetric (𝓡 4) M.Carrier) :
    ∃ (a : ℝ) (ha : 0 < a) (gV : NormalizedMetric M),
      gV.val = scaleMetric a ha g := by
  let μ := riemannianVolumeMeasure (𝓡 4) M.Carrier g
  let : IsFiniteMeasureOnCompacts μ := riemannianVolumeMeasure_isFiniteMeasureOnCompacts g
  let : μ.IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure g
  have hFinite : μ Set.univ < ⊤ := isCompact_univ.measure_lt_top
  have hPositive : 0 < μ Set.univ := isOpen_univ.measure_pos μ Set.univ_nonempty
  let volume := (μ Set.univ).toReal
  let target : ℝ := 8 * Real.pi ^ 2 / 3
  have hVolume : 0 < volume := ENNReal.toReal_pos hPositive.ne' hFinite.ne
  have hTarget : 0 < target := by
    dsimp [target]
    positivity
  let a := Real.sqrt (target / volume)
  have ha : 0 < a := Real.sqrt_pos.mpr (div_pos hTarget hVolume)
  have hScaled : riemannianVolumeMeasure (𝓡 4) M.Carrier (scaleMetric a ha g) Set.univ =
      ENNReal.ofReal target := by
    rw [volume_scale_apply, finrank_euclideanSpace_fin]
    change ENNReal.ofReal (Real.sqrt a) ^ 4 * μ Set.univ = ENNReal.ofReal target
    rw [← ENNReal.ofReal_pow (Real.sqrt_nonneg a),
      show Real.sqrt a ^ 4 = (Real.sqrt a ^ 2) ^ 2 by ring,
      Real.sq_sqrt ha.le,
      ← show ENNReal.ofReal volume = μ Set.univ from ENNReal.ofReal_toReal hFinite.ne,
      ← ENNReal.ofReal_mul (sq_nonneg a)]
    change ENNReal.ofReal (Real.sqrt (target / volume) ^ 2 * volume) = ENNReal.ofReal target
    rw [Real.sq_sqrt (div_nonneg hTarget.le hVolume.le), div_mul_cancel₀ _ hVolume.ne']
  exact ⟨a, ha, ⟨scaleMetric a ha g, hScaled⟩, rfl⟩

/-- Every fixed connected closed oriented smooth four-manifold has a smooth
metric of the prescribed volume. -/
theorem normalizedMetric_nonempty (M : ConnectedClosedOrientedManifold.{u} 4) :
    Nonempty (NormalizedMetric M) := by
  obtain ⟨_, _, g, _, _⟩ := exists_finiteBumpMetric (M := M.Carrier) (𝓡 4)
  obtain ⟨_, _, gV, _⟩ := exists_normalizedMetric_homothety (M := M) g
  exact ⟨gV⟩

/-- The real integral of the trace-free Ricci square in the metric's own measure. -/
def traceFreeRicciCost (g : NormalizedMetric M) : ℝ :=
  ∫ x, intrinsicTraceFreeRicciSq g.val x ∂riemannianVolumeMeasure (𝓡 4) M.Carrier g.val

theorem integrable_intrinsicTraceFreeRicciSq (g : NormalizedMetric M) :
    Integrable (intrinsicTraceFreeRicciSq g.val)
      (riemannianVolumeMeasure (𝓡 4) M.Carrier g.val) := by
  let : IsFiniteMeasureOnCompacts (riemannianVolumeMeasure (𝓡 4) M.Carrier g.val) :=
    riemannianVolumeMeasure_isFiniteMeasureOnCompacts g.val
  exact (continuous_intrinsicTraceFreeRicciSq g.val).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

/-- The pointwise frame expression is integrable for any choice of frames. -/
theorem integrable_frameRicciCharge (g : NormalizedMetric M)
    (f : ∀ x, OrientedOrthonormalFrameAt g.val M.orientation x) :
    Integrable (modifiedChargeDensity M.orientation g.val f .ricci)
      (riemannianVolumeMeasure (𝓡 4) M.Carrier g.val) :=
  (integrable_intrinsicTraceFreeRicciSq g).congr <| ae_of_all _ fun x =>
    (intrinsicTerminalCharge_eq_modifiedChargeDensity g.val M.orientation f x).2.1

/-- The integrated orthonormal-frame Ricci charge is independent of the chosen frames. -/
theorem traceFreeRicciCost_eq_frameIntegral (g : NormalizedMetric M)
    (f : ∀ x, OrientedOrthonormalFrameAt g.val M.orientation x) :
    traceFreeRicciCost g = ∫ x, modifiedChargeDensity M.orientation g.val f .ricci x
      ∂riemannianVolumeMeasure (𝓡 4) M.Carrier g.val := by
  apply integral_congr_ae
  exact ae_of_all _ fun x =>
    (intrinsicTerminalCharge_eq_modifiedChargeDensity g.val M.orientation f x).2.1

theorem traceFreeRicciCost_nonneg (g : NormalizedMetric M) : 0 ≤ traceFreeRicciCost g :=
  integral_nonneg (intrinsicTraceFreeRicciSq_nonneg_of_orientation M.orientation g.val)

end Master3
end SmoothPoincare
