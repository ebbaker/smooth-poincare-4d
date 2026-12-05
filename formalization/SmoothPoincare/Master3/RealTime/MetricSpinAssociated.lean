import SmoothPoincare.Master3.RealTime.MetricSpinAtlas
import SmoothPoincare.Master3.RealTime.MetricSpinPrincipalBundle
import DifferentialGeometry.Geometry.Metric.VectorBundle.Associated

/-! # Associated spin bundles for the native principal atlas

For Edward B. Baker III, OpenAI Codex gpt-6.2-astra / ultra, 4 December 2026
(America/New_York). Set 03, F3-RTS-B02 at 4181028aab6d with M1. Inversion
converts the right frame transition to the left torsor division in the
pinned associated-bundle construction.
-/

noncomputable section
set_option autoImplicit false
open DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace Set Bundle
open scoped Manifold ContDiff
namespace SmoothPoincare.Master3.RealTime
open SpinFour
variable {V : ConnectedClosedOrientedManifold.{0} 4}
variable {s : SpinLift V} {g : SmoothRiemannianMetric (𝓡 4) V.Carrier}
variable {U W : Opens V.Carrier}

theorem MarkedMetricSection.principalSection_val (a : MarkedMetricSection s g U) (x : U) :
    (a.trivialization.principalSection x.val).val = a.lift x := by
  have h := a.trivialization_symm_actual x 1
  rw [inv_one, metricSpinRotate_one] at h
  rw [← a.trivialization.mk_symm (show x.val ∈ a.trivialization.baseSet from x.property)] at h
  exact h

theorem MarkedMetricSection.principalSection_sdiv (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) :
    b.trivialization.principalSection x.val /ₛ a.trivialization.principalSection x.val =
      (a.transition b x)⁻¹ := by
  apply (eq_smul_iff_sdiv_eq _ _ _).mp
  apply Subtype.ext
  rw [metricSpinFiber_smul_val, inv_inv, a.principalSection_val (Set.inclusion inf_le_left x),
    b.principalSection_val (Set.inclusion inf_le_right x)]
  exact (a.transition_spec b x).symm

theorem metricSpinAtlas_smooth_sdiv
    (e e' : Trivialization SpinPair (π SpinPair (MetricSpinFiber s g)))
    (he : MemTrivializationAtlas e) (he' : MemTrivializationAtlas e') :
    ContMDiffOn (𝓡 4) spinPairModel ∞ (fun x => e'.principalSection x /ₛ e.principalSection x)
      (e.baseSet ∩ e'.baseSet) := by
  obtain ⟨U,a,rfl⟩ := he.out
  obtain ⟨W,b,rfl⟩ := he'.out
  have hs : ContMDiff (𝓡 4) spinPairModel ∞ (fun y : ↥(U ⊓ W) =>
      b.trivialization.principalSection y.val /ₛ a.trivialization.principalSection y.val) :=
    (a.contMDiff_transition b).inv.congr fun y => a.principalSection_sdiv b y
  intro x hx
  exact ((contMDiffAt_subtype_iff (I := 𝓡 4) (I' := spinPairModel)
    (f := fun y => b.trivialization.principalSection y /ₛ a.trivialization.principalSection y)
    (x := (⟨x,hx⟩ : ↥(U ⊓ W)))).mp (hs _)).contMDiffWithinAt

variable (s g)
variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
variable (ρ : ContRepresentation ℝ SpinPair F)
variable (hρ : ContMDiff spinPairModel 𝓘(ℝ,F →L[ℝ] F) ∞ (fun p => ρ p))

/-- The associated fiber consists of equivariant functions on this actual marked torsor. -/
abbrev metricSpinAssociatedFiber (x : V.Carrier) := MetricSpinFiber s g x →ₑ[ρ.toRepresentation] F

private def nativeAtlas := {e : Trivialization SpinPair (π SpinPair (MetricSpinFiber s g)) |
  MemTrivializationAtlas e}

local notation "S" => metricSpinAssociatedFiber s g ρ
local notation "e₀" => trivializationAt SpinPair (MetricSpinFiber s g)
local notation "he₀" => (fun x : V.Carrier => (inferInstance : MemTrivializationAtlas (e₀ x)))
local notation "hx₀" => mem_baseSet_trivializationAt SpinPair (MetricSpinFiber s g)

/-- Topology of the associated bundle in its marked charts. -/
@[instance_reducible] def metricSpinAssociatedTopology : TopologicalSpace (TotalSpace F S) :=
  (ρ.associatedVectorPrebundle (P := MetricSpinFiber s g) hρ.continuous).totalSpaceTopology

@[instance_reducible] def metricSpinAssociatedFiberBundle :
    letI := metricSpinAssociatedTopology s g ρ hρ
    FiberBundle F S :=
  ρ.associatedFiberBundleOfAtlas hρ.continuous (nativeAtlas s g) (fun _ h => h) e₀ he₀ hx₀

theorem metricSpinAssociatedVectorBundle :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    VectorBundle ℝ F S :=
  ρ.associated_vector_bundle_of_atlas hρ.continuous (nativeAtlas s g) (fun _ h => h) e₀ he₀ hx₀

theorem metricSpinAssociatedSmooth :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    letI := metricSpinAssociatedVectorBundle s g ρ hρ
    ContMDiffVectorBundle ∞ F S (𝓡 4) :=
  ρ.associated_contMDiffVectorBundle_of_atlas (𝓡 4) spinPairModel ∞ hρ (nativeAtlas s g)
    (fun _ h => h) e₀ he₀ hx₀ (fun e he e' he' => metricSpinAtlas_smooth_sdiv e e' he he')

/-- The inner product is inherited from its invariant value in a marked frame. -/
def metricSpinAssociatedMetric (horth : ∀ p v w, inner ℝ (ρ p v) (ρ p w) = inner ℝ v w) :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    letI := metricSpinAssociatedVectorBundle s g ρ hρ
    ContMDiffRiemannianMetric (𝓡 4) ∞ F S :=
  ρ.associatedContMDiffRiemannianMetric (𝓡 4) ∞ hρ.continuous horth (nativeAtlas s g)
    (fun _ h => h) e₀ he₀ hx₀

end SmoothPoincare.Master3.RealTime
