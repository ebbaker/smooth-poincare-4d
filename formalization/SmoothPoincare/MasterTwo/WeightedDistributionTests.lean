import SmoothPoincare.MasterTwo.WeightedRadiusTransport

/-! # Physical distribution tests for the completed marked differential
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and the reviewed smooth marked pencil. -/
noncomputable section
open Bundle DifferentialGeometry MeasureTheory Filter
open scoped Manifold ContDiff Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

/-- Pairing against a negative field removes the projection, retaining √2. -/
theorem PoleFibreScale.pair_normalizedNegative_of_negative (t : PoleFibreScale)
    (u b : PoleTwoForm) (hb : t.formStar b = -b) :
    t.formMetric (t.normalizedNegativePart u) b = Real.sqrt 2 * t.formMetric u b := by
  unfold PoleFibreScale.normalizedNegativePart
  simp only [map_smul, smul_apply, smul_eq_mul, map_sub, sub_apply, t.formStar_symmetric, hb,
    map_neg]
  ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "ι₁" => integratedTestInclusion (poleGaugePotentialPairing I e g _) μ
local notation "ι₂" => integratedTestInclusion (poleGaugeTargetPairing I d e _) μ

/-- The test expression for df + √2 d*β in the physical density, with no
derivatives required of the measurable coefficients. -/
def physicalAdjointTestIntegrand (a : poleGaugeTests I (p := p))
    (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm) (x : poleOpen p) : ℝ :=
  poleGaugeCodifferential I (poleEndMetric I g p e.logFactor e.smooth_logFactor) a.val x * f x +
    Real.sqrt 2 * ((d.scale x.val).conformal (e.logFactor x)).formMetric
      (DifferentialForm.exteriorDerivative a.val x) (β x)

set_option backward.isDefEq.respectTransparency false in
omit [SigmaCompactSpace (poleOpen p)] in
private theorem physical_pair_eq (a : poleGaugeTests I (p := p))
    (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm)
    (x : poleOpen p) (hx : ((d.scale x.val).conformal (e.logFactor x)).formStar (β x) = -β x) :
    poleGaugeUnweightedPairing d e (poleGaugeDifferential I d e a) f β x =
      physicalAdjointTestIntegrand d e a f β x := by
  have h := poleGaugeDifferential_eq I d e a x
  unfold poleGaugeUnweightedPairing physicalAdjointTestIntegrand
  have hh := congrArg Prod.snd h
  rw [show ((poleGaugeDifferential I d e a).val.2 x : PoleTwoForm) = _ from hh,
    poleGaugeOperator_snd_conformal, PoleFibreScale.pair_normalizedNegative_of_negative _ _ _ hx]
  exact congrArg (fun c : ℝ => c * f x + Real.sqrt 2 *
    ((d.scale x.val).conformal (e.logFactor x)).formMetric
      (DifferentialForm.exteriorDerivative a.val x) (β x)) (congrArg Prod.fst h)

/-- The annihilator equation for a represented arbitrary target vector. -/
theorem PoleGaugeWeakRepresentative.distribution_iff (δ : ℝ)
    {y : PoleGaugeL2Completion I d e δ} {f : poleOpen p → ℝ} {β : poleOpen p → PoleTwoForm}
    (h : PoleGaugeWeakRepresentative d e δ y f β) :
    y ∈ (markedGaugeRealization d e δ).rangeᗮ ↔
      ∀ a : poleGaugeTests I (p := p), Integrable (physicalAdjointTestIntegrand d e a f β) μ ∧
        ∫ x, physicalAdjointTestIntegrand d e a f β x ∂μ = 0 := by
  rw [markedGaugeRealization_mem_range_orthogonal_iff_test]
  have he (a : poleGaugeTests I (p := p)) :
      poleGaugeUnweightedPairing d e (poleGaugeDifferential I d e a) f β =ᵐ[μ]
        physicalAdjointTestIntegrand d e a f β :=
    h.negative.mono fun x hx => physical_pair_eq d e a f β x hx
  constructor
  · intro hnull a
    exact ⟨(h.pairing_integrable _).congr (he a),
      (integral_congr_ae (he a)).symm.trans ((h.pairing_agrees _).symm.trans (hnull a))⟩
  · intro hw a
    exact (h.pairing_agrees _).trans ((integral_congr_ae (he a)).trans (hw a).2)

/-- Physical test action of the derivative of any completed potential. -/
def markedWeakDifferential (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ)
    (v : poleGaugeTargetTests I d) : ℝ :=
  inner ℝ (ι₂ (poleGaugeAdjointTest d e δ v)) (markedGaugeRealization d e δ z)

/-- For every approximation in the actual Sobolev norm, the unweighted
integrals converge to the same physical distribution on negative tests. -/
theorem markedWeakDifferential_limit (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ)
    (a : ℕ → poleGaugeTests I (p := p)) (ha : Tendsto (fun n => ι₁ (a n)) atTop (𝓝 z))
    (v : poleGaugeTargetTests I d) :
    Tendsto (fun n => ∫ x, physicalAdjointTestIntegrand d e (a n)
      (fun q => v.val.1 q) (fun q => v.val.2 q) x ∂μ) atTop (𝓝 (markedWeakDifferential d e δ z v)) := by
  have ht := Filter.Tendsto.inner (𝕜 := ℝ) (tendsto_const_nhds (x := (ι₂ (poleGaugeAdjointTest d e δ v) : PoleGaugeL2Completion I d e δ)))
    (((markedGaugeRealization d e δ).continuous.tendsto z).comp ha)
  apply ht.congr'
  apply Eventually.of_forall
  intro n
  change inner ℝ _ (markedGaugeRealization d e δ (ι₁ (a n))) = _
  rw [markedGaugeRealization_test d e δ, real_inner_comm, poleGaugeAdjointTest_inner d e δ]
  apply integral_congr_ae
  exact Eventually.of_forall fun x => physical_pair_eq d e _ _ _ x
    (by rw [PoleFibreScale.conformal_formStar]; exact ((mem_poleGaugeTargetTests I d _).mp v.property).2 x)

/-- An arbitrary completed source is null exactly when its derivative
distribution vanishes on every physical scalar/negative test. -/
theorem markedWeakDifferential_zero_iff (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    (∀ v, markedWeakDifferential d e δ z v = 0) ↔ z ∈ (markedGaugeRealization d e δ).ker := by
  rw [markedGaugeRealization_mem_ker_iff_test]
  constructor
  · intro h u
    let v := markedTargetShiftTest d e (2*δ+2) 0 u
    suffices H : poleGaugeAdjointTest d e δ v = u by
      have he := h v
      rwa [markedWeakDifferential, H] at he
    have H : poleGaugeAdjointTest d e δ v = markedTargetShiftTest d e 0 (2*δ+2) v := by
      change poleGaugeAdjointTest d e δ v = poleGaugeAdjointTest d e _ v
      congr 1; ring
    rw [H]
    exact markedTargetShiftTest_inverse d e _ _ _
  · intro h v
    exact h _

end SmoothPoincare.MasterTwo
