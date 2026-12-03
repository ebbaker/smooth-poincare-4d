import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Lp.MeasurableSpace
import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.Tactic.Positivity

/-! # Volume and outward flux on round coordinate shells

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
This is the measure component of QAF-F14-E08. The signed round-shell Stokes
identity is supplied as a hypothesis for one measure and one flux function.
-/

open MeasureTheory

namespace SmoothPoincare.QAF

/-- The open round shell centred at zero in the fixed four-dimensional coordinates. -/
def roundShell (inner outer : ℝ) : Set (EuclideanSpace ℝ (Fin 4)) :=
  {x | inner < ‖x‖ ∧ ‖x‖ < outer}

private theorem roundShell_antitone_inner (outer : ℝ) :
    Antitone (fun inner => roundShell inner outer) := by
  intro inner₁ inner₂ hinner x hx
  exact ⟨hinner.trans_lt hx.1, hx.2⟩

/-- A fixed outward Stokes budget on all round shells gives finite punctured-ball
measure exactly when the inner outward flux is bounded below at all radii. -/
theorem roundShell_finiteVolume_iff_lowerBound
    (μ : Measure (EuclideanSpace ℝ (Fin 4))) (h : ℝ → ℝ) {R : ℝ} (hR : 0 < R)
    (h_stokes : ∀ r, 0 < r → r < R → μ (roundShell r R) = ENNReal.ofReal (h R - h r)) :
    μ (roundShell 0 R) < ⊤ ↔ ∃ b : ℝ, ∀ r, 0 < r → r < R → b ≤ h r := by
  constructor
  · intro finite_volume
    refine ⟨h R - (μ (roundShell 0 R)).toReal, fun r hr hrR => ?_⟩
    by_cases h_nonnegative : 0 ≤ h R - h r
    · have h_measure := measure_mono (μ := μ) (roundShell_antitone_inner R hr.le)
      have bound := ENNReal.toReal_mono finite_volume.ne h_measure
      rw [h_stokes r hr hrR, ENNReal.toReal_ofReal h_nonnegative] at bound
      exact sub_le_comm.mp bound
    · exact (sub_le_self _ ENNReal.toReal_nonneg).trans (sub_neg.mp (lt_of_not_ge h_nonnegative)).le
  · rintro ⟨lower, h_lower⟩
    let radius (n : ℕ) : ℝ := R / ((n : ℝ) + 2)
    have radius_pos (n : ℕ) : 0 < radius n := div_pos hR (by positivity)
    have radius_lt (n : ℕ) : radius n < R := by
      apply (div_lt_iff₀ (by positivity : 0 < (n : ℝ) + 2)).2
      have hdenom : 1 < (n : ℝ) + 2 := one_lt_two.trans_le (le_add_of_nonneg_left (Nat.cast_nonneg n))
      simpa only [mul_one] using mul_lt_mul_of_pos_left hdenom hR
    have radius_antitone : Antitone radius := by
      intro i j hij
      exact div_le_div_of_nonneg_left hR.le (by positivity)
        (add_le_add (Nat.cast_le.mpr hij) le_rfl)
    have shell_union : (⋃ n, roundShell (radius n) R) = roundShell 0 R := by
      apply Set.Subset.antisymm
      · exact Set.iUnion_subset fun n => roundShell_antitone_inner R (radius_pos n).le
      · intro x hx
        obtain ⟨n, hn⟩ := exists_nat_gt (R / ‖x‖)
        have hn' : R / ‖x‖ < (n : ℝ) + 2 := hn.trans (lt_add_of_pos_right _ (by positivity))
        have hnx : radius n < ‖x‖ := by
          apply (div_lt_iff₀ (by positivity : 0 < (n : ℝ) + 2)).2
          simpa only [mul_comm] using (div_lt_iff₀ hx.1).1 hn'
        exact Set.mem_iUnion.mpr ⟨n, hnx, hx.2⟩
    have shell_mono : Monotone (fun n => roundShell (radius n) R) :=
      (roundShell_antitone_inner R).comp radius_antitone
    rw [← shell_union, shell_mono.measure_iUnion]
    have bound : (⨆ n, μ (roundShell (radius n) R)) ≤ ENNReal.ofReal (h R - lower) := by
      refine iSup_le fun n => ?_
      rw [h_stokes (radius n) (radius_pos n) (radius_lt n)]
      exact ENNReal.ofReal_le_ofReal (sub_le_sub_left (h_lower (radius n) (radius_pos n) (radius_lt n)) _)
    exact bound.trans_lt ENNReal.ofReal_lt_top

end SmoothPoincare.QAF
