import SmoothPoincare.MasterTwo.WeightedMidpointCutoffs
import SmoothPoincare.MasterTwo.GeometricWedgePairing
import DifferentialGeometry.Analysis.Integration.Measure.Conformal
import DifferentialGeometry.Tensor.Exterior.Leibniz
import DifferentialGeometry.Tensor.Exterior.ZeroForm
import DifferentialGeometry.Geometry.Operator.Laplacian.LeviCivitaIdentification
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Pow.Integral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.DistLEIntegral

/-! # Midpoint geometry on the puncture and across the compact pole

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `bcacf7a` with the reviewed cutoff and weak-domain modules.
Actual serving model and effort are unavailable.
-/

noncomputable section
open Filter Set MeasureTheory
open scoped Topology Interval ENNReal

namespace SmoothPoincare.MasterTwo

private theorem midpointInverseRoot_tendsto (A : ℝ) :
    Tendsto (fun r : ℝ => A * r ^ (-(1/2) : ℝ)) atTop (𝓝 0) := by
  simpa using (tendsto_rpow_neg_atTop (show (0 : ℝ) < 1/2 by norm_num)).const_mul A

/-- Integrating the radial derivative at the midpoint bounds the displacement
along a ray by the inverse square root of its starting radius. -/
theorem midpoint_radial_oscillation {F : ℝ → ℝ} {R A r t : ℝ}
    (hR : 0 < R) (hA : 0 ≤ A) (hr : R ≤ r) (hrt : r ≤ t)
    (hF : ∀ s ≥ R, DifferentiableAt ℝ F s)
    (hderiv : ∀ s ≥ R, ‖deriv F s‖ ≤ A * s ^ (-(3/2) : ℝ)) :
    dist (F t) (F r) ≤ (2*A) * r ^ (-(1/2) : ℝ) := by
  have hp : 0 < r := hR.trans_le hr
  have hzero : (0 : ℝ) ∉ [[r,t]] := by
    rw [uIcc_of_le hrt]
    exact fun hz => hp.not_ge hz.1
  rw [dist_eq_norm_sub]
  calc
    ‖F t - F r‖ ≤ ∫ s in r..t, A * s ^ (-(3/2) : ℝ) := by
      apply norm_sub_le_integral_of_norm_deriv_le_of_le hrt
      · exact fun s hs => (hF s (hr.trans hs.1)).continuousAt.continuousWithinAt
      · exact fun s hs => (hF s (hr.trans hs.1.le)).differentiableWithinAt
      · exact Eventually.of_forall fun s hs => hderiv s (hr.trans hs.1.le)
      · apply ContinuousOn.intervalIntegrable
        rw [uIcc_of_le hrt]
        exact continuousOn_const.mul fun s hs =>
          (Real.continuousAt_rpow_const s _ (.inl (hp.trans_le hs.1).ne')).continuousWithinAt
    _ = (2*A) * (r ^ (-(1/2) : ℝ) - t ^ (-(1/2) : ℝ)) := by
      rw [intervalIntegral.integral_const_mul, integral_rpow (.inr ⟨by norm_num, hzero⟩)]
      have he : (-(3/2) : ℝ) + 1 = -(1/2) := by norm_num
      rw [he]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (sub_le_self _ (Real.rpow_nonneg (hp.le.trans hrt) _)) (by positivity)

/-- A piecewise geometric angular estimate can be supplied using a path on the
link. For a smooth path on a unit parameter interval, integrating the
midpoint derivative bound gives precisely the required oscillation. -/
theorem midpoint_angular_oscillation {f : ℝ → ℝ} (r A : ℝ)
    (hf : ContinuousOn f (Icc 0 1)) (hd : DifferentiableOn ℝ f (Ioo 0 1))
    (hb : ∀ t ∈ Ioo (0 : ℝ) 1, ‖deriv f t‖ ≤ A * r ^ (-(1/2) : ℝ)) :
    dist (f 1) (f 0) ≤ A * r ^ (-(1/2) : ℝ) := by
  rw [dist_eq_norm_sub]
  calc
    ‖f 1 - f 0‖ ≤ ∫ _ in (0 : ℝ)..1, A * r ^ (-(1/2) : ℝ) :=
      norm_sub_le_integral_of_norm_deriv_le_of_le zero_le_one hf hd
        (Eventually.of_forall hb) (intervalIntegrable_const)
    _ = _ := by simp

/-- The radial Cauchy bound and angular oscillation give a single limit
and a uniform bound over the entire link. -/
theorem midpoint_primitive_common_limit {L : Type*} (θ₀ : L) (F : ℝ → L → ℝ)
    {R A B : ℝ}
    (hradial : ∀ r ≥ R, ∀ t ≥ r, dist (F t θ₀) (F r θ₀) ≤ A * r ^ (-(1/2) : ℝ))
    (hangular : ∀ r ≥ R, ∀ θ, dist (F r θ) (F r θ₀) ≤ B * r ^ (-(1/2) : ℝ)) :
    ∃ C : ℝ, ∀ r ≥ R, ∀ θ, dist (F r θ) C ≤ (A+B) * r ^ (-(1/2) : ℝ) := by
  have hsmall := midpointInverseRoot_tendsto A
  have hCauchy : CauchySeq (fun r : ℝ => F r θ₀) := by
    refine Metric.cauchySeq_iff.mpr fun ε hε => ?_
    obtain ⟨S, hS⟩ := eventually_atTop.1 (hsmall.eventually (gt_mem_nhds hε))
    refine ⟨max R S, ?_⟩
    intro m hm n hn
    have hmR := (le_max_left R S).trans hm
    have hnR := (le_max_left R S).trans hn
    rcases le_total m n with h | h
    · rw [dist_comm]
      exact (hradial m hmR n h).trans_lt (hS m ((le_max_right R S).trans hm))
    · exact (hradial n hnR m h).trans_lt (hS n ((le_max_right R S).trans hn))
  obtain ⟨C,hC⟩ := cauchySeq_tendsto_of_complete hCauchy
  refine ⟨C, fun r hr θ => (dist_triangle (F r θ) (F r θ₀) C).trans ?_⟩
  have htail : dist (F r θ₀) C ≤ A * r ^ (-(1/2) : ℝ) := by
    rw [dist_comm]
    exact le_of_tendsto (hC.dist tendsto_const_nhds)
      ((eventually_ge_atTop r).mono fun t ht => hradial r hr t ht)
  exact (add_le_add (hangular r hr θ) htail).trans_eq (by ring)

/-- A two-sided maximum principle on a family of sublevels propagates
any boundary bound tending to zero to the entire puncture. The comparison
hypothesis is the boundary-to-interior estimate for the scalar and its negative. -/
theorem midpoint_eq_const_of_boundary_comparison {X L : Type*}
    (D : ℝ → Set X) (boundary : ℝ → L → X) (F : X → ℝ) (C : ℝ)
    {E : ℝ → ℝ} (hE : Tendsto E atTop (𝓝 0))
    (hexhaust : ∀ x, ∀ᶠ r in atTop, x ∈ D r)
    (hboundary : ∀ᶠ r in atTop, ∀ θ, dist (F (boundary r θ)) C ≤ E r)
    (hcomparison : ∀ᶠ r in atTop, ∀ b : ℝ,
      (∀ θ, dist (F (boundary r θ)) C ≤ b) → ∀ x ∈ D r, dist (F x) C ≤ b) :
    F = fun _ => C := by
  funext x
  apply dist_le_zero.mp
  apply le_of_tendsto_of_tendsto tendsto_const_nhds hE
  filter_upwards [hexhaust x, hboundary, hcomparison] with r hx hb hc
  exact hc (E r) hb x hx

/-- The weak-test integrand is integrable at the compact pole by the reciprocal
weight inequality. The input inverse-radius integral pertains to the compact
chart measure, while the finite midpoint mass has the positive radius weight. -/
theorem midpoint_integrable_of_compact_mass {V : Type*} [NormedAddCommGroup V]
    (μ : Measure PoleModel) {v : PoleModel → ℝ} {f : PoleModel → V} {K : ℝ}
    (hK : 0 ≤ K) (hzero : ∀ᵐ x ∂μ, x ≠ 0)
    (hv : Integrable (fun x => ‖x‖ * (v x)^2) μ)
    (hinv : Integrable (fun x : PoleModel => ‖x‖⁻¹) μ)
    (hf : AEStronglyMeasurable f μ) (hbound : ∀ᵐ x ∂μ, ‖f x‖ ≤ K * v x) :
    Integrable f μ := by
  apply ((hv.add hinv).const_mul (K/2)).mono' hf
  filter_upwards [hzero, hbound] with x hx hb
  have hp := norm_pos_iff.mpr hx
  have hYoung : 2 * v x ≤ ‖x‖ * (v x)^2 + ‖x‖⁻¹ := by
    apply (mul_le_mul_iff_right₀ hp).1
    rw [mul_add, mul_inv_cancel₀ hp.ne']
    nlinarith [sq_nonneg (‖x‖ * v x - 1)]
  exact hb.trans (by
    simp only [Pi.add_apply]
    calc
      K * v x = (K/2) * (2 * v x) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hYoung (by positivity))

/-- The inverse compact radius is integrable for a measure dominated by
a bounded multiple of the Lebesgue measure of a four-dimensional ball. -/
theorem midpoint_integrable_inv_radius_of_domination (μ : Measure PoleModel)
    (K : ℝ≥0∞) (hK : K ≠ ⊤) (R : ℝ)
    (hμ : μ ≤ K • volume.restrict (Metric.ball 0 R)) :
    Integrable (fun x : PoleModel => ‖x‖⁻¹) μ := by
  apply Integrable.mono_measure _ hμ
  apply Integrable.smul_measure _ hK
  refine integrableOn_ball_of_norm_le_rpow (by simp [PoleModel]) (α := 1)
    (C := 1) (by simp [PoleModel]) (Eventually.of_forall fun x => ?_)
    (continuous_norm.measurable.inv.aestronglyMeasurable)
  simp [Real.rpow_neg_one, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg x))]

/-- A bounded Lebesgue density in the compact chart supplies the finite
annular mass and the fourth-power volume bound used in the weak test. -/
theorem midpoint_compact_annulus_of_domination (μ : Measure PoleModel)
    (K : ℝ≥0∞) (hK : K ≠ ⊤) (R : ℝ)
    (hμ : μ ≤ K • volume.restrict (Metric.ball 0 R))
    (ε : ℝ) (hε : 0 < ε) :
    μ (flatCutoffAnnulus ε) ≠ ⊤ ∧
      μ.real (flatCutoffAnnulus ε) ≤ (K.toReal * (8 * Real.pi^2)) * ε^4 := by
  let S := flatCutoffAnnulus ε
  let B := Metric.closedBall (0 : PoleModel) (2 * ε)
  have hSB : S ⊆ B := fun x hx => by
    rw [Metric.mem_closedBall, dist_zero_right]
    exact hx.2
  have hB : volume B ≠ ⊤ := (isCompact_closedBall (0 : PoleModel) (2 * ε)).measure_lt_top.ne
  have hbound : μ S ≤ K * volume B := calc
    μ S ≤ (K • volume.restrict (Metric.ball 0 R)) S := hμ S
    _ = K * (volume.restrict (Metric.ball 0 R)) S := rfl
    _ ≤ _ := by
      gcongr
      exact Measure.restrict_le_self
  have hfin := ENNReal.mul_ne_top hK hB
  refine ⟨(hbound.trans_lt hfin.lt_top).ne, ?_⟩
  calc
    μ.real S ≤ (K * volume B).toReal := ENNReal.toReal_mono hfin hbound
    _ = _ := by
      rw [ENNReal.toReal_mul]
      change K.toReal * volume.real (Metric.closedBall (0 : PoleModel) (2 * ε)) = _
      rw [volume_real_closedBall_poleModel _ (by positivity)]
      ring

/-- Cross the compact pole against one uncut test. The weak cutoff identity and
its derivative bound are supplied on the compact chart. Finite weighted mass
gives both local test integrability and convergence of the annular error. -/
theorem midpoint_compact_weak_test {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (μ : Measure PoleModel) {v : PoleModel → ℝ} {f : PoleModel → V}
    {χ : ℝ → PoleModel → ℝ} {err : ℝ → PoleModel → V} {K L B : ℝ}
    (hK : 0 ≤ K) (hL : 0 ≤ L) (hzero : ∀ᵐ x ∂μ, x ≠ 0)
    (hv : Integrable (fun x => ‖x‖ * (v x)^2) μ)
    (hinv : Integrable (fun x : PoleModel => ‖x‖⁻¹) μ)
    (hf : AEStronglyMeasurable f μ) (hfbound : ∀ᵐ x ∂μ, ‖f x‖ ≤ L * v x)
    (hχ : ∀ ε : ℝ, Measurable (χ ε))
    (hχ01 : ∀ ε x, 0 ≤ χ ε x ∧ χ ε x ≤ 1)
    (hχone : ∀ ε x, 0 < ε → 2 * ε < ‖x‖ → χ ε x = 1)
    (hvol : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      μ (flatCutoffAnnulus ε) ≠ ⊤ ∧ μ.real (flatCutoffAnnulus ε) ≤ B * ε^4)
    (herr : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      AEStronglyMeasurable (err ε) (μ.restrict (flatCutoffAnnulus ε)) ∧
        ∀ x ∈ flatCutoffAnnulus ε, ‖err ε x‖ ≤ (K/ε) * v x)
    (hcut : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      (∫ x, χ ε x • f x ∂μ) + (∫ x in flatCutoffAnnulus ε, err ε x ∂μ) = 0) :
    Integrable f μ ∧ (∫ x, f x ∂μ) = 0 := by
  have hfi := midpoint_integrable_of_compact_mass μ hL hzero hv hinv hf hfbound
  refine ⟨hfi, ?_⟩
  have hmain : Tendsto (fun ε => ∫ x, χ ε x • f x ∂μ) (𝓝[>] (0 : ℝ))
      (𝓝 (∫ x, f x ∂μ)) := by
    apply tendsto_integral_filter_of_dominated_convergence (fun x => ‖f x‖)
    · exact Eventually.of_forall fun ε => (hχ ε).aestronglyMeasurable.smul hfi.aestronglyMeasurable
    · refine Eventually.of_forall fun ε => Eventually.of_forall fun x => ?_
      rw [norm_smul, Real.norm_of_nonneg (hχ01 ε x).1]
      exact mul_le_of_le_one_left (norm_nonneg _) (hχ01 ε x).2
    · exact hfi.norm
    · filter_upwards [hzero] with x hx
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [Ioo_mem_nhdsGT (show 0 < ‖x‖ / 2 by
        have := norm_pos_iff.mpr hx
        positivity)] with ε hε
      rw [hχone ε x hε.1 (by linarith [hε.2]), one_smul]
  let errorIntegral := fun ε => ∫ x in flatCutoffAnnulus ε, err ε x ∂μ
  let A := (K/2) * ((∫ x, ‖x‖ * (v x)^2 ∂μ) + B)
  have hA : Tendsto (fun ε => A * Real.sqrt ε) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    simpa using (Real.continuous_sqrt.continuousAt.tendsto.mono_left
      nhdsWithin_le_nhds : Tendsto Real.sqrt (𝓝[>] (0 : ℝ)) (𝓝 (Real.sqrt 0))).const_mul A
  have herror : Tendsto errorIntegral (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hA
    · exact Eventually.of_forall fun _ => norm_nonneg _
    · filter_upwards [self_mem_nhdsWithin, hvol, herr] with ε hε hvol' herr'
      have hb := midpointWeakCutoff_bound μ v (err ε) hε hK hv hvol'.1 hvol'.2 herr'.1 herr'.2
      exact hb.trans_eq (by dsimp [A]; ring)
  have hzeroTest : Tendsto (fun ε => (∫ x, χ ε x • f x ∂μ) + errorIntegral ε)
      (𝓝[>] (0 : ℝ)) (𝓝 0) := tendsto_const_nhds.congr' (hcut.mono fun _ h => h.symm)
  simpa only [add_zero] using tendsto_nhds_unique (hmain.add herror) hzeroTest

section Geometric

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Integral.Measure
open scoped ContDiff Manifold Bundle

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- Once the primitive of a closed potential is constant, the actual smooth
one-form vanishes. -/
theorem midpoint_potential_eq_zero_of_const_primitive
    (a : DifferentialForm I (poleOpen p) 1) (F : poleOpen p → ℝ)
    (hF : ContMDiff I 𝓘(ℝ) ∞ F)
    (ha : DifferentialForm.exteriorDerivative (DifferentialForm.ofFunction F hF) = a)
    (c : ℝ) (hc : F = fun _ => c) : a = 0 := by
  rw [← ha]
  apply ContMDiffSection.ext
  intro x
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = fun _ => v 0 := by
    funext i
    have hi : i = 0 := Fin.ext (by
      have hi' := i.isLt
      omega)
    exact congrArg v hi
  rw [hv]
  change ((DifferentialForm.ofFunction F hF).exteriorDerivative x).toFun (fun _ => v 0) = 0
  rw [DifferentialForm.exteriorDerivative_ofFunction_apply, hc, mvfderiv_const]
  rfl

/-- The common primitive limit and the two-sided comparison on an exhausting
family imply vanishing of the actual exact one-form on the puncture. -/
theorem midpoint_potential_eq_zero_of_oscillation {L : Type*}
    (θ₀ : L) (D : ℝ → Set (poleOpen p)) (boundary : ℝ → L → poleOpen p)
    (a : DifferentialForm I (poleOpen p) 1) (F : poleOpen p → ℝ)
    (hF : ContMDiff I 𝓘(ℝ) ∞ F)
    (ha : DifferentialForm.exteriorDerivative (DifferentialForm.ofFunction F hF) = a)
    {R A B : ℝ}
    (hradial : ∀ r ≥ R, ∀ t ≥ r, dist (F (boundary t θ₀)) (F (boundary r θ₀)) ≤
      A * r ^ (-(1/2) : ℝ))
    (hangular : ∀ r ≥ R, ∀ θ, dist (F (boundary r θ)) (F (boundary r θ₀)) ≤
      B * r ^ (-(1/2) : ℝ))
    (hexhaust : ∀ x, ∀ᶠ r in atTop, x ∈ D r)
    (hcomparison : ∀ c : ℝ, ∀ᶠ r in atTop, ∀ b : ℝ,
      (∀ θ, dist (F (boundary r θ)) c ≤ b) → ∀ x ∈ D r, dist (F x) c ≤ b) :
    a = 0 := by
  obtain ⟨c, hc⟩ := midpoint_primitive_common_limit θ₀ (fun r θ => F (boundary r θ))
    hradial hangular
  exact midpoint_potential_eq_zero_of_const_primitive a F hF ha c
    (midpoint_eq_const_of_boundary_comparison D boundary F c
      (midpointInverseRoot_tendsto (A+B)) hexhaust
      ((eventually_ge_atTop R).mono fun r hr => hc r hr) (hcomparison c))

/-- For the adjoint scalar, harmonicity and the furnished two-sided maximum
principle send vanishing boundary size to zero on the entire puncture. -/
theorem midpoint_adjoint_scalar_eq_zero {L : Type*}
    (e : MarkedEndRadius I C) (D : ℝ → Set (poleOpen p)) (boundary : ℝ → L → poleOpen p)
    (f : C^∞⟮I, poleOpen p; ℝ⟯)
    (hharmonic : ∀ x, ΔG (I := I) (poleEndMetric I g p e.logFactor e.smooth_logFactor) f x = 0)
    {E : ℝ → ℝ} (hE : Tendsto E atTop (𝓝 0))
    (hexhaust : ∀ x, ∀ᶠ r in atTop, x ∈ D r)
    (hboundary : ∀ᶠ r in atTop, ∀ θ, dist (f (boundary r θ)) 0 ≤ E r)
    (hmaximum :
      (∀ x, ΔG (I := I) (poleEndMetric I g p e.logFactor e.smooth_logFactor) f x = 0) →
        ∀ᶠ r in atTop, ∀ b : ℝ,
          (∀ θ, dist (f (boundary r θ)) 0 ≤ b) → ∀ x ∈ D r, dist (f x) 0 ≤ b) :
    ∀ x, f x = 0 := by
  intro x
  exact congrFun (midpoint_eq_const_of_boundary_comparison D boundary f 0
    hE hexhaust hboundary (hmaximum hharmonic)) x

private theorem polePotentialSharp_exteriorDerivative_ofFunction
    (h : SmoothRiemannianMetric I (poleOpen p)) (φ : C^∞⟮I, poleOpen p; ℝ⟯) :
    polePotentialSharp I h (DifferentialForm.exteriorDerivative
      (DifferentialForm.ofFunctionMap φ)) = gradientFun (I := I) h φ := by
  funext x
  unfold polePotentialSharp gradientFun
  congr 1
  ext v
  exact DifferentialForm.exteriorDerivative_ofFunction_apply φ φ.contMDiff x v

set_option backward.isDefEq.respectTransparency false in
/-- Test the actual adjoint with an exact potential. The chiral term vanishes
by d²=0, so the scalar representative is distributionally harmonic. -/
theorem midpoint_weak_adjoint_scalar_test [SigmaCompactSpace (poleOpen p)]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β)
    (φ : C^∞⟮I, poleOpen p; ℝ⟯)
    (hφ : HasCompactSupport (fun x => φ x)) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    let L := fun x => ΔG (I := I) h φ x * f x
    Integrable L (poleGaugeVolume I e g) ∧
      (∫ x, L x ∂poleGaugeVolume I e g) = 0 := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let a := DifferentialForm.exteriorDerivative (DifferentialForm.ofFunctionMap φ)
  let μ := poleGaugeVolume I e g
  have hh (x : poleOpen p) : poleGaugeOperator I d e.logFactor e.smooth_logFactor a x =
      (-ΔG (I := I) h φ x, 0) := by
    have hd : DifferentialForm.exteriorDerivative a = 0 :=
      DifferentialForm.exteriorDerivative_sq _
    have hda : (DifferentialForm.exteriorDerivative a x : PoleTwoForm) = 0 := by
      rw [hd]
      rfl
    have hs : poleGaugeCodifferential I h a x = -ΔG (I := I) h φ x := by
      unfold poleGaugeCodifferential
      rw [polePotentialSharp_exteriorDerivative_ofFunction h φ]
      exact congrArg Neg.neg (laplacian_levi_eq (I := I) h φ.contMDiff x)
    unfold poleGaugeOperator
    rw [hs, hda]
    have ht : (d.scale x.val).normalizedNegativePart (0 : PoleTwoForm) = 0 := by
      unfold PoleFibreScale.normalizedNegativePart
      rw [map_zero, sub_self, smul_zero]
    exact congrArg (fun b : PoleTwoForm => (-ΔG (I := I) h φ x, b)) ht
  have hsupp : IsCompact (closure {x | a x ≠ 0}) := by
    apply hφ.of_isClosed_subset isClosed_closure
    apply closure_minimal _ (isClosed_tsupport _)
    intro x hx
    by_contra hn
    apply hx
    have he : (fun y => φ y) =ᶠ[𝓝 x] (fun _ => (0 : ℝ)) :=
      notMem_tsupport_iff_eventuallyEq.mp hn
    apply ContinuousAlternatingMap.ext
    intro v
    have hv : v = fun _ => v 0 := by
      funext i
      exact congrArg v (Fin.ext (by have hi := i.isLt; omega))
    rw [hv]
    change (a x).toFun (fun _ => v 0) = 0
    rw [show (a x).toFun (fun _ => v 0) = mvfderiv I φ x (v 0) from
      DifferentialForm.exteriorDerivative_ofFunction_apply φ φ.contMDiff x (v 0)]
    change (mfderiv I 𝓘(ℝ) (fun y => φ y) x) (v 0) = 0
    rw [he.mfderiv_eq, mfderiv_const]
    simp
  obtain ⟨hi, hz⟩ := hnull.2.2.2.2 a hsupp
  have hp : (fun x =>
      let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a x
      u.1 * f x + ((d.scale x.val).conformal (e.logFactor x)).formMetric (u.2) (β x)) =
      fun x => -(ΔG (I := I) h φ x * f x) := by
    funext x
    simp [hh, neg_mul]
  change Integrable _ μ at hi
  change (∫ x, _ ∂μ) = 0 at hz
  rw [hp] at hi hz
  change Integrable (fun x => ΔG (I := I) h φ x * f x) μ ∧
    (∫ x, ΔG (I := I) h φ x * f x ∂μ) = 0
  refine ⟨integrable_neg_iff.mp hi, ?_⟩
  rwa [integral_neg, neg_eq_zero] at hz

/-- Testing the normalized negative projection against a negative form gives
minus √2 times the middle-degree wedge coefficient in the same orientation. -/
theorem midpoint_normalized_pairing_eq_wedge (t : PoleFibreScale) (α β : PoleTwoForm)
    (hβ : t.formStar β = -β) :
    t.formMetric (t.normalizedNegativePart α) β = -Real.sqrt 2 * t.formWedge α β := by
  have hs : t.formMetric (t.formStar α) β = -(t.formMetric α β) := by
    rw [t.formStar_symmetric, hβ, map_neg]
  have hw : t.formWedge α β = t.formMetric (t.formStar α) β :=
    DFunLike.congr_fun (t.formMetric_formStar α).symm β
  rw [PoleFibreScale.normalizedNegativePart, map_smul, smul_apply,
    smul_eq_mul, map_sub, sub_apply, hw, hs]
  ring

set_option backward.isDefEq.respectTransparency false in
/-- A negative weak representative with zero scalar annihilates the compact
metric wedge tests on the original puncture. The physical conformal volume
exactly cancels the conformal two-form wedge coefficient. -/
theorem midpoint_weak_adjoint_wedge_test [SigmaCompactSpace (poleOpen p)]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm)
    (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β)
    (a : DifferentialForm I (poleOpen p) 1) (ha : IsCompact (closure {x | a x ≠ 0})) :
    (∫ x, (d.scale x.val).formWedge (DifferentialForm.exteriorDerivative a x) (β x)
      ∂riemannianVolumeMeasure I (poleOpen p) (g.restrictOpen (poleOpen p))) = 0 := by
  let H := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let μh := riemannianVolumeMeasure I (poleOpen p) H
  let μg := riemannianVolumeMeasure I (poleOpen p) (g.restrictOpen (poleOpen p))
  let u := (⟨e.logFactor, e.smooth_logFactor⟩ : C^∞⟮I, poleOpen p; ℝ⟯)
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  let da := DifferentialForm.exteriorDerivative a
  have htest : (∫ x, (t x).formMetric ((t x).normalizedNegativePart (da x)) (β x) ∂μh) = 0 := by
    have h := (hβ.2.2.2.2 a ha).2
    simp only [Pi.zero_apply, mul_zero, zero_add, poleGaugeOperator_snd_conformal] at h
    exact h
  have hw : (fun x => (t x).formMetric ((t x).normalizedNegativePart (da x)) (β x)) =ᵐ[μh]
      (fun x => -Real.sqrt 2 * (t x).formWedge (da x) (β x)) :=
    hβ.1.mono fun x hx => midpoint_normalized_pairing_eq_wedge (t x) (da x) (β x) hx
  rw [integral_congr_ae hw] at htest
  have hH : H = conformalMetric (g.restrictOpen (poleOpen p)) u := rfl
  change (∫ x, -Real.sqrt 2 * (t x).formWedge (da x) (β x)
    ∂riemannianVolumeMeasure I (poleOpen p) H) = 0 at htest
  rw [hH] at htest
  have hchange := (integral_conformalMetric_eq_integral_smul_exp (I := I)
    (g.restrictOpen (poleOpen p)) u
    (fun x => -Real.sqrt 2 * (t x).formWedge (da x) (β x))).symm.trans htest
  have hcancel (x : poleOpen p) :
      Real.exp ((Module.finrank ℝ PoleModel : ℝ) * e.logFactor x) •
          (-Real.sqrt 2 * (t x).formWedge (da x) (β x)) =
        -Real.sqrt 2 * (d.scale x.val).formWedge (da x) (β x) := by
    change Real.exp ((Module.finrank ℝ PoleModel : ℝ) * e.logFactor x) *
      (-Real.sqrt 2 * (t x).formWedge (da x) (β x)) = _
    rw [(show Module.finrank ℝ PoleModel = 4 by simp [PoleModel])]
    simp only [t, PoleFibreScale.formWedge_apply, PoleFibreScale.conformal_wedgePairing,
      Nat.cast_ofNat]
    calc
      _ = (Real.exp (4 * e.logFactor x) * Real.exp (-(4 * e.logFactor x))) *
          (-Real.sqrt 2 * (d.scale x.val).formWedge (da x) (β x)) := by
        rw [PoleFibreScale.formWedge_apply]
        ring
      _ = _ := by
        rw [← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]
        rfl
  have h := (integral_congr_ae (μ := μg) (Eventually.of_forall hcancel)).symm.trans hchange
  rw [integral_const_mul, mul_eq_zero] at h
  exact h.resolve_left (neg_ne_zero.mpr (Real.sqrt_ne_zero'.mpr (by norm_num)))

set_option backward.isDefEq.respectTransparency false in
/-- The actual midpoint mass of the two-form is finite in the compact
representative with weight r⁻¹. In the marked compact chart this is the
positive pole radius. Both conformal factors use the same radius. -/
theorem midpoint_weak_adjoint_compact_mass [SigmaCompactSpace (poleOpen p)]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (β : poleOpen p → PoleTwoForm)
    (hβ : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) 0 β) :
    Integrable (fun x => (e.radius x)⁻¹ * (d.scale x.val).formMetric (β x) (β x))
      (riemannianVolumeMeasure I (poleOpen p) (g.restrictOpen (poleOpen p))) := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let μh := poleGaugeVolume I e g
  let μg := riemannianVolumeMeasure I (poleOpen p) (g.restrictOpen (poleOpen p))
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  let q := fun x : poleOpen p => (t x).formMetric (β x) (β x)
  let u := (⟨e.logFactor, e.smooth_logFactor⟩ : C^∞⟮I, poleOpen p; ℝ⟯)
  have hLp : MemLp (weightedEndCoefficient e.radius (-(3/2 : ℝ))
      (fun x => Real.sqrt (q x))) 2 (cylindricalEndMeasure μh e.radius 0) := by
    have hF := hβ.2.2.2.1
    have he : endAdjointWeight (-(3/2 : ℝ)) = -(3/2 : ℝ) := by norm_num [endAdjointWeight]
    simpa only [WeightedEndL2, poleGaugeVolume, μh, he, Pi.zero_apply,
      zero_pow (by decide : (2 : ℕ) ≠ 0), zero_add, q, t] using hF
  have hρ : Measurable (cylindricalEndDensity e.radius) :=
    (e.smooth.continuous.measurable.pow measurable_const).ennreal_ofReal
  have hu : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  rw [memLp_two_iff_integrable_sq_norm hLp.aestronglyMeasurable, cylindricalEndMeasure,
    physicalEndMeasure, hu, Measure.restrict_univ,
    integrable_withDensity_iff_integrable_smul' hρ
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)] at hLp
  have hh : Integrable (fun x => (e.radius x)⁻¹ * q x) μh := by
    refine hLp.congr (Eventually.of_forall fun x => ?_)
    have hp := e.positive x
    have hq := (t x).formMetric_nonneg (β x)
    change (ENNReal.ofReal (e.radius x ^ (-4 : ℝ))).toReal * _ = _
    rw [ENNReal.toReal_ofReal (Real.rpow_nonneg hp.le _)]
    change e.radius x ^ (-4 : ℝ) * ‖e.radius x ^ (- -(3/2 : ℝ)) * Real.sqrt (q x)‖ ^ 2 =
      (e.radius x)⁻¹ * q x
    rw [Real.norm_of_nonneg (mul_nonneg (Real.rpow_nonneg hp.le _) (Real.sqrt_nonneg _)),
      mul_pow, Real.sq_sqrt hq, ← mul_assoc, pow_two, ← Real.rpow_add hp, ← Real.rpow_add hp,
      show -4 + (- -(3/2 : ℝ) + - -(3/2 : ℝ)) = -1 by norm_num, Real.rpow_neg_one]
  let w := fun x : poleOpen p => ENNReal.ofReal (Real.exp ((Module.finrank ℝ PoleModel : ℝ) *
    e.logFactor x))
  have hw : Measurable w :=
    (Real.continuous_exp.comp (continuous_const.mul e.smooth_logFactor.continuous)).measurable.ennreal_ofReal
  change Integrable _ (riemannianVolumeMeasure I (poleOpen p)
    (conformalMetric (g.restrictOpen (poleOpen p)) u)) at hh
  rw [riemannianVolumeMeasure_conformalMetric] at hh
  change Integrable _ (μg.withDensity w) at hh
  have hi := (integrable_withDensity_iff_integrable_smul' hw
    (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)).mp hh
  refine hi.congr (Eventually.of_forall fun x => ?_)
  have hq : q x = Real.exp (-(4 * e.logFactor x)) * (d.scale x.val).formMetric (β x) (β x) := by
    dsimp [q, t]
    rw [PoleFibreScale.formMetric_apply, PoleFibreScale.formMetric_apply,
      PoleFibreScale.conformal_exteriorMetric]
    change Real.exp (-(2 * (2 : ℕ) * e.logFactor x)) * _ = _
    norm_num
  change (w x).toReal * ((e.radius x)⁻¹ * q x) = _
  dsimp only [w]
  rw [ENNReal.toReal_ofReal (Real.exp_pos _).le,
    (show Module.finrank ℝ PoleModel = 4 by simp [PoleModel]), hq]
  push_cast
  have hc : Real.exp (4 * e.logFactor x) * Real.exp (-(4 * e.logFactor x)) = 1 := by
    rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  calc
    _ = (Real.exp (4 * e.logFactor x) * Real.exp (-(4 * e.logFactor x))) *
        ((e.radius x)⁻¹ * (d.scale x.val).formMetric (β x) (β x)) := by ring
    _ = _ := by rw [hc, one_mul]

variable (d : RiemannianHodgeContract I g ν p s)

private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

omit [I.Boundaryless] [T2Space M] in
set_option backward.isDefEq.respectTransparency false in
private theorem continuous_compact_formEnergy (β : DifferentialForm I M 2) :
    Continuous (fun x => (d.scale x).formMetric (β x) (β x)) := by
  apply ContMDiff.continuous (I := I) (I' := 𝓘(ℝ)) (n := ∞)
  intro x₀
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀
  have hx₀ : x₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have hβ := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (β.contMDiff_toFun x₀)
  apply (((d.smoothPairings.metric x₀).clm_apply hβ).clm_apply hβ).congr_of_eventuallyEq
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  symm
  change localFormMetric I d.scale x₀ x (E ⟨x, β x⟩).2 (E ⟨x, β x⟩).2 =
    (d.scale x).formMetric (β x) (β x)
  have he : E.symmL ℝ x (E ⟨x, β x⟩).2 = β x := by
    rw [E.symmL_apply hx]
    exact E.symm_apply_apply_mk hx (β x)
  rw [localFormMetric, pullPairing_apply]
  change (d.scale x).formMetric (E.symmL ℝ x (E ⟨x, β x⟩).2)
    (E.symmL ℝ x (E ⟨x, β x⟩).2) = _
  rw [he]

omit [I.Boundaryless] in
private theorem compact_negative_eq_zero_of_signed_integral [CompactSpace M]
    (β : DifferentialForm I M 2)
    (hβ : ∀ x, (d.scale x).formStar (β x) = -β x)
    (hzero : (∫ x, (d.scale x).formWedge (β x) (β x)
      ∂riemannianVolumeMeasure I M g) = 0) :
    β = 0 := by
  let μ := riemannianVolumeMeasure I M g
  let m := fun x : M => (d.scale x).formMetric (β x) (β x)
  let : μ.IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure _
  let : IsFiniteMeasureOnCompacts μ := riemannianVolumeMeasure_isFiniteMeasureOnCompacts _
  have hcont : Continuous m := continuous_compact_formEnergy d β
  have hint : Integrable m μ :=
    hcont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hsign (x : M) : (d.scale x).formWedge (β x) (β x) = -m x := by
    let t := d.scale x
    let b : PoleTwoForm := β x
    change t.formWedge b b = -(t.formMetric b b)
    have hw : t.formMetric (t.formStar b) b = t.formWedge b b :=
      DFunLike.congr_fun (t.formMetric_formStar b) b
    rw [← hw, show t.formStar b = -b from hβ x, map_neg, neg_apply]
  change (∫ x, (d.scale x).formWedge (β x) (β x) ∂μ) = 0 at hzero
  rw [integral_congr_ae (Eventually.of_forall hsign), integral_neg, neg_eq_zero] at hzero
  have hae : m =ᵐ[μ] 0 := (integral_eq_zero_iff_of_nonneg_ae
    (Eventually.of_forall fun x => (d.scale x).formMetric_nonneg _) hint).mp hzero
  have hme : m = 0 := Measure.eq_of_ae_eq hae hcont continuous_zero
  apply ContMDiffSection.ext
  intro x
  by_contra hne
  have hx : m x = 0 := congrFun hme x
  change (β x : PoleTwoForm) ≠ 0 at hne
  exact (ne_of_gt ((d.scale x).formMetric_pos (β x) hne)) hx

/-- On the compactification, distributional closure tested with an exact
primitive forces a smooth anti-self-dual two-form to vanish. -/
theorem midpoint_compact_exact_negative_eq_zero [CompactSpace M]
    (β : DifferentialForm I M 2) (a : DifferentialForm I M 1)
    (ha : DifferentialForm.exteriorDerivative a = β)
    (hβ : ∀ x, (d.scale x).formStar (β x) = -β x)
    (hclosedTest : ∀ u : DifferentialForm I M 1,
      (∫ x, (d.scale x).formWedge (DifferentialForm.exteriorDerivative u x) (β x)
        ∂riemannianVolumeMeasure I M g) = 0) :
    β = 0 := by
  apply compact_negative_eq_zero_of_signed_integral d β hβ
  simpa only [ha] using hclosedTest a

omit [T2Space M] in
/-- The top-degree exterior derivative in the compact Stokes argument is
exactly the square of the supplied exact two-form. -/
theorem midpoint_compact_exact_wedge_is_derivative
    (β : DifferentialForm I M 2) (a : DifferentialForm I M 1)
    (ha : DifferentialForm.exteriorDerivative a = β) :
    DifferentialForm.exteriorDerivative (DifferentialForm.wedge a β) =
      DifferentialForm.wedge β β := by
  have hz : DifferentialForm.exteriorDerivative β = 0 := by
    rw [← ha, DifferentialForm.exteriorDerivative_sq]
  have h := DifferentialForm.exteriorDerivative_wedge a β
  have hre : Fin.finAddFlipAssoc (m := 1) (p := 1) (n := 2) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  rw [hre, DifferentialForm.reindex_refl, ha, hz] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 4)) _ = _ at h
  rw [DifferentialForm.reindex_refl] at h
  have hw : DifferentialForm.wedge a (0 : DifferentialForm I M 3) = 0 := by
    apply ContMDiffSection.ext
    intro x
    change ContinuousAlternatingMap.wedgeProduct (a x)
      (0 : TangentSpace I x [⋀^Fin 3]→L[ℝ] ℝ) (ContinuousLinearMap.mul ℝ ℝ) = 0
    rw [← ContinuousAlternatingMap.wedge_productL_apply, map_zero]
  rw [hw, smul_zero, add_zero] at h
  exact h

private theorem midpoint_top_degree : 4 = Module.finrank ℝ PoleCovector := by
  simp [PoleCovector, PoleModel]

omit [I.Boundaryless] [T2Space M] in
/-- The scalar coefficient of a compact top form relative to the specified
oriented unit volume. -/
def midpoint_compact_top_coefficient (τ : DifferentialForm I M 4) (x : M) : ℝ :=
  (d.scale x).volume ((covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)).symm
    (ContinuousAlternatingMap.domDomCongr (finCongr midpoint_top_degree) (τ x)))

omit [I.Boundaryless] [T2Space M] in
set_option backward.isDefEq.respectTransparency false in
/-- The top coefficient of the actual smooth wedge is the signed scalar pairing. -/
theorem midpoint_compact_top_coefficient_wedge (α β : DifferentialForm I M 2) (x : M) :
    midpoint_compact_top_coefficient d (DifferentialForm.wedge α β) x =
      (d.scale x).formWedge (α x) (β x) := by
  let a : PoleTwoForm := α x
  let b : PoleTwoForm := β x
  unfold midpoint_compact_top_coefficient
  change (d.scale x).volume ((covariantExteriorBridge PoleModel _).symm
    (ContinuousAlternatingMap.domDomCongr (finCongr midpoint_top_degree)
      (ContinuousAlternatingMap.wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ)))) =
    (d.scale x).formWedge a b
  rw [(d.scale x).wedgeProduct_eq_smul_volume a b]
  simp

/-- Compact Stokes for the single three-form a∧β and exactness imply vanishing
of the smooth anti-self-dual β. The integration of the derivative is the
explicit compact Stokes input. -/
theorem midpoint_compact_exact_negative_eq_zero_of_stokes [CompactSpace M]
    (β : DifferentialForm I M 2) (a : DifferentialForm I M 1)
    (ha : DifferentialForm.exteriorDerivative a = β)
    (hβ : ∀ x, (d.scale x).formStar (β x) = -β x)
    (hstokes : (∫ x, midpoint_compact_top_coefficient d
      (DifferentialForm.exteriorDerivative (DifferentialForm.wedge a β)) x
      ∂riemannianVolumeMeasure I M g) = 0) :
    β = 0 := by
  apply compact_negative_eq_zero_of_signed_integral d β hβ
  rw [midpoint_compact_exact_wedge_is_derivative β a ha] at hstokes
  simpa only [midpoint_compact_top_coefficient_wedge] using hstokes

end Geometric

end SmoothPoincare.MasterTwo
