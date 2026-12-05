import Mathlib.Analysis.InnerProductSpace.LinearPMap

/-! # Transverse infimum from a sequence (F3-RTD-E01)

The implication at `rt:gap` in the real-time dynamics manuscript uses a sequence
of ambient unit vectors in the operator domain, orthogonal to the full kernel,
whose squared residuals converge to zero.
-/

open Filter Topology

namespace SmoothPoincare.Master3.RealTime

variable {H Y : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-- Domain vectors of ambient norm one that are orthogonal to the full kernel. -/
abbrev TransverseUnit (T : H →ₗ.[ℝ] Y) :=
  {u : T.domain // ‖(u : H)‖ = 1 ∧ (u : H) ∈ T.kerᗮ}

/-- Squared residuals on the transverse unit domain have infimum zero if a
sequence of them converges to zero. -/
theorem transverseInf_eq_zero_of_sequence (T : H →ₗ.[ℝ] Y) (u : ℕ → TransverseUnit T)
    (hu : Tendsto (fun n => ‖T (u n).val‖ ^ 2) atTop (𝓝 0)) :
    sInf (Set.range (fun v : TransverseUnit T => ‖T v.val‖ ^ 2)) = 0 := by
  let residuals := Set.range (fun v : TransverseUnit T => ‖T v.val‖ ^ 2)
  change sInf residuals = 0
  have nonneg : ∀ x ∈ residuals, 0 ≤ x := by
    rintro x ⟨v, rfl⟩
    exact sq_nonneg _
  have nonempty : residuals.Nonempty := ⟨_, ⟨u 0, rfl⟩⟩
  have bddBelow : BddBelow residuals := ⟨0, nonneg⟩
  refine le_antisymm (ge_of_tendsto' hu ?_) (le_csInf nonempty nonneg)
  intro n
  exact csInf_le bddBelow ⟨u n, rfl⟩

end SmoothPoincare.Master3.RealTime
