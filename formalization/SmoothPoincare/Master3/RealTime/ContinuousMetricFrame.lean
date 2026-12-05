import SmoothPoincare.Master3.RealTime.SymmetricMetricFrame
import SmoothPoincare.Master3.RealTime.SymmetricFrameContinuity

/-! # Continuity of the symmetric metric frame family

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. Input cut
`1c7c4dc8b301` with the companion matrix and tangent-frame comparisons for
Bourguignon–Gauduchon (1992), Proposition 1.1. Continuity of the Gram matrix
in the supplied moving frame is a hypothesis.
-/

set_option autoImplicit false

open Bundle DifferentialGeometry DifferentialGeometry.Topology Manifold
open scoped Manifold Topology

namespace SmoothPoincare.Master3.RealTime

local notation "E₄" => EuclideanSpace ℝ (Fin 4)

/-- The positive orthonormal frames depend continuously on the reference
frames and on the metric Gram matrices in those frames. -/
theorem continuous_symmetricMetricFrame {X : Type*} [TopologicalSpace X]
    {V : ConnectedClosedOrientedManifold.{0} 4}
    (g : X → SmoothRiemannianMetric (𝓡 4) V.Carrier) (a : X → PositiveFrame V)
    (ha : Continuous a) (hGram : Continuous (fun p => metricFrameGram (g p) (a p))) :
    Continuous (fun p => (symmetricMetricFrame (g p) (a p)).val) := by
  let B (q : X) := symmetricFrameMatrix (metricFrameGram (g q) (a q))
  have hB : Continuous B :=
    symmetricFrameMatrix_continuousOn.comp_continuous hGram
      fun q => metricFrameGram_posDef (g q) (a q)
  have hPoint : Continuous (fun q => (a q).point) := PositiveFrame.projection.continuous.comp ha
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro j
  apply continuous_iff_continuousAt.mpr
  intro p
  let e := trivializationAt E₄ (TangentSpace (𝓡 4)) (a p).point
  apply (FiberBundle.continuousAt_totalSpace E₄ _).2
  refine ⟨hPoint.continuousAt, ?_⟩
  have hBase : ∀ᶠ q in 𝓝 p, (a q).point ∈ e.baseSet :=
    hPoint.continuousAt (e.open_baseSet.mem_nhds (mem_baseSet_trivializationAt _ _ _))
  have hCol (i : Fin 4) : ContinuousAt (fun q => (e ((a q).columns i)).2) p := by
    have h : Continuous (fun q => (a q).columns i) :=
      (continuous_apply i).comp (PositiveFrame.continuous_columns.comp ha)
    exact ((FiberBundle.continuousAt_totalSpace E₄ _).mp h.continuousAt).2
  have hCoefficient (i : Fin 4) : Continuous (fun q => B q i j) :=
    (continuous_apply j).comp ((continuous_apply i).comp hB)
  have hSum : ContinuousAt (fun q => ∑ i, B q i j • (e ((a q).columns i)).2) p :=
    tendsto_finsetSum _ fun i _ => (hCoefficient i).continuousAt.smul (hCol i)
  apply hSum.congr
  filter_upwards [hBase] with q hq
  change (∑ i, B q i j • (e ((a q).columns i)).2) =
    (e ⟨(a q).point, (symmetricMetricFrame (g q) (a q)).val.basis j⟩).2
  simp only [B, PositiveFrame.columns, symmetricMetricFrame_basis_apply,
    ← Trivialization.continuousLinearMapAt_apply_of_mem ℝ e hq, map_sum, map_smul]

end SmoothPoincare.Master3.RealTime
