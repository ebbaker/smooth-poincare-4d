import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-! # Radial mass of the regularized four-row kernel
Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Bounded E check, configured gpt-6.2-sol/ultra. Input 726be8d and the working
frozen-cylinder kernel. The integral is the real radial integral after scaling. -/

noncomputable section

open Filter MeasureTheory Set
open scoped Topology

namespace SmoothPoincare.MasterTwo

private theorem frozenRadialPrimitive_hasDerivAt (x : ℝ) (hx : 0 ≤ x) :
    HasDerivAt (fun y : ℝ => (1 - (1 + y)⁻¹)^2) (2 * (x / (1 + x)^3)) x := by
  have hne : 1 + x ≠ 0 := by positivity
  have hsum : HasDerivAt (fun y : ℝ => 1 + y) 1 x := (hasDerivAt_id x).const_add 1
  have h := ((hasDerivAt_const x (1 : ℝ)).sub (hsum.inv hne)).pow 2
  convert h using 1
  simp only [Pi.sub_apply, Pi.inv_apply, show (2 : ℕ) - 1 = 1 by decide, pow_one, Nat.cast_ofNat]
  field_simp
  ring

private theorem frozenRadialPrimitive_tendsto :
    Tendsto (fun y : ℝ => (1 - (1 + y)⁻¹)^2) atTop (𝓝 1) := by
  have htop : Tendsto (fun y : ℝ => 1 + y) atTop atTop :=
    tendsto_atTop_add_const_left _ 1 tendsto_id
  have hzero : Tendsto (fun y : ℝ => (1 + y)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp htop
  simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub hzero |>.pow 2

/-- Integrability of the normalized radial density beyond each nonnegative radius. -/
theorem integrableOn_frozenKernel_radialDensity (R : ℝ) (hR : 0 ≤ R) :
    IntegrableOn (fun v : ℝ => 2 * (v / (1 + v)^3)) (Ioi R) :=
  integrableOn_Ioi_deriv_of_nonneg'
    (fun x hx => frozenRadialPrimitive_hasDerivAt x (hR.trans hx))
    (fun x hx => by have h := hR.trans hx.le; positivity)
    frozenRadialPrimitive_tendsto

/-- The radial density has an exact tail mass, using the derivative of
the square of the normalized radial variable. -/
theorem frozenKernel_radialTailMass (R : ℝ) (hR : 0 ≤ R) :
    2 * (∫ v in Ioi R, v / (1 + v)^3) = 1 - (1 - (1 + R)⁻¹)^2 := by
  rw [← integral_const_mul]
  exact integral_Ioi_of_hasDerivAt_of_nonneg'
    (fun x hx => frozenRadialPrimitive_hasDerivAt x (hR.trans hx))
    (fun x hx => by have h := hR.trans hx.le; positivity)
    frozenRadialPrimitive_tendsto

/-- The normalized scalar radial density has mass one. -/
theorem frozenKernel_radialMass :
    2 * (∫ v : ℝ in Ioi 0, v / (1 + v)^3) = 1 := by
  simpa using frozenKernel_radialTailMass 0 le_rfl

end SmoothPoincare.MasterTwo
