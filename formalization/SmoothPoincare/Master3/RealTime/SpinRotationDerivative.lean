import SmoothPoincare.Master3.RealTime.MetricSpinAtlas

/-! # Derivative of the marked quaternion rotation

For Edward B. Baker III with OpenAI Codex, 4 December 2026 (America/New_York).
F3-RTS-E-DIFF rev. 1 at `efd244b627af`, using Lean `v4.35.0-rc3`, Mathlib
`c55e6e786f49`, and DifferentialGeometry `788efe978944`. The issue specifies
gpt-6.2-sol / ultra. The ambient derivatives are taken on the open overlap
in the actual carrier of the M2 marked metric spin atlas.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Manifold TopologicalSpace
open scoped ContDiff Manifold Quaternion RightActions

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "Iℍ" => 𝓘(ℝ, ℍ)

private def quatConj : ℍ →L[ℝ] ℍ :=
  (show ℍ →ₗ[ℝ] ℍ from ⟨⟨star, star_add⟩, Quaternion.star_smul⟩).toContinuousLinearMap

section Manifold

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} {x : M}

private def quatDerivative (I : ModelWithCorners ℝ E H) (f : M → ℍ) (x : M)
    (X : TangentSpace I x) : ℍ :=
  mfderiv I Iℍ f x X

private theorem mfderiv_quat_mul_apply {f g : M → ℍ} (X : TangentSpace I x)
    (hf : MDifferentiableAt I Iℍ f x) (hg : MDifferentiableAt I Iℍ g x) :
    quatDerivative I (fun y => f y * g y) x X =
      f x * quatDerivative I g x X + quatDerivative I f x X * g x := by
  change quatDerivative I (f * g) x X = _
  unfold quatDerivative
  rw [(hf.hasMFDerivAt.mul' hg.hasMFDerivAt).mfderiv]
  rfl

private theorem mfderiv_quat_star_apply {f : M → ℍ} (X : TangentSpace I x)
    (hf : MDifferentiableAt I Iℍ f x) :
    quatDerivative I (fun y => star (f y)) x X = star (quatDerivative I f x X) := by
  change quatDerivative I (quatConj ∘ f) x X = _
  unfold quatDerivative
  rw [(quatConj.hasMFDerivAt.comp x hf.hasMFDerivAt).mfderiv]
  rfl

private theorem unitQuaternion_coe_ne_zero (q : UnitQuaternion) : (q : ℍ) ≠ 0 := by
  intro h
  simpa [h] using mem_sphere_zero_iff_norm.mp q.property

private theorem unitQuaternion_derivative {f : M → UnitQuaternion} (X : TangentSpace I x)
    (hf : MDifferentiableAt I Iℍ (fun y => (f y : ℍ)) x) :
    let q := (f x : ℍ)
    let d := quatDerivative I (fun y => (f y : ℍ)) x X
    star d = -(q⁻¹ * d * q⁻¹) ∧ (q⁻¹ * d).re = 0 := by
  intro q d
  have hq : q ≠ 0 := unitQuaternion_coe_ne_zero (f x)
  have hstar (y : M) : star (f y : ℍ) = (f y : ℍ)⁻¹ := (inv_coe_eq_star (f y)).symm
  have hconst : (fun y => (f y : ℍ) * star (f y : ℍ)) = fun _ => (1 : ℍ) := by
    funext y
    rw [hstar, mul_inv_cancel₀ (unitQuaternion_coe_ne_zero (f y))]
  have hdiff : MDifferentiableAt I Iℍ (fun y => star (f y : ℍ)) x :=
    quatConj.hasMFDerivAt.mdifferentiableAt.comp x hf
  have hzero : q * star d + d * q⁻¹ = 0 := by
    change q * star (quatDerivative I (fun y => (f y : ℍ)) x X) + d * q⁻¹ = 0
    rw [← mfderiv_quat_star_apply X hf, show q⁻¹ = star q from inv_coe_eq_star (f x)]
    change (f x : ℍ) * _ + quatDerivative I (fun y => (f y : ℍ)) x X * star (f x : ℍ) = 0
    rw [← mfderiv_quat_mul_apply X hf hdiff, hconst]
    unfold quatDerivative
    simp only [mfderiv_const, zero_apply]
    rfl
  have hleft : star d + q⁻¹ * d * q⁻¹ = 0 := by
    have h := congrArg (fun z => q⁻¹ * z) hzero
    simpa only [mul_add, ← mul_assoc, inv_mul_cancel₀ hq, one_mul, mul_zero] using h
  refine ⟨eq_neg_of_add_eq_zero_left hleft, Quaternion.star_eq_neg.mp ?_⟩
  have hright : star d * q + q⁻¹ * d = 0 := by
    have h := congrArg (fun z => z * q) hleft
    simpa only [add_mul, mul_assoc, inv_mul_cancel₀ hq, mul_one, zero_mul] using h
  rw [star_mul, inv_coe_eq_star (f x), star_star]
  simpa only [← inv_coe_eq_star (f x)] using (eq_neg_of_add_eq_zero_left hright)

/-- The left factor of the left logarithmic derivative, computed in ambient quaternions. -/
def spinLeftLogDerivative (I : ModelWithCorners ℝ E H) (p : M → SpinPair) (x : M)
    (X : TangentSpace I x) : ℍ :=
  ((p x).1 : ℍ)⁻¹ * quatDerivative I (fun y => ((p y).1 : ℍ)) x X

/-- The right factor of the left logarithmic derivative, computed in ambient quaternions. -/
def spinRightLogDerivative (I : ModelWithCorners ℝ E H) (p : M → SpinPair) (x : M)
    (X : TangentSpace I x) : ℍ :=
  ((p x).2 : ℍ)⁻¹ * quatDerivative I (fun y => ((p y).2 : ℍ)) x X

private theorem spinComponent_differentiable {p : M → SpinPair}
    (hp : MDifferentiableAt I spinPairModel p x) :
    MDifferentiableAt I Iℍ (fun y => ((p y).1 : ℍ)) x ∧
      MDifferentiableAt I Iℍ (fun y => ((p y).2 : ℍ)) x := by
  have hcoe : ContMDiff (𝓡 3) Iℍ 1 (fun q : UnitQuaternion => (q : ℍ)) :=
    contMDiff_coe_sphere
  exact ⟨((hcoe.comp contMDiff_fst).contMDiffAt.mdifferentiableAt one_ne_zero).comp x hp,
    ((hcoe.comp contMDiff_snd).contMDiffAt.mdifferentiableAt one_ne_zero).comp x hp⟩

/-- Both components of the left logarithmic derivative are imaginary. -/
theorem spinLogDerivatives_imaginary {p : M → SpinPair}
    (hp : MDifferentiableAt I spinPairModel p x) (X : TangentSpace I x) :
    (spinLeftLogDerivative I p x X).re = 0 ∧ (spinRightLogDerivative I p x X).re = 0 := by
  obtain ⟨hl, hr⟩ := spinComponent_differentiable hp
  exact ⟨(unitQuaternion_derivative X hl).2, (unitQuaternion_derivative X hr).2⟩

/-- Differentiate the rotation of a fixed ambient quaternion in the direction `X`. -/
theorem mfderiv_spinAction {p : M → SpinPair}
    (hp : MDifferentiableAt I spinPairModel p x) (X : TangentSpace I x) (v : ℍ) :
    mfderiv I Iℍ (fun y => spinAction (p y) v) x X =
      spinAction (p x) (spinLeftLogDerivative I p x X * v - v * spinRightLogDerivative I p x X) := by
  obtain ⟨hl, hr⟩ := spinComponent_differentiable hp
  have hv : MDifferentiableAt I Iℍ (fun _ : M => v) x := mdifferentiableAt_const
  have hLeftMul : MDifferentiableAt I Iℍ (fun y => ((p y).1 : ℍ) * v) x := hl.mul hv
  have hStar : MDifferentiableAt I Iℍ (fun y => star ((p y).2 : ℍ)) x :=
    quatConj.hasMFDerivAt.mdifferentiableAt.comp x hr
  have hAction : (fun y => spinAction (p y) v) =
      (fun y => ((p y).1 : ℍ) * v * star ((p y).2 : ℍ)) := by
    funext y
    simp only [spinAction, inv_coe_eq_star]
  change quatDerivative I (fun y => spinAction (p y) v) x X = _
  rw [hAction, mfderiv_quat_mul_apply X hLeftMul hStar, mfderiv_quat_mul_apply X hl hv,
    mfderiv_quat_star_apply X hr, (unitQuaternion_derivative X hr).1]
  have hConst : quatDerivative I (fun _ : M => v) x X = 0 := by
    unfold quatDerivative
    simp only [mfderiv_const, zero_apply]
    rfl
  rw [hConst, mul_zero, zero_add, ← inv_coe_eq_star (p x).2]
  simp only [spinAction, spinLeftLogDerivative, spinRightLogDerivative,
    mul_neg, mul_sub, sub_mul, ← mul_assoc, mul_inv_cancel₀ (unitQuaternion_coe_ne_zero (p x).1),
    one_mul]
  abel

end Manifold

namespace MarkedMetricSection

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
  {g : SmoothRiemannianMetric (𝓡 4) V.Carrier} {U W : Opens V.Carrier}

/-- The logarithmic derivative of the actual M2 transition on the open overlap. -/
theorem transition_logDerivatives_imaginary (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace (𝓡 4) x) :
    (spinLeftLogDerivative (𝓡 4) (a.transition b) x X).re = 0 ∧
      (spinRightLogDerivative (𝓡 4) (a.transition b) x X).re = 0 :=
  spinLogDerivatives_imaginary ((a.contMDiff_transition b).contMDiffAt.mdifferentiableAt (by simp)) X

/-- Differentiate the actual M2 overlap rotation, using the overlap tangent space. -/
theorem mfderiv_transition_spinAction (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace (𝓡 4) x) (v : ℍ) :
    mfderiv (𝓡 4) Iℍ (fun y => spinAction (a.transition b y) v) x X =
      spinAction (a.transition b x)
        (spinLeftLogDerivative (𝓡 4) (a.transition b) x X * v -
          v * spinRightLogDerivative (𝓡 4) (a.transition b) x X) :=
  mfderiv_spinAction ((a.contMDiff_transition b).contMDiffAt.mdifferentiableAt (by simp)) X v

end MarkedMetricSection

end SmoothPoincare.Master3.RealTime
