import SmoothPoincare.Master3.RealTime.MetricHalfSpinConnection

/-! # Regularity tests in marked spinor coordinates

Prepared for Edward B. Baker III with OpenAI Codex, 5 December 2026
(America/New_York). F3-MS-E01-REG revision 1 at `2e38be1099cb`, with the
M3 descended connection. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`. The issue specifies `gpt-6.2-sol` / ultra.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "I₄" => 𝓡 4
local notation "F" => EuclideanSpace ℂ (Fin 2)

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
  {g : SmoothRiemannianMetric I₄ V.Carrier} {U : Opens V.Carrier}
  {ρ : ContRepresentation ℝ SpinPair F}

local notation "S" => metricSpinAssociatedFiber s g ρ

/-- A section is smooth at a point of a marked chart exactly when its quaternion coordinate
function is smooth there. This uses the native associated bundle trivialization. -/
theorem MarkedMetricSection.contMDiffAt_spinorValue_iff (a : MarkedMetricSection s g U)
    (hρ : ContMDiff spinPairModel 𝓘(ℝ, F →L[ℝ] F) ∞ (fun p => ρ p))
    {σ : ∀ y, S y} {x : V.Carrier} (hx : x ∈ U) :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    letI := metricSpinAssociatedVectorBundle s g ρ hρ
    ContMDiffAt I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, F)) ∞
      (fun y => (⟨y, σ y⟩ : TotalSpace F S)) x ↔
      ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞ (a.spinorValue σ) x := by
  let := metricSpinAssociatedTopology s g ρ hρ
  let := metricSpinAssociatedFiberBundle s g ρ hρ
  let := metricSpinAssociatedVectorBundle s g ρ hρ
  let := metricSpinAssociatedSmooth s g ρ hρ
  let := a.mem_trivializationAtlas
  let e : Trivialization F (π F S) := ρ.toRepresentation.associatedTrivialization
    ((hρ.continuous.comp continuous_fst).clm_apply continuous_snd) a.trivialization
  have : MemTrivializationAtlas (E := S) e := ⟨a.trivialization, a.mem_trivializationAtlas, rfl⟩
  have he : x ∈ e.baseSet := hx
  rw [e.contMDiffAt_section_iff he]
  change ContMDiffAt I₄ 𝓘(ℝ, F) ∞ (fun y => σ y (a.trivialization.principalSection y)) x ↔
    ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞ (a.spinorValue σ) x
  constructor
  · intro h
    let hforward := complexHalfSpinCoordinates.symm.toContinuousLinearEquiv.toContinuousLinearMap
    exact (hforward.contMDiff (n := ∞)).contMDiffAt.comp x h
  · intro h
    let hback := complexHalfSpinCoordinates.toContinuousLinearEquiv.toContinuousLinearMap
    have hc := (hback.contMDiff (n := ∞)).contMDiffAt.comp x h
    change ContMDiffAt I₄ 𝓘(ℝ, F) ∞
      (fun y => complexHalfSpinCoordinates
        (complexHalfSpinCoordinates.symm (σ y (a.trivialization.principalSection y)))) x at hc
    simpa only [LinearIsometryEquiv.apply_symm_apply] using hc

end SmoothPoincare.Master3.RealTime

namespace SmoothPoincare.Master3

open RealTime

local notation "I₄" => 𝓡 4
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}

/-- In any marked chart, the normalized pair's covariant derivative along a tangent field
smooth at the point has smooth quaternion coordinates there. -/
theorem NormalizedMetricSpinorPair.contMDiffAt_covariantDerivative_spinorValue
    (p : NormalizedMetricSpinorPair s) {U : Opens M.Carrier}
    (a : MarkedMetricSection s p.1.val U) {x : M.Carrier} (hx : x ∈ U)
    {Y : ∀ y : M.Carrier, TangentSpace I₄ y}
    (hY : ContMDiffAt I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
      (fun y => (⟨y, Y y⟩ : TangentBundle I₄ M.Carrier)) x) :
    ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞
      (a.spinorValue (fun y => p.covariantDerivative y (Y y))) x := by
  apply (a.contMDiffAt_spinorValue_iff contMDiff_positiveComplexHalfSpinRepresentation hx).mp
  exact (p.contMDiff_covariantDerivative x).clm_bundle_apply hY

/-- The direction can be a column of another marked chart through the point. -/
theorem NormalizedMetricSpinorPair.contMDiffAt_covariantDerivative_tangentColumn
    (p : NormalizedMetricSpinorPair s) {U W : Opens M.Carrier}
    (a : MarkedMetricSection s p.1.val U) (b : MarkedMetricSection s p.1.val W)
    {x : M.Carrier} (hx : x ∈ U) (hy : x ∈ W) (j : Fin 4) :
    ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞
      (a.spinorValue (fun y => p.covariantDerivative y (b.tangentColumn j y))) x :=
  p.contMDiffAt_covariantDerivative_spinorValue a hx
    ((b.contMDiffOn_tangentColumn j).contMDiffAt (W.isOpen.mem_nhds hy))

end SmoothPoincare.Master3
