import SmoothPoincare.QAF.RoundHelicityVolume
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

/-! # Necessity of positive outward flux for a relative repair

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
The curvature square uses the unhalved standard ordered coordinate density.
-/

open ContinuousAlternatingMap DifferentialGeometry Filter MeasureTheory Metric Set
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "e" => EuclideanSpace.basisFun (Fin 4) ℝ
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- A smooth filling with positive curvature square on the actual ball forces
positive outward flux of the original primitive at the held test sphere. -/
theorem outwardRoundFlux_cartesianHelicityForm_pos_of_relativeRepair
    {a repair : E → Alt 1} {r : ℝ} {U : Set E} (hr : 0 < r) (hU : IsOpen U)
    (hball : closedBall (0 : E) r ⊆ U) (hrepair : ContDiffOn ℝ ∞ repair U)
    (hagree : ∀ x ∈ sphere (0 : E) r, repair =ᶠ[𝓝 x] a)
    (hpos : ∀ x ∈ ball (0 : E) r, 0 < cartesianCurvatureSquareDensity repair x) :
    0 < outwardRoundFlux (cartesianHelicityForm a) r := by
  have hβ := cartesianHelicityForm_contDiffOn hU hrepair
  have hflux := integral_ball_extDeriv_eq_outwardRoundFlux hU hball hβ
  have hboundary : EqOn (cartesianHelicityForm repair) (cartesianHelicityForm a) (sphere 0 r) := by
    intro x hx
    have hagreeAt := hagree x hx
    simp only [cartesianHelicityForm, hagreeAt.self_of_nhds, hagreeAt.extDeriv_eq]
  rw [← outwardRoundFlux_congr hboundary, ← hflux]
  let density : E → ℝ := fun x => extDeriv (cartesianHelicityForm repair) x e
  change 0 < ∫ x in ball 0 r, density x
  have hdensity_pos (x : E) (hx : x ∈ ball (0 : E) r) : 0 < density x := by
    dsimp only [density]
    rw [extDeriv_cartesianHelicityForm hU hrepair (hball (ball_subset_closedBall hx))]
    exact hpos x hx
  have hdensity_cont : ContinuousOn density (closedBall 0 r) := by
    simpa only [density, Function.comp_def] using
      ((continuous_eval_const (e : Fin 4 → E)).comp_continuousOn
        (DifferentialForm.contDiffOn_extDeriv_infty _ hβ hU).continuousOn).mono hball
  have hdensity_int : IntegrableOn density (ball 0 r) volume :=
    (hdensity_cont.integrableOn_compact (isCompact_closedBall _ _)).mono_set ball_subset_closedBall
  apply (setIntegral_pos_iff_support_of_nonneg_ae _ hdensity_int).2
  · have hsupport : ball (0 : E) r ⊆ Function.support density ∩ ball 0 r :=
      fun x hx => ⟨Function.mem_support.mpr (hdensity_pos x hx).ne', hx⟩
    exact (measure_ball_pos volume (0 : E) hr).trans_le (measure_mono hsupport)
  · exact (ae_restrict_mem (μ := volume) measurableSet_ball).mono fun x hx =>
      (hdensity_pos x hx).le

/-- Per-radius repairs give zero as a common lower bound for the outward flux
and imply finite curvature-square volume for the original primitive. -/
theorem roundShell_finiteVolume_of_relativeRepairs
    {U : Set E} {a : E → Alt 1} {R : ℝ} (hU : IsOpen U) (hR : 0 < R)
    (hDomain : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U)
    (hnonnegative : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → 0 ≤ cartesianCurvatureSquareDensity a x)
    (h_repairs : ∀ r, 0 < r → r < R → ∃ (repair : E → Alt 1) (W : Set E),
      IsOpen W ∧ closedBall (0 : E) r ⊆ W ∧ ContDiffOn ℝ ∞ repair W ∧
        (∀ x ∈ sphere (0 : E) r, repair =ᶠ[𝓝 x] a) ∧
        (∀ x ∈ ball (0 : E) r, 0 < cartesianCurvatureSquareDensity repair x)) :
    cartesianCurvatureSquareMeasure a (roundShell 0 R) < ⊤ := by
  refine (finiteCurvatureSquareVolume_iff_outwardFlux_lowerBound
    hU hR hDomain ha hnonnegative).2 ⟨0, ?_⟩
  intro r hr hrR
  obtain ⟨repair, W, hW, hball, hrepair, hagree, hpos⟩ := h_repairs r hr hrR
  exact (outwardRoundFlux_cartesianHelicityForm_pos_of_relativeRepair
    hr hW hball hrepair hagree hpos).le

end SmoothPoincare.QAF
