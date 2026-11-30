import SmoothPoincare.MasterTwo.WeightedMidpointGeometry
import SmoothPoincare.MasterTwo.WeightedCylinderEnergy
import SmoothPoincare.MasterTwo.WeightedPartitionCover
import DifferentialGeometry.Geometry.Metric.PointwiseInner.Bounds
import DifferentialGeometry.Geometry.Metric.Sphere.Polar.Basic

/-! # Midpoint annular mass and primitive oscillation

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a1b7e40846bdc36cdfca3a49886a755389. Actual model and effort unavailable.
The annular sup/L² estimate for the homogeneous physical operator is an analytic input.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Filter Set
open scoped Manifold ContDiff Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {g : SmoothRiemannianMetric I M} [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

/-- Physical squared length of the actual one-form. -/
def midpointOneFormSquare (a : DifferentialForm I (poleOpen p) 1) (q : poleOpen p) : ℝ :=
  let v := polePotentialSharp I hₑ a q
  (hₑ).inner q v v

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
theorem midpointOneFormSquare_nonneg (a : DifferentialForm I (poleOpen p) 1) (q : poleOpen p) :
    0 ≤ midpointOneFormSquare (e := e) (g := g) a q :=
  metric_inner_self_nonneg _ _ _

omit [I.Boundaryless] in
/-- The value part of the completed midpoint norm has physical density
`|a|ₕ²/r` against the original puncture's Riemannian volume. -/
theorem midpoint_marked_value_mass_integrable
    (a : DifferentialForm I (poleOpen p) 1)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a) :
    Integrable (fun q => midpointOneFormSquare (e := e) (g := g) a q / e.radius q) μ := by
  let E := midpointOneFormSquare (e := e) (g := g) a
  have hρ : Measurable (cylindricalEndDensity e.radius) :=
    (e.smooth.continuous.measurable.pow measurable_const).ennreal_ofReal
  have hu : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  have hA : WeightedEndL2 μ e.radius 0 (-(3/2)) (fun q => Real.sqrt (E q)) := hfinite.1
  unfold WeightedEndL2 at hA
  rw [memLp_two_iff_integrable_sq_norm hA.aestronglyMeasurable, cylindricalEndMeasure,
    physicalEndMeasure, hu, Measure.restrict_univ,
    integrable_withDensity_iff_integrable_smul' hρ
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)] at hA
  refine hA.congr (Eventually.of_forall fun q => ?_)
  have hr := e.positive q
  change (ENNReal.ofReal (e.radius q ^ (-4 : ℝ))).toReal *
    ‖e.radius q ^ (- -(3/2 : ℝ)) * Real.sqrt (E q)‖ ^ 2 = E q / e.radius q
  rw [ENNReal.toReal_ofReal (Real.rpow_nonneg hr.le _),
    Real.norm_of_nonneg (mul_nonneg (Real.rpow_nonneg hr.le _) (Real.sqrt_nonneg _)),
    mul_pow, Real.sq_sqrt (midpointOneFormSquare_nonneg a q), ← mul_assoc, pow_two,
    ← Real.rpow_add hr, ← Real.rpow_add hr, show -4 + (- -(3/2 : ℝ) + - -(3/2 : ℝ)) = -1 by norm_num,
    Real.rpow_neg_one, div_eq_mul_inv, mul_comm]

namespace MarkedCartesianAtlas

variable (A : MarkedCartesianAtlas C e g)

/-- The larger annulus enters through the actual Cartesian parametrization. -/
def midpointOuterAnnulus (R : ℝ) : Set (poleOpen p) :=
  A.param '' {x | R / 2 < ‖x‖ ∧ ‖x‖ < 4 * R}

/-- Its squared (L^2) mass expressed in the dilated scale. The fourth-power
factor comes from dilating the four Cartesian coordinates. -/
def midpointRescaledMass (a : DifferentialForm I (poleOpen p) 1) (R : ℝ) : ℝ :=
  (∫ q in A.midpointOuterAnnulus R, midpointOneFormSquare (e := e) (g := g) a q ∂μ) /
    R ^ (4 : ℕ)

/-- Analytic estimate for the homogeneous first-order system on the fixed
annulus (1<|u|<2) inside (1/2<|u|<4), using the actual physical norms and volume.
Constants are uniform in the dilation parameter. -/
def HasMidpointAnnularEstimate (a : DifferentialForm I (poleOpen p) 1) : Prop :=
  ∃ (L K : ℝ), 2 * A.R < L ∧ 0 ≤ K ∧
    ∀ R ≥ L, ∀ x : PoleModel, R < ‖x‖ → ‖x‖ < 2 * R →
      Real.sqrt (midpointOneFormSquare (e := e) (g := g) a (A.param x)) ≤
        K * Real.sqrt (A.midpointRescaledMass a R)

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
theorem midpointOuterAnnulus_isOpen {R : ℝ} (hR : 2 * A.R < R) :
    IsOpen (A.midpointOuterAnnulus R) := by
  let S := {x : PoleModel | R / 2 < ‖x‖ ∧ ‖x‖ < 4 * R}
  have hS : IsOpen S :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  have hsrc : S ⊆ A.param.source := fun x hx =>
    A.source_mem x ((show A.R < R / 2 by linarith).trans hx.1)
  change IsOpen (A.param '' S)
  rw [show A.param '' S = A.param.target ∩ A.param.symm ⁻¹' S by
    ext q
    constructor
    · rintro ⟨x,hx,rfl⟩
      exact ⟨A.param.map_source (hsrc hx), by simpa [A.param.left_inv (hsrc hx)] using hx⟩
    · rintro ⟨hq,hqx⟩
      exact ⟨A.param.symm q,hqx,A.param.right_inv hq⟩]
  exact A.param.symm.contMDiffOn.continuousOn.isOpen_inter_preimage A.param.open_target hS

omit [I.Boundaryless] in
/-- The unweighted annular mass is bounded by (4R) times the total
physical midpoint value mass. This also proves integrability on that annulus. -/
theorem midpoint_annular_mass_bound (a : DifferentialForm I (poleOpen p) 1) {R : ℝ}
    (hR : 2 * A.R < R)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a) :
    IntegrableOn (midpointOneFormSquare (e := e) (g := g) a) (A.midpointOuterAnnulus R) μ ∧
    (∫ q in A.midpointOuterAnnulus R, midpointOneFormSquare (e := e) (g := g) a q ∂μ) ≤
      4 * R * ∫ q, midpointOneFormSquare (e := e) (g := g) a q / e.radius q ∂μ := by
  let E := midpointOneFormSquare (e := e) (g := g) a
  let m := fun q => E q / e.radius q
  have hE (q : poleOpen p) : 0 ≤ E q := midpointOneFormSquare_nonneg a q
  have hm (q : poleOpen p) : 0 ≤ m q := div_nonneg (hE q) (e.positive q).le
  have hmass : Integrable m μ := midpoint_marked_value_mass_integrable a hfinite
  have hS := (A.midpointOuterAnnulus_isOpen hR).measurableSet
  have hR0 : 0 < R := by linarith [A.positive]
  have hbound : ∀ q ∈ A.midpointOuterAnnulus R, E q ≤ 4 * R * m q := by
    rintro q ⟨x,hx,rfl⟩
    have hx' : A.R < ‖x‖ := (show A.R < R / 2 by linarith).trans hx.1
    have hrad : e.radius (A.param x) ≤ 4 * R := (A.radius_eq x hx').trans_le hx.2.le
    dsimp only [m]
    rw [← mul_div_assoc, le_div_iff₀ (e.positive _)]
    rw [mul_comm (E _) (e.radius _)]
    exact mul_le_mul_of_nonneg_right hrad (hE _)
  have hbound' : ∀ᵐ q ∂(μ).restrict (A.midpointOuterAnnulus R), E q ≤ 4 * R * m q :=
    (ae_restrict_iff' hS).mpr (Eventually.of_forall hbound)
  have hcont : Continuous E := by
    let v : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
      ⟨polePotentialSharp I hₑ a, contMDiff_polePotentialSharp I hₑ a⟩
    exact TangentBundle.continuous_g_inner_of_smooth_sections hₑ v v
  have hscaled := hmass.const_mul (4 * R)
  have hI : IntegrableOn E (A.midpointOuterAnnulus R) μ :=
    hscaled.restrict.mono' hcont.aestronglyMeasurable
      (hbound'.mono fun q hq => (Real.norm_of_nonneg (hE q)).symm ▸ hq)
  refine ⟨hI, ?_⟩
  calc
    (∫ q in A.midpointOuterAnnulus R, E q ∂μ)
      ≤ ∫ q in A.midpointOuterAnnulus R, 4 * R * m q ∂μ :=
        integral_mono_ae hI hscaled.restrict hbound'
    _ ≤ ∫ q, 4 * R * m q ∂μ :=
      integral_mono_measure Measure.restrict_le_self
        (Eventually.of_forall fun q => mul_nonneg (by positivity) (hm q)) hscaled
    _ = 4 * R * ∫ q, m q ∂μ := integral_const_mul _ _

omit [I.Boundaryless] in
/-- A scale-independent annular sup/L² estimate gives the pointwise
(r^{-3/2}) bound on a full exterior, with a single constant. -/
theorem midpoint_pointwise_decay_of_annularEstimate (a : DifferentialForm I (poleOpen p) 1)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a)
    (hest : A.HasMidpointAnnularEstimate a) :
    ∃ L K : ℝ, A.R < L ∧ 0 ≤ K ∧ ∀ x : PoleModel, L ≤ ‖x‖ →
      Real.sqrt (midpointOneFormSquare (e := e) (g := g) a (A.param x)) ≤
        K * ‖x‖ ^ (-(3/2) : ℝ) := by
  obtain ⟨L,K,hL,hK,hest⟩ := hest
  let m : ℝ := ∫ q, midpointOneFormSquare (e := e) (g := g) a q / e.radius q ∂μ
  have hm : 0 ≤ m := integral_nonneg fun q =>
    div_nonneg (midpointOneFormSquare_nonneg a q) (e.positive q).le
  refine ⟨4 * L / 3, K * (Real.sqrt (4 * m) * (3/4 : ℝ) ^ (-(3/2) : ℝ)),
    by linarith [A.positive], by positivity, fun x hx => ?_⟩
  let R := (3/4 : ℝ) * ‖x‖
  have hR : L ≤ R := by dsimp [R]; linarith
  have hR' : 2 * A.R < R := hL.trans_le hR
  have hR0 : 0 < R := by linarith [A.positive]
  have hx0 : 0 < ‖x‖ := by linarith [A.positive]
  have hI := (A.midpoint_annular_mass_bound a hR' hfinite).2
  have he := hest R hR x (by dsimp [R]; linarith) (by dsimp [R]; linarith)
  have hM : A.midpointRescaledMass a R ≤ (4*m) * R ^ (-3 : ℝ) := by
    unfold midpointRescaledMass
    calc
      _ ≤ (4 * R * m) / R ^ (4 : ℕ) := div_le_div_of_nonneg_right hI (by positivity)
      _ = _ := by
        norm_num [Real.rpow_neg hR0.le]
        field_simp
  have hroot : Real.sqrt ((4*m) * R ^ (-3 : ℝ)) =
      Real.sqrt (4*m) * R ^ (-(3/2) : ℝ) := by
    rw [Real.sqrt_mul (by positivity : 0 ≤ 4*m), Real.sqrt_eq_rpow (R ^ (-3 : ℝ)),
      ← Real.rpow_mul hR0.le]
    norm_num
  refine he.trans ((mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hM) hK).trans_eq ?_)
  rw [hroot, show R = (3/4 : ℝ) * ‖x‖ from rfl, Real.mul_rpow (by norm_num) hx0.le]
  ring

end MarkedCartesianAtlas

private def midpointBaseDirection : MarkedCrossSection :=
  ⟨EuclideanSpace.single (0 : Fin 4) (1 : ℝ), by simp⟩

private theorem crossSection_norm (θ : MarkedCrossSection) : ‖(θ : PoleModel)‖ = 1 := by
  exact mem_sphere_zero_iff_norm.mp θ.property

/-- A fixed great-circle arc from the base direction, including the antipodal
direction. Its Cartesian derivative is uniformly bounded on the unit interval. -/
private theorem exists_midpoint_angular_path (θ : MarkedCrossSection) :
    ∃ γ : ℝ → PoleModel, ContDiff ℝ ∞ γ ∧ (∀ t, ‖γ t‖ = 1) ∧
      γ 0 = (midpointBaseDirection : PoleModel) ∧ γ 1 = (θ : PoleModel) ∧
      ∀ t, ‖deriv γ t‖ ≤ 2 * Real.pi := by
  let P := (midpointBaseDirection : PoleModel)
  have hP : ‖P‖ = 1 := crossSection_norm _
  by_cases hsame : (θ : PoleModel) = P
  · refine ⟨fun _ => P, contDiff_const, fun _ => hP, rfl, hsame.symm, fun t => ?_⟩
    simp [Real.pi_pos.le]
  have hdata : ∃ (L : ℝ) (v : PoleModel), 0 ≤ L ∧ L ≤ Real.pi ∧ ‖v‖ = 1 ∧
      inner ℝ P v = 0 ∧ Geometry.spherePolar P (L,v) = (θ : PoleModel) := by
    by_cases hanti : (θ : PoleModel) = -P
    · let v : PoleModel := EuclideanSpace.single (1 : Fin 4) (1 : ℝ)
      refine ⟨Real.pi, v, Real.pi_pos.le, le_rfl, by simp [v], ?_, ?_⟩
      · simp [P, midpointBaseDirection, v, EuclideanSpace.inner_single_left]
      · simp [Geometry.spherePolar, hanti]
    · obtain ⟨hL,hperp,hv,hend⟩ := Geometry.polar_decomp hP (crossSection_norm θ) hsame hanti
      exact ⟨_, _, hL.1.le, hL.2.le, hv, hperp, hend⟩
  obtain ⟨L,v,hL,hπ,hv,hperp,hend⟩ := hdata
  let γ := fun t : ℝ => Real.cos (L*t) • P + Real.sin (L*t) • v
  refine ⟨γ, by dsimp [γ]; fun_prop, fun t => ?_, by simp [γ, P], ?_, fun t => ?_⟩
  · have hs : ‖γ t‖ ^ 2 = 1 := by
      dsimp [γ]
      rw [norm_add_sq_real, real_inner_smul_left, real_inner_smul_right, hperp]
      simpa only [norm_smul, hP, hv, mul_one, Real.norm_eq_abs, sq_abs, mul_zero, add_zero]
        using Real.cos_sq_add_sin_sq (L*t)
    nlinarith only [hs, norm_nonneg (γ t), sq_nonneg (‖γ t‖ - 1)]
  · simpa [γ, Geometry.spherePolar] using hend
  · have hlin : HasDerivAt (fun s : ℝ => L*s) L t := by
      simpa using (hasDerivAt_id t).const_mul L
    have hd := ((hlin.cos.smul_const P).add (hlin.sin.smul_const v)).deriv
    change deriv γ t = _ at hd
    rw [hd]
    calc
      _ ≤ ‖(-Real.sin (L*t) * L) • P‖ + ‖(Real.cos (L*t) * L) • v‖ :=
        norm_add_le _ _
      _ ≤ (1 : ℝ) * L + 1 * L := by
        simp only [norm_smul, Real.norm_eq_abs, abs_mul, abs_neg, abs_of_nonneg hL, hP, hv, mul_one]
        exact add_le_add (mul_le_mul_of_nonneg_right (Real.abs_sin_le_one _) hL)
          (mul_le_mul_of_nonneg_right (Real.abs_cos_le_one _) hL)
      _ ≤ 2 * Real.pi := by linarith

namespace MarkedCartesianAtlas

variable (A : MarkedCartesianAtlas C e g)

omit [SigmaCompactSpace (poleOpen p)] in
/-- The end metric of a pushed-forward Cartesian velocity is uniformly
bounded by twice its Cartesian squared speed on a common exterior. -/
private theorem exists_midpoint_velocity_bound [T2Space (TangentBundle I M)]
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v) :
    ∃ L : ℝ, A.R < L ∧ ∀ x : PoleModel, L ≤ ‖x‖ → ∀ v : PoleModel,
      let T := mfderiv 𝓘(ℝ, PoleModel) I A.param x
      (hₑ).inner (A.param x) (T v) (T v) ≤ 2 * ‖v‖ ^ 2 := by
  let G := invertedCartesianGram g C
  obtain ⟨K, _, he⟩ := invertedCartesianGram_bounds g C F₀ hn ho
  have hG : Tendsto G poleCoordinateInfinity (𝓝 flatCartesianGram) := by
    rw [← tendsto_sub_nhds_zero_iff, tendsto_zero_iff_norm_tendsto_zero]
    apply squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) (he.mono fun _ h => h.1)
    have ht : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_comap
    simpa using (ht.pow 2).const_mul K
  have hcoord (i j : Fin 4) :
      Tendsto (fun x => G x i j) poleCoordinateInfinity (𝓝 (if i=j then 1 else 0)) := by
    have hc : Continuous (fun Q : PoleCartesianGram => Q i j) :=
      (continuous_apply j).comp (continuous_apply i)
    simpa [flatCartesianGram, Function.comp_def] using hc.continuousAt.tendsto.comp hG
  obtain ⟨L,hL⟩ := eventually_atTop.mp
    (eventually_comap.mp (cartesianNearIdentityContraction G hcoord))
  refine ⟨max (A.R+1) L, (lt_add_one _).trans_le (le_max_left ..), ?_⟩
  intro x hx v T
  have hxA : A.R < ‖x‖ := ((lt_add_one _).trans_le (le_max_left ..)).trans_le hx
  have hv : v = ∑ j : Fin 4, v j • EuclideanSpace.single j 1 := by
    simpa only [EuclideanSpace.basisFun_repr, EuclideanSpace.basisFun_apply]
      using ((EuclideanSpace.basisFun (Fin 4) ℝ).sum_repr v).symm
  have heq : (hₑ).inner (A.param x) (T v) (T v) = cartesianContraction (G x) (fun i => v i) := by
    have hTv : T v = ∑ i : Fin 4, v i • T (EuclideanSpace.single i 1) := by
      conv_lhs => rw [hv]
      exact (map_sum T _ _).trans (Finset.sum_congr rfl fun j _ => map_smul T _ _)
    rw [hTv]
    simp only [map_sum, map_smul, _root_.sum_apply, _root_.smul_apply, smul_eq_mul,
      Finset.mul_sum]
    unfold cartesianContraction
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    have hslot : (hₑ).inner (A.param x) (T (EuclideanSpace.single j 1))
        (T (EuclideanSpace.single i 1)) = G x i j := by
      exact ((hₑ).symm (A.param x) _ _).trans (A.gram x hxA i j)
    rw [hslot]
    ring
  rw [heq, EuclideanSpace.real_norm_sq_eq]
  exact (hL ‖x‖ ((le_max_right ..).trans hx) x rfl (fun i => v i)).2

omit [SigmaCompactSpace (poleOpen p)] in
private theorem midpoint_primitive_chartDerivative
    (F : C^∞⟮I, poleOpen p; ℝ⟯) (a : DifferentialForm I (poleOpen p) 1)
    (ha : (DifferentialForm.ofFunctionMap F).exteriorDerivative = a)
    {x : PoleModel} (hx : A.R < ‖x‖) (v : PoleModel) :
    HasFDerivAt (F ∘ A.param) (fderiv ℝ (F ∘ A.param) x) x ∧
      fderiv ℝ (F ∘ A.param) x v =
        (hₑ).inner (A.param x) (polePotentialSharp I hₑ a (A.param x))
          (mfderiv 𝓘(ℝ, PoleModel) I A.param x v) := by
  have hA := A.param.contMDiffOn.contMDiffAt (A.param.open_source.mem_nhds (A.source_mem x hx))
  have hF := F.contMDiff.contMDiffAt (x := A.param x)
  refine ⟨((hF.comp x hA).contDiffAt.differentiableAt (by simp)).hasFDerivAt, ?_⟩
  have hd := mfderiv_comp_apply x (hF.mdifferentiableAt (by simp)) (hA.mdifferentiableAt (by simp)) v
  rw [mfderiv_eq_fderiv] at hd
  rw [← ha, polePotentialSharp_exteriorDerivative_ofFunction, inner_gradientFun,
    mvfderiv_real_eq_mfderiv]
  exact hd

/-- Integrate the actual primitive along rays and the fixed great-circle
arcs. The output is precisely the radial and angular hypothesis for
`midpoint_primal_kernel_of_regularity_and_primitive`. -/
theorem midpoint_primitive_oscillation_of_annularEstimate [T2Space (TangentBundle I M)]
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (a : DifferentialForm I (poleOpen p) 1) (F : C^∞⟮I, poleOpen p; ℝ⟯)
    (hfinite : HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a)
    (ha : (DifferentialForm.ofFunctionMap F).exteriorDerivative = a)
    (hest : A.HasMidpointAnnularEstimate a) :
    ∃ (θ₀ : MarkedCrossSection) (R B D : ℝ),
      (∀ r ≥ R, ∀ t ≥ r, dist (F (A.param (t • (θ₀ : PoleModel))))
        (F (A.param (r • (θ₀ : PoleModel)))) ≤ B * r ^ (-(1/2) : ℝ)) ∧
      ∀ r ≥ R, ∀ θ : MarkedCrossSection, dist (F (A.param (r • (θ : PoleModel))))
        (F (A.param (r • (θ₀ : PoleModel)))) ≤ D * r ^ (-(1/2) : ℝ) := by
  obtain ⟨L,K,hL,hK,hdecay⟩ := A.midpoint_pointwise_decay_of_annularEstimate a hfinite hest
  obtain ⟨S,_,hs⟩ := A.exists_midpoint_velocity_bound F₀ hn ho
  let R := max L S
  have hR : A.R < R := hL.trans_le (le_max_left ..)
  have hb {x : PoleModel} (hx : R ≤ ‖x‖) (v : PoleModel) :
      ‖fderiv ℝ (F ∘ A.param) x v‖ ≤ (Real.sqrt 2 * K) * ‖x‖ ^ (-(3/2) : ℝ) * ‖v‖ := by
    rw [A.midpoint_primitive_chartDerivative F a ha (hR.trans_le hx) v |>.2, Real.norm_eq_abs]
    apply (SmoothRiemannianMetric.abs_metric_inner_le_sqrt_metric_quadratic _ _ _ _).trans
    have hv := Real.sqrt_le_sqrt (hs x ((le_max_right ..).trans hx) v)
    rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2), Real.sqrt_sq (norm_nonneg _)] at hv
    have hd := hdecay x ((le_max_left ..).trans hx)
    change Real.sqrt (midpointOneFormSquare (e := e) (g := g) a (A.param x)) ≤ _ at hd
    exact (mul_le_mul hd hv (Real.sqrt_nonneg _) (by positivity)).trans_eq (by ring)
  let U := Real.sqrt 2 * K
  have hU : 0 ≤ U := by dsimp [U]; positivity
  let θ₀ := midpointBaseDirection
  refine ⟨θ₀,R,2*U,U*(2*Real.pi),?_,?_⟩
  · intro r hr t hrt
    let γ := fun s : ℝ => s • (θ₀ : PoleModel)
    have hγ {s : ℝ} (hs : R ≤ s) : ‖γ s‖ = s := by
      rw [norm_smul, crossSection_norm, mul_one]
      exact Real.norm_of_nonneg (A.positive.le.trans (hR.le.trans hs))
    have hd {s : ℝ} (hs : R ≤ s) :
        HasDerivAt ((F ∘ A.param) ∘ γ)
          (fderiv ℝ (F ∘ A.param) (γ s) (θ₀ : PoleModel)) s := by
      have hxs : A.R < ‖γ s‖ := by rw [hγ hs]; exact hR.trans_le hs
      apply (A.midpoint_primitive_chartDerivative F a ha hxs (θ₀ : PoleModel)).1.comp_hasDerivAt
      simpa [γ] using (hasDerivAt_id s).smul_const (θ₀ : PoleModel)
    apply midpoint_radial_oscillation (A.positive.trans hR) hU hr hrt
    · exact fun s hs => (hd hs).differentiableAt
    · intro s hs
      change ‖deriv ((F ∘ A.param) ∘ γ) s‖ ≤ _
      rw [(hd hs).deriv]
      simpa [hγ hs, crossSection_norm, U] using
        hb (x := γ s) (by rwa [hγ hs]) (θ₀ : PoleModel)
  · intro r hr θ
    obtain ⟨γ,hγ,hnorm,hstart,hend,hspeed⟩ := exists_midpoint_angular_path θ
    have hr0 : 0 < r := A.positive.trans (hR.trans_le hr)
    let η := fun t : ℝ => r • γ t
    have hη (t : ℝ) : ‖η t‖ = r := by
      rw [norm_smul, hnorm, mul_one, Real.norm_of_nonneg hr0.le]
    let f := (F ∘ A.param) ∘ η
    have hd (t : ℝ) : HasDerivAt f
        (fderiv ℝ (F ∘ A.param) (η t) (r • deriv γ t)) t := by
      have ht : A.R < ‖η t‖ := by rw [hη]; exact hR.trans_le hr
      apply (A.midpoint_primitive_chartDerivative F a ha ht (r • deriv γ t)).1.comp_hasDerivAt
      exact ((hγ.differentiable (by simp) t).hasDerivAt).const_smul r
    have hbound (t : ℝ) : ‖deriv f t‖ ≤ U * (2 * Real.pi) * r ^ (-(1/2) : ℝ) := by
      rw [(hd t).deriv]
      refine (hb (x := η t) (by rwa [hη]) (r • deriv γ t)).trans ?_
      rw [hη, norm_smul, Real.norm_of_nonneg hr0.le]
      calc
        _ ≤ U * r ^ (-(3/2) : ℝ) * (r * (2 * Real.pi)) := by
          gcongr
          exact hspeed t
        _ = _ := by
          rw [show (-(1/2) : ℝ) = -(3/2) + 1 by norm_num, Real.rpow_add hr0, Real.rpow_one]
          ring
    have hp := midpoint_angular_oscillation r (U * (2 * Real.pi))
      (fun t _ => (hd t).continuousAt.continuousWithinAt)
      (fun t _ => (hd t).differentiableAt.differentiableWithinAt)
      (fun t _ => hbound t)
    simpa [f, Function.comp_def, η, hstart, hend, θ₀] using hp

end MarkedCartesianAtlas
end SmoothPoincare.MasterTwo
