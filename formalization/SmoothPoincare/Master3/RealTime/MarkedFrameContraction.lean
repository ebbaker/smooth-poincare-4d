import SmoothPoincare.Master3.RealTime.MarkedLeviCivita
import DifferentialGeometry.Geometry.Metric.OrthonormalFrame.Parseval

/-! # Contractions in marked metric frames

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-MS-E01-TRACE revision 1 at `2e38be1099cb`, using the M3 marked tangent
bases and the pinned DifferentialGeometry Parseval identity. Serving model
and effort are unavailable. The identities are pointwise in the actual metric.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry.Connection DifferentialGeometry.Topology
  TopologicalSpace
open scoped Manifold

namespace SmoothPoincare.Master3.RealTime.MarkedMetricSection

local notation "I₄" => 𝓡 4
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric I₄ V.Carrier} {U W : Opens V.Carrier}

/-- The metric trace of a vector-valued bilinear map agrees in the two
actual marked tangent bases at an overlap point. -/
theorem sum_diagonal_eq (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) {F : Type*} [AddCommMonoid F] [Module ℝ F]
    (B : TangentSpace I₄ x.val →ₗ[ℝ] TangentSpace I₄ x.val →ₗ[ℝ] F) :
    (∑ i, B (a.tangentBasis (Set.inclusion inf_le_left x) i)
      (a.tangentBasis (Set.inclusion inf_le_left x) i)) =
    ∑ i, B (b.tangentBasis (Set.inclusion inf_le_right x) i)
      (b.tangentBasis (Set.inclusion inf_le_right x) i) := by
  let xa : U := Set.inclusion inf_le_left x
  let xb : W := Set.inclusion inf_le_right x
  let : NeZero (Module.finrank ℝ E₄) := ⟨by simp⟩
  let rankIndex : Fin (Module.finrank ℝ E₄) ≃ Fin 4 := finCongr finrank_euclideanSpace_fin
  have orthonormal {O : Opens V.Carrier} (c : MarkedMetricSection s g O) (y : O)
      (i j : Fin (Module.finrank ℝ E₄)) :
      g.inner y.val (c.tangentBasis y (rankIndex i)) (c.tangentBasis y (rankIndex j)) =
        if i = j then 1 else 0 := by
    simp only [c.tangentBasis_orthonormal, rankIndex.injective.eq_iff]
  have expansion (v : TangentSpace I₄ x.val) :
      (∑ i, g.inner x.val (a.tangentBasis xa i) v • a.tangentBasis xa i) = v := by
    exact (rankIndex.sum_comp
      (fun i => g.inner x.val (a.tangentBasis xa i) v • a.tangentBasis xa i)).symm.trans
        (orthonormal_tangent_expansion g x.val
          (fun i => a.tangentBasis xa (rankIndex i)) (orthonormal a xa) v)
  calc
    (∑ i, B (a.tangentBasis xa i) (a.tangentBasis xa i)) =
        ∑ i : Fin (Module.finrank ℝ E₄),
          B (b.tangentBasis xb (rankIndex i)) (b.tangentBasis xb (rankIndex i)) :=
      parseval_family_sum_bilin_eq g x.val (a.tangentBasis xa) expansion
        (fun i => b.tangentBasis xb (rankIndex i)) (orthonormal b xb) B
    _ = ∑ i, B (b.tangentBasis xb i) (b.tangentBasis xb i) :=
      rankIndex.sum_comp (fun i => B (b.tangentBasis xb i) (b.tangentBasis xb i))

/-- The sum of squared norms of a linear map on the actual marked tangent
basis agrees in the two marked charts at an overlap point. -/
theorem sum_norm_sq_eq (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (L : TangentSpace I₄ x.val →ₗ[ℝ] F) :
    (∑ i, ‖L (a.tangentBasis (Set.inclusion inf_le_left x) i)‖ ^ 2) =
    ∑ i, ‖L (b.tangentBasis (Set.inclusion inf_le_right x) i)‖ ^ 2 := by
  have inner_eq (u v : F) : innerₗ F u v = inner ℝ u v := rfl
  simpa only [LinearMap.compl₁₂_apply, inner_eq, real_inner_self_eq_norm_sq]
    using a.sum_diagonal_eq b x ((innerₗ F).compl₁₂ L L)

end SmoothPoincare.Master3.RealTime.MarkedMetricSection
