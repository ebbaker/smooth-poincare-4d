import SmoothPoincare.Master3.RealTime.MarkedSpinConnection
import SmoothPoincare.Master3.RealTime.MetricSpinAssociated

/-! # The native left spin-connection law on marked overlaps

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-RTS-E-NATIVE revision 1 at `efd244b627af`. The issue specifies gpt-6.2-sol /
ultra. All derivatives are taken on the actual open overlap of the M2 atlas.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped ContDiff Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "Iℍ" => 𝓘(ℝ, ℍ)

private def quaternionDerivative {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    (I : ModelWithCorners ℝ E H) (f : M → ℍ) (x : M) (X : TangentSpace I x) : ℍ :=
  mfderiv I Iℍ f x X

private theorem inverse_rightLogDerivative
    {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    {I : ModelWithCorners ℝ E H} {x : M} {f h : M → UnitQuaternion}
    (hinv : ∀ y, h y = (f y)⁻¹)
    (hf : MDifferentiableAt I Iℍ (fun y => (f y : ℍ)) x)
    (hh : MDifferentiableAt I Iℍ (fun y => (h y : ℍ)) x) (X : TangentSpace I x) :
    quaternionDerivative I (fun y => (h y : ℍ)) x X * (h x : ℍ)⁻¹ =
      -((f x : ℍ)⁻¹ * quaternionDerivative I (fun y => (f y : ℍ)) x X) := by
  have hi (y : M) : (h y : ℍ) = (f y : ℍ)⁻¹ := by
    rw [hinv y, Metric.unitSphere.coe_inv]
  have hp : (fun y => (h y : ℍ) * (f y : ℍ)) = fun _ => (1 : ℍ) := by
    funext y
    rw [hi, inv_mul_cancel₀]
    intro hzero
    simpa [hzero] using mem_sphere_zero_iff_norm.mp (f y).property
  have hz : (h x : ℍ) * quaternionDerivative I (fun y => (f y : ℍ)) x X +
      quaternionDerivative I (fun y => (h y : ℍ)) x X * (f x : ℍ) = 0 := by
    calc
      _ = mfderiv I Iℍ (fun y => (h y : ℍ) * (f y : ℍ)) x X := by
        change _ = mfderiv I Iℍ ((fun y => (h y : ℍ)) * (fun y => (f y : ℍ))) x X
        rw [(hh.hasMFDerivAt.mul' hf.hasMFDerivAt).mfderiv]
        rfl
      _ = 0 := by rw [hp, mfderiv_const]; rfl
  rw [hi, inv_inv]
  rw [hi] at hz
  exact eq_neg_of_add_eq_zero_right hz

namespace MarkedMetricSection

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric (𝓡 4) V.Carrier} {U W : Opens V.Carrier}

/-- Section division for the pinned left torsor, on the actual marked overlap. -/
def nativeSectionDivision (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) : SpinPair :=
  b.trivialization.principalSection x.val /ₛ a.trivialization.principalSection x.val

theorem nativeSectionDivision_eq_inv (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) :
    a.nativeSectionDivision b x = (a.transition b x)⁻¹ :=
  a.principalSection_sdiv b x

theorem contMDiff_nativeSectionDivision (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) :
    ContMDiff (𝓡 4) spinPairModel ∞ (a.nativeSectionDivision b) :=
  (a.contMDiff_transition b).inv.congr (a.nativeSectionDivision_eq_inv b)

/-- Evaluate the right logarithmic derivative `dh(X) h⁻¹` in both ambient
quaternion factors of the actual native section division. -/
def nativeDivisionLogDerivatives (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) (X : TangentSpace (𝓡 4) x) : ℍ × ℍ :=
  (quaternionDerivative (𝓡 4) (fun y => ((a.nativeSectionDivision b y).1 : ℍ)) x X *
      ((a.nativeSectionDivision b x).1 : ℍ)⁻¹,
    quaternionDerivative (𝓡 4) (fun y => ((a.nativeSectionDivision b y).2 : ℍ)) x X *
      ((a.nativeSectionDivision b x).2 : ℍ)⁻¹)

/-- Inversion changes the right logarithmic derivative of native section
division to the negative left logarithmic derivative of the right transition. -/
theorem nativeDivisionLogDerivatives_eq_neg (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace (𝓡 4) x) :
    a.nativeDivisionLogDerivatives b x X =
      (-spinLeftLogDerivative (𝓡 4) (a.transition b) x X,
       -spinRightLogDerivative (𝓡 4) (a.transition b) x X) := by
  have hcoe : ContMDiff (𝓡 3) Iℍ ∞ (fun y : UnitQuaternion => (y : ℍ)) :=
    contMDiff_coe_sphere
  have hf := a.contMDiff_transition b
  have hh := a.contMDiff_nativeSectionDivision b
  apply Prod.ext
  · exact inverse_rightLogDerivative
      (fun y => congrArg Prod.fst (a.nativeSectionDivision_eq_inv b y))
      ((hcoe.comp hf.fst).contMDiffAt.mdifferentiableAt (by simp))
      ((hcoe.comp hh.fst).contMDiffAt.mdifferentiableAt (by simp)) X
  · exact inverse_rightLogDerivative
      (fun y => congrArg Prod.snd (a.nativeSectionDivision_eq_inv b y))
      ((hcoe.comp hf.snd).contMDiffAt.mdifferentiableAt (by simp))
      ((hcoe.comp hh.snd).contMDiffAt.mdifferentiableAt (by simp)) X

/-- Native left potentials have the opposite sign from the lifted right-frame
coefficients. The associated derivative subtracts this native potential. -/
def nativeLeviCivitaPotential (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace (𝓡 4) x.val) : ℍ × ℍ :=
  (-(a.leviCivitaLift x X).1, -(a.leviCivitaLift x X).2)

/-- In native left coordinates the local potential changes by
`Ad(h)` and the right logarithmic derivative `dh(X) h⁻¹` in both factors. -/
theorem nativeLeviCivitaPotential_transition (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace (𝓡 4) x) :
    let h := a.nativeSectionDivision b x
    let A := a.nativeLeviCivitaPotential (Set.inclusion inf_le_left x) X
    let D := a.nativeDivisionLogDerivatives b x X
    b.nativeLeviCivitaPotential (Set.inclusion inf_le_right x) X =
      ((h.1 : ℍ) * A.1 * (h.1 : ℍ)⁻¹ + D.1,
       (h.2 : ℍ) * A.2 * (h.2 : ℍ)⁻¹ + D.2) := by
  dsimp only
  rw [a.nativeSectionDivision_eq_inv b x, a.nativeDivisionLogDerivatives_eq_neg b x X]
  unfold nativeLeviCivitaPotential
  rw [a.leviCivitaLift_transition b x X]
  simp only [neg_add, mul_neg, neg_mul, Prod.fst_inv, Prod.snd_inv, Metric.unitSphere.coe_inv,
    inv_inv]

end MarkedMetricSection

end SmoothPoincare.Master3.RealTime
