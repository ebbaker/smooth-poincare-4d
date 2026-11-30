import SmoothPoincare.MasterTwo.WeightedComplexRealization
import SmoothPoincare.MasterTwo.WeightedPotentialRepresentative
import SmoothPoincare.MasterTwo.WeightedAngularPencil
import SmoothPoincare.MasterTwo.WeightedTargetRepresentative

/-! # The complex Fredholm import and midpoint stability on physical fields
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and reviewed smooth pencil. External analytic and geometric
assertions are explicit hypotheses. -/
noncomputable section
open DifferentialGeometry MeasureTheory Set Filter
open scoped Manifold ContDiff Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "mid" => (-(3/2) : ℝ)

/-- One physical value represents each completed potential. For a complete
family of test transposes its weak equation detects exactly the original kernel. -/
theorem markedGauge_representedPrimal (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ A, RepresentsMarkedValue e δ z A ∧
      ((∀ v : poleGaugeTargetTests I d, ∃ b, IsMarkedTransposeTest d e v b) →
        (z ∈ (markedGaugeRealization d e δ).ker ↔
          ∀ v b, IsMarkedTransposeTest d e v b →
            let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
            ∫ x, h.inner x (A x) (polePotentialSharp I h b.val x) ∂μ = 0)) := by
  obtain ⟨A,rep⟩ := exists_representsMarkedValue g e δ z
  exact ⟨A,rep,rep.ker_iff d e δ⟩

/-- Every target vector, including every annihilator vector, has a physical
representative for which the transposed distributional equation is exact. -/
theorem markedGauge_representedAdjoint (δ : ℝ) (y : PoleGaugeL2Completion I d e δ) :
    ∃ f β, PoleGaugeWeakRepresentative d e δ y f β ∧
      (y ∈ (markedGaugeRealization d e δ).rangeᗮ ↔
        ∀ a : poleGaugeTests I (p := p), Integrable (physicalAdjointTestIntegrand d e a f β) μ ∧
          ∫ x, physicalAdjointTestIntegrand d e a f β x ∂μ = 0) := by
  obtain ⟨f,β,rep⟩ := exists_poleGaugeWeakRepresentative d e δ y
  exact ⟨f,β,rep,rep.distribution_iff d e δ⟩

/-- The same smooth physical distribution can be compared at different weights. -/
def IsMarkedSmoothPrimalNull (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1) : Prop :=
  HasFinitePoleGaugeSobolevNorm I e g δ a ∧
    ∀ x, poleGaugeOperator I d e.logFactor e.smooth_logFactor a x = 0

/-- A smooth representative realizes the original weighted Sobolev pairings. -/
def RepresentsMarkedPotential (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ)
    (a : DifferentialForm I (poleOpen p) 1) : Prop :=
  ∀ b : poleGaugeTests I (p := p),
    Integrable (poleGaugeSobolevIntegrand I e g δ b.val a) μ ∧
    inner ℝ (integratedTestInclusion (poleGaugePotentialPairing I e g δ) μ b) z =
      ∫ x, poleGaugeSobolevIntegrand I e g δ b.val a x ∂μ

omit [I.Boundaryless] in
private theorem represented_zero (δ : ℝ) {z : PoleGaugeSobolevCompletion I e g δ}
    (hz : RepresentsMarkedPotential e δ z 0) : z = 0 := by
  have he (b : poleGaugeTests I (p := p)) := (hz b).2
  have h (b : poleGaugeTests I (p := p)) (x : poleOpen p) :
      poleGaugeSobolevIntegrand I e g δ b.val 0 x = 0 := by
    exact (poleGaugePotentialPairing_eq I e g δ x b 0).symm.trans (map_zero _)
  have heq : (fun w => inner ℝ w z) = fun _ => (0 : ℝ) :=
    (denseRange_poleGaugeSobolevTests I e g δ).equalizer (continuous_id.inner continuous_const)
      continuous_const (by
        funext b
        change inner ℝ _ z = 0
        exact (he b).trans ((integral_congr_ae (Eventually.of_forall (h b))).trans (by simp)))
  exact inner_self_eq_zero.mp (congrFun heq z)

set_option maxHeartbeats 900000 in
set_option backward.isDefEq.respectTransparency false in
/-- Use Theorem 6.2 for the complex radius-multiplied map. For Lemma 7.1 the
two stability suppliers act on the same physical fields at both weights.
In particular no Hilbert Riesz vector at one weight is equated to one at another. -/
theorem markedInverse_of_complexFredholm_physicalStability (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights →
      (hilbertComplexOperator (markedRadiusRealization d e δ)).IsFredholm)
    (stability : (∀ t ∈ uIcc mid δ, t ∉ flatAngularExceptionalWeights) →
      (∀ a, IsMarkedSmoothPrimalNull d e δ a → IsMarkedSmoothPrimalNull d e mid a) ∧
      (∀ f β, IsPoleGaugeWeakAdjointNull I d e δ f β → IsPoleGaugeWeakAdjointNull I d e mid f β))
    (regularity : ∀ z ∈ (markedGaugeRealization d e δ).ker,
      ∃ a, RepresentsMarkedPotential e δ z a ∧ IsMarkedSmoothPrimalNull d e δ a)
    (primalMid : ∀ a, IsMarkedSmoothPrimalNull d e mid a → a = 0)
    (adjointMid : ∀ f β, IsPoleGaugeWeakAdjointNull I d e mid f β →
      ∀ᵐ x ∂μ, f x = 0 ∧ β x = 0) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ := by
  have clear (t : ℝ) (ht : t ∈ uIcc mid δ) : t ∉ flatAngularExceptionalWeights := by
    exact not_mem_flatAngularExceptionalWeights
      ((lt_min (by norm_num) hl).trans_le ht.1) (ht.2.trans_lt (max_lt (by norm_num) hr))
  obtain ⟨hs,ha⟩ := stability clear
  let T := markedGaugeRealization d e δ
  let R := markedTargetWeightIsometry d e δ (δ+1)
  have hk : T.ker = ⊥ := by
    apply eq_bot_iff.mpr
    intro z hz
    obtain ⟨a,hrep,hnull⟩ := regularity z hz
    rw [primalMid a (hs a hnull)] at hrep
    exact represented_zero e δ hrep
  have ho : T.rangeᗮ = ⊥ := by
    apply eq_bot_iff.mpr
    intro y hy
    obtain ⟨f,β,h⟩ := exists_poleGaugeWeakRepresentative d e δ y
    exact h.eq_zero_of_ae_zero d e δ (adjointMid f β (ha _ _ ((h.weakAdjointNull_iff d e δ).mpr hy)))
  have hclosed := isClosed_real_range_of_complexFredholm _ (fredholm (clear δ right_mem_uIcc))
  have he : (T.range : Set (PoleGaugeL2Completion I d e δ)) = R ⁻¹' (markedRadiusRealization d e δ).range := by
    ext y
    constructor
    · rintro ⟨a,rfl⟩
      exact ⟨a,rfl⟩
    · rintro ⟨a,ha'⟩
      exact ⟨a,R.injective ha'⟩
  have hc : IsClosed (T.range : Set (PoleGaugeL2Completion I d e δ)) := by
    rw [he]
    exact hclosed.preimage R.continuous
  have ht : T.range = ⊤ := by
    rw [← hc.submodule_topologicalClosure_eq, ← Submodule.orthogonal_orthogonal_eq_closure,
      ho, Submodule.bot_orthogonal_eq_top]
  exact ⟨ContinuousLinearEquiv.ofBijective T hk ht, rfl⟩

end SmoothPoincare.MasterTwo
