import SmoothPoincare.Master3.PhysicalSpinorFormNorm
import SmoothPoincare.Master3.PhysicalTwistorProjection

/-! # The physical twistor defect of a normalized pair

Prepared for Edward B. Baker III with OpenAI Codex, 5 December 2026
(America/New_York). F3-MS-E01-INTEGRAL revision 1 at `2e38be1099cb` with
the descended connection and physical projection. Lean `v4.35.0-rc3`,
Mathlib `c55e6e786f49`, and DifferentialGeometry `788efe978944`. The issue
specifies `gpt-6.2-sol` / ultra. The normalization is that of NMS
`eq:costs` and Master 3 §7.2.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Integral.Measure DifferentialGeometry.Topology
  MeasureTheory TopologicalSpace
open scoped Manifold

namespace SmoothPoincare.Master3.NormalizedMetricSpinorPair

open RealTime

variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/-- The pointwise Hilbert–Schmidt square of the actual positive twistor form. -/
def twistorDefectDensity (p : NormalizedMetricSpinorPair s) (x : M.Carrier) : ℝ :=
  positiveSpinorFormNormSq s p.1 x (p.twistorForm x).toLinearMap

theorem twistorDefectDensity_eq_frame (p : NormalizedMetricSpinorPair s)
    {U : Opens M.Carrier} (a : MarkedMetricSection s p.1.val U) (x : U) :
    p.twistorDefectDensity x.val = ∑ i, ‖p.twistorForm x.val (a.tangentBasis x i)‖ ^ 2 :=
  positiveSpinorFormNormSq_eq_sum s p.1 a x (p.twistorForm x.val).toLinearMap

theorem continuous_twistorDefectDensity (p : NormalizedMetricSpinorPair s) :
    Continuous p.twistorDefectDensity := by
  refine continuous_positiveSpinorFormNormSq_of_sections s p.1
    (fun x => (p.twistorForm x).toLinearMap) ?_
  intro U a x i
  have hcol := (a.contMDiffOn_tangentColumn i).contMDiffAt (U.isOpen.mem_nhds x.property)
  exact (p.contMDiffAt_twistorForm_apply hcol).continuousAt

theorem twistorDefectDensity_nonneg (p : NormalizedMetricSpinorPair s) (x : M.Carrier) :
    0 ≤ p.twistorDefectDensity x :=
  positiveSpinorFormNormSq_nonneg s p.1 x (p.twistorForm x).toLinearMap

theorem integrable_twistorDefectDensity (p : NormalizedMetricSpinorPair s) :
    Integrable p.twistorDefectDensity (riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val) := by
  let : IsFiniteMeasureOnCompacts (riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val) :=
    riemannianVolumeMeasure_isFiniteMeasureOnCompacts p.1.val
  exact p.continuous_twistorDefectDensity.integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)

/-- Half the integral of the Hilbert–Schmidt square in the pair's own metric volume. -/
def twistorDefect (p : NormalizedMetricSpinorPair s) : ℝ :=
  (1 / 2 : ℝ) * ∫ x, p.twistorDefectDensity x ∂riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val

theorem twistorDefect_nonneg (p : NormalizedMetricSpinorPair s) : 0 ≤ p.twistorDefect :=
  mul_nonneg (by norm_num) (integral_nonneg p.twistorDefectDensity_nonneg)

section

attribute [local irreducible] twistorForm positiveSpinorFormNormSq twistorDefectDensity

/-- The same integral is obtained from any pointwise choice of marked frames. -/
theorem twistorDefect_eq_frameIntegral (p : NormalizedMetricSpinorPair s)
    (f : ∀ x, MarkedChartAt s p.1.val x) :
    p.twistorDefect = (1 / 2 : ℝ) * ∫ x,
      (∑ i, ‖p.twistorForm x ((f x).frame.tangentBasis ⟨x, (f x).mem⟩ i)‖ ^ 2)
      ∂riemannianVolumeMeasure (𝓡 4) M.Carrier p.1.val := by
  have h : p.twistorDefectDensity = (fun x =>
      ∑ i, ‖p.twistorForm x ((f x).frame.tangentBasis ⟨x, (f x).mem⟩ i)‖ ^ 2) := by
    funext x
    exact @twistorDefectDensity_eq_frame M s p (f x).domain (f x).frame ⟨x, (f x).mem⟩
  unfold twistorDefect
  rw [h]

end

end SmoothPoincare.Master3.NormalizedMetricSpinorPair
