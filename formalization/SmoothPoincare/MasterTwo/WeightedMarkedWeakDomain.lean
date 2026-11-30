import SmoothPoincare.MasterTwo.WeightedMarkedFredholm
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-! # Weak-domain reductions on the original marked puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `bcacf7a`. Actual serving model and effort are unavailable.

The completed source and target retain the original global tests and physical
measure. The adjoint representation and the primal regularity suppliers are
explicit. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Set Filter
open scoped ContDiff Manifold Topology Bundle RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private theorem eq_zero_of_dense_test_inner {A E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (i : A → E) (hi : DenseRange i) (z : E)
    (h : ∀ a, inner ℝ (i a) z = 0) : z = 0 := by
  have he : (fun w => inner ℝ w z) = (fun _ => 0) :=
    hi.equalizer (continuous_id.inner continuous_const) continuous_const (funext h)
  exact inner_self_eq_zero.mp (congrFun he z)

section Integrated

variable {X V : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
  [AddCommGroup V] [Module ℝ V]

/-- The completion preserves the full bilinear integral, including cross terms. -/
theorem integratedTestInclusion_inner (P : IntegratedTestPairing X V) (μ : Measure X)
    [IsFiniteMeasureOnCompacts μ] [μ.IsOpenPosMeasure] (a b : IntegratedTestSpace P μ) :
    inner ℝ (integratedTestInclusion P μ a) (integratedTestInclusion P μ b) =
      ∫ x, P.pairing x a b ∂μ := by
  simp only [UniformSpace.Completion.coe_toComplL, UniformSpace.Completion.inner_coe]
  rfl

end Integrated

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

variable (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

local notation "μ" => poleGaugeVolume I e g
local notation "ι₁" => integratedTestInclusion (poleGaugePotentialPairing I e g _) μ
local notation "ι₂" => integratedTestInclusion (poleGaugeTargetPairing I d e _) μ

/-- The bounded equation is equivalent to its full family of target tests. -/
theorem markedGaugeRealization_mem_ker_iff_test (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    z ∈ (markedGaugeRealization d e δ).ker ↔
      ∀ u : poleGaugeTargetTests I d, inner ℝ (ι₂ u) (markedGaugeRealization d e δ z) = 0 := by
  change markedGaugeRealization d e δ z = 0 ↔ _
  constructor
  · intro h u
    rw [h, inner_zero_right]
  · exact eq_zero_of_dense_test_inner _ (denseRange_poleGaugeL2Tests I d e δ) _

set_option backward.isDefEq.respectTransparency false in
/-- For an original compactly supported potential the completed null equation
is pointwise vanishing of the physical differential. -/
theorem markedGaugeRealization_test_mem_ker_iff (δ : ℝ) (a : poleGaugeTests I (p := p)) :
    integratedTestInclusion (poleGaugePotentialPairing I e g δ) μ a ∈
      (markedGaugeRealization d e δ).ker ↔
      ∀ x, poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val x = 0 := by
  change markedGaugeRealization d e δ (ι₁ a) = 0 ↔ _
  rw [markedGaugeRealization_test d e δ a]
  let u := poleGaugeDifferential I d e a
  have he : (ι₂ u : PoleGaugeL2Completion I d e δ) = 0 ↔ u = 0 := by
    constructor
    · intro hz
      apply UniformSpace.Completion.coe_injective (α := IntegratedTestSpace (poleGaugeTargetPairing I d e δ) μ)
      rwa [UniformSpace.Completion.coe_zero]
    · intro hz
      rw [hz, map_zero]
  refine he.trans ⟨?_, ?_⟩
  · intro hz x
    have hd := poleGaugeDifferential_eq I d e a x
    change (u.val.1 x, u.val.2 x) = _ at hd
    rw [hz] at hd
    exact hd.symm
  · intro hz
    apply Subtype.ext
    apply Prod.ext
    · apply ContMDiffMap.ext
      intro x
      exact congrArg Prod.fst ((poleGaugeDifferential_eq I d e a x).trans (hz x))
    · apply ContMDiffSection.ext
      intro x
      exact congrArg Prod.snd ((poleGaugeDifferential_eq I d e a x).trans (hz x))

/-- Testing the physical images of all global potential tests is equivalent to
orthogonality to the range of the completed operator. -/
theorem markedGaugeRealization_mem_range_orthogonal_iff_test (δ : ℝ)
    (y : PoleGaugeL2Completion I d e δ) :
    y ∈ (markedGaugeRealization d e δ).rangeᗮ ↔
      ∀ a : poleGaugeTests I (p := p), inner ℝ (ι₂ (poleGaugeDifferential I d e a)) y = 0 := by
  let T := markedGaugeRealization d e δ
  rw [Submodule.mem_orthogonal]
  constructor
  · intro h a
    rw [← markedGaugeRealization_test d e δ a]
    exact h _ ⟨ι₁ a, rfl⟩
  · intro h w hw
    obtain ⟨z, rfl⟩ := hw
    have he : (fun z => inner ℝ (T z) y) = (fun _ => 0) :=
      (denseRange_poleGaugeSobolevTests I e g δ).equalizer
        (T.continuous.inner continuous_const) continuous_const (by
          funext a
          exact (congrArg (fun w => inner ℝ w y) (markedGaugeRealization_test d e δ a)).trans (h a))
    exact congrFun he z

/-- The actual unweighted integrand against a scalar and negative two-form field. -/
def poleGaugeUnweightedPairing
    (u : poleGaugeTargetTests I d) (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm)
    (x : poleOpen p) : ℝ :=
  u.val.1 x * f x + ((d.scale x.val).conformal (e.logFactor x)).formMetric (u.val.2 x) (β x)

omit [IsManifold I ∞ M] [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem contMDiff_radius_rpow (κ : ℝ) :
    ContMDiff I 𝓘(ℝ) ∞ (fun x => e.radius x ^ κ) := by
  intro x
  exact (Real.contDiffAt_rpow_const_of_ne (e.positive x).ne').contMDiffAt.comp x (e.smooth x)

set_option backward.isDefEq.respectTransparency false in
/-- Pass from a physical-volume test representative to the corresponding
weighted Hilbert test by multiplying both slots by the reciprocal of the
target weight density. -/
def poleGaugeAdjointTest (δ : ℝ) (v : poleGaugeTargetTests I d) : poleGaugeTargetTests I d := by
  let k : poleOpen p → ℝ := fun x => e.radius x ^ (2*δ+2)
  have hk : ContMDiff I 𝓘(ℝ) ∞ k := contMDiff_radius_rpow e _
  let f : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯ :=
    ⟨fun x => k x * v.val.1 x, hk.mul v.val.1.contMDiff⟩
  let β : DifferentialForm I (poleOpen p) 2 :=
    ⟨fun x => k x • v.val.2 x, hk.smul_section v.val.2.contMDiff_toFun⟩
  refine ⟨(f, β), (mem_poleGaugeTargetTests I d _).2 ⟨?_, ?_⟩⟩
  · refine IsCompact.of_isClosed_subset ((mem_poleGaugeTargetTests I d _).1 v.property).1
      isClosed_closure (closure_mono ?_)
    intro x hx
    by_contra hn
    change ¬ ((v.val.1 x, v.val.2 x) ≠ (0 : ℝ × PoleTwoForm)) at hn
    have hz := not_not.mp hn
    change (k x * v.val.1 x, (k x • v.val.2 x : PoleTwoForm)) ≠ (0 : ℝ × PoleTwoForm) at hx
    have hz₁ : v.val.1 x = 0 := congrArg Prod.fst hz
    have hz₂ : (v.val.2 x : PoleTwoForm) = 0 := congrArg Prod.snd hz
    exact hx (by rw [hz₁, hz₂, mul_zero, smul_zero]; rfl)
  · intro x
    change (d.scale x.val).formStar (k x • (v.val.2 x : PoleTwoForm)) = -(k x • (v.val.2 x : PoleTwoForm))
    rw [map_smul, ((mem_poleGaugeTargetTests I d _).1 v.property).2 x, smul_neg]

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
theorem poleGaugeAdjointTest_apply (δ : ℝ) (v : poleGaugeTargetTests I d) (x : poleOpen p) :
    ((poleGaugeAdjointTest d e δ v).val.1 x, ((poleGaugeAdjointTest d e δ v).val.2 x : PoleTwoForm)) =
      (e.radius x ^ (2*δ+2) * v.val.1 x, e.radius x ^ (2*δ+2) • (v.val.2 x : PoleTwoForm)) := rfl

omit [IsManifold I ∞ M] [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem poleGaugeTargetWeight_cancel (δ : ℝ) (x : poleOpen p) :
    e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 *
      e.radius x ^ (2*δ+2) = 1 := by
  rw [pow_two, ← Real.rpow_add (e.positive x), ← Real.rpow_add (e.positive x),
    ← Real.rpow_add (e.positive x)]
  rw [show -4 + (-(δ - 1) + -(δ - 1)) + (2*δ+2) = 0 by ring, Real.rpow_zero]

set_option backward.isDefEq.respectTransparency false in
omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem poleGaugeTargetPairing_adjointTest (δ : ℝ) (u v : poleGaugeTargetTests I d)
    (x : poleOpen p) :
    (poleGaugeTargetPairing I d e δ).pairing x u (poleGaugeAdjointTest d e δ v) =
      poleGaugeUnweightedPairing d e u (fun q => v.val.1 q) (fun q => v.val.2 q) x := by
  rw [poleGaugeTargetPairing_eq]
  let t := (d.scale x.val).conformal (e.logFactor x)
  let k := e.radius x ^ (2*δ+2)
  let w := e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2
  change w * (u.val.1 x * (k * v.val.1 x) + t.formMetric (u.val.2 x) (k • v.val.2 x)) =
    u.val.1 x * v.val.1 x + t.formMetric (u.val.2 x) (v.val.2 x)
  rw [map_smul, smul_eq_mul]
  calc
    _ = (w*k) * (u.val.1 x * v.val.1 x + t.formMetric (u.val.2 x) (v.val.2 x)) := by ring
    _ = _ := by rw [poleGaugeTargetWeight_cancel e δ x, one_mul]

omit [I.Boundaryless] in
/-- The original physical-volume pairing of two global negative tests equals
the weighted Hilbert pairing after multiplication of the physical dual test. -/
theorem poleGaugeAdjointTest_inner (δ : ℝ) (u v : poleGaugeTargetTests I d) :
    inner ℝ (integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ u)
      (integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ (poleGaugeAdjointTest d e δ v)) =
      ∫ x, poleGaugeUnweightedPairing d e u (fun q => v.val.1 q) (fun q => v.val.2 q) x ∂μ := by
  exact (integratedTestInclusion_inner (poleGaugeTargetPairing I d e δ) μ u _).trans
    (integral_congr_ae (Eventually.of_forall (poleGaugeTargetPairing_adjointTest d e δ u v)))

/-- A physical-volume representative of a completed Hilbert target vector.
The norm, chirality and measurable pairings refer to the same physical
fields as the weak adjoint equation. Agreement is on every target test. -/
structure PoleGaugeWeakRepresentative (δ : ℝ) (y : PoleGaugeL2Completion I d e δ)
    (f : poleOpen p → ℝ) (β : poleOpen p → PoleTwoForm) : Prop where
  negative : ∀ᵐ x ∂μ, ((d.scale x.val).conformal (e.logFactor x)).formStar (β x) = -β x
  scalar_measurable : AEStronglyMeasurable f μ
  form_pairings_measurable : ∀ b : DifferentialForm I (poleOpen p) 2,
    AEStronglyMeasurable
      (fun x => ((d.scale x.val).conformal (e.logFactor x)).formMetric (β x) (b x)) μ
  finite : WeightedEndL2 μ e.radius 0 (endAdjointWeight δ)
    (fun x => Real.sqrt (f x ^ 2 + ((d.scale x.val).conformal (e.logFactor x)).formMetric (β x) (β x)))
  pairing_integrable : ∀ u : poleGaugeTargetTests I d,
    Integrable (poleGaugeUnweightedPairing d e u f β) μ
  pairing_agrees : ∀ u : poleGaugeTargetTests I d,
    inner ℝ (integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ u) y =
      ∫ x, poleGaugeUnweightedPairing d e u f β x ∂μ

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
set_option backward.isDefEq.respectTransparency false in
private theorem continuous_physical_formPairing (a b : DifferentialForm I (poleOpen p) 2) :
    Continuous (fun x => ((d.scale x.val).conformal (e.logFactor x)).formMetric (a x) (b x)) := by
  apply ContMDiff.continuous (I := I) (I' := 𝓘(ℝ)) (n := ∞)
  intro x₀
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := poleOpen p)) x₀
  have hx₀ : x₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have ha := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (a.contMDiff_toFun x₀)
  have hb := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (b.contMDiff_toFun x₀)
  have h := (((poleGaugeConformalScale_smooth I d e).metric x₀).clm_apply ha).clm_apply hb
  apply h.congr_of_eventuallyEq
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  symm
  change localFormMetric I t x₀ x (E ⟨x, a x⟩).2 (E ⟨x, b x⟩).2 =
    (t x).formMetric (a x) (b x)
  have he (q : PoleFormBundle I x) : E.symmL ℝ x (E ⟨x, q⟩).2 = q := by
    rw [E.symmL_apply hx]
    exact E.symm_apply_apply_mk hx q
  rw [localFormMetric, pullPairing_apply]
  change (t x).formMetric (E.symmL ℝ x (E ⟨x, a x⟩).2)
    (E.symmL ℝ x (E ⟨x, b x⟩).2) = _
  rw [he, he]

omit [I.Boundaryless] in
private theorem weightedEndL2_poleGaugeTargetTest (κ : ℝ) (v : poleGaugeTargetTests I d) :
    WeightedEndL2 μ e.radius 0 κ
      (fun x => Real.sqrt (v.val.1 x ^ 2 +
        ((d.scale x.val).conformal (e.logFactor x)).formMetric (v.val.2 x) (v.val.2 x))) := by
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  let q := fun x => v.val.1 x ^ 2 + (t x).formMetric (v.val.2 x) (v.val.2 x)
  have hq : Continuous q :=
    (v.val.1.contMDiff.continuous.pow 2).add (continuous_physical_formPairing d e _ _)
  have hn (x) : 0 ≤ q x := add_nonneg (sq_nonneg _) ((t x).formMetric_nonneg _)
  have hm : Continuous (cylindricalEndDensity e.radius) :=
    ENNReal.continuous_ofReal.comp (contMDiff_radius_rpow e (-4)).continuous
  let Q := poleGaugeTargetPairing I d e (κ + 1)
  have hi : Integrable (fun x => Q.pairing x v v) μ :=
    (Q.continuous v v).integrable_of_hasCompactSupport (Q.compact v v)
  have hF : Continuous (weightedEndCoefficient e.radius κ (fun x => Real.sqrt (q x))) :=
    (contMDiff_radius_rpow e (-κ)).continuous.mul (Real.continuous_sqrt.comp hq)
  change MemLp (weightedEndCoefficient e.radius κ (fun x => Real.sqrt (q x))) 2
    (cylindricalEndMeasure μ e.radius 0)
  rw [memLp_two_iff_integrable_sq_norm hF.aestronglyMeasurable, cylindricalEndMeasure,
    integrable_withDensity_iff_integrable_smul' hm.measurable
      (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  have huniv : e.radius ⁻¹' Ioi (0 : ℝ) = univ := Set.eq_univ_of_forall e.positive
  rw [physicalEndMeasure, huniv, Measure.restrict_univ]
  refine hi.congr (Eventually.of_forall fun x => ?_)
  change Q.pairing x v v =
    (cylindricalEndDensity e.radius x).toReal • ‖e.radius x ^ (-κ) • Real.sqrt (q x)‖ ^ 2
  rw [poleGaugeTargetPairing_eq]
  change e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(κ + 1 - 1))) ^ 2 *
      (v.val.1 x * v.val.1 x + (t x).formMetric (v.val.2 x) (v.val.2 x)) =
    (ENNReal.ofReal (e.radius x ^ (-4 : ℝ))).toReal * |e.radius x ^ (-κ) * Real.sqrt (q x)| ^ 2
  rw [add_sub_cancel_right, ENNReal.toReal_ofReal (Real.rpow_nonneg (e.positive x).le _),
    sq_abs, mul_pow, Real.sq_sqrt (hn x), ← mul_assoc, mul_assoc]
  simp only [q, pow_two]
  ring

omit [I.Boundaryless] in
/-- Every smooth compactly supported negative test supplies a physical
representative of its reweighted Hilbert inclusion. -/
theorem poleGaugeAdjointTest_represents (δ : ℝ) (v : poleGaugeTargetTests I d) :
    PoleGaugeWeakRepresentative d e δ
      (integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ (poleGaugeAdjointTest d e δ v))
      (fun q => v.val.1 q) (fun q => v.val.2 q) := by
  refine ⟨Eventually.of_forall fun x => ?_, v.val.1.contMDiff.continuous.aestronglyMeasurable,
    fun b => (continuous_physical_formPairing d e v.val.2 b).aestronglyMeasurable,
    weightedEndL2_poleGaugeTargetTest d e _ v, ?_, fun u => poleGaugeAdjointTest_inner d e δ u v⟩
  · rw [PoleFibreScale.conformal_formStar]
    exact ((mem_poleGaugeTargetTests I d _).1 v.property).2 x
  · intro u
    let Q := poleGaugeTargetPairing I d e δ
    let w := poleGaugeAdjointTest d e δ v
    exact ((Q.continuous u w).integrable_of_hasCompactSupport (Q.compact u w)).congr
      (Eventually.of_forall (poleGaugeTargetPairing_adjointTest d e δ u v))

/-- For a represented Hilbert target vector the original weak adjoint predicate
is precisely membership in the target orthogonal annihilator. -/
theorem PoleGaugeWeakRepresentative.weakAdjointNull_iff (δ : ℝ)
    {y : PoleGaugeL2Completion I d e δ} {f : poleOpen p → ℝ} {β : poleOpen p → PoleTwoForm}
    (h : PoleGaugeWeakRepresentative d e δ y f β) :
    IsPoleGaugeWeakAdjointNull I d e δ f β ↔ y ∈ (markedGaugeRealization d e δ).rangeᗮ := by
  have hpoint (a : poleGaugeTests I (p := p)) (x : poleOpen p) :
      poleGaugeUnweightedPairing d e (poleGaugeDifferential I d e a) f β x =
        let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val
        (u x).1 * f x + ((d.scale x.val).conformal (e.logFactor x)).formMetric (u x).2 (β x) := by
    unfold poleGaugeUnweightedPairing
    exact congrArg (fun u : ℝ × PoleTwoForm =>
      u.1 * f x + ((d.scale x.val).conformal (e.logFactor x)).formMetric u.2 (β x))
      (poleGaugeDifferential_eq I d e a x)
  rw [markedGaugeRealization_mem_range_orthogonal_iff_test]
  constructor
  · intro ha a
    rw [h.pairing_agrees]
    simp only [hpoint]
    exact (ha.2.2.2.2 a.val a.property).2
  · intro ha
    refine ⟨h.negative, h.scalar_measurable, h.form_pairings_measurable, h.finite, ?_⟩
    intro a ha'
    let b : poleGaugeTests I (p := p) := ⟨a, (mem_poleGaugeTests I a).2 ha'⟩
    have hi := h.pairing_integrable (poleGaugeDifferential I d e b)
    have hz := (h.pairing_agrees (poleGaugeDifferential I d e b)).symm.trans (ha b)
    have he := funext (hpoint b)
    rw [he] at hi hz
    exact ⟨hi, hz⟩

/-- For reweighted smooth compact negative tests, the original weak adjoint
equation is equivalent to orthogonality to the actual completed gauge range. -/
theorem poleGaugeAdjointTest_weakAdjointNull_iff (δ : ℝ) (v : poleGaugeTargetTests I d) :
    IsPoleGaugeWeakAdjointNull I d e δ (fun q => v.val.1 q) (fun q => v.val.2 q) ↔
      integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ (poleGaugeAdjointTest d e δ v) ∈
        (markedGaugeRealization d e δ).rangeᗮ :=
  (poleGaugeAdjointTest_represents d e δ v).weakAdjointNull_iff d e δ

omit [I.Boundaryless] in
/-- A physical representative that vanishes almost everywhere represents the
zero vector. Density removes any ambiguity on the completed target. -/
theorem PoleGaugeWeakRepresentative.eq_zero_of_ae_zero (δ : ℝ)
    {y : PoleGaugeL2Completion I d e δ} {f : poleOpen p → ℝ} {β : poleOpen p → PoleTwoForm}
    (h : PoleGaugeWeakRepresentative d e δ y f β)
    (hz : ∀ᵐ x ∂μ, f x = 0 ∧ β x = 0) : y = 0 := by
  apply eq_zero_of_dense_test_inner _ (denseRange_poleGaugeL2Tests I d e δ) y
  intro u
  refine (h.pairing_agrees u).trans ?_
  have he : poleGaugeUnweightedPairing d e u f β =ᵐ[μ] 0 := hz.mono fun x hx => by
    simp [poleGaugeUnweightedPairing, hx.1, hx.2]
  rw [integral_congr_ae he]
  simp

/-- The weak geometric midpoint vanishing suffices for the Hilbert annihilator
when target vectors in that annihilator have physical representatives. -/
theorem markedGauge_midpoint_adjoint_of_weak
    (represent : ∀ y ∈ (markedGaugeRealization d e (-(3/2))).rangeᗮ,
      ∃ f β, PoleGaugeWeakRepresentative d e (-(3/2)) y f β)
    (vanish : ∀ f β, IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β →
      ∀ᵐ x ∂μ, f x = 0 ∧ β x = 0) :
    (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥ := by
  apply eq_bot_iff.mpr
  intro y hy
  obtain ⟨f, β, h⟩ := represent y hy
  exact h.eq_zero_of_ae_zero d e _ (vanish f β ((h.weakAdjointNull_iff d e _).mpr hy))

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem poleGaugeSobolevIntegrand_zero_right (δ : ℝ)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    poleGaugeSobolevIntegrand I e g δ a 0 x = 0 := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let cov := leviCivitaConnectionOfMetric (I := I) h
  have hv : polePotentialSharp I h (0 : DifferentialForm I (poleOpen p) 1) =
      (0 : (x : poleOpen p) → TangentSpace I x) := by
    funext x
    unfold polePotentialSharp metricSharp
    change (metricFlatMap h x).symm
      ((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ)
        (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm 0).toLinearMap = 0
    rw [map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero]
  change e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-δ)) ^ 2 *
    h.inner x (polePotentialSharp I h a x) (polePotentialSharp I h 0 x) +
    e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 *
      ∑ j, h.inner x (cov (polePotentialSharp I h a) x (normalBasis h x j))
        (cov (polePotentialSharp I h 0) x (normalBasis h x j)) = 0
  rw [hv, cov.zero]
  simp

/-- The smooth geometric midpoint vanishing suffices for the completed primal
kernel when every completed null vector has a smooth finite-weight solution
whose integrated first jet represents it on all source tests. -/
theorem markedGauge_midpoint_primal_of_smooth
    (regularity : ∀ z ∈ (markedGaugeRealization d e (-(3/2))).ker,
      ∃ a : DifferentialForm I (poleOpen p) 1, HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a ∧
        (∀ x, poleGaugeOperator I d e.logFactor e.smooth_logFactor a x = 0) ∧
        ∀ b : poleGaugeTests I (p := p),
          Integrable (poleGaugeSobolevIntegrand I e g (-(3/2)) b.val a) μ ∧
          inner ℝ (ι₁ b) z = ∫ x, poleGaugeSobolevIntegrand I e g (-(3/2)) b.val a x ∂μ)
    (vanish : ∀ a : DifferentialForm I (poleOpen p) 1,
      HasFinitePoleGaugeSobolevNorm I e g (-(3/2)) a →
        (∀ x, poleGaugeOperator I d e.logFactor e.smooth_logFactor a x = 0) → a = 0) :
    (markedGaugeRealization d e (-(3/2))).ker = ⊥ := by
  apply eq_bot_iff.mpr
  intro z hz
  obtain ⟨a, ha, hnull, hrep⟩ := regularity z hz
  have hzero := vanish a ha hnull
  apply eq_zero_of_dense_test_inner _ (denseRange_poleGaugeSobolevTests I e g (-(3/2))) z
  intro b
  rw [(hrep b).2, hzero]
  simp only [poleGaugeSobolevIntegrand_zero_right, integral_zero]

end SmoothPoincare.MasterTwo
