import SmoothPoincare.MasterTwo.WeightedPrimalCutoffStokes
import SmoothPoincare.MasterTwo.WeightedPhysicalCylinder

/-! # Midpoint scalar vanishing from physical weighted mass

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602547e459b0f671792466ac364995da1868 and the checked E03-P cutoff.
The configured bounded helper is GPT-6.2 Sol/ultra. Actual serving metadata
are unavailable.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Integral.DivergenceTheorem
  MeasureTheory Filter Set Metric
open scoped Manifold ContDiff Topology ENNReal RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "gₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "∇" => gradientFun gₑ

omit [SigmaCompactSpace (poleOpen p)] in
private theorem continuous_grad_inner (F G : C^∞⟮I, poleOpen p; ℝ⟯) :
    Continuous (fun x => (gₑ).inner x (∇ F x) (∇ G x)) :=
  TangentBundle.continuous_g_inner_of_smooth_sections gₑ (gradG gₑ F) (gradG gₑ G)

omit [SigmaCompactSpace (poleOpen p)] in
private theorem compact_grad_energy (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (hχ : HasCompactSupport (⇑χ)) :
    HasCompactSupport (fun x => (gₑ).inner x (∇ χ x) (∇ χ x)) := by
  apply HasCompactSupport.of_support_subset_isCompact (hasCompactSupport_grad_g gₑ χ hχ)
  intro x hx
  apply subset_tsupport
  contrapose! hx
  have hz : ∇ χ x = 0 := Function.notMem_support.mp hx
  exact Function.notMem_support.mpr (by rw [hz, map_zero])

set_option maxHeartbeats 850000 in
/-- Test the smooth midpoint adjoint scalar with the square of any compact
smooth cutoff times that scalar. The localized gradient bound has constant four. -/
theorem midpoint_adjoint_scalar_caccioppoli
    (F : C^∞⟮I, poleOpen p; ℝ⟯) (β : poleOpen p → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) F β)
    (χ : C^∞⟮I, poleOpen p; ℝ⟯) (hχ : HasCompactSupport (⇑χ)) :
    (∫ x, χ x ^ 2 * (gₑ).inner x (∇ F x) (∇ F x) ∂μ) ≤
      4 * ∫ x, F x ^ 2 * (gₑ).inner x (∇ χ x) (∇ χ x) ∂μ := by
  let E := fun x => χ x ^ 2 * (gₑ).inner x (∇ F x) (∇ F x)
  let B := fun x => F x ^ 2 * (gₑ).inner x (∇ χ x) (∇ χ x)
  let T := fun x => χ x * (F x * (gₑ).inner x (∇ F x) (∇ χ x))
  let φ : C^∞⟮I, poleOpen p; ℝ⟯ := ⟨fun x => χ x ^ 2 * F x, (χ.contMDiff.pow 2).mul F.contMDiff⟩
  have hχ₂ : HasCompactSupport (fun x => χ x ^ 2) := by
    apply HasCompactSupport.of_support_subset_isCompact hχ
    intro x hx
    apply subset_tsupport
    contrapose! hx
    exact Function.notMem_support.mpr (by simp [Function.notMem_support.mp hx])
  have hφ : HasCompactSupport (⇑φ) := hχ₂.mul_right
  have hE : Integrable E μ :=
    Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
      ((χ.contMDiff.continuous.pow 2).mul (continuous_grad_inner e F F)) hχ₂.mul_right
  have hB : Integrable B μ :=
    Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
      ((F.contMDiff.continuous.pow 2).mul (continuous_grad_inner e χ χ)) (compact_grad_energy e χ hχ).mul_left
  have hT : Integrable T μ :=
    Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
      (χ.contMDiff.continuous.mul (F.contMDiff.continuous.mul (continuous_grad_inner e F χ))) hχ.mul_right
  have htest (x : poleOpen p) : (gₑ).inner x (∇ F x) (∇ φ x) = E x + 2 * T x := by
    have hφfun : (⇑φ) = (fun y : poleOpen p => χ y ^ 2 * F y) := rfl
    have hc := χ.contMDiff.mdifferentiable (by simp) x
    have hf := F.contMDiff.mdifferentiable (by simp) x
    have hmul := gradientFun_mul (I := I) (f := fun y : poleOpen p => χ y ^ 2)
      (h := ⇑F) gₑ (hc.pow 2) hf
    have hpow := gradientFun_pow (I := I) (f := ⇑χ) gₑ 1 hc
    rw [hφfun, hmul, hpow]
    simp only [E, T, map_add, map_smul, smul_eq_mul, pow_one]
    ring
  have hg := green_first_integral_inner_grad_eq_neg_integral_smul_laplacian gₑ F.contMDiff φ.contMDiff hφ
  have hlap := (midpoint_weak_adjoint_scalar_test d e F β hnull φ hφ).2
  change (∫ x, (gₑ).inner x (∇ F x) (∇ φ x) ∂μ) = -∫ x, F x * ΔG (I := I) gₑ φ x ∂μ at hg
  change (∫ x, ΔG (I := I) gₑ φ x * F x ∂μ) = 0 at hlap
  have hz : (∫ x, E x ∂μ) + 2 * ∫ x, T x ∂μ = 0 := by
    rw [← integral_const_mul, ← integral_add hE (hT.const_mul 2)]
    rw [← integral_congr_ae (Eventually.of_forall htest), hg]
    simpa only [mul_comm, neg_eq_zero] using hlap
  have hn (x : poleOpen p) : -4 * T x ≤ E x + 4 * B x := by
    have hsq := metric_inner_self_nonneg gₑ x (χ x • ∇ F x + (2 * F x) • ∇ χ x)
    simp only [map_add, _root_.add_apply, map_smul, _root_.smul_apply, smul_eq_mul,
      (gₑ).symm x (∇ χ x) (∇ F x)] at hsq
    dsimp [T,E,B]
    nlinarith [hsq]
  have hineq := integral_mono (hT.const_mul (-4)) (hE.add (hB.const_mul 4)) hn
  change (∫ x, -4 * T x ∂μ) ≤ (∫ x, E x + 4 * B x ∂μ) at hineq
  rw [integral_add hE (hB.const_mul 4), integral_const_mul, integral_const_mul] at hineq
  change (∫ x, E x ∂μ) ≤ 4 * ∫ x, B x ∂μ
  linarith only [hz, hineq]

private theorem midpoint_adjoint_scalar_mass
    (F : C^∞⟮I, poleOpen p; ℝ⟯) (β : poleOpen p → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) F β) :
    Integrable (fun x => (e.radius x)⁻¹ * F x ^ 2) μ := by
  let q := fun x => F x ^ 2 + ((d.scale x.val).conformal (e.logFactor x)).formMetric (β x) (β x)
  have hq (x : poleOpen p) : 0 ≤ q x :=
    add_nonneg (sq_nonneg _) (((d.scale x.val).conformal (e.logFactor x)).formMetric_nonneg _)
  have hLp : MemLp (weightedEndCoefficient e.radius (-(3/2 : ℝ))
      (fun x => Real.sqrt (q x))) 2 (cylindricalEndMeasure μ e.radius 0) := by
    have he : endAdjointWeight (-(3/2 : ℝ)) = -(3/2 : ℝ) := by norm_num [endAdjointWeight]
    simpa only [WeightedEndL2, poleGaugeVolume, he, q] using hnull.2.2.2.1
  have hρ : Measurable (cylindricalEndDensity e.radius) :=
    (e.smooth.continuous.measurable.pow measurable_const).ennreal_ofReal
  have hu : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  rw [memLp_two_iff_integrable_sq_norm hLp.aestronglyMeasurable, cylindricalEndMeasure,
    physicalEndMeasure, hu, Measure.restrict_univ,
    integrable_withDensity_iff_integrable_smul' hρ
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)] at hLp
  have hqint : Integrable (fun x => (e.radius x)⁻¹ * q x) μ := by
    refine hLp.congr (Eventually.of_forall fun x => ?_)
    have hp := e.positive x
    change (ENNReal.ofReal (e.radius x ^ (-4 : ℝ))).toReal *
      ‖e.radius x ^ (- -(3/2 : ℝ)) * Real.sqrt (q x)‖ ^ 2 = (e.radius x)⁻¹ * q x
    rw [ENNReal.toReal_ofReal (Real.rpow_nonneg hp.le _),
      Real.norm_of_nonneg (mul_nonneg (Real.rpow_nonneg hp.le _) (Real.sqrt_nonneg _)),
      mul_pow, Real.sq_sqrt (hq x), ← mul_assoc, pow_two, ← Real.rpow_add hp, ← Real.rpow_add hp,
      show -4 + (- -(3/2 : ℝ) + - -(3/2 : ℝ)) = -1 by norm_num, Real.rpow_neg_one]
  apply hqint.mono' (((e.smooth.continuous.inv₀ (fun x => (e.positive x).ne')).mul
    (F.contMDiff.continuous.pow 2)).aestronglyMeasurable)
  apply Eventually.of_forall
  intro x
  change ‖(e.radius x)⁻¹ * F x ^ 2‖ ≤ (e.radius x)⁻¹ * q x
  rw [Real.norm_of_nonneg (mul_nonneg (inv_nonneg.mpr (e.positive x).le) (sq_nonneg _))]
  exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right
    (((d.scale x.val).conformal (e.logFactor x)).formMetric_nonneg _)) (inv_nonneg.mpr (e.positive x).le)

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem radial_cutoff_grad_zero {R : ℝ} (hR : 0 < R) {x : poleOpen p}
    (hx : 2*R < e.radius x) : ∇ (midpointPrimalRadialCutoff e R) x = 0 := by
  have he : (⇑(midpointPrimalRadialCutoff e R)) =ᶠ[𝓝 x] fun _ => 0 := by
    filter_upwards [(e.smooth.continuous.continuousAt.preimage_mem_nhds (Ioi_mem_nhds hx))] with y hy
    exact midpointPrimalRadialCutoff_zero e hR (le_of_lt hy)
  exact gradFun_eq_zero_of_eventuallyEq_zero gₑ he

private theorem midpoint_adjoint_scalar_cutoff_error_bound
    (A : MarkedCartesianAtlas C e g) (F : C^∞⟮I, poleOpen p; ℝ⟯)
    (hM : Integrable (fun x => (e.radius x)⁻¹ * F x ^ 2) μ)
    {K R : ℝ} (_hK : 0 ≤ K) (hR : 0 < R)
    (hχ : ∀ x, midpointPrimalCutoffDerivativeLength e g (midpointPrimalRadialCutoff e R) x ≤ K/R) :
    (∫ x, F x ^ 2 * (gₑ).inner x (∇ (midpointPrimalRadialCutoff e R) x)
      (∇ (midpointPrimalRadialCutoff e R) x) ∂μ) ≤
      (2 * K^2 / R) * ∫ x, (e.radius x)⁻¹ * F x ^ 2 ∂μ := by
  let χ := midpointPrimalRadialCutoff e R
  let B := fun x => F x ^ 2 * (gₑ).inner x (∇ χ x) (∇ χ x)
  let P := fun x => (e.radius x)⁻¹ * F x ^ 2
  have hB : Integrable B μ :=
    Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
      ((F.contMDiff.continuous.pow 2).mul (continuous_grad_inner e χ χ))
      (compact_grad_energy e χ (midpointPrimalRadialCutoff_compact e A hR)).mul_left
  have hb (x : poleOpen p) : B x ≤ (2 * K^2 / R) * P x := by
    by_cases hx : 2*R < e.radius x
    · dsimp only [B]
      rw [radial_cutoff_grad_zero e hR hx, map_zero, mul_zero]
      exact mul_nonneg (by positivity) (mul_nonneg (inv_nonneg.mpr (e.positive x).le) (sq_nonneg _))
    have hc := hχ x
    change Real.sqrt ((gₑ).inner x (polePotentialSharp I gₑ (DifferentialForm.ofFunctionMap χ).exteriorDerivative x)
      (polePotentialSharp I gₑ (DifferentialForm.ofFunctionMap χ).exteriorDerivative x)) ≤ K/R at hc
    rw [polePotentialSharp_exteriorDerivative_ofFunction gₑ χ] at hc
    have hd := pow_le_pow_left₀ (Real.sqrt_nonneg _) hc 2
    rw [Real.sq_sqrt (metric_inner_self_nonneg gₑ x _)] at hd
    have hR' : e.radius x ≤ 2*R := le_of_not_gt hx
    calc
      B x ≤ F x ^ 2 * (K / R)^2 := mul_le_mul_of_nonneg_left hd (sq_nonneg _)
      _ = (e.radius x * (K/R)^2) * P x := by
        dsimp [P]
        field_simp [(e.positive x).ne']
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_right _ (mul_nonneg (inv_nonneg.mpr (e.positive x).le) (sq_nonneg _))
        exact (mul_le_mul_of_nonneg_right hR' (sq_nonneg (K/R))).trans_eq (by field_simp)
  exact (integral_mono hB (hM.const_mul _) hb).trans_eq (integral_const_mul ..)

private theorem radial_localized_energy_integrable
    (A : MarkedCartesianAtlas C e g) (F : C^∞⟮I, poleOpen p; ℝ⟯) {R : ℝ} (hR : 0 < R) :
    Integrable (fun x => midpointPrimalRadialCutoff e R x ^ 2 * (gₑ).inner x (∇ F x) (∇ F x)) μ := by
  let χ := midpointPrimalRadialCutoff e R
  apply Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
    ((χ.contMDiff.continuous.pow 2).mul (continuous_grad_inner e F F))
  apply HasCompactSupport.of_support_subset_isCompact (midpointPrimalRadialCutoff_compact e A hR)
  intro x hx
  apply subset_tsupport
  contrapose! hx
  have hz : χ x = 0 := Function.notMem_support.mp hx
  apply Function.notMem_support.mpr
  change χ x ^ 2 * (gₑ).inner x (∇ F x) (∇ F x) = 0
  rw [hz, zero_pow (by decide), zero_mul]

/-- The finite midpoint scalar mass and controlled radial cutoffs force
the gradient of the smooth adjoint scalar to vanish on the puncture. -/
theorem midpoint_adjoint_scalar_gradient_zero_of_radial_cutoff_bound
    (A : MarkedCartesianAtlas C e g)
    (F : C^∞⟮I, poleOpen p; ℝ⟯) (β : poleOpen p → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) F β) {K : ℝ} (hK : 0 ≤ K)
    (hcut : ∀ᶠ R in atTop, ∀ x, midpointPrimalCutoffDerivativeLength e g
      (midpointPrimalRadialCutoff e R) x ≤ K/R) :
    ∀ x, ∇ F x = 0 := by
  let E := fun x => (gₑ).inner x (∇ F x) (∇ F x)
  let bulk (R : ℝ) := fun x => midpointPrimalRadialCutoff e R x ^ 2 * E x
  let k := 8 * K^2 * ∫ x, (e.radius x)⁻¹ * F x ^ 2 ∂μ
  have hn (x : poleOpen p) : 0 ≤ E x := metric_inner_self_nonneg _ _ _
  have hn' (R : ℝ) (x : poleOpen p) : 0 ≤ bulk R x := mul_nonneg (sq_nonneg _) (hn x)
  have hint (R : ℝ) (hR : 0 < R) : Integrable (bulk R) μ :=
    radial_localized_energy_integrable e A F hR
  have hlim : Tendsto (fun R : ℝ => ∫ x, bulk R x ∂μ) atTop (𝓝 0) := by
    apply squeeze_zero' (Eventually.of_forall fun R => integral_nonneg (hn' R))
      (g := fun R => k * R⁻¹)
    · filter_upwards [eventually_gt_atTop (0 : ℝ), hcut] with R hR hχ
      let χ := midpointPrimalRadialCutoff e R
      have htest := midpoint_adjoint_scalar_caccioppoli d e F β hnull χ
        (midpointPrimalRadialCutoff_compact e A hR)
      have hbound := midpoint_adjoint_scalar_cutoff_error_bound e A F
        (midpoint_adjoint_scalar_mass d e F β hnull) hK hR hχ
      change (∫ x, bulk R x ∂μ) ≤ _
      exact (htest.trans (mul_le_mul_of_nonneg_left hbound (by norm_num))).trans_eq (by dsimp [k]; ring)
    · simpa using tendsto_inv_atTop_zero.const_mul k
  intro x
  let R₀ := e.radius x + 1
  have hR₀ : 0 < R₀ := by dsimp [R₀]; positivity [e.positive x]
  have hz : (∫ y, bulk R₀ y ∂μ) = 0 := by
    apply le_antisymm _ (integral_nonneg (hn' R₀))
    apply le_of_tendsto_of_tendsto tendsto_const_nhds hlim
    filter_upwards [eventually_ge_atTop (2 * R₀)] with R hR
    have hp : 0 < R := (by positivity : 0 < 2 * R₀).trans_le hR
    apply integral_mono (hint R₀ hR₀) (hint R hp)
    intro y
    by_cases hy : e.radius y ≤ 2 * R₀
    · have hone := midpointPrimalRadialCutoff_one e hp (hy.trans hR)
      change midpointPrimalRadialCutoff e R₀ y ^ 2 * E y ≤ midpointPrimalRadialCutoff e R y ^ 2 * E y
      rw [hone]
      apply mul_le_mul_of_nonneg_right _ (hn y)
      exact pow_le_pow_left₀ (Real.smoothTransition.nonneg _) (Real.smoothTransition.le_one _) 2
    · change midpointPrimalRadialCutoff e R₀ y ^ 2 * E y ≤ bulk R y
      rw [midpointPrimalRadialCutoff_zero e hR₀ (le_of_not_ge hy), zero_pow (by decide), zero_mul]
      exact hn' R y
  let : (μ).IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure _
  have hb : bulk R₀ = 0 := Measure.eq_of_ae_eq
    ((integral_eq_zero_iff_of_nonneg_ae (Eventually.of_forall (hn' R₀)) (hint R₀ hR₀)).mp hz)
    (((midpointPrimalRadialCutoff e R₀).contMDiff.continuous.pow 2).mul (continuous_grad_inner e F F))
    continuous_zero
  have hx : midpointPrimalRadialCutoff e R₀ x ^ 2 * E x = 0 := congrFun hb x
  rw [midpointPrimalRadialCutoff_one e hR₀ (by dsimp [R₀]; linarith), one_pow, one_mul] at hx
  by_contra hnzero
  exact ((gₑ).pos x _ hnzero).ne' hx

variable [T2Space (TangentBundle I M)] [CompactSpace M]

private theorem midpoint_weight_lintegral_top
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v) :
    (∫⁻ x, ENNReal.ofReal ((e.radius x)⁻¹) ∂μ) = ⊤ := by
  obtain ⟨R, η, hR, _, hchange⟩ := MarkedEndRadius.physicalCylinderIntegral C e g F₀ hn ho
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F₀ hn ho 0 0
  obtain ⟨L, hL⟩ := eventually_atTop.mp (eventually_comap.mp hρ)
  let Z := max 0 (max (Real.log R) (Real.log (max 1 L)))
  let T := η '' {x : PoleModel | R < ‖x‖}
  have hconv (x : poleOpen p) :
      ENNReal.ofReal ((e.radius x ^ 4)⁻¹) * ENNReal.ofReal (e.radius x ^ (3 : ℝ)) * 1 =
        ENNReal.ofReal ((e.radius x)⁻¹) := by
    rw [mul_one, ← ENNReal.ofReal_mul (by positivity), show (3 : ℝ) = (3 : ℕ) by norm_num,
      Real.rpow_natCast]
    congr 1
    field_simp [(e.positive x).ne']
  have htail := hchange (3 : ℝ) (fun _ => 1) measurable_const
  simp only [hconv, mul_one] at htail
  let H := fun (θ : sphere (0 : PoleModel) 1) (z : ℝ) =>
    ENNReal.ofReal (Real.exp (3*z)) *
      ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C (Real.exp z • (θ : PoleModel))))
  have hlong (θ : sphere (0 : PoleModel) 1) :
      (∫⁻ z in Ioi (Real.log R), H θ z) = ⊤ := by
    apply top_unique
    have hz0 : 0 ≤ Z := le_max_left ..
    have hzR : Real.log R ≤ Z := (le_max_left ..).trans (le_max_right ..)
    have hzL : Real.log (max 1 L) ≤ Z := (le_max_right ..).trans (le_max_right ..)
    have hcomp (z : ℝ) (hz : z ∈ Ioi Z) : ENNReal.ofReal (1/2) ≤ H θ z := by
      let x := Real.exp z • (θ : PoleModel)
      have hnorm : ‖x‖ = Real.exp z := by
        simp [x, norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos _)]
      have hLx : L ≤ ‖x‖ := by
        rw [hnorm]
        apply (le_max_right ..).trans
        exact (Real.log_le_iff_le_exp (by positivity : 0 < max 1 L)).mp (hzL.trans hz.le)
      have hρx := (hL ‖x‖ hLx x rfl).1
      have he : 1 ≤ Real.exp (3*z) := Real.one_le_exp (mul_nonneg (by norm_num) (hz0.trans hz.le))
      change _ ≤ ENNReal.ofReal (Real.exp (3*z)) * ENNReal.ofReal _
      simpa using mul_le_mul' (ENNReal.ofReal_le_ofReal he) (ENNReal.ofReal_le_ofReal hρx)
    calc
      ⊤ = ∫⁻ z in Ioi Z, ENNReal.ofReal (1/2) ∂(volume : Measure ℝ) := by
        rw [lintegral_const, Measure.restrict_apply_univ, Real.volume_Ioi]
        apply (ENNReal.mul_top _).symm
        norm_num
      _ ≤ ∫⁻ z in Ioi Z, H θ z :=
        lintegral_mono_ae ((ae_restrict_mem measurableSet_Ioi).mono hcomp)
      _ ≤ _ := lintegral_mono_set (Ioi_subset_Ioi hzR)
  have htop : (∫⁻ x in T, ENNReal.ofReal ((e.radius x)⁻¹) ∂μ) = ⊤ := by
    change (∫⁻ x in T, ENNReal.ofReal ((e.radius x)⁻¹) ∂μ) =
      (∫⁻ θ, ∫⁻ z in Ioi (Real.log R), H θ z ∂volume ∂(volume : Measure PoleModel).toSphere) at htail
    rw [htail]
    simp_rw [hlong]
    rw [lintegral_const]
    have hnz : (volume : Measure PoleModel).toSphere univ ≠ 0 := by
      intro hz
      exact Measure.toSphere_ne_zero _ (Measure.measure_univ_eq_zero.mp hz)
    exact ENNReal.top_mul hnz
  apply top_unique
  exact htop ▸ lintegral_mono' Measure.restrict_le_self (fun _ => le_rfl)

private theorem midpoint_constant_zero_of_mass
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    {c : ℝ} (hc : Integrable (fun x => (e.radius x)⁻¹ * c^2) μ) : c = 0 := by
  by_contra hne
  have hc' : Integrable (fun x => (e.radius x)⁻¹) μ := by
    apply (hc.const_mul (c^2)⁻¹).congr
    exact Eventually.of_forall fun x => by field_simp [hne]
  have hf := hc'.hasFiniteIntegral
  change (∫⁻ x, ‖(e.radius x)⁻¹‖ₑ ∂μ) < ⊤ at hf
  have he (x : poleOpen p) : ‖(e.radius x)⁻¹‖ₑ = ENNReal.ofReal ((e.radius x)⁻¹) := by
    rw [Real.enorm_eq_ofReal_abs, abs_of_nonneg (inv_nonneg.mpr (e.positive x).le)]
  simp_rw [he, midpoint_weight_lintegral_top e F₀ hn ho, lt_self_iff_false] at hf

/-- The smooth scalar slot of the physical midpoint adjoint null vanishes
on the original puncture by weighted energy and the actual cylindrical volume. -/
theorem midpoint_adjoint_scalar_zero_of_weighted_energy [PreconnectedSpace (poleOpen p)]
    (A : MarkedCartesianAtlas C e g)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (F : C^∞⟮I, poleOpen p; ℝ⟯) (β : poleOpen p → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) F β) :
    ∀ x, F x = 0 := by
  obtain ⟨K,hK,hχ⟩ := exists_midpoint_primal_radial_cutoff_bound e A F₀ hn ho
  have hg := midpoint_adjoint_scalar_gradient_zero_of_radial_cutoff_bound d e A F β hnull hK
    ((eventually_gt_atTop 0).mono fun R hR => hχ R hR)
  have hl : IsLocallyConstant (⇑F) := by
    apply isLocallyConstant_of_mfderiv_eq_zero (I := I) (F.contMDiff.mdifferentiable (by simp))
    intro x
    ext v
    have hv := inner_gradientFun gₑ F x v
    rw [hg x, map_zero, zero_apply, mvfderiv_real_eq_mfderiv] at hv
    exact hv.symm
  obtain ⟨c,hc⟩ := hl.exists_eq_const
  have hmass := midpoint_adjoint_scalar_mass d e F β hnull
  have hint : Integrable (fun x => (e.radius x)⁻¹ * c^2) μ :=
    hmass.congr (Eventually.of_forall fun x => by
      change (e.radius x)⁻¹ * F x ^ 2 = (e.radius x)⁻¹ * c ^ 2
      rw [show F x = c from congrFun hc x])
  rw [midpoint_constant_zero_of_mass e F₀ hn ho hint] at hc
  exact congrFun hc

end SmoothPoincare.MasterTwo
