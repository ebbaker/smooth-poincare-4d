import SmoothPoincare.MasterTwo.CompactHodgeTemperedFlux
import Mathlib.Analysis.Fourier.FourierTransformDeriv

/-! # Oscillatory tests of the compact variable-coefficient flux
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input a3373c7d. The Lebesgue densities include the original Riemannian Jacobian. -/

noncomputable section
open DifferentialGeometry MeasureTheory Metric Set FourierTransform
open scoped ContDiff Manifold Real
namespace SmoothPoincare.MasterTwo
set_option maxHeartbeats 700000
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
   {z : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M z}
local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "Pairing" => (PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))

/-- The physical localized row tested in the frequency direction. -/
def compactHodgeDirectionDensity (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M z)
    (A : M → Pairing) (F : M → PoleTwoForm) (a : PoleModel → ℝ) (ξ η : Cov)
    (x : PoleModel) : ℂ := (a x * compactHodgeFlux g C A F x ξ η : ℝ)

/-- A variable amplitude supported inside the full chart gives an exact Fourier
identity for every real frequency, including zero. -/
theorem CompactHodgeChartTests.fourierDirection {A : M → Pairing} {F : M → PoleTwoForm}
    {R : ℝ} (ht : CompactHodgeChartTests g C R A F) {a : PoleModel → ℝ}
    (ha : ContDiff ℝ ∞ a) (hs : tsupport a ⊆ ball 0 R) (η : Cov) (v : PoleModel) :
    (2 * Real.pi * Complex.I) *
        𝓕 (compactHodgeDirectionDensity g C A F a (innerSL ℝ v) η) v =
      𝓕 (compactHodgeCutoffFlux g C A F a η) v := by
  let w : Cov := innerSL ℝ v
  let phase (x : PoleModel) : ℂ := Real.fourierChar (-inner ℝ v x)
  let c : ℂ := -2 * Real.pi * Complex.I
  let u := compactHodgeDirectionDensity g C A F a w η
  let k := compactHodgeCutoffFlux g C A F a η
  have hphase : ContDiff ℝ ∞ phase := by
    change ContDiff ℝ ∞ (fun x : PoleModel => Complex.exp (Complex.ofRealCLM (2 * Real.pi * -(w x)) * Complex.I))
    fun_prop
  have hd (x : PoleModel) : HasFDerivAt phase ((c * phase x) • (Complex.ofRealCLM ∘L w)) x :=
    Real.hasFDerivAt_fourierChar_neg_bilinear_right (innerSL ℝ) v x
  have hiu : Integrable u := by
    have h := (ht.localizedFlux ha hs w.contDiff η).1
    change Integrable (fun x => ((a x * compactHodgeFlux g C A F x w η : ℝ) : ℂ))
    simpa only [w.fderiv, Complex.ofRealCLM_apply] using
      Complex.ofRealCLM.integrable_comp h
  have hik : Integrable k := by
    have h := (ht.localizedFlux ha hs (contDiff_const (c := (1 : ℝ))) η).2.1
    change Integrable (fun x => ((compactHodgeFlux g C A F x (fderiv ℝ a x) η : ℝ) : ℂ))
    simpa only [one_mul, Complex.ofRealCLM_apply] using
      Complex.ofRealCLM.integrable_comp h
  have hnorm (x : PoleModel) : ‖phase x‖ = 1 := Circle.norm_coe _
  have hi (f : PoleModel → ℂ) (hf : Integrable f) : Integrable (fun x => phase x * f x) := by
    apply hf.norm.mono' (hphase.continuous.aestronglyMeasurable.mul hf.aestronglyMeasurable)
    exact Filter.Eventually.of_forall (fun x => by simp [hnorm])
  have hleft : Integrable (fun x => c * (phase x * u x)) := (hi u hiu).const_mul _
  have hright := hi k hik
  have part (L : ℂ →L[ℝ] ℝ) :
      (∫ x, L (c * (phase x * u x))) = -(∫ x, L (phase x * k x)) := by
    have hw := (ht.localizedFlux ha hs (L.contDiff.comp hphase) η).2.2
    have hder (x : PoleModel) :
        fderiv ℝ (L ∘ phase) x = (L (c * phase x)) • w := by
      rw [(L.hasFDerivAt.comp x (hd x)).fderiv]
      ext y
      change L ((c * phase x) * (w y : ℂ)) = L (c * phase x) * w y
      rw [mul_comm (c * phase x), ← Complex.real_smul, map_smul, smul_eq_mul, mul_comm]
    have mapReal (b : ℂ) (r : ℝ) : L (b * (r : ℂ)) = r * L b := by
      rw [mul_comm, ← Complex.real_smul, map_smul, smul_eq_mul]
    have hl (x : PoleModel) : L (c * (phase x * u x)) =
        a x * compactHodgeFlux g C A F x (fderiv ℝ (L ∘ phase) x) η := by
      rw [hder, compactHodgeFlux_smul_left, ← mul_assoc]
      change L ((c * phase x) * ((a x * compactHodgeFlux g C A F x w η : ℝ) : ℂ)) = _
      rw [mapReal]
      ring
    have hr (x : PoleModel) : L (phase x * k x) =
        (L ∘ phase) x * compactHodgeFlux g C A F x (fderiv ℝ a x) η := by
      change L (phase x * ((compactHodgeFlux g C A F x (fderiv ℝ a x) η : ℝ) : ℂ)) = _
      rw [mapReal, mul_comm]
      rfl
    simp_rw [hl,hr]
    exact hw
  have hzero : (∫ x, c * (phase x * u x)) = -(∫ x, phase x * k x) := by
    apply Complex.ext
    · simpa only [← Complex.reCLM_apply, ← Complex.reCLM.integral_comp_comm hleft,
        ← Complex.reCLM.integral_comp_comm hright, map_neg] using part Complex.reCLM
    · simpa only [← Complex.imCLM_apply, ← Complex.imCLM.integral_comp_comm hleft,
        ← Complex.imCLM.integral_comp_comm hright, map_neg] using part Complex.imCLM
  have hFourier (f : PoleModel → ℂ) : 𝓕 f v = ∫ x, phase x * f x := by
    simp only [Real.fourier_eq, Circle.smul_def, smul_eq_mul, phase, real_inner_comm v]
  rw [integral_const_mul] at hzero
  change (2 * Real.pi * Complex.I) * 𝓕 u v = 𝓕 k v
  rw [hFourier, hFourier]
  dsimp only [c] at hzero
  linear_combination -hzero
end SmoothPoincare.MasterTwo
