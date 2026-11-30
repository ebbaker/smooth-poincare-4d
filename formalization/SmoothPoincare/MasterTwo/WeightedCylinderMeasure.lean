import SmoothPoincare.MasterTwo.WeightedCylinderComparison
import Mathlib.MeasureTheory.Constructions.HaarToSphere

/-! # Cartesian weighted measure on the full logarithmic cylinder
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
This is the change of measure for arbitrary nonnegative angular profiles. -/
noncomputable section
open MeasureTheory Filter Set Metric Function
open scoped ENNReal Topology

namespace SmoothPoincare.MasterTwo

private theorem log_radial_lintegral (f : ℝ → ℝ≥0∞) :
    (∫⁻ r in Ioi (0 : ℝ), ENNReal.ofReal r⁻¹ * f (Real.log r)) = ∫⁻ z, f z := by
  have h := lintegral_image_eq_lintegral_abs_deriv_mul MeasurableSet.univ
    (fun z _ => (Real.hasDerivAt_exp z).hasDerivWithinAt) Real.exp_injective.injOn
    (fun r => ENNReal.ofReal r⁻¹ * f (Real.log r))
  rw [image_univ, Real.range_exp, Measure.restrict_univ] at h
  refine h.trans ?_
  apply lintegral_congr
  intro z
  rw [Real.log_exp, abs_of_pos (Real.exp_pos _), ← mul_assoc, ← ENNReal.ofReal_mul (Real.exp_pos _).le,
    mul_inv_cancel₀ (Real.exp_ne_zero _), ENNReal.ofReal_one, one_mul]

/-- Polar coordinates followed by z=log r carry r⁻⁴ dx to dS dz, with the
sphere measure induced by Euclidean volume. No radial symmetry or finiteness of
the energy is required. Tail restrictions can be inserted in the profile. -/
theorem cylinderPolarEnergyMeasure [MeasurableSpace PoleModel] [BorelSpace PoleModel]
    (μ : Measure PoleModel) [μ.IsAddHaarMeasure] (f : Metric.sphere (0 : PoleModel) 1 × ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ x : ({0}ᶜ : Set PoleModel), ENNReal.ofReal ((‖(x : PoleModel)‖ ^ 4)⁻¹) *
      f ((homeomorphUnitSphereProd PoleModel x).1, Real.log ‖(x : PoleModel)‖)
      ∂μ.comap Subtype.val) =
    ∫⁻ θ, ∫⁻ z, f (θ,z) ∂volume ∂μ.toSphere := by
  let k := fun y : Metric.sphere (0 : PoleModel) 1 × Ioi (0 : ℝ) =>
    ENNReal.ofReal ((y.2.val ^ 4)⁻¹) * f (y.1, Real.log y.2.val)
  have hk : Measurable k := by dsimp [k]; fun_prop
  have hp := μ.measurePreserving_homeomorphUnitSphereProd.lintegral_comp_emb
    (homeomorphUnitSphereProd PoleModel).measurableEmbedding k
  have hdim : Module.finrank ℝ PoleModel - 1 = 3 := by simp [PoleModel]
  rw [hdim] at hp
  refine Eq.trans ?_ (hp.trans ?_)
  · simp only [k, homeomorphUnitSphereProd_apply_snd_coe]
  rw [lintegral_prod k hk.aemeasurable]
  apply lintegral_congr
  intro θ
  rw [Measure.volumeIoiPow, lintegral_withDensity_eq_lintegral_mul_non_measurable _
    ((measurable_subtype_coe.pow_const 3).ennreal_ofReal) (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  change (∫⁻ r : Ioi (0 : ℝ), ENNReal.ofReal (r.val ^ 3) * (ENNReal.ofReal ((r.val ^ 4)⁻¹) *
    f (θ,Real.log r.val)) ∂(volume : Measure ℝ).comap Subtype.val) = _
  rw [lintegral_subtype_comap measurableSet_Ioi (fun r : ℝ => ENNReal.ofReal (r^3) *
    (ENNReal.ofReal ((r^4)⁻¹) * f (θ,Real.log r)))]
  refine Eq.trans ?_ (log_radial_lintegral (fun z => f (θ,z)))
  apply setLIntegral_congr_fun measurableSet_Ioi
  intro r hr
  have hr' : 0 < r := hr
  dsimp only
  rw [← mul_assoc, ← ENNReal.ofReal_mul (pow_nonneg hr'.le _),
    show r^3 * (r^4)⁻¹ = r⁻¹ by field_simp]

/-- Polar coordinates followed by z=log r carry r⁻⁴ dx to dS dz, with the
sphere measure induced by Euclidean volume. No radial symmetry or finiteness of
the energy is required. Tail restrictions can be inserted in the profile. -/
theorem cylinderPolarEnergy (f : Metric.sphere (0 : PoleModel) 1 × ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ x : ({0}ᶜ : Set PoleModel), ENNReal.ofReal ((‖(x : PoleModel)‖ ^ 4)⁻¹) *
      f ((homeomorphUnitSphereProd PoleModel x).1, Real.log ‖(x : PoleModel)‖)
      ∂(volume : Measure PoleModel).comap Subtype.val) =
    ∫⁻ θ, ∫⁻ z, f (θ,z) ∂volume ∂(volume : Measure PoleModel).toSphere := cylinderPolarEnergyMeasure volume f hf

end SmoothPoincare.MasterTwo
