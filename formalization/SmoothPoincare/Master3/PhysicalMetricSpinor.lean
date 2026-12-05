import SmoothPoincare.Master3.MetricUnitSection
import SmoothPoincare.Master3.VariationalCurvatureCost
import SmoothPoincare.Master3.RealTime.ComplexHalfSpinModel
import SmoothPoincare.Master3.RealTime.MetricSpinAssociated

/-! # The domain of normalized metric–spinor pairs on the marked carrier

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). F3-MS-E01 domain packet at `4181028aab6d`, Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.
The issue specifies the bounded `gpt-6.2-sol` / ultra execution. The physical
domain is that of Master 3 §7.2 and NMS `eq:costs` at source `d47e08f55576`.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.Master3

open RealTime

variable {M : ConnectedClosedOrientedManifold.{0} 4} (s : SpinLift M)
variable (g : NormalizedMetric M)

local notation "F" => EuclideanSpace ℂ (Fin 2)
local notation "ρ" => positiveComplexHalfSpinRepresentation
local notation "hρ" => contMDiff_positiveComplexHalfSpinRepresentation (n := ∞)

/-- The positive half-spinor fiber associated to the actual marked metric spin frames. -/
abbrev PositiveMetricHalfSpinFiber := metricSpinAssociatedFiber s g.val ρ

local notation "S" => PositiveMetricHalfSpinFiber s g

instance positiveMetricHalfSpinTopology : TopologicalSpace (TotalSpace F S) :=
  metricSpinAssociatedTopology s g.val ρ hρ

instance positiveMetricHalfSpinFiberBundle : FiberBundle F S :=
  metricSpinAssociatedFiberBundle s g.val ρ hρ

instance positiveMetricHalfSpinVectorBundle : VectorBundle ℝ F S :=
  metricSpinAssociatedVectorBundle s g.val ρ hρ

instance positiveMetricHalfSpinSmooth : ContMDiffVectorBundle ∞ F S (𝓡 4) :=
  metricSpinAssociatedSmooth s g.val ρ hρ

/-- The invariant fiber metric descended from the positive half-spin model. -/
def positiveMetricHalfSpinMetric : ContMDiffRiemannianMetric (𝓡 4) ∞ F S :=
  metricSpinAssociatedMetric s g.val ρ hρ positiveComplexHalfSpinRepresentation_inner

private def positiveMetricHalfSpinRiemannianMetric : RiemannianMetric S :=
  (positiveMetricHalfSpinMetric s g).toRiemannianMetric

instance positiveMetricHalfSpinNormedAddCommGroup (x : M.Carrier) : NormedAddCommGroup (S x) :=
  let m := positiveMetricHalfSpinRiemannianMetric s g
  (m.toCore x).toNormedAddCommGroupOfTopology (m.continuousAt x) (m.isVonNBounded x)

instance positiveMetricHalfSpinNormedSpace (x : M.Carrier) : NormedSpace ℝ (S x) :=
  let m := positiveMetricHalfSpinRiemannianMetric s g
  (m.toCore x).toNormedSpaceOfTopology (m.continuousAt x) (m.isVonNBounded x)

/-- The fiber norm is the square root of the actual descended metric on the diagonal. -/
theorem positiveMetricHalfSpin_norm_eq (x : M.Carrier) (ψ : S x) :
    ‖ψ‖ = Real.sqrt ((positiveMetricHalfSpinMetric s g).inner x ψ ψ) := rfl

/-- Evaluating at any actual marked frame gives the same norm in the model fiber. -/
theorem positiveMetricHalfSpin_norm_eq_evaluation (x : M.Carrier)
    (p : MetricSpinFiber s g.val x) (ψ : S x) : ‖ψ‖ = ‖ψ p‖ := by
  rw [positiveMetricHalfSpin_norm_eq, norm_eq_sqrt_real_inner]
  exact congrArg Real.sqrt
    (positiveComplexHalfSpinRepresentation.toRepresentation.associatedRiemannianMetric_inner
      positiveComplexHalfSpinRepresentation_inner (MetricSpinFiber s g.val) x p ψ ψ)

/-- The induced norm is continuous on the total space of the actual positive bundle. -/
theorem continuous_positiveMetricHalfSpin_norm : Continuous (fun z : TotalSpace F S => ‖z.snd‖) := by
  let m := positiveMetricHalfSpinMetric s g
  have hpair : Continuous (fun z : TotalSpace F S =>
      TotalSpace.mk' ℝ (E := fun _ : M.Carrier => ℝ) z.proj (m.inner z.proj z.snd z.snd)) :=
    Continuous.clm_bundle_apply₂ (E₁ := S) (E₂ := S) (E₃ := fun _ : M.Carrier => ℝ)
      (F₁ := F) (F₂ := F) (b := TotalSpace.proj)
      (m.contMDiff.continuous.comp (FiberBundle.continuous_proj F S)) continuous_id continuous_id
  have hdiag := (continuous_snd.comp (Bundle.Trivial.homeomorphProd M.Carrier ℝ).continuous).comp hpair
  exact hdiag.sqrt.congr (fun z => positiveMetricHalfSpin_norm_eq s g z.proj z.snd)

/-- For any prescribed neighborhood, there is a unit smooth positive spinor
whose norm is supported there. The integral uses the normalized metric's volume. -/
theorem exists_unitPositiveMetricHalfSpinSection_tsupport_subset
    (x : M.Carrier) {U : Set M.Carrier} (hU : U ∈ 𝓝 x) :
    ∃ ψ : MetricUnitSection g S, tsupport (fun y => ‖ψ.val y‖) ⊆ U :=
  exists_metricUnitSection_tsupport_subset g (continuous_positiveMetricHalfSpin_norm s g) x hU

/-- The first component is a volume-normalized metric, and the second is an
actual smooth positive half-spinor normalized using that metric's own volume. -/
def NormalizedMetricSpinorPair :=
  Σ g : NormalizedMetric M, MetricUnitSection g (PositiveMetricHalfSpinFiber s g)

/-- Every normalized metric on the marked carrier occurs in the physical domain. -/
theorem normalizedMetricSpinorPair_fst_surjective :
    Function.Surjective (Sigma.fst : NormalizedMetricSpinorPair s → NormalizedMetric M) :=
  metricUnitSection_fst_surjective (PositiveMetricHalfSpinFiber s)
    (continuous_positiveMetricHalfSpin_norm s)

theorem exists_normalizedPair_over_metric : ∃ p : NormalizedMetricSpinorPair s, p.1 = g :=
  normalizedMetricSpinorPair_fst_surjective s g

/-- The unrestricted infimum of the trace-free Ricci cost is the same over
the physical pairs and over their normalized metrics. -/
theorem normalizedMetricSpinorPair_curvatureCostInf :
    curvatureCostInf (fun p : NormalizedMetricSpinorPair s => traceFreeRicciCost p.1) =
      curvatureCostInf (traceFreeRicciCost (M := M)) :=
  curvatureCostInf_comp_of_surjective Sigma.fst
    (normalizedMetricSpinorPair_fst_surjective s) traceFreeRicciCost

end SmoothPoincare.Master3
