import SmoothPoincare.MasterTwo.WeightedCoefficientLimit
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Stable elliptic estimates on a fixed annulus
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a. The norms are those of the fixed cut-off Sobolev spaces
in the application. The coefficient-to-operator norm bound is a separate input. -/
noncomputable section
namespace SmoothPoincare.MasterTwo
variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- A graph estimate for the fixed elliptic model is uniform on this operator-norm
ball. The lower-order norm can be measured by any bounded inclusion. -/
theorem annular_graph_estimate_of_small_perturbation (P Q : E →L[ℝ] F) (low : E →L[ℝ] G)
    {K : ℝ} (hK : 0 ≤ K) (model : ∀ v, ‖v‖ ≤ K * (‖P v‖ + ‖low v‖))
    (small : K * ‖P - Q‖ ≤ 1 / 2) (v : E) :
    ‖v‖ ≤ 2 * K * (‖Q v‖ + ‖low v‖) := by
  have d := (P - Q).le_opNorm v
  have ht : ‖P v‖ ≤ ‖(P-Q) v‖ + ‖Q v‖ := by
    rw [sub_apply]
    simpa only [sub_add_cancel] using norm_add_le (P v - Q v) (Q v)
  have hh := mul_le_mul_of_nonneg_left (add_le_add_left (ht.trans (add_le_add_left d _)) (‖low v‖)) hK
  have hsmall := mul_le_mul_of_nonneg_right small (norm_nonneg v)
  linarith only [model v, hh, hsmall]

open DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

/-- Changing from the operator multiplied by the variable radius to rescaling by the
fixed radius R divides the cylindrical drift by the norm of the annular variable. -/
def annularRowFactor : MarkedCoefficientSlot → PoleModel → ℝ
  | .drift _, y => ‖y‖⁻¹
  | _, _ => 1

/-- One exterior threshold works for all entries and all differentiations in a finite
table on a fixed compact annulus, including the scalar zero-order row of the dilated D. -/
theorem marked_annular_coefficients_uniform
    {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
    [T2Space (TangentBundle I M)] {p : M} (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    {K : Set PoleModel} (hc : IsCompact K) (haway : ∀ y ∈ K, y ≠ 0)
    {ι : Type*} [Finite ι] (k : ι → MarkedCoefficientSlot) (dirs : ι → List PoleModel)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ R : ℝ in atTop, ∀ i, ∀ y ∈ K,
      ‖coefficientDerivatives (fun u => annularRowFactor (k i) u * markedEndCoefficient g C (k i) (R • u)) (dirs i) y -
       coefficientDerivatives (fun u => annularRowFactor (k i) u * frozenMarkedCoefficient (k i)) (dirs i) y‖ < ε := by
  apply Filter.eventually_all.mpr
  intro i
  have hb (y : PoleModel) (hy : y ∈ K) : ContDiffAt ℝ ∞ (annularRowFactor (k i)) y := by
    cases k i with
    | inverseMetric => exact contDiffAt_const
    | chiral => exact contDiffAt_const
    | drift => exact (contDiffAt_norm ℝ (haway y hy)).inv (norm_ne_zero_iff.mpr (haway y hy))
  have h := markedEndCoefficient_translated_limit g C F₀ hn ho (k i) id _ hc
    (fun y hy => ⟨contDiffAt_id, haway y hy⟩) hb (dirs i) hε
  filter_upwards [Real.tendsto_log_atTop.eventually h, eventually_gt_atTop (0 : ℝ)] with R hR hpos
  simpa only [Real.exp_log hpos, id_eq] using hR

end SmoothPoincare.MasterTwo
