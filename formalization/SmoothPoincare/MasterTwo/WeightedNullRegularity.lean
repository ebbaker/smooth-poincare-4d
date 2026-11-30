import SmoothPoincare.MasterTwo.WeightedAtlasApplication
import Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff

/-! # From regular representatives to physical weighted nulls

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602547e459b0f671792466ac364995da1868 and the reviewed atlas and Green identity.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Operator DifferentialGeometry.Geometry.Metric
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Integral.DivergenceTheorem
  MeasureTheory Filter Set
open scoped Bundle Manifold ContDiff Topology ENNReal RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "∇ₑ" => leviCivitaConnectionOfMetric (I := I) hₑ
local notation "ι(" δ ")" => integratedTestInclusion (poleGaugePotentialPairing I e g δ) μ

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem jetDistance_sq_smooth (δ : ℝ) (a b : DifferentialForm I X 1) (x : X) :
    markedJetDistance g e δ x (polePotentialSharp I hₑ b x) (polePotentialSharp I hₑ a x)
        (∇ₑ (polePotentialSharp I hₑ b) x) (∇ₑ (polePotentialSharp I hₑ a) x) ^ 2 =
      poleGaugeSobolevIntegrand I e g δ b b x -
        2 * poleGaugeSobolevIntegrand I e g δ b a x + poleGaugeSobolevIntegrand I e g δ a a x := by
  have hw (t : ℝ) : e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-t)) ^ 2 =
      e.radius x ^ (-2 * t - 4) := by
    rw [pow_two, ← Real.rpow_add (e.positive x), ← Real.rpow_add (e.positive x)]
    congr 1
    ring
  have hi (u v : TangentSpace I x) : (hₑ).inner x (u - v) (u - v) =
      (hₑ).inner x u u - 2 * (hₑ).inner x u v + (hₑ).inner x v v := by
    simp only [map_sub, _root_.sub_apply]
    rw [(hₑ).symm x v u]
    ring
  rw [markedJetDistance_sq]
  unfold poleGaugeSobolevIntegrand
  simp only [hw, _root_.sub_apply, hi, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, ← Finset.mul_sum]
  rw [show -2 * (δ - 1) - 4 = -2 * δ - 2 by ring]
  ring

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- Raising the zero potential gives the zero physical section. -/
theorem markedPolePotentialSharp_zero : polePotentialSharp I hₑ (0 : DifferentialForm I X 1) = 0 := by
  funext x
  unfold polePotentialSharp metricSharp
  change (metricFlatMap hₑ x).symm ((ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)).symm (0 : TangentSpace I x [⋀^Fin 1]→L[ℝ] ℝ)).toLinearMap = _
  rw [map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero]
  rfl

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem covariant_zero (x : X) : ∇ₑ (0 : (y : X) → TangentSpace I y) x = 0 := by
  simpa using ∇ₑ.isCovariantDerivativeOnUniv.smul_const (0 : ℝ)
    ((contMDiff_polePotentialSharp I hₑ (0 : DifferentialForm I X 1) x).mdifferentiableAt (by simp))

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem integrand_zero_left (δ : ℝ) (a : DifferentialForm I X 1) (x : X) :
    poleGaugeSobolevIntegrand I e g δ 0 a x = 0 := by
  unfold poleGaugeSobolevIntegrand
  dsimp only
  rw [markedPolePotentialSharp_zero e, covariant_zero e x]
  simp

variable {e}

omit [I.Boundaryless] in
/-- The almost-everywhere identification of both jet slots with a smooth form
preserves all distances, including the exact total smooth energy. -/
theorem RepresentsMarkedCovariantJet.smooth_energy_and_error (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (a : DifferentialForm I X 1)
    (hs : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x ∧ J x = ∇ₑ (polePotentialSharp I hₑ a) x) :
    ∀ b : poleGaugeTests I (p := p),
      Integrable (fun x => poleGaugeSobolevIntegrand I e g δ b.val b.val x -
        2 * poleGaugeSobolevIntegrand I e g δ b.val a x + poleGaugeSobolevIntegrand I e g δ a a x) μ ∧
      (∫ x, poleGaugeSobolevIntegrand I e g δ b.val b.val x -
        2 * poleGaugeSobolevIntegrand I e g δ b.val a x + poleGaugeSobolevIntegrand I e g δ a a x ∂μ)
        = ‖ι(δ) b - z‖ ^ 2 := by
  intro b
  have heq : (fun x => markedJetDistance g e δ x (markedSmoothPotentialValue g e b x) (V x)
      (markedSmoothCovariantJet g e b x) (J x) ^ 2) =ᵐ[μ]
      (fun x => poleGaugeSobolevIntegrand I e g δ b.val b.val x -
        2 * poleGaugeSobolevIntegrand I e g δ b.val a x + poleGaugeSobolevIntegrand I e g δ a a x) :=
    hs.mono fun x hx => by
      dsimp only
      rw [hx.1, hx.2]
      exact jetDistance_sq_smooth e δ a b.val x
  exact ⟨(rep.2 b).1.integrable_sq.congr heq, (integral_congr_ae heq).symm.trans (rep.2 b).2⟩

omit [I.Boundaryless] in
/-- Smooth identification of the represented jet gives the diagonal physical
pairing, with squared norm equal to that of the completed potential. -/
theorem RepresentsMarkedCovariantJet.smooth_energy (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (a : DifferentialForm I X 1)
    (hs : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x ∧ J x = ∇ₑ (polePotentialSharp I hₑ a) x) :
    Integrable (poleGaugeSobolevIntegrand I e g δ a a) μ ∧
      (∫ x, poleGaugeSobolevIntegrand I e g δ a a x ∂μ) = ‖z‖ ^ 2 := by
  simpa only [Submodule.coe_zero, integrand_zero_left e, mul_zero, sub_zero, zero_add,
    map_zero, zero_sub, norm_neg] using rep.smooth_energy_and_error δ a hs 0

omit [I.Boundaryless] in
/-- Polarization recovers the original mixed pairings of the completed
potential with each compactly supported test. -/
theorem RepresentsMarkedCovariantJet.representsMarkedPotential_of_smooth_jet (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (a : DifferentialForm I X 1)
    (hs : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x ∧ J x = ∇ₑ (polePotentialSharp I hₑ a) x) :
    RepresentsMarkedPotential e δ z a := by
  intro b
  let B := poleGaugeSobolevIntegrand I e g δ b.val b.val
  let F := poleGaugeSobolevIntegrand I e g δ b.val a
  let A := poleGaugeSobolevIntegrand I e g δ a a
  have hb : Integrable B μ := by
    let P := poleGaugePotentialPairing I e g δ
    exact ((P.continuous b b).integrable_of_hasCompactSupport (P.compact b b)).congr
      (Eventually.of_forall fun x => poleGaugePotentialPairing_eq I e g δ x b b)
  obtain ⟨ha, hAnorm⟩ := rep.smooth_energy δ a hs
  obtain ⟨hd, hDnorm⟩ := rep.smooth_energy_and_error δ a hs b
  have hf : Integrable F μ := by
    apply (((hb.add ha).sub hd).const_mul (1/2 : ℝ)).congr
    exact Eventually.of_forall fun x => by
      change (1/2 : ℝ) * (B x + A x - (B x - 2 * F x + A x)) = F x
      ring
  have hbNorm : (∫ x, B x ∂μ) = ‖ι(δ) b‖ ^ 2 := by
    rw [norm_sq_integratedTestInclusion]
    exact integral_congr_ae (Eventually.of_forall fun x => (poleGaugePotentialPairing_eq I e g δ x b b).symm)
  let G : X → ℝ := fun x => 2 * F x
  change Integrable A μ at ha
  change (∫ x, A x ∂μ) = _ at hAnorm
  change (∫ x, (B - G + A) x ∂μ) = _ at hDnorm
  have hg : Integrable G μ := hf.const_mul 2
  have hcalc : (∫ x, (B - G + A) x ∂μ) =
      ‖ι(δ) b‖ ^ 2 - 2 * (∫ x, F x ∂μ) + ‖z‖ ^ 2 := by
    calc
      _ = (∫ x, (B - G) x ∂μ) + ∫ x, A x ∂μ := integral_add (hb.sub hg) ha
      _ = (∫ x, B x ∂μ) - (∫ x, G x ∂μ) + ∫ x, A x ∂μ := by
        rw [show (∫ x, (B - G) x ∂μ) = _ from integral_sub hb hg]
      _ = _ := by rw [hbNorm, hAnorm, show (∫ x, G x ∂μ) = 2 * ∫ x, F x ∂μ from integral_const_mul 2 F]
  have hn := hcalc.symm.trans hDnorm
  rw [norm_sub_sq_real] at hn
  exact ⟨hf, by linarith⟩

omit [I.Boundaryless] in
private theorem weightedEndL2_of_integrable_energy (t : ℝ) {F : X → ℝ}
    (hF : AEStronglyMeasurable F μ) (hn : ∀ x, 0 ≤ F x)
    (hE : Integrable (fun x => e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-t)) ^ 2 * F x) μ) :
    WeightedEndL2 μ e.radius 0 t (fun x => Real.sqrt (F x)) := by
  let u := weightedEndCoefficient e.radius t (fun x => Real.sqrt (F x))
  have hr : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  have hp (a : ℝ) : Continuous (fun x => e.radius x ^ a) :=
    e.smooth.continuous.rpow continuous_const (fun x => Or.inl (e.positive x).ne')
  have hd : Measurable (cylindricalEndDensity e.radius) :=
    (hp (-4)).measurable.ennreal_ofReal
  have hu : AEStronglyMeasurable u μ :=
    (hp (-t)).aestronglyMeasurable.mul (Real.continuous_sqrt.comp_aestronglyMeasurable hF)
  change MemLp u 2 (cylindricalEndMeasure μ e.radius 0)
  rw [cylindricalEndMeasure, physicalEndMeasure, hr, Measure.restrict_univ,
    memLp_two_iff_integrable_sq
      (hu.mono_ac (withDensity_absolutelyContinuous μ (cylindricalEndDensity e.radius))),
    integrable_withDensity_iff_integrable_smul' hd
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  apply hE.congr
  refine Eventually.of_forall fun x => ?_
  change _ = (cylindricalEndDensity e.radius x).toReal *
    (e.radius x ^ (-t) * Real.sqrt (F x)) ^ 2
  rw [cylindricalEndDensity, ENNReal.toReal_ofReal (Real.rpow_nonneg (e.positive x).le _),
    mul_pow, Real.sq_sqrt (hn x)]
  exact mul_assoc _ _ _

omit [I.Boundaryless] in
/-- The two cylindrical weighted L² memberships follow from integrability of
the smooth diagonal physical pairing. -/
theorem hasFinitePoleGaugeSobolevNorm_of_integrable_energy (δ : ℝ)
    (a : DifferentialForm I X 1) (ha : Integrable (poleGaugeSobolevIntegrand I e g δ a a) μ) :
    HasFinitePoleGaugeSobolevNorm I e g δ a := by
  let v : MarkedSmoothTangentField (I := I) (p := p) :=
    ⟨polePotentialSharp I hₑ a, contMDiff_polePotentialSharp I hₑ a⟩
  let A (x : X) := (hₑ).inner x (v x) (v x)
  let J (x : X) := ∑ j, let w := ∇ₑ v x (normalBasis hₑ x j); (hₑ).inner x w w
  let w (t : ℝ) (x : X) := e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-t)) ^ 2
  have hw (t : ℝ) (x : X) : 0 < w t x :=
    mul_pos (Real.rpow_pos_of_pos (e.positive x) _) (pow_pos (Real.rpow_pos_of_pos (e.positive x) _) _)
  have hwc (t : ℝ) : Continuous (w t) := by
    have hp (r : ℝ) : Continuous (fun x => e.radius x ^ r) :=
      e.smooth.continuous.rpow continuous_const (fun x => Or.inl (e.positive x).ne')
    exact (hp (-4)).mul ((hp (-t)).pow 2)
  have hA : Continuous A := TangentBundle.continuous_g_inner_of_smooth_sections hₑ v v
  have hAn (x : X) : 0 ≤ A x := metric_inner_self_nonneg hₑ x _
  have hJn (x : X) : 0 ≤ J x := Finset.sum_nonneg fun j _ => metric_inner_self_nonneg hₑ x _
  have hE (x : X) : poleGaugeSobolevIntegrand I e g δ a a x = w δ x * A x + w (δ-1) x * J x := rfl
  have hEA : Integrable (fun x => w δ x * A x) μ := by
    refine ha.mono' ((hwc δ).mul hA).aestronglyMeasurable (Eventually.of_forall fun x => ?_)
    rw [hE, Real.norm_of_nonneg (mul_nonneg (hw δ x).le (hAn x))]
    exact le_add_of_nonneg_right (mul_nonneg (hw (δ-1) x).le (hJn x))
  have hEJ : Integrable (fun x => w (δ-1) x * J x) μ := by
    refine (ha.sub hEA).congr (Eventually.of_forall fun x => ?_)
    change poleGaugeSobolevIntegrand I e g δ a a x - w δ x * A x = _
    rw [hE]
    ring
  have hJ : AEStronglyMeasurable J μ := by
    apply (((hwc (δ-1)).inv₀ (fun x => (hw (δ-1) x).ne')).aestronglyMeasurable.mul hEJ.aestronglyMeasurable).congr
    refine Eventually.of_forall fun x => ?_
    change (w (δ-1) x)⁻¹ * (w (δ-1) x * J x) = J x
    rw [← mul_assoc, inv_mul_cancel₀ (hw (δ-1) x).ne', one_mul]
  exact ⟨weightedEndL2_of_integrable_energy δ hA.aestronglyMeasurable hAn hEA,
    weightedEndL2_of_integrable_energy (δ-1) hJ hJn hEJ⟩

omit [I.Boundaryless] in
private theorem exists_compact_localPotential (a : DifferentialForm I X 1) (x : X) :
    ∃ (b : poleGaugeTests I (p := p)) (U : Set X), IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, markedSmoothPotentialValue g e b y = polePotentialSharp I hₑ a y ∧
        markedSmoothCovariantJet g e b y = ∇ₑ (polePotentialSharp I hₑ a) y := by
  let : LocallyCompactSpace X := Manifold.locallyCompact_of_finiteDimensional I
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨f, h1, h0, _⟩ := exists_contMDiffMap_one_nhds_of_subset_interior I
    (n := (⊤ : ℕ∞)) (isClosed_singleton (x := x))
    (Set.singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hx))
  let b := polePotentialMul f f.contMDiff a
  have hb : b ∈ poleGaugeTests I := by
    apply (mem_poleGaugeTests I b).mpr
    apply hK.of_isClosed_subset isClosed_closure
    refine closure_minimal ?_ hK.isClosed
    intro y hy
    by_contra hny
    apply hy
    change f y • a y = 0
    rw [h0 y hny, zero_smul]
  have hn : (fun y => f y = 1) ∈ 𝓝 x :=
    (nhds_le_nhdsSet (Set.mem_singleton x)) h1
  obtain ⟨U, hU, hUo, hxU⟩ := mem_nhds_iff.mp hn
  refine ⟨⟨b,hb⟩, U, hUo, hxU, fun y hy => ?_⟩
  have he : (⇑f) =ᶠ[𝓝 y] fun _ => (1 : ℝ) :=
    eventually_of_mem (hUo.mem_nhds hy) hU
  have hdf : mfderiv I 𝓘(ℝ) f y = 0 := by
    simp [he.mfderiv_eq, mfderiv_const]
  change polePotentialSharp I hₑ b y = _ ∧ ∇ₑ (polePotentialSharp I hₑ b) y = _
  rw [polePotentialSharp_mul hₑ f f.contMDiff a]
  constructor
  · change f y • polePotentialSharp I hₑ a y = _
    rw [hU hy, one_smul]
  · ext v
    have hp := ∇ₑ.isCovariantDerivativeOnUniv.leibniz
      ((contMDiff_polePotentialSharp I hₑ a y).mdifferentiableAt (by simp))
      (f.contMDiff.mdifferentiableAt (by simp) (x := y))
    have hpv := DFunLike.congr_fun hp v
    change ∇ₑ ((⇑f) • polePotentialSharp I hₑ a) y v =
      f y • ∇ₑ (polePotentialSharp I hₑ a) y v +
        mvfderiv I f y v • polePotentialSharp I hₑ a y at hpv
    rw [hpv, mvfderiv_real_eq_mfderiv, hdf, hU hy, one_smul]
    simp

omit [SigmaCompactSpace (poleOpen p)] in
private theorem gaugeOperator_eq_of_jet_eq (a b : DifferentialForm I X 1) (x : X)
    (hj : ∇ₑ (polePotentialSharp I hₑ b) x = ∇ₑ (polePotentialSharp I hₑ a) x) :
    poleGaugeOperator I d e.logFactor e.smooth_logFactor b x =
      poleGaugeOperator I d e.logFactor e.smooth_logFactor a x := by
  have hd : (b.exteriorDerivative x : PoleTwoForm) = a.exteriorDerivative x := by
    ext v
    have hv : v = ![v 0, v 1] := by
      funext i
      fin_cases i <;> rfl
    rw [hv]
    exact (poleExteriorDerivative_eq_covariantAlternation I hₑ b x _ _).trans
      (by rw [hj, poleExteriorDerivative_eq_covariantAlternation I hₑ a x])
  unfold poleGaugeOperator
  rw [hd]
  unfold poleGaugeCodifferential divergence
  rw [hj]

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem compactJetDistance_sq_pairing (δ : ℝ) (a b : poleGaugeTests I (p := p)) (x : X) :
    markedJetDistance g e δ x (markedSmoothPotentialValue g e b x) (markedSmoothPotentialValue g e a x)
        (markedSmoothCovariantJet g e b x) (markedSmoothCovariantJet g e a x) ^ 2 =
      (poleGaugePotentialPairing I e g δ).pairing x (b-a) (b-a) := by
  change markedJetDistance g e δ x (polePotentialSharp I hₑ b.val x) (polePotentialSharp I hₑ a.val x)
      (∇ₑ (polePotentialSharp I hₑ b.val) x) (∇ₑ (polePotentialSharp I hₑ a.val) x) ^ 2 = _
  rw [jetDistance_sq_smooth e δ a.val b.val x]
  let P := poleGaugePotentialPairing I e g δ
  simp only [← poleGaugePotentialPairing_eq]
  change P.pairing x b b - 2 * P.pairing x b a + P.pairing x a a = P.pairing x (b-a) (b-a)
  simp only [map_sub, LinearMap.sub_apply]
  rw [P.symm x a b]
  ring

set_option maxHeartbeats 1100000 in
/-- The classical null equation follows locally from the completed kernel and
agreement of the represented derivative with the smooth one. The proof
uses compact localizations and the existing differential bound. -/
theorem RepresentsMarkedCovariantJet.smooth_operator_eq_zero (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (a : DifferentialForm I X 1)
    (hJ : ∀ᵐ x ∂μ, J x = ∇ₑ (polePotentialSharp I hₑ a) x)
    (hV : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x)
    (hz : z ∈ (markedGaugeRealization d e δ).ker) :
    ∀ x, poleGaugeOperator I d e.logFactor e.smooth_logFactor a x = 0 := by
  intro x
  obtain ⟨b, U, hU, hx, hloc⟩ := exists_compact_localPotential (e := e) a x
  obtain ⟨aₙ, hlim, _⟩ := rep.1
  let Q := poleGaugeTargetPairing I d e δ
  let D := poleGaugeDifferential I d e
  let B (y : X) := Q.pairing y (D b) (D b)
  let F (n : ℕ) (y : X) := Q.pairing y (D (aₙ n)) (D (aₙ n))
  let E (n : ℕ) (y : X) :=
    markedJetDistance g e δ y (markedSmoothPotentialValue g e (aₙ n) y) (V y)
      (markedSmoothCovariantJet g e (aₙ n) y) (J y) ^ 2
  have hB : Integrable B μ := (Q.continuous _ _).integrable_of_hasCompactSupport (Q.compact _ _)
  have hF (n : ℕ) : Integrable (F n) μ := (Q.continuous _ _).integrable_of_hasCompactSupport (Q.compact _ _)
  have hE (n : ℕ) : Integrable (E n) μ := (rep.2 (aₙ n)).1.integrable_sq
  have hF₀ (n : ℕ) : ∫ y, F n y ∂μ = ‖markedGaugeRealization d e δ (ι(δ) (aₙ n))‖ ^ 2 :=
    (norm_sq_integratedTestInclusion Q μ (D (aₙ n))).symm.trans (by rw [markedGaugeRealization_test])
  have hF₁ : Tendsto (fun n => ∫ y, F n y ∂μ) atTop (𝓝 0) := by
    have hzz : markedGaugeRealization d e δ z = 0 := hz
    have ht := (((markedGaugeRealization d e δ).continuous.tendsto z).comp hlim).norm.pow 2
    rw [hzz, norm_zero, zero_pow (by decide : 2 ≠ 0)] at ht
    exact ht.congr fun n => (hF₀ n).symm
  have hE₁ : Tendsto (fun n => ∫ y, E n y ∂μ) atTop (𝓝 0) :=
    rep.tendsto_error_sq δ hlim
  have hle (n : ℕ) : ∀ᵐ y ∂μ, y ∈ U → B y ≤ 2 * F n y + 16 * E n y := by
    filter_upwards [hJ, hV] with y hyJ hyV hy
    let P := poleGaugePotentialPairing I e g δ
    let c := aₙ n - b
    have hclose : P.pairing y c c = E n y := by
      rw [← compactJetDistance_sq_pairing δ b (aₙ n) y]
      change _ = markedJetDistance g e δ y (markedSmoothPotentialValue g e (aₙ n) y) (V y)
        (markedSmoothCovariantJet g e (aₙ n) y) (J y) ^ 2
      rw [hyV, hyJ, (hloc y hy).1, (hloc y hy).2]
    have hD : Q.pairing y (D c) (D c) ≤ 8 * E n y := by
      rw [poleGaugeTargetPairing_eq, poleGaugeDifferential_eq, ← hclose, poleGaugePotentialPairing_eq]
      convert poleGaugePointwiseBound_of_chiral I d e δ 4 (by norm_num) (poleGaugeChiral_sq_le I d e)
        c.val y using 1; norm_num
    have hu := Q.nonneg y (D (aₙ n) + D c)
    have heq : D b = D (aₙ n) - D c := by rw [show D c = D (aₙ n) - D b from D.map_sub _ _]; abel
    change Q.pairing y (D b) (D b) ≤ 2 * Q.pairing y (D (aₙ n)) (D (aₙ n)) + 16 * E n y
    calc
      _ ≤ 2 * Q.pairing y (D (aₙ n)) (D (aₙ n)) + 2 * Q.pairing y (D c) (D c) := by
        rw [heq]
        simp only [map_add, LinearMap.add_apply] at hu
        simp only [map_sub, LinearMap.sub_apply]
        linarith
      _ ≤ _ := by linarith
  have hint (n : ℕ) : (∫ y in U, B y ∂μ) ≤ 2 * (∫ y, F n y ∂μ) + 16 * (∫ y, E n y ∂μ) := by
    let G (y : X) := 2 * F n y + 16 * E n y
    have hG : Integrable G μ := ((hF n).const_mul 2).add ((hE n).const_mul 16)
    have hgn (y : X) : 0 ≤ G y := add_nonneg
      (mul_nonneg (by norm_num) (Q.nonneg y _)) (mul_nonneg (by norm_num) (sq_nonneg _))
    calc
      _ ≤ ∫ y in U, G y ∂μ :=
        integral_mono_ae hB.integrableOn hG.integrableOn ((ae_restrict_iff' hU.measurableSet).2 (hle n))
      _ ≤ ∫ y, G y ∂μ := setIntegral_le_integral hG (Eventually.of_forall hgn)
      _ = _ := by
        exact (integral_add ((hF n).const_mul 2) ((hE n).const_mul 16)).trans
          (by rw [integral_const_mul, integral_const_mul])
  have hZ : (∫ y in U, B y ∂μ) = 0 := by
    have ht := ((hF₁.const_mul 2).add (hE₁.const_mul 16))
    simp only [mul_zero, add_zero] at ht
    exact le_antisymm (ge_of_tendsto ht (Eventually.of_forall hint))
      (integral_nonneg (fun y => Q.nonneg y _))
  have hae : ∀ᵐ y ∂(μ).restrict U, B y = 0 :=
    (integral_eq_zero_iff_of_nonneg_ae (Eventually.of_forall (fun y => Q.nonneg y _))
      hB.integrableOn).mp hZ
  have hBx : B x = 0 := by
    by_contra hne
    let O := U ∩ (B ⁻¹' ({0} : Set ℝ)ᶜ)
    have hO : IsOpen O := hU.inter (isClosed_singleton.isOpen_compl.preimage (Q.continuous _ _))
    have hnp : O.Nonempty := ⟨x, hx, hne⟩
    have hzO : μ O = 0 := by
      have hae' := (ae_restrict_iff' hU.measurableSet).mp hae
      exact measure_mono_null (show O ⊆ {y | ¬ (y ∈ U → B y = 0)} from
        fun y hy he => hy.2 (he hy.1)) (ae_iff.mp hae')
    exact (hO.measure_pos μ hnp).ne' hzO
  have hD0 : poleGaugeOperator I d e.logFactor e.smooth_logFactor b.val x = 0 := by
    rw [show B x = (Q.pairing x) (D b) (D b) from rfl,
      poleGaugeTargetPairing_eq, poleGaugeDifferential_eq] at hBx
    let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor b.val x
    let t := (d.scale x.val).conformal (e.logFactor x)
    change e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 *
      (u.1 * u.1 + t.formMetric u.2 u.2) = 0 at hBx
    have hw : 0 < e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 :=
      mul_pos (Real.rpow_pos_of_pos (e.positive x) _) (pow_pos (Real.rpow_pos_of_pos (e.positive x) _) _)
    have hz' := (mul_eq_zero.mp hBx).resolve_left hw.ne'
    apply Prod.ext
    · change u.1 = 0
      nlinarith [t.formMetric_nonneg u.2]
    · change u.2 = 0
      by_contra hn
      exact (add_pos_of_nonneg_of_pos (mul_self_nonneg u.1) (t.formMetric_pos u.2 hn)).ne' hz'
  exact (gaugeOperator_eq_of_jet_eq d (e := e) a b.val x (hloc x hx).2).symm.trans hD0

private abbrev FrameIndex := Fin (Module.finrank ℝ PoleModel)
local notation "SmoothField" => MarkedSmoothTangentField (I := I) (p := p)

omit [I.Boundaryless] in
private theorem exists_compact_localFrame (x : X) {U : Set X} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ (W : Set X) (F : FrameIndex → SmoothField), IsOpen W ∧ x ∈ W ∧ W ⊆ U ∧
      (∀ i, HasCompactSupport (F i) ∧ tsupport (F i) ⊆ U) ∧
      ∀ y ∈ W, ∃ b : Module.Basis FrameIndex ℝ (TangentSpace I y), ∀ i, F i y = b i := by
  let : LocallyCompactSpace X := Manifold.locallyCompact_of_finiteDimensional I
  let E := trivializationAt PoleModel (TangentSpace I (M := X)) x
  let b := Module.finBasis ℝ PoleModel
  let O := U ∩ E.baseSet
  have hO : IsOpen O := hU.inter E.open_baseSet
  have hxO : x ∈ O := ⟨hxU, mem_baseSet_trivializationAt _ _ _⟩
  obtain ⟨K, hKc, hxK, hKO⟩ := exists_compact_subset hO hxO
  obtain ⟨f, hf1, hf0, _⟩ := exists_contMDiffMap_one_nhds_of_subset_interior I
    (n := (⊤ : ℕ∞)) (isClosed_singleton (x := x))
    (Set.singleton_subset_iff.mpr hxK)
  have hs : tsupport (⇑f) ⊆ K := closure_minimal (fun y hy => by
    by_contra hn
    exact hy (hf0 y hn)) hKc.isClosed
  let F₀ (i : FrameIndex) (y : X) : TangentSpace I y := f y • E.localFrame b i y
  have hF (i : FrameIndex) : CMDiff ∞ (T% (F₀ i)) := by
    intro y
    by_cases hy : y ∈ E.baseSet
    · exact (f.contMDiff y).smul_section
        ((E.contMDiffOn_localFrame_baseSet (I := I) (n := ∞) b i).contMDiffAt
          (E.open_baseSet.mem_nhds hy))
    · have hn : y ∉ tsupport (⇑f) := fun h => hy (hKO (hs h)).2
      have he : ⇑f =ᶠ[𝓝 y] 0 := notMem_tsupport_iff_eventuallyEq.mp hn
      refine ((contMDiff_zeroSection ℝ (TangentSpace I (M := X)) (F := PoleModel) (IB := I) (n := ∞)) y).congr_of_eventuallyEq ?_
      exact he.mono fun z hz => by
        change f z = 0 at hz
        simp [F₀, hz, zeroSection]
  let F (i : FrameIndex) : SmoothField := ⟨F₀ i, hF i⟩
  have hFK (i : FrameIndex) : tsupport (F i) ⊆ K := closure_minimal (fun y hy => by
    by_contra hn
    apply hy
    change f y • E.localFrame b i y = 0
    rw [hf0 y hn, zero_smul]) hKc.isClosed
  have hn : (fun y => f y = 1) ∈ 𝓝 x := (nhds_le_nhdsSet (Set.mem_singleton x)) hf1
  obtain ⟨W, hW, hWo, hxW⟩ := mem_nhds_iff.mp hn
  refine ⟨W ∩ O, F, hWo.inter hO, ⟨hxW, hxO⟩, fun _ hy => hy.2.1,
    fun i => ⟨hKc.of_isClosed_subset (isClosed_tsupport _) (hFK i),
      (hFK i).trans fun _ hy => (hKO hy).1⟩, ?_⟩
  intro y hy
  refine ⟨E.basisAt b hy.2.2, fun i => ?_⟩
  change f y • E.localFrame b i y = _
  rw [hW hy.1, one_smul, E.localFrame_apply_of_mem_baseSet b hy.2.2]

set_option maxHeartbeats 750000 in
private theorem ae_covariant_pair_eq_on_localization (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (a : DifferentialForm I X 1) (hV : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x)
    (b : poleGaugeTests I (p := p)) {U : Set X}
    (hb : ∀ x ∈ U, markedSmoothPotentialValue g e b x = polePotentialSharp I hₑ a x)
    (S B : SmoothField) (hS : HasCompactSupport S) (hs : tsupport S ⊆ U) :
    ∀ᵐ x ∂μ, (hₑ).inner x (J x (S x)) (B x) =
      (hₑ).inner x (markedSmoothCovariantJet g e b x (S x)) (B x) := by
  let v₀ := representsMarkedCovariantJet_smooth (g := g) (e := e) δ b
  let F (x : X) := (hₑ).inner x (J x (S x)) (B x) -
      (hₑ).inner x (markedSmoothCovariantJet g e b x (S x)) (B x)
  have hFi : Integrable F μ :=
    (rep.integral_covariantAlong_eq_neg δ S B hS).1.sub
      (v₀.integral_covariantAlong_eq_neg δ S B hS).1
  have heq : ∀ᵐ x ∂μ, F x = 0 := by
    refine ae_eq_zero_of_integral_contMDiff_smul_eq_zero I hFi.locallyIntegrable ?_
    intro f hf _
    let C : SmoothField := smoothSmul (I := I) f hf B
    obtain ⟨hL, _, hEq⟩ := rep.integral_covariantAlong_eq_neg δ S C hS
    obtain ⟨hR, _, hEq'⟩ := v₀.integral_covariantAlong_eq_neg δ S C hS
    have ht : (∫ x, (hₑ).inner x (V x) (markedCovariantTransposeTest g e S C x) ∂μ) =
      (∫ x, (hₑ).inner x (markedSmoothPotentialValue g e b x)
        (markedCovariantTransposeTest g e S C x) ∂μ) := by
      apply integral_congr_ae
      filter_upwards [hV] with x hv
      by_cases hx : x ∈ U
      · rw [hv, hb x hx]
      · have hn : x ∉ tsupport S := fun h => hx (hs h)
        have hSx : S x = 0 := Function.notMem_support.mp (fun h => hn (subset_tsupport _ h))
        have hd : divergenceG (I := I) hₑ S x = 0 := Function.notMem_support.mp
          (fun h => hn (support_divergence_g_subset (I := I) hₑ S h))
        have hZ : markedCovariantTransposeTest g e S C x = 0 := by
          change ∇ₑ C x (S x) + divergenceG (I := I) hₑ S x • C x = 0
          rw [hSx, hd, map_zero, zero_smul, add_zero]
        simp [hZ]
    have hLI : (∫ x, (hₑ).inner x (J x (S x)) (C x) ∂μ) =
        (∫ x, (hₑ).inner x (markedSmoothCovariantJet g e b x (S x)) (C x) ∂μ) :=
      hEq.trans ((congrArg Neg.neg ht).trans hEq'.symm)
    calc
      _ = ∫ x, (hₑ).inner x (J x (S x)) (C x) -
          (hₑ).inner x (markedSmoothCovariantJet g e b x (S x)) (C x) ∂μ := by
        apply integral_congr_ae
        exact Eventually.of_forall fun x => by
          change f x * F x = (hₑ).inner x (J x (S x)) (f x • B x) -
            (hₑ).inner x (markedSmoothCovariantJet g e b x (S x)) (f x • B x)
          rw [map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_sub]
      _ = _ := (integral_sub hL hR).trans (sub_eq_zero.mpr hLI)
  exact heq.mono fun _ hx => sub_eq_zero.mp hx

set_option maxHeartbeats 850000 in
/-- The weak derivative of a represented smooth value is its actual physical
covariant derivative almost everywhere. Compact frame tests give this
identification on a countable open cover of the original puncture. -/
theorem RepresentsMarkedCovariantJet.smooth_covariant_eq_of_smooth_value (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (a : DifferentialForm I X 1) (hV : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x) :
    ∀ᵐ x ∂μ, J x = ∇ₑ (polePotentialSharp I hₑ a) x := by
  classical
  choose b U hU hxU hl using fun x : X => exists_compact_localPotential (e := e) a x
  choose W F hW hxW hWU hF frame using fun x : X => exists_compact_localFrame (I := I) x (hU x) (hxU x)
  let : LocallyCompactSpace X := Manifold.locallyCompact_of_finiteDimensional I
  let : SecondCountableTopology H := I.secondCountableTopology
  let : SecondCountableTopology X := ChartedSpace.secondCountable_of_sigmaCompact H X
  obtain ⟨r, hr, hcover⟩ := isLindelof_univ.elim_countable_subcover W hW
    (fun x _ => mem_iUnion_of_mem x (hxW x))
  have : Countable r := hr.to_subtype
  have hcoords (q : r) (i j : FrameIndex) : ∀ᵐ x ∂μ,
      (hₑ).inner x (J x (F q i x)) (F q j x) =
        (hₑ).inner x (markedSmoothCovariantJet g e (b q) x (F q i x)) (F q j x) :=
    ae_covariant_pair_eq_on_localization δ rep a hV (b q)
      (fun _ hx => (hl q _ hx).1) (F q i) (F q j) (hF q i).1 (hF q i).2
  have hc : ∀ᵐ x ∂μ, ∀ (q : r) (i j : FrameIndex),
      (hₑ).inner x (J x (F q i x)) (F q j x) =
        (hₑ).inner x (markedSmoothCovariantJet g e (b q) x (F q i x)) (F q j x) :=
    ae_all_iff.mpr fun q => ae_all_iff.mpr fun i => ae_all_iff.mpr fun j => hcoords q i j
  filter_upwards [hc] with x hx
  obtain ⟨q, hxq⟩ := mem_iUnion.mp (hcover (mem_univ x))
  obtain ⟨hrq, hWqx⟩ := mem_iUnion.mp hxq
  obtain ⟨v, hv⟩ := frame q x hWqx
  have hlocal := (hl q x (hWU q hWqx)).2
  apply ContinuousLinearMap.coe_injective
  apply v.ext
  intro i
  let A := J x (v i)
  let B := ∇ₑ (polePotentialSharp I hₑ a) x (v i)
  have hpair (j : FrameIndex) : (hₑ).inner x (A-B) (v j) = 0 := by
    have he := hx ⟨q,hrq⟩ i j
    rw [hlocal, hv i, hv j] at he
    change (hₑ).inner x A (v j) = (hₑ).inner x B (v j) at he
    rw [map_sub]
    change (hₑ).inner x A (v j) - (hₑ).inner x B (v j) = 0
    exact sub_eq_zero.mpr he
  have ha : ((hₑ).inner x (A-B)).toLinearMap = 0 := by
    apply v.ext
    intro j
    exact hpair j
  have hz : (hₑ).inner x (A-B) (A-B) = 0 := DFunLike.congr_fun ha (A-B)
  change A = B
  exact sub_eq_zero.mp (by by_contra hn; exact ((hₑ).pos x _ hn).ne' hz)

/-- The zero completion vector is exactly the zero represented physical
value. In particular this identification is independent of the weight and
applies to every joint jet, without a null-equation hypothesis. -/
theorem RepresentsMarkedCovariantJet.eq_zero_iff_value_ae_zero (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) :
    z = 0 ↔ ∀ᵐ x ∂μ, V x = 0 := by
  constructor
  · intro hz
    subst z
    have hzero := representsMarkedCovariantJet_smooth (g := g) (e := e) δ
      (0 : poleGaugeTests I (p := p))
    have hzero' : RepresentsMarkedCovariantJet g e δ 0
        (markedSmoothPotentialValue g e (0 : poleGaugeTests I (p := p)))
        (markedSmoothCovariantJet g e (0 : poleGaugeTests I (p := p))) := by
      simpa only [map_zero] using hzero
    exact (rep.ae_unique δ hzero').mono fun x hx => by
      rw [hx.1]
      change polePotentialSharp I hₑ (0 : DifferentialForm I X 1) x = 0
      simp only [markedPolePotentialSharp_zero e, Pi.zero_apply]
  · intro hzero
    let a : DifferentialForm I X 1 := 0
    have hV : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x := hzero.mono fun x hx => by
      rw [show a = 0 from rfl, markedPolePotentialSharp_zero e]
      exact hx
    have hJ := rep.smooth_covariant_eq_of_smooth_value δ a hV
    have hE := (rep.smooth_energy δ a (hV.and hJ)).2
    dsimp only [a] at hE
    simp only [integrand_zero_left e, integral_zero] at hE
    exact norm_eq_zero.mp (eq_zero_of_pow_eq_zero hE.symm)

/-- The approximating tests from the original completion converge to the smooth
representative in the physical weighted first-jet error. -/
theorem RepresentsMarkedCovariantJet.exists_smooth_approximation (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (a : DifferentialForm I X 1) (hV : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x) :
    ∃ b : ℕ → poleGaugeTests I (p := p), Tendsto (fun n => ι(δ) (b n)) atTop (𝓝 z) ∧
      (∀ n, Integrable (fun x =>
        markedJetDistance g e δ x (markedSmoothPotentialValue g e (b n) x)
          (polePotentialSharp I hₑ a x) (markedSmoothCovariantJet g e (b n) x)
          (∇ₑ (polePotentialSharp I hₑ a) x) ^ 2) μ) ∧
      Tendsto (fun n => ∫ x, markedJetDistance g e δ x (markedSmoothPotentialValue g e (b n) x)
        (polePotentialSharp I hₑ a x) (markedSmoothCovariantJet g e (b n) x)
        (∇ₑ (polePotentialSharp I hₑ a) x) ^ 2 ∂μ) atTop (𝓝 0) := by
  obtain ⟨b, hb, _⟩ := rep.1
  have hJ := rep.smooth_covariant_eq_of_smooth_value δ a hV
  have he (n : ℕ) :
      (fun x => markedJetDistance g e δ x (markedSmoothPotentialValue g e (b n) x) (V x)
        (markedSmoothCovariantJet g e (b n) x) (J x) ^ 2) =ᵐ[μ]
      (fun x => markedJetDistance g e δ x (markedSmoothPotentialValue g e (b n) x)
        (polePotentialSharp I hₑ a x) (markedSmoothCovariantJet g e (b n) x)
        (∇ₑ (polePotentialSharp I hₑ a) x) ^ 2) := by
    filter_upwards [hV, hJ] with x hx hj
    simp only [hx, hj]
  exact ⟨b, hb, fun n => (rep.2 (b n)).1.integrable_sq.congr (he n),
    (rep.tendsto_error_sq δ hb).congr fun n => integral_congr_ae (he n)⟩

/-- A smooth representative of the physical value in the full compact
transpose equation automatically represents the Sobolev potential and is a
finite-energy classical null. -/
theorem RepresentsMarkedCovariantJet.smooth_primalNull_of_fullTranspose (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (a : DifferentialForm I X 1) (hV : ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x)
    (hnull : ∀ v : poleGaugeTargetTests I d,
      ∫ x, (hₑ).inner x (V x) (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0) :
    RepresentsMarkedPotential e δ z a ∧ IsMarkedSmoothPrimalNull d e δ a := by
  have hJ := rep.smooth_covariant_eq_of_smooth_value δ a hV
  have hs := hV.and hJ
  have hz := ((rep.representsMarkedValue δ).ker_iff_fullTranspose d e δ).2 hnull
  exact ⟨rep.representsMarkedPotential_of_smooth_jet δ a hs,
    hasFinitePoleGaugeSobolevNorm_of_integrable_energy δ a (rep.smooth_energy δ a hs).1,
    rep.smooth_operator_eq_zero d δ a hJ hV hz⟩

/-- Interior regularity is the implication from the compact equations for the
represented value to a smooth physical representative. This suffices for the
regularity premise of the marked inverse criterion. -/
theorem markedGauge_regular_of_smooth_distributional_value (δ : ℝ)
    (interior : ∀ (z : PoleGaugeSobolevCompletion I e g δ)
      (V : (x : X) → TangentSpace I x)
      (J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x),
      RepresentsMarkedCovariantJet g e δ z V J →
      (∀ v : poleGaugeTargetTests I d,
        ∫ x, (hₑ).inner x (V x) (polePotentialSharp I hₑ (markedFullTranspose d e v).val x) ∂μ = 0) →
      ∃ a : DifferentialForm I X 1, ∀ᵐ x ∂μ, V x = polePotentialSharp I hₑ a x) :
    ∀ z ∈ (markedGaugeRealization d e δ).ker,
      ∃ a, RepresentsMarkedPotential e δ z a ∧ IsMarkedSmoothPrimalNull d e δ a := by
  intro z hz
  obtain ⟨V, J, rep, h⟩ := markedGauge_jet_and_transpose d e δ z
  have hnull := h.mp hz
  obtain ⟨a, ha⟩ := interior z V J rep hnull
  exact ⟨a, rep.smooth_primalNull_of_fullTranspose d δ a ha hnull⟩

end SmoothPoincare.MasterTwo
