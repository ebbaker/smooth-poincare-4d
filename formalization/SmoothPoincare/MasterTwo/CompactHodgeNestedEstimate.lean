import SmoothPoincare.MasterTwo.CompactHodgeOscillatory
import SmoothPoincare.MasterTwo.CompactHodgeFrequencyGain

/-! # A nested-cutoff estimate using the variable test amplitudes
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The upper bound is computed from the actual outer localized columns in the chart. -/

noncomputable section
open DifferentialGeometry MeasureTheory Metric Set FourierTransform
open scoped ContDiff Manifold Real SchwartzMap
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {z : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M z}
local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "Pairing" => (PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))
local notation "bᵢ" => (EuclideanSpace.basisFun (Fin 4) ℝ)

/-- Integrability of every actual compactly tested row. -/
theorem CompactHodgeChartTests.directionDensity_integrable {A : M → Pairing} {F : M → PoleTwoForm} {R : ℝ}
    (ht : CompactHodgeChartTests g C R A F) {a : PoleModel → ℝ} (ha : ContDiff ℝ ∞ a)
    (hs : tsupport a ⊆ ball 0 R) (ξ η : Cov) :
    Integrable (compactHodgeDirectionDensity g C A F a ξ η) := by
  have h := (ht.localizedFlux ha hs ξ.contDiff η).1
  change Integrable (fun x => ((a x * compactHodgeFlux g C A F x ξ η : ℝ) : ℂ))
  simpa only [ξ.fderiv, Complex.ofRealCLM_apply] using Complex.ofRealCLM.integrable_comp h

/-- A derivative of the inner test amplitude costs only the L¹ mass of
the four columns of the same field on the outer cutoff. -/
theorem CompactHodgeChartTests.cutoffFlux_mass_le {A : M → Pairing} {F : M → PoleTwoForm}
    {R : ℝ} (ht : CompactHodgeChartTests g C R A F) {a χ : PoleModel → ℝ}
    (hχ : ContDiff ℝ ∞ χ) (hsχ : tsupport χ ⊆ ball 0 R)
    (hone : EqOn χ (fun _ => 1) (tsupport a)) {D : ℝ} (hD : 0 ≤ D)
    (hd : ∀ x i, |fderiv ℝ a x (bᵢ i)| ≤ D) (η : Cov) :
    (∫ x, ‖compactHodgeCutoffFlux g C A F a η x‖) ≤
      D * ∑ i, ∫ x, ‖compactHodgeLocalizedColumn g C A F χ η i x‖ := by
  let K := compactHodgeLocalizedColumn g C A F χ η
  have hi (i : Fin 4) : Integrable (K i) := ht.directionDensity_integrable hχ hsχ _ _
  have H (x : PoleModel) : ‖compactHodgeCutoffFlux g C A F a η x‖ ≤
      ∑ i, D * ‖K i x‖ := by
    by_cases hx : x ∈ tsupport a
    · have he := compactHodgeFlux_sum_columns (g := g) (C := C) A F χ x (fderiv ℝ a x) η
      rw [hone hx, one_mul] at he
      change ‖((compactHodgeFlux g C A F x (fderiv ℝ a x) η : ℝ) : ℂ)‖ ≤ _
      rw [Complex.norm_real, he]
      apply (norm_sum_le _ _).trans
      apply Finset.sum_le_sum
      intro i _
      rw [norm_mul, Real.norm_eq_abs]
      exact mul_le_mul (hd x i) (Complex.abs_re_le_norm _) (norm_nonneg _) hD
    · have hz := (notMem_tsupport_iff_eventuallyEq.mp hx).fderiv_eq (𝕜 := ℝ)
      change fderiv ℝ a x = fderiv ℝ (Function.const PoleModel (0 : ℝ)) x at hz
      rw [fderiv_const, Pi.zero_apply] at hz
      change ‖((compactHodgeFlux g C A F x (fderiv ℝ a x) η : ℝ) : ℂ)‖ ≤ _
      rw [hz, show compactHodgeFlux g C A F x 0 η = 0 from by
        simpa only [zero_smul, zero_mul] using compactHodgeFlux_smul_left (g := g) (C := C) A F x 0 (0 : Cov) η]
      exact (by simpa using Finset.sum_nonneg (fun i (_ : i ∈ Finset.univ) => mul_nonneg hD (norm_nonneg (K i x))))
  have hsum := integrable_finsetSum Finset.univ (fun i _ => (hi i).norm.const_mul D)
  calc
    _ ≤ ∫ x, ∑ i, D * ‖K i x‖ :=
      integral_mono_of_nonneg (Filter.Eventually.of_forall (fun _ => norm_nonneg _)) hsum
        (Filter.Eventually.of_forall H)
    _ = _ := by rw [integral_finsetSum Finset.univ (fun i _ => (hi i).norm.const_mul D)]
                simp only [integral_const_mul, Finset.mul_sum, K]

/-- The transform of an a.e. finite decomposition of integrable rows. -/
theorem compactHodge_fourier_sum_ae {u : PoleModel → ℂ} {f : Fin 4 → PoleModel → ℂ}
    (hf : ∀ i, Integrable (f i)) (he : u =ᵐ[volume] fun x => ∑ i, f i x) (v : PoleModel) :
    𝓕 u v = ∑ i, 𝓕 (f i) v := by
  rw [Real.fourier_congr_ae he]
  simp only [Real.fourier_eq, Finset.smul_sum]
  rw [integral_finsetSum]
  intro j _
  exact (VectorFourier.fourierIntegral_convergent_iff Real.continuous_fourierChar
    (innerSL ℝ).continuous₂ v).2 (hf j)

/-- Reconstruction by smooth test amplitudes gives one derivative from the
initial compact L¹ scale. The data on the right concern the outer cutoff and
derivatives of the known coefficients. -/
theorem CompactHodgeChartTests.nested_orderGain {A : M → Pairing} {F : M → PoleTwoForm}
    {R : ℝ} (ht : CompactHodgeChartTests g C R A F) {u : PoleModel → ℂ} (hu : Integrable u)
    {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hsχ : tsupport χ ⊆ ball 0 R)
    {D : ℝ} (hD : 0 ≤ D) (hrec : ∀ v : PoleModel, v ≠ 0 →
      ∃ a : Fin 4 → PoleModel → ℝ,
        (∀ j, ContDiff ℝ ∞ (a j) ∧ tsupport (a j) ⊆ ball 0 R ∧
          EqOn χ (fun _ => 1) (tsupport (a j)) ∧ ∀ x i, |fderiv ℝ (a j) x (bᵢ i)| ≤ D) ∧
        (fun x => (‖v‖ : ℂ) * u x) =ᵐ[volume] fun x => ∑ j,
          compactHodgeDirectionDensity g C A F (a j) (innerSL ℝ v) (cᵢ j) x) :
    let mass := ∑ j : Fin 4, ∑ i, ∫ x, ‖compactHodgeLocalizedColumn g C A F χ (cᵢ j) i x‖
    let bound := D * mass / (2 * Real.pi)
    TemperedDistribution.MemSobolev (-2) 2 (hu.toL1 u : 𝓢'(PoleModel, ℂ)) ∧
      (∫ v, (1 + ‖v‖ ^ 2) ^ (-2 : ℝ) * ‖𝓕 u v‖ ^ 2) ≤
        ((∫ x, ‖u x‖) ^ 2 + bound ^ 2) * ∫ v : PoleModel, (1 + ‖v‖ ^ 2) ^ (-3 : ℝ) := by
  intro mass B
  apply compactHodge_frequencyGain hu
  intro v
  have hπ : 0 < 2 * Real.pi := by positivity
  by_cases hv : v = 0
  · subst v
    simp only [norm_zero, zero_mul]
    exact div_nonneg (mul_nonneg hD (Finset.sum_nonneg (fun _ _ => Finset.sum_nonneg (fun _ _ =>
      integral_nonneg (fun _ => norm_nonneg _))))) hπ.le
  obtain ⟨a,ha,he⟩ := hrec v hv
  let f (j : Fin 4) := compactHodgeDirectionDensity g C A F (a j) (innerSL ℝ v) (cᵢ j)
  let k (j : Fin 4) := compactHodgeCutoffFlux g C A F (a j) (cᵢ j)
  have hi (j : Fin 4) : Integrable (f j) := ht.directionDensity_integrable (ha j).1 (ha j).2.1 _ _
  have htrans : (‖v‖ : ℂ) * 𝓕 u v = ∑ j, 𝓕 (f j) v := by
    have h := compactHodge_fourier_sum_ae hi he v
    have hc := congrFun (VectorFourier.fourierIntegral_const_smul Real.fourierChar volume
      (innerₗ PoleModel) u (‖v‖ : ℂ)) v
    exact hc.symm.trans h
  have hstep (j : Fin 4) : (2 * Real.pi) * ‖𝓕 (f j) v‖ ≤ ∫ x, ‖k j x‖ := by
    have hid := congrArg norm (ht.fourierDirection (ha j).1 (ha j).2.1 (cᵢ j) v)
    have hab : ‖𝓕 (k j) v‖ ≤ ∫ x, ‖k j x‖ := by
      rw [Real.fourier_eq]
      exact (norm_integral_le_integral_norm _).trans_eq (by simp only [Circle.norm_smul])
    change ‖(2 * Real.pi * Complex.I : ℂ) * 𝓕 (f j) v‖ = ‖𝓕 (k j) v‖ at hid
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_I, mul_one,
      Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le] at hid
    norm_num at hid
    exact hid.le.trans hab
  apply (le_div_iff₀ hπ).mpr
  calc
    _ = (2 * Real.pi) * ‖(‖v‖ : ℂ) * 𝓕 u v‖ := by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]; ring
    _ ≤ (2 * Real.pi) * ∑ j, ‖𝓕 (f j) v‖ := by rw [htrans]; gcongr; apply norm_sum_le
    _ ≤ ∑ j, D * ∑ i, ∫ x, ‖compactHodgeLocalizedColumn g C A F χ (cᵢ j) i x‖ := by
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum (fun j _ => (hstep j).trans
        (ht.cutoffFlux_mass_le hχ hsχ (ha j).2.2.1 hD (ha j).2.2.2 (cᵢ j)))
    _ = _ := by rw [Finset.mul_sum]

end SmoothPoincare.MasterTwo
