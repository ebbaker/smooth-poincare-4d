import SmoothPoincare.MasterTwo.CompactHodgePhysicalAmplitude
import SmoothPoincare.MasterTwo.CompactHodgeNestedEstimate
import SmoothPoincare.MasterTwo.CompactHodgeInterior

/-! # Negative-order gain on the original compact chart, including the pole
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. Input a3373c7d.
The test amplitudes and outer error constant depend only on the compact metric,
the chart and the inner cutoff. All integrals of the unknown use the same field. -/
noncomputable section
open DifferentialGeometry MeasureTheory Filter Set Metric FourierTransform
open scoped Manifold ContDiff SchwartzMap
namespace SmoothPoincare.MasterTwo
set_option maxHeartbeats 1600000
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [SigmaCompactSpace M] {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))
local notation "bᵢ" => (EuclideanSpace.basisFun (Fin 4) ℝ)

/-- For any nested smooth cutoffs on a regular chart ball, a single constant
works for all compact integrable weakly negative fields on the original manifold.
Every localized wedge coordinate has a quantitative order-minus-two Bessel bound. -/
theorem compactHodge_nested_interior_gain (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {χ χ₁ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ ball 0 R)
    (hχ₁ : ContDiff ℝ ∞ χ₁) (hs₁ : tsupport χ₁ ⊆ ball 0 R)
    (hone : EqOn χ₁ (fun _ => 1) (tsupport χ)) (i j : Fin 4) :
    ∃ D ≥ (0 : ℝ), ∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
      let A := fun (q : M) => (d.scale q).formWedge
      let u := compactHodgeDirectionDensity g C A F χ (cᵢ i) (cᵢ j)
      let mass := ∑ m : Fin 4, ∑ n, ∫ x, ‖compactHodgeLocalizedColumn g C A F χ₁ (cᵢ m) n x‖
      ∃ hu : Integrable u, TemperedDistribution.MemSobolev (-2) 2 (hu.toL1 u : 𝓢'(PoleModel, ℂ)) ∧
        (∫ v : PoleModel, (1 + ‖v‖ ^ 2) ^ (-2 : ℝ) * ‖𝓕 u v‖ ^ 2) ≤
          ((∫ x, ‖u x‖) ^ 2 + (D * mass / (2 * Real.pi)) ^ 2) *
            ∫ v : PoleModel, (1 + ‖v‖ ^ 2) ^ (-3 : ℝ) := by
  let W := compactHodgePhysicalAmplitude d C i j
  have hW (m : Fin 4) (x : PoleModel) (hx : x ∈ ball 0 R) (θ : PoleModel) (hθ : ‖θ‖ = 1) :
      ContDiffAt ℝ ∞ (W m) (x, θ) := compactHodgePhysicalAmplitude_contDiffAt d C hR hx hθ i j m
  choose K hK hB using fun m => compactHodgeDirectionAmplitude_basis_bound hχ hs (hW m)
  let D := ∑ m, K m
  have hD : 0 ≤ D := Finset.sum_nonneg fun m _ => hK m
  refine ⟨D, hD, fun F hF => ?_⟩
  let A := fun (q : M) => (d.scale q).formWedge
  let u := compactHodgeDirectionDensity g C A F χ (cᵢ i) (cᵢ j)
  have ht := (hF.chartTests C hR).1
  have hu : Integrable u := ht.directionDensity_integrable hχ hs _ _
  refine ⟨hu, ht.nested_orderGain hu hχ₁ hs₁ hD ?_⟩
  intro v hv
  let θ := ‖v‖⁻¹ • v
  have hr := norm_ne_zero_iff.mpr hv
  have hθ : ‖θ‖ = 1 := by simp [θ, norm_smul, hr]
  have hvθ : ‖v‖ • θ = v := by simp [θ, smul_smul, hr]
  let a (m : Fin 4) := compactHodgeDirectionAmplitude χ (W m) θ
  refine ⟨a, fun m => ?_, ?_⟩
  · obtain ⟨h, hsub, _⟩ := compactHodgeDirectionAmplitude_smooth hχ hs (hW m) θ hθ
    exact ⟨h, hsub.trans hs, hone.mono hsub, fun x n =>
      (hB m θ hθ x n).trans (Finset.single_le_sum (fun k _ => hK k) (Finset.mem_univ m))⟩
  have ha := compactHodge_chart_ae C hR hF.weakNegative.1
  filter_upwards [(ae_restrict_iff' measurableSet_ball).mp ha] with x hx
  by_cases hxs : x ∈ tsupport χ
  · have hflux := compactHodgePhysicalAmplitude_flux d C (hR (ball_subset_closedBall (hs hxs))) hθ i j (hx (hs hxs))
    have hdir : innerSL ℝ v = ‖v‖ • innerSL ℝ θ := by
      calc
        innerSL ℝ v = innerSL ℝ (‖v‖ • θ) := congrArg (innerSL ℝ) hvθ.symm
        _ = _ := by simp
    simp only [u, compactHodgeDirectionDensity, a, compactHodgeDirectionAmplitude]
    rw [hflux]
    simp only [hdir, compactHodgeFlux_smul_left, Finset.mul_sum, Complex.ofReal_sum,
      Complex.ofReal_mul, W]
    apply Finset.sum_congr rfl
    intro m _
    ring
  · have hz := image_eq_zero_of_notMem_tsupport hxs
    simp [u, compactHodgeDirectionDensity, a, compactHodgeDirectionAmplitude, hz]

end SmoothPoincare.MasterTwo
