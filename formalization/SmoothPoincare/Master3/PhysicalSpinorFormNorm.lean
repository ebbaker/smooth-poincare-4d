import SmoothPoincare.Master3.RealTime.AssociatedCliffordModel
import SmoothPoincare.Master3.RealTime.MarkedFrameContraction

/-! # The physical squared norm of a positive spinor-valued one-form

Prepared for Edward B. Baker III with OpenAI Codex, 5 December 2026
(America/New_York). F3-MS-E01-NORM revision 1 at `2e38be1099cb` with M3 and
the marked-frame contraction. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`. The issue specifies `gpt-6.2-sol` / ultra.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold Quaternion Topology

namespace SmoothPoincare.Master3

open RealTime

local notation "I₄" => 𝓡 4
local notation "F" => EuclideanSpace ℂ (Fin 2)

variable {M : ConnectedClosedOrientedManifold.{0} 4} (s : SpinLift M)
  (g : NormalizedMetric M)

local notation "S" => PositiveMetricHalfSpinFiber s g

/-- Quaternion evaluation in a marked frame preserves the physical fiber norm. -/
theorem positiveMetricHalfSpin_norm_eq_spinorEvaluation {U : Opens M.Carrier}
    (a : MarkedMetricSection s g.val U) (x : M.Carrier) (ψ : S x) :
    ‖ψ‖ = ‖a.spinorEvaluation x ψ‖ := by
  rw [positiveMetricHalfSpin_norm_eq_evaluation s g x (a.trivialization.principalSection x) ψ]
  change ‖ψ (a.trivialization.principalSection x)‖ =
    ‖complexHalfSpinCoordinates.symm (ψ (a.trivialization.principalSection x))‖
  exact (complexHalfSpinCoordinates.symm.norm_map _).symm

/-- The pointwise Hilbert–Schmidt square in the actual metric and positive spinor fiber. -/
def positiveSpinorFormNormSq (x : M.Carrier) (L : TangentSpace I₄ x →ₗ[ℝ] S x) : ℝ :=
  let a := markedChartAt s g.val x
  ∑ i, ‖L (a.frame.tangentBasis ⟨x, a.mem⟩ i)‖ ^ 2

/-- The same sum of squared physical norms is obtained in every actual marked frame. -/
theorem positiveSpinorFormNormSq_eq_sum {U : Opens M.Carrier}
    (a : MarkedMetricSection s g.val U) (x : U) (L : TangentSpace I₄ x.val →ₗ[ℝ] S x.val) :
    positiveSpinorFormNormSq s g x.val L = ∑ i, ‖L (a.tangentBasis x i)‖ ^ 2 := by
  let b := markedChartAt s g.val x.val
  let z : ↥(b.domain ⊓ U) := ⟨x.val, b.mem, x.property⟩
  let ev := a.spinorEvaluation (ρ := positiveComplexHalfSpinRepresentation) x.val
  unfold positiveSpinorFormNormSq
  simp only [positiveMetricHalfSpin_norm_eq_spinorEvaluation s g a]
  exact b.frame.sum_norm_sq_eq a z (ev.toLinearEquiv.toLinearMap.comp L)

/-- In every marked frame the same square is the sum of squared quaternion norms. -/
theorem positiveSpinorFormNormSq_eq_sum_quaternion {U : Opens M.Carrier}
    (a : MarkedMetricSection s g.val U) (x : U) (L : TangentSpace I₄ x.val →ₗ[ℝ] S x.val) :
    positiveSpinorFormNormSq s g x.val L =
      ∑ i, ‖a.spinorEvaluation x.val (L (a.tangentBasis x i))‖ ^ 2 := by
  rw [positiveSpinorFormNormSq_eq_sum s g a x L]
  simp only [positiveMetricHalfSpin_norm_eq_spinorEvaluation s g a]

theorem positiveSpinorFormNormSq_nonneg (x : M.Carrier)
    (L : TangentSpace I₄ x →ₗ[ℝ] S x) : 0 ≤ positiveSpinorFormNormSq s g x L :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

private theorem continuous_positiveSpinorFormNormSq_of_norms
    (L : ∀ x : M.Carrier, TangentSpace I₄ x →ₗ[ℝ] S x)
    (hL : ∀ {U : Opens M.Carrier} (a : MarkedMetricSection s g.val U) (x : U) (i : Fin 4),
      ContinuousAt (fun y => ‖L y (a.tangentColumn i y)‖) x.val) :
    Continuous (fun x => positiveSpinorFormNormSq s g x (L x)) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  let a := markedChartAt s g.val x
  have hc : ContinuousAt (fun y => ∑ i, ‖L y (a.frame.tangentColumn i y)‖ ^ 2) x :=
    tendsto_finsetSum _ fun i _ => (hL a.frame ⟨x, a.mem⟩ i).pow 2
  apply hc.congr
  filter_upwards [a.domain.isOpen.mem_nhds a.mem] with y hy
  rw [positiveSpinorFormNormSq_eq_sum s g a.frame ⟨y, hy⟩ (L y)]
  simp only [a.frame.tangentColumn_apply _ ⟨y, hy⟩]

/-- Continuity follows from continuity of the local quaternion coordinates evaluated
on the marked columns, so smooth local coordinates also suffice. -/
theorem continuous_positiveSpinorFormNormSq
    (L : ∀ x : M.Carrier, TangentSpace I₄ x →ₗ[ℝ] S x)
    (hL : ∀ {U : Opens M.Carrier} (a : MarkedMetricSection s g.val U) (x : U) (i : Fin 4),
      ContinuousAt (a.spinorValue (fun y => L y (a.tangentColumn i y))) x.val) :
    Continuous (fun x => positiveSpinorFormNormSq s g x (L x)) := by
  apply continuous_positiveSpinorFormNormSq_of_norms s g L
  intro U a x i
  simp only [positiveMetricHalfSpin_norm_eq_spinorEvaluation s g a]
  exact (hL a x i).norm

/-- Continuity also follows directly from continuity of each evaluated section
of the native positive half-spin bundle at each point in its marked chart. -/
theorem continuous_positiveSpinorFormNormSq_of_sections
    (L : ∀ x : M.Carrier, TangentSpace I₄ x →ₗ[ℝ] S x)
    (hL : ∀ {U : Opens M.Carrier} (a : MarkedMetricSection s g.val U) (x : U) (i : Fin 4),
      ContinuousAt (fun y => (⟨y, L y (a.tangentColumn i y)⟩ : TotalSpace F S)) x.val) :
    Continuous (fun x => positiveSpinorFormNormSq s g x (L x)) := by
  apply continuous_positiveSpinorFormNormSq_of_norms s g L
  intro U a x i
  let σ (y : M.Carrier) : TotalSpace F S := ⟨y, L y (a.tangentColumn i y)⟩
  have hs : ContinuousAt σ x.val := hL a x i
  have hn : ContinuousAt (fun z : TotalSpace F S => ‖z.snd‖) (σ x.val) :=
    (continuous_positiveMetricHalfSpin_norm s g).continuousAt
  exact hn.comp hs

end SmoothPoincare.Master3
