import SmoothPoincare

/-! Public-import control for the measure implication in 14-E08, 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. Atoms deliberately
distinguish the excluded centre and the strict inner boundary of each shell. -/

open MeasureTheory SmoothPoincare.QAF

namespace SmoothPoincare.QAF.RoundShellReplay

abbrev E := EuclideanSpace ℝ (Fin 4)

noncomputable def a : E := EuclideanSpace.single 0 1

private theorem norm_a : ‖a‖ = 1 := by simp [a]

noncomputable def mass : Measure E := Measure.dirac 0 + Measure.dirac a
noncomputable def flux (r : ℝ) : ℝ := if r < 1 then 0 else 1

private theorem budget (r : ℝ) (hr : 0 < r) (_ : r < 2) :
    mass (roundShell r 2) = ENNReal.ofReal (flux 2 - flux r) := by
  have hzero : (0 : E) ∉ roundShell r 2 := by simp [roundShell, hr.not_gt]
  by_cases hin : r < 1
  · have ha : a ∈ roundShell r 2 := ⟨norm_a ▸ hin, by rw [norm_a]; norm_num⟩
    simp [mass, flux, hin, Measure.dirac_apply, Set.indicator_of_notMem hzero,
      Set.indicator_of_mem ha]
  · have ha : a ∉ roundShell r 2 := fun h => hin (norm_a ▸ h.1)
    simp [mass, flux, hin, Measure.dirac_apply, Set.indicator_of_notMem hzero,
      Set.indicator_of_notMem ha]

example : mass (roundShell 0 2) < ⊤ := by
  apply (roundShell_finiteVolume_iff_lowerBound mass flux (by norm_num : (0 : ℝ) < 2) budget).2
  exact ⟨0, fun r _ _ => by simp [flux]; split <;> norm_num⟩

example : mass (roundShell (1/2) 2) = 1 ∧ mass (roundShell 1 2) = 0 := by
  rw [budget _ (by norm_num) (by norm_num), budget _ (by norm_num) (by norm_num)]
  norm_num [flux]

end SmoothPoincare.QAF.RoundShellReplay
