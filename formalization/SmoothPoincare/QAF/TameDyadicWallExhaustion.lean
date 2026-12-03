import SmoothPoincare.QAF.DyadicCutoff
import SmoothPoincare.QAF.RoundHelicityVolume
import SmoothPoincare.QAF.TamePointTest

/-! # Exhaustion to the fixed wall using dyadic cutoffs

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E05, checkout `54ac9cca2b03`. Exact serving settings are unavailable.
The weighted integrals in TAM §12 and E29 control the original unhalved square
volume through all sufficiently small inner radii at the same wall.
-/

noncomputable section

open ContinuousAlternatingMap Filter MeasureTheory Set
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

private theorem measurableSet_roundShell (r R : ℝ) : MeasurableSet (roundShell r R) :=
  ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)).measurableSet

/-- The cutoff is one beyond twice its radius. A weighted integral on the
original shell therefore controls the unweighted outer part of that shell. -/
theorem integral_roundShell_two_mul_le_dyadicWeightedIntegral
    {μ : Measure E} {F : E → ℝ} {r R : ℝ} (hr : 0 < r)
    (hF : IntegrableOn F (roundShell r R) μ) (hnonneg : ∀ x ∈ roundShell r R, 0 ≤ F x) :
    (∫ x in roundShell (2 * r) R, F x ∂μ) ≤
      ∫ x in roundShell r R, (dyadicCutoff hr ‖x‖) ^ 2 * F x ∂μ := by
  let w (x : E) := (dyadicCutoff hr ‖x‖) ^ 2
  have hw : Continuous w := ((dyadicCutoff_contDiff hr).continuous.comp continuous_norm).pow 2
  have hw_bound (x : E) : ‖w x‖ ≤ 1 := by
    have hχ := dyadicCutoff_mem_Icc hr ‖x‖
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    exact (sq_le_sq₀ hχ.1 zero_le_one).2 hχ.2 |>.trans_eq (by norm_num)
  have hweighted : IntegrableOn (fun x => w x * F x) (roundShell r R) μ :=
    hF.bdd_mul hw.aestronglyMeasurable (Eventually.of_forall hw_bound)
  have hweighted_nonneg : 0 ≤ᵐ[μ.restrict (roundShell r R)] fun x => w x * F x := by
    filter_upwards [ae_restrict_mem (measurableSet_roundShell r R)] with x hx
    exact mul_nonneg (sq_nonneg _) (hnonneg x hx)
  have hsub : roundShell (2 * r) R ⊆ roundShell r R :=
    fun _ hx => ⟨(by linarith : r ≤ 2 * r).trans_lt hx.1, hx.2⟩
  calc
    (∫ x in roundShell (2 * r) R, F x ∂μ) =
        ∫ x in roundShell (2 * r) R, w x * F x ∂μ := by
      apply setIntegral_congr_fun (measurableSet_roundShell (2 * r) R)
      intro x hx
      have hplateau : 15 * r / 8 ≤ ‖x‖ := by linarith [hx.1]
      simp [w, dyadicCutoff_eq_one hr hplateau]
    _ ≤ _ := integral_mono_measure (Measure.restrict_mono_set μ hsub)
      hweighted_nonneg hweighted

/-- A common bound on weighted integrals at cofinally small dyadic radii gives
finite unhalved square volume of the original primitive up to the fixed wall. -/
theorem finiteCurvatureSquareVolume_of_uniform_dyadicWeightedIntegrals
    {U : Set E} {A : E → Alt 1} {R : ℝ} (hU : IsOpen U) (hR : 0 < R)
    (hDomain : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ A U)
    (hnonneg : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → 0 ≤ cartesianCurvatureSquareDensity A x)
    (hbound : ∃ C : ℝ, ∀ δ : ℝ, 0 < δ → ∃ (r : ℝ) (hr : 0 < r),
      2 * r < δ ∧ 2 * r < R ∧
        (∫ x in roundShell r R, (dyadicCutoff hr ‖x‖) ^ 2 *
          cartesianCurvatureSquareDensity A x) ≤ C) :
    cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤ := by
  obtain ⟨C, hC⟩ := hbound
  apply (finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound
    hU hR hDomain ha hnonneg).mpr
  refine ⟨outwardRoundFlux (cartesianHelicityForm A) R - C, fun δ hδ _ => ?_⟩
  obtain ⟨r, hr, hrδ, hrR, hweighted⟩ := hC δ hδ
  have hclosed : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U :=
    fun _ hx => hDomain ⟨hr.trans_le hx.1, hx.2⟩
  have houter : {x : E | 2 * r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U :=
    fun _ hx => hclosed ⟨(by linarith : r ≤ 2 * r).trans hx.1, hx.2⟩
  have hsmall := (integral_roundShell_two_mul_le_dyadicWeightedIntegral hr
    (integrableOn_roundShell_curvatureSquareDensity hU hclosed ha)
    (fun x hx => hnonneg x (hr.trans hx.1) hx.2.le)).trans hweighted
  have hr₂ : 0 < 2 * r := by positivity
  rw [integral_roundShell_curvatureSquare_eq_outwardFlux_sub hU hr₂ hrR houter ha] at hsmall
  exact ⟨2 * r, hr₂, hrδ.le, sub_le_comm.mp hsmall⟩

/-- The Cartesian cutoff differential is supported between the two plateau radii. -/
theorem cartesianGaugeDifferential_dyadicCutoff_comp_norm_eq_zero_of_notMem_Icc
    {r : ℝ} (hr : 0 < r) {x : E} (hx : ‖x‖ ∉ Icc (9 * r / 8) (15 * r / 8)) :
    cartesianGaugeDifferential (fun y : E => dyadicCutoff hr ‖y‖) x = 0 := by
  have hconst : ∃ c : ℝ, (fun y : E => dyadicCutoff hr ‖y‖) =ᶠ[𝓝 x] fun _ => c := by
    by_cases hleft : ‖x‖ < 9 * r / 8
    · refine ⟨0, ?_⟩
      filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hleft] with y hy
      exact dyadicCutoff_eq_zero hr (le_of_lt (show ‖y‖ < 9 * r / 8 from hy))
    · have hright : 15 * r / 8 < ‖x‖ :=
        lt_of_not_ge (fun h => hx ⟨le_of_not_gt hleft, h⟩)
      refine ⟨1, ?_⟩
      filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hright] with y hy
      exact dyadicCutoff_eq_one hr (le_of_lt (show 15 * r / 8 < ‖y‖ from hy))
  obtain ⟨c, hc⟩ := hconst
  rw [cartesianGaugeDifferential_eq_fderiv, hc.fderiv_eq, fderiv_const_apply]
  exact _root_.map_zero (ofSubsingletonLIE (0 : Fin 1))

end SmoothPoincare.QAF
