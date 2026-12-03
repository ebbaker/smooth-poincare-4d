import SmoothPoincare.QAF.TameFiniteVolume
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-! # Exhaustion by round shells at the tame puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E07, measured exhaustion for master R04. Checkout ef772fc2f015.
Independent serving telemetry is unavailable. Bounds are tested for one
density and the same outer radius on all shells.
-/

noncomputable section

open MeasureTheory Set
open scoped ContDiff ENNReal

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)

private theorem roundShell_open (r R : ℝ) : IsOpen (roundShell r R) :=
  (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)

/-- A nonnegative continuous density on the punctured ball is integrable if its
restrictions to sufficiently large concentric shells are integrable and have a
common upper integral bound. The same bound holds over the punctured ball. -/
theorem integrableOn_roundShell_of_uniform_inner_integrals
    {τ : E → ℝ} (μ : Measure E) {R δ C : ℝ} (hR : 0 < R) (hδ : 0 < δ)
    (hτ : ContinuousOn τ (roundShell 0 R))
    (hnonneg : ∀ x ∈ roundShell 0 R, 0 ≤ τ x)
    (hint : ∀ r, 0 < r → r < min δ R → IntegrableOn τ (roundShell r R) μ)
    (hbound : ∀ r, 0 < r → r < min δ R → (∫ x in roundShell r R, τ x ∂μ) ≤ C) :
    IntegrableOn τ (roundShell 0 R) μ ∧ (∫ x in roundShell 0 R, τ x ∂μ) ≤ C := by
  let q := min δ R
  have hq : 0 < q := lt_min hδ hR
  let ρ (n : ℕ) := q / ((n : ℝ) + 2)
  have hρpos (n : ℕ) : 0 < ρ n := div_pos hq (by positivity)
  have hρlt (n : ℕ) : ρ n < q := by
    apply (div_lt_iff₀ (by positivity : 0 < (n : ℝ) + 2)).2
    have hn : 1 < (n : ℝ) + 2 :=
      one_lt_two.trans_le (le_add_of_nonneg_left (Nat.cast_nonneg n))
    simpa only [mul_one] using mul_lt_mul_of_pos_left hn hq
  have hρanti : Antitone ρ := by
    intro i j hij
    exact div_le_div_of_nonneg_left hq.le (by positivity)
      (add_le_add (Nat.cast_le.mpr hij) le_rfl)
  have hs_mono : Monotone (fun n => roundShell (ρ n) R) :=
    fun _ _ hij _ hx => ⟨(hρanti hij).trans_lt hx.1, hx.2⟩
  have hs_sub (n : ℕ) : roundShell (ρ n) R ⊆ roundShell 0 R :=
    fun _ hx => ⟨(hρpos n).trans hx.1, hx.2⟩
  have hs_union : (⋃ n, roundShell (ρ n) R) = roundShell 0 R := by
    apply Subset.antisymm (iUnion_subset hs_sub)
    intro x hx
    obtain ⟨n, hn⟩ := exists_nat_gt (q / ‖x‖)
    have hn' : q / ‖x‖ < (n : ℝ) + 2 := hn.trans (lt_add_of_pos_right _ (by positivity))
    have hnx : ρ n < ‖x‖ := by
      apply (div_lt_iff₀ (by positivity : 0 < (n : ℝ) + 2)).2
      simpa only [mul_comm] using (div_lt_iff₀ hx.1).1 hn'
    exact mem_iUnion.mpr ⟨n, hnx, hx.2⟩
  have hnn (n : ℕ) : 0 ≤ᵐ[μ.restrict (roundShell (ρ n) R)] τ := by
    filter_upwards [ae_restrict_mem (roundShell_open (ρ n) R).measurableSet] with x hx
    exact hnonneg x (hs_sub n hx)
  have hnn_total : 0 ≤ᵐ[μ.restrict (roundShell 0 R)] τ := by
    filter_upwards [ae_restrict_mem (roundShell_open 0 R).measurableSet] with x hx
    exact hnonneg x hx
  have hC : 0 ≤ C := (integral_nonneg_of_ae (hnn 0)).trans (hbound _ (hρpos 0) (hρlt 0))
  have hext : (∫⁻ x in roundShell 0 R, ENNReal.ofReal (τ x) ∂μ) ≤ ENNReal.ofReal C := by
    rw [← hs_union, setLIntegral_iUnion_of_directed _ hs_mono.directed_le]
    refine iSup_le fun n => ?_
    rw [← ofReal_integral_eq_lintegral_ofReal (hint _ (hρpos n) (hρlt n)) (hnn n)]
    exact ENNReal.ofReal_le_ofReal (hbound _ (hρpos n) (hρlt n))
  have htotal : IntegrableOn τ (roundShell 0 R) μ :=
    (lintegral_ofReal_ne_top_iff_integrable
      (hτ.aestronglyMeasurable (roundShell_open 0 R).measurableSet) hnn_total).mp
        (hext.trans_lt ENNReal.ofReal_lt_top).ne
  exact ⟨htotal, by
    rw [← ofReal_integral_eq_lintegral_ofReal htotal hnn_total] at hext
    have ht := ENNReal.toReal_mono ENNReal.ofReal_ne_top hext
    simpa only [ENNReal.toReal_ofReal hC, ENNReal.toReal_ofReal (integral_nonneg_of_ae hnn_total)]
      using ht⟩

/-- Smooth inner cutoff as a function of squared radius. It rises from zero
to one between radii r and 2r. -/
def tameInnerCutoff (r s : ℝ) : ℝ :=
  Real.smoothTransition ((s - r ^ 2) / (3 * r ^ 2))

theorem tameInnerCutoff_contDiff (r : ℝ) : ContDiff ℝ ∞ (tameInnerCutoff r) :=
  Real.smoothTransition.contDiff.comp (by fun_prop)

theorem tameInnerCutoff_monotone (r : ℝ) : Monotone (tameInnerCutoff r) :=
  Real.smoothTransition.monotone.comp fun _ _ h =>
    div_le_div_of_nonneg_right (sub_le_sub_right h _) (by positivity)

theorem tameInnerCutoff_nonneg (r s : ℝ) : 0 ≤ tameInnerCutoff r s :=
  Real.smoothTransition.nonneg _

theorem tameInnerCutoff_le_one (r s : ℝ) : tameInnerCutoff r s ≤ 1 :=
  Real.smoothTransition.le_one _

theorem tameInnerCutoff_eq_zero {r s : ℝ} (hs : s ≤ r ^ 2) : tameInnerCutoff r s = 0 :=
  Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hs) (by positivity))

theorem tameInnerCutoff_eq_one {r s : ℝ} (hr : 0 < r) (hs : 4 * r ^ 2 ≤ s) :
    tameInnerCutoff r s = 1 :=
  Real.smoothTransition.one_of_one_le ((le_div_iff₀ (by positivity)).mpr (by linarith))

end SmoothPoincare.QAF
