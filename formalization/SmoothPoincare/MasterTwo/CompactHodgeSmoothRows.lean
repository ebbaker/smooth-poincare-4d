import SmoothPoincare.MasterTwo.CompactHodgeRapidDecay
import SmoothPoincare.MasterTwo.CompactHodgeFourierRepresentative

/-! # Smooth local representatives of the real, measured physical flux rows
For Edward B. Baker III with OpenAI assistance, 30 November 2026. Input a3373c7d.
Use one cutoff and a single Lebesgue full-measure set for all coordinate pairs.
-/
noncomputable section
open DifferentialGeometry MeasureTheory Filter Set Metric FourierTransform
open scoped Manifold ContDiff SchwartzMap
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 900000
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [SigmaCompactSpace M] {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s}
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

/-- All Bessel orders and a smooth a.e. representative of the same localized row. -/
theorem CompactPoleL1WeakNegative.smooth_wedgeRow {F : M → PoleTwoForm} (hF : CompactPoleL1WeakNegative d F)
    (C : SmoothPoleChart I M z) {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ ball 0 R) (i j : Fin 4) :
    let u := compactHodgeWedgeRow d C F i j χ
    ∃ hu : Integrable u, (∀ t : ℝ, TemperedDistribution.MemSobolev t 2 (hu.toL1 u : 𝓢'(PoleModel, ℂ))) ∧
      ContDiff ℝ ∞ (𝓕⁻ (𝓕 u)) ∧ 𝓕⁻ (𝓕 u) =ᵐ[volume] u := by
  intro u
  have hi : Integrable u := (hF.chartTests C hR).1.directionDensity_integrable hχ hs _ _
  have hr := hF.rapid_wedgeRow C hR hχ hs i j
  exact ⟨hi, compactHodge_memSobolev_of_rapid_fourier hi hr, compactHodge_smooth_fourier_representative hi hr⟩

/-- Genuine real rows on a smaller ball. Each representative is smooth through the
center. The simultaneous a.e. equality holds on the full ball. -/
theorem CompactPoleL1WeakNegative.smooth_rows_on_ball {F : M → PoleTwoForm}
    (hF : CompactPoleL1WeakNegative d F) (C : SmoothPoleChart I M z) {R r : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) (hr : 0 < r) (hrR : r < R) :
    ∃ f : Fin 4 → Fin 4 → PoleModel → ℝ, (∀ i j, ContDiff ℝ ∞ (f i j)) ∧
      ∀ᵐ x ∂volume.restrict (ball (0 : PoleModel) r), ∀ i j,
        f i j x = compactHodgeFlux g C (fun q => (d.scale q).formWedge) F x (cᵢ i) (cᵢ j) := by
  let χ : ContDiffBump (0 : PoleModel) := ⟨r, (r + R)/2, hr, by linarith⟩
  have hs : tsupport (⇑χ) ⊆ ball 0 R := by
    rw [χ.tsupport_eq]
    exact closedBall_subset_ball (by change (r+R)/2 < R; linarith)
  let u (i j : Fin 4) := compactHodgeWedgeRow d C F i j χ
  let f (i j : Fin 4) (x : PoleModel) := (𝓕⁻ (𝓕 (u i j)) x).re
  have hh (i j : Fin 4) := hF.smooth_wedgeRow C hR χ.contDiff hs i j
  refine ⟨f, fun i j => Complex.reCLM.contDiff.comp ((hh i j).choose_spec.2.1), ?_⟩
  have ha (i j : Fin 4) : 𝓕⁻ (𝓕 (u i j)) =ᵐ[volume.restrict (ball 0 r)] u i j :=
    ae_restrict_of_ae ((hh i j).choose_spec.2.2)
  filter_upwards [ae_all_iff.mpr (fun i => ae_all_iff.mpr (ha i)), ae_restrict_mem (μ := volume)
    (measurableSet_ball (x := (0 : PoleModel)) (ε := r))] with x hx hxr i j
  have hone : χ x = 1 := χ.one_of_mem_closedBall (ball_subset_closedBall hxr)
  simpa only [f, u, compactHodgeWedgeRow, compactHodgeDirectionDensity, hone, one_mul,
    Complex.ofReal_re] using congrArg Complex.re (hx i j)

end SmoothPoincare.MasterTwo
