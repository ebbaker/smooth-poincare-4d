import SmoothPoincare.Master3.RealTime.SymmetricFrameMatrix
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Isometric
import Mathlib.Topology.Instances.Matrix

/-! # Continuity of the symmetric frame comparison on positive metrics

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. Input cut
`1c7c4dc8b301` with the companion symmetric frame matrix formalization of
Bourguignon–Gauduchon (1992), Proposition 1.1. This result concerns
continuity in the relative topology of the positive definite matrices.
-/

namespace SmoothPoincare.Master3.RealTime

open scoped MatrixOrder Matrix.Norms.L2Operator

/-- The symmetric frame comparison varies continuously with the positive
definite metric matrix at the marked point. -/
theorem symmetricFrameMatrix_continuousOn :
    ContinuousOn symmetricFrameMatrix {G : Matrix (Fin 4) (Fin 4) ℝ | G.PosDef} := by
  intro G hG
  have hpos : G.PosDef := hG
  have hnonneg : 0 ≤ G := hpos.posSemidef.nonneg
  have hsqrt : ContinuousWithinAt CFC.sqrt {G : Matrix (Fin 4) (Fin 4) ℝ | G.PosDef} G :=
    (CFC.continuousOn_sqrt G hnonneg).mono fun _ h => (Matrix.PosDef.posSemidef h).nonneg
  have hunit : IsUnit (CFC.sqrt G) := (CFC.isUnit_sqrt_iff G hnonneg).mpr hpos.isUnit
  have hdet : (CFC.sqrt G).det ≠ 0 := ((CFC.sqrt G).isUnit_iff_isUnit_det.mp hunit).ne_zero
  have hinv : ContinuousAt Ring.inverse (CFC.sqrt G).det := by
    rw [Ring.inverse_eq_inv']
    exact continuousAt_inv₀ hdet
  unfold symmetricFrameMatrix
  exact (continuousAt_matrix_inv (CFC.sqrt G) hinv).comp_continuousWithinAt hsqrt

end SmoothPoincare.Master3.RealTime
