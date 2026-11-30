import SmoothPoincare.MasterTwo.WeightedPrimalCutoffStokes
import SmoothPoincare.MasterTwo.WeightedPhysicalTailMeasure
import Mathlib.Analysis.SpecialFunctions.JapaneseBracket
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! # The signed residual identity on the original marked puncture -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Filter Metric Module Set
open scoped Manifold ContDiff Topology RealInnerProductSpace ENNReal

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "gₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
private abbrev residualScale (x : poleOpen p) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)
local notation "tₑ" => residualScale d e

/-- The physical annulus supporting the differential of the cutoff at radius `R`. -/
def signedResidualAnnulus (R : ℝ) : Set (poleOpen p) :=
  {x | R ≤ e.radius x ∧ e.radius x ≤ 2 * R}

omit [IsManifold I ∞ M] [I.Boundaryless] in
private theorem signedResidualAnnulus_measurable (R : ℝ) :
    MeasurableSet (signedResidualAnnulus e R) := by
  exact (e.smooth.continuous.measurable) measurableSet_Icc

/-- Physical squared length of a two-form on the marked end metric. -/
def poleResidualEnergy (β : DifferentialForm I (poleOpen p) 2) (x : poleOpen p) : ℝ :=
  (tₑ x).formMetric (β x) (β x)

variable [SigmaCompactSpace (poleOpen p)]

/-- Physical `L²` norm, with finiteness tracked by integrability of `poleResidualEnergy`. -/
def poleResidualL2Norm (β : DifferentialForm I (poleOpen p) 2) : ℝ :=
  Real.sqrt (∫ x, poleResidualEnergy d e β x ∂μ)

/-- The positive projection for the original physical scale and orientation. -/
def poleResidualPositivePart (β : DifferentialForm I (poleOpen p) 2) :
    DifferentialForm I (poleOpen p) 2 :=
  (2 : ℝ)⁻¹ • (β + (poleGaugeConformalScale_smooth I d e).star I β)

/-- The negative projection for the original physical scale and orientation. -/
def poleResidualNegativePart (β : DifferentialForm I (poleOpen p) 2) :
    DifferentialForm I (poleOpen p) 2 :=
  (2 : ℝ)⁻¹ • (β - (poleGaugeConformalScale_smooth I d e).star I β)

/-- The physical pointwise length of the correction one-form. -/
abbrev poleResidualPotentialLength (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  let v := polePotentialSharp I gₑ a x
  Real.sqrt ((gₑ).inner x v v)

/-- The physical pointwise length of the exterior derivative of the correction. -/
abbrev poleResidualDerivativeLength (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  Real.sqrt (midpointPrimalBulk d e a x)

/-- The cutoff error is bounded by the annular volume times the three factor bounds.
The exponents `-1`, `-3/2`, `-5/2` and volume growth `4` give a bound of order `R⁻¹`. -/
theorem signedResidual_cutoff_error_le
    (a : DifferentialForm I (poleOpen p) 1) {R K Ca Cd V : ℝ}
    (hR : 0 < R) (hK : 0 ≤ K) (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd) (hV : 0 ≤ V)
    (hVol : μ (signedResidualAnnulus e R) ≤ ENNReal.ofReal (V * R ^ 4))
    (hχ : ∀ x, midpointPrimalCutoffDerivativeLength e g (midpointPrimalRadialCutoff e R) x ≤ K/R)
    (ha : ∀ x ∈ signedResidualAnnulus e R, poleResidualPotentialLength (g := g) e a x ≤ Ca * e.radius x ^ (-(3 : ℝ)/2))
    (hd : ∀ x ∈ signedResidualAnnulus e R, poleResidualDerivativeLength d e a x ≤ Cd * e.radius x ^ (-(5 : ℝ)/2)) :
    ‖∫ x, midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂μ‖ ≤
      K * Ca * Cd * V / R := by
  let S := signedResidualAnnulus e R
  let E := midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a
  let B := K * Ca * Cd / R ^ 5
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have hS := signedResidualAnnulus_measurable e R
  have hfinite : μ S ≠ ⊤ := (hVol.trans_lt ENNReal.ofReal_lt_top).ne
  have hDom : Integrable (S.indicator (fun _ => B)) μ :=
    (integrableOn_const hfinite).integrable_indicator hS
  have hpoint (x : poleOpen p) : ‖E x‖ ≤ S.indicator (fun _ => B) x := by
    rw [Real.norm_eq_abs]
    have h := midpoint_primal_cutoff_error_abs_le_signed d e (midpointPrimalRadialCutoff e R) a x
    by_cases hx : x ∈ S
    · rw [indicator_of_mem hx]
      have hxR : R ≤ e.radius x := hx.1
      have h3 : e.radius x ^ (-(3 : ℝ)/2) ≤ R ^ (-(3 : ℝ)/2) :=
        Real.rpow_le_rpow_of_nonpos hR hxR (by norm_num)
      have h5 : e.radius x ^ (-(5 : ℝ)/2) ≤ R ^ (-(5 : ℝ)/2) :=
        Real.rpow_le_rpow_of_nonpos hR hxR (by norm_num)
      calc
        _ ≤ (K/R) * (Ca * R ^ (-(3 : ℝ)/2)) * (Cd * R ^ (-(5 : ℝ)/2)) :=
          h.trans (mul_le_mul
            (mul_le_mul (hχ x) ((ha x hx).trans (mul_le_mul_of_nonneg_left h3 hCa))
              (Real.sqrt_nonneg _) (div_nonneg hK hR.le))
            ((hd x hx).trans (mul_le_mul_of_nonneg_left h5 hCd)) (Real.sqrt_nonneg _)
            (mul_nonneg (div_nonneg hK hR.le) (mul_nonneg hCa (Real.rpow_nonneg hR.le _))))
        _ = B := by
          calc
            _ = (K * Ca * Cd / R) * (R ^ (-(3 : ℝ)/2) * R ^ (-(5 : ℝ)/2)) := by ring
            _ = B := by
              rw [← Real.rpow_add hR, show -(3 : ℝ)/2 + -(5 : ℝ)/2 = -(4 : ℝ) by norm_num,
                Real.rpow_neg hR.le]
              norm_num only [Real.rpow_ofNat]
              dsimp [B]
              field_simp
    · have ho : e.radius x < R ∨ 2 * R < e.radius x := by
        simpa only [S, signedResidualAnnulus, mem_ofPred_eq, not_and_or, not_le] using hx
      have hz := midpointPrimalRadialCutoffDerivativeLength_zero (g := g) e hR x ho
      rw [indicator_of_notMem hx]
      simpa [E, hz] using h
  have hMeasure : (μ).real S ≤ V * R ^ 4 := by
    rw [measureReal_def, ← ENNReal.toReal_ofReal (mul_nonneg hV (pow_nonneg hR.le _))]
    exact ENNReal.toReal_mono ENNReal.ofReal_ne_top hVol
  calc
    ‖∫ x, E x ∂μ‖ ≤ ∫ x, ‖E x‖ ∂μ := norm_integral_le_integral_norm _
    _ ≤ ∫ x, S.indicator (fun _ => B) x ∂μ :=
      integral_mono_of_nonneg (Eventually.of_forall fun x => norm_nonneg _) hDom
        (Eventually.of_forall hpoint)
    _ = (μ).real S * B := by rw [integral_indicator hS, setIntegral_const, smul_eq_mul]
    _ ≤ (V * R ^ 4) * B := mul_le_mul_of_nonneg_right hMeasure hB
    _ = K * Ca * Cd * V / R := by
      dsimp [B]
      field_simp

omit [SigmaCompactSpace (poleOpen p)] in
private theorem signedBulk_abs_le (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    ‖midpointPrimalSignedBulk d e a x‖ ≤ midpointPrimalBulk d e a x := by
  rw [Real.norm_eq_abs, midpointPrimalSignedBulk]
  exact ((tₑ x).formWedge_abs_le (a.exteriorDerivative x) (a.exteriorDerivative x)).trans_eq
    (Real.mul_self_sqrt ((tₑ x).formMetric_nonneg _))

/-- Compact Stokes exhausts the original puncture for any smooth exact two-form
with an integrable physical squared length and an error tending to zero. -/
theorem signedResidual_integral_zero_of_cutoff
    (A : MarkedCartesianAtlas C e g) (a : DifferentialForm I (poleOpen p) 1)
    (hEnergy : Integrable (midpointPrimalBulk d e a) μ)
    (hError : Tendsto (fun R : ℝ =>
      ∫ x, midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂μ) atTop (𝓝 0)) :
    Integrable (midpointPrimalSignedBulk d e a) μ ∧
      (∫ x, midpointPrimalSignedBulk d e a x ∂μ) = 0 := by
  let B := midpointPrimalSignedBulk d e a
  let bulk := fun (R : ℝ) x => midpointPrimalRadialCutoff e R x * B x
  have hCont := midpointPrimalSignedBulk_continuous d e a
  have hB := hEnergy.mono' hCont.aestronglyMeasurable (Eventually.of_forall (signedBulk_abs_le d e a))
  have hCut : Tendsto (fun R : ℝ => ∫ x, bulk R x ∂μ) atTop (𝓝 (∫ x, B x ∂μ)) := by
    apply tendsto_integral_filter_of_dominated_convergence (midpointPrimalBulk d e a)
    · exact Eventually.of_forall fun R =>
        ((midpointPrimalRadialCutoff e R).contMDiff.continuous.mul hCont).aestronglyMeasurable
    · exact Eventually.of_forall fun R => Eventually.of_forall fun x => by
        rw [Real.norm_eq_abs, show bulk R x = Real.smoothTransition (2 - e.radius x / R) * B x from rfl, abs_mul,
          abs_of_nonneg (Real.smoothTransition.nonneg _)]
        exact (mul_le_of_le_one_left (abs_nonneg _) (Real.smoothTransition.le_one _)).trans
          (signedBulk_abs_le d e a x)
    · exact hEnergy
    · apply Eventually.of_forall
      intro x
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_gt_atTop (0 : ℝ), eventually_ge_atTop (e.radius x)] with R hR hx
      change B x = midpointPrimalRadialCutoff e R x * B x
      rw [midpointPrimalRadialCutoff_one e hR hx, one_mul]
  have hStokes : Tendsto (fun R : ℝ => ∫ x, bulk R x ∂μ) atTop (𝓝 0) := by
    have hNeg : Tendsto (fun R : ℝ =>
        -(∫ x, midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂μ))
        atTop (𝓝 0) := by simpa using hError.neg
    apply hNeg.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with R hR
    exact (midpoint_primal_cutoff_stokes_signed d e (midpointPrimalRadialCutoff e R)
      (midpointPrimalRadialCutoff_compact e A hR) a).symm
  exact ⟨hB, tendsto_nhds_unique hCut hStokes⟩

omit [SigmaCompactSpace (poleOpen p)] in
private theorem projected_energy (a : DifferentialForm I (poleOpen p) 1) :
    poleResidualEnergy d e (poleResidualPositivePart d e a.exteriorDerivative) =
      (fun x => (midpointPrimalBulk d e a x + midpointPrimalSignedBulk d e a x) / 2) ∧
    poleResidualEnergy d e (poleResidualNegativePart d e a.exteriorDerivative) =
      (fun x => (midpointPrimalBulk d e a x - midpointPrimalSignedBulk d e a x) / 2) := by
  have h (x : poleOpen p) :
      let t := tₑ x
      let β := a.exteriorDerivative x
      let u := t.formStar β
      t.formMetric u u = t.formMetric β β ∧
        t.formMetric u β = t.formWedge β β ∧ t.formMetric β u = t.formWedge β β := by
    dsimp only
    refine ⟨?_, DFunLike.congr_fun ((tₑ x).formMetric_formStar _) _, ?_⟩
    · rw [(tₑ x).formStar_symmetric, (tₑ x).formStar_formStar]
    · rw [(tₑ x).formMetric_symm]
      exact DFunLike.congr_fun ((tₑ x).formMetric_formStar _) _
  constructor <;> funext x
  · let β : PoleTwoForm := a.exteriorDerivative x
    change (tₑ x).formMetric ((2 : ℝ)⁻¹ • (β + (tₑ x).formStar β))
        ((2 : ℝ)⁻¹ • (β + (tₑ x).formStar β)) = _
    obtain ⟨h₁, h₂, h₃⟩ := h x
    simp only [β, map_smul, smul_apply, smul_eq_mul, map_add, add_apply, h₁, h₂, h₃,
      midpointPrimalBulk, midpointPrimalSignedBulk]
    ring
  · let β : PoleTwoForm := a.exteriorDerivative x
    change (tₑ x).formMetric ((2 : ℝ)⁻¹ • (β + (-1 : ℝ) • (tₑ x).formStar β))
        ((2 : ℝ)⁻¹ • (β + (-1 : ℝ) • (tₑ x).formStar β)) = _
    obtain ⟨h₁, h₂, h₃⟩ := h x
    simp only [β, map_smul, smul_apply, smul_eq_mul, map_add, add_apply, h₁, h₂, h₃,
      midpointPrimalBulk, midpointPrimalSignedBulk]
    ring

/-- For the same self-dual form `ω = d(A+a)`, finite physical energy of the correction
and a vanishing cutoff error give the two finite equal residual norms. -/
theorem poleResidualNormEq_of_cutoff
    (atlas : MarkedCartesianAtlas C e g) (A a : DifferentialForm I (poleOpen p) 1)
    (w : DifferentialForm I (poleOpen p) 2) (hw : w = (A + a).exteriorDerivative)
    (hSelfDual : ∀ x, (tₑ x).formStar (w x) = w x)
    (hEnergy : Integrable (midpointPrimalBulk d e a) μ)
    (hError : Tendsto (fun R : ℝ =>
      ∫ x, midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂μ) atTop (𝓝 0)) :
    Integrable (poleResidualEnergy d e (w - poleResidualPositivePart d e A.exteriorDerivative)) μ ∧
    Integrable (poleResidualEnergy d e (poleResidualNegativePart d e A.exteriorDerivative)) μ ∧
    poleResidualL2Norm d e (w - poleResidualPositivePart d e A.exteriorDerivative) =
      poleResidualL2Norm d e (poleResidualNegativePart d e A.exteriorDerivative) := by
  obtain ⟨hSigned, hZero⟩ := signedResidual_integral_zero_of_cutoff d e atlas a hEnergy hError
  obtain ⟨hP, hN⟩ := projected_energy d e a
  let S := (poleGaugeConformalScale_smooth I d e).star I
  let α := A.exteriorDerivative
  let β := a.exteriorDerivative
  have hsum : w = α + β := hw.trans (DifferentialForm.exteriorDerivative_add A a)
  have hstar : S w = w := by
    apply ContMDiffSection.ext
    intro x
    exact hSelfDual x
  have hstarSum : S α + S β = w := by rw [← map_add, ← hsum, hstar]
  have hplus : w - poleResidualPositivePart d e A.exteriorDerivative =
      poleResidualPositivePart d e a.exteriorDerivative := by
    change w - (2 : ℝ)⁻¹ • (α + S α) = (2 : ℝ)⁻¹ • (β + S β)
    have hsplit : w = (2 : ℝ)⁻¹ • (α + S α) + (2 : ℝ)⁻¹ • (β + S β) := by
      calc
        w = (2 : ℝ)⁻¹ • (w + w) := by module
        _ = (2 : ℝ)⁻¹ • ((α + β) + (S α + S β)) := by rw [← hsum, hstarSum]
        _ = _ := by module
    rw [hsplit, add_sub_cancel_left]
  have hminus : poleResidualNegativePart d e A.exteriorDerivative =
      -poleResidualNegativePart d e a.exteriorDerivative := by
    change (2 : ℝ)⁻¹ • (α - S α) = -((2 : ℝ)⁻¹ • (β - S β))
    apply eq_neg_iff_add_eq_zero.mpr
    calc
      _ = (2 : ℝ)⁻¹ • ((α + β) - (S α + S β)) := by module
      _ = 0 := by rw [← hsum, hstarSum, sub_self, smul_zero]
  have hNegEnergy (β : DifferentialForm I (poleOpen p) 2) :
      poleResidualEnergy d e (-β) = poleResidualEnergy d e β := by
    funext x
    let u : PoleTwoForm := β x
    change (tₑ x).formMetric ((-1 : ℝ) • u) ((-1 : ℝ) • u) = (tₑ x).formMetric u u
    simp
  simp only [hplus, hminus, poleResidualL2Norm, hNegEnergy, hP, hN]
  refine ⟨(hEnergy.add hSigned).div_const 2, (hEnergy.sub hSigned).div_const 2, ?_⟩
  rw [integral_div, integral_div, integral_add hEnergy hSigned, integral_sub hEnergy hSigned, hZero,
    add_zero, sub_zero]

private theorem exists_radial_measure_domination [CompactSpace M] [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ (L : ℝ) (η : PoleModel → poleOpen p), 1 ≤ L ∧
      ContinuousOn η {x | L < ‖x‖} ∧ (∀ x, L < ‖x‖ → e.radius (η x) = ‖x‖) ∧
      ∀ J : Set ℝ, MeasurableSet J → J ⊆ Ioi L →
        let K : Set PoleModel := {x | ‖x‖ ∈ J}
        let m := (volume.restrict K).withDensity (fun x =>
          ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C x)))
        AEMeasurable η m ∧ (μ).restrict {q | e.radius q ∈ J} = Measure.map η m ∧
          m ≤ (2 : ℝ≥0∞) • volume.restrict K := by
  obtain ⟨L₀, η, _, hη, _, hrad, hmeasure⟩ := e.physicalTailVolume C g
  obtain ⟨_, _, hDensity⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  obtain ⟨D, hD⟩ := eventually_atTop.mp (eventually_comap.mp hDensity)
  let T := max A.R (max L₀ D)
  obtain ⟨B, hB⟩ := (A.compact_core T (le_max_left ..)).bddAbove_image e.smooth.continuous.continuousOn
  let L := max 1 (max T B)
  have hLT : T ≤ L := (le_max_left ..).trans (le_max_right ..)
  have hLB : B ≤ L := (le_max_right ..).trans (le_max_right ..)
  have hL₀ : L₀ ≤ L := ((le_max_left ..).trans (le_max_right ..)).trans hLT
  have hA : A.R ≤ L := (le_max_left ..).trans hLT
  refine ⟨L, η, le_max_left .., hη.continuousOn.mono (fun x hx => hL₀.trans_lt hx),
    fun x hx => (hrad x (hL₀.trans_lt hx)).2, ?_⟩
  intro J hJ hJL K m
  have hK : MeasurableSet K := continuous_norm.measurable hJ
  have hKL : K ⊆ {x | L < ‖x‖} := fun _ hx => hJL hx
  have hK₀ : K ⊆ {x | L₀ < ‖x‖} := fun x hx => hL₀.trans_lt (hKL hx)
  have himage : η '' K = {q | e.radius q ∈ J} := by
    ext q
    constructor
    · rintro ⟨x, hx, rfl⟩
      change e.radius (η x) ∈ J
      rwa [(hrad x (hK₀ hx)).2]
    · intro hq
      have hqL : L < e.radius q := hJL hq
      have htail : q ∈ A.param '' {x | T < ‖x‖} := by
        by_contra hnTail
        have hBound := hB (mem_image_of_mem e.radius (show q ∈ (A.param '' {x | T < ‖x‖})ᶜ from hnTail))
        exact (not_lt_of_ge (hBound.trans hLB)) hqL
      obtain ⟨x, hx, rfl⟩ := htail
      have hxA : A.R < ‖x‖ := (le_max_left ..).trans_lt hx
      rw [show e.radius (A.param x) = ‖x‖ from A.radius_eq x hxA] at hqL
      refine ⟨x, ?_, Subtype.ext ((hrad x (hL₀.trans_lt hqL)).1.trans (A.marked x hxA).symm)⟩
      change ‖x‖ ∈ J
      rwa [← A.radius_eq x hxA]
  refine ⟨((hη.continuousOn.mono hK₀).aemeasurable hK).mono_ac
    (withDensity_absolutelyContinuous _ _), ?_, ?_⟩
  · rw [← himage]
    exact (hmeasure K hK hK₀).symm
  · change (volume.restrict K).withDensity _ ≤ _
    rw [← withDensity_const]
    apply withDensity_mono
    filter_upwards [ae_restrict_mem hK] with x hx
    have hxD : D ≤ ‖x‖ := ((le_max_right ..).trans (le_max_right ..)).trans
      (hLT.trans (hKL hx).le)
    exact (ENNReal.ofReal_le_ofReal (hD ‖x‖ hxD x rfl).2.1).trans_eq (by norm_num)

/-- The actual physical volume of the cutoff annulus is bounded by a constant
times `R^4` on the marked orthonormal normal end. -/
theorem signedResidual_annulus_volume_le [CompactSpace M] [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ V : ℝ, 0 ≤ V ∧ ∀ᶠ R in atTop,
      μ (signedResidualAnnulus e R) ≤ ENNReal.ofReal (V * R ^ 4) := by
  obtain ⟨L, η, hL, _, _, hm⟩ := exists_radial_measure_domination e A F hn ho
  let b := (volume : Measure PoleModel).real (closedBall 0 1)
  have hb : 0 ≤ b := ENNReal.toReal_nonneg
  refine ⟨32 * b, by positivity, ?_⟩
  filter_upwards [eventually_gt_atTop L] with R hR
  have hRpos : 0 < R := by linarith
  let K : Set PoleModel := {x | ‖x‖ ∈ Icc R (2 * R)}
  let S := signedResidualAnnulus e R
  let m := (volume.restrict K).withDensity (fun x =>
    ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C x)))
  obtain ⟨hη, hmap, hdom⟩ := hm (Icc R (2 * R)) measurableSet_Icc
    (fun _ hx => hR.trans_le hx.1)
  have hclosed : K ⊆ closedBall 0 (2 * R) := by
    intro x hx
    rw [mem_closedBall, dist_zero_right]
    exact hx.2
  have hUnit : (volume : Measure PoleModel) (closedBall 0 1) = ENNReal.ofReal b :=
    (ENNReal.ofReal_toReal (isCompact_closedBall (0 : PoleModel) 1).measure_lt_top.ne).symm
  calc
    μ S = m univ := by
      rw [← Measure.restrict_apply_univ, show (μ).restrict S = Measure.map η m from hmap,
        Measure.map_apply_of_aemeasurable hη MeasurableSet.univ, preimage_univ]
    _ ≤ ((2 : ℝ≥0∞) • (volume : Measure PoleModel).restrict K) univ := hdom univ
    _ = 2 * (volume : Measure PoleModel) K := by simp [Measure.smul_apply, smul_eq_mul]
    _ ≤ 2 * (volume : Measure PoleModel) (closedBall (0 : PoleModel) (2 * R)) := by
      gcongr
    _ = _ := by
      rw [Measure.addHaar_closedBall' _ _ (by positivity), hUnit,
        show finrank ℝ PoleModel = 4 by simp [PoleModel]]
      rw [show (2 : ℝ≥0∞) = ENNReal.ofReal 2 by norm_num,
        ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by norm_num)]
      congr 1
      ring

/-- The squared physical length of `da` is integrable when `|da| = O(r⁻⁵ᐟ²)`
on the marked normal end. The compact core is included. -/
theorem signedResidual_bulk_integrable [CompactSpace M] [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (a : DifferentialForm I (poleOpen p) 1) {Cd R₀ : ℝ}
    (hd : ∀ q, R₀ ≤ e.radius q → poleResidualDerivativeLength d e a q ≤ Cd * e.radius q ^ (-(5 : ℝ)/2)) :
    Integrable (midpointPrimalBulk d e a) μ := by
  obtain ⟨L, η, hL, hCont, hRadius, hm⟩ := exists_radial_measure_domination e A F hn ho
  let T := max A.R (max L R₀)
  have hT₁ : 1 ≤ T := hL.trans ((le_max_left _ _).trans (le_max_right _ _))
  have hTL : L ≤ T := (le_max_left _ _).trans (le_max_right _ _)
  have hT₀ : R₀ ≤ T := (le_max_right _ _).trans (le_max_right _ _)
  let K : Set PoleModel := {x | T < ‖x‖}
  let S : Set (poleOpen p) := {q | T < e.radius q}
  let core := (A.param '' {x : PoleModel | T < ‖x‖})ᶜ
  let J := midpointPrimalBulk d e a
  have hJ : Continuous J := continuous_physical_formMetric d e a.exteriorDerivative a.exteriorDerivative
  have hK : MeasurableSet K := (isOpen_lt continuous_const continuous_norm).measurableSet
  obtain ⟨hη, he, hdom⟩ := hm (Ioi T) measurableSet_Ioi (fun _ hx => hTL.trans_lt hx)
  have hTail : IntegrableOn J S μ := by
    rw [IntegrableOn, show (μ).restrict S = _ from he]
    apply (integrable_map_measure hJ.aestronglyMeasurable hη).2
    apply Integrable.mono_measure _ hdom
    apply Integrable.smul_measure _ (by norm_num)
    have hdim : (finrank ℝ PoleModel : ℝ) < 5 := by norm_num [PoleModel]
    have hBase : Integrable (fun x : PoleModel => (1 + ‖x‖) ^ (-(5 : ℝ))) :=
      integrable_one_add_norm hdim
    have hdom := hBase.const_mul (32 * Cd^2)
    have hJη : ContinuousOn (J ∘ η) K :=
      hJ.comp_continuousOn (hCont.mono (fun _ hx => hTL.trans_lt hx))
    apply (hdom.integrableOn (s := K)).mono' (hJη.aestronglyMeasurable hK)
    filter_upwards [ae_restrict_mem hK] with x hx
    have hxL : L < ‖x‖ := hTL.trans_lt hx
    have hx₁ : 1 ≤ ‖x‖ := hT₁.trans hx.le
    have hpos : 0 < ‖x‖ := zero_lt_one.trans_le hx₁
    have hb := hd (η x) (by rw [hRadius x hxL]; exact hT₀.trans hx.le)
    rw [hRadius x hxL] at hb
    have hNonneg : 0 ≤ J (η x) := (tₑ (η x)).formMetric_nonneg _
    have hcompare : ‖x‖ ^ (-(5 : ℝ)) ≤ 32 * (1 + ‖x‖) ^ (-(5 : ℝ)) := by
      have h := Real.rpow_le_rpow_of_nonpos (show 0 < (1 + ‖x‖) / 2 by positivity)
        (show (1 + ‖x‖) / 2 ≤ ‖x‖ by linarith) (show -(5 : ℝ) ≤ 0 by norm_num)
      have hpow : (2 : ℝ) ^ (-(5 : ℝ)) = 1/32 := by
        rw [Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2)]
        norm_num [Real.rpow_ofNat]
      rw [Real.div_rpow (by positivity) (by norm_num), hpow] at h
      convert h using 1
      ring
    change ‖J (η x)‖ ≤ _
    rw [Real.norm_eq_abs, abs_of_nonneg hNonneg]
    calc
      _ = (poleResidualDerivativeLength d e a (η x))^2 := (Real.sq_sqrt hNonneg).symm
      _ ≤ (Cd * ‖x‖ ^ (-(5 : ℝ)/2))^2 := pow_le_pow_left₀ (Real.sqrt_nonneg _) hb 2
      _ = Cd^2 * ‖x‖ ^ (-(5 : ℝ)) := by
        rw [mul_pow, ← Real.rpow_mul_natCast hpos.le]
        norm_num
      _ ≤ _ := (mul_le_mul_of_nonneg_left hcompare (sq_nonneg Cd)).trans_eq (by ring)
  have hCore : IsCompact core := A.compact_core T (le_max_left ..)
  have hCoreInt : IntegrableOn J core μ := hJ.continuousOn.integrableOn_compact hCore
  have hcover : core ∪ S = univ := by
    apply eq_univ_of_forall
    intro q
    by_cases hq : q ∈ core
    · exact Or.inl hq
    · right
      have hq' : q ∈ A.param '' {x : PoleModel | T < ‖x‖} := by simpa [core] using hq
      obtain ⟨x, hx, rfl⟩ := hq'
      change T < e.radius (A.param x)
      rwa [A.radius_eq x ((le_max_left ..).trans_lt hx)]
  simpa [hcover] using hCoreInt.union hTail

/-- The marked normal geometry and the two decay bounds give a uniform inverse-radius
bound on the integrated cutoff error. -/
theorem signedResidual_cutoff_error_bound [CompactSpace M] [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (a : DifferentialForm I (poleOpen p) 1) {Ca Cd R₀ : ℝ} (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd)
    (ha : ∀ x, R₀ ≤ e.radius x → poleResidualPotentialLength (g := g) e a x ≤ Ca * e.radius x ^ (-(3 : ℝ)/2))
    (hd : ∀ x, R₀ ≤ e.radius x → poleResidualDerivativeLength d e a x ≤ Cd * e.radius x ^ (-(5 : ℝ)/2)) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ᶠ R in atTop,
      ‖∫ x, midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂μ‖ ≤ B/R := by
  obtain ⟨K, hK, hgrad⟩ := exists_midpoint_primal_radial_cutoff_bound (g := g) e A F hn ho
  obtain ⟨V, hV, hVol⟩ := signedResidual_annulus_volume_le e A F hn ho
  refine ⟨K * Ca * Cd * V, by positivity, ?_⟩
  filter_upwards [hVol, eventually_gt_atTop (0 : ℝ), eventually_ge_atTop R₀] with R hVr hR hR₀
  exact signedResidual_cutoff_error_le d e a hR hK hCa hCd hV hVr (hgrad R hR)
    (fun x hx => ha x (hR₀.trans hx.1)) (fun x hx => hd x (hR₀.trans hx.1))

private theorem signedResidual_cutoff_error_tendsto (a : DifferentialForm I (poleOpen p) 1)
    (hError : ∃ B : ℝ, 0 ≤ B ∧ ∀ᶠ R in atTop,
      ‖∫ x, midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂μ‖ ≤ B/R) :
    Tendsto (fun R : ℝ => ∫ x, midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂μ)
      atTop (𝓝 0) := by
  obtain ⟨B, _, hBound⟩ := hError
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  apply squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) hBound
  simpa only [mul_zero, ← div_eq_mul_inv] using tendsto_inv_atTop_zero.const_mul B

/-- The integrated signed square of `da` vanishes under the two physical decay bounds
on the original marked end, for any correction `a`. -/
theorem signedResidual_integral_zero [CompactSpace M] [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (a : DifferentialForm I (poleOpen p) 1) {Ca Cd R₀ : ℝ} (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd)
    (ha : ∀ x, R₀ ≤ e.radius x → poleResidualPotentialLength (g := g) e a x ≤ Ca * e.radius x ^ (-(3 : ℝ)/2))
    (hd : ∀ x, R₀ ≤ e.radius x → poleResidualDerivativeLength d e a x ≤ Cd * e.radius x ^ (-(5 : ℝ)/2)) :
    Integrable (midpointPrimalSignedBulk d e a) μ ∧
      (∫ x, midpointPrimalSignedBulk d e a x ∂μ) = 0 :=
  signedResidual_integral_zero_of_cutoff d e A a (signedResidual_bulk_integrable d e A F hn ho a hd)
    (signedResidual_cutoff_error_tendsto d e a (signedResidual_cutoff_error_bound d e A F hn ho a hCa hCd ha hd))

/-- The exact physical residual identity for a supplied self-dual form and the
stated decay of its correction on the original marked end. -/
theorem poleResidualNormEq [CompactSpace M] [T2Space (TangentBundle I M)]
    (atlas : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (A a : DifferentialForm I (poleOpen p) 1) (w : DifferentialForm I (poleOpen p) 2)
    (hω : w = (A + a).exteriorDerivative) (hSelfDual : ∀ x, (tₑ x).formStar (w x) = w x)
    {Ca Cd R₀ : ℝ} (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd)
    (ha : ∀ x, R₀ ≤ e.radius x → poleResidualPotentialLength (g := g) e a x ≤ Ca * e.radius x ^ (-(3 : ℝ)/2))
    (hd : ∀ x, R₀ ≤ e.radius x → poleResidualDerivativeLength d e a x ≤ Cd * e.radius x ^ (-(5 : ℝ)/2)) :
    Integrable (poleResidualEnergy d e (w - poleResidualPositivePart d e A.exteriorDerivative)) μ ∧
    Integrable (poleResidualEnergy d e (poleResidualNegativePart d e A.exteriorDerivative)) μ ∧
    poleResidualL2Norm d e (w - poleResidualPositivePart d e A.exteriorDerivative) =
      poleResidualL2Norm d e (poleResidualNegativePart d e A.exteriorDerivative) :=
  poleResidualNormEq_of_cutoff d e atlas A a w hω hSelfDual
    (signedResidual_bulk_integrable d e atlas F hn ho a hd)
    (signedResidual_cutoff_error_tendsto d e a (signedResidual_cutoff_error_bound d e atlas F hn ho a hCa hCd ha hd))

end SmoothPoincare.MasterTwo
