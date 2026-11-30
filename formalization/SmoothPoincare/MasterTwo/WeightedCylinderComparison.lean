import SmoothPoincare.MasterTwo.WeightedGaugeCoefficients
import SmoothPoincare.MasterTwo.WeightedFlatSymbol
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-! # The logarithmic cylindrical frame and the weighted first jet
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Angular coordinates here use the unit sphere inside the original Cartesian
model. The formula acts only on tangent directions for any angular extension. -/
noncomputable section
open Filter Set MeasureTheory
open scoped Topology ContDiff

namespace SmoothPoincare.MasterTwo

/-- The sphere is embedded in the second factor. The free choice of radial origin
in the logarithm translates only the first coordinate. -/
def endCylinderChart (R : ℝ) (x : PoleModel) : ℝ × PoleModel :=
  (Real.log ‖x‖ - Real.log R, ‖x‖⁻¹ • x)

/-- Logarithmic radial velocity and actual tangent velocity of the unit direction. -/
def endCylinderDirection (θ v : PoleModel) : ℝ × PoleModel :=
  (inner ℝ θ v, v - inner ℝ θ v • θ)

theorem endCylinderDirection_tangent {θ : PoleModel} (hθ : ‖θ‖ = 1) (v : PoleModel) :
    inner ℝ θ (endCylinderDirection θ v).2 = 0 ∧
    (endCylinderDirection θ v).1 ^ 2 + ‖(endCylinderDirection θ v).2‖ ^ 2 = ‖v‖ ^ 2 := by
  simp only [endCylinderDirection, inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq, hθ]
  refine ⟨by ring, ?_⟩
  rw [norm_sub_sq_real, real_inner_smul_right, real_inner_comm v θ, norm_smul, Real.norm_eq_abs, hθ]
  rw [mul_one, sq_abs]
  ring

private theorem hasFDerivAt_poleNorm {x : PoleModel} (hx : x ≠ 0) :
    HasFDerivAt (fun y : PoleModel => ‖y‖) (‖x‖⁻¹ • innerSL ℝ x) x := by
  have h := (hasStrictFDerivAt_norm_sq x).hasFDerivAt.sqrt (pow_ne_zero 2 (norm_ne_zero_iff.mpr hx))
  convert h using 1
  · funext y; simp [Real.sqrt_sq (norm_nonneg y)]
  · ext v
    simp only [smul_apply, smul_eq_mul, Real.sqrt_sq (norm_nonneg x)]
    field_simp; ring

/-- Multiplying the Cartesian derivative by r exactly compensates for the
coordinate change in all four directions. -/
theorem endCylinderChart_scaledDerivative (R : ℝ) (x v : PoleModel) (hx : x ≠ 0) :
    fderiv ℝ (endCylinderChart R) x (‖x‖ • v) =
      endCylinderDirection (‖x‖⁻¹ • x) v := by
  let r := ‖x‖
  have hr : r ≠ 0 := norm_ne_zero_iff.mpr hx
  have hn := hasFDerivAt_poleNorm hx
  have hz := (hn.log hr).sub_const (Real.log R)
  have hθ := ((hasDerivAt_inv hr).comp_hasFDerivAt x hn).smul (hasFDerivAt_id x)
  have h := (hz.prodMk hθ).fderiv
  rw [show fderiv ℝ (endCylinderChart R) x = _ from h]
  ext1
  · change r⁻¹ * (r⁻¹ * inner ℝ x (r • v)) = inner ℝ (r⁻¹ • x) v
    rw [real_inner_smul_left, real_inner_smul_right]; field_simp
  · change r⁻¹ • (r • v) + (_ * (r⁻¹ * inner ℝ x (r • v))) • x =
      v - (inner ℝ (r⁻¹ • x) v) • (r⁻¹ • x)
    rw [real_inner_smul_left, real_inner_smul_right, smul_smul, inv_mul_cancel₀ hr, one_smul, smul_smul,
      sub_eq_add_neg, ← neg_smul]
    congr 2
    dsimp only [r]
    field_simp [norm_ne_zero_iff.mpr hx]

/-- The frozen operator in the product chart has coefficients depending only on θ.
Any differentiable ambient extension of the angular field gives the same pullback. -/
theorem flatWeightedD0_in_cylinder (R : ℝ) (a : ℝ × PoleModel → (Fin 4 → ℝ))
    (x : PoleModel) (hx : x ≠ 0) (ha : DifferentiableAt ℝ a (endCylinderChart R x)) :
    ‖x‖ • flatWeightedD0 (a ∘ endCylinderChart R) x =
      ∑ j : Fin 4, (flatWeightedSymbol (Pi.single j 1)).mulVec
        (fderiv ℝ a (endCylinderChart R x) (endCylinderDirection (endCylinderChart R x).2
          (EuclideanSpace.single j 1))) := by
  have hn := (hasFDerivAt_poleNorm hx).differentiableAt
  have hχ : DifferentiableAt ℝ (endCylinderChart R) x :=
    ((hn.log (norm_ne_zero_iff.mpr hx)).sub_const _).prodMk
      ((hn.inv (norm_ne_zero_iff.mpr hx)).smul differentiableAt_id)
  rw [flatWeightedD0, Finset.smul_sum, fderiv_comp x ha hχ]
  apply Finset.sum_congr rfl
  intro j _
  rw [← Matrix.mulVec_smul, ← map_smul]
  exact congrArg _ (congrArg (fderiv ℝ a (endCylinderChart R x))
    (endCylinderChart_scaledDerivative R x (EuclideanSpace.single j 1) hx))

/-- The factor r⁻⁴ against four-dimensional polar measure r³dr is precisely dz.
The identity and the integrability equivalence hold on each radial tail. -/
theorem cylinderRadialIntegral (f : ℝ → ℝ) {R : ℝ} (hR : 0 < R) :
    (∫ r in Set.Ioi R, r⁻¹ * f (Real.log r)) = ∫ z in Set.Ioi (Real.log R), f z := by
  exact integral_comp_log_Ioi f hR

theorem cylinderRadialIntegrable (f : ℝ → ℝ) {R : ℝ} (hR : 0 < R) :
    IntegrableOn (fun r => r⁻¹ * f (Real.log r)) (Set.Ioi R) ↔
      IntegrableOn f (Set.Ioi (Real.log R)) := integrableOn_comp_log_Ioi f hR

/-- The density comparison multiplies both value and derivative energies. A bounded
connection correction in the scaled first derivative yields two-sided first-order
estimates, uniformly in δ since the same weight multiplies both slots. -/
theorem cylinderJetEnergy_bounds {V : Type*} [NormedAddCommGroup V]
    {u b c : V} {a ρ L m M : ℝ} (hm : 0 ≤ m)
    (hρ : m ≤ ρ) (hM : ρ ≤ M) (hc : ‖c‖ ≤ L * a) (hb : b = u + c) :
    ρ * (a ^ 2 + ‖b‖ ^ 2) ≤ M * (2 + 2 * L ^ 2) * (a ^ 2 + ‖u‖ ^ 2) ∧
    m * (a ^ 2 + ‖u‖ ^ 2) ≤ (2 + 2 * L ^ 2) * (ρ * (a ^ 2 + ‖b‖ ^ 2)) := by
  have aux {v w : V} (hw : ‖v‖ ≤ ‖w‖ + L*a) :
      a^2 + ‖v‖^2 ≤ (2 + 2*L^2) * (a^2 + ‖w‖^2) := by
    have hs := pow_le_pow_left₀ (norm_nonneg v) hw 2
    nlinarith [sq_nonneg (‖w‖ - L*a), sq_nonneg a, sq_nonneg (L*‖w‖), sq_nonneg ‖w‖]
  have hf := aux ((hb ▸ norm_add_le u c).trans (add_le_add_right hc _))
  have hr := aux ((show ‖u‖ ≤ ‖b‖ + ‖c‖ by simpa [hb] using norm_sub_le (u+c) c).trans
    (add_le_add_right hc _))
  constructor
  · calc
      _ ≤ M * (a^2 + ‖b‖^2) := mul_le_mul_of_nonneg_right hM (by positivity)
      _ ≤ _ := by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hf (hm.trans (hρ.trans hM))
  · calc
      _ ≤ ρ * (a^2 + ‖u‖^2) := mul_le_mul_of_nonneg_right hρ (by positivity)
      _ ≤ ρ * ((2+2*L^2) * (a^2 + ‖b‖^2)) := mul_le_mul_of_nonneg_left hr (hm.trans hρ)
      _ = _ := by ring

end SmoothPoincare.MasterTwo
