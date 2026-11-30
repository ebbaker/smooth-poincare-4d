import SmoothPoincare.MasterTwo.WeightedPunctureCompletionChiral

/-! # Core/end norms on the same global weighted tests

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `4e46d2c`. Actual serving model and effort are unavailable.

The cutoff multiplies energy densities of the original global test, including
its full first jet. The physical volume is used for both integrals. -/

noncomputable section
open MeasureTheory Set
open scoped Topology

namespace SmoothPoincare.MasterTwo

section Pairing

variable {X V : Type*} [TopologicalSpace X] [AddCommGroup V] [Module ℝ V]

/-- Local quadratic data for retaining the physical norm on the core and using
a coordinate energy on the end. Values of the end pairing where the cutoff
vanishes have no effect on the blended form. -/
structure OverlapTestPairing (P : IntegratedTestPairing X V) where
  cutoff : X → ℝ
  cutoff_continuous : Continuous cutoff
  cutoff_nonneg : ∀ x, 0 ≤ cutoff x
  cutoff_le_one : ∀ x, cutoff x ≤ 1
  endPairing : X → V →ₗ[ℝ] V →ₗ[ℝ] ℝ
  end_symmetric : ∀ x, cutoff x ≠ 0 → ∀ a b, endPairing x a b = endPairing x b a
  end_continuous : ∀ a b, Continuous (fun x => cutoff x * endPairing x a b)
  constant : ℝ
  one_le_constant : 1 ≤ constant
  compare : ∀ x, cutoff x ≠ 0 → ∀ a,
    endPairing x a a ≤ constant * P.pairing x a a ∧
      P.pairing x a a ≤ constant * endPairing x a a

/-- Local regularity on an open end suffices for global continuity of the
cutoff-weighted integrand if the cutoff support lies inside that end. -/
theorem continuous_cutoff_mul_of_tsupport_subset {χ f : X → ℝ} {U : Set X}
    (hχ : Continuous χ) (hU : IsOpen U) (hs : tsupport χ ⊆ U) (hf : ContinuousOn f U) :
    Continuous (fun x => χ x * f x) :=
  (hχ.continuousOn.mul hf).continuous_of_tsupport_subset hU
    ((tsupport_smul_subset_left χ f).trans hs)

namespace OverlapTestPairing

variable {P : IntegratedTestPairing X V} (O : OverlapTestPairing P)

private theorem end_nonneg (x : X) (hx : O.cutoff x ≠ 0) (a : V) :
    0 ≤ O.endPairing x a a := by
  by_contra! h
  have hc : 0 < O.constant := zero_lt_one.trans_le O.one_le_constant
  exact (not_lt_of_ge ((P.nonneg x a).trans (O.compare x hx a).2))
    (mul_neg_of_pos_of_neg hc h)

private theorem end_diag_eq_zero (x : X) (hx : O.cutoff x ≠ 0) (a : V)
    (ha : P.pairing x a a = 0) : O.endPairing x a a = 0 :=
  le_antisymm ((O.compare x hx a).1.trans_eq (by rw [ha, mul_zero])) (O.end_nonneg x hx a)

private theorem end_compact (a b : V) :
    HasCompactSupport (fun x => O.cutoff x * O.endPairing x a b) := by
  rw [hasCompactSupport_iff_eventuallyEq]
  filter_upwards [hasCompactSupport_iff_eventuallyEq.mp (P.compact a a),
    hasCompactSupport_iff_eventuallyEq.mp (P.compact b b),
    hasCompactSupport_iff_eventuallyEq.mp (P.compact (a + b) (a + b))] with x ha hb hab
  by_cases hx : O.cutoff x = 0
  · simp [hx]
  have hsum := O.end_diag_eq_zero x hx (a + b) hab
  simp only [map_add, LinearMap.add_apply, O.end_diag_eq_zero x hx a ha,
    O.end_diag_eq_zero x hx b hb, O.end_symmetric x hx b a, zero_add, add_zero] at hsum
  have hz : O.endPairing x a b = 0 := by linarith
  rw [Pi.zero_apply, hz, mul_zero]

private theorem blended_bounds (x : X) (a : V) :
    let B := (1 - O.cutoff x) * P.pairing x a a + O.cutoff x * O.endPairing x a a
    B ≤ O.constant * P.pairing x a a ∧ P.pairing x a a ≤ O.constant * B := by
  let c := O.cutoff x
  let p := P.pairing x a a
  let q := O.endPairing x a a
  let K := O.constant
  have hc : 0 ≤ c := O.cutoff_nonneg x
  have hc' : 0 ≤ 1 - c := sub_nonneg.mpr (O.cutoff_le_one x)
  have hp : p ≤ K * p := le_mul_of_one_le_left (P.nonneg x a) O.one_le_constant
  by_cases hz : c = 0
  · simpa [c, show O.cutoff x = 0 from hz, p, q, K] using And.intro hp hp
  obtain ⟨hu, hl⟩ := O.compare x hz a
  change (1-c)*p+c*q ≤ K*p ∧ p ≤ K*((1-c)*p+c*q)
  constructor
  · calc
      _ ≤ (1-c)*(K*p)+c*(K*p) :=
        add_le_add (mul_le_mul_of_nonneg_left hp hc') (mul_le_mul_of_nonneg_left hu hc)
      _ = K*p := by ring
  · calc
      p = (1-c)*p+c*p := by ring
      _ ≤ (1-c)*(K*p)+c*(K*q) :=
        add_le_add (mul_le_mul_of_nonneg_left hp hc') (mul_le_mul_of_nonneg_left hl hc)
      _ = _ := by ring

/-- The local energies give a second definite continuous integrated pairing
on the same global tests. -/
def pairing : IntegratedTestPairing X V where
  pairing x := (1 - O.cutoff x) • P.pairing x + O.cutoff x • O.endPairing x
  symm x a b := by
    change (1 - O.cutoff x) * P.pairing x a b + O.cutoff x * O.endPairing x a b =
      (1 - O.cutoff x) * P.pairing x b a + O.cutoff x * O.endPairing x b a
    rw [P.symm x a b]
    by_cases hx : O.cutoff x = 0
    · simp [hx]
    · rw [O.end_symmetric x hx a b]
  nonneg x a := by
    change 0 ≤ (1 - O.cutoff x) * P.pairing x a a + O.cutoff x * O.endPairing x a a
    by_cases hx : O.cutoff x = 0
    · simpa [hx] using P.nonneg x a
    · exact add_nonneg (mul_nonneg (sub_nonneg.mpr (O.cutoff_le_one x)) (P.nonneg x a))
        (mul_nonneg (O.cutoff_nonneg x) (O.end_nonneg x hx a))
  separates a ha := by
    obtain ⟨x, hx⟩ := P.separates a ha
    refine ⟨x, fun hz => hx (le_antisymm ?_ (P.nonneg x a))⟩
    change (1 - O.cutoff x) * P.pairing x a a + O.cutoff x * O.endPairing x a a = 0 at hz
    have h := (O.blended_bounds x a).2
    rwa [hz, mul_zero] at h
  continuous a b :=
    ((continuous_const.sub O.cutoff_continuous).mul (P.continuous a b)).add (O.end_continuous a b)
  compact a b :=
    (HasCompactSupport.mul_left (f := fun x => 1 - O.cutoff x) (P.compact a b)).add
      (O.end_compact a b)

@[simp] theorem pairing_apply (x : X) (a b : V) :
    O.pairing.pairing x a b =
      (1 - O.cutoff x) * P.pairing x a b + O.cutoff x * O.endPairing x a b := rfl

theorem pairing_bounds (x : X) (a : V) :
    O.pairing.pairing x a a ≤ O.constant * P.pairing x a a ∧
      P.pairing x a a ≤ O.constant * O.pairing.pairing x a a :=
  O.blended_bounds x a

end OverlapTestPairing
end Pairing

section Completion

variable {X V : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
  [AddCommGroup V] [Module ℝ V]
  {P : IntegratedTestPairing X V} (O : OverlapTestPairing P) (μ : Measure X)
  [IsFiniteMeasureOnCompacts μ] [μ.IsOpenPosMeasure]

omit [μ.IsOpenPosMeasure] in
private theorem pairing_integrable (Q : IntegratedTestPairing X V) (a b : V) :
    Integrable (fun x => Q.pairing x a b) μ :=
  (Q.continuous a b).integrable_of_hasCompactSupport (Q.compact a b)

/-- Each global test contributes its localized core and end energies against
the same physical measure. -/
theorem integratedOverlap_norm_sq (a : IntegratedTestSpace O.pairing μ) :
    ‖a‖ ^ 2 =
      (∫ x, (1 - O.cutoff x) * P.pairing x a a ∂μ) +
        ∫ x, O.cutoff x * O.endPairing x a a ∂μ := by
  rw [integratedTestSpace_norm_sq]
  change (∫ x, (1 - O.cutoff x) * P.pairing x a a + O.cutoff x * O.endPairing x a a ∂μ) = _
  have hcore : Continuous (fun x => (1 - O.cutoff x) * P.pairing x a a) :=
    (continuous_const.sub O.cutoff_continuous).mul (P.continuous a a)
  exact integral_add
    (hcore.integrable_of_hasCompactSupport (HasCompactSupport.mul_left
      (f := fun x => 1 - O.cutoff x) (P.compact a a)))
    ((O.end_continuous a a).integrable_of_hasCompactSupport (O.end_compact a a))

omit [μ.IsOpenPosMeasure] in
private theorem integratedOverlap_bounds (a : V) :
    (∫ x, O.pairing.pairing x a a ∂μ) ≤ O.constant * ∫ x, P.pairing x a a ∂μ ∧
      (∫ x, P.pairing x a a ∂μ) ≤ O.constant * ∫ x, O.pairing.pairing x a a ∂μ := by
  have hp := pairing_integrable μ P a a
  have hq := pairing_integrable μ O.pairing a a
  constructor
  · rw [← integral_const_mul]
    exact integral_mono hq (hp.const_mul _) (fun x => (O.pairing_bounds x a).1)
  · rw [← integral_const_mul]
    exact integral_mono hp (hq.const_mul _) (fun x => (O.pairing_bounds x a).2)

private theorem integratedOverlap_forward_exists :
    ∃! T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion O.pairing μ,
      ∀ a : IntegratedTestSpace P μ,
        T (integratedTestInclusion P μ a) = integratedTestInclusion O.pairing μ a :=
  existsUnique_integratedTestExtension P μ O.pairing μ LinearMap.id O.constant
    (zero_le_one.trans O.one_le_constant) (fun a => (integratedOverlap_bounds O μ a).1)

private theorem integratedOverlap_backward_exists :
    ∃! T : IntegratedTestCompletion O.pairing μ →L[ℝ] IntegratedTestCompletion P μ,
      ∀ a : IntegratedTestSpace O.pairing μ,
        T (integratedTestInclusion O.pairing μ a) = integratedTestInclusion P μ a :=
  existsUnique_integratedTestExtension O.pairing μ P μ LinearMap.id O.constant
    (zero_le_one.trans O.one_le_constant) (fun a => (integratedOverlap_bounds O μ a).2)

/-- The two completed Hilbert norms are equivalent via the identity on the
underlying global test space. -/
def integratedOverlapEquiv :
    IntegratedTestCompletion P μ ≃L[ℝ] IntegratedTestCompletion O.pairing μ where
  toFun := (integratedOverlap_forward_exists O μ).exists.choose
  invFun := (integratedOverlap_backward_exists O μ).exists.choose
  map_add' := map_add _
  map_smul' := map_smul _
  left_inv := by
    have hf := (integratedOverlap_forward_exists O μ).exists.choose_spec
    have hb := (integratedOverlap_backward_exists O μ).exists.choose_spec
    intro z
    exact congrFun ((denseRange_integratedTestInclusion P μ).equalizer
      ((integratedOverlap_backward_exists O μ).exists.choose.continuous.comp
        (integratedOverlap_forward_exists O μ).exists.choose.continuous)
      continuous_id (by
        funext a
        simp only [Function.comp_apply, id_eq, hf a, hb a])) z
  right_inv := by
    have hf := (integratedOverlap_forward_exists O μ).exists.choose_spec
    have hb := (integratedOverlap_backward_exists O μ).exists.choose_spec
    intro z
    exact congrFun ((denseRange_integratedTestInclusion O.pairing μ).equalizer
      ((integratedOverlap_forward_exists O μ).exists.choose.continuous.comp
        (integratedOverlap_backward_exists O μ).exists.choose.continuous)
      continuous_id (by
        funext a
        simp only [Function.comp_apply, id_eq, hb a, hf a])) z
  continuous_toFun := (integratedOverlap_forward_exists O μ).exists.choose.continuous
  continuous_invFun := (integratedOverlap_backward_exists O μ).exists.choose.continuous

@[simp] theorem integratedOverlapEquiv_apply_test (a : IntegratedTestSpace P μ) :
    integratedOverlapEquiv O μ (integratedTestInclusion P μ a) =
      integratedTestInclusion O.pairing μ a :=
  (integratedOverlap_forward_exists O μ).exists.choose_spec a

@[simp] theorem integratedOverlapEquiv_symm_apply_test (a : IntegratedTestSpace O.pairing μ) :
    (integratedOverlapEquiv O μ).symm (integratedTestInclusion O.pairing μ a) =
      integratedTestInclusion P μ a :=
  (integratedOverlap_backward_exists O μ).exists.choose_spec a

variable {A : Type*} [AddCommGroup A] [Module ℝ A]
  {Q : IntegratedTestPairing X A} (N : OverlapTestPairing Q)

/-- Conjugate a bounded physical operator into the overlap norms, on both its
source and its target. -/
def integratedOverlapOperator
    (T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q μ) :
    IntegratedTestCompletion O.pairing μ →L[ℝ] IntegratedTestCompletion N.pairing μ :=
  (integratedOverlapEquiv N μ).toContinuousLinearMap.comp
    (T.comp (integratedOverlapEquiv O μ).symm.toContinuousLinearMap)

/-- The conjugacy commutes on the whole completed physical domain. -/
theorem integratedOverlapOperator_comp
    (T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q μ) :
    (integratedOverlapOperator O μ N T).comp (integratedOverlapEquiv O μ).toContinuousLinearMap =
      (integratedOverlapEquiv N μ).toContinuousLinearMap.comp T := by
  ext1 z
  change integratedOverlapEquiv N μ (T ((integratedOverlapEquiv O μ).symm
    (integratedOverlapEquiv O μ z))) = integratedOverlapEquiv N μ (T z)
  rw [ContinuousLinearEquiv.symm_apply_apply]

theorem integratedOverlapOperator_apply_test (D : V →ₗ[ℝ] A)
    (T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q μ)
    (hT : ∀ a : IntegratedTestSpace P μ, T (integratedTestInclusion P μ a) =
      integratedTestInclusion Q μ (D a)) (a : IntegratedTestSpace O.pairing μ) :
    integratedOverlapOperator O μ N T (integratedTestInclusion O.pairing μ a) =
      integratedTestInclusion N.pairing μ (D a) := by
  change integratedOverlapEquiv N μ (T ((integratedOverlapEquiv O μ).symm
    (integratedTestInclusion O.pairing μ a))) = _
  rw [integratedOverlapEquiv_symm_apply_test, hT a]
  exact integratedOverlapEquiv_apply_test N μ (D a)

theorem integratedOverlapOperator_unique (D : V →ₗ[ℝ] A)
    (T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q μ)
    (hT : ∀ a : IntegratedTestSpace P μ, T (integratedTestInclusion P μ a) =
      integratedTestInclusion Q μ (D a)) :
    ∃! S : IntegratedTestCompletion O.pairing μ →L[ℝ] IntegratedTestCompletion N.pairing μ,
      ∀ a : IntegratedTestSpace O.pairing μ,
        S (integratedTestInclusion O.pairing μ a) = integratedTestInclusion N.pairing μ (D a) := by
  have h := integratedOverlapOperator_apply_test O μ N D T hT
  refine ⟨integratedOverlapOperator O μ N T, h, ?_⟩
  intro S hS
  ext1 z
  exact congrFun ((denseRange_integratedTestInclusion O.pairing μ).equalizer
    S.continuous (integratedOverlapOperator O μ N T).continuous (by
      funext a
      exact (hS a).trans (h a).symm)) z

end Completion

section MarkedPuncture

open Bundle DifferentialGeometry
open scoped Manifold ContDiff

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- For supplied comparable end energies, the same physical gauge
differential is bounded in the patched norms, with a unique extension on the
global one-form domain and the actual scalar/negative two-form target. -/
theorem existsUnique_poleGaugeOverlapRealization (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ)
    (O : OverlapTestPairing (poleGaugePotentialPairing I e g δ))
    (N : OverlapTestPairing (poleGaugeTargetPairing I d e δ)) :
    ∃! S : IntegratedTestCompletion O.pairing (poleGaugeVolume I e g) →L[ℝ]
        IntegratedTestCompletion N.pairing (poleGaugeVolume I e g),
      ∀ a : IntegratedTestSpace O.pairing (poleGaugeVolume I e g),
        S (integratedTestInclusion O.pairing (poleGaugeVolume I e g) a) =
          integratedTestInclusion N.pairing (poleGaugeVolume I e g)
            (poleGaugeDifferential I d e a) := by
  obtain ⟨T, hT, _⟩ := existsUnique_poleGaugeBoundedRealization I d e δ
  exact integratedOverlapOperator_unique O _ N (poleGaugeDifferential I d e) T hT

end MarkedPuncture
end SmoothPoincare.MasterTwo
