import SmoothPoincare.Master3.PhysicalSpinorFormNorm
import SmoothPoincare.Master3.PhysicalTwistorProjection
import DifferentialGeometry.Geometry.Metric.Duality

/-! # The projected cutoff term in the positive half-spin fiber

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-CHI-E02 revision 1 at `7ec81814aea7` with M4. The issue specifies
gpt-6.2-sol / ultra. This is the pointwise identity in the concentration
chapter (`eq:profile-projection`), with an arbitrary spinor length.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open DifferentialGeometry.Geometry.Operator
open scoped Manifold Quaternion

namespace SmoothPoincare.Master3

open RealTime

local notation "I₄" => 𝓡 4

private theorem cutoffQuaternion_column_sq (e v w : ℍ) (c : ℝ)
    (he : ‖e‖ ^ 2 = 1) (hc : inner ℝ e v = c) :
    ‖c • w + (1/4 : ℝ) • (e * (-star v * w))‖ ^ 2 =
      ((1/2 : ℝ) * c ^ 2 + (1/16 : ℝ) * ‖v‖ ^ 2) * ‖w‖ ^ 2 := by
  let y := e * star v
  have hy : y.re = c := hc
  have hnorm (q : ℍ) : Quaternion.normSq q = ‖q‖ ^ 2 := by
    rw [Quaternion.normSq_eq_norm_mul_self, pow_two]
  have hySq : Quaternion.normSq y = ‖v‖ ^ 2 := by
    rw [hnorm, show y = e * star v from rfl, norm_mul, Quaternion.norm_star, mul_pow, he, one_mul]
  have hfactor : c • w + (1/4 : ℝ) • (e * (-star v * w)) =
      ((c : ℍ) + (-1/4 : ℝ) • y) * w := by
    rw [add_mul, smul_mul_assoc, Quaternion.coe_mul_eq_smul, ← mul_assoc, mul_neg, neg_mul,
      smul_neg, neg_div, neg_smul]
  rw [hfactor, norm_mul, mul_pow, ← hnorm, Quaternion.normSq_add, Quaternion.normSq_coe,
    Quaternion.normSq_smul, hySq, Quaternion.star_smul, Quaternion.coe_mul_eq_smul,
    Quaternion.re_smul, Quaternion.re_smul, Quaternion.re_star, hy]
  ring

variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}
  {g : NormalizedMetric M}

-- The every-frame evaluation formulas avoid unfolding the associated-bundle action.
attribute [local irreducible] metricClifford positiveCliffordTrace

set_option backward.isDefEq.respectTransparency false in
/-- The physical Hilbert–Schmidt square of the projected tensor `α ⊗ ψ` is
`3/4` times the dual metric square of `α` times the positive fiber square of `ψ`.
This computation holds in each marked orthonormal frame. -/
theorem positiveTwistorProjection_rankOne_normSq_eq_frame {U : Opens M.Carrier}
    (a : MarkedMetricSection s g.val U) (x : U)
    (α : TangentSpace I₄ x.val →ₗ[ℝ] ℝ) (ψ : PositiveMetricHalfSpinFiber s g x.val) :
    positiveSpinorFormNormSq s g x.val
        (positiveTwistorProjection s g.val x.val (α.smulRight ψ)) =
      (3/4 : ℝ) * g.val.inner x.val (metricSharp g.val x.val α) (metricSharp g.val x.val α) *
        ‖ψ‖ ^ 2 := by
  let e := a.tangentBasis x
  let v := metricSharp g.val x.val α
  let q := a.tangentQuaternion x v
  let w := a.spinorEvaluation x.val ψ
  have hα (i : Fin 4) : g.val.inner x.val (e i) v = α (e i) :=
    inner_metricSharp_right g.val x.val α (e i)
  have hexpand : (∑ i, α (e i) • e i) = v := by
    have hrepr (i : Fin 4) : e.repr v i = g.val.inner x.val (e i) v := by
      classical
      nth_rw 2 [← e.sum_repr v]
      simp only [map_sum, map_smul, smul_eq_mul, a.tangentBasis_orthonormal, e]
      simp [mul_ite]
    simpa only [hrepr, hα] using e.sum_repr v
  have hsum : (∑ i, α (e i) ^ 2) = g.val.inner x.val v v := by
    calc
      (∑ i, α (e i) ^ 2) = α (∑ i, α (e i) • e i) := by
        simp only [map_sum, map_smul, smul_eq_mul, pow_two]
      _ = g.val.inner x.val v v := by
        rw [hexpand, inner_metricSharp]
  have htrace : positiveCliffordTrace s g.val x.val (α.smulRight ψ) =
      positiveMetricClifford s g.val x.val v ψ := by
    rw [positiveCliffordTrace_eq_frame a x]
    let A := positiveMetricClifford s g.val x.val
    change (∑ i, A (e i) (α (e i) • ψ)) = A v ψ
    calc
      (∑ i, A (e i) (α (e i) • ψ)) = ∑ i, A (α (e i) • e i) ψ := by
        simp only [map_smul, LinearMap.smul_apply]
      _ = A (∑ i, α (e i) • e i) ψ := by rw [map_sum, LinearMap.sum_apply]
      _ = A v ψ := congrArg (fun X => A X ψ) hexpand
  have hcolumn (i : Fin 4) :
      ‖a.spinorEvaluation x.val
        (positiveTwistorProjection s g.val x.val (α.smulRight ψ) (e i))‖ ^ 2 =
        ((1/2 : ℝ) * α (e i) ^ 2 + (1/16 : ℝ) * ‖q‖ ^ 2) * ‖w‖ ^ 2 := by
    have hpos : a.spinorEvaluation x.val (positiveMetricClifford s g.val x.val v ψ) =
        -star q * w := metricClifford_eval .positive a x v ψ
    have hneg (z : MetricHalfSpinFiber s g.val .negative x.val) :
        a.spinorEvaluation x.val (negativeMetricClifford s g.val x.val (e i) z) =
        a.tangentQuaternion x (e i) * a.spinorEvaluation x.val z :=
      metricClifford_eval .negative a x (e i) z
    rw [positiveTwistorProjection_apply, htrace, map_add, map_smul, hneg, hpos]
    change ‖a.spinorEvaluation x.val (α (e i) • ψ) +
      (1/4 : ℝ) • (a.tangentQuaternion x (e i) * (-star q * w))‖ ^ 2 = _
    rw [map_smul]
    apply cutoffQuaternion_column_sq
    · simpa [e, a.tangentBasis_orthonormal] using a.tangentQuaternion_norm_sq x (e i)
    · rw [a.tangentQuaternion_inner, hα]
  refine (positiveSpinorFormNormSq_eq_sum_quaternion s g a x _).trans ?_
  refine (Finset.sum_congr rfl (fun i _ => hcolumn i)).trans ?_
  simp only [← Finset.sum_mul, Finset.sum_add_distrib, ← Finset.mul_sum, hsum,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat]
  change ((1/2 : ℝ) * g.val.inner x.val v v + 4 * (1/16 : ℝ) * ‖q‖ ^ 2) *
    ‖a.spinorEvaluation x.val ψ‖ ^ 2 = (3/4 : ℝ) * g.val.inner x.val v v * ‖ψ‖ ^ 2
  rw [show ‖q‖ ^ 2 = g.val.inner x.val v v from a.tangentQuaternion_norm_sq x v,
    ← positiveMetricHalfSpin_norm_eq_spinorEvaluation s g a x.val ψ]
  ring

/-- The rank-one cutoff square at any point of the fixed carrier. -/
theorem positiveTwistorProjection_rankOne_normSq (s : SpinLift M) (g : NormalizedMetric M)
    (x : M.Carrier) (α : TangentSpace I₄ x →ₗ[ℝ] ℝ) (ψ : PositiveMetricHalfSpinFiber s g x) :
    positiveSpinorFormNormSq s g x (positiveTwistorProjection s g.val x (α.smulRight ψ)) =
      (3/4 : ℝ) * g.val.inner x (metricSharp g.val x α) (metricSharp g.val x α) * ‖ψ‖ ^ 2 := by
  let a := markedChartAt s g.val x
  exact positiveTwistorProjection_rankOne_normSq_eq_frame a.frame ⟨x, a.mem⟩ α ψ

/-- The cutoff coefficient for a pointwise unit positive spinor. -/
theorem positiveTwistorProjection_rankOne_normSq_of_unit (s : SpinLift M) (g : NormalizedMetric M)
    (x : M.Carrier) (α : TangentSpace I₄ x →ₗ[ℝ] ℝ) (ψ : PositiveMetricHalfSpinFiber s g x)
    (hψ : ‖ψ‖ = 1) :
    positiveSpinorFormNormSq s g x (positiveTwistorProjection s g.val x (α.smulRight ψ)) =
      (3/4 : ℝ) * g.val.inner x (metricSharp g.val x α) (metricSharp g.val x α) := by
  rw [positiveTwistorProjection_rankOne_normSq, hψ, one_pow, mul_one]

end SmoothPoincare.Master3
