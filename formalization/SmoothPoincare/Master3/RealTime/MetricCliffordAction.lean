import SmoothPoincare.Master3.RealTime.AssociatedCliffordModel
import SmoothPoincare.Master3.RealTime.MarkedTangentQuaternion
import SmoothPoincare.Master3.RealTime.MarkedSpinorRegularity

/-! # Clifford multiplication on the actual associated halves

For Edward B. Baker III with OpenAI Codex, 5 December 2026. F3-MS-E01 at
2e38be1099cb with M3. The tangent input and both spinor fibers lie over
the same point of the original Riemannian spin carrier.
-/

noncomputable section
set_option autoImplicit false
open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff Quaternion
namespace SmoothPoincare.Master3.RealTime
open SpinFour
variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}
variable {g : SmoothRiemannianMetric (𝓡 4) M.Carrier} {U : Opens M.Carrier}

abbrev MetricHalfSpinFiber (s : SpinLift M) (g : SmoothRiemannianMetric (𝓡 4) M.Carrier)
    (c : HalfSpinSide) := metricSpinAssociatedFiber s g c.representation

private def chartClifford (a : MarkedMetricSection s g U) (c : HalfSpinSide) (x : U) :
    TangentSpace (𝓡 4) x.val →ₗ[ℝ] MetricHalfSpinFiber s g c x.val →ₗ[ℝ]
      MetricHalfSpinFiber s g c.opposite x.val :=
  let v := c.cliffordSymbol.comp (a.tangentQuaternion x)
  let e := a.spinorEvaluation (ρ := c.representation) x.val
  let f := (a.spinorEvaluation (ρ := c.opposite.representation) x.val).symm
  ((LinearMap.mul ℝ ℍ).compl₁₂ v.toLinearMap e.toLinearEquiv.toLinearMap).compr₂ₛₗ
    f.toLinearEquiv.toLinearMap

/-- The descended Clifford multiplication, real bilinear in tangent and spinor.
Its value is characterized in every marked orthonormal frame below. -/
def metricClifford (s : SpinLift M) (g : SmoothRiemannianMetric (𝓡 4) M.Carrier)
    (c : HalfSpinSide) (x : M.Carrier) :
    TangentSpace (𝓡 4) x →ₗ[ℝ] MetricHalfSpinFiber s g c x →ₗ[ℝ] MetricHalfSpinFiber s g c.opposite x :=
  let b := markedChartAt s g x
  chartClifford b.frame c ⟨x,b.mem⟩

/-- The formula uses the quaternion of the actual metric tangent vector and
the native equivariant evaluations at this specified marked frame. -/
theorem metricClifford_eval (c : HalfSpinSide) (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace (𝓡 4) x.val) (ψ : MetricHalfSpinFiber s g c x.val) :
    a.spinorEvaluation x.val (metricClifford s g c x.val X ψ) =
      c.cliffordSymbol (a.tangentQuaternion x X) * a.spinorEvaluation x.val ψ := by
  let b := markedChartAt s g x.val
  let z : ↥(U ⊓ b.domain) := ⟨x.val,x.property,b.mem⟩
  let q := b.frame.tangentQuaternion ⟨x.val,b.mem⟩ X
  let w := b.frame.spinorEvaluation x.val ψ
  have hb : b.frame.spinorEvaluation x.val (metricClifford s g c x.val X ψ) =
      c.cliffordSymbol q * w :=
    (b.frame.spinorEvaluation (ρ := c.opposite.representation) x.val).apply_symm_apply _
  have hv : a.tangentQuaternion x X = spinAction (a.transition b.frame z) q :=
    a.tangentQuaternion_transition b.frame z X
  have hw : a.spinorEvaluation x.val ψ = (c.spinFactor (a.transition b.frame z) : ℍ) * w :=
    a.spinorEvaluation_transition b.frame c z ψ
  rw [a.spinorEvaluation_transition b.frame c.opposite z (metricClifford s g c x.val X ψ), hb, hv, hw]
  exact (c.cliffordSymbol_equivariant (a.transition b.frame z) q w).symm

/-- On smooth local tangent and spinor fields the descended Clifford product
is smooth in the native associated bundle of opposite chirality. -/
theorem contMDiffAt_metricClifford (c : HalfSpinSide) {x : M.Carrier}
    {X : ∀ y : M.Carrier, TangentSpace (𝓡 4) y} {ψ : ∀ y, MetricHalfSpinFiber s g c y}
    (hX : ContMDiffAt (𝓡 4) ((𝓡 4).prod 𝓘(ℝ,EuclideanSpace ℝ (Fin 4))) ∞
      (fun y => (⟨y,X y⟩ : TangentBundle (𝓡 4) M.Carrier)) x) :
    letI := metricSpinAssociatedTopology s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedFiberBundle s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedVectorBundle s g c.representation c.smoothRepresentation
    letI := metricSpinAssociatedTopology s g c.opposite.representation c.opposite.smoothRepresentation
    letI := metricSpinAssociatedFiberBundle s g c.opposite.representation c.opposite.smoothRepresentation
    letI := metricSpinAssociatedVectorBundle s g c.opposite.representation c.opposite.smoothRepresentation
    ContMDiffAt (𝓡 4) ((𝓡 4).prod 𝓘(ℝ,EuclideanSpace ℂ (Fin 2))) ∞
      (fun y => (⟨y,ψ y⟩ : TotalSpace (EuclideanSpace ℂ (Fin 2)) (MetricHalfSpinFiber s g c))) x →
    ContMDiffAt (𝓡 4) ((𝓡 4).prod 𝓘(ℝ,EuclideanSpace ℂ (Fin 2))) ∞
      (fun y => (⟨y,metricClifford s g c y (X y) (ψ y)⟩ :
        TotalSpace (EuclideanSpace ℂ (Fin 2)) (MetricHalfSpinFiber s g c.opposite))) x := by
  intro hψ
  let b := markedChartAt s g x
  let u : b.domain := ⟨x,b.mem⟩
  apply (b.frame.contMDiffAt_spinorValue_iff c.opposite.smoothRepresentation b.mem).mpr
  apply (contMDiffAt_subtype_iff (x := u)).mp
  have hv := c.cliffordSymbol.contMDiff.contMDiffAt.comp u (b.frame.contMDiffAt_tangentQuaternion u hX)
  have hz := ((b.frame.contMDiffAt_spinorValue_iff c.smoothRepresentation b.mem).mp hψ).comp u
    contMDiff_subtype_val.contMDiffAt
  have hp := ((ContinuousLinearMap.mul ℝ ℍ).contMDiff.contMDiffAt.comp u hv).clm_apply hz
  apply hp.congr_of_eventuallyEq
  filter_upwards with y
  exact metricClifford_eval c b.frame y (X y.val) (ψ y.val)

end SmoothPoincare.Master3.RealTime
