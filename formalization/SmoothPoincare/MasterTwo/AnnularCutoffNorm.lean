import SmoothPoincare.MasterTwo.AnnularProductNorm
import SmoothPoincare.MasterTwo.AnnularFlatGraphInverse

/-! # Integrating the cutoff rows on the original annulus

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `9e102441`. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section

open MeasureTheory Set
open scoped ContDiff Topology
namespace SmoothPoincare.MasterTwo

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- The preceding cutoff turns a field smooth only on the closed annulus into
a globally smooth, compactly supported test. -/
theorem fixedAnnularCut_smooth_compact (j : Fin 3) (u : AnnularColumn)
    (hu : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) :
    ContDiff ℝ ∞ (annularCut (markedAnnularCutoffs j) u) ∧
      HasCompactSupport (annularCut (markedAnnularCutoffs j) u) := by
  let χ := markedAnnularCutoffs j
  have hz {x : PoleModel} (hx : χ x = 0) : annularCut χ u x = 0 := by
    funext i
    simp [annularCut, hx]
  constructor
  · apply contDiff_iff_contDiffAt.mpr
    intro x
    by_cases hx : x ∈ tsupport χ
    · have hA := markedAnnularCutoffs_spec.2.2.1 j hx
      exact (markedAnnularCutoffs_spec.1 j).contDiffAt.smul (hu x ⟨hA.1.le,hA.2.le⟩)
    · apply (contDiffAt_const (c := (0 : Fin 4 → ℝ))).congr_of_eventuallyEq
      exact (notMem_tsupport_iff_eventuallyEq.mp hx).mono (fun _ h => hz h)
  · exact (markedAnnularCutoffs_spec.2.1 j).of_isClosed_subset (isClosed_tsupport _)
      (closure_mono (fun x hx h => hx (hz h)))


private theorem compact_closedAnnulus : IsCompact rescaledClosedAnnulus := by
  apply (isCompact_closedBall (0 : PoleModel) 4).of_isClosed_subset
  · exact (isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const)
  · intro x hx
    exact Metric.mem_closedBall.mpr (by simpa using hx.2)

private theorem continuous_energy : Continuous (cartesianEnergy : (Fin 4 → ℝ) → ℝ) := by
  unfold cartesianEnergy
  fun_prop

/-- The zeroth stage integrates against uncut mass only on the open annulus.
Values of the input outside the closed annulus need no measurability hypothesis. -/
theorem annularSobolevNorm_zero_cutoff_le {v u : AnnularColumn} {B : ℝ}
    (hB : 0 ≤ B) (hv : ContDiff ℝ 0 v) (hc : HasCompactSupport v)
    (hs : tsupport v ⊆ rescaledAnnulus)
    (hu : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y)
    (h : ∀ (i : Fin 4) (x : PoleModel), |v x i| ≤ B * Real.sqrt (annularJetEnergy 0 u x)) :
    annularSobolevNorm 0 univ v ≤ (2 * B) * annularSobolevNorm 0 rescaledAnnulus u := by
  have hzero : cartesianEnergy (0 : Fin 4 → ℝ) = 0 := by simp [cartesianEnergy]
  have hvI := (continuous_energy.comp hv.continuous).integrable_of_hasCompactSupport
    (hc.comp_left hzero) (μ := (volume : Measure PoleModel))
  have huC : ContinuousOn (fun x => cartesianEnergy (u x)) rescaledClosedAnnulus :=
    fun x hx => (continuous_energy.continuousAt.comp (hu x hx).continuousAt).continuousWithinAt
  have huI : IntegrableOn (fun x => cartesianEnergy (u x)) rescaledAnnulus (volume : Measure PoleModel) :=
    (huC.integrableOn_compact compact_closedAnnulus).mono_set (fun _ hA => ⟨hA.1.le,hA.2.le⟩)
  have hU : IsOpen rescaledAnnulus :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  have hmass := setIntegral_eq_integral_of_forall_compl_eq_zero (μ := (volume : Measure PoleModel))
    (s := rescaledAnnulus) (f := fun x => cartesianEnergy (v x)) (fun x hx => by
      rw [Function.notMem_support.mp (fun hvx => hx (hs (subset_tsupport _ hvx))), hzero])
  have hp (x : PoleModel) : cartesianEnergy (v x) ≤ (2 * B)^2 * cartesianEnergy (u x) := by
    have hn : 0 ≤ cartesianEnergy (u x) := Finset.sum_nonneg fun _ _ => sq_nonneg _
    calc
      _ ≤ ∑ _i : Fin 4, B^2 * cartesianEnergy (u x) := by
        apply Finset.sum_le_sum
        intro i _
        have hi := h i x
        rw [annularJetEnergy_zero] at hi
        simpa [sq_abs, mul_pow, Real.sq_sqrt hn] using pow_le_pow_left₀ (abs_nonneg _) hi 2
      _ = _ := by simp; ring
  have hi := setIntegral_mono_on hvI.integrableOn (huI.const_mul ((2 * B)^2))
    hU.measurableSet (fun x _ => hp x)
  simp only [Function.comp_apply] at hi
  rw [integral_const_mul, hmass] at hi
  simpa only [annularSobolevNorm_zero, Measure.restrict_univ, Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) hB)] using Real.sqrt_le_sqrt hi

end SmoothPoincare.MasterTwo
