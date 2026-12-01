import SmoothPoincare.MasterTwo.FirstCapResidualMeasurement

/-! # A projected observation error on the same marked first cap

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Integral.DivergenceTheorem MeasureTheory Set
open scoped InnerProductSpace Manifold ContDiff

namespace SmoothPoincare.MasterTwo

section PhysicalPairing

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {chart : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s)
  (e : MarkedEndRadius I chart) [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "μ" => poleGaugeVolume I e g
local notation "gₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
private abbrev localizedPhysicalScale (x : poleOpen p) : PoleFibreScale :=
  (d.scale x.val).conformal (e.logFactor x)
local notation "tₑ" => localizedPhysicalScale d e

/-- Polarized Stokes on the original puncture for `dC` and `dc`.
Compact support is supplied for the test potential and its derivative.
The other potential may be the original, globally supported correction. -/
theorem firstCapCompactChiralPairings_eq (C c : DifferentialForm I (poleOpen p) 1)
    (hC : HasCompactSupport (fun x : poleOpen p => (show PoleModel [⋀^Fin 1]→L[ℝ] ℝ from C x)))
    (hCd : HasCompactSupport (fun x : poleOpen p =>
      (show PoleModel [⋀^Fin 2]→L[ℝ] ℝ from C.exteriorDerivative x))) :
    (∫ x, (tₑ x).formMetric (poleResidualPositivePart d e C.exteriorDerivative x)
        (poleResidualPositivePart d e c.exteriorDerivative x) ∂μ) =
      ∫ x, (tₑ x).formMetric (poleResidualNegativePart d e C.exteriorDerivative x)
        (poleResidualNegativePart d e c.exteriorDerivative x) ∂μ := by
  let τ := DifferentialForm.wedge C c.exteriorDerivative
  have hτ : HasCompactSupport (fun x : poleOpen p => (show PoleModel [⋀^Fin 3]→L[ℝ] ℝ from τ x)) := by
    apply HasCompactSupport.of_support_subset_isCompact hC
    intro x hx
    apply subset_tsupport (fun x : poleOpen p => (show PoleModel [⋀^Fin 1]→L[ℝ] ℝ from C x))
    contrapose! hx
    let a : PoleModel [⋀^Fin 1]→L[ℝ] ℝ := C x
    let b : PoleTwoForm := c.exteriorDerivative x
    have hz : a = 0 := Function.notMem_support.mp hx
    apply Function.notMem_support.mpr
    change ContinuousAlternatingMap.wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ) = 0
    rw [hz, ← ContinuousAlternatingMap.wedge_productL_apply, map_zero, zero_apply]
  have hDeriv : τ.exteriorDerivative = DifferentialForm.wedge C.exteriorDerivative c.exteriorDerivative := by
    have h := DifferentialForm.exteriorDerivative_wedge C c.exteriorDerivative
    have hre : Fin.finAddFlipAssoc (m := 1) (p := 1) (n := 2) = Equiv.refl (Fin 4) := by
      ext i
      rfl
    rw [hre, DifferentialForm.reindex_refl, DifferentialForm.exteriorDerivative_sq] at h
    change DifferentialForm.reindex (Equiv.refl (Fin 4)) _ = _ at h
    rw [DifferentialForm.reindex_refl] at h
    have hz : DifferentialForm.wedge C (0 : DifferentialForm I (poleOpen p) 3) = 0 := by
      apply ContMDiffSection.ext
      intro x
      change ContinuousAlternatingMap.wedgeProduct (C x) 0 (ContinuousLinearMap.mul ℝ ℝ) = 0
      rw [← ContinuousAlternatingMap.wedge_productL_apply, map_zero]
    rw [hz, smul_zero, add_zero] at h
    exact h
  let P := fun x => (tₑ x).formMetric (poleResidualPositivePart d e C.exteriorDerivative x)
    (poleResidualPositivePart d e c.exteriorDerivative x)
  let N := fun x => (tₑ x).formMetric (poleResidualNegativePart d e C.exteriorDerivative x)
    (poleResidualNegativePart d e c.exteriorDerivative x)
  have hIntegrable (X Y : DifferentialForm I (poleOpen p) 2)
      (hX : ∀ x, C.exteriorDerivative x = 0 → X x = 0) :
      Integrable (fun x => (tₑ x).formMetric (X x) (Y x)) μ := by
    apply Continuous.integrable_of_hasCompactSupport_riemannianVolumeMeasure gₑ
      (continuous_physical_formMetric d e X Y)
    apply HasCompactSupport.of_support_subset_isCompact hCd
    intro x hx
    apply subset_tsupport (fun x : poleOpen p =>
      (show PoleModel [⋀^Fin 2]→L[ℝ] ℝ from C.exteriorDerivative x))
    contrapose! hx
    exact Function.notMem_support.mpr (by rw [hX x (Function.notMem_support.mp hx), map_zero, zero_apply])
  have hP : Integrable P μ := hIntegrable _ _ fun x hx => by
    let a : PoleTwoForm := C.exteriorDerivative x
    have ha : a = 0 := hx
    change (2 : ℝ)⁻¹ • (a + (tₑ x).formStar a) = 0
    simp [ha]
  have hN : Integrable N μ := hIntegrable _ _ fun x hx => by
    let a : PoleTwoForm := C.exteriorDerivative x
    have ha : a = 0 := hx
    change (2 : ℝ)⁻¹ • (a + (-1 : ℝ) • (tₑ x).formStar a) = 0
    simp [ha]
  have hpoint (x : poleOpen p) : markedTopCoefficient d e τ.exteriorDerivative x = P x - N x := by
    rw [hDeriv]
    let a : PoleTwoForm := C.exteriorDerivative x
    let b : PoleTwoForm := c.exteriorDerivative x
    let t := tₑ x
    change poleVolumeCoefficientAt t
      (ContinuousAlternatingMap.wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ)) =
      t.formMetric ((2 : ℝ)⁻¹ • (a + t.formStar a)) ((2 : ℝ)⁻¹ • (b + t.formStar b)) -
      t.formMetric ((2 : ℝ)⁻¹ • (a + (-1 : ℝ) • t.formStar a))
        ((2 : ℝ)⁻¹ • (b + (-1 : ℝ) • t.formStar b))
    rw [poleVolumeCoefficientAt_wedge_two_two]
    have hW := DFunLike.congr_fun (t.formMetric_formStar a) b
    change t.formMetric (t.formStar a) b = t.formWedge a b at hW
    have hS := t.formStar_symmetric a b
    simp only [map_smul, smul_apply, smul_eq_mul, map_add, add_apply]
    rw [hW, ← hS, hW]
    ring
  have h := markedCompactStokes d e τ hτ
  simp_rw [hpoint] at h
  rw [integral_sub hP hN] at h
  exact sub_eq_zero.mp h

end PhysicalPairing

section Observation

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

private theorem firstCapNorm_subProjection_sq (v x : H) (hv : ‖v‖ = 1) :
    ‖x - ⟪v, x⟫_ℝ • v‖ ^ 2 = ‖x‖ ^ 2 - ⟪v, x⟫_ℝ ^ 2 := by
  rw [norm_sub_sq_real, real_inner_smul_right, real_inner_comm x v, norm_smul,
    Real.norm_eq_abs, hv, mul_one, sq_abs]
  ring

/-- Subtract the measured component of the residual and the kernel along the
same known unit direction. The remaining charge is the product of their
projected norms. No completeness or Riesz-existence hypothesis is needed. -/
theorem firstCapProjectedObservation_absBound (v R K : H) (hv : ‖v‖ = 1) :
    |⟪K, R⟫_ℝ - ⟪v, R⟫_ℝ * ⟪v, K⟫_ℝ| ≤
      Real.sqrt (‖R‖ ^ 2 - ⟪v, R⟫_ℝ ^ 2) * Real.sqrt (‖K‖ ^ 2 - ⟪v, K⟫_ℝ ^ 2) := by
  have hPair : ⟪K - ⟪v, K⟫_ℝ • v, R - ⟪v, R⟫_ℝ • v⟫_ℝ =
      ⟪K, R⟫_ℝ - ⟪v, R⟫_ℝ * ⟪v, K⟫_ℝ := by
    simp only [inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right,
      real_inner_self_eq_norm_sq, hv, one_pow, mul_one, real_inner_comm K v]
    ring
  have hResidual : Real.sqrt (‖R‖ ^ 2 - ⟪v, R⟫_ℝ ^ 2) = ‖R - ⟪v, R⟫_ℝ • v‖ := by
    rw [← firstCapNorm_subProjection_sq v R hv, Real.sqrt_sq (norm_nonneg _)]
  have hKernel : Real.sqrt (‖K‖ ^ 2 - ⟪v, K⟫_ℝ ^ 2) = ‖K - ⟪v, K⟫_ℝ • v‖ := by
    rw [← firstCapNorm_subProjection_sq v K hv, Real.sqrt_sq (norm_nonneg _)]
  rw [← hPair, hResidual, hKernel, mul_comm]
  exact abs_real_inner_le_norm _ _

/-- A compact cap direction with zero residual pairing and observation above
`1/2` before normalization removes at least `10⁻⁸` from the squared kernel
budget when its unnormalized norm is below 5000. -/
theorem firstCapOrthogonalObservation_uniformBound {v R K : H} (hv : ‖v‖ = 1)
    (hOrth : ⟪v, R⟫_ℝ = 0) {N q : ℝ} (hN : 0 < N) (hNorm : N < 5000)
    (hq : 1/2 < q) (hMoment : ⟪v, K⟫_ℝ = q / N) :
    |⟪K, R⟫_ℝ| ≤ ‖R‖ * Real.sqrt (‖K‖ ^ 2 - 1/100000000) := by
  have hRatio : (1 / 10000 : ℝ) < q / N := by
    apply (lt_div_iff₀ hN).2
    linarith
  have hSq := pow_lt_pow_left₀ hRatio (by norm_num : 0 ≤ (1/10000 : ℝ)) (by decide : 2 ≠ 0)
  have hDefect : Real.sqrt (‖K‖ ^ 2 - (q / N) ^ 2) ≤
      Real.sqrt (‖K‖ ^ 2 - 1/100000000) := by
    apply Real.sqrt_le_sqrt
    linarith only [hSq]
  have h := firstCapProjectedObservation_absBound v R K hv
  rw [hOrth, zero_mul, sub_zero, zero_pow (by decide : 2 ≠ 0), sub_zero,
    Real.sqrt_sq (norm_nonneg _), hMoment] at h
  exact h.trans (mul_le_mul_of_nonneg_left hDefect (norm_nonneg _))

/-- The fixed cap profile has a uniform lower bound on the two faces and
their corner, as well as in the interior. -/
theorem firstCapLocalizedTrial_half_lt (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    1/2 < pilotProperPatchTrial z := by
  refine lt_of_lt_of_le ?_ (pilotProperPatch_trial_minBound z hz)
  unfold pilotProperPatchTrialMin
  have hs : Real.sqrt (2 : ℝ) < 3/2 := by
    calc
      Real.sqrt (2 : ℝ) < Real.sqrt ((3/2 : ℝ) ^ 2) := Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
      _ = 3/2 := Real.sqrt_sq (by norm_num)
  have he := Real.add_one_le_exp (-Real.sqrt 2 / 8)
  exact (lt_div_iff₀ (by positivity)).2 (by linarith only [hs, he])

/-- On the original two closed faces the cap direction decreases the
retained error coefficient below the former uniform charge of 40. The
physical realization supplies the kernel and compact-trial pairings. -/
theorem firstCapB08_localized_retainedBound
    (v R : H) (K : PilotProductChart → H) (F : PilotProductChart → ℝ)
    (hv : ‖v‖ = 1) (hOrth : ⟪v, R⟫_ℝ = 0) {N : ℝ} (hN : 0 < N) (hNorm : N < 5000)
    (hKernel : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, ‖K z‖ ≤ 40)
    (hMode : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, F z = ⟪K z, R⟫_ℝ)
    (hTrial : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      ⟪v, K z⟫_ℝ = pilotProperPatchTrial z / N)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace) :
    |F z| ≤ (40 - 1/10000000000) * ‖R‖ := by
  have hFrontier : z ∈ frontier pilotProperPatch := pilotProperPatch_frontier ▸ hz
  have hCharge := firstCapOrthogonalObservation_uniformBound hv hOrth hN hNorm
    (firstCapLocalizedTrial_half_lt z (frontier_subset_closure hFrontier)) (hTrial z hz)
  have hSq : ‖K z‖ ^ 2 ≤ (40 : ℝ) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) (hKernel z hz) 2
  have hSqrt : Real.sqrt (‖K z‖ ^ 2 - 1/100000000) ≤ (40 - 1/10000000000 : ℝ) := by
    apply (Real.sqrt_le_iff).2
    constructor
    · norm_num
    · calc
        _ ≤ (40 : ℝ)^2 - 1/100000000 := sub_le_sub_right hSq _
        _ ≤ _ := by norm_num
  rw [hMode z hz, mul_comm (40 - 1/10000000000) ‖R‖]
  exact hCharge.trans (mul_le_mul_of_nonneg_left hSqrt (norm_nonneg _))

end Observation

/-- For the trial perturbation `B = tC`, the cap-only direction accounts
exactly for the trial centre, leaving the original squared residual norm.
The known negative pairing and energy split are supplied by disjointness. -/
theorem firstCapCompactTrial_projectedCancellation
    {t q N E Etrial p centre : ℝ} (hN : 0 < N)
    (hPair : p = -t * N ^ 2) (hCentre : centre = t * q)
    (hEnergy : Etrial ^ 2 = E ^ 2 + t ^ 2 * N ^ 2) :
    centre + p * q / N ^ 2 = 0 ∧ Etrial ^ 2 - p ^ 2 / N ^ 2 = E ^ 2 := by
  rw [hPair, hCentre, hEnergy]
  constructor <;> field_simp [hN.ne'] <;> ring

/-- Interpolate the signed centres on each face and charge the same uniform
projected error once at each point. The minimum principle uses the common
corner as part of the frontier and retains the original strict tail. -/
theorem firstCapLocalizedObservation_faceNetLowerBound
    {f low centre : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    {E charge : ℝ} (hE : E ≤ 1500000000)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - low z| ≤ pilotAngularTailBudget E)
    (hError : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |low z - centre z| ≤ charge)
    {diskNet : Finset pilotProperPatchDiskFace} {angularNet : Finset pilotProperPatchAngularFace}
    {sampleDisk : pilotProperPatchDiskFace → ℝ} {sampleAngular : pilotProperPatchAngularFace → ℝ}
    {mDisk mAngular eDisk eAngular LDisk LAngular ηDisk ηAngular : ℝ}
    (hLDisk : 0 ≤ LDisk) (hLAngular : 0 ≤ LAngular)
    (hCoverDisk : ∀ x ∈ pilotProperPatchDiskFace, ∃ y ∈ diskNet, dist x y ≤ ηDisk)
    (hCoverAngular : ∀ x ∈ pilotProperPatchAngularFace, ∃ y ∈ angularNet, dist x y ≤ ηAngular)
    (hSampleDisk : ∀ y ∈ diskNet, mDisk ≤ sampleDisk y)
    (hSampleAngular : ∀ y ∈ angularNet, mAngular ≤ sampleAngular y)
    (hQuadDisk : ∀ y ∈ diskNet, sampleDisk y - eDisk ≤ centre y)
    (hQuadAngular : ∀ y ∈ angularNet, sampleAngular y - eAngular ≤ centre y)
    (hModDisk : ∀ x ∈ pilotProperPatchDiskFace, ∀ y ∈ diskNet,
      centre y - centre x ≤ LDisk * dist x y)
    (hModAngular : ∀ x ∈ pilotProperPatchAngularFace, ∀ y ∈ angularNet,
      centre y - centre x ≤ LAngular * dist x y)
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    min (mDisk - eDisk - LDisk * ηDisk) (mAngular - eAngular - LAngular * ηAngular) -
      charge - 1/256 < f z := by
  have hDisk := fun (w : PilotProductChart) (hw : w ∈ pilotProperPatchDiskFace) =>
    firstCapMeasuredFace_netLowerBound diskNet sampleDisk hLDisk hCoverDisk hSampleDisk hQuadDisk hModDisk hw
  have hAngular := fun (w : PilotProductChart) (hw : w ∈ pilotProperPatchAngularFace) =>
    firstCapMeasuredFace_netLowerBound angularNet sampleAngular hLAngular hCoverAngular
      hSampleAngular hQuadAngular hModAngular hw
  simpa only [one_mul] using firstCapRetainedFace_lowerBound hc hd hL (Etrial := charge) (C := 1) hE hTail
    (by simpa only [one_mul] using hError) hDisk hAngular z hz

end SmoothPoincare.MasterTwo
