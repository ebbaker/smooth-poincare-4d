import SmoothPoincare

/-! Independent bounded E applications for Edward B. Baker III with OpenAI Codex
assistance, 30 November 2026, America/New_York. Starting checkout `31ec30b9`.
Lead selected GPT-6.2 Astra/ultra. Review routing was GPT-6.2 Sol/ultra.
Actual serving settings unavailable. -/

noncomputable section

open CategoryTheory CategoryTheory.Limits DifferentialGeometry
open DifferentialGeometry.Topology.SingularPair
open Bundle
open Filter InnerProductSpace MeasureTheory Metric Set
open scoped Bundle ContDiff ContinuousMap Manifold RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo.CompactTwoFirstCapReplay

/-- Test the actual integral singular chains of the first edition's carrier
with a real-valued cocycle and record its real one-cochain primitive. -/
theorem first_edition_real_cocycle (M : SmoothPoincare.OrientedHomotopyFourSphere)
    (z : (singularChains integerCoefficients (TopCat.of M.Carrier)).X 2 ⟶
      compactPeriodRealCoefficients)
    (hz : (singularChains integerCoefficients (TopCat.of M.Carrier)).d 3 2 ≫ z = 0) :
    ∃ a : (singularChains integerCoefficients (TopCat.of M.Carrier)).X 1 ⟶
      compactPeriodRealCoefficients,
      (singularChains integerCoefficients (TopCat.of M.Carrier)).d 2 1 ≫ a = z := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  exact exists_real_singular_one_cochain_of_homotopySphere sphereType z hz

/-- On that same closed smooth carrier, periods of any closed two-form
vanish and yield an actual smooth one-form primitive with the comparison data. -/
theorem first_edition_smooth_primitive (M : SmoothPoincare.OrientedHomotopyFourSphere)
    (P : CompactDegreeTwoPeriodData (𝓡 4) M.Carrier)
    (b : DifferentialForm (𝓡 4) M.Carrier 2) (hb : b.exteriorDerivative = 0) :
    P.homologyPeriod b hb = 0 ∧ ∃ a : DifferentialForm (𝓡 4) M.Carrier 1,
      a.exteriorDerivative = b := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hsing := isZero_compact_singularHomology_two sphereType compactPeriodRealCoefficients
  obtain ⟨φ, hφ⟩ := P.exists_singularHomologyPeriod b hb
  have hzero : P.homologyPeriod b hb = 0 := by
    rw [← hφ, hsing.eq_zero_of_src φ]
    exact comp_zero
  have hexact := P.exact_iff_homologyPeriod_eq_zero b hb
  have ha := hexact.mpr hzero
  exact ⟨hexact.mp ha, ha⟩

/-- For a coordinate three-box the normal-axis face signs are `+`, `-`, `+`,
with upper minus lower for each axis prior to applying its sign. -/
theorem two_form_coordinate_box_signs (a b : Fin 3 → ℝ) (hab : a ≤ b)
    (α : (Fin 3 → ℝ) → (Fin 3 → ℝ) [⋀^Fin 2]→L[ℝ] ℝ) (hα : ContDiff ℝ 1 α) :
    let e := fun i : Fin 3 => Pi.single i (1 : ℝ)
    let face (i : Fin 3) (t : ℝ) := ∫ y in Icc (a ∘ i.succAbove) (b ∘ i.succAbove),
      α (i.insertNth t y) (i.removeNth e)
    (∫ x in Icc a b, extDeriv α x e) =
      (face 0 (b 0) - face 0 (a 0)) - (face 1 (b 1) - face 1 (a 1)) +
        (face 2 (b 2) - face 2 (a 2)) := by
  have h := integral_extDeriv_coordinateBox (n := 2) a b hab α hα
  dsimp at h ⊢
  norm_num [Fin.sum_univ_three, integral_neg] at h ⊢
  linarith only [h]

/-- Recheck the three face signs after pullback of a smooth two-form on a
manifold into the same coordinate cube. -/
theorem two_form_smooth_cube_signs {V H M : Type*}
    [NormedAddCommGroup V] [NormedSpace ℝ V] [TopologicalSpace H] [TopologicalSpace M]
    [ChartedSpace H M] {I : ModelWithCorners ℝ V H} [IsManifold I ∞ M] [BoundarylessManifold I M]
    (α : DifferentialForm I M 2) (σ : (Fin 3 → ℝ) → M)
    (hσ : ContMDiff 𝓘(ℝ, Fin 3 → ℝ) I ∞ σ)
    (a b : Fin 3 → ℝ) (hab : a ≤ b) :
    let e := fun i : Fin 3 => Pi.single i (1 : ℝ)
    let τ := DifferentialForm.pullback σ hσ α
    let face (i : Fin 3) (t : ℝ) := ∫ y in Icc (a ∘ i.succAbove) (b ∘ i.succAbove),
      τ (i.insertNth t y) (i.removeNth e)
    (∫ x in Icc a b, DifferentialForm.pullback σ hσ α.exteriorDerivative x e) =
      (face 0 (b 0) - face 0 (a 0)) - (face 1 (b 1) - face 1 (a 1)) +
        (face 2 (b 2) - face 2 (a 2)) := by
  have h := integral_exteriorDerivative_smoothCube (n := 2) α σ hσ a b hab
  dsimp at h ⊢
  norm_num [Fin.sum_univ_three, integral_neg] at h ⊢
  linarith only [h]

section MarkedInverse

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless]
  [T2Space M] {p : M} [T2Space (TangentBundle I M)] [CompactSpace M]
  [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- Every target in the original real completion has a unique preimage at −1
under the compact-period and two weighted analytic suppliers. -/
theorem unique_original_solution_at_neg_one (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3 / 2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F)
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    (P : CompactDegreeTwoPeriodData I M)
    (target : PoleGaugeL2Completion I d e (-1)) :
    ∃! a : PoleGaugeSobolevCompletion I e g (-1), markedGaugeRealization d e (-1) a = target := by
  have hseg : (∀ σ ∈ uIcc (3 / 2 : ℝ) (-(-1)), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ) := by
    simpa only [neg_neg] using stability
  obtain ⟨E, hE⟩ := N.inverse_of_compact_periods_on_normal_end (-1)
    (by norm_num) (by norm_num) fredholm hseg F hn ho hpos sphereType P
  refine ⟨E.symm target, ?_, ?_⟩
  · rw [← hE]
    exact E.apply_symm_apply target
  · intro a ha
    rw [← hE] at ha
    apply E.injective
    exact ha.trans (E.apply_symm_apply target).symm

end MarkedInverse

/-- At −1 the physical target and complementary adjoint weights are both −2. -/
theorem compact_inverse_weight_pair {r : ℝ} (hr : 0 < r) :
    ((-1 : ℝ) - 1 = -2) ∧ endAdjointWeight (-1) = -2 ∧
      r ^ (-4 : ℝ) * (r ^ (2 : ℝ) * r ^ (2 : ℝ)) = 1 := by
  refine ⟨by norm_num, by norm_num [endAdjointWeight], ?_⟩
  simpa only [show -((-1 : ℝ) - 1) = 2 by norm_num,
    show -endAdjointWeight (-1) = 2 by norm_num [endAdjointWeight]] using
    endAdjointWeight_density_product hr (-1)

section MarkedResidual

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [CompactSpace M] [T2Space (TangentBundle I M)] {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {d : RiemannianHodgeContract I g ν p s}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}

/-- Reuse the exact marked correction and check the squared energy budget of
a changed trial whose added one-form and exterior derivative vanish on the end. -/
theorem corrected_trial_same_member_squared_error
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
    poleResidualL2Norm d e (field.val.val - poleResidualPositivePart d e (A + B).exteriorDerivative) ^ 2 =
      poleResidualL2Norm d e (poleResidualNegativePart d e (A + B).exteriorDerivative) ^ 2 := by
  obtain ⟨_, _, h⟩ := firstCapCorrectedTrialResidualNormEq d e atlas F hn ho u field
    A a B hfield hCa hCd ha hd hB
  rw [h]

end MarkedResidual

/-- Check the reciprocal squared norm for a normalized product mode with a
base squared mass of sixteen and angular squared mass one. -/
theorem mode_kernel_reciprocal_test {P S : Type*} [MeasurableSpace P] [MeasurableSpace S]
    {μ : Measure P} {ν : Measure S} [SFinite μ] [SFinite ν] {v : P → ℝ} {Y : S → ℝ}
    (hv : (∫ x, v x ^ 2 ∂μ) = 16) (hY : (∫ y, Y y ^ 2 ∂ν) = 1) :
    (∫ z, ((v z.1 * Y z.2) / 16)^2 ∂μ.prod ν) = 1/16 := by
  simpa only [one_div] using firstCapModeKernel_sqIntegral (by norm_num) hv hY

/-- The same trial observations supply separate covering nets on the two
actual faces. The supplied normalization ties every retained readout to
the same physical field, including at the common corner. -/
theorem signed_volume_nets_to_closed_patch {α : Type*} [MeasurableSpace α]
    {μ : Measure α} {actual trial : α → ℝ} {kernel : PilotProductChart → α → ℝ}
    {f low : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    (hactual : MemLp actual 2 μ) (htrial : MemLp trial 2 μ)
    (hEtrial : Real.sqrt (∫ x, (actual x - trial x)^2 ∂μ) ≤ 1 / 10240)
    (hkernel : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      MemLp (kernel z) 2 μ ∧ Real.sqrt (∫ x, kernel z x ^ 2 ∂μ) ≤ 40)
    (hnorm : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      low z = ∫ x, kernel z x * actual x ∂μ)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - low z| ≤ pilotAngularTailBudget 1500000000)
    (diskNet : Finset pilotProperPatchDiskFace) (angularNet : Finset pilotProperPatchAngularFace)
    (diskSample : pilotProperPatchDiskFace → ℝ) (angularSample : pilotProperPatchAngularFace → ℝ)
    (hdcover : ∀ z ∈ pilotProperPatchDiskFace, ∃ y ∈ diskNet, dist z (y : PilotProductChart) ≤ 1/4096)
    (hacover : ∀ z ∈ pilotProperPatchAngularFace, ∃ y ∈ angularNet, dist z (y : PilotProductChart) ≤ 1/4096)
    (hdsample : ∀ y ∈ diskNet, 1/32 + 1/2048 ≤ diskSample y)
    (hasample : ∀ y ∈ angularNet, 1/64 + 1/2048 ≤ angularSample y)
    (hderror : ∀ y ∈ diskNet, diskSample y - 1/4096 ≤ ∫ x, kernel y x * trial x ∂μ)
    (haerror : ∀ y ∈ angularNet, angularSample y - 1/4096 ≤ ∫ x, kernel y x * trial x ∂μ)
    (hdmod : ∀ z ∈ pilotProperPatchDiskFace, ∀ y ∈ diskNet,
      (∫ x, kernel y x * trial x ∂μ) - (∫ x, kernel z x * trial x ∂μ) ≤ dist z (y : PilotProductChart))
    (hamod : ∀ z ∈ pilotProperPatchAngularFace, ∀ y ∈ angularNet,
      (∫ x, kernel y x * trial x ∂μ) - (∫ x, kernel z x * trial x ∂μ) ≤ dist z (y : PilotProductChart)) :
    (∀ z ∈ closure pilotProperPatch, 1/128 < f z) ∧
      ∀ z ∈ pilotProperPatchCorner, 1/128 < f z := by
  let moment (z : PilotProductChart) := ∫ x, kernel z x * trial x ∂μ
  have hm (z : PilotProductChart) (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace) :
      |low z - moment z| ≤ 40 * (1/10240 : ℝ) :=
    firstCapMeasuredMoment_error_le hactual htrial (hkernel z hz).1 (hnorm z hz)
      (hkernel z hz).2 hEtrial
  have hdisk (z : PilotProductChart) (hz : z ∈ pilotProperPatchDiskFace) :
      1/32 ≤ moment z := by
    have h := firstCapMeasuredFace_netLowerBound (moment := moment) diskNet diskSample
      (L := 1) (by norm_num) hdcover hdsample hderror
      (fun z hz y hy => by simpa [moment] using hdmod z hz y hy) hz
    norm_num at h
    exact h
  have hangular (z : PilotProductChart) (hz : z ∈ pilotProperPatchAngularFace) :
      1/64 ≤ moment z := by
    have h := firstCapMeasuredFace_netLowerBound (moment := moment) angularNet angularSample
      (L := 1) (by norm_num) hacover hasample haerror
      (fun z hz y hy => by simpa [moment] using hamod z hz y hy) hz
    norm_num at h
    exact h
  have hclose (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) : 1/128 < f z := by
    have h := firstCapRetainedFace_lowerBound hc hd hL (le_refl (1500000000 : ℝ))
      hTail hm hdisk hangular z hz
    norm_num [min_def] at h
    exact h
  refine ⟨hclose, fun z hz => hclose z (frontier_subset_closure ?_)⟩
  rw [pilotProperPatch_frontier]
  exact Or.inr hz.2

/-- Either choice of sign fails for a localized readout fully charged to its
own energy as part of the trial residual. -/
theorem localized_readout_fails_at_forty {m Ecompact Etrial : ℝ}
    (hm : |m| ≤ 40 * Ecompact) (htrial : Ecompact ≤ Etrial) :
    m - 40 * Etrial - 1/256 < 0 ∧ -m - 40 * Etrial - 1/256 < 0 := by
  obtain ⟨hpos, hneg⟩ := firstCapLocalizedTrial_signedTestFails (by norm_num) hm htrial
  constructor <;> linarith only [hpos, hneg]

/-- The realized degree-one trial has positive readout below two on both
faces. Its charged residual radius exceeds 520. -/
theorem explicit_local_trial_interval_crosses_zero {z : PilotProductChart}
    (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace)
    {Etrial : ℝ} (hnonneg : 0 ≤ Etrial) (henergy : 191 < Etrial^2) :
    0 < pilotProperPatchTrial z ∧ pilotProperPatchTrial z < 2 ∧ 520 < 40 * Etrial ∧
      pilotProperPatchTrial z - 40 * Etrial < 0 ∧ 0 < pilotProperPatchTrial z + 40 * Etrial := by
  have hfront : z ∈ frontier pilotProperPatch := by rwa [pilotProperPatch_frontier]
  have hpos : 0 < pilotProperPatchTrial z :=
    (show 0 < pilotProperPatchTrialMin by unfold pilotProperPatchTrialMin; positivity).trans_le
      (pilotProperPatch_trial_minBound z (frontier_subset_closure hfront))
  have hs : Real.sqrt 2 < 3 / 2 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have hexp : Real.exp (Real.sqrt 2 / 8) ≤ 16 / 13 := by
    apply (Real.exp_le_exp.mpr (show Real.sqrt 2 / 8 ≤ 3 / 16 by linarith only [hs])).trans
    have h := Real.exp_bound_div_one_sub_of_interval
      (show (0 : ℝ) ≤ 3/16 by norm_num) (show (3/16 : ℝ) < 1 by norm_num)
    norm_num at h
    exact h
  have hmax : pilotProperPatchDiskMax < 2 := by
    unfold pilotProperPatchDiskMax
    calc
      _ ≤ (3/2 : ℝ) * (16/13) := mul_le_mul hs.le hexp (by positivity) (by norm_num)
      _ < 2 := by norm_num
  have hcompare : pilotProperPatchAngularMax ≤ pilotProperPatchDiskMax := by
    unfold pilotProperPatchAngularMax pilotProperPatchDiskMax
    apply (div_le_iff₀ (by positivity : 0 < Real.sqrt (2 : ℝ))).2
    rw [mul_comm (Real.sqrt 2) (Real.exp _), mul_assoc, ← pow_two, Real.sq_sqrt (by norm_num)]
    linarith only [Real.exp_pos (Real.sqrt 2 / 8)]
  have hsmall : pilotProperPatchTrial z < 2 := by
    apply lt_of_le_of_lt _ hmax
    exact hz.elim (fun hface => pilotProperPatch_disk_max.2 ⟨z, hface, rfl⟩)
      (fun hface => (pilotProperPatch_angular_max.2 ⟨z, hface, rfl⟩).trans hcompare)
  have hlarge : 520 < 40 * Etrial := by
    have he : 13 < Etrial := by
      by_contra! hl
      have hp := pow_le_pow_left₀ hnonneg hl 2
      linarith only [hp, henergy]
    linarith only [he]
  exact ⟨hpos, hsmall, hlarge, by linarith only [hsmall, hlarge], by linarith only [hpos, hlarge]⟩

/-- The disjoint-support trial with the measured cap cost has interval radius
56.6 billion. Its strictly positive center still leaves both signs possible. -/
theorem local_trial_numerical_interval {z : PilotProductChart}
    (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace)
    {value E Ecompact Etrial : ℝ} (hnonneg : 0 ≤ Etrial) (hfloor : 191 < Etrial^2)
    (hE : E^2 < 2 * 10^18 + 1) (hc0 : 0 ≤ Ecompact) (hc : Ecompact < 5000)
    (hsplit : Etrial^2 = E^2 + Ecompact^2)
    (hvalue : |value - pilotProperPatchTrial z| ≤ 40 * Etrial) :
    |value - pilotProperPatchTrial z| < 56600000000 ∧
      pilotProperPatchTrial z - 56600000000 < 0 ∧ 0 < pilotProperPatchTrial z + 56600000000 := by
  have hc2 : Ecompact^2 ≤ 5000^2 := pow_le_pow_left₀ hc0 hc.le 2
  have hEtrial : Etrial < 1415000000 := by
    by_contra! hlarge
    have hs := pow_le_pow_left₀ (show (0 : ℝ) ≤ 1415000000 by norm_num) hlarge 2
    linarith only [hs, hc2, hE, hsplit]
  obtain ⟨hpos, hsmall, _, _, _⟩ := explicit_local_trial_interval_crosses_zero hz hnonneg hfloor
  exact ⟨by linarith only [hvalue, hEtrial], by linarith only [hsmall], by linarith only [hpos]⟩

/-- With the original B08 squared residual floor, a trial passing the
signed residual test must have a strictly negative defect cross-term. -/
theorem necessary_signed_coupling {m E Ecompact Etrial J : ℝ}
    (hE : 191 < E^2) (htrial : 0 ≤ Etrial) (hcompact : |m| ≤ 40 * Ecompact)
    (hmargin : 0 < m - 40 * Etrial) (hsplit : Etrial^2 = E^2 + Ecompact^2 + 2 * J) :
    J < -(191 : ℝ) / 2 := by
  have h := firstCapTrial_negativeResidualCoupling_of_signedMargin
    (by norm_num) htrial hcompact hmargin hsplit
  linarith only [h, hE]

#check @isZero_compact_singularHomology_two
#check @exists_real_singular_one_cochain_of_homotopySphere
#check @smoothSingularSimplexIntegral
#check @smoothSingularSimplexIntegrand_integrableOn
#check @integrateSmoothRealSingularChains_stokes_of_simplex
#check @CompactDegreeTwoPeriodData.exact_iff_homologyPeriod_eq_zero
#check @CompactDegreeTwoPeriodData.exists_singularHomologyPeriod
#check @CompactDegreeTwoPeriodData.isZero_deRham_two
#check @integral_extDeriv_coordinateBox
#check @integral_exteriorDerivative_smoothCube
#check @MarkedFiniteAtlasNorms.inverse_of_compact_periods_on_normal_end
#check @firstCapCorrectedTrialResidualNormEq
#check @firstCapPhysicalProjectionL2_le
#check @firstCapNormalizedRadialMoment
#check @firstCapModeKernel_sqIntegral
#check @firstCapMeasuredMoment_error_le
#check @firstCapZeroDegreeMoment
#check @firstCapMeasuredFace_netLowerBound
#check @firstCapRetainedFace_lowerBound
#check @firstCapLocalizedTrial_signedTestFails
#check @firstCapTrial_negativeResidualCoupling_of_signedMargin
#check @firstCapB08_compactTrial_retainedInterval
#check @firstCapB08_compactTrial_signedChargeFails
#print axioms isZero_compact_singularHomology_two
#print axioms exists_real_singular_one_cochain_of_homotopySphere
#print axioms smoothSingularSimplexIntegral
#print axioms smoothSingularSimplexIntegrand_integrableOn
#print axioms integrateSmoothRealSingularChains_stokes_of_simplex
#print axioms CompactDegreeTwoPeriodData.exact_iff_homologyPeriod_eq_zero
#print axioms CompactDegreeTwoPeriodData.exists_singularHomologyPeriod
#print axioms CompactDegreeTwoPeriodData.isZero_deRham_two
#print axioms integral_extDeriv_coordinateBox
#print axioms integral_exteriorDerivative_smoothCube
#print axioms MarkedFiniteAtlasNorms.inverse_of_compact_periods_on_normal_end
#print axioms firstCapCorrectedTrialResidualNormEq
#print axioms firstCapPhysicalProjectionL2_le
#print axioms firstCapNormalizedRadialMoment
#print axioms firstCapModeKernel_sqIntegral
#print axioms firstCapMeasuredMoment_error_le
#print axioms firstCapZeroDegreeMoment
#print axioms firstCapMeasuredFace_netLowerBound
#print axioms firstCapRetainedFace_lowerBound
#print axioms firstCapLocalizedTrial_signedTestFails
#print axioms firstCapTrial_negativeResidualCoupling_of_signedMargin
#print axioms firstCapB08_compactTrial_retainedInterval
#print axioms firstCapB08_compactTrial_signedChargeFails
#print axioms first_edition_real_cocycle
#print axioms first_edition_smooth_primitive
#print axioms two_form_coordinate_box_signs
#print axioms two_form_smooth_cube_signs
#print axioms unique_original_solution_at_neg_one
#print axioms compact_inverse_weight_pair
#print axioms corrected_trial_same_member_squared_error
#print axioms mode_kernel_reciprocal_test
#print axioms signed_volume_nets_to_closed_patch
#print axioms localized_readout_fails_at_forty
#print axioms explicit_local_trial_interval_crosses_zero
#print axioms local_trial_numerical_interval
#print axioms necessary_signed_coupling

end SmoothPoincare.MasterTwo.CompactTwoFirstCapReplay
