import SmoothPoincare.Master3.RealTime.MetricCliffordIdentities

/-! # Volume and one self-dual generator in the marked oriented frame

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-MS-E01-CHIRALITY revision 1 at `fcf83d50164b`, with the signed M2 atlas
and the M4 Clifford multiplication. The issue specifies gpt-6.2-sol / ultra.
The products use the actual projected frame in the order `1,i,j,k`.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime.MarkedMetricSection

open SpinFour

variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}
variable {g : SmoothRiemannianMetric (𝓡 4) M.Carrier} {U : Opens M.Carrier}

private abbrev standardQuaternion (j : Fin 4) : ℍ :=
  Quaternion.linearIsometryEquivTuple.symm (EuclideanSpace.basisFun (Fin 4) ℝ j)

private theorem standardQuaternion_eq (j : Fin 4) :
    standardQuaternion j = ![(1 : ℍ), axisI, axisJ, axisK] j := by
  fin_cases j <;> apply Quaternion.ext <;>
    norm_num [standardQuaternion, Quaternion.linearIsometryEquivTuple_symm_apply,
      EuclideanSpace.basisFun_apply, Pi.single_apply, axisI, axisJ, axisK]

private theorem columnAction_eval (a : MarkedMetricSection s g U) (c : HalfSpinSide)
    (x : U) (j : Fin 4) (ψ : MetricHalfSpinFiber s g c x.val) :
    a.spinorEvaluation x.val (metricClifford s g c x.val (a.tangentBasis x j) ψ) =
      c.cliffordSymbol (standardQuaternion j) * a.spinorEvaluation x.val ψ := by
  rw [metricClifford_eval c a x, a.tangentQuaternion_basis]

private theorem symbol_positive (j : Fin 4) :
    HalfSpinSide.positive.cliffordSymbol (standardQuaternion j) =
      ![(-1 : ℍ), axisI, axisJ, axisK] j := by
  rw [standardQuaternion_eq]
  change -star (![(1 : ℍ), axisI, axisJ, axisK] j) = _
  fin_cases j <;> apply Quaternion.ext <;> norm_num [axisI, axisJ, axisK]

private theorem symbol_negative (j : Fin 4) :
    HalfSpinSide.negative.cliffordSymbol (standardQuaternion j) =
      ![(1 : ℍ), axisI, axisJ, axisK] j :=
  standardQuaternion_eq j

private theorem axisJ_mul_axisK : axisJ * axisK = axisI := by
  apply Quaternion.ext <;> norm_num [axisI, axisJ, axisK]

private theorem axisI_mul_axisI : axisI * axisI = -1 := by
  apply Quaternion.ext <;> norm_num [axisI]

/-- The marked ordered Clifford volume acts by minus the identity on the
actual positive associated half. -/
theorem metricClifford_volume_positive (a : MarkedMetricSection s g U) (x : U)
    (ψ : MetricHalfSpinFiber s g .positive x.val) :
    metricClifford s g .negative x.val (a.tangentBasis x 0)
      (metricClifford s g .positive x.val (a.tangentBasis x 1)
        (metricClifford s g .negative x.val (a.tangentBasis x 2)
          (metricClifford s g .positive x.val (a.tangentBasis x 3) ψ))) = -ψ := by
  apply (a.spinorEvaluation (ρ := HalfSpinSide.positive.representation) x.val).injective
  erw [a.columnAction_eval .negative x 0, a.columnAction_eval .positive x 1,
    a.columnAction_eval .negative x 2, a.columnAction_eval .positive x 3]
  rw [(a.spinorEvaluation (ρ := HalfSpinSide.positive.representation) x.val).map_neg ψ]
  erw [symbol_negative 0, symbol_positive 1, symbol_negative 2, symbol_positive 3]
  change (1 : ℍ) * (axisI * (axisJ * (axisK * a.spinorEvaluation x.val ψ))) = _
  rw [one_mul, ← mul_assoc axisJ axisK, axisJ_mul_axisK, ← mul_assoc axisI axisI,
    axisI_mul_axisI, neg_mul, one_mul]

/-- The marked ordered Clifford volume acts by the identity on the
actual negative associated half. -/
theorem metricClifford_volume_negative (a : MarkedMetricSection s g U) (x : U)
    (ψ : MetricHalfSpinFiber s g .negative x.val) :
    metricClifford s g .positive x.val (a.tangentBasis x 0)
      (metricClifford s g .negative x.val (a.tangentBasis x 1)
        (metricClifford s g .positive x.val (a.tangentBasis x 2)
          (metricClifford s g .negative x.val (a.tangentBasis x 3) ψ))) = ψ := by
  apply (a.spinorEvaluation (ρ := HalfSpinSide.negative.representation) x.val).injective
  erw [a.columnAction_eval .positive x 0, a.columnAction_eval .negative x 1,
    a.columnAction_eval .positive x 2, a.columnAction_eval .negative x 3]
  erw [symbol_positive 0, symbol_negative 1, symbol_positive 2, symbol_negative 3]
  change (-1 : ℍ) * (axisI * (axisJ * (axisK * a.spinorEvaluation x.val ψ))) = _
  rw [← mul_assoc axisJ axisK, axisJ_mul_axisK, ← mul_assoc axisI axisI,
    axisI_mul_axisI, neg_mul, neg_mul, one_mul, one_mul, neg_neg]

/-- Evaluation of the marked self-dual generator
`e⁰ ∧ e¹ + e² ∧ e³` on the positive half. -/
theorem metricClifford_selfDual01_positive_eval (a : MarkedMetricSection s g U) (x : U)
    (ψ : MetricHalfSpinFiber s g .positive x.val) :
    a.spinorEvaluation x.val
      (metricClifford s g .negative x.val (a.tangentBasis x 0)
          (metricClifford s g .positive x.val (a.tangentBasis x 1) ψ) +
        metricClifford s g .negative x.val (a.tangentBasis x 2)
          (metricClifford s g .positive x.val (a.tangentBasis x 3) ψ)) =
      (2 : ℝ) • (axisI * a.spinorEvaluation x.val ψ) := by
  erw [(a.spinorEvaluation (ρ := HalfSpinSide.positive.representation) x.val).map_add _ _,
    a.columnAction_eval .negative x 0, a.columnAction_eval .positive x 1,
    a.columnAction_eval .negative x 2, a.columnAction_eval .positive x 3]
  erw [symbol_negative 0, symbol_positive 1, symbol_negative 2, symbol_positive 3]
  let w := a.spinorEvaluation x.val ψ
  change (1 : ℍ) * (axisI * w) + axisJ * (axisK * w) = (2 : ℝ) • (axisI * w)
  rw [one_mul, ← mul_assoc axisJ axisK, axisJ_mul_axisK, two_smul]

/-- The same marked self-dual generator annihilates the negative half. -/
theorem metricClifford_selfDual01_negative_eval (a : MarkedMetricSection s g U) (x : U)
    (ψ : MetricHalfSpinFiber s g .negative x.val) :
    a.spinorEvaluation x.val
      (metricClifford s g .positive x.val (a.tangentBasis x 0)
          (metricClifford s g .negative x.val (a.tangentBasis x 1) ψ) +
        metricClifford s g .positive x.val (a.tangentBasis x 2)
          (metricClifford s g .negative x.val (a.tangentBasis x 3) ψ)) = 0 := by
  erw [(a.spinorEvaluation (ρ := HalfSpinSide.negative.representation) x.val).map_add _ _,
    a.columnAction_eval .positive x 0, a.columnAction_eval .negative x 1,
    a.columnAction_eval .positive x 2, a.columnAction_eval .negative x 3]
  erw [symbol_positive 0, symbol_negative 1, symbol_positive 2, symbol_negative 3]
  let w := a.spinorEvaluation x.val ψ
  change (-1 : ℍ) * (axisI * w) + axisJ * (axisK * w) = 0
  rw [neg_mul, one_mul, ← mul_assoc axisJ axisK, axisJ_mul_axisK, neg_add_cancel]

end SmoothPoincare.Master3.RealTime.MarkedMetricSection
