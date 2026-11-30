import SmoothPoincare.MasterTwo.WeightedPartitionSobolev
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! # Intrinsic order-zero localization for the actual scalar/negative target
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and the reviewed marked target. -/
noncomputable section
open DifferentialGeometry MeasureTheory Set
open scoped Manifold Topology ContDiff

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  {J : Type*} [Fintype J] (χ : SmoothPartitionOfUnity J I (poleOpen p) univ)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem partitionSquare_bounds (x : poleOpen p) :
    (∑ i, (χ i x)^2) ≤ 1 ∧ 1 ≤ (Fintype.card J : ℝ) * ∑ i, (χ i x)^2 := by
  have hs : ∑ i, χ i x = 1 := by simpa only [finsum_eq_sum_of_fintype] using χ.sum_eq_one (mem_univ x)
  constructor
  · refine (Finset.sum_le_sum (g := fun i => χ i x) fun i _ => ?_).trans_eq hs
    have hs := mul_le_mul_of_nonneg_left (χ.le_one i x) (χ.nonneg i x)
    simpa only [sq, mul_one] using hs
  · simpa [nsmul_eq_mul, hs, mul_comm] using
      Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : J => (1 : ℝ)) (fun i => χ i x)

/-- No frame or inverse-frame constants are inputs to this intrinsic target
comparison. The chart cutoffs are the actual finite smooth partition. -/
def physicalPartitionTarget (δ : ℝ) : OverlapTestPairing (poleGaugeTargetPairing I d e δ) where
  cutoff := fun _ => 1
  cutoff_continuous := continuous_const
  cutoff_nonneg := fun _ => zero_le_one
  cutoff_le_one := fun _ => le_rfl
  endPairing x := (∑ i, (χ i x)^2) • (poleGaugeTargetPairing I d e δ).pairing x
  end_symmetric x _ u v := by
    exact congrArg ((∑ i, (χ i x)^2) * ·) ((poleGaugeTargetPairing I d e δ).symm x u v)
  end_continuous u v := continuous_const.mul
    ((continuous_finsetSum _ fun i _ => (χ i).contMDiff.continuous.pow 2).mul
      ((poleGaugeTargetPairing I d e δ).continuous u v))
  constant := max 1 (Fintype.card J : ℝ)
  one_le_constant := le_max_left _ _
  compare x _ u := by
    let Q := poleGaugeTargetPairing I d e δ
    change (∑ i, (χ i x)^2) * Q.pairing x u u ≤ _ ∧ Q.pairing x u u ≤ _ * ((∑ i, (χ i x)^2) * _)
    have hp := Q.nonneg x u
    have hχ := partitionSquare_bounds χ x
    constructor
    · exact mul_le_mul_of_nonneg_right (hχ.1.trans (le_max_left ..)) hp
    · calc
        _ = 1 * Q.pairing x u u := (one_mul _).symm
        _ ≤ ((Fintype.card J : ℝ) * ∑ i, (χ i x)^2) * Q.pairing x u u :=
          mul_le_mul_of_nonneg_right hχ.2 hp
        _ ≤ _ := by
          rw [mul_assoc]
          exact mul_le_mul_of_nonneg_right (le_max_right ..) (mul_nonneg (Finset.sum_nonneg fun _ _ => sq_nonneg _) hp)

set_option backward.isDefEq.respectTransparency false in
omit [SigmaCompactSpace (poleOpen p)] in
/-- The sum of the physical squared energies of the localized sections is the
pointwise pairing defining the partition completion. -/
theorem physicalPartitionTarget_energy (δ : ℝ) (x : poleOpen p) (u : poleGaugeTargetTests I d) :
    (physicalPartitionTarget d e χ δ).pairing.pairing x u u =
      ∑ i, poleGaugeTargetIntegrand I d e δ
        (χ i x • (u.val.1 x, (u.val.2 x : PoleTwoForm)))
        (χ i x • (u.val.1 x, (u.val.2 x : PoleTwoForm))) x := by
  rw [OverlapTestPairing.pairing_apply]
  change (1-1)*_ + 1*((∑ i, (χ i x)^2) * (poleGaugeTargetPairing I d e δ).pairing x u u) = _
  rw [sub_self, zero_mul, zero_add, one_mul, Finset.sum_mul, poleGaugeTargetPairing_eq]
  apply Finset.sum_congr rfl
  intro i _
  simp only [poleGaugeTargetIntegrand, Prod.smul_fst, Prod.smul_snd, map_smul, smul_apply, smul_eq_mul]
  ring

/-- The completion in this finite partition norm is canonically the original
physical target at each weight, even for tests crossing chart overlaps. -/
def physicalPartitionTargetEquiv (δ : ℝ) :
    PoleGaugeL2Completion I d e δ ≃L[ℝ] IntegratedTestCompletion (physicalPartitionTarget d e χ δ).pairing μ :=
  integratedOverlapEquiv _ μ

end SmoothPoincare.MasterTwo
