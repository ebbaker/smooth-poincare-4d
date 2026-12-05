import SmoothPoincare.Master3.RealTime.MarkedFrameContraction
import SmoothPoincare.Master3.RealTime.MetricCliffordAction
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection

/-! # The positive Dirac trace on a normalized metric–spinor pair

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-MS-E01-DIRAC revision 1 at `2e38be1099cb`, on the M3 descended connection.
Serving model and effort are unavailable. The trace uses the actual positive
Riemannian metric and takes positive spinors to negative spinors on the same carrier.
-/

set_option autoImplicit false
noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.Master3

open RealTime

local notation "I₄" => 𝓡 4
local notation "F" => EuclideanSpace ℂ (Fin 2)

variable {M : ConnectedClosedOrientedManifold.{0} 4}

/-- Contract Clifford multiplication with a positive-spinor-valued one-form
using the actual orthonormal tangent frame. -/
def positiveCliffordTrace (s : SpinLift M) (g : SmoothRiemannianMetric I₄ M.Carrier)
    (x : M.Carrier) (L : TangentSpace I₄ x →ₗ[ℝ] MetricHalfSpinFiber s g .positive x) :
    MetricHalfSpinFiber s g .negative x :=
  let a := markedChartAt s g x
  let e := a.frame.tangentBasis ⟨x, a.mem⟩
  ∑ i, metricClifford s g .positive x (e i) (L (e i))

/-- The Clifford trace equals the sum in every marked chart through the point. -/
theorem positiveCliffordTrace_eq_frame {s : SpinLift M}
    {g : SmoothRiemannianMetric I₄ M.Carrier} {U : Opens M.Carrier}
    (a : MarkedMetricSection s g U) (x : U)
    (L : TangentSpace I₄ x.val →ₗ[ℝ] MetricHalfSpinFiber s g .positive x.val) :
    positiveCliffordTrace s g x.val L = ∑ i,
      metricClifford s g .positive x.val (a.tangentBasis x i) (L (a.tangentBasis x i)) := by
  let b := markedChartAt s g x.val
  let z : ↥(b.domain ⊓ U) := ⟨x.val, b.mem, x.property⟩
  exact b.frame.sum_diagonal_eq a z ((metricClifford s g .positive x.val).compl₂ L)

variable {s : SpinLift M}

/-- The positive Dirac operator applied to the pair's actual normalized spinor. -/
def NormalizedMetricSpinorPair.positiveDirac (p : NormalizedMetricSpinorPair s) (x : M.Carrier) :
    MetricHalfSpinFiber s p.1.val .negative x :=
  positiveCliffordTrace s p.1.val x (p.covariantDerivative x).toLinearMap

/-- Evaluation of the physical Dirac trace in any actual marked tangent basis. -/
theorem NormalizedMetricSpinorPair.positiveDirac_eq_frame (p : NormalizedMetricSpinorPair s)
    {U : Opens M.Carrier} (a : MarkedMetricSection s p.1.val U) (x : U) :
    p.positiveDirac x.val = ∑ i, metricClifford s p.1.val .positive x.val (a.tangentBasis x i)
      (p.covariantDerivative x.val (a.tangentBasis x i)) :=
  positiveCliffordTrace_eq_frame a x (p.covariantDerivative x.val).toLinearMap

/-- The same trace on the marked column fields, evaluated within their chart. -/
theorem NormalizedMetricSpinorPair.positiveDirac_eq_tangentColumns (p : NormalizedMetricSpinorPair s)
    {U : Opens M.Carrier} (a : MarkedMetricSection s p.1.val U) (x : U) :
    p.positiveDirac x.val = ∑ i, metricClifford s p.1.val .positive x.val (a.tangentColumn i x.val)
      (p.covariantDerivative x.val (a.tangentColumn i x.val)) := by
  simpa only [a.tangentColumn_apply] using p.positiveDirac_eq_frame a x

/-- The Dirac trace of the smooth normalized spinor is smooth in the actual negative bundle. -/
theorem NormalizedMetricSpinorPair.contMDiff_positiveDirac (p : NormalizedMetricSpinorPair s) :
    letI := metricSpinAssociatedTopology s p.1.val HalfSpinSide.negative.representation
      HalfSpinSide.negative.smoothRepresentation
    letI := metricSpinAssociatedFiberBundle s p.1.val HalfSpinSide.negative.representation
      HalfSpinSide.negative.smoothRepresentation
    letI := metricSpinAssociatedVectorBundle s p.1.val HalfSpinSide.negative.representation
      HalfSpinSide.negative.smoothRepresentation
    ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, F)) ∞
      (fun x => (⟨x, p.positiveDirac x⟩ : TotalSpace F (MetricHalfSpinFiber s p.1.val .negative))) := by
  let := metricSpinAssociatedTopology s p.1.val HalfSpinSide.negative.representation
    HalfSpinSide.negative.smoothRepresentation
  let := metricSpinAssociatedFiberBundle s p.1.val HalfSpinSide.negative.representation
    HalfSpinSide.negative.smoothRepresentation
  let := metricSpinAssociatedVectorBundle s p.1.val HalfSpinSide.negative.representation
    HalfSpinSide.negative.smoothRepresentation
  intro x
  obtain ⟨U, hx, ⟨a⟩⟩ := exists_markedMetricSection s p.1.val x
  let term (i : Fin 4) (y : M.Carrier) : MetricHalfSpinFiber s p.1.val .negative y :=
    metricClifford s p.1.val .positive y (a.tangentColumn i y)
      (p.covariantDerivative y (a.tangentColumn i y))
  have h (i : Fin 4) : ContMDiffAt I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, F)) ∞
      (fun y => (⟨y, term i y⟩ : TotalSpace F (MetricHalfSpinFiber s p.1.val .negative))) x := by
    have hX := (a.contMDiffOn_tangentColumn i).contMDiffAt (U.isOpen.mem_nhds hx)
    exact contMDiffAt_metricClifford .positive (X := a.tangentColumn i)
      (ψ := fun y => p.covariantDerivative y (a.tangentColumn i y)) hX
      ((p.contMDiff_covariantDerivative x).clm_bundle_apply hX)
  apply (ContMDiffAt.sum_section (s := Finset.univ) (t := term) (fun i _ => h i)).congr_of_eventuallyEq
  filter_upwards [U.isOpen.mem_nhds hx] with y hy
  have htrace := @NormalizedMetricSpinorPair.positiveDirac_eq_tangentColumns M s p U a ⟨y, hy⟩
  let pack (v : MetricHalfSpinFiber s p.1.val .negative y) :
      TotalSpace F (MetricHalfSpinFiber s p.1.val .negative) := ⟨y, v⟩
  change pack (p.positiveDirac y) = pack (∑ i, term i y)
  dsimp only [term]
  have hpack := congrArg pack htrace
  dsimp only at hpack
  exact hpack

end SmoothPoincare.Master3
