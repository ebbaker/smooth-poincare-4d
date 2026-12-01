import SmoothPoincare.MasterTwo.SignedMarkedNet
import SmoothPoincare.MasterTwo.ProperPatchTailBudget
import SmoothPoincare.MasterTwo.ProperPatchTrace
import Mathlib.Analysis.Complex.Exponential
import Mathlib.MeasureTheory.Integral.Prod

/-! # Signed first-cap measurements from a corrected global trial

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The trial change keeps the original pole member. The cap comparison uses its
physical product measure and an observation normalized on the actual scalar.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Metric Set
open scoped Manifold ContDiff Topology ENNReal RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

section MarkedResidual

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [CompactSpace M] [T2Space (TangentBundle I M)] {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s)
  (e : MarkedEndRadius I C) [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "μ" => poleGaugeVolume I e g

/-- Replacing the trial by `A + B` changes the decaying correction to `a - B`.
Its end agrees with `a`, and the weighted solution with the original mark
remains exactly the same two-form. -/
theorem firstCapCorrectedTrialResidualNormEq
    (atlas : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (u : s.negativeResidue) (field : {w : poleSpace I d // C.HasMarkedPrincipalPart F w.val u.val})
    (A a B : DifferentialForm I (poleOpen p) 1) (hfield : field.val.val = (A + a).exteriorDerivative)
    {Ca Cd R₀ : ℝ} (hCa : 0 ≤ Ca) (hCd : 0 ≤ Cd)
    (ha : ∀ x, R₀ ≤ e.radius x → poleResidualPotentialLength (g := g) e a x ≤
      Ca * e.radius x ^ (-(3 : ℝ)/2))
    (hd : ∀ x, R₀ ≤ e.radius x → poleResidualDerivativeLength d e a x ≤
      Cd * e.radius x ^ (-(5 : ℝ)/2))
    (hB : ∀ x, R₀ ≤ e.radius x → B x = 0 ∧ B.exteriorDerivative x = 0) :
    Integrable (poleResidualEnergy d e
      (field.val.val - poleResidualPositivePart d e (A + B).exteriorDerivative)) μ ∧
    Integrable (poleResidualEnergy d e (poleResidualNegativePart d e (A + B).exteriorDerivative)) μ ∧
    poleResidualL2Norm d e (field.val.val - poleResidualPositivePart d e (A + B).exteriorDerivative) =
      poleResidualL2Norm d e (poleResidualNegativePart d e (A + B).exteriorDerivative) := by
  have hsum : A + B + (a - B) = A + a := by abel
  have hderiv : (a - B).exteriorDerivative = a.exteriorDerivative - B.exteriorDerivative := by
    apply eq_sub_of_add_eq
    rw [← DifferentialForm.exteriorDerivative_add, sub_add_cancel]
  apply markedPoleResidualNormEq d e atlas F hn ho u field (A + B) (a - B)
    (by rw [hsum]; exact hfield) hCa hCd
  · intro x hx
    have heq : (a - B) x = a x := by
      rw [DifferentialForm.sub_apply, (hB x hx).1, smul_zero, add_zero]
    unfold poleResidualPotentialLength polePotentialSharp
    rw [heq]
    exact ha x hx
  · intro x hx
    have heq : (a - B).exteriorDerivative x = a.exteriorDerivative x := by
      rw [hderiv, DifferentialForm.sub_apply, (hB x hx).2, smul_zero, add_zero]
    unfold poleResidualDerivativeLength midpointPrimalBulk
    rw [heq]
    exact hd x hx

private abbrev firstCapPhysicalScale (x : poleOpen p) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)

omit [I.Boundaryless] [CompactSpace M] [T2Space (TangentBundle I M)] in
/-- The scalar error tested against a physical unit two-form on a local
observation domain costs at most the full physical residual. For a self-dual
test, the oriented wedge coefficient is the ordinary metric projection. -/
theorem firstCapPhysicalProjectionL2_le
    (R J : DifferentialForm I (poleOpen p) 2) (S : Set (poleOpen p))
    (hR : Integrable (poleResidualEnergy d e R) μ)
    (hJ : ∀ᵐ x ∂(μ).restrict S,
      (firstCapPhysicalScale d e x).formMetric (J x) (J x) = 1)
    (hmeas : AEStronglyMeasurable (fun x =>
      (firstCapPhysicalScale d e x).formWedge (R x) (J x)) ((μ).restrict S)) :
    Real.sqrt (∫ x in S, ((firstCapPhysicalScale d e x).formWedge (R x) (J x))^2 ∂μ) ≤
      poleResidualL2Norm d e R := by
  let q (x : poleOpen p) := (firstCapPhysicalScale d e x).formWedge (R x) (J x)
  have hq : ∀ᵐ x ∂(μ).restrict S, q x ^ 2 ≤ poleResidualEnergy d e R x := by
    filter_upwards [hJ] with x hx
    let t := firstCapPhysicalScale d e x
    have h := t.formWedge_abs_le (R x) (J x)
    change |q x| ≤ Real.sqrt (t.formMetric (R x) (R x)) * Real.sqrt (t.formMetric (J x) (J x)) at h
    change t.formMetric (J x) (J x) = 1 at hx
    rw [hx, Real.sqrt_one, mul_one] at h
    change q x ^ 2 ≤ t.formMetric (R x) (R x)
    simpa only [sq_abs, Real.sq_sqrt (t.formMetric_nonneg _)] using
      pow_le_pow_left₀ (abs_nonneg _) h 2
  have hqi : Integrable (fun x => q x ^ 2) ((μ).restrict S) := by
    have hsq : AEStronglyMeasurable (fun x => q x ^ 2) ((μ).restrict S) := by
      have hfun : (fun x => q x ^ 2) = q * q := by
        funext x
        exact pow_two _
      rw [hfun]
      exact hmeas.mul hmeas
    apply hR.restrict.mono' hsq
    filter_upwards [hq] with x hx
    simpa only [Real.norm_of_nonneg (sq_nonneg (q x))] using hx
  unfold poleResidualL2Norm
  apply Real.sqrt_le_sqrt
  exact (integral_mono_ae hqi hR.restrict hq).trans
    (setIntegral_le_integral hR (Filter.Eventually.of_forall fun x =>
      (firstCapPhysicalScale d e x).formMetric_nonneg _))

end MarkedResidual

/-- A radial weight proportional to the circular-mean profile reproduces its
central coefficient. The radial measure includes the polar area factor. -/
theorem firstCapNormalizedRadialMoment {α : Type*} [MeasurableSpace α]
    {μ : Measure α} {v m : α → ℝ} {g : ℝ}
    (hmean : ∀ᵐ r ∂μ, m r = v r * g) (hw : 0 < ∫ r, v r ^ 2 ∂μ) :
    (∫ r, v r * m r ∂μ) / (∫ r, v r ^ 2 ∂μ) = g := by
  have hmul : (∫ r, v r * m r ∂μ) = (∫ r, v r ^ 2 ∂μ) * g := by
    rw [← integral_mul_const]
    apply integral_congr_ae
    filter_upwards [hmean] with r hr
    rw [hr]
    ring
  rw [hmul, mul_comm, mul_div_cancel_right₀ _ hw.ne']

/-- The normalized mode kernel has squared physical norm `1/w` when the
angular basis element has squared norm one. -/
theorem firstCapModeKernel_sqIntegral {P S : Type*} [MeasurableSpace P] [MeasurableSpace S]
    {μ : Measure P} {ν : Measure S} [SFinite μ] [SFinite ν] {v : P → ℝ} {Y : S → ℝ} {w : ℝ}
    (hw : 0 < w) (hv : (∫ x, v x ^ 2 ∂μ) = w) (hY : (∫ y, Y y ^ 2 ∂ν) = 1) :
    (∫ z, ((v z.1 * Y z.2) / w)^2 ∂μ.prod ν) = w⁻¹ := by
  calc
    _ = ∫ z, (v z.1 ^ 2 / w ^ 2) * Y z.2 ^ 2 ∂μ.prod ν := by
      apply integral_congr_ae
      filter_upwards with z
      ring
    _ = (∫ x, v x ^ 2 / w ^ 2 ∂μ) * (∫ y, Y y ^ 2 ∂ν) :=
      integral_prod_mul (μ := μ) (ν := ν) (fun x : P => v x ^ 2 / w ^ 2) (fun y : S => Y y ^ 2)
    _ = w⁻¹ := by
      rw [integral_div, hv, hY, mul_one]
      field_simp

/-- A normalized signed observation of the actual field is enclosed by its
trial observation and the local scalar error times the test's physical norm. -/
theorem firstCapMeasuredMoment_error_le {α : Type*} [MeasurableSpace α]
    {μ : Measure α} {f q k : α → ℝ} {m C E : ℝ}
    (hf : MemLp f 2 μ) (hq : MemLp q 2 μ) (hk : MemLp k 2 μ)
    (hm : m = ∫ x, k x * f x ∂μ)
    (hC : Real.sqrt (∫ x, k x ^ 2 ∂μ) ≤ C)
    (hE : Real.sqrt (∫ x, (f x - q x) ^ 2 ∂μ) ≤ E) :
    |m - (∫ x, k x * q x ∂μ)| ≤ C * E := by
  have hfq : MemLp (f - q) 2 μ := hf.sub hq
  have hk' : MemLp k (ENNReal.ofReal (2 : ℝ)) μ := by simpa using hk
  have hfq' : MemLp (f - q) (ENNReal.ofReal (2 : ℝ)) μ := by simpa using hfq
  have hkf : Integrable (fun x => k x * f x) μ := hk.integrable_mul hf
  have hkq : Integrable (fun x => k x * q x) μ := hk.integrable_mul hq
  have hfirst : m - (∫ x, k x * q x ∂μ) = ∫ x, k x * (f x - q x) ∂μ := by
    rw [hm, ← integral_sub hkf hkq]
    simp_rw [mul_sub]
  rw [hfirst]
  calc
    _ ≤ ∫ x, ‖k x‖ * ‖f x - q x‖ ∂μ := by
      simpa only [norm_mul, Real.norm_eq_abs] using
        (norm_integral_le_integral_norm (μ := μ) (fun x => k x * (f x - q x)))
    _ ≤ Real.sqrt (∫ x, k x ^ 2 ∂μ) * Real.sqrt (∫ x, (f x - q x) ^ 2 ∂μ) := by
      simpa only [Pi.sub_apply, ← Real.sqrt_eq_rpow, Real.rpow_two, Real.norm_eq_abs, sq_abs] using
        integral_mul_norm_le_Lp_mul_Lq Real.HolderConjugate.two_two hk' hfq'
    _ ≤ C * E := mul_le_mul hC hE (Real.sqrt_nonneg _) ((Real.sqrt_nonneg _).trans hC)

/-- The degree-zero observation is exactly zero for every integrable base
weight. The geometric input is the period of the oriented fibre restriction. -/
theorem firstCapZeroDegreeMoment {P S : Type*} [MeasurableSpace P] [MeasurableSpace S]
    {μ : Measure P} {ν : Measure S} [SFinite μ] [SFinite ν] {f : P × S → ℝ} (k : P → ℝ)
    (hi : Integrable (fun z => k z.1 * (f z / Real.sqrt (4 * Real.pi))) (μ.prod ν))
    (hperiod : ∀ x, (∫ n, f (x,n) / Real.sqrt 2 ∂ν) = 0) :
    (∫ z, k z.1 * (f z / Real.sqrt (4 * Real.pi)) ∂μ.prod ν) = 0 := by
  have hmean (x : P) : (∫ n, f (x,n) ∂ν) = 0 := by
    have h := hperiod x
    rw [integral_div] at h
    exact (div_eq_zero_iff.mp h).resolve_right (by positivity)
  rw [integral_prod _ hi]
  simp_rw [integral_const_mul, integral_div, hmean, zero_div, mul_zero, integral_zero]

/-- Interpolate the signed trial volume observations on a whole closed face.
The modulus concerns those observations at the moving centres. -/
theorem firstCapMeasuredFace_netLowerBound
    {face : Set PilotProductChart} {moment : PilotProductChart → ℝ}
    (net : Finset face) (sample : face → ℝ) {m e L η : ℝ} (hL : 0 ≤ L)
    (hcover : ∀ x ∈ face, ∃ y ∈ net, dist x (y : PilotProductChart) ≤ η)
    (hsample : ∀ y ∈ net, m ≤ sample y)
    (herror : ∀ y ∈ net, sample y - e ≤ moment y)
    (hmod : ∀ x ∈ face, ∀ y ∈ net, moment y - moment x ≤ L * dist x (y : PilotProductChart))
    {z : PilotProductChart} (hz : z ∈ face) : m - e - L * η ≤ moment z := by
  obtain ⟨y, hy, hd⟩ := hcover z hz
  linarith only [hsample y hy, herror y hy, hmod z hz y hy, mul_le_mul_of_nonneg_left hd hL]

/-- Lower trial moment bounds on both closed faces, after interpolation, give
one signed lower bound through their common corner and the patch closure. -/
theorem firstCapRetainedFace_lowerBound
    {f low moment : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    {E Etrial C diskMargin angularMargin : ℝ} (hE : E ≤ 1500000000)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - low z| ≤ pilotAngularTailBudget E)
    (hMoment : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |low z - moment z| ≤ C * Etrial)
    (hDisk : ∀ z ∈ pilotProperPatchDiskFace, diskMargin ≤ moment z)
    (hAngular : ∀ z ∈ pilotProperPatchAngularFace, angularMargin ≤ moment z)
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    min diskMargin angularMargin - C * Etrial - 1/256 < f z := by
  have bound (w : PilotProductChart) (hw : w ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace)
      {m : ℝ} (hm : m ≤ moment w) : m - C * Etrial - pilotAngularTailBudget E ≤ f w := by
    linarith only [(abs_le.mp (hTail w hw)).1, (abs_le.mp (hMoment w hw)).1, hm]
  have h := pilotProperPatch_lowerBound hc hd hL
    (fun w hw => bound w (Or.inl hw) (hDisk w hw))
    (fun w hw => bound w (Or.inr hw) (hAngular w hw)) z hz
  rw [min_sub_sub_right, min_sub_sub_right] at h
  exact (sub_lt_sub_left (pilotAngularTailBudget_lt hE) _).trans_le h

/-- A signed centre whose magnitude is controlled by the compact trial's own
chiral norm cannot give a positive margin when charged the full residual. -/
theorem firstCapLocalizedTrial_signedTestFails {m C Ecompact Etrial : ℝ}
    (hC : 0 ≤ C) (hcompact : |m| ≤ C * Ecompact) (htrial : Ecompact ≤ Etrial) :
    m - C * Etrial ≤ 0 ∧ -m - C * Etrial ≤ 0 := by
  have h := hcompact.trans (mul_le_mul_of_nonneg_left htrial hC)
  constructor <;> linarith only [(abs_le.mp h).1, (abs_le.mp h).2]

/-- A positive signed margin after the global error charge requires strict
negative coupling to the original negative-chiral residual. -/
theorem firstCapTrial_negativeResidualCoupling_of_signedMargin {m C E Ecompact Etrial J : ℝ}
    (hC : 0 < C) (htrial : 0 ≤ Etrial) (hcompact : |m| ≤ C * Ecompact)
    (hmargin : 0 < m - C * Etrial) (hsplit : Etrial^2 = E^2 + Ecompact^2 + 2 * J) :
    J < -(E^2) / 2 := by
  have hm := (sub_pos.mp hmargin).trans_le ((le_abs_self _).trans hcompact)
  have hlt : Etrial < Ecompact := (mul_lt_mul_iff_of_pos_left hC).mp hm
  have hsq : Etrial^2 < Ecompact^2 := pow_lt_pow_left₀ hlt htrial (by decide)
  linarith only [hsq, hsplit]

/-- The original B08 residual upper bound and disjoint compact correction
give a numerical enclosure about the exact degree-one trial centre.
The physical retained moment comparison is supplied on both closed faces. -/
theorem firstCapB08_compactTrial_retainedInterval {F : PilotProductChart → ℝ}
    {E Ecompact Etrial : ℝ} (hE : E^2 < 2 * 10^18 + 1)
    (hcompact : 0 ≤ Ecompact) (hcompactBound : Ecompact < 5000)
    (hsplit : Etrial^2 = E^2 + Ecompact^2)
    (hmoment : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |F z - pilotProperPatchTrial z| ≤ 40 * Etrial)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace) :
    pilotProperPatchTrial z - 56600000000 < F z ∧
      F z < pilotProperPatchTrial z + 56600000000 := by
  have hCompactSq : Ecompact^2 < (5000 : ℝ)^2 :=
    pow_lt_pow_left₀ hcompactBound hcompact (by decide)
  have hTrialSq : Etrial^2 < (1415000000 : ℝ)^2 := by
    calc
      Etrial^2 = E^2 + Ecompact^2 := hsplit
      _ < 2 * 10^18 + 1 + (5000 : ℝ)^2 := add_lt_add hE hCompactSq
      _ < (1415000000 : ℝ)^2 := by norm_num
  have hTrial : Etrial < 1415000000 := by
    by_contra! h
    exact hTrialSq.not_ge (pow_le_pow_left₀ (by positivity) h 2)
  have hCost : 40 * Etrial < 56600000000 := by linarith only [hTrial]
  exact ⟨by linarith only [(abs_lt.mp ((hmoment z hz).trans_lt hCost)).1],
    by linarith only [(abs_lt.mp ((hmoment z hz).trans_lt hCost)).2]⟩

/-- The positive trial centre cannot pass the two-sided `40 * Etrial` charge,
even with exact volume observations on the two complete faces. -/
theorem firstCapB08_compactTrial_signedChargeFails {Etrial : ℝ}
    (hEtrial : 0 ≤ Etrial) (hResidualFloor : 191 < Etrial^2)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace) :
    520 < 40 * Etrial ∧
      pilotProperPatchTrial z - 40 * Etrial < 0 ∧ -pilotProperPatchTrial z - 40 * Etrial < 0 := by
  have hCost : 520 < 40 * Etrial := by
    have h13 : 13 < Etrial := by
      by_contra! h
      have hs := pow_le_pow_left₀ hEtrial h 2
      linarith only [hs, hResidualFloor]
    linarith only [h13]
  have hRealSqrt : Real.sqrt (2 : ℝ) < 3/2 := by
    have hs := Real.sqrt_lt_sqrt (by norm_num : (0 : ℝ) ≤ 2)
      (show (2 : ℝ) < (3/2)^2 by norm_num)
    rwa [Real.sqrt_sq (by norm_num)] at hs
  have hExp : Real.exp (Real.sqrt 2 / 8) ≤ 16/13 := by
    have hBound := Real.exp_bound_div_one_sub_of_interval
      (x := (3/16 : ℝ)) (by norm_num) (by norm_num)
    norm_num at hBound
    exact (Real.exp_le_exp.mpr (by linarith only [hRealSqrt])).trans hBound
  have hMax : pilotProperPatchDiskMax < 2 := by
    unfold pilotProperPatchDiskMax
    calc
      _ ≤ (3/2 : ℝ) * (16/13) := mul_le_mul hRealSqrt.le hExp (by positivity) (by norm_num)
      _ < 2 := by norm_num
  have hAngToDisk : pilotProperPatchAngularMax ∈ pilotProperPatchTrial '' pilotProperPatchDiskFace :=
    image_mono (show pilotProperPatchCorner ⊆ pilotProperPatchDiskFace from inter_subset_left)
      pilotProperPatch_corner_max.1
  have hTrialUpper : pilotProperPatchTrial z ≤ pilotProperPatchDiskMax := by
    rcases hz with hDisk | hAngular
    · exact pilotProperPatch_disk_max.2 ⟨z, hDisk, rfl⟩
    · exact (pilotProperPatch_angular_max.2 ⟨z, hAngular, rfl⟩).trans
        (pilotProperPatch_disk_max.2 hAngToDisk)
  have hFrontier : z ∈ frontier pilotProperPatch := pilotProperPatch_frontier ▸ hz
  have hTrialPos : 0 < pilotProperPatchTrial z := by
    have hMin : 0 < pilotProperPatchTrialMin := by unfold pilotProperPatchTrialMin; positivity
    exact hMin.trans_le (pilotProperPatch_trial_minBound z (frontier_subset_closure hFrontier))
  exact ⟨hCost, by linarith only [hCost, hTrialUpper, hMax], by linarith only [hCost, hTrialPos]⟩

end SmoothPoincare.MasterTwo
