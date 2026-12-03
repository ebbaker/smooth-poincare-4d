import Mathlib.MeasureTheory.Measure.WithDensity
import SmoothPoincare.QAF.RoundShellStokes

/-! # Curvature-square measure and outward round helicity

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
All shell budgets use the same primitive on a neighborhood of the punctured ball and
its outer sphere.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory Set
open scoped ContDiff

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "e" => EuclideanSpace.basisFun (Fin 4) ℝ
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- The unhalved square of the curvature in the positive orthonormal Cartesian frame. -/
def cartesianCurvatureSquareDensity (a : E → Alt 1) (x : E) : ℝ :=
  ((extDeriv a x) ∧[ℝ] (extDeriv a x)) e

/-- The measure of the curvature-square density wherever that density is nonnegative. -/
def cartesianCurvatureSquareMeasure (a : E → Alt 1) : Measure E :=
  volume.withDensity fun x => ENNReal.ofReal (cartesianCurvatureSquareDensity a x)

private theorem measurableSet_roundShell (r R : ℝ) : MeasurableSet (roundShell r R) :=
  ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)).measurableSet

/-- The curvature-square density is integrable on every shell whose compact
closure lies in the smooth domain of the primitive. -/
theorem integrableOn_roundShell_curvatureSquareDensity {U : Set E} {a : E → Alt 1}
    {r R : ℝ} (hU : IsOpen U)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U) :
    IntegrableOn (cartesianCurvatureSquareDensity a) (roundShell r R) volume := by
  let K : Set E := {x | r ≤ ‖x‖ ∧ ‖x‖ ≤ R}
  have hK : IsCompact K := by
    refine (isCompact_closedBall (0 : E) R).of_isClosed_subset ?_ ?_
    · exact (isClosed_le continuous_const continuous_norm).inter
        (isClosed_le continuous_norm continuous_const)
    · intro x hx
      simpa [Metric.mem_closedBall, dist_zero_right] using hx.2
  have hβ := cartesianHelicityForm_contDiffOn hU ha
  have hderiv := DifferentialForm.contDiffOn_extDeriv_infty (cartesianHelicityForm a) hβ hU
  have hcont : ContinuousOn (cartesianCurvatureSquareDensity a) U := by
    refine ((ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp_continuousOn'
      hderiv.continuousOn).congr ?_
    intro x hx
    change cartesianCurvatureSquareDensity a x = extDeriv (cartesianHelicityForm a) x e
    rw [extDeriv_cartesianHelicityForm hU ha hx]
    rfl
  exact ((hcont.mono hKU).integrableOn_compact hK).mono_set
    (fun _ hx => ⟨hx.1.le, hx.2.le⟩)

/-- The integral of the curvature square is outer helicity minus inner helicity. -/
theorem integral_roundShell_curvatureSquare_eq_outwardFlux_sub {U : Set E} {a : E → Alt 1}
    {r R : ℝ} (hU : IsOpen U) (hr : 0 < r) (hrR : r < R)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U) :
    (∫ x in roundShell r R, cartesianCurvatureSquareDensity a x) =
      outwardRoundFlux (cartesianHelicityForm a) R -
        outwardRoundFlux (cartesianHelicityForm a) r := by
  have hEq : EqOn (cartesianCurvatureSquareDensity a)
      (fun x => extDeriv (cartesianHelicityForm a) x e) (roundShell r R) := by
    intro x hx
    change cartesianCurvatureSquareDensity a x = extDeriv (cartesianHelicityForm a) x e
    rw [extDeriv_cartesianHelicityForm hU ha (hKU ⟨hx.1.le, hx.2.le⟩)]
    rfl
  rw [setIntegral_congr_fun (measurableSet_roundShell r R) hEq]
  exact integral_roundShell_extDeriv_eq_outwardFlux_sub hU hr hrR hKU
    (cartesianHelicityForm_contDiffOn hU ha)

/-- For a nonnegative curvature square, the same signed shell identity gives the
shell mass of the curvature-square measure. -/
theorem roundShell_curvatureSquareMeasure_eq_outwardFlux_sub {U : Set E} {a : E → Alt 1}
    {r R : ℝ} (hU : IsOpen U) (hr : 0 < r) (hrR : r < R)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U)
    (hnonnegative : ∀ x ∈ roundShell r R, 0 ≤ cartesianCurvatureSquareDensity a x) :
    cartesianCurvatureSquareMeasure a (roundShell r R) =
      ENNReal.ofReal (outwardRoundFlux (cartesianHelicityForm a) R -
        outwardRoundFlux (cartesianHelicityForm a) r) := by
  have hs := measurableSet_roundShell r R
  have hnn : 0 ≤ᵐ[volume.restrict (roundShell r R)] cartesianCurvatureSquareDensity a := by
    filter_upwards [ae_restrict_mem hs] with x hx
    exact hnonnegative x hx
  rw [cartesianCurvatureSquareMeasure, withDensity_apply _ hs,
    ← ofReal_integral_eq_lintegral_ofReal
      (integrableOn_roundShell_curvatureSquareDensity hU hKU ha) hnn,
    integral_roundShell_curvatureSquare_eq_outwardFlux_sub hU hr hrR hKU ha]

/-- For a fixed primitive on a neighborhood of the punctured ball including the
outer sphere, finite unhalved curvature-square volume is equivalent to one
lower bound for the outward helicity over all positive inner radii. -/
theorem finiteCurvatureSquareVolume_iff_outwardFlux_lowerBound
    {U : Set E} {a : E → Alt 1} {R : ℝ} (hU : IsOpen U) (hR : 0 < R)
    (hDomain : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U)
    (hnonnegative : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → 0 ≤ cartesianCurvatureSquareDensity a x) :
    cartesianCurvatureSquareMeasure a (roundShell 0 R) < ⊤ ↔
      ∃ b : ℝ, ∀ r, 0 < r → r < R → b ≤ outwardRoundFlux (cartesianHelicityForm a) r := by
  refine roundShell_finiteVolume_iff_lowerBound _ _ hR (fun r hr hrR => ?_)
  exact roundShell_curvatureSquareMeasure_eq_outwardFlux_sub hU hr hrR
    (fun _ hx => hDomain ⟨hr.trans_le hx.1, hx.2⟩) ha
    (fun x hx => hnonnegative x (hr.trans hx.1) hx.2.le)

/-- For nonnegative curvature square the outward helicity is nondecreasing with radius. -/
theorem outwardRoundFlux_cartesianHelicityForm_mono
    {U : Set E} {a : E → Alt 1} {R r s : ℝ} (hU : IsOpen U)
    (hDomain : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U)
    (hnonnegative : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → 0 ≤ cartesianCurvatureSquareDensity a x)
    (hr : 0 < r) (hrs : r ≤ s) (hsR : s ≤ R) :
    outwardRoundFlux (cartesianHelicityForm a) r ≤
      outwardRoundFlux (cartesianHelicityForm a) s := by
  rcases lt_or_eq_of_le hrs with hlt | rfl
  · have hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ s} ⊆ U :=
      fun _ hx => hDomain ⟨hr.trans_le hx.1, hx.2.trans hsR⟩
    have hIntegral : 0 ≤ ∫ x in roundShell r s, cartesianCurvatureSquareDensity a x :=
      setIntegral_nonneg (measurableSet_roundShell r s)
        (fun x hx => hnonnegative x (hr.trans hx.1) (hx.2.le.trans hsR))
    rw [integral_roundShell_curvatureSquare_eq_outwardFlux_sub hU hr hlt hKU ha] at hIntegral
    exact sub_nonneg.mp hIntegral
  · exact le_rfl

/-- A lower bound at radii arbitrarily close to zero suffices for finite curvature-square
volume on the punctured ball. -/
theorem finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound
    {U : Set E} {a : E → Alt 1} {R : ℝ} (hU : IsOpen U) (hR : 0 < R)
    (hDomain : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U)
    (hnonnegative : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → 0 ≤ cartesianCurvatureSquareDensity a x) :
    cartesianCurvatureSquareMeasure a (roundShell 0 R) < ⊤ ↔
      ∃ b : ℝ, ∀ r, 0 < r → r < R →
        ∃ s, 0 < s ∧ s ≤ r ∧ b ≤ outwardRoundFlux (cartesianHelicityForm a) s := by
  rw [finiteCurvatureSquareVolume_iff_outwardFlux_lowerBound hU hR hDomain ha hnonnegative]
  constructor
  · rintro ⟨b, lower⟩
    exact ⟨b, fun r hr hrR => ⟨r, hr, le_rfl, lower r hr hrR⟩⟩
  · rintro ⟨b, lower⟩
    refine ⟨b, fun r hr hrR => ?_⟩
    obtain ⟨s, hs, hsr, hb⟩ := lower r hr hrR
    exact hb.trans
      (outwardRoundFlux_cartesianHelicityForm_mono hU hDomain ha hnonnegative hs hsr hrR.le)

end SmoothPoincare.QAF
