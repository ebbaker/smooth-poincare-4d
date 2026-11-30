import SmoothPoincare.MasterTwo.CompactHodgeAmplitudeCalculus
import SmoothPoincare.MasterTwo.CompactHodgeFrequencyRecurrence

/-! # Iterating the physical row equation on a compact chart
For Edward B. Baker III with OpenAI assistance, 30 November 2026. Input a3373c7d.
The induction quantifies over all compactly supported smooth test families,
so each differentiated physical inverse amplitude is eligible at the next step. -/
noncomputable section
open DifferentialGeometry MeasureTheory Filter Set Metric FourierTransform
open scoped Manifold ContDiff SchwartzMap
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
set_option maxHeartbeats 1400000
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [SigmaCompactSpace M] {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {C : SmoothPoleChart I M z}
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))
local notation "bᵢ" => (EuclideanSpace.basisFun (Fin 4) ℝ)

/-- The original complexified wedge density in the two marked coordinate directions. -/
def compactHodgeWedgeRow (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    (F : M → PoleTwoForm) (i j : Fin 4) (a : PoleModel → ℝ) : PoleModel → ℂ :=
  compactHodgeDirectionDensity g C (fun q => (d.scale q).formWedge) F a (cᵢ i) (cᵢ j)

private theorem recurrence_bound {u : ℂ} {f : Fin 4 → Fin 4 → ℂ} {B : Fin 4 → Fin 4 → ℝ}
    {r : ℝ} (hr : 0 ≤ r) (k : ℕ) (he : (2 * Real.pi * Complex.I) * (r : ℂ) * u = ∑ m, ∑ n, f m n)
    (hf : ∀ m n, r^k * ‖f m n‖ ≤ B m n) :
    r^(k+1) * ‖u‖ ≤ (∑ m, ∑ n, B m n) / (2 * Real.pi) := by
  have ht : ‖(2 * Real.pi * Complex.I : ℂ)‖ = 2 * Real.pi := by
    rw [norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le]
    norm_num
  have h := congrArg norm he
  rw [norm_mul, norm_mul, ht, Complex.norm_real, Real.norm_of_nonneg hr] at h
  apply (le_div_iff₀ (by positivity : 0 < 2 * Real.pi)).mpr
  calc
    _ = r ^ k * ((2 * Real.pi * r) * ‖u‖) := by rw [pow_succ]; ring
    _ ≤ r ^ k * ∑ m, ∑ n, ‖f m n‖ := by
      rw [h]
      exact mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans (Finset.sum_le_sum
        (fun m _ => norm_sum_le _ _))) (pow_nonneg hr _)
    _ ≤ _ := by simp only [Finset.mul_sum]; exact Finset.sum_le_sum (fun m _ => Finset.sum_le_sum (fun n _ => hf m n))

/-- All powers of the radial frequency are bounded by repeated application of
the original compact equation at a fixed unit direction. -/
theorem CompactPoleL1WeakNegative.amplitude_frequency_bounds {F : M → PoleTwoForm}
    (hF : CompactPoleL1WeakNegative d F) (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {K : Set PoleModel} (hK : IsCompact K) (hsub : K ⊆ ball 0 R) (k : ℕ) :
    ∀ (a : PoleModel × PoleModel → ℝ), CompactHodgeAmplitudeOn K a → ∀ i j : Fin 4,
      ∃ L : ℝ, ∀ θ : PoleModel, ‖θ‖ = 1 → ∀ r ≥ (0 : ℝ),
        r^k * ‖𝓕 (compactHodgeWedgeRow d C F i j (fun x => a (x, θ))) (r • θ)‖ ≤ L := by
  let A := fun q => (d.scale q).formWedge
  have ht := (hF.chartTests C hR).1
  induction k with
  | zero =>
    intro a ha i j
    obtain ⟨T,hT,hb⟩ := ha.bound hK
    let f := fun x => compactHodgeFlux g C A F x (cᵢ i) (cᵢ j)
    let w := (ball (0 : PoleModel) R).indicator (fun x => ‖f x‖)
    have hw : Integrable w := (integrable_indicator_iff measurableSet_ball).2 (ht.1 (cᵢ i) (cᵢ j)).norm
    refine ⟨∫ x, T * w x, fun θ hθ r _ => ?_⟩
    let u := compactHodgeWedgeRow d C F i j (fun x => a (x, θ))
    have hi : Integrable u := ht.directionDensity_integrable (ha.slice hθ) ((ha.support θ hθ).trans hsub) _ _
    simp only [pow_zero, one_mul, Real.fourier_eq]
    apply (norm_integral_le_integral_norm _).trans
    simp only [Circle.norm_smul]
    apply integral_mono hi.norm (hw.const_mul _)
    intro x
    change ‖((a (x, θ) * f x : ℝ) : ℂ)‖ ≤ T * w x
    rw [Complex.norm_real, norm_mul, Real.norm_eq_abs]
    by_cases hx : x ∈ ball (0 : PoleModel) R
    · rw [show w x = ‖f x‖ from indicator_of_mem hx _]
      exact mul_le_mul_of_nonneg_right (hb θ hθ x) (norm_nonneg _)
    · have hz : a (x, θ) = 0 := image_eq_zero_of_notMem_tsupport (f := fun y => a (y, θ))
        (fun h => hx (hsub (ha.support θ hθ h)))
      simp [w, hx, hz]
  | succ k ih =>
    intro a ha i j
    let b (m : Fin 4) (y : PoleModel × PoleModel) := a y * compactHodgePhysicalAmplitude d C i j m y
    let c (m n : Fin 4) (y : PoleModel × PoleModel) := fderiv ℝ (fun x => b m (x, y.2)) y.1 (bᵢ n)
    have hb (m : Fin 4) : CompactHodgeAmplitudeOn K (b m) :=
      ha.mul (fun x hx θ hθ => compactHodgePhysicalAmplitude_contDiffAt d C hR (hsub hx) hθ i j m)
    have hc (m n : Fin 4) : CompactHodgeAmplitudeOn K (c m n) := (hb m).spatialDerivative (bᵢ n)
    choose L hL using fun m n => ih (c m n) (hc m n) n m
    refine ⟨(∑ m, ∑ n, L m n) / (2 * Real.pi), fun θ hθ r hr => ?_⟩
    have he := hF.fourierRecurrence C hR (fun x => a (x, θ)) (ha.slice hθ) ((ha.support θ hθ).trans hsub)
      θ hθ r i j (fun m => ⟨(hb m).slice hθ, ((hb m).support θ hθ).trans hsub⟩)
      (fun m n => ⟨(hc m n).slice hθ, ((hc m n).support θ hθ).trans hsub⟩)
    exact recurrence_bound hr k he (fun m n => hL m n θ hθ r hr)

/-- The transform of every smooth localization of every physical wedge row of
the original field decays to arbitrary polynomial order, including on a pole chart. -/
theorem CompactPoleL1WeakNegative.rapid_wedgeRow {F : M → PoleTwoForm}
    (hF : CompactPoleL1WeakNegative d F) (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ ball 0 R) (i j : Fin 4) (k : ℕ) :
    ∃ B : ℝ, ∀ v : PoleModel, ‖v‖^k * ‖𝓕 (compactHodgeWedgeRow d C F i j χ) v‖ ≤ B := by
  have hK : IsCompact (tsupport χ) := (isCompact_closedBall (0 : PoleModel) R).of_isClosed_subset
    (isClosed_tsupport _) (hs.trans ball_subset_closedBall)
  have ha : CompactHodgeAmplitudeOn (tsupport χ) (fun y => χ y.1) :=
    ⟨fun x _ θ _ => hχ.contDiffAt.comp (x, θ) contDiffAt_fst, fun _ _ => Subset.rfl⟩
  obtain ⟨B,hB⟩ := hF.amplitude_frequency_bounds C hR hK hs k _ ha i j
  refine ⟨B, fun v => ?_⟩
  by_cases hv : v = 0
  · subst v
    simpa only [norm_zero, zero_smul] using hB (bᵢ 0) ((bᵢ).orthonormal.norm_eq_one 0) 0 le_rfl
  · have hr := norm_ne_zero_iff.mpr hv
    let θ := ‖v‖⁻¹ • v
    have hθ : ‖θ‖ = 1 := by simp [θ, norm_smul, hr]
    simpa [θ, smul_smul, hr] using hB θ hθ ‖v‖ (norm_nonneg _)

end SmoothPoincare.MasterTwo
