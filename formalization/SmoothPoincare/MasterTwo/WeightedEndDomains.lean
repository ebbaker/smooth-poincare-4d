import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! # Weighted L² on a four-dimensional end

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The physical measure is a parameter. The radius is positive on the selected
end and its inverse fourth power supplies the cylindrical density.
-/

noncomputable section

open MeasureTheory Set Filter
open scoped ENNReal NNReal

namespace SmoothPoincare.MasterTwo

variable {X : Type*} [MeasurableSpace X]

/-- The physical measure restricted to the selected exterior end. -/
def physicalEndMeasure (μ : Measure X) (r : X → ℝ) (R : ℝ) : Measure X :=
  μ.restrict (r ⁻¹' Ioi R)

/-- The dimension-four cylindrical density in the physical measure. -/
def cylindricalEndDensity (r : X → ℝ) (x : X) : ℝ≥0∞ :=
  ENNReal.ofReal (r x ^ (-4 : ℝ))

/-- The end measure r⁻⁴ dμ on the region r > R. -/
def cylindricalEndMeasure (μ : Measure X) (r : X → ℝ) (R : ℝ) : Measure X :=
  (physicalEndMeasure μ r R).withDensity (cylindricalEndDensity r)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Multiply by r⁻ᵟ to express a weighted function in the cylindrical L² space. -/
def weightedEndCoefficient (r : X → ℝ) (δ : ℝ) (u : X → E) (x : X) : E :=
  r x ^ (-δ) • u x

/-- End membership for the convention L²δ = r^δ L²(r⁻⁴ dμ). -/
def WeightedEndL2 (μ : Measure X) (r : X → ℝ) (R δ : ℝ) (u : X → E) : Prop :=
  MemLp (weightedEndCoefficient r δ u) 2 (cylindricalEndMeasure μ r R)

private theorem measurable_cylindricalEndDensity {r : X → ℝ} (hr : Measurable r) :
    Measurable (cylindricalEndDensity r) :=
  (hr.pow measurable_const).ennreal_ofReal

private theorem ae_positive_of_physicalEnd {μ : Measure X} {r : X → ℝ} {R : ℝ}
    (hr : Measurable r) (hR : 0 ≤ R) :
    ∀ᵐ x ∂physicalEndMeasure μ r R, 0 < r x :=
  (ae_restrict_mem (hr measurableSet_Ioi)).mono fun _ hx => hR.trans_lt hx

/-- Multiplying the unscaled target of D by r gives exactly the weighted target of rD. -/
theorem weightedEndL2_radius_smul_iff {μ : Measure X} {r : X → ℝ} {R : ℝ}
    (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ) (u : X → E) :
    WeightedEndL2 μ r R δ (fun x => r x • u x) ↔ WeightedEndL2 μ r R (δ - 1) u := by
  apply memLp_congr_ae
  have hp := (withDensity_absolutelyContinuous (physicalEndMeasure μ r R)
    (cylindricalEndDensity r)).ae_le (ae_positive_of_physicalEnd (μ := μ) hr hR)
  filter_upwards [hp] with x hx
  change r x ^ (-δ) • (r x • u x) = r x ^ (-(δ - 1)) • u x
  have hweight : r x ^ (-δ) * r x = r x ^ (-(δ - 1)) := by
    calc
      r x ^ (-δ) * r x = r x ^ (-δ) * r x ^ (1 : ℝ) := by rw [Real.rpow_one]
      _ = r x ^ (-(δ - 1)) := by
        rw [← Real.rpow_add hx, show -δ + 1 = -(δ - 1) by ring]
  rw [smul_smul, hweight]

/-- The complementary weight for pairing L²_{δ - 1} with the physical volume measure. -/
def endAdjointWeight (δ : ℝ) : ℝ := -3 - δ

theorem endAdjointWeight_involutive : Function.Involutive endAdjointWeight := by
  intro δ
  unfold endAdjointWeight
  ring

theorem endAdjointWeight_eq_self_iff (δ : ℝ) : endAdjointWeight δ = δ ↔ δ = -3 / 2 := by
  unfold endAdjointWeight
  constructor <;> intro h <;> linarith

theorem endAdjointWeight_mem_Ioo_iff (δ : ℝ) :
    endAdjointWeight δ ∈ Ioo (-3 : ℝ) 0 ↔ δ ∈ Ioo (-3 : ℝ) 0 := by
  simp only [mem_Ioo, endAdjointWeight]
  constructor <;> rintro ⟨h, h'⟩ <;> exact ⟨by linarith, by linarith⟩

theorem endTargetWeight_mem_Ioo_iff (δ : ℝ) :
    δ - 1 ∈ Ioo (-4 : ℝ) (-1) ↔ δ ∈ Ioo (-3 : ℝ) 0 := by
  simp only [mem_Ioo]
  constructor <;> rintro ⟨h, h'⟩ <;> exact ⟨by linarith, by linarith⟩

/-- The product of the two inverse weights and the cylindrical density is exactly one. -/
theorem endAdjointWeight_density_product {r : ℝ} (hr : 0 < r) (δ : ℝ) :
    r ^ (-4 : ℝ) * (r ^ (-(δ - 1)) * r ^ (-endAdjointWeight δ)) = 1 := by
  rw [← Real.rpow_add hr, ← Real.rpow_add hr]
  have h : -4 + (-(δ - 1) + -endAdjointWeight δ) = 0 := by
    unfold endAdjointWeight
    ring
  rw [h, Real.rpow_zero]

section Pairing

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

private theorem weightedEnd_pairing_density_ae {μ : Measure X} {r : X → ℝ} {R : ℝ}
    (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ) (u v : X → V) :
    (fun x => (cylindricalEndDensity r x).toReal •
      inner ℝ (weightedEndCoefficient r (δ - 1) u x)
        (weightedEndCoefficient r (endAdjointWeight δ) v x)) =ᵐ[physicalEndMeasure μ r R]
      (fun x => inner ℝ (u x) (v x)) := by
  filter_upwards [ae_positive_of_physicalEnd (μ := μ) hr hR] with x hx
  simp only [cylindricalEndDensity, weightedEndCoefficient,
    ENNReal.toReal_ofReal (Real.rpow_nonneg hx.le _), real_inner_smul_left,
    real_inner_smul_right, smul_eq_mul]
  rw [← mul_assoc, ← mul_assoc, mul_assoc (r x ^ (-4 : ℝ)),
    mul_comm (r x ^ (-endAdjointWeight δ)) (r x ^ (-(δ - 1))),
    endAdjointWeight_density_product hx, one_mul]

private theorem weightedEnd_integrable_cylindrical_inner {μ : Measure X} {r : X → ℝ}
    {R δ : ℝ} {u v : X → V}
    (hu : WeightedEndL2 μ r R (δ - 1) u)
    (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v) :
    Integrable (fun x => inner ℝ (weightedEndCoefficient r (δ - 1) u x)
      (weightedEndCoefficient r (endAdjointWeight δ) v x)) (cylindricalEndMeasure μ r R) := by
  have hprod := hu.norm.integrable_mul hv.norm
  exact hprod.mono (hu.aestronglyMeasurable.inner hv.aestronglyMeasurable)
    (Eventually.of_forall fun x => by
      simpa only [Pi.mul_apply, Real.norm_eq_abs,
        abs_of_nonneg (mul_nonneg (norm_nonneg _) (norm_nonneg _))] using
        abs_real_inner_le_norm (weightedEndCoefficient r (δ - 1) u x)
          (weightedEndCoefficient r (endAdjointWeight δ) v x))

/-- Hölder gives absolute integrability in the physical measure at the dual weight. -/
theorem weightedEnd_integrable_physical_inner {μ : Measure X} {r : X → ℝ} {R δ : ℝ}
    (hr : Measurable r) (hR : 0 ≤ R) {u v : X → V}
    (hu : WeightedEndL2 μ r R (δ - 1) u)
    (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v) :
    Integrable (fun x => inner ℝ (u x) (v x)) (physicalEndMeasure μ r R) := by
  have hc := weightedEnd_integrable_cylindrical_inner hu hv
  exact ((integrable_withDensity_iff_integrable_smul'
    (measurable_cylindricalEndDensity hr) (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)).mp
      hc).congr (weightedEnd_pairing_density_ae hr hR δ u v)

/-- The physical-volume pairing uses the ordinary L² pairing of the weighted coefficients. -/
theorem weightedEnd_physical_inner_eq {μ : Measure X} {r : X → ℝ} {R : ℝ}
    (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ) (u v : X → V) :
    (∫ x, inner ℝ (u x) (v x) ∂physicalEndMeasure μ r R) =
      ∫ x, inner ℝ (weightedEndCoefficient r (δ - 1) u x)
        (weightedEndCoefficient r (endAdjointWeight δ) v x) ∂cylindricalEndMeasure μ r R := by
  unfold cylindricalEndMeasure
  rw [integral_withDensity_eq_integral_toReal_smul (measurable_cylindricalEndDensity hr)
    (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  exact integral_congr_ae (weightedEnd_pairing_density_ae hr hR δ u v).symm

/-- The L¹ norm of the physical pairing is bounded by the two weighted L² norms. -/
theorem weightedEnd_abs_physical_inner_le {μ : Measure X} {r : X → ℝ} {R δ : ℝ}
    (hr : Measurable r) (hR : 0 ≤ R) {u v : X → V}
    (hu : WeightedEndL2 μ r R (δ - 1) u)
    (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v) :
    (∫ x, |inner ℝ (u x) (v x)| ∂physicalEndMeasure μ r R) ≤
      (∫ x, ‖weightedEndCoefficient r (δ - 1) u x‖ ^ (2 : ℝ) ∂cylindricalEndMeasure μ r R) ^
        (1 / (2 : ℝ)) *
      (∫ x, ‖weightedEndCoefficient r (endAdjointWeight δ) v x‖ ^ (2 : ℝ)
        ∂cylindricalEndMeasure μ r R) ^ (1 / (2 : ℝ)) := by
  let a := weightedEndCoefficient r (δ - 1) u
  let b := weightedEndCoefficient r (endAdjointWeight δ) v
  let ν := cylindricalEndMeasure μ r R
  have hEq : (∫ x, |inner ℝ (u x) (v x)| ∂physicalEndMeasure μ r R) =
      ∫ x, |inner ℝ (a x) (b x)| ∂ν := by
    unfold ν cylindricalEndMeasure
    rw [integral_withDensity_eq_integral_toReal_smul (measurable_cylindricalEndDensity hr)
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
    apply integral_congr_ae
    filter_upwards [weightedEnd_pairing_density_ae hr hR δ u v (μ := μ)] with x hx
    rw [← hx, smul_eq_mul, abs_mul, abs_of_nonneg ENNReal.toReal_nonneg]
    rfl
  rw [hEq]
  have hleft := (weightedEnd_integrable_cylindrical_inner hu hv).abs
  have hright := hu.norm.integrable_mul hv.norm
  refine (integral_mono_ae hleft hright (Eventually.of_forall fun x =>
    abs_real_inner_le_norm (a x) (b x))).trans ?_
  have htwo : Real.HolderConjugate 2 2 := by
    rw [Real.holderConjugate_iff]
    norm_num
  exact integral_mul_norm_le_Lp_mul_Lq htwo
    (by simpa [WeightedEndL2] using hu) (by simpa [WeightedEndL2] using hv)

end Pairing

/-- A scalar homogeneous mode on the logarithmic half-line is square-integrable
after cylindrical weighting exactly when its real exponent is below the weight. -/
theorem cylindricalHomogeneous_memLp_iff (q : ℂ) (δ T : ℝ) :
    MemLp (fun z : ℝ => Complex.exp ((q - (δ : ℂ)) * (z : ℂ))) 2
      ((volume : Measure ℝ).restrict (Ioi T)) ↔ q.re < δ := by
  let f (z : ℝ) := Complex.exp ((q - (δ : ℂ)) * (z : ℂ))
  have hf : Continuous f := by fun_prop
  change MemLp f 2 ((volume : Measure ℝ).restrict (Ioi T)) ↔ _
  rw [memLp_two_iff_integrable_sq_norm hf.aestronglyMeasurable]
  have hnorm (z : ℝ) : ‖f z‖ ^ 2 = Real.exp (2 * (q.re - δ) * z) := by
    simp only [f, Complex.norm_exp, Complex.mul_re, Complex.sub_re, Complex.ofReal_re,
      Complex.ofReal_im, mul_zero, sub_zero, pow_two, ← Real.exp_add]
    congr 1
    ring
  simp only [hnorm]
  change IntegrableOn (fun z : ℝ => Real.exp (2 * (q.re - δ) * z)) (Ioi T) ↔ _
  have hchange (z : ℝ) :
      Real.exp z • Real.exp z ^ (2 * (q.re - δ) - 1) =
        Real.exp (2 * (q.re - δ) * z) := by
    rw [smul_eq_mul, Real.rpow_def_of_pos (Real.exp_pos z), Real.log_exp, ← Real.exp_add]
    congr 1
    ring
  calc
    _ ↔ IntegrableOn (fun r : ℝ => r ^ (2 * (q.re - δ) - 1)) (Ioi (Real.exp T)) := by
      simpa only [hchange] using
        integrableOn_comp_exp_Ioi (fun r : ℝ => r ^ (2 * (q.re - δ) - 1)) T
    _ ↔ q.re < δ := by
      rw [integrableOn_Ioi_rpow_iff (Real.exp_pos T)]
      constructor <;> intro h <;> linarith

end SmoothPoincare.MasterTwo
