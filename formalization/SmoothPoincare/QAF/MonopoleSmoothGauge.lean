import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Geometry.Manifold.Instances.Sphere
import SmoothPoincare.QAF.HopfFrame
import SmoothPoincare.QAF.MonopoleNegativeRimMarking
import DifferentialGeometry.Topology.Sphere.SphereSimplyConnected

/-! # The logarithmic derivative of circle-valued gauges

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
E13-RK, checkout `d0e3292c`, with Mathlib `c55e6e78`. Actual serving model and
effort unavailable. The connection convention is Kronheimer–Mrowka,
*Monopoles and Three-Manifolds* (2007), (4.5): the spin connection changes by
`−u⁻¹du`. The real coefficient is the imaginary part of `u⁻¹du`.
-/

noncomputable section

open Filter Manifold Metric Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ E H)

/-- A differentiable function with zero differential is locally constant on a
boundaryless real manifold. Use the mean-value theorem on a ball in each chart. -/
theorem isLocallyConstant_of_mfderiv_eq_zero [IsManifold I 1 M] [I.Boundaryless]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : M → F}
    (hf : MDifferentiable I 𝓘(ℝ, F) f) (hzero : ∀ x, mfderiv I 𝓘(ℝ, F) f x = 0) :
    IsLocallyConstant f := by
  apply (IsLocallyConstant.iff_eventually_eq f).2
  intro x
  let e := extChartAt I x
  let g := f ∘ e.symm
  have hopen : IsOpen e.target := isOpen_extChartAt_target x
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hopen (e x) (mem_extChartAt_target x)
  have hg (z : E) (hz : z ∈ ball (e x) r) : HasFDerivAt g (0 : E →L[ℝ] F) z := by
    have hchart := (mdifferentiableOn_extChartAt_symm (I := I) (x := x) z (hball hz))
      |>.mdifferentiableAt (hopen.mem_nhds (hball hz))
    have ho : HasMFDerivAt I 𝓘(ℝ, F) f (e.symm z) 0 := by
      simpa only [hzero] using (hf (e.symm z)).hasMFDerivAt
    have hcomp : HasMFDerivAt 𝓘(ℝ, E) 𝓘(ℝ, F) g z 0 := by
      simpa only [ContinuousLinearMap.zero_comp] using ho.comp z hchart.hasMFDerivAt
    exact hcomp.hasFDerivAt
  have hconst (z : E) (hz : z ∈ ball (e x) r) : g z = g (e x) :=
    isOpen_ball.is_const_of_fderiv_eq_zero (convex_ball (e x) r).isPreconnected
      (fun w hw => (hg w hw).differentiableAt.differentiableWithinAt)
      (fun w hw => (hg w hw).fderiv) hz (mem_ball_self hr)
  filter_upwards [(continuousAt_extChartAt (I := I) x).preimage_mem_nhds (ball_mem_nhds _ hr),
    extChartAt_source_mem_nhds (I := I) x] with y hy hys
  simpa only [g, Function.comp_apply, e.left_inv hys, e.left_inv (mem_extChartAt_source x)]
    using hconst (e y) hy

/-- The complex logarithmic derivative `u⁻¹du` of a circle-valued map. -/
def complexGaugeLogDeriv (u : M → Circle) (x : M) : TangentSpace I x →L[ℝ] ℂ :=
  ((u x : ℂ)⁻¹) • (show TangentSpace I x →L[ℝ] ℂ from
    mfderiv I 𝓘(ℝ, ℂ) (fun y => (u y : ℂ)) x)

/-- Real coefficients of the imaginary-valued one-form `u⁻¹du`. -/
def gaugeLogDeriv (u : M → Circle) (x : M) : TangentSpace I x →L[ℝ] ℝ :=
  Complex.imCLM.comp (complexGaugeLogDeriv I u x)

variable {I} {u v : M → Circle}

theorem complexGaugeLogDeriv_mul
    (hu : MDifferentiable I 𝓘(ℝ, ℂ) (fun y => (u y : ℂ)))
    (hv : MDifferentiable I 𝓘(ℝ, ℂ) (fun y => (v y : ℂ))) (x : M) :
    complexGaugeLogDeriv I (u * v) x = complexGaugeLogDeriv I u x + complexGaugeLogDeriv I v x := by
  have h := ((hu x).hasMFDerivAt.mul (hv x).hasMFDerivAt).mfderiv
  have hp : (fun y => ((u * v) y : ℂ)) = (fun y => (u y : ℂ)) * (fun y => (v y : ℂ)) := by
    funext y
    exact Circle.coe_mul (u y) (v y)
  unfold complexGaugeLogDeriv
  rw [hp, h]
  apply ContinuousLinearMap.ext
  intro w
  let a : ℂ := u x
  let b : ℂ := v x
  let du : ℂ := mfderiv I 𝓘(ℝ, ℂ) (fun y => (u y : ℂ)) x w
  let dv : ℂ := mfderiv I 𝓘(ℝ, ℂ) (fun y => (v y : ℂ)) x w
  change (a * b)⁻¹ * (a * dv + b * du) = a⁻¹ * du + b⁻¹ * dv
  have ha : a ≠ 0 := (u x).coe_ne_zero
  have hb : b ≠ 0 := (v x).coe_ne_zero
  field_simp [ha, hb]
  ring

theorem gaugeLogDeriv_mul
    (hu : MDifferentiable I 𝓘(ℝ, ℂ) (fun y => (u y : ℂ)))
    (hv : MDifferentiable I 𝓘(ℝ, ℂ) (fun y => (v y : ℂ))) (x : M) :
    gaugeLogDeriv I (u * v) x = gaugeLogDeriv I u x + gaugeLogDeriv I v x := by
  rw [gaugeLogDeriv, complexGaugeLogDeriv_mul hu hv]
  ext w
  exact map_add Complex.imCLM _ _

/-- The logarithmic derivative of a circle-valued map is imaginary. -/
theorem complexGaugeLogDeriv_re
    (hu : MDifferentiable I 𝓘(ℝ, ℂ) (fun y => (u y : ℂ))) (x : M) (w : TangentSpace I x) :
    (complexGaugeLogDeriv I u x w).re = 0 := by
  let f : M → ℂ := fun y => (u y : ℂ)
  let D : TangentSpace I x →L[ℝ] ℂ := mfderiv I 𝓘(ℝ, ℂ) f x
  have hc : HasMFDerivAt I 𝓘(ℝ, ℂ) (Complex.conjCLE ∘ f) x
      (Complex.conjCLE.toContinuousLinearMap.comp D) :=
    Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.hasMFDerivAt.comp x (hu x).hasMFDerivAt
  have hd : HasMFDerivAt I 𝓘(ℝ, ℂ) f x D := (hu x).hasMFDerivAt
  have h := (hd.mul hc).mfderiv
  have hconst : f * (Complex.conjCLE ∘ f) = (fun _ => (1 : ℂ)) := by
    funext y
    simp [f, Complex.mul_conj']
  rw [hconst, mfderiv_const] at h
  have hr := congrArg (fun A : TangentSpace I x →L[ℝ] ℂ => (A w).re) h.symm
  change (f x * Complex.conjCLE (D w) + Complex.conjCLE (f x) * D w).re = 0 at hr
  change (((u x : ℂ)⁻¹) * D w).re = 0
  rw [← Circle.coe_inv, Circle.coe_inv_eq_conj]
  simp only [Complex.add_re, Complex.conjCLE_apply, Complex.mul_re, Complex.conj_re,
    Complex.conj_im] at hr ⊢
  linarith

/-- On a connected boundaryless manifold, a differentiable gauge has zero
real logarithmic derivative if and only if it is a constant phase. -/
theorem gaugeLogDeriv_eq_zero_iff [IsManifold I 1 M] [I.Boundaryless] [PreconnectedSpace M]
    (hu : MDifferentiable I 𝓘(ℝ, ℂ) (fun y => (u y : ℂ))) :
    gaugeLogDeriv I u = 0 ↔ ∃ z : Circle, u = fun _ => z := by
  constructor
  · intro h
    have hzero (x : M) : mfderiv I 𝓘(ℝ, ℂ) (fun y => (u y : ℂ)) x = 0 := by
      apply ContinuousLinearMap.ext
      intro w
      have him : (complexGaugeLogDeriv I u x w).im = 0 :=
        congrArg (fun A : (y : M) → TangentSpace I y →L[ℝ] ℝ => A x w) h
      have hc : complexGaugeLogDeriv I u x w = 0 :=
        Complex.ext (complexGaugeLogDeriv_re hu x w) him
      change (u x : ℂ)⁻¹ * _ = 0 at hc
      exact (mul_eq_zero.mp hc).resolve_left (inv_ne_zero (u x).coe_ne_zero)
    have hloc := isLocallyConstant_of_mfderiv_eq_zero I hu hzero
    have hlu : IsLocallyConstant u := (IsLocallyConstant.iff_eventually_eq u).2 fun x =>
      (hloc.eventually_eq x).mono fun _ h' => Circle.coe_injective h'
    exact hlu.exists_eq_const
  · rintro ⟨z, hz⟩
    rw [hz]
    funext x
    unfold gaugeLogDeriv complexGaugeLogDeriv
    rw [mfderiv_const]
    apply ContinuousLinearMap.ext
    intro w
    change Complex.im ((z : ℂ)⁻¹ * (0 : ℂ)) = 0
    rw [mul_zero, Complex.zero_im]

/-- Smooth maps to the unit circle with its intrinsic manifold structure. -/
def smoothCircleGauges (I : ModelWithCorners ℝ E H) : Subgroup (M → Circle) where
  carrier := {u | ContMDiff I (𝓡 1) ∞ u}
  one_mem' := contMDiff_const
  mul_mem' hu hv := ContMDiff.mul hu hv
  inv_mem' hu := ContMDiff.inv hu

theorem smoothCircleGauges_constant_mem (I : ModelWithCorners ℝ E H) (z : Circle) :
    (fun _ : M => z) ∈ smoothCircleGauges I := contMDiff_const

theorem smoothCircleGauge_mdifferentiable_complex (u : smoothCircleGauges (M := M) I) :
    MDifferentiable I 𝓘(ℝ, ℂ) (fun y => (u.val y : ℂ)) := by
  let : Fact (Module.finrank ℝ ℂ = 1 + 1) := finrank_real_complex_fact'
  have hcoe : ContMDiff (𝓡 1) 𝓘(ℝ, ℂ) ∞ (fun z : Circle => (z : ℂ)) := contMDiff_coe_sphere
  exact (hcoe.comp u.property).mdifferentiable (by simp)

/-- The real logarithmic derivative expressed in a chosen tangent frame.
This gives the scalar coefficients used for the connection translation. -/
def gaugeLogDerivCoeffs {ι : Type*} (frame : (x : M) → Module.Basis ι ℝ (TangentSpace I x))
    (u : M → Circle) (x : M) (i : ι) : ℝ :=
  gaugeLogDeriv I u x (frame x i)

theorem smoothGaugeLogDerivCoeffs_mul {ι : Type*}
    (frame : (x : M) → Module.Basis ι ℝ (TangentSpace I x)) (u v : smoothCircleGauges I) :
    gaugeLogDerivCoeffs frame (u * v).val =
      gaugeLogDerivCoeffs frame u.val + gaugeLogDerivCoeffs frame v.val := by
  funext x i
  exact congrArg (fun L : TangentSpace I x →L[ℝ] ℝ => L (frame x i))
    (gaugeLogDeriv_mul (smoothCircleGauge_mdifferentiable_complex u)
      (smoothCircleGauge_mdifferentiable_complex v) x)

theorem smoothGaugeLogDerivCoeffs_zero_iff [IsManifold I 1 M] [I.Boundaryless] [PreconnectedSpace M]
    {ι : Type*} (frame : (x : M) → Module.Basis ι ℝ (TangentSpace I x)) (u : smoothCircleGauges I) :
    gaugeLogDerivCoeffs frame u.val = 0 ↔ ∃ z : Circle, u.val = fun _ => z := by
  rw [← gaugeLogDeriv_eq_zero_iff (smoothCircleGauge_mdifferentiable_complex u)]
  constructor
  · intro h
    funext x
    apply ContinuousLinearMap.ext
    intro w
    have hLin : (gaugeLogDeriv I u.val x).toLinearMap = 0 :=
      Module.Basis.ext (frame x) fun i => congrFun (congrFun h x) i
    exact LinearMap.congr_fun hLin w
  · intro h
    funext x i
    exact congrArg (fun L : (y : M) → TangentSpace I y →L[ℝ] ℝ => L x (frame x i)) h

open SmoothPoincare.MasterTwo

namespace MarkedEnd

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X] [T2Space X]
  [ChartedSpace K X] {J : ModelWithCorners ℝ PoleModel K} [IsManifold J ∞ X]
  {p : X} (T : MarkedEnd J p) (a : Fin 3 → ℝ)

/-- The actual smooth gauge group on the marked outer boundary. The atlas is
the one induced by the normalized compactifying chart. -/
def outerSmoothCircleGauges : Subgroup ((contactOuterGerm T a).sphere → Circle) :=
  letI := T.outerSphereChartedSpace a
  smoothCircleGauges 𝓘₃

theorem outerSmoothCircleGauges_constant_mem (z : Circle) :
    (fun _ : (contactOuterGerm T a).sphere => z) ∈ T.outerSmoothCircleGauges a := by
  let := T.outerSphereChartedSpace a
  exact smoothCircleGauges_constant_mem 𝓘₃ z

/-- The round Hopf frame transported to the tangent spaces of the actual rim. -/
def outerGaugeTangentFrame : letI := T.outerSphereChartedSpace a
    (x : (contactOuterGerm T a).sphere) → Module.Basis (Fin 3) ℝ (TangentSpace 𝓘₃ x) := by
  letI := T.outerSphereChartedSpace a
  letI := T.outerSphereIsManifold a
  let e := T.outerSphereDiffeomorph a
  intro x
  exact (hopfAngularBasis (e.symm x)).map
    ((e.symm.mfderivToContinuousLinearEquiv (by simp) x).symm.toLinearEquiv)

/-- The real connection shift, represented in the transported Hopf frame. -/
def outerSmoothGaugeLogDeriv (u : T.outerSmoothCircleGauges a) :
    (contactOuterGerm T a).sphere → Fin 3 → ℝ :=
  letI := T.outerSphereChartedSpace a
  gaugeLogDerivCoeffs (T.outerGaugeTangentFrame a) u.val

theorem outerSmoothGaugeLogDeriv_mul (u v : T.outerSmoothCircleGauges a) :
    T.outerSmoothGaugeLogDeriv a (u * v) =
      T.outerSmoothGaugeLogDeriv a u + T.outerSmoothGaugeLogDeriv a v := by
  let := T.outerSphereChartedSpace a
  exact smoothGaugeLogDerivCoeffs_mul (T.outerGaugeTangentFrame a) u v

/-- On the actual marked outer sphere, only constant phases fix a spin
connection under the smooth gauge action. -/
theorem outerSmoothGaugeLogDeriv_zero_iff (u : T.outerSmoothCircleGauges a) :
    T.outerSmoothGaugeLogDeriv a u = 0 ↔
      ∃ z : Circle, (u : (contactOuterGerm T a).sphere → Circle) = fun _ => z := by
  let := T.outerSphereChartedSpace a
  let := T.outerSphereIsManifold a
  let : SimplyConnectedSpace RoundLink :=
    DifferentialGeometry.Topology.simplyConnectedSpace_sphere_of_two_le (by decide : 2 ≤ 3)
  let e := T.outerSphereHomeomorph a
  let : ConnectedSpace (contactOuterGerm T a).sphere := e.surjective.connectedSpace e.continuous
  exact smoothGaugeLogDerivCoeffs_zero_iff (T.outerGaugeTangentFrame a) u

theorem outerSmoothGauge_fixesConnection_iff (u : T.outerSmoothCircleGauges a)
    (b : (contactOuterGerm T a).sphere → Fin 3 → ℝ) :
    b - T.outerSmoothGaugeLogDeriv a u = b ↔
      ∃ z : Circle, (u : (contactOuterGerm T a).sphere → Circle) = fun _ => z := by
  rw [sub_eq_self, T.outerSmoothGaugeLogDeriv_zero_iff]

end MarkedEnd

end SmoothPoincare.QAF
