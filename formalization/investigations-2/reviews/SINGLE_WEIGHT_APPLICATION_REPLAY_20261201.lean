import SmoothPoincare

/-! Independent public applications prepared for Edward B. Baker III with OpenAI Codex
assistance, 1 December 2026 (America/New_York). Baseline 7c644bae.
Actual serving model and effort unavailable for this bounded E replay. -/

noncomputable section

open DifferentialGeometry DifferentialGeometry.Geometry.Curvature
open DifferentialGeometry.Integral.Measure Filter FirstOrderTwistor MeasureTheory Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.SingleWeightApplicationReplay

section Entry

open IntrinsicEntry

variable {E H M : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  [CompactSpace M] [BoundarylessManifold I M] {o : ManifoldOrientation I M 4}

local instance : MeasurableSpace M := borel M
local instance : BorelSpace M := ⟨rfl⟩

/-- The actual closed energy exclusions use the original curvature and ledger suppliers. -/
theorem e54_both_closed_energies_exceed_entry (q : SignedCollarMetric o)
    (logScale : C^∞⟮I, M; ℝ⟯) (reference : SmoothRiemannianMetric I M)
    {band strip : Set M} (hBand : MeasurableSet band) (hStrip : MeasurableSet strip)
    (hSub : strip ⊆ band)
    (hVolume : (32 / 25) * widenedPauseStripReferenceVolume <
      (riemannianVolumeMeasure I M reference).real strip)
    (hMetric : ∀ p ∈ strip, ∀ v : TangentSpace I p,
      reference.inner p v v ≤ (q.conformal logScale).metric.inner p v v)
    (radial : M → ℝ) (hRadial : ∀ p ∈ strip, radial p ∈ Icc (41 / 600 : ℝ) (43 / 600))
    (hJet : ∀ p ∈ strip, widenedPauseStripContrastFloor (widenedPauseStripCoordinate (radial p)) ≤
      |pauseStripSectionalContrast (metricCurvatureFrameTensor (q.conformal logScale).metric o p
        ((q.conformal logScale).frame p))|)
    (cost : ThreeCuffBandCosts) (hCost : cost.plus 0 = q.charge .plus band)
    (hBalance : q.charge .plus band = q.charge .minus band)
    (hExchange : cost.plus 0 = cost.minus 1)
    (hLedger : cost.closedPlus = q.energy .plus ∧ cost.closedMinus = q.energy .minus) :
    8 * Real.pi ^ 2 < q.energy .plus ∧ 8 * Real.pi ^ 2 < q.energy .minus := by
  have h := widenedPauseStrip_signed_costs_gt q logScale reference hBand hStrip hSub hVolume
    hMetric radial hRadial hJet cost hCost hBalance hExchange hLedger
  exact h.2.2.2

end Entry

section WeightScope

/-- A model coefficient with midpoint decay has finite squared mass at the
larger weight `-1`, while its midpoint squared density is constant. The
complementary weight for `-2` gives the same example for the adjoint. -/
theorem midpoint_decay_model_strict_weight_inclusion :
    let squaredDensity (δ t : ℝ) := Real.exp (2 * (-(3/2) - δ) * t)
    IntegrableOn (squaredDensity (-1)) (Ioi (0 : ℝ)) ∧
      ¬ IntegrableOn (squaredDensity (-(3/2))) (Ioi (0 : ℝ)) := by
  dsimp only
  constructor
  · have h : (2 * (-(3/2) - (-1)) : ℝ) = -1 := by norm_num
    rw [h]
    simpa only [neg_one_mul] using integrableOn_exp_neg_Ioi 0
  · simp [Real.volume_Ioi]

/-- Apply the separate frozen radial bounds at an off-midpoint weight. -/
theorem frozen_cylinder_tail_masses_at_neg_two :
    (∫ t : ℝ in Ioi 0, Real.exp (-t)) = 1 ∧
      (∫ t : ℝ in Iic 0, Real.exp (2 * t)) = 1 / 2 := by
  constructor
  · have h := (MasterTwo.frozenCylinderSchur_upperTail (-2) 0 (by norm_num)).2
    simpa only [show (3 + (-2) : ℝ) = 1 by norm_num, neg_one_mul, mul_zero, Real.exp_zero,
      div_one] using h
  · have h := (MasterTwo.frozenCylinderSchur_lowerTail (-2) 0 (by norm_num)).2
    simpa only [neg_neg, neg_zero, mul_zero, Real.exp_zero] using h

end WeightScope

section OriginalMarked

open MasterTwo

universe u

local notation "I₄" => (𝓡 4)
local notation "mid" => (-(3/2) : ℝ)

variable (M : OrientedHomotopyFourSphere.{u}) {p : M.Carrier}
  [T2Space (TangentBundle I₄ M.Carrier)] [SigmaCompactSpace (poleOpen p)]
  [NoncompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I₄ M.Carrier}
  {C : SmoothPoleChart I₄ M.Carrier p}
  {ν : DifferentialForm I₄ M.Carrier (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I₄ g ν p s} {e : MarkedEndRadius I₄ C}
  {A : MarkedCartesianAtlas C e g}

omit [T2Space (TangentBundle I₄ M.Carrier)] [NoncompactSpace (poleOpen p)] in
/-- The primal comparison at `-2` and the adjoint comparison at `-1` are
available on the original compact tests. -/
theorem original_weight_inclusion_directions (N : MarkedFiniteAtlasNorms d A) :
    markedPrimalNullValues d e (-2) ⊆ markedPrimalNullValues d e mid ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests mid :=
  ⟨A.primalNullValues_mono (by norm_num), N.formalAdjointNullTests_antitone (by norm_num)⟩

omit [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)] in
/-- The same exterior works for every compact potential and its full jet. -/
theorem original_row_tail_control (frame : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hChart : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p frame).chart)
    (hOrthonormal : ∀ v w, g.inner p (frame v) (frame w) = inner ℝ v w)
    (hFrame : (poleFrameBasis frame).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p) :
    ∃ L ≥ A.R, ∀ x : PoleModel, L < ‖x‖ → ∀ a : poleGaugeTests I₄ (p := p),
      A.physicalRowsDifferenceEnergy d a x ≤ (1 / 1000000) *
        (cartesianEnergy (A.potentialValue a.val x) + cartesianEnergy (A.potentialJet a.val x)) := by
  have hPositive := (d.poleTopOrientation_eq_iff M.orientation frame hFrame).mp hVolume
  have h := A.exists_physicalRows_tail_small d frame hChart hOrthonormal hPositive
    (ε := 1 / 1000) (by norm_num)
  simpa only [show (1 / 1000 : ℝ) ^ 2 = 1 / 1000000 by norm_num] using h

section ComplexTail

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

omit [NoncompactSpace (poleOpen p)] in
set_option maxHeartbeats 1500000 in
set_option backward.isDefEq.respectTransparency false in
/-- At weight `-2` both real components are bounded in the actual complex
source norm, with the same uniform tail for all original test pairs. -/
theorem original_complex_tail_control (N : MarkedFiniteAtlasNorms d A)
    (frame : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hChart : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p frame).chart)
    (hOrthonormal : ∀ v w, g.inner p (frame v) (frame w) = inner ℝ v w)
    (hFrame : (poleFrameBasis frame).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ a b : poleGaugeTests I₄ (p := p),
      let tail := fun u : poleGaugeTests I₄ (p := p) =>
        ∫⁻ θ : Metric.sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
          ENNReal.ofReal (Real.exp (4 * z)) *
            ENNReal.ofReal (A.physicalRowsDifferenceEnergy d u (Real.exp z • (θ : PoleModel)))
            ∂volume ∂(volume : Measure PoleModel).toSphere
      tail a + tail b ≤ ENNReal.ofReal ((1/4 : ℝ) *
        ‖complexSobolevTest (N.source (-2)).pairing (poleGaugeVolume I₄ e g) (a,b)‖ ^ 2) := by
  have hPositive := (d.poleTopOrientation_eq_iff M.orientation frame hFrame).mp hVolume
  have h := N.exists_complexSobolevTest_tail_small frame hChart hOrthonormal hPositive (-2)
    (ε := 1/2) (by norm_num)
  simpa only [show -(2 * (-2)) = (4 : ℝ) by norm_num,
    show (1/2 : ℝ) ^ 2 = 1/4 by norm_num] using h

end ComplexTail

variable {U₀ V₀ U₁ V₁ : Type*}
  [NormedAddCommGroup U₀] [NormedSpace ℂ U₀] [NormedAddCommGroup V₀] [NormedSpace ℂ V₀]
  [NormedAddCommGroup U₁] [NormedSpace ℂ U₁] [NormedAddCommGroup V₁] [NormedSpace ℂ V₁]

set_option maxHeartbeats 1000000 in
/-- At `-1` apply the conditional gluing statement to the original complex
operator. Monotonicity supplies the adjoint comparison, with the primal
comparison still an explicit closed-segment premise. -/
theorem original_inverse_at_neg_one_from_local_parametrices (N : MarkedFiniteAtlasNorms d A)
    (core : MarkedLocalParametrix (N.complexOperator (-1)) U₀ V₀)
    (cylinder : MarkedLocalParametrix (N.complexOperator (-1)) U₁ V₁)
    (sourcePartition : core.sourceExtend.comp core.sourceCut +
      cylinder.sourceExtend.comp cylinder.sourceCut = 1)
    (targetPartition : core.targetExtend.comp core.targetCut +
      cylinder.targetExtend.comp cylinder.targetCut = 1)
    (primal : (∀ σ ∈ uIcc (3/2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e mid)
    (frame : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hChart : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p frame).chart)
    (hOrthonormal : ∀ v w, g.inner p (frame v) (frame w) = inner ℝ v w)
    (hFrame : (poleFrameBasis frame).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p) :
    ∃ T : PoleGaugeSobolevCompletion I₄ e g (-1) ≃L[ℝ] PoleGaugeL2Completion I₄ d e (-1),
      T.toContinuousLinearMap = markedGaugeRealization d e (-1) := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hPositive := (d.poleTopOrientation_eq_iff M.orientation frame hFrame).mp hVolume
  have hFredholm := N.complexOperator_fredholm_of_localParametrices (-1) core cylinder
    sourcePartition targetPartition
  have hOpposite : markedPrimalNullValues d e mid ⊆ markedPrimalNullValues d e (-1) :=
    A.primalNullValues_mono (by norm_num)
  fail_if_success
    have _ : markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e mid := hOpposite
  exact N.inverse_of_directional_persistence_on_normal_end (-1) (by norm_num) (by norm_num)
    hFredholm (fun _ => by simpa only [neg_neg] using primal) (by norm_num)
    frame hChart hOrthonormal hPositive sphereType

/-- At `-2` the opposite-weight formal adjoint must gain decay. The typed
inverse retains that premise and uses the available primal inclusion. -/
theorem original_inverse_at_neg_two_from_fredholm (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (N.complexOperator (-2)).IsFredholm)
    (adjoint : (∀ σ ∈ uIcc (3/2 : ℝ) 2, -σ ∉ flatAngularExceptionalWeights) →
      N.formalAdjointNullTests (-2) ⊆ N.formalAdjointNullTests mid)
    (frame : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hChart : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p frame).chart)
    (hOrthonormal : ∀ v w, g.inner p (frame v) (frame w) = inner ℝ v w)
    (hFrame : (poleFrameBasis frame).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p) :
    ∃ T : PoleGaugeSobolevCompletion I₄ e g (-2) ≃L[ℝ] PoleGaugeL2Completion I₄ d e (-2),
      T.toContinuousLinearMap = markedGaugeRealization d e (-2) := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hPositive := (d.poleTopOrientation_eq_iff M.orientation frame hFrame).mp hVolume
  have hOpposite : N.formalAdjointNullTests mid ⊆ N.formalAdjointNullTests (-2) :=
    N.formalAdjointNullTests_antitone (by norm_num)
  fail_if_success
    have _ : N.formalAdjointNullTests (-2) ⊆ N.formalAdjointNullTests mid := hOpposite
  exact N.inverse_of_directional_persistence_on_normal_end (-2) (by norm_num) (by norm_num)
    fredholm (by norm_num) (fun _ => by simpa only [neg_neg] using adjoint)
    frame hChart hOrthonormal hPositive sphereType

/-- At the midpoint both improved-decay premises are vacuous. The two
supplied local parametrices give the actual completed real inverse. -/
theorem original_midpoint_inverse_from_local_parametrices (N : MarkedFiniteAtlasNorms d A)
    (core : MarkedLocalParametrix (N.complexOperator mid) U₀ V₀)
    (cylinder : MarkedLocalParametrix (N.complexOperator mid) U₁ V₁)
    (sourcePartition : core.sourceExtend.comp core.sourceCut +
      cylinder.sourceExtend.comp cylinder.sourceCut = 1)
    (targetPartition : core.targetExtend.comp core.targetCut +
      cylinder.targetExtend.comp cylinder.targetCut = 1)
    (frame : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hChart : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p frame).chart)
    (hOrthonormal : ∀ v w, g.inner p (frame v) (frame w) = inner ℝ v w)
    (hFrame : (poleFrameBasis frame).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p) :
    ∃ T : PoleGaugeSobolevCompletion I₄ e g mid ≃L[ℝ] PoleGaugeL2Completion I₄ d e mid,
      T.toContinuousLinearMap = markedGaugeRealization d e mid := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hPositive := (d.poleTopOrientation_eq_iff M.orientation frame hFrame).mp hVolume
  exact N.midpoint_inverse_of_localParametrices core cylinder sourcePartition targetPartition
    frame hChart hOrthonormal hPositive sphereType

end OriginalMarked

section SignedScope

open MasterTwo
open scoped InnerProductSpace RealInnerProductSpace

/-- With a fixed nonzero kernel and the same trial error, reversing the residual
retains the error estimate and reverses the measured scalar. -/
theorem unsigned_trial_radius_allows_both_signs :
    let transfer : ℝ ≃ₗᵢ[ℝ] ℝ := LinearIsometryEquiv.refl ℝ ℝ
    let kernel : ℝ := 1
    let positiveTrial : ℝ := 0
    (∀ residual : ℝ,
      |⟪kernel, residual⟫_ℝ - (-⟪transfer positiveTrial, -residual⟫_ℝ)| ≤ ‖residual‖) ∧
    ⟪kernel, (1 : ℝ)⟫_ℝ = 1 ∧ ⟪kernel, (-1 : ℝ)⟫_ℝ = -1 := by
  dsimp only
  constructor
  · intro residual
    have hTransfer : (LinearIsometryEquiv.refl ℝ ℝ) residual = -(-residual) := by simp
    have h := (firstCapChiralTransfer_observation (LinearIsometryEquiv.refl ℝ ℝ) hTransfer 1 0).2
    simpa only [norm_neg, sub_zero, norm_one, mul_one] using h
  · norm_num [Real.inner_apply]

/-- The nonorthogonal centre uses the sign of the off-diagonal Gram
entry, and the complementary error stays in the same pairing. -/
theorem signed_nonorthogonal_centre {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (u v k r : H) (hDet : cornerGramDet u v = 1) (hUV : ⟪u, v⟫_ℝ = -1)
    (hKU : ⟪k, u⟫_ℝ = 2) (hKV : ⟪k, v⟫_ℝ = 0)
    (hRU : ⟪r, u⟫_ℝ = 0) (hRV : ⟪r, v⟫_ℝ = 3) :
    |-⟪k, r⟫_ℝ + 6| ≤ ‖k - cornerGramProjection u v k‖ * ‖r - cornerGramProjection u v r‖ := by
  have hNonzero : cornerGramDet u v ≠ 0 := by simp [hDet]
  have hCentre := cornerGramProjection_signed_center u v k r 2 3 hNonzero hKU hKV hRU hRV
  norm_num [hDet, hUV] at hCentre
  simpa only [hCentre, sub_neg_eq_add] using cornerGramProjection_error_bound u v k r hNonzero

/-- A strictly positive centre can have a certified interval crossing zero. -/
theorem positive_corner_centre_allows_either_sign :
    (1 / 8000 : ℝ) - 5 * (1 / 500) < 0 ∧ 0 < (1 / 8000 : ℝ) + 5 * (1 / 500) := by
  exact (firstCapCornerCrossing (1 / 8000) 5 (1 / 500) (by norm_num) (by norm_num) (by norm_num)).2

/-- The supplied sample bounds force a negative centre and an interval that
crosses zero by the stronger physical radius `1/25`. -/
theorem supplied_corner_bounds_cross_zero (a b c q I K rRest : ℝ)
    (hc : 0 < c) (hgap : 1 < a - b ^ 2 / c)
    (hq : 0 < q) (hq' : q ≤ 1) (hI : 0 < I) (hNeg : b < 0)
    (hb : |b| / Real.sqrt c ≤ 150 / 1000000000000000)
    (hR : I / Real.sqrt c ≤ 1500000000) (hK : 19 < K ^ 2) (hr : 1 / 100 < rRest) :
    let centre := q * I * b / (a * c - b ^ 2);
    let radius := Real.sqrt (K ^ 2 - q ^ 2 * c / (a * c - b ^ 2)) * rRest;
    -(1 / 4000) < centre ∧ centre < 0 ∧ 1 / 25 < radius ∧
      centre - radius < 0 ∧ 0 < centre + radius := by
  dsimp only
  have hDelta : 0 < a * c - b ^ 2 := by
    rw [show a * c - b ^ 2 = c * (a - b ^ 2 / c) by field_simp [hc.ne']]
    exact mul_pos hc (by linarith)
  have hm := firstCapCornerCenter_abs_lt a b c q I hc hgap hq.le hq' hI.le hb hR
  have hk := firstCapCornerKernelRest_gt a b c q K hc hgap hq.le hq' hK
  have hCross := firstCapCornerCrossing _ _ rRest hm hk (by linarith)
  have hRadius := mul_lt_mul hk hr.le (show 0 < (1/100 : ℝ) by norm_num) (Real.sqrt_nonneg _)
  exact ⟨(abs_lt.mp hm).1, div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (mul_pos hq hI) hNeg) hDelta,
    by norm_num at hRadius ⊢; exact hRadius, hCross.2⟩

end SignedScope

end SmoothPoincare.SingleWeightApplicationReplay

#print axioms SmoothPoincare.SingleWeightApplicationReplay.e54_both_closed_energies_exceed_entry
#print axioms SmoothPoincare.SingleWeightApplicationReplay.midpoint_decay_model_strict_weight_inclusion
#print axioms SmoothPoincare.SingleWeightApplicationReplay.frozen_cylinder_tail_masses_at_neg_two
#print axioms SmoothPoincare.SingleWeightApplicationReplay.original_weight_inclusion_directions
#print axioms SmoothPoincare.SingleWeightApplicationReplay.original_row_tail_control
#print axioms SmoothPoincare.SingleWeightApplicationReplay.original_complex_tail_control
#print axioms SmoothPoincare.SingleWeightApplicationReplay.original_inverse_at_neg_one_from_local_parametrices
#print axioms SmoothPoincare.SingleWeightApplicationReplay.original_inverse_at_neg_two_from_fredholm
#print axioms SmoothPoincare.SingleWeightApplicationReplay.original_midpoint_inverse_from_local_parametrices
#print axioms SmoothPoincare.SingleWeightApplicationReplay.unsigned_trial_radius_allows_both_signs
#print axioms SmoothPoincare.SingleWeightApplicationReplay.signed_nonorthogonal_centre
#print axioms SmoothPoincare.SingleWeightApplicationReplay.positive_corner_centre_allows_either_sign
#print axioms SmoothPoincare.SingleWeightApplicationReplay.supplied_corner_bounds_cross_zero
