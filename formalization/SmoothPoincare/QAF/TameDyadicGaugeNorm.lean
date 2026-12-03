import SmoothPoincare.QAF.RoundShellStokes
import Mathlib.Topology.Order.LiminfLimsup

/-! # Scaled gauge norm on the original dyadic shells

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Exact serving model and effort were unavailable. The inputs are TAM §12 and
TAM-E29 at checkout `54ac9cca2b03`. This is the gauge selection in QAF-F14-E05.
-/

open Filter Set ContinuousAlternatingMap
open scoped ContDiff ENNReal Topology

noncomputable section

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- The extended Euclidean supremum of the gauged primitive on the open dyadic shell. -/
def dyadicGaugeSup (A : E → Alt 1) (f : E → ℝ) (r : ℝ) : ℝ≥0∞ :=
  ⨆ x : roundShell r (2 * r), ENNReal.ofReal ‖(A - cartesianGaugeDifferential f) x‖

/-- The radius times the infimum over scalar gauges smooth on the open dyadic shell. -/
def dyadicGaugeNorm (A : E → Alt 1) (r : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal r *
    ⨅ f : {f : E → ℝ // ContDiffOn ℝ ∞ f (roundShell r (2 * r))}, dyadicGaugeSup A f r

/-- A strict upper bound on the infimum gives a smooth gauge with the corresponding
pointwise bound on the shell. -/
theorem exists_smoothDyadicGauge_of_lt {A : E → Alt 1} {r M : ℝ} (hr : 0 < r)
    (h : dyadicGaugeNorm A r < ENNReal.ofReal M) :
    ∃ f : E → ℝ, ContDiffOn ℝ ∞ f (roundShell r (2 * r)) ∧
      ∀ x ∈ roundShell r (2 * r), ‖(A - cartesianGaugeDifferential f) x‖ ≤ M / r := by
  have hM : 0 < M := ENNReal.ofReal_pos.mp (bot_le.trans_lt h)
  rw [dyadicGaugeNorm, ENNReal.mul_iInf_of_ne (ENNReal.ofReal_pos.mpr hr).ne'
    ENNReal.ofReal_ne_top, iInf_lt_iff] at h
  obtain ⟨f, hf⟩ := h
  refine ⟨f, f.property, fun x hx => ?_⟩
  have hpoint := le_iSup (fun y : roundShell r (2 * r) =>
    ENNReal.ofReal ‖(A - cartesianGaugeDifferential f) y‖) ⟨x, hx⟩
  have hscaled := (mul_le_mul_of_nonneg_left hpoint bot_le).trans_lt hf
  rw [← ENNReal.ofReal_mul hr.le, ENNReal.ofReal_lt_ofReal_iff hM] at hscaled
  exact (le_div_iff₀ hr).2 (by simpa only [mul_comm] using hscaled.le)

/-- Every finite real threshold strictly above the lower limit gives gauges on cofinally
small shells, with the same bound after scaling by the radius. -/
theorem exists_cofinal_smoothDyadicGauges_of_liminf_lt {A : E → Alt 1} {M : ℝ}
    (h : liminf (dyadicGaugeNorm A) (𝓝[>] (0 : ℝ)) < ENNReal.ofReal M) :
    ∀ δ : ℝ, 0 < δ → ∃ r : ℝ, 0 < r ∧ r < δ ∧
      ∃ f : E → ℝ, ContDiffOn ℝ ∞ f (roundShell r (2 * r)) ∧
        ∀ x ∈ roundShell r (2 * r), ‖(A - cartesianGaugeDifferential f) x‖ ≤ M / r := by
  have hgood : ∃ᶠ r in 𝓝[>] (0 : ℝ), dyadicGaugeNorm A r < ENNReal.ofReal M :=
    (frequently_lt_of_liminf_lt) h
  intro δ hδ
  obtain ⟨r, hr, hbound⟩ := (nhdsGT_basis (0 : ℝ)).frequently_iff.mp hgood δ hδ
  exact ⟨r, hr.1, hr.2, exists_smoothDyadicGauge_of_lt hr.1 hbound⟩

/-- A finite lower limit supplies one positive finite bound and smooth gauge witnesses
at arbitrarily small positive radii. -/
theorem exists_cofinal_smoothDyadicGauges_of_finite_liminf {A : E → Alt 1}
    (h : liminf (dyadicGaugeNorm A) (𝓝[>] (0 : ℝ)) < ⊤) :
    ∃ M : ℝ, 0 < M ∧ ∀ δ : ℝ, 0 < δ → ∃ r : ℝ, 0 < r ∧ r < δ ∧
      ∃ f : E → ℝ, ContDiffOn ℝ ∞ f (roundShell r (2 * r)) ∧
        ∀ x ∈ roundShell r (2 * r), ‖(A - cartesianGaugeDifferential f) x‖ ≤ M / r := by
  obtain ⟨m, hlt, htop⟩ := exists_between h
  have hM : 0 < m.toReal := ENNReal.ofReal_pos.mp (by
    rw [ENNReal.ofReal_toReal htop.ne]
    exact bot_le.trans_lt hlt)
  refine ⟨m.toReal, hM, exists_cofinal_smoothDyadicGauges_of_liminf_lt ?_⟩
  simpa only [ENNReal.ofReal_toReal htop.ne] using hlt

end SmoothPoincare.QAF
