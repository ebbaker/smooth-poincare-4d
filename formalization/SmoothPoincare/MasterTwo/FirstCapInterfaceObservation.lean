import Mathlib.Analysis.Normed.Operator.Extend
import Mathlib.Analysis.Real.Pi.Bounds
import SmoothPoincare.MasterTwo.ExteriorCoupledObservation

/-! # Transfer of the original first-cap observation through the first seam

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
The physical realizations of the dense chiral maps, Green identity and trace
regularity are given in `FIRST_CAP_INTERFACE_20261201.md`.
-/

noncomputable section

open Set Filter
open scoped InnerProductSpace Topology

namespace SmoothPoincare.MasterTwo

section Transfer

variable {C HPlus HMinus : Type*} [AddCommGroup C] [Module ℝ C]
  [NormedAddCommGroup HPlus] [NormedSpace ℝ HPlus] [CompleteSpace HPlus]
  [NormedAddCommGroup HMinus] [NormedSpace ℝ HMinus] [CompleteSpace HMinus]

/-- Compact Stokes gives equal norms for the two chiral derivatives.
When each range is dense, the transfer extends to the complete chiral spaces. -/
def firstCapChiralTransfer (plus : C →ₗ[ℝ] HPlus) (minus : C →ₗ[ℝ] HMinus)
    (hPlus : DenseRange plus) (hMinus : DenseRange minus)
    (hNorm : ∀ c, ‖minus c‖ = ‖plus c‖) : HPlus ≃ₗᵢ[ℝ] HMinus := by
  let transfer := minus.extendOfIsometry hPlus hNorm
  have hDense : DenseRange transfer := hMinus.mono (by
    rintro x ⟨c, rfl⟩
    exact ⟨plus c, LinearMap.extendOfIsometry_eq minus hPlus hNorm c⟩)
  have hClosed : IsClosed (range transfer) := transfer.isometry.isClosedEmbedding.isClosed_range
  apply LinearIsometryEquiv.ofSurjective transfer
  intro y
  have hy := hDense y
  rw [hClosed.closure_eq] at hy
  exact hy

@[simp]
theorem firstCapChiralTransfer_apply (plus : C →ₗ[ℝ] HPlus) (minus : C →ₗ[ℝ] HMinus)
    (hPlus : DenseRange plus) (hMinus : DenseRange minus) (hNorm : ∀ c, ‖minus c‖ = ‖plus c‖)
    (c : C) : firstCapChiralTransfer plus minus hPlus hMinus hNorm (plus c) = minus c :=
  LinearMap.extendOfIsometry_eq minus hPlus hNorm c

/-- The same cutoff approximation to the weighted correction gives both
chiral limits. The continued map sends the positive residual to the negative source. -/
theorem firstCapChiralTransfer_residual (plus : C →ₗ[ℝ] HPlus) (minus : C →ₗ[ℝ] HMinus)
    (hPlus : DenseRange plus) (hMinus : DenseRange minus) (hNorm : ∀ c, ‖minus c‖ = ‖plus c‖)
    {ι : Type*} {filter : Filter ι} [NeBot filter] (cutoff : ι → C) {R : HPlus} {r : HMinus}
    (hR : Tendsto (plus ∘ cutoff) filter (𝓝 R))
    (hr : Tendsto (minus ∘ cutoff) filter (𝓝 (-r))) :
    firstCapChiralTransfer plus minus hPlus hMinus hNorm R = -r := by
  let transfer := firstCapChiralTransfer plus minus hPlus hMinus hNorm
  refine tendsto_nhds_unique ?_ hr
  have h := (transfer.continuous.tendsto R).comp hR
  exact h.congr fun i => firstCapChiralTransfer_apply plus minus hPlus hMinus hNorm (cutoff i)

end Transfer

section Observation

variable {HPlus HMinus : Type*} [NormedAddCommGroup HPlus] [InnerProductSpace ℝ HPlus]
  [NormedAddCommGroup HMinus] [InnerProductSpace ℝ HMinus]

/-- Certifying the positive-chiral mismatch certifies the same error in the
anti-self-dual field used in the exterior integral. -/
theorem firstCapChiralTransfer_errorNorm (transfer : HPlus ≃ₗᵢ[ℝ] HMinus)
    (kernel positiveTrial : HPlus) :
    ‖transfer kernel - transfer positiveTrial‖ = ‖kernel - positiveTrial‖ := by
  rw [← map_sub, transfer.norm_map]

/-- The retained value on the cap is the signed pairing with the actual
negative residual. A compact trial for the adjoint observation is charged
by its positive-chiral mismatch against the retained kernel. -/
theorem firstCapChiralTransfer_observation (transfer : HPlus ≃ₗᵢ[ℝ] HMinus)
    {R : HPlus} {r : HMinus} (hResidual : transfer R = -r) (kernel positiveTrial : HPlus) :
    ⟪kernel, R⟫_ℝ = -⟪transfer kernel, r⟫_ℝ ∧
      |⟪kernel, R⟫_ℝ - (-⟪transfer positiveTrial, r⟫_ℝ)| ≤
        ‖r‖ * ‖kernel - positiveTrial‖ := by
  have hExact (v : HPlus) : ⟪v, R⟫_ℝ = -⟪transfer v, r⟫_ℝ := by
    rw [← transfer.inner_map_map, hResidual, inner_neg_right]
  have hNorm : ‖R‖ = ‖r‖ := by rw [← transfer.norm_map R, hResidual, norm_neg]
  refine ⟨hExact kernel, ?_⟩
  rw [← hExact positiveTrial, ← inner_sub_left, ← hNorm, mul_comm]
  exact abs_real_inner_le_norm _ _

/-- A supported measurement on the part of the cap outside the product
forces a uniform lower bound on the norm of the transferred field there. -/
theorem firstCapChiralTransfer_outerNorm {restricted direction : HMinus}
    (hPair : 1 / 2 < ⟪restricted, direction⟫_ℝ) (hDirection : ‖direction‖ < 5000) :
    1 / 10000 < ‖restricted‖ := by
  have hBound := (le_abs_self _).trans (abs_real_inner_le_norm restricted direction)
  have hUpper := mul_le_mul_of_nonneg_left hDirection.le (norm_nonneg restricted)
  linarith only [hPair, hBound, hUpper]

/-- Removing the two separated measurements leaves only the complementary
pairing. Its interval is centred at zero. Each nonzero complementary norm
makes the interval strictly larger than that single point. -/
theorem firstCapChiralTransfer_separatedRadius
    (w r cap exterior : HMinus) (hSeparated : ⟪cap, exterior⟫_ℝ = 0)
    (hKernel : ⟪w, exterior⟫_ℝ = 0) (hResidual : ⟪cap, r⟫_ℝ = 0)
    (hW : w - ⟪w, cap⟫_ℝ • cap ≠ 0) (hR : r - ⟪exterior, r⟫_ℝ • exterior ≠ 0) :
    let radius := ‖w - ⟪w, cap⟫_ℝ • cap‖ * ‖r - ⟪exterior, r⟫_ℝ • exterior‖
    |(-⟪w, r⟫_ℝ)| ≤ radius ∧ 0 < radius := by
  have hComplement : ⟪w - ⟪w, cap⟫_ℝ • cap, r - ⟪exterior, r⟫_ℝ • exterior⟫_ℝ =
      ⟪w, r⟫_ℝ := by
    simp [inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right,
      hKernel, hResidual, hSeparated]
  simp only [abs_neg, ← hComplement]
  exact ⟨abs_real_inner_le_norm _ _, mul_pos (norm_pos_iff.mpr hW) (norm_pos_iff.mpr hR)⟩

end Observation

/-- The spatial end charge for the direct exterior integral. The hypothesis
on `K` is the retained-kernel bound and `T` is the inverted cutoff radius. -/
theorem firstCapChiralTransfer_endCharge {K T : ℝ}
    (hK : 0 ≤ K) (hNorm : K < 40) (hT : 64 ≤ T) :
    7 * Real.pi * K / (100 * Real.sqrt 2 * T ^ 2) < 1/640 := by
  have hPi : Real.pi < 22 / 7 := Real.pi_lt_d4.trans (by norm_num)
  have hsqrt : (7/5 : ℝ) < Real.sqrt 2 := by
    apply (Real.lt_sqrt (by norm_num)).2
    norm_num
  have hT2 : (4096 : ℝ) ≤ T ^ 2 := by
    simpa only [show (64 : ℝ) ^ 2 = 4096 by norm_num] using
      pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 64) hT 2
  apply (div_lt_iff₀ (by positivity)).2
  have hn : 7 * Real.pi * K ≤ 880 := by
    calc
      _ ≤ 22 * K := by nlinarith [mul_le_mul_of_nonneg_right hPi.le hK]
      _ ≤ _ := by linarith
  have hd : (7/5 : ℝ) * 4096 ≤ Real.sqrt 2 * T ^ 2 :=
    mul_le_mul hsqrt.le hT2 (by norm_num) (by positivity)
  nlinarith only [hn, hd]

/-- Interpolate the signed retained value itself. The compact dual trial can
be chosen independently at each sample, and its error is charged there. -/
theorem firstCapChiralTransfer_faceNetLowerBound
    {f low : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    {E : ℝ} (hE : E ≤ 1500000000)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - low z| ≤ pilotAngularTailBudget E)
    {diskNet : Finset pilotProperPatchDiskFace} {angularNet : Finset pilotProperPatchAngularFace}
    {sampleDisk : pilotProperPatchDiskFace → ℝ} {sampleAngular : pilotProperPatchAngularFace → ℝ}
    {mDisk mAngular eDisk eAngular LDisk LAngular ηDisk ηAngular : ℝ}
    (hLDisk : 0 ≤ LDisk) (hLAngular : 0 ≤ LAngular)
    (hCoverDisk : ∀ x ∈ pilotProperPatchDiskFace, ∃ y ∈ diskNet, dist x y ≤ ηDisk)
    (hCoverAngular : ∀ x ∈ pilotProperPatchAngularFace, ∃ y ∈ angularNet, dist x y ≤ ηAngular)
    (hSampleDisk : ∀ y ∈ diskNet, mDisk ≤ sampleDisk y)
    (hSampleAngular : ∀ y ∈ angularNet, mAngular ≤ sampleAngular y)
    (hErrorDisk : ∀ y ∈ diskNet, sampleDisk y - eDisk ≤ low y)
    (hErrorAngular : ∀ y ∈ angularNet, sampleAngular y - eAngular ≤ low y)
    (hModDisk : ∀ x ∈ pilotProperPatchDiskFace, ∀ y ∈ diskNet, low y - low x ≤ LDisk * dist x y)
    (hModAngular : ∀ x ∈ pilotProperPatchAngularFace, ∀ y ∈ angularNet,
      low y - low x ≤ LAngular * dist x y)
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    min (mDisk - eDisk - LDisk * ηDisk) (mAngular - eAngular - LAngular * ηAngular) -
      1/256 < f z := by
  simpa only [sub_zero] using firstCapLocalizedObservation_faceNetLowerBound (centre := low)
    hc hd hL hE hTail (charge := 0) (by simp) hLDisk hLAngular hCoverDisk hCoverAngular
    hSampleDisk hSampleAngular hErrorDisk hErrorAngular hModDisk hModAngular z hz

end SmoothPoincare.MasterTwo
