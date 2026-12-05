import SmoothPoincare.Master3.RealTime.MarkedHalfSpinCoordinates
import SmoothPoincare.Master3.RealTime.SpinRotationDerivative
import DifferentialGeometry.Topology.Manifold.OpenSubtype

/-! # The overlap derivative of marked half-spinor coordinates

For Edward B. Baker III with OpenAI Codex, 4 December 2026 (America/New_York).
F3-RTS-E-GLUE rev. 1 at `efd244b627af`, using Lean `v4.35.0-rc3`, Mathlib
`c55e6e786f49`, and DifferentialGeometry `788efe978944`. The issue specifies
gpt-6.2-sol / ultra. The product rule uses both actual associated half-spin
coordinate transitions and the derivatives of the actual M2 signed factors.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Manifold TopologicalSpace
open scoped ContDiff Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "I₄" => 𝓡 4
local notation "Iℍ" => 𝓘(ℝ, ℍ)
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
  {g : SmoothRiemannianMetric I₄ V.Carrier} {U W : Opens V.Carrier}

private def quatDerivative {M : Type*} [TopologicalSpace M] [ChartedSpace E₄ M]
    (f : M → ℍ) (x : M) (X : TangentSpace I₄ x) : ℍ :=
  mfderiv I₄ Iℍ f x X

private theorem spinorDifferential_transition {D : Opens V.Carrier} (x : D)
    (X : TangentSpace I₄ x) {a b : V.Carrier → ℍ} {t : D → UnitQuaternion}
    (hb : MDifferentiableAt I₄ Iℍ b x.val)
    (ht : MDifferentiableAt I₄ Iℍ (fun y => (t y : ℍ)) x)
    (hab : ∀ y : D, a y.val = (t y : ℍ) * b y.val) (A B : ℍ)
    (hAB : B = (t x : ℍ)⁻¹ * A * (t x : ℍ) +
      (t x : ℍ)⁻¹ * quatDerivative (fun y => (t y : ℍ)) x X) :
    let Y := mfderiv I₄ I₄ (Subtype.val : D → V.Carrier) x X
    quatDerivative a x.val Y + A * a x.val =
      (t x : ℍ) * (quatDerivative b x.val Y + B * b x.val) := by
  intro Y
  have hb' : MDifferentiableAt I₄ Iℍ (fun y : D => b y.val) x :=
    mdifferentiableAt_subtype_iff.mpr hb
  have hchange : (fun y : D => a y.val) = (fun y => (t y : ℍ)) * (fun y : D => b y.val) :=
    funext hab
  have hprod : quatDerivative (fun y : D => a y.val) x X =
      (t x : ℍ) * quatDerivative (fun y : D => b y.val) x X +
        quatDerivative (fun y => (t y : ℍ)) x X * b x.val := by
    rw [hchange]
    unfold quatDerivative
    rw [(ht.hasMFDerivAt.mul' hb'.hasMFDerivAt).mfderiv]
    rfl
  have hrestrict (f : V.Carrier → ℍ) :
      quatDerivative (fun y : D => f y.val) x X = quatDerivative f x.val Y := by
    change quatDerivative (fun y : D => f y.val) x X =
      quatDerivative f x.val (mfderiv I₄ I₄ (Subtype.val : D → V.Carrier) x X)
    rw [mfderiv_subtype_val_apply]
    exact congrArg (fun L : TangentSpace I₄ x.val →L[ℝ] ℍ => L X)
      (mfderiv_restrict_open f D x)
  have hne : (t x : ℍ) ≠ 0 := by
    intro h
    simpa [h] using mem_sphere_zero_iff_norm.mp (t x).property
  rw [hrestrict a, hrestrict b] at hprod
  rw [hprod, hab x, hAB]
  simp only [mul_add, add_mul, ← mul_assoc, mul_inv_cancel₀ hne, one_mul]
  abel

namespace MarkedMetricSection

/-- The differentiated coordinate transition for the associated positive half. -/
theorem spinorDifferential_positive_transition (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W)
    (σ : ∀ x, metricSpinAssociatedFiber s g positiveComplexHalfSpinRepresentation x)
    (x : ↥(U ⊓ W)) (X : TangentSpace I₄ x) (A B : ℍ)
    (hσ : MDifferentiableAt I₄ Iℍ (b.spinorValue σ) x.val)
    (hAB : B = ((a.transition b x).1 : ℍ)⁻¹ * A * ((a.transition b x).1 : ℍ) +
      spinLeftLogDerivative I₄ (a.transition b) x X) :
    let Y := mfderiv I₄ I₄ (Subtype.val : ↥(U ⊓ W) → V.Carrier) x X
    let da : ℍ := mfderiv I₄ Iℍ (a.spinorValue σ) x.val Y
    let db : ℍ := mfderiv I₄ Iℍ (b.spinorValue σ) x.val Y
    da + A * a.spinorValue σ x.val = ((a.transition b x).1 : ℍ) * (db + B * b.spinorValue σ x.val) := by
  have hcoe : ContMDiff (𝓡 3) Iℍ ∞ (fun t : UnitQuaternion => (t : ℍ)) :=
    contMDiff_coe_sphere
  have ht := ((hcoe.comp contMDiff_fst).comp (a.contMDiff_transition b)).contMDiffAt
    (x := x) |>.mdifferentiableAt (by simp)
  exact spinorDifferential_transition x X hσ ht (a.spinorValue_positive_transition b σ) A B hAB

/-- The differentiated coordinate transition for the associated negative half. -/
theorem spinorDifferential_negative_transition (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W)
    (σ : ∀ x, metricSpinAssociatedFiber s g negativeComplexHalfSpinRepresentation x)
    (x : ↥(U ⊓ W)) (X : TangentSpace I₄ x) (A B : ℍ)
    (hσ : MDifferentiableAt I₄ Iℍ (b.spinorValue σ) x.val)
    (hAB : B = ((a.transition b x).2 : ℍ)⁻¹ * A * ((a.transition b x).2 : ℍ) +
      spinRightLogDerivative I₄ (a.transition b) x X) :
    let Y := mfderiv I₄ I₄ (Subtype.val : ↥(U ⊓ W) → V.Carrier) x X
    let da : ℍ := mfderiv I₄ Iℍ (a.spinorValue σ) x.val Y
    let db : ℍ := mfderiv I₄ Iℍ (b.spinorValue σ) x.val Y
    da + A * a.spinorValue σ x.val = ((a.transition b x).2 : ℍ) * (db + B * b.spinorValue σ x.val) := by
  have hcoe : ContMDiff (𝓡 3) Iℍ ∞ (fun t : UnitQuaternion => (t : ℍ)) :=
    contMDiff_coe_sphere
  have ht := ((hcoe.comp contMDiff_snd).comp (a.contMDiff_transition b)).contMDiffAt
    (x := x) |>.mdifferentiableAt (by simp)
  exact spinorDifferential_transition x X hσ ht (a.spinorValue_negative_transition b σ) A B hAB

end MarkedMetricSection

end SmoothPoincare.Master3.RealTime
