import SmoothPoincare.MasterTwo.WeightedPunctureCompletionTarget
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Algebra.Order.Chebyshev
import DifferentialGeometry.Geometry.Operator.Gradient.MetricSharpSmoothness
import DifferentialGeometry.Geometry.Metric.BundleHom
import DifferentialGeometry.Geometry.Operator.Divergence
import DifferentialGeometry.Geometry.Metric.TensorInner.Tangent.Riemannian
import Mathlib.Topology.Algebra.LinearMapCompletion

/-! # Intrinsic test completions on the marked puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `75adc0e`. Actual serving model and effort are unavailable.
The tests range over the entire original open puncture, with no internal cut.
Physical volume and the metric pairings define both Hilbert norms on tests.
Completion gives globally dense test inclusions and extends the physical
differential under the chiral bound supplied in the companion module. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Metric
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Integral.Measure MeasureTheory Set Filter
open scoped Manifold ContDiff Topology Bundle

namespace SmoothPoincare.MasterTwo

section Integrated

variable {X V : Type*} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
  [AddCommGroup V] [Module ℝ V]

/-- Pairing data prior to integration. The hypotheses below are all pointwise
or local statements about the test functions, not hypotheses about a completed space. -/
structure IntegratedTestPairing (X V : Type*) [TopologicalSpace X]
    [AddCommGroup V] [Module ℝ V] where
  pairing : X → V →ₗ[ℝ] V →ₗ[ℝ] ℝ
  symm : ∀ x a b, pairing x a b = pairing x b a
  nonneg : ∀ x a, 0 ≤ pairing x a a
  separates : ∀ a : V, a ≠ 0 → ∃ x, pairing x a a ≠ 0
  continuous : ∀ a b, Continuous (fun x => pairing x a b)
  compact : ∀ a b, HasCompactSupport (fun x => pairing x a b)

variable (P : IntegratedTestPairing X V) (μ : Measure X)
  [IsFiniteMeasureOnCompacts μ] [μ.IsOpenPosMeasure]

/-- A type synonym carrying the integrated norm of the test space. -/
def IntegratedTestSpace (_P : IntegratedTestPairing X V) (_μ : Measure X) := V

instance : AddCommGroup (IntegratedTestSpace P μ) := inferInstanceAs (AddCommGroup V)
instance : Module ℝ (IntegratedTestSpace P μ) := inferInstanceAs (Module ℝ V)

omit [μ.IsOpenPosMeasure] in
private theorem IntegratedTestPairing.integrable (a b : V) :
    Integrable (fun x => P.pairing x a b) μ :=
  (P.continuous a b).integrable_of_hasCompactSupport (P.compact a b)

@[instance_reducible] private def IntegratedTestSpace.core : InnerProductSpace.Core ℝ (IntegratedTestSpace P μ) where
  inner a b := ∫ x, P.pairing x a b ∂μ
  conj_inner_symm a b := by
    change (∫ x, P.pairing x b a ∂μ) = ∫ x, P.pairing x a b ∂μ
    exact integral_congr_ae (Eventually.of_forall fun x => P.symm x b a)
  re_inner_nonneg a := integral_nonneg (fun x => P.nonneg x a)
  add_left a b c := by
    convert integral_add (P.integrable μ (a : V) (c : V)) (P.integrable μ (b : V) (c : V)) using 1
    congr 1
    funext x
    exact congrFun (congrArg DFunLike.coe ((P.pairing x).map_add (a : V) (b : V))) (c : V)
  smul_left a b c := by
    change (∫ x, P.pairing x (c • (a : V)) b ∂μ) =
      c * ∫ x, P.pairing x a b ∂μ
    convert integral_const_mul c (fun x => P.pairing x (a : V) (b : V)) using 1
    congr 1
    funext x
    exact congrFun (congrArg DFunLike.coe ((P.pairing x).map_smul c (a : V))) (b : V)
  definite a ha := by
    by_contra hne
    obtain ⟨x, hx⟩ := P.separates a hne
    have hpos := (P.continuous a a).integral_pos_of_hasCompactSupport_nonneg_nonzero
      (μ := μ) (P.compact a a) (fun y => P.nonneg y a) hx
    exact hpos.ne' ha

instance : NormedAddCommGroup (IntegratedTestSpace P μ) :=
  letI := IntegratedTestSpace.core P μ
  InnerProductSpace.Core.toNormedAddCommGroup (𝕜 := ℝ)

instance : InnerProductSpace ℝ (IntegratedTestSpace P μ) :=
  InnerProductSpace.ofCore (IntegratedTestSpace.core P μ).toCore

theorem integratedTestSpace_norm_sq (a : IntegratedTestSpace P μ) :
    ‖a‖ ^ 2 = ∫ x, P.pairing x a a ∂μ := by
  convert (real_inner_self_eq_norm_sq a).symm using 1

/-- The completion is a Hilbert space by the real inner-product completion theorem. -/
abbrev IntegratedTestCompletion := UniformSpace.Completion (IntegratedTestSpace P μ)

/-- Canonical inclusion of every test. -/
abbrev integratedTestInclusion : IntegratedTestSpace P μ →L[ℝ]
    IntegratedTestCompletion P μ := UniformSpace.Completion.toComplL

theorem denseRange_integratedTestInclusion : DenseRange (integratedTestInclusion P μ) :=
  UniformSpace.Completion.denseRange_coe

theorem norm_sq_integratedTestInclusion (a : IntegratedTestSpace P μ) :
    ‖integratedTestInclusion P μ a‖ ^ 2 = ∫ x, P.pairing x a a ∂μ := by
  rw [UniformSpace.Completion.coe_toComplL, UniformSpace.Completion.norm_coe,
    integratedTestSpace_norm_sq]

/-- The extension has precisely the same test values and is uniquely determined by them. -/
theorem existsUnique_integratedTestExtension
    {Y A : Type*} [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    [AddCommGroup A] [Module ℝ A]
    (Q : IntegratedTestPairing Y A) (η : Measure Y)
    [IsFiniteMeasureOnCompacts η] [η.IsOpenPosMeasure]
    (D : V →ₗ[ℝ] A) (K : ℝ) (hK : 0 ≤ K)
    (hcompare : ∀ a, (∫ y, Q.pairing y (D a) (D a) ∂η) ≤
      K * ∫ x, P.pairing x a a ∂μ) :
    ∃! T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q η,
      ∀ a : IntegratedTestSpace P μ,
        T (integratedTestInclusion P μ a) = integratedTestInclusion Q η (D a) := by
  let L : IntegratedTestSpace P μ →ₗ[ℝ] IntegratedTestSpace Q η := D
  have hb (a : IntegratedTestSpace P μ) : ‖L a‖ ≤ Real.sqrt K * ‖a‖ := by
    have hh := hcompare a
    change (∫ y, Q.pairing y (L a) (L a) ∂η) ≤ _ at hh
    rw [← integratedTestSpace_norm_sq, ← integratedTestSpace_norm_sq] at hh
    apply nonneg_le_nonneg_of_sq_le_sq (mul_nonneg (Real.sqrt_nonneg _) (norm_nonneg _))
    simpa only [← pow_two, mul_pow, Real.sq_sqrt hK] using hh
  let S := (integratedTestInclusion Q η).comp (L.mkContinuous (Real.sqrt K) hb)
  exact ⟨S.fromCompletion, fun a => S.fromCompletion_apply_coe a,
    fun T hT => (S.fromCompletion_unique T fun a => (hT a).symm).symm⟩

end Integrated

section Puncture

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}

/-- For a linear evaluation into a fixed additive fibre, compact support cuts out
    a linear subspace. The topological support is taken on the entire base. -/
private def compactlySupportedTests {X V F : Type*} [TopologicalSpace X] [T2Space X]
    [AddCommGroup V] [Module ℝ V] [AddCommGroup F] [Module ℝ F]
    (ev : V →ₗ[ℝ] X → F) : Submodule ℝ V where
  carrier := {a | HasCompactSupport (ev a)}
  zero_mem' := by simp [HasCompactSupport.zero]
  add_mem' := fun {a b} (ha : HasCompactSupport (ev a)) (hb : HasCompactSupport (ev b)) => by
    change HasCompactSupport (ev (a + b))
    rw [map_add]
    exact ha.add hb
  smul_mem' := fun c {a} (ha : HasCompactSupport (ev a)) => by
    change HasCompactSupport (ev (c • a))
    rw [map_smul]
    exact ha.smul_left (f := fun _ : X => c)

/-- All globally smooth one-forms of compact support on the marked puncture. -/
def poleGaugeTests : Submodule ℝ (DifferentialForm I (poleOpen p) 1) :=
  compactlySupportedTests
    ({ toFun := fun a x => a x
       map_add' := fun _ _ => rfl
       map_smul' := fun _ _ => rfl } :
      DifferentialForm I (poleOpen p) 1 →ₗ[ℝ] (poleOpen p → PoleModel [⋀^Fin 1]→L[ℝ] ℝ))

omit [I.Boundaryless] in
@[simp] theorem mem_poleGaugeTests (a : DifferentialForm I (poleOpen p) 1) :
    a ∈ poleGaugeTests I ↔ IsCompact (closure {x | a x ≠ 0}) := Iff.rfl

set_option backward.isDefEq.respectTransparency false in
/-- The actual smooth scalar and two-form test pairs, with negative chirality
in the marked orientation and compact support on the whole puncture. -/
def poleGaugeTargetTests (d : RiemannianHodgeContract I g ν p s) :
    Submodule ℝ (C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯ × DifferentialForm I (poleOpen p) 2) :=
  compactlySupportedTests
    ({ toFun := fun a x => (a.1 x, a.2 x)
       map_add' := fun _ _ => rfl
       map_smul' := fun _ _ => rfl } :
      (C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯ × DifferentialForm I (poleOpen p) 2) →ₗ[ℝ]
        (poleOpen p → ℝ × PoleTwoForm)) ⊓
    { carrier := {a | ∀ x : poleOpen p, (d.scale x.val).formStar (a.2 x) = -(a.2 x)}
      zero_mem' := fun x => by change (d.scale x.val).formStar 0 = -0; simp
      add_mem' := fun {a b} ha hb x => by
        change (d.scale x.val).formStar ((a.2 x : PoleTwoForm) + (b.2 x : PoleTwoForm)) =
          -((a.2 x : PoleTwoForm) + (b.2 x : PoleTwoForm))
        rw [map_add, ha x, hb x, neg_add]
      smul_mem' := fun c {a} ha x => by
        change (d.scale x.val).formStar (c • (a.2 x : PoleTwoForm)) = -(c • (a.2 x : PoleTwoForm))
        rw [map_smul, ha x, smul_neg] }

omit [I.Boundaryless] in
@[simp] theorem mem_poleGaugeTargetTests (d : RiemannianHodgeContract I g ν p s)
    (u : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯ × DifferentialForm I (poleOpen p) 2) :
    u ∈ poleGaugeTargetTests I d ↔
      IsCompact (closure {x : poleOpen p | (u.1 x, u.2 x) ≠ (0 : ℝ × PoleTwoForm)}) ∧
      ∀ x : poleOpen p, (d.scale x.val).formStar (u.2 x) = -(u.2 x) := Iff.rfl

/-- The exact covariant first-order pairing, expressed through the vector duals.
Metric compatibility identifies the derivative with the one-form derivative.
The orthonormal-basis sum is the Hilbert–Schmidt pairing. The radial powers
include the dimension-four cylindrical density against physical volume. -/
def poleGaugeSobolevIntegrand (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)
    (δ : ℝ) (a b : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : ℝ :=
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let v := polePotentialSharp I h a
  let w := polePotentialSharp I h b
  let cov := leviCivitaConnectionOfMetric (I := I) h
  e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-δ)) ^ 2 * h.inner x (v x) (w x) +
    e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 *
      ∑ j, h.inner x (cov v x (normalBasis h x j)) (cov w x (normalBasis h x j))

/-- The exact physical pairing in the scalar and conformally scaled two-form slots. -/
def poleGaugeTargetIntegrand (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) (u v : ℝ × PoleTwoForm) (x : poleOpen p) : ℝ :=
  let t := (d.scale x.val).conformal (e.logFactor x)
  e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 *
    (u.1 * v.1 + t.formMetric u.2 v.2)

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
/-- The vector field dual to a smooth one-form is smooth in the physical metric. -/
theorem contMDiff_polePotentialSharp (h : SmoothRiemannianMetric I (poleOpen p))
    (a : DifferentialForm I (poleOpen p) 1) :
    ContMDiff I (I.prod 𝓘(ℝ, PoleModel)) ∞
      (fun x => TotalSpace.mk' PoleModel x (polePotentialSharp I h a x)) := by
  let θ (x : poleOpen p) := (ContinuousAlternatingMap.ofSubsingletonLIE
    (𝕜 := ℝ) (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm (a x)
  change ContMDiff I (I.prod 𝓘(ℝ, PoleModel)) ∞
    (fun x => TotalSpace.mk' PoleModel x (metricSharp h x (θ x).toLinearMap))
  apply metricSharp_contMDiff_total
  intro α j x hx
  let FA := PoleModel [⋀^Fin 1]→L[ℝ] ℝ
  let VA := Bundle.continuousAlternatingMap ℝ (Fin 1) PoleModel (TangentSpace I)
    ℝ (Bundle.Trivial (poleOpen p) ℝ)
  let Eα := trivializationAt FA VA α
  have hxα : x ∈ Eα.baseSet := by
    change x ∈ (Bundle.Trivialization.continuousAlternatingMap ℝ (Fin 1)
      (trivializationAt PoleModel (TangentSpace I) α)
      (trivializationAt ℝ (Bundle.Trivial (poleOpen p) ℝ) α)).baseSet
    refine ⟨?_, ?_⟩
    · simpa only [TangentBundle.trivializationAt_baseSet] using hx
    · change x ∈ Set.univ
      trivial
  have ha : ContMDiffAt I 𝓘(ℝ, FA) ∞ (fun y => (Eα ⟨y, a y⟩).2) x :=
    (Bundle.Trivialization.contMDiffAt_section_iff Eα hxα).mp (a.contMDiff_toFun x)
  let b := DifferentialGeometry.Tensor.Coordinates.chartModelBasis PoleModel j
  let L : FA →L[ℝ] ℝ := (ContinuousLinearMap.apply ℝ ℝ b).comp
    ((ContinuousAlternatingMap.ofSubsingletonLIE
      (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)).symm.toLinearIsometry.toContinuousLinearMap)
  have hL := L.contDiff.contMDiff.contMDiffAt.comp x ha
  apply hL.contMDiffWithinAt.congr
  · intro y _
    change (θ y) _ = L ((Eα ⟨y, a y⟩).2)
    rw [show (Eα ⟨y, a y⟩).2 = (a y).compContinuousLinearMap
      ((trivializationAt PoleModel (TangentSpace I) α).symmL ℝ y) from
      continuousAlternatingMap_trivializationAt_apply I (poleOpen p) 1 α y (a y)]
    rfl
  · change (θ x) _ = L ((Eα ⟨x, a x⟩).2)
    rw [show (Eα ⟨x, a x⟩).2 = (a x).compContinuousLinearMap
      ((trivializationAt PoleModel (TangentSpace I) α).symmL ℝ x) from
      continuousAlternatingMap_trivializationAt_apply I (poleOpen p) 1 α x (a x)]
    rfl

set_option backward.isDefEq.respectTransparency false in
private def polePotentialSharpLinear (h : SmoothRiemannianMetric I (poleOpen p)) :
    DifferentialForm I (poleOpen p) 1 →ₗ[ℝ] ((x : poleOpen p) → TangentSpace I x) where
  toFun := polePotentialSharp I h
  map_add' a b := by
    funext x
    let L := (ContinuousAlternatingMap.ofSubsingletonLIE
      (𝕜 := ℝ) (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm
    change (metricFlatMap h x).symm (L (a x + b x)).toLinearMap =
      (metricFlatMap h x).symm (L (a x)).toLinearMap + (metricFlatMap h x).symm (L (b x)).toLinearMap
    rw [map_add, ContinuousLinearMap.toLinearMap_add, map_add]
  map_smul' c a := by
    funext x
    let L := (ContinuousAlternatingMap.ofSubsingletonLIE
      (𝕜 := ℝ) (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm
    change (metricFlatMap h x).symm (L (c • a x)).toLinearMap =
      c • (metricFlatMap h x).symm (L (a x)).toLinearMap
    rw [map_smul, ContinuousLinearMap.toLinearMap_smul, map_smul]

set_option backward.isDefEq.respectTransparency false in
private def polePotentialCovariantAt (h : SmoothRiemannianMetric I (poleOpen p))
    (x : poleOpen p) : DifferentialForm I (poleOpen p) 1 →ₗ[ℝ]
      (TangentSpace I x →L[ℝ] TangentSpace I x) where
  toFun a := leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x
  map_add' a b := by
    let cov := leviCivitaConnectionOfMetric (I := I) h
    change cov (polePotentialSharpLinear I h (a + b)) x = _
    rw [(polePotentialSharpLinear I h).map_add a b]
    exact cov.isCovariantDerivativeOnUniv.add
      ((contMDiff_polePotentialSharp I h a x).mdifferentiableAt (by simp))
      ((contMDiff_polePotentialSharp I h b x).mdifferentiableAt (by simp))
  map_smul' c a := by
    let cov := leviCivitaConnectionOfMetric (I := I) h
    change cov (polePotentialSharpLinear I h (c • a)) x = _
    rw [(polePotentialSharpLinear I h).map_smul c a]
    exact cov.isCovariantDerivativeOnUniv.smul_const c
      ((contMDiff_polePotentialSharp I h a x).mdifferentiableAt (by simp))

private def polePotentialCovariantSlot (h : SmoothRiemannianMetric I (poleOpen p))
    (x : poleOpen p) (j : Fin (Module.finrank ℝ PoleModel)) :
    DifferentialForm I (poleOpen p) 1 →ₗ[ℝ] TangentSpace I x :=
  ((ContinuousLinearMap.apply ℝ (TangentSpace I x) (normalBasis h x j)).toLinearMap).comp
    (polePotentialCovariantAt I h x)

private def polePotentialSharpAt (h : SmoothRiemannianMetric I (poleOpen p))
    (x : poleOpen p) : DifferentialForm I (poleOpen p) 1 →ₗ[ℝ] TangentSpace I x :=
  (LinearMap.proj x).comp (polePotentialSharpLinear I h)

private def poleGaugeSobolevBilinear (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)
    (δ : ℝ) (x : poleOpen p) : DifferentialForm I (poleOpen p) 1 →ₗ[ℝ]
      DifferentialForm I (poleOpen p) 1 →ₗ[ℝ] ℝ :=
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let B : TangentSpace I x →ₗ[ℝ] TangentSpace I x →ₗ[ℝ] ℝ :=
    LinearMap.mk₂ ℝ (fun a b => h.inner x a b)
      (fun a b c => by rw [map_add, add_apply])
      (fun a b c => by rw [map_smul, smul_apply])
      (fun a b c => (h.inner x a).map_add b c)
      (fun a b c => (h.inner x b).map_smul a c)
  let s := polePotentialSharpAt I h x
  let t := fun j => polePotentialCovariantSlot I h x j
  (e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-δ)) ^ 2) • (B.compl₁₂ s s) +
    (e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2) • ∑ j, B.compl₁₂ (t j) (t j)

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem poleGaugeSobolevBilinear_apply (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)
    (δ : ℝ) (a b : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    poleGaugeSobolevBilinear I e g δ x a b = poleGaugeSobolevIntegrand I e g δ a b x := by
  simp only [poleGaugeSobolevBilinear, poleGaugeSobolevIntegrand, LinearMap.add_apply,
    LinearMap.smul_apply, LinearMap.sum_apply, LinearMap.compl₁₂_apply, LinearMap.mk₂_apply,
    smul_eq_mul]
  rfl

omit [I.Boundaryless] in
private theorem normalBasis_inner_eq_repr (h : SmoothRiemannianMetric I (poleOpen p))
    (x : poleOpen p) (v : TangentSpace I x) (i : Fin (Module.finrank ℝ PoleModel)) :
    h.inner x (normalBasis h x i) v = (normalBasis h x).repr v i := by
  classical
  conv_lhs => rw [← (normalBasis h x).sum_repr v]
  simp only [map_sum, map_smul, smul_eq_mul, normalBasis_inner, mul_ite, mul_one, mul_zero]
  simp

omit [I.Boundaryless] in
/-- The codifferential of the actual one-form is the negative metric trace. -/
theorem poleGaugeCodifferential_eq_frameTrace (h : SmoothRiemannianMetric I (poleOpen p))
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    poleGaugeCodifferential I h a x =
      -∑ j, h.inner x (normalBasis h x j)
        (leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (normalBasis h x j)) := by
  classical
  rw [poleGaugeCodifferential, divergence_eq, LinearMap.trace_eq_matrix_trace ℝ (normalBasis h x),
    Matrix.trace]
  simp only [Matrix.diag_apply, LinearMap.toMatrix_apply, normalBasis_inner_eq_repr]
  rfl

omit [I.Boundaryless] in
/-- The scalar slot of the actual operator is bounded at every point by the
physical squared covariant derivative, with factor four from the trace. -/
theorem poleGaugeCodifferential_sq_le (h : SmoothRiemannianMetric I (poleOpen p))
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    poleGaugeCodifferential I h a x ^ 2 ≤
      4 * ∑ j,
        let w := leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (normalBasis h x j)
        h.inner x w w := by
  rw [poleGaugeCodifferential_eq_frameTrace I, neg_sq]
  let w := fun j => leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a)
    x (normalBasis h x j)
  let k := fun j => h.inner x (normalBasis h x j) (w j)
  have hd : Fintype.card (Fin (Module.finrank ℝ PoleModel)) = 4 := by simp [PoleModel]
  calc
    (∑ j, k j) ^ 2 ≤ 4 * ∑ j, k j ^ 2 := by
      simpa only [Finset.card_univ, hd, Nat.cast_ofNat] using
        (sq_sum_le_card_mul_sum_sq (s := Finset.univ) (f := k))
    _ ≤ 4 * ∑ j, h.inner x (w j) (w j) := by
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      apply Finset.sum_le_sum
      intro j _
      let t := normalBasis h x j
      have hn := metric_inner_self_nonneg h x (w j - k j • t)
      have ht : h.inner x t t = 1 := by simp [t, normalBasis_inner]
      have hc : h.inner x (w j) t = k j := h.symm x (w j) t
      simp only [map_sub, map_smul, sub_apply,
        smul_apply, smul_eq_mul, ht, hc, mul_one] at hn
      change 0 ≤ (h.inner x (w j) (w j) - k j * k j) - k j * (k j - k j) at hn
      nlinarith only [hn]

omit [I.Boundaryless] in
private theorem polePotential_zero_off_support (h : SmoothRiemannianMetric I (poleOpen p))
    (a : poleGaugeTests I (p := p)) {x : poleOpen p}
    (hx : x ∉ closure {y | a.val y ≠ 0}) :
    polePotentialSharp I h a.val x = 0 ∧ polePotentialCovariantAt I h x a.val = 0 := by
  let cov := leviCivitaConnectionOfMetric (I := I) h
  let f : poleOpen p → PoleModel [⋀^Fin 1]→L[ℝ] ℝ := fun y => a.val y
  have he := (notMem_tsupport_iff_eventuallyEq (f := f)).1 hx
  have hv : polePotentialSharp I h a.val =ᶠ[𝓝 x] (0 : (y : poleOpen p) → TangentSpace I y) := by
    filter_upwards [he] with y hy
    change a.val y = 0 at hy
    unfold polePotentialSharp metricSharp
    rw [hy, map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero]
    rfl
  refine ⟨hv.eq_of_nhds, ?_⟩
  change cov (polePotentialSharp I h a.val) x = 0
  rw [cov.isCovariantDerivativeOnUniv.congr_of_eventuallyEq
    ((contMDiff_polePotentialSharp I h a.val x).mdifferentiableAt (by simp))
    (mdifferentiableAt_zeroSection ..) (by simp) hv]
  exact congrFun cov.zero x

omit [I.Boundaryless] in
private theorem poleGaugeSobolevIntegrand_compact (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) (a b : poleGaugeTests I (p := p)) :
    HasCompactSupport (fun x => poleGaugeSobolevIntegrand I e g δ a.val b.val x) := by
  refine HasCompactSupport.of_support_subset_isCompact a.property ?_
  intro x hx
  by_contra h
  obtain ⟨h₀, h₁⟩ := polePotential_zero_off_support I
    (poleEndMetric I g p e.logFactor e.smooth_logFactor) a h
  apply hx
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  change e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-δ)) ^ 2 *
      h.inner x (polePotentialSharp I h a.val x) (polePotentialSharp I h b.val x) +
    e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 *
      ∑ j, h.inner x ((polePotentialCovariantAt I h x a.val) (normalBasis h x j))
        ((polePotentialCovariantAt I h x b.val) (normalBasis h x j)) = 0
  rw [h₀, map_zero, zero_apply, mul_zero, zero_add]
  suffices (∑ j, h.inner x (polePotentialCovariantAt I h x a.val (normalBasis h x j))
      (polePotentialCovariantAt I h x b.val (normalBasis h x j))) = 0 by rw [this, mul_zero]
  apply Finset.sum_eq_zero
  intro j _
  rw [h₁, zero_apply, map_zero, zero_apply]

omit [I.Boundaryless] in
private theorem polePotentialSharp_ne_zero (h : SmoothRiemannianMetric I (poleOpen p))
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) (ha : a x ≠ 0) :
    polePotentialSharp I h a x ≠ 0 := by
  let L := (ContinuousAlternatingMap.ofSubsingletonLIE
    (𝕜 := ℝ) (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm
  intro hz
  apply ha
  change (metricFlatMap h x).symm (L (a x)).toLinearMap = 0 at hz
  apply L.injective
  apply ContinuousLinearMap.coe_injective (σ₁₂ := RingHom.id ℝ)
  have he := (metricFlatMap h x).symm.injective (hz.trans ((metricFlatMap h x).symm.map_zero).symm)
  rw [map_zero]
  exact he

omit [I.Boundaryless] in
private theorem poleGaugeSobolevIntegrand_nonneg (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1)
    (x : poleOpen p) : 0 ≤ poleGaugeSobolevIntegrand I e g δ a a x := by
  unfold poleGaugeSobolevIntegrand
  have hr := Real.rpow_nonneg (e.positive x).le (-4 : ℝ)
  exact add_nonneg (mul_nonneg (mul_nonneg hr (sq_nonneg _)) (metric_inner_self_nonneg _ _ _))
    (mul_nonneg (mul_nonneg hr (sq_nonneg _))
      (Finset.sum_nonneg fun _ _ => metric_inner_self_nonneg _ _ _))

omit [I.Boundaryless] in
private theorem poleGaugeSobolevIntegrand_pos (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1)
    (x : poleOpen p) (ha : a x ≠ 0) : 0 < poleGaugeSobolevIntegrand I e g δ a a x := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  have h₀ := h.pos x _ (polePotentialSharp_ne_zero I h a x ha)
  have hr (j : ℝ) := Real.rpow_pos_of_pos (e.positive x) j
  unfold poleGaugeSobolevIntegrand
  exact add_pos_of_pos_of_nonneg
    (mul_pos (mul_pos (hr (-4)) (pow_pos (hr (-δ)) _)) h₀)
    (mul_nonneg (mul_nonneg (hr (-4)).le (sq_nonneg _))
      (Finset.sum_nonneg fun _ _ => metric_inner_self_nonneg _ _ _))

omit [I.Boundaryless] in
attribute [-instance] DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedAddCommGroup
  DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedSpace in
set_option backward.isDefEq.respectTransparency false in
private theorem continuous_normalBasis_hilbertSchmidt (h : SmoothRiemannianMetric I (poleOpen p))
    {A B : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (hA : ContMDiff I (I.prod 𝓘(ℝ, PoleModel →L[ℝ] PoleModel)) ∞
      (fun x => TotalSpace.mk' (PoleModel →L[ℝ] PoleModel) x (A x)))
    (hB : ContMDiff I (I.prod 𝓘(ℝ, PoleModel →L[ℝ] PoleModel)) ∞
      (fun x => TotalSpace.mk' (PoleModel →L[ℝ] PoleModel) x (B x))) :
    Continuous (fun x => ∑ j, h.inner x (A x (normalBasis h x j)) (B x (normalBasis h x j))) := by
  let V : poleOpen p → Type := TangentSpace I
  let : RiemannianBundle V := ⟨h.toRiemannianMetric⟩
  let gHom := homContMDiffRiemannianMetric (IB := I) (n := ∞)
    (FU := PoleModel) (FV := PoleModel) V V
  let W := fun x => V x →L[ℝ] V x
  have hpair := ContMDiff.clm_bundle_apply₂
      (E₁ := W) (E₂ := W) (E₃ := Bundle.Trivial (poleOpen p) ℝ)
      (b := fun x : poleOpen p => x) (ψ := gHom.inner) (v := A) (w := B)
      gHom.contMDiff hA hB
  have hc : ContMDiff I 𝓘(ℝ) ∞ (fun x => gHom.inner x (A x) (B x)) := by
    intro x
    have hh := hpair x
    rw [contMDiffAt_totalSpace] at hh
    exact hh.2
  apply hc.continuous.congr
  intro x
  rw [homContMDiffRiemannianMetric_inner]
  let gBasis := normalBasis h x
  have ho : Orthonormal ℝ gBasis := by
    rw [orthonormal_iff_ite]
    exact fun i j => normalBasis_inner h x i j
  let b := OrthonormalBasis.mk ho (by simp [gBasis])
  rw [ContinuousLinearMap.hilbertSchmidtInner_eq_sum b]
  simp only [b, OrthonormalBasis.coe_mk]
  rfl

omit [IsManifold I ∞ M] [I.Boundaryless] in
private theorem continuous_endWeight (e : MarkedEndRadius I C) (q : ℝ) :
    Continuous (fun x => e.radius x ^ q) :=
  e.smooth.continuous.rpow continuous_const (fun x => Or.inl (e.positive x).ne')

omit [I.Boundaryless] in
private theorem poleGaugeSobolevIntegrand_continuous (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) (a b : DifferentialForm I (poleOpen p) 1) :
    Continuous (fun x => poleGaugeSobolevIntegrand I e g δ a b x) := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let v : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type)⟯ :=
    ⟨polePotentialSharp I h a, contMDiff_polePotentialSharp I h a⟩
  let w : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type)⟯ :=
    ⟨polePotentialSharp I h b, contMDiff_polePotentialSharp I h b⟩
  let cov := leviCivitaConnectionOfMetric (I := I) h
  have hc := leviCivitaConnectionOfMetric_contMDiffCovariantDerivative (I := I) h
  have hcovv := contMDiffOn_univ.mp (hc.contMDiff.contMDiff v.contMDiff.contMDiffOn)
  have hcovw := contMDiffOn_univ.mp (hc.contMDiff.contMDiff w.contMDiff.contMDiffOn)
  exact (((continuous_endWeight I e (-4)).mul ((continuous_endWeight I e (-δ)).pow 2)).mul
    (TangentBundle.continuous_g_inner_of_smooth_sections h v w)).add
    (((continuous_endWeight I e (-4)).mul ((continuous_endWeight I e (-(δ - 1))).pow 2)).mul
      (continuous_normalBasis_hilbertSchmidt I h hcovv hcovw))

set_option backward.isDefEq.respectTransparency false in
def poleGaugePotentialPairing (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) :
    IntegratedTestPairing (poleOpen p) (poleGaugeTests I (p := p)) where
  pairing x := (poleGaugeSobolevBilinear I e g δ x).compl₁₂
    (poleGaugeTests I).subtype (poleGaugeTests I).subtype
  symm x a b := by
    simp only [LinearMap.compl₁₂_apply, Submodule.subtype_apply, poleGaugeSobolevBilinear_apply]
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    let A := polePotentialSharp I h a.val
    let B := polePotentialSharp I h b.val
    let cov := leviCivitaConnectionOfMetric (I := I) h
    have hsum : (∑ j, h.inner x (cov A x (normalBasis h x j)) (cov B x (normalBasis h x j))) =
        ∑ j, h.inner x (cov B x (normalBasis h x j)) (cov A x (normalBasis h x j)) := by
      exact Finset.sum_congr rfl fun _ _ => h.symm x _ _
    change _ * h.inner x (A x) (B x) +
      _ * (∑ j, h.inner x (cov A x (normalBasis h x j)) (cov B x (normalBasis h x j))) =
      _ * h.inner x (B x) (A x) +
      _ * (∑ j, h.inner x (cov B x (normalBasis h x j)) (cov A x (normalBasis h x j)))
    rw [hsum, h.symm x (A x) (B x)]
  nonneg x a := by
    change 0 ≤ poleGaugeSobolevBilinear I e g δ x a.val a.val
    rw [poleGaugeSobolevBilinear_apply]
    exact poleGaugeSobolevIntegrand_nonneg I e g δ a.val x
  separates a ha := by
    have hw : ∃ x, a.val x ≠ 0 := by
      by_contra h
      push Not at h
      apply ha
      apply Subtype.ext
      exact ContMDiffSection.ext h
    obtain ⟨x, hx⟩ := hw
    refine ⟨x, ?_⟩
    change poleGaugeSobolevBilinear I e g δ x a.val a.val ≠ 0
    rw [poleGaugeSobolevBilinear_apply]
    exact (poleGaugeSobolevIntegrand_pos I e g δ a.val x hx).ne'
  continuous a b := by simpa only [LinearMap.compl₁₂_apply, Submodule.subtype_apply,
    poleGaugeSobolevBilinear_apply] using poleGaugeSobolevIntegrand_continuous I e g δ a.val b.val
  compact a b := by simpa only [LinearMap.compl₁₂_apply, Submodule.subtype_apply,
    poleGaugeSobolevBilinear_apply] using poleGaugeSobolevIntegrand_compact I e g δ a b

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem continuous_poleGaugeFormMetric (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (a b : DifferentialForm I (poleOpen p) 2) :
    Continuous (fun x : poleOpen p => ((d.scale x.val).conformal (e.logFactor x)).formMetric (a x) (b x)) := by
  apply ContMDiff.continuous (I := I) (I' := 𝓘(ℝ)) (n := ∞)
  intro x₀
  let scale : poleOpen p → PoleFibreScale := fun x => (d.scale x.val).conformal (e.logFactor x)
  let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := poleOpen p)) x₀
  have hx₀ : x₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
  have ha := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (a.contMDiff_toFun x₀)
  have hb := (Bundle.Trivialization.contMDiffAt_section_iff E hx₀).mp (b.contMDiff_toFun x₀)
  have h := (((poleGaugeConformalScale_smooth I d e).metric x₀).clm_apply ha).clm_apply hb
  apply h.congr_of_eventuallyEq
  filter_upwards [E.open_baseSet.mem_nhds hx₀] with x hx
  symm
  change localFormMetric I scale x₀ x (E ⟨x, a x⟩).2 (E ⟨x, b x⟩).2 =
    (scale x).formMetric (a x) (b x)
  have he (q : PoleFormBundle I x) : E.symmL ℝ x (E ⟨x, q⟩).2 = q := by
    rw [E.symmL_apply hx]
    exact E.symm_apply_apply_mk hx q
  rw [localFormMetric, pullPairing_apply]
  change (scale x).formMetric (E.symmL ℝ x (E ⟨x, a x⟩).2)
    (E.symmL ℝ x (E ⟨x, b x⟩).2) = _
  rw [he, he]

set_option backward.isDefEq.respectTransparency false in
private def poleGaugeTargetBilinear (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) (x : poleOpen p) :
    (ℝ × PoleTwoForm) →ₗ[ℝ] (ℝ × PoleTwoForm) →ₗ[ℝ] ℝ :=
  let t := (d.scale x.val).conformal (e.logFactor x)
  let B : PoleTwoForm →ₗ[ℝ] PoleTwoForm →ₗ[ℝ] ℝ :=
    LinearMap.mk₂ ℝ (fun a b => t.formMetric a b)
      (fun a b c => by rw [map_add, add_apply])
      (fun a b c => by rw [map_smul, smul_apply])
      (fun a b c => (t.formMetric a).map_add b c)
      (fun a b c => (t.formMetric b).map_smul a c)
  let f := LinearMap.fst ℝ ℝ PoleTwoForm
  let b := LinearMap.snd ℝ ℝ PoleTwoForm
  (e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2) •
    ((LinearMap.mul ℝ ℝ).compl₁₂ f f + B.compl₁₂ b b)

private def poleGaugeTargetEval (d : RiemannianHodgeContract I g ν p s) (x : poleOpen p) :
    poleGaugeTargetTests I d →ₗ[ℝ] (ℝ × PoleTwoForm) where
  toFun u := (u.val.1 x, u.val.2 x)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

set_option backward.isDefEq.respectTransparency false in
/-- The physical pairing on all compactly supported smooth negative target sections. -/
def poleGaugeTargetPairing (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) :
    IntegratedTestPairing (poleOpen p) (poleGaugeTargetTests I d) := by
  let P := fun x => (poleGaugeTargetBilinear I d e δ x).compl₁₂
    (poleGaugeTargetEval I d x) (poleGaugeTargetEval I d x)
  have hP (x : poleOpen p) (u v : poleGaugeTargetTests I d) : P x u v =
      poleGaugeTargetIntegrand I d e δ (u.val.1 x, u.val.2 x) (v.val.1 x, v.val.2 x) x := rfl
  let t := fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)
  let w := fun x => e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2
  have hw (x) : 0 < w x := mul_pos (Real.rpow_pos_of_pos (e.positive x) _)
    (pow_pos (Real.rpow_pos_of_pos (e.positive x) _) _)
  refine ⟨P, ?_, ?_, ?_, ?_, ?_⟩
  · intro x u v
    rw [hP, hP]
    change w x * (u.val.1 x * v.val.1 x + (t x).formMetric (u.val.2 x) (v.val.2 x)) =
      w x * (v.val.1 x * u.val.1 x + (t x).formMetric (v.val.2 x) (u.val.2 x))
    rw [(t x).formMetric_symm (u.val.2 x) (v.val.2 x), mul_comm (u.val.1 x) (v.val.1 x)]
  · intro x u
    rw [hP]
    exact mul_nonneg (hw x).le (add_nonneg (mul_self_nonneg _) ((t x).formMetric_nonneg _))
  · intro u hu
    have he : ∃ x : poleOpen p, (u.val.1 x, u.val.2 x) ≠ (0 : ℝ × PoleTwoForm) := by
      by_contra h
      push Not at h
      apply hu
      apply Subtype.ext
      refine Prod.ext (ContMDiffMap.ext fun x => congrArg Prod.fst (h x)) ?_
      exact ContMDiffSection.ext fun x => congrArg Prod.snd (h x)
    obtain ⟨x, hx⟩ := he
    refine ⟨x, ?_⟩
    rw [hP]
    change w x * (u.val.1 x * u.val.1 x + (t x).formMetric (u.val.2 x) (u.val.2 x)) ≠ 0
    apply (mul_pos (hw x) ?_).ne'
    by_cases hzero : u.val.1 x = 0
    · have hβ : (u.val.2 x : PoleTwoForm) ≠ 0 := fun hβ => hx (Prod.ext hzero hβ)
      exact add_pos_of_nonneg_of_pos (mul_self_nonneg _) ((t x).formMetric_pos _ hβ)
    · exact add_pos_of_pos_of_nonneg (mul_self_pos.mpr hzero) ((t x).formMetric_nonneg _)
  · intro u v
    simp only [hP, poleGaugeTargetIntegrand]
    have hweight : Continuous w :=
      (continuous_endWeight I e (-4)).mul ((continuous_endWeight I e (-(δ - 1))).pow 2)
    have hu : Continuous (fun x => u.val.1 x) := (ContMDiffMap.contMDiff u.val.1).continuous
    have hv : Continuous (fun x => v.val.1 x) := (ContMDiffMap.contMDiff v.val.1).continuous
    exact hweight.mul ((hu.mul hv).add (continuous_poleGaugeFormMetric I d e u.val.2 v.val.2))
  · intro u v
    refine HasCompactSupport.of_support_subset_isCompact
      ((mem_poleGaugeTargetTests I d u.val).mp u.property).1 ?_
    intro x hx
    by_contra hout
    have hu : (u.val.1 x, u.val.2 x) = (0 : ℝ × PoleTwoForm) := by
      by_contra hu
      exact hout (subset_closure hu)
    apply hx
    change P x u v = 0
    rw [hP, hu]
    change w x * (0 * v.val.1 x + (t x).formMetric 0 (v.val.2 x)) = 0
    simp

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
@[simp] theorem poleGaugeTargetPairing_eq (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) (x : poleOpen p) (u v : poleGaugeTargetTests I d) :
    (poleGaugeTargetPairing I d e δ).pairing x u v =
      poleGaugeTargetIntegrand I d e δ (u.val.1 x, u.val.2 x) (v.val.1 x, v.val.2 x) x := rfl

set_option backward.isDefEq.respectTransparency false in
private theorem exteriorDerivative_zero_off_poleSupport (a : poleGaugeTests I (p := p))
    {x : poleOpen p} (hx : x ∉ closure {y | a.val y ≠ 0}) :
    DifferentialForm.exteriorDerivative a.val x = 0 := by
  let f : poleOpen p → PoleModel [⋀^Fin 1]→L[ℝ] ℝ := fun y => a.val y
  have h := (notMem_tsupport_iff_eventuallyEq (f := f)).1 hx
  let chart := extChartAt I x
  let γ : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ := fun z =>
    (trivializationAt (PoleModel [⋀^Fin 1]→L[ℝ] ℝ)
      (Bundle.continuousAlternatingMap ℝ (Fin 1) PoleModel (TangentSpace I)
        ℝ (Bundle.Trivial (poleOpen p) ℝ)) x ⟨chart.symm z, a.val (chart.symm z)⟩).2
  have hc : Tendsto chart.symm (𝓝 (chart x)) (𝓝 x) := by
    have ht := (continuousAt_extChartAt_symm (I := I) x).tendsto
    rwa [(extChartAt I x).left_inv (mem_extChartAt_source x)] at ht
  have hγ : γ =ᶠ[𝓝 (chart x)] 0 := by
    filter_upwards [hc.eventually h] with z hz
    change a.val (chart.symm z) = 0 at hz
    simp only [γ, hz, continuousAlternatingMap_trivializationAt_apply, Pi.zero_apply]
    exact ContinuousAlternatingMap.ext fun _ => rfl
  rw [DifferentialForm.exteriorDerivative_apply]
  change (trivializationAt PoleTwoForm (PoleFormBundle I (M := poleOpen p)) x).symmL ℝ x
    (extDeriv γ (chart x)) = 0
  rw [hγ.extDeriv_eq]
  have hzero : extDeriv (0 : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ) (chart x) = 0 := by
    simp [extDeriv, ← ContinuousAlternatingMap.alternatizeUncurryFinCLM_apply]
  rw [hzero, map_zero]

private def poleGaugeChiralSection (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (b : DifferentialForm I (poleOpen p) 2) :
    DifferentialForm I (poleOpen p) 2 :=
  (Real.sqrt 2 / 2) • (b - (poleGaugeConformalScale_smooth I d e).star I b)

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem poleGaugeChiralSection_apply (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (b : DifferentialForm I (poleOpen p) 2) (x : poleOpen p) :
    (poleGaugeChiralSection I d e b x : PoleTwoForm) =
      ((d.scale x.val).conformal (e.logFactor x)).normalizedNegativePart (b x) := by
  rw [poleGaugeChiralSection, DifferentialForm.smul_apply, DifferentialForm.sub_apply,
    SmoothHodgePairings.star_apply, PoleFibreScale.normalizedNegativePart]
  congr 1
  let q : PoleTwoForm := b x
  let r : PoleTwoForm := ((d.scale x.val).conformal (e.logFactor x)).formStar q
  change q + (-1 : ℝ) • r = q - r
  exact (congrArg (q + ·) (neg_one_smul ℝ r)).trans (sub_eq_add_neg q r).symm

set_option backward.isDefEq.respectTransparency false in
private def poleGaugeDifferentialTest (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (a : poleGaugeTests I (p := p)) : poleGaugeTargetTests I d := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let v : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type)⟯ :=
    ⟨polePotentialSharp I h a.val, contMDiff_polePotentialSharp I h a.val⟩
  let f : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯ := ⟨poleGaugeCodifferential I h a.val,
    (leviCivita_divergence_contMDiff h v).neg⟩
  let da : DifferentialForm I (poleOpen p) 2 := DifferentialForm.exteriorDerivative a.val
  let β := poleGaugeChiralSection I d e da
  refine ⟨(f, β), (mem_poleGaugeTargetTests I d _).2 ⟨?_, ?_⟩⟩
  · let u (x : poleOpen p) : ℝ × PoleTwoForm := (f x, β x)
    change HasCompactSupport u
    apply HasCompactSupport.of_support_subset_isCompact a.property
    intro x hx
    by_contra hs
    obtain ⟨_, hc⟩ := polePotential_zero_off_support I h a hs
    have hz : da x = 0 := exteriorDerivative_zero_off_poleSupport I a hs
    have hf : f x = 0 := by
      change -LinearMap.trace ℝ (TangentSpace I x) (polePotentialCovariantAt I h x a.val).toLinearMap = 0
      rw [hc, ContinuousLinearMap.toLinearMap_zero, map_zero, neg_zero]
    have hβ : (β x : PoleTwoForm) = 0 := by
      change (poleGaugeChiralSection I d e da x : PoleTwoForm) = 0
      rw [poleGaugeChiralSection_apply, hz]
      simp [PoleFibreScale.normalizedNegativePart]
    exact hx (Prod.ext hf hβ)
  · intro x
    have he : (β x : PoleTwoForm) = (poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val x).2 := by
      change (poleGaugeChiralSection I d e da x : PoleTwoForm) = _
      rw [poleGaugeChiralSection_apply]
      exact (poleGaugeOperator_snd_conformal I d e.logFactor e.smooth_logFactor a.val x).symm
    change (d.scale x.val).formStar (β x : PoleTwoForm) = -(β x : PoleTwoForm)
    rw [he]
    exact poleGaugeOperator_snd_negative I d e.logFactor e.smooth_logFactor a.val x

set_option backward.isDefEq.respectTransparency false in
/-- The original differential expression maps compact smooth potential tests to compact
smooth negative target tests. It is linear on that entire test domain. -/
def poleGaugeDifferential (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) : poleGaugeTests I (p := p) →ₗ[ℝ] poleGaugeTargetTests I d where
  toFun := poleGaugeDifferentialTest I d e
  map_add' a b := by
    apply Subtype.ext
    ext1
    · apply ContMDiffMap.ext
      intro x
      let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
      let A := polePotentialCovariantAt I h x
      change -LinearMap.trace ℝ (TangentSpace I x) (A (a.val + b.val)).toLinearMap =
        -LinearMap.trace ℝ (TangentSpace I x) (A a.val).toLinearMap +
          -LinearMap.trace ℝ (TangentSpace I x) (A b.val).toLinearMap
      rw [A.map_add, ContinuousLinearMap.toLinearMap_add, map_add, neg_add]
    · change (Real.sqrt 2 / 2) • ((DifferentialForm.exteriorDerivativeLinearMap (IM := I) (M := poleOpen p) 1 -
        ((poleGaugeConformalScale_smooth I d e).star I).comp
          (DifferentialForm.exteriorDerivativeLinearMap (IM := I) (M := poleOpen p) 1)) (a.val + b.val)) = _
      rw [map_add, smul_add]
      rfl
  map_smul' c a := by
    apply Subtype.ext
    ext1
    · apply ContMDiffMap.ext
      intro x
      let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
      let A := polePotentialCovariantAt I h x
      change -LinearMap.trace ℝ (TangentSpace I x) (A (c • a.val)).toLinearMap =
        c • -LinearMap.trace ℝ (TangentSpace I x) (A a.val).toLinearMap
      rw [A.map_smul, ContinuousLinearMap.toLinearMap_smul, map_smul, smul_neg]
    · change (Real.sqrt 2 / 2) • ((DifferentialForm.exteriorDerivativeLinearMap (IM := I) (M := poleOpen p) 1 -
        ((poleGaugeConformalScale_smooth I d e).star I).comp
          (DifferentialForm.exteriorDerivativeLinearMap (IM := I) (M := poleOpen p) 1)) (c • a.val)) = _
      rw [map_smul, smul_comm (Real.sqrt 2 / 2) c]
      rfl

set_option backward.isDefEq.respectTransparency false in
@[simp] theorem poleGaugeDifferential_eq (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (a : poleGaugeTests I (p := p)) (x : poleOpen p) :
    ((poleGaugeDifferential I d e a).val.1 x, (poleGaugeDifferential I d e a).val.2 x) =
      poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val x := by
  refine Prod.ext ?_ ?_
  · rfl
  · change (poleGaugeChiralSection I d e (DifferentialForm.exteriorDerivative a.val) x : PoleTwoForm) = _
    rw [poleGaugeChiralSection_apply]
    exact (poleGaugeOperator_snd_conformal I d e.logFactor e.smooth_logFactor a.val x).symm

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
variable [SigmaCompactSpace (poleOpen p)]

/-- The global physical measure for the weighted test inner products. -/
def poleGaugeVolume (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M) :
    Measure (poleOpen p) :=
  riemannianVolumeMeasure I _ (poleEndMetric I g p e.logFactor e.smooth_logFactor)

instance (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M) :
    IsFiniteMeasureOnCompacts (poleGaugeVolume I e g) :=
  riemannianVolumeMeasure_isFiniteMeasureOnCompacts _

instance (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M) :
    (poleGaugeVolume I e g).IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure _

variable {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C} {δ : ℝ}

/-- Intrinsically normed global W¹,²δ test completion. -/
abbrev PoleGaugeSobolevCompletion (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) :=
  IntegratedTestCompletion (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g)

omit [SigmaCompactSpace (poleOpen p)] [I.Boundaryless] in
@[simp] theorem poleGaugePotentialPairing_eq (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) (x : poleOpen p)
    (a b : poleGaugeTests I (p := p)) :
    (poleGaugePotentialPairing I e g δ).pairing x a b = poleGaugeSobolevIntegrand I e g δ a.val b.val x :=
  poleGaugeSobolevBilinear_apply I e g δ a.val b.val x

/-- Global L²δ₋₁ completion of compact smooth sections of the physical negative target. -/
abbrev PoleGaugeL2Completion (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) :=
  IntegratedTestCompletion (poleGaugeTargetPairing I d e δ) (poleGaugeVolume I e g)

omit [I.Boundaryless] in
theorem denseRange_poleGaugeSobolevTests (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ) :
    DenseRange (integratedTestInclusion (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g)) :=
  denseRange_integratedTestInclusion _ _

omit [I.Boundaryless] in
theorem denseRange_poleGaugeL2Tests (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) :
    DenseRange (integratedTestInclusion (poleGaugeTargetPairing I d e δ) (poleGaugeVolume I e g)) :=
  denseRange_integratedTestInclusion _ _

omit [I.Boundaryless] in
theorem norm_sq_poleGaugeSobolevTest (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (δ : ℝ)
    (a : IntegratedTestSpace (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g)) :
    ‖integratedTestInclusion (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g) a‖ ^ 2 =
      ∫ x, poleGaugeSobolevIntegrand I e g δ (show poleGaugeTests I from a).val
        (show poleGaugeTests I from a).val x ∂poleGaugeVolume I e g := by
  rw [norm_sq_integratedTestInclusion]
  exact integral_congr_ae (Eventually.of_forall fun x => poleGaugePotentialPairing_eq I e g δ x a a)

omit [I.Boundaryless] in
theorem norm_sq_poleGaugeL2Test (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ)
    (u : IntegratedTestSpace (poleGaugeTargetPairing I d e δ) (poleGaugeVolume I e g)) :
    ‖integratedTestInclusion (poleGaugeTargetPairing I d e δ) (poleGaugeVolume I e g) u‖ ^ 2 =
      ∫ x, poleGaugeTargetIntegrand I d e δ
        ((show poleGaugeTargetTests I d from u).val.1 x, (show poleGaugeTargetTests I d from u).val.2 x)
        ((show poleGaugeTargetTests I d from u).val.1 x, (show poleGaugeTargetTests I d from u).val.2 x) x
        ∂poleGaugeVolume I e g := by
  rw [norm_sq_integratedTestInclusion]
  exact integral_congr_ae (Eventually.of_forall fun x => poleGaugeTargetPairing_eq I d e δ x u u)

omit [SigmaCompactSpace (poleOpen p)] in
set_option backward.isDefEq.respectTransparency false in
/-- The physical estimate for the full operator follows from the scalar trace
bound and a separate estimate for the chiral exterior derivative. -/
theorem poleGaugePointwiseBound_of_chiral (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ K : ℝ) (hK : 0 ≤ K)
    (hchiral : ∀ (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p),
      let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
      let t := (d.scale x.val).conformal (e.logFactor x)
      let β := (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2
      t.formMetric β β ≤ K * ∑ j,
        let w := leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (normalBasis h x j)
        h.inner x w w)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a x
    poleGaugeTargetIntegrand I d e δ u u x ≤ (4 + K) * poleGaugeSobolevIntegrand I e g δ a a x := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a x
  let t := (d.scale x.val).conformal (e.logFactor x)
  let weight := e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2
  let W := ∑ j,
    let w := leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (normalBasis h x j)
    h.inner x w w
  let Z := e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-δ)) ^ 2 *
    h.inner x (polePotentialSharp I h a x) (polePotentialSharp I h a x)
  have hw : 0 ≤ weight := mul_nonneg (Real.rpow_nonneg (e.positive x).le _) (sq_nonneg _)
  have hz : 0 ≤ Z := mul_nonneg (mul_nonneg (Real.rpow_nonneg (e.positive x).le _) (sq_nonneg _))
    (metric_inner_self_nonneg _ _ _)
  have hs : u.1 * u.1 ≤ 4 * W := by
    change poleGaugeCodifferential I h a x * poleGaugeCodifferential I h a x ≤ 4 * W
    rw [← pow_two]
    exact poleGaugeCodifferential_sq_le I h a x
  have hβ : t.formMetric u.2 u.2 ≤ K * W := hchiral a x
  change weight * (u.1 * u.1 + t.formMetric u.2 u.2) ≤ (4 + K) * (Z + weight * W)
  calc
    _ ≤ weight * (4 * W + K * W) := mul_le_mul_of_nonneg_left (add_le_add hs hβ) hw
    _ = (4 + K) * (weight * W) := by ring
    _ ≤ (4 + K) * (Z + weight * W) :=
      mul_le_mul_of_nonneg_left (le_add_of_nonneg_left hz) (by linarith)

set_option backward.isDefEq.respectTransparency false in
/-- Given only the pointwise bound on the physical chiral slot, there is a unique
bounded extension of the original differential expression to the full global
Sobolev domain and completed physical negative target. -/
theorem existsUnique_poleGaugeCompletedOperator (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ K : ℝ) (hK : 0 ≤ K)
    (hchiral : ∀ (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p),
      let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
      let t := (d.scale x.val).conformal (e.logFactor x)
      let β := (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2
      t.formMetric β β ≤ K * ∑ j,
        let w := leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (normalBasis h x j)
        h.inner x w w) :
    ∃! T : PoleGaugeSobolevCompletion I e g δ →L[ℝ] PoleGaugeL2Completion I d e δ,
      ∀ a : IntegratedTestSpace (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g),
        T (integratedTestInclusion (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g) a) =
          integratedTestInclusion (poleGaugeTargetPairing I d e δ) (poleGaugeVolume I e g)
            (poleGaugeDifferential I d e a) := by
  let μ := poleGaugeVolume I e g
  let P := poleGaugePotentialPairing I e g δ
  let Q := poleGaugeTargetPairing I d e δ
  let D := poleGaugeDifferential I d e
  apply existsUnique_integratedTestExtension P μ Q μ D (4 + K) (by linarith)
  intro a
  rw [← integral_const_mul]
  apply integral_mono (Q.integrable μ _ _) ((P.integrable μ a a).const_mul (4 + K))
  intro x
  change Q.pairing x (D a) (D a) ≤ (4 + K) * P.pairing x a a
  have he := poleGaugeTargetPairing_eq I d e δ x (D a) (D a)
  rw [show ((D a).val.1 x, (D a).val.2 x) =
    poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val x from
    poleGaugeDifferential_eq I d e a x] at he
  rw [he, poleGaugePotentialPairing_eq]
  exact poleGaugePointwiseBound_of_chiral I d e δ K hK hchiral a.val x

end Puncture

end SmoothPoincare.MasterTwo
