import SmoothPoincare

/-! # Public replay of two punctured-chart controls

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
The two control inputs are a singular inverse-radius gauge and a replacement
of the primitive's value only at the puncture.
-/

noncomputable section

open ContinuousAlternatingMap Filter MeasureTheory Metric Set
open scoped ContDiff Topology

namespace SmoothPoincare.QAF.PuncturedGaugeReplay

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ
local notation "P" => ({(0 : E)}ᶜ : Set E)

private theorem mem_puncture_of_norm_pos {x : E} (hx : 0 < ‖x‖) : x ∈ P := by
  simpa only [mem_compl_iff, mem_singleton_iff] using norm_pos_iff.mp hx

private theorem sphere_subset_puncture {r : ℝ} (hr : 0 < r) : sphere (0 : E) r ⊆ P := by
  intro x hx
  have hnorm : ‖x‖ = r := mem_sphere_zero_iff_norm.mp hx
  exact mem_puncture_of_norm_pos (hnorm ▸ hr)

/-- The actual inverse-radius gauge preserves outward flux at every positive radius. -/
theorem inverseRadiusGauge_flux_eq
    {a : E → Alt 1} (ha : ContDiffOn ℝ ∞ a P) {r : ℝ} (hr : 0 < r) :
    outwardRoundFlux
      (cartesianHelicityForm (a - cartesianGaugeDifferential (fun x : E => ‖x‖⁻¹))) r =
      outwardRoundFlux (cartesianHelicityForm a) r := by
  have hf : ContDiffOn ℝ ∞ (fun x : E => ‖x‖⁻¹) P := by
    intro x hx
    have hne : x ≠ 0 := by simpa only [mem_compl_iff, mem_singleton_iff] using hx
    exact ((contDiffAt_norm ℝ hne).inv (norm_ne_zero_iff.mpr hne)).contDiffWithinAt
  exact outwardRoundFlux_cartesianHelicityForm_sub_gauge
    isClosed_singleton.isOpen_compl (sphere_subset_puncture hr) ha hf

private def modifyAtOrigin (a : E → Alt 1) (value : Alt 1) (x : E) : Alt 1 :=
  if x = 0 then value else a x

private theorem modifyAtOrigin_eventuallyEq (a : E → Alt 1) (value : Alt 1)
    {x : E} (hx : x ∈ P) : modifyAtOrigin a value =ᶠ[𝓝 x] a := by
  filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds hx] with y hy
  exact ite_eq_right (by simpa only [mem_compl_iff, mem_singleton_iff] using hy)

private theorem modifyAtOrigin_contDiffOn {a : E → Alt 1} (ha : ContDiff ℝ ∞ a)
    (value : Alt 1) : ContDiffOn ℝ ∞ (modifyAtOrigin a value) P := by
  intro x hx
  exact (ha.contDiffAt.congr_of_eventuallyEq (modifyAtOrigin_eventuallyEq a value hx)).contDiffWithinAt

private theorem modifyAtOrigin_curvatureSquare
    (a : E → Alt 1) (value : Alt 1) {x : E} (hx : x ∈ P) :
    cartesianCurvatureSquareDensity (modifyAtOrigin a value) x =
      cartesianCurvatureSquareDensity a x := by
  unfold cartesianCurvatureSquareDensity
  rw [(modifyAtOrigin_eventuallyEq a value hx).extDeriv_eq]

private theorem modifyAtOrigin_nonnegative {a : E → Alt 1}
    (hpos : ∀ x, 0 < cartesianCurvatureSquareDensity a x) (value : Alt 1)
    {x : E} (hx : 0 < ‖x‖) : 0 ≤ cartesianCurvatureSquareDensity (modifyAtOrigin a value) x := by
  rw [modifyAtOrigin_curvatureSquare a value (mem_puncture_of_norm_pos hx)]
  exact (hpos x).le

/-- Changing a smooth positive-square primitive arbitrarily at the puncture
still allows the original smooth primitive as a repair at every positive test radius. -/
theorem modifyAtOrigin_finiteVolume
    {a : E → Alt 1} (ha : ContDiff ℝ ∞ a)
    (hpos : ∀ x, 0 < cartesianCurvatureSquareDensity a x)
    (value : Alt 1) {R : ℝ} (hR : 0 < R) :
    cartesianCurvatureSquareMeasure (modifyAtOrigin a value) (roundShell 0 R) < ⊤ := by
  apply roundShell_finiteVolume_of_relativeRepairs
    (U := P) isClosed_singleton.isOpen_compl hR _ (modifyAtOrigin_contDiffOn ha value)
  · exact fun _ hx _ => modifyAtOrigin_nonnegative hpos value hx
  · intro r hr _
    exact ⟨a, univ, isOpen_univ, subset_univ _, ha.contDiffOn,
      fun x hx => (modifyAtOrigin_eventuallyEq a value (sphere_subset_puncture hr hx)).symm,
      fun x _ => hpos x⟩
  · exact fun _ hx => mem_puncture_of_norm_pos hx.1

/-- The same point-modified primitive also satisfies the sparse-radius conclusion. -/
theorem modifyAtOrigin_sparseFluxLowerBound
    {a : E → Alt 1} (ha : ContDiff ℝ ∞ a)
    (hpos : ∀ x, 0 < cartesianCurvatureSquareDensity a x)
    (value : Alt 1) {R : ℝ} (hR : 0 < R) :
    ∃ b : ℝ, ∀ r, 0 < r → r < R → ∃ s, 0 < s ∧ s ≤ r ∧
      b ≤ outwardRoundFlux (cartesianHelicityForm (modifyAtOrigin a value)) s :=
  (finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound (U := P)
    isClosed_singleton.isOpen_compl hR (fun _ hx => mem_puncture_of_norm_pos hx.1)
    (modifyAtOrigin_contDiffOn ha value) (fun _ hx _ => modifyAtOrigin_nonnegative hpos value hx)).1
    (modifyAtOrigin_finiteVolume ha hpos value hR)

end SmoothPoincare.QAF.PuncturedGaugeReplay
