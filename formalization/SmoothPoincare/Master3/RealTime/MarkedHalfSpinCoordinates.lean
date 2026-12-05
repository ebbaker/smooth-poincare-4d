import SmoothPoincare.Master3.PhysicalMetricSpinor

/-! # Coordinates of the two associated halves at marked frames

For Edward B. Baker III with OpenAI Codex, 4 December 2026. F3-RTS-B02 at
efd244b627af. The native left torsor acts by inverse right rotation.
The values here evaluate actual equivariant functions on its marked fibers.
-/

noncomputable section
set_option autoImplicit false
open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff Quaternion
namespace SmoothPoincare.Master3.RealTime
open SpinFour
variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric (𝓡 4) V.Carrier} {U W : Opens V.Carrier}
local notation "F" => EuclideanSpace ℂ (Fin 2)

namespace MarkedMetricSection

/-- Quaternion coordinates of an associated value in the native marked section. -/
def spinorValue (a : MarkedMetricSection s g U) {ρ : ContRepresentation ℝ SpinPair F}
    (σ : ∀ x, metricSpinAssociatedFiber s g ρ x) (x : V.Carrier) : ℍ :=
  complexHalfSpinCoordinates.symm (σ x (a.trivialization.principalSection x))

private theorem value_transport (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    {ρ : ContRepresentation ℝ SpinPair F} (x : ↥(U ⊓ W))
    (v : metricSpinAssociatedFiber s g ρ x.val) :
    v (a.trivialization.principalSection x.val) =
      ρ (a.transition b x) (v (b.trivialization.principalSection x.val)) := by
  have h := sdiv_smul (b.trivialization.principalSection x.val) (a.trivialization.principalSection x.val)
  rw [a.principalSection_sdiv b x] at h
  have h' : a.transition b x • b.trivialization.principalSection x.val =
      a.trivialization.principalSection x.val := by rw [← h, smul_inv_smul]
  rw [← h']
  exact map_smulₛₗ v _ _

theorem spinorValue_positive_transition (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W)
    (σ : ∀ x, metricSpinAssociatedFiber s g positiveComplexHalfSpinRepresentation x)
    (x : ↥(U ⊓ W)) :
    a.spinorValue σ x.val = ((a.transition b x).1 : ℍ) * b.spinorValue σ x.val := by
  unfold spinorValue
  rw [value_transport a b x (σ x.val), positiveComplexHalfSpinRepresentation_apply,
    LinearIsometryEquiv.symm_apply_apply]
  rfl

theorem spinorValue_negative_transition (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W)
    (σ : ∀ x, metricSpinAssociatedFiber s g negativeComplexHalfSpinRepresentation x)
    (x : ↥(U ⊓ W)) :
    a.spinorValue σ x.val = ((a.transition b x).2 : ℍ) * b.spinorValue σ x.val := by
  unfold spinorValue
  rw [value_transport a b x (σ x.val), negativeComplexHalfSpinRepresentation_apply,
    LinearIsometryEquiv.symm_apply_apply]
  rfl

variable {ρ : ContRepresentation ℝ SpinPair F}
variable (hρ : ContMDiff spinPairModel 𝓘(ℝ,F →L[ℝ] F) ∞ (fun p => ρ p))
local notation "S" => metricSpinAssociatedFiber s g ρ

/-- Local differentiability holds at each point of every marked chart. -/
theorem mdifferentiableAt_spinorValue (a : MarkedMetricSection s g U)
    {σ : ∀ x, S x} {x : V.Carrier} (hx : x ∈ U) :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    letI := metricSpinAssociatedVectorBundle s g ρ hρ
    MDifferentiableAt (𝓡 4) ((𝓡 4).prod 𝓘(ℝ,F))
      (fun y => (⟨y, σ y⟩ : TotalSpace F S)) x →
    MDifferentiableAt (𝓡 4) 𝓘(ℝ,ℍ) (a.spinorValue σ) x := by
  let := metricSpinAssociatedTopology s g ρ hρ
  let := metricSpinAssociatedFiberBundle s g ρ hρ
  let := metricSpinAssociatedVectorBundle s g ρ hρ
  let := metricSpinAssociatedSmooth s g ρ hρ
  let := a.mem_trivializationAtlas
  let e : Trivialization F (π F S) := ρ.toRepresentation.associatedTrivialization
    ((hρ.continuous.comp continuous_fst).clm_apply continuous_snd) a.trivialization
  have : MemTrivializationAtlas (E := S) e := ⟨a.trivialization, a.mem_trivializationAtlas, rfl⟩
  have he : x ∈ e.baseSet := hx
  intro hσ
  have ht := (e.contMDiffOn (IB := 𝓡 4) (n := ∞)).contMDiffAt
    (e.open_source.mem_nhds (e.mem_source.mpr he : (⟨x,σ x⟩ : TotalSpace F S) ∈ e.source))
  have h := (mdifferentiableAt_snd.comp x ((ht.mdifferentiableAt (by simp)).comp x hσ))
  exact complexHalfSpinCoordinates.symm.toContinuousLinearEquiv.toContinuousLinearMap.hasMFDerivAt.mdifferentiableAt.comp x h

end MarkedMetricSection
end SmoothPoincare.Master3.RealTime
