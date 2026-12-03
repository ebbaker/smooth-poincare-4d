import SmoothPoincare.MasterTwo.CovariantHodge
import DifferentialGeometry.Tensor.Exterior.Model
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.MeasureTheory.Measure.DiracProba
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Topology.ContinuousMap.Compact

/-! # Normalized positive tests at a fixed tame wall

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E06. TAM E13 and E30, checkout b3804ec3882f. Independently observed
serving telemetry is unavailable. The compact marked carrier is the image of
the closed ball times the unit sphere under normalized two-vector evaluation.
A probability is on the image itself, so no choice of vector lift is imposed
on the test measure. An exact variation has support strictly inside the ball.
-/

noncomputable section

open Metric Set Filter ContinuousAlternatingMap MeasureTheory DifferentialGeometry
open SmoothPoincare.MasterTwo
open scoped Topology ContDiff ENNReal

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "Alt" k => V [⋀^Fin k]→L[ℝ] ℝ

/-- Unit-vector parameters for the complex lines above a fixed closed ball. -/
abbrev TameWallPlane (R : ℝ) :=
  (closedBall (0 : V) R) × (sphere (0 : V) 1)

namespace TameWallPlane

def point {R : ℝ} (p : TameWallPlane R) : V := p.1.val

def vector {R : ℝ} (p : TameWallPlane R) : V := p.2.val

theorem point_mem {R : ℝ} (p : TameWallPlane R) : p.point ∈ closedBall (0 : V) R := p.1.property

theorem norm_vector {R : ℝ} (p : TameWallPlane R) : ‖p.vector‖ = 1 := by
  simpa only [vector, mem_sphere, dist_zero_right] using p.2.property

theorem vector_ne_zero {R : ℝ} (p : TameWallPlane R) : p.vector ≠ 0 := by
  intro h
  simpa [h] using p.norm_vector

theorem continuous_point (R : ℝ) : Continuous (point : TameWallPlane R → V) :=
  continuous_subtype_val.comp continuous_fst

theorem continuous_vector (R : ℝ) : Continuous (vector : TameWallPlane R → V) :=
  continuous_subtype_val.comp continuous_snd

instance (R : ℝ) : CompactSpace (TameWallPlane R) := by
  let : CompactSpace (closedBall (0 : V) R) := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  let : CompactSpace (sphere (0 : V) 1) := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
  infer_instance

end TameWallPlane

/-- One fixed complex structure and positive reference form on the closed ball. -/
structure TameWallGeometry where
  radius : ℝ
  J : V → V →L[ℝ] V
  reference : PoleTwoForm
  radius_pos : 0 < radius
  continuousOn_J : ContinuousOn J (closedBall 0 radius)
  sq_neg : ∀ x ∈ closedBall 0 radius, ∀ v, J x (J x v) = -v
  reference_pos : ∀ x ∈ closedBall 0 radius, ∀ v ≠ 0, 0 < reference ![v, J x v]

private def wallPlaneCovector : (Alt 1) →L[ℝ] V →L[ℝ] ℝ :=
  (ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)).symm.toContinuousLinearEquiv.toContinuousLinearMap

private def wallPlaneCurry : PoleTwoForm →L[ℝ] V →L[ℝ] Alt 1 :=
  (curryLeftLI : PoleTwoForm →ₗᵢ[ℝ] (V →L[ℝ] Alt 1)).toContinuousLinearMap

private def wallPlanePairEval (v w : V) : PoleTwoForm →L[ℝ] ℝ :=
  (((ContinuousLinearMap.apply ℝ ℝ) w).comp wallPlaneCovector).comp
    (((ContinuousLinearMap.apply ℝ (Alt 1)) v).comp wallPlaneCurry)

private theorem wallPlanePairEval_apply (v w : V) (F : PoleTwoForm) :
    wallPlanePairEval v w F = F ![v, w] := by
  let e := ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)
  change e.symm (F.curryLeft v) w = F ![v, w]
  exact DFunLike.congr_fun (e.apply_symm_apply (F.curryLeft v)) ![w]

private theorem continuous_wallPlanePairEval :
    Continuous (fun z : V × V => wallPlanePairEval z.1 z.2) := by
  have hv : Continuous (fun z : V × V => (ContinuousLinearMap.apply ℝ (Alt 1)) z.1) :=
    (ContinuousLinearMap.apply ℝ (Alt 1)).continuous.comp continuous_fst
  have hw : Continuous (fun z : V × V => (ContinuousLinearMap.apply ℝ ℝ) z.2) :=
    (ContinuousLinearMap.apply ℝ ℝ).continuous.comp continuous_snd
  exact (hw.clm_comp_const wallPlaneCovector).clm_comp (hv.clm_comp_const wallPlaneCurry)

namespace TameWallGeometry

/-- The evaluation functional of the oriented simple bivector
`(v ∧ Jv) / ωₛ(v,Jv)`, together with its spatial point. -/
def rawPlane (g : TameWallGeometry) (p : TameWallPlane g.radius) :
    V × (PoleTwoForm →L[ℝ] ℝ) :=
  let ev := wallPlanePairEval p.vector (g.J p.point p.vector)
  (p.point, (ev g.reference)⁻¹ • ev)

theorem continuous_rawPlane (g : TameWallGeometry) : Continuous g.rawPlane := by
  have hJ0 : Continuous (fun p : ↥(closedBall (0 : V) g.radius) => g.J p.val) :=
    continuousOn_iff_continuous_domRestrict.mp g.continuousOn_J
  have hJ : Continuous (fun p : TameWallPlane g.radius => g.J p.point) := hJ0.comp continuous_fst
  have hVec := TameWallPlane.continuous_vector g.radius
  let ev (p : TameWallPlane g.radius) := wallPlanePairEval p.vector (g.J p.point p.vector)
  have hJVec : Continuous (fun p : TameWallPlane g.radius => g.J p.point p.vector) :=
    hJ.clm_apply hVec
  have hargs : Continuous (fun p : TameWallPlane g.radius => (p.vector, g.J p.point p.vector)) :=
    hVec.prodMk hJVec
  have hev : Continuous ev := by
    change Continuous ((fun z : V × V => wallPlanePairEval z.1 z.2) ∘
      (fun p : TameWallPlane g.radius => (p.vector, g.J p.point p.vector)))
    exact continuous_wallPlanePairEval.comp hargs
  have htarget : Continuous (fun p : TameWallPlane g.radius => ev p g.reference) :=
    hev.clm_apply continuous_const
  have hne (p : TameWallPlane g.radius) : ev p g.reference ≠ 0 := by
    change wallPlanePairEval p.vector (g.J p.point p.vector) g.reference ≠ 0
    rw [wallPlanePairEval_apply]
    exact (g.reference_pos _ p.point_mem _ p.vector_ne_zero).ne'
  have hnormalized : Continuous (fun p : TameWallPlane g.radius => (ev p g.reference)⁻¹ • ev p) :=
    (htarget.inv₀ hne).smul hev
  exact (TameWallPlane.continuous_point g.radius).prodMk hnormalized

end TameWallGeometry

/-- The actual compact marked carrier of normalized oriented complex lines. -/
abbrev TameWallLine (g : TameWallGeometry) : Type := ↥(Set.range g.rawPlane)

namespace TameWallLine

instance (g : TameWallGeometry) : MeasurableSpace (TameWallLine g) := borel _

instance (g : TameWallGeometry) : BorelSpace (TameWallLine g) := ⟨rfl⟩

instance (g : TameWallGeometry) : CompactSpace (TameWallLine g) :=
  isCompact_iff_compactSpace.mp (isCompact_range g.continuous_rawPlane)

def point {g : TameWallGeometry} (p : TameWallLine g) : V := p.val.1

theorem continuous_point (g : TameWallGeometry) : Continuous (point : TameWallLine g → V) :=
  continuous_fst.comp continuous_subtype_val

theorem point_mem {g : TameWallGeometry} (p : TameWallLine g) :
    p.point ∈ closedBall (0 : V) g.radius := by
  obtain ⟨q, hq⟩ := p.property
  rw [show p.point = q.point from congrArg Prod.fst hq.symm]
  exact q.point_mem

end TameWallLine

namespace TameWallGeometry

def markPlane (g : TameWallGeometry) (p : TameWallPlane g.radius) : TameWallLine g :=
  ⟨g.rawPlane p, ⟨p, rfl⟩⟩

theorem exists_markPlane (g : TameWallGeometry) (p : TameWallLine g) :
    ∃ q : TameWallPlane g.radius, g.markPlane q = p := by
  obtain ⟨q, hq⟩ := p.property
  exact ⟨q, Subtype.ext hq⟩

@[simp] theorem markPlane_point (g : TameWallGeometry) (p : TameWallPlane g.radius) :
    (g.markPlane p).point = p.point := rfl

theorem continuous_markPlane (g : TameWallGeometry) : Continuous g.markPlane :=
  g.continuous_rawPlane.subtype_mk _

/-- Evaluate a two-form field on the actual reference-normalized marked line. -/
def normalizedEvaluation (g : TameWallGeometry) (F : V → PoleTwoForm) (p : TameWallLine g) : ℝ :=
  p.val.2 (F p.point)

theorem normalizedEvaluation_markPlane (g : TameWallGeometry) (F : V → PoleTwoForm)
    (p : TameWallPlane g.radius) :
    g.normalizedEvaluation F (g.markPlane p) =
      F p.point ![p.vector, g.J p.point p.vector] /
        g.reference ![p.vector, g.J p.point p.vector] := by
  change ((wallPlanePairEval p.vector (g.J p.point p.vector) g.reference)⁻¹ •
    wallPlanePairEval p.vector (g.J p.point p.vector)) (F p.point) = _
  simp only [_root_.smul_apply, wallPlanePairEval_apply, smul_eq_mul, div_eq_mul_inv,
    mul_comm]

theorem continuous_normalizedEvaluation (g : TameWallGeometry) {F : V → PoleTwoForm}
    (hF : ContinuousOn F (closedBall 0 g.radius)) : Continuous (g.normalizedEvaluation F) := by
  have hp : Continuous (fun p : TameWallLine g => F p.point) :=
    continuousOn_univ.mp <| hF.comp (TameWallLine.continuous_point g).continuousOn
      (fun p _ => p.point_mem)
  exact (continuous_snd.comp continuous_subtype_val).clm_apply hp

theorem normalizedEvaluation_congr (g : TameWallGeometry) {F G : V → PoleTwoForm}
    (h : EqOn F G (closedBall 0 g.radius)) (p : TameWallLine g) :
    g.normalizedEvaluation F p = g.normalizedEvaluation G p := by
  rw [normalizedEvaluation, normalizedEvaluation, h p.point_mem]

@[simp] theorem normalizedEvaluation_reference (g : TameWallGeometry) (p : TameWallLine g) :
    g.normalizedEvaluation (fun _ => g.reference) p = 1 := by
  obtain ⟨q, rfl⟩ := g.exists_markPlane p
  rw [normalizedEvaluation_markPlane, div_self (g.reference_pos _ q.point_mem _ q.vector_ne_zero).ne']

theorem normalizedEvaluation_smul_reference (g : TameWallGeometry) (f : V → ℝ)
    (p : TameWallLine g) :
    g.normalizedEvaluation (fun x => f x • g.reference) p = f p.point := by
  rw [normalizedEvaluation, map_smul]
  change f p.point • g.normalizedEvaluation (fun _ => g.reference) p = _
  rw [normalizedEvaluation_reference, smul_eq_mul, mul_one]

theorem normalizedEvaluation_eq_zero (g : TameWallGeometry) {F : V → PoleTwoForm}
    (p : TameWallLine g) (h : F p.point = 0) :
    g.normalizedEvaluation F p = 0 := by simp [normalizedEvaluation, h]

/-- Strict taming on the whole compact carrier has a uniform positive
reference-normalized lower bound. -/
theorem exists_uniform_normalized_lower_bound (g : TameWallGeometry) {F : V → PoleTwoForm}
    (hF : ContinuousOn F (closedBall 0 g.radius))
    (htame : ∀ x ∈ closedBall 0 g.radius, ∀ v ≠ 0, 0 < F x ![v, g.J x v]) :
    ∃ c : ℝ, 0 < c ∧ ∀ p, c ≤ g.normalizedEvaluation F p := by
  have hs : (sphere (0 : V) 1).Nonempty := NormedSpace.sphere_nonempty.mpr zero_le_one
  obtain ⟨v, hv⟩ := hs
  let q : TameWallPlane g.radius :=
    (⟨0, mem_closedBall_self g.radius_pos.le⟩, ⟨v, hv⟩)
  have hne : (univ : Set (TameWallLine g)).Nonempty := ⟨g.markPlane q, mem_univ _⟩
  obtain ⟨p, _, hmin⟩ := isCompact_univ.exists_isMinOn hne
    (g.continuous_normalizedEvaluation hF).continuousOn
  refine ⟨g.normalizedEvaluation F p, ?_, fun z => hmin (mem_univ z)⟩
  obtain ⟨a, rfl⟩ := g.exists_markPlane p
  rw [normalizedEvaluation_markPlane]
  exact div_pos (htame _ a.point_mem _ a.vector_ne_zero)
    (g.reference_pos _ a.point_mem _ a.vector_ne_zero)

end TameWallGeometry

/-- A smooth one-form supported in the open interior supplies an exact variation. -/
def TameWallVariation (R : ℝ) (β : V → Alt 1) : Prop :=
  ContDiff ℝ ∞ β ∧ HasCompactSupport β ∧ tsupport β ⊆ ball 0 R

/-- Positive normalized order-zero tests are genuine probabilities on the marked
carrier, subject to interior closedness. -/
structure TameWallTest (g : TameWallGeometry) where
  measure : Measure (TameWallLine g)
  probability : IsProbabilityMeasure measure
  interior_closed : ∀ β : V → Alt 1, TameWallVariation g.radius β →
    (∫ p, g.normalizedEvaluation (extDeriv β) p ∂measure) = 0

namespace TameWallTest

instance {g : TameWallGeometry} (T : TameWallTest g) : IsProbabilityMeasure T.measure := T.probability

/-- Integrate the reference-normalized evaluation on the marked carrier. -/
def evaluate {g : TameWallGeometry} (T : TameWallTest g) (F : V → PoleTwoForm) : ℝ :=
  ∫ p, g.normalizedEvaluation F p ∂T.measure

/-- The spatial marginal is a measure on the original Euclidean coordinate model. -/
def spatialMarginal {g : TameWallGeometry} (T : TameWallTest g) : Measure V :=
  T.measure.map TameWallLine.point

theorem spatialMarginal_apply {g : TameWallGeometry} (T : TameWallTest g)
    {s : Set V} (hs : MeasurableSet s) :
    T.spatialMarginal s = T.measure (TameWallLine.point ⁻¹' s) :=
  Measure.map_apply (TameWallLine.continuous_point g).measurable hs

instance {g : TameWallGeometry} (T : TameWallTest g) : IsProbabilityMeasure T.spatialMarginal where
  measure_univ := by rw [T.spatialMarginal_apply MeasurableSet.univ, preimage_univ, measure_univ]

@[simp] theorem spatialMarginal_closedBall {g : TameWallGeometry} (T : TameWallTest g) :
    T.spatialMarginal (closedBall (0 : V) g.radius) = 1 := by
  rw [T.spatialMarginal_apply measurableSet_closedBall]
  have hall : (TameWallLine.point ⁻¹' closedBall (0 : V) g.radius : Set (TameWallLine g)) = univ :=
    eq_univ_of_forall fun p => p.point_mem
  rw [hall, measure_univ]

theorem spatialMarginal_lintegral {g : TameWallGeometry} (T : TameWallTest g)
    {f : V → ℝ≥0∞} (hf : Measurable f) :
    (∫⁻ x, f x ∂T.spatialMarginal) = ∫⁻ p, f p.point ∂T.measure :=
  lintegral_map hf (TameWallLine.continuous_point g).measurable

theorem evaluate_smul_reference {g : TameWallGeometry} (T : TameWallTest g)
    {f : V → ℝ} (hf : AEStronglyMeasurable f T.spatialMarginal) :
    T.evaluate (fun x => f x • g.reference) = ∫ x, f x ∂T.spatialMarginal := by
  unfold evaluate spatialMarginal
  rw [integral_map (TameWallLine.continuous_point g).measurable.aemeasurable hf]
  exact integral_congr_ae (ae_of_all _ fun p => g.normalizedEvaluation_smul_reference f p)

private theorem integrable_continuous {g : TameWallGeometry} (T : TameWallTest g)
    {f : TameWallLine g → ℝ} (hf : Continuous f) : Integrable f T.measure := by
  simpa only [integrableOn_univ] using
    (hf.continuousOn.integrableOn_compact (μ := T.measure) isCompact_univ)

theorem integrable_normalizedEvaluation {g : TameWallGeometry} (T : TameWallTest g)
    {F : V → PoleTwoForm} (hF : ContinuousOn F (closedBall 0 g.radius)) :
    Integrable (g.normalizedEvaluation F) T.measure :=
  T.integrable_continuous (g.continuous_normalizedEvaluation hF)

/-- The probability defines a positive order-zero functional in the sup norm
on continuous functions of the marked plane. -/
def planeFunctional {g : TameWallGeometry} (T : TameWallTest g) :
    ContinuousMap (TameWallLine g) ℝ →L[ℝ] ℝ := by
  let L : ContinuousMap (TameWallLine g) ℝ →ₗ[ℝ] ℝ :=
    { toFun := fun f => ∫ p, f p ∂T.measure
      map_add' := fun f k => integral_add (T.integrable_continuous f.continuous)
        (T.integrable_continuous k.continuous)
      map_smul' := fun a f => integral_smul a f }
  refine L.mkContinuous 1 fun f => ?_
  have hb := norm_integral_le_of_norm_le_const
    (μ := T.measure) (f := fun p => f p) (C := ‖f‖) (ae_of_all _ fun p => f.norm_coe_le_norm p)
  simpa only [L, LinearMap.coe_mk, AddHom.coe_mk, probReal_univ, mul_one, one_mul] using hb

@[simp] theorem planeFunctional_apply {g : TameWallGeometry} (T : TameWallTest g)
    (f : ContinuousMap (TameWallLine g) ℝ) : T.planeFunctional f = ∫ p, f p ∂T.measure := rfl

theorem planeFunctional_nonneg {g : TameWallGeometry} (T : TameWallTest g)
    {f : ContinuousMap (TameWallLine g) ℝ} (hf : ∀ p, 0 ≤ f p) :
    0 ≤ T.planeFunctional f := integral_nonneg hf

@[simp] theorem planeFunctional_one {g : TameWallGeometry} (T : TameWallTest g) :
    T.planeFunctional 1 = 1 := by simp

theorem evaluate_eq_planeFunctional {g : TameWallGeometry} (T : TameWallTest g)
    {F : V → PoleTwoForm} (hF : ContinuousOn F (closedBall 0 g.radius)) :
    T.evaluate F = T.planeFunctional ⟨g.normalizedEvaluation F, g.continuous_normalizedEvaluation hF⟩ :=
  rfl

theorem evaluate_le_of_pointwise {g : TameWallGeometry} (T : TameWallTest g)
    {F : V → PoleTwoForm} {c : ℝ} (hF : ContinuousOn F (closedBall 0 g.radius))
    (h : ∀ p, g.normalizedEvaluation F p ≤ c) : T.evaluate F ≤ c := by
  simpa only [evaluate, integral_const, probReal_univ, one_smul] using
    integral_mono (T.integrable_normalizedEvaluation hF)
      (integrable_const (c := c)) h

theorem le_evaluate_of_pointwise {g : TameWallGeometry} (T : TameWallTest g)
    {F : V → PoleTwoForm} {c : ℝ} (hF : ContinuousOn F (closedBall 0 g.radius))
    (h : ∀ p, c ≤ g.normalizedEvaluation F p) : c ≤ T.evaluate F := by
  simpa only [evaluate, integral_const, probReal_univ, one_smul] using
    integral_mono (integrable_const (c := c)) (T.integrable_normalizedEvaluation hF) h

/-- Fixed-wall action on a smooth extension of the prescribed collar primitive. -/
def wallAction {g : TameWallGeometry} (T : TameWallTest g) (A : V → Alt 1) : ℝ :=
  T.evaluate (extDeriv A)

@[simp] theorem evaluate_reference {g : TameWallGeometry} (T : TameWallTest g) :
    T.evaluate (fun _ => g.reference) = 1 := by
  unfold evaluate
  simp

theorem evaluate_variation {g : TameWallGeometry} (T : TameWallTest g)
    {β : V → Alt 1} (hβ : TameWallVariation g.radius β) : T.evaluate (extDeriv β) = 0 :=
  T.interior_closed β hβ

private theorem extDeriv_sub_at {A B : V → Alt 1} {x : V}
    (hA : DifferentiableAt ℝ A x) (hB : DifferentiableAt ℝ B x) :
    extDeriv (A - B) x = extDeriv A x - extDeriv B x := by
  rw [sub_eq_add_neg, ← neg_one_smul ℝ B,
    extDeriv_add hA (hB.const_smul (-1 : ℝ)), extDeriv_smul, neg_one_smul, sub_eq_add_neg]

/-- A true two-sided collar agreement yields the same wall action even when the
extensions differ beyond the collar and need only be smooth near the closed ball. -/
theorem wallAction_eq_of_collar {g : TameWallGeometry} (T : TameWallTest g)
    {A B : V → Alt 1} {U : Set V} {r ε : ℝ} (hU : IsOpen U)
    (hKU : closedBall 0 g.radius ⊆ U) (hA : ContDiffOn ℝ ∞ A U)
    (hB : ContDiffOn ℝ ∞ B U) (_hr : 0 ≤ r) (hrR : r < g.radius) (hε : 0 < ε)
    (hcollar : EqOn A B {x : V | r < ‖x‖ ∧ ‖x‖ < g.radius + ε}) :
    T.wallAction A = T.wallAction B := by
  let t := (r + g.radius) / 2
  let ρ := (t + g.radius) / 2
  have hrt : r < t := by dsimp [t]; linarith
  have htρ : t < ρ := by dsimp [ρ, t]; linarith
  have hρR : ρ < g.radius := by dsimp [ρ, t]; linarith
  obtain ⟨χ, hχ, _, hsupp, hone⟩ := exists_contDiff_support_eq_eq_one_iff
    (n := ⊤) (E := V) (s := ball 0 ρ) (t := closedBall 0 t)
    isOpen_ball isClosed_closedBall (closedBall_subset_ball htρ)
  let β (x : V) := χ x • (A x - B x)
  have hχsupp : tsupport χ ⊆ closedBall 0 ρ := by
    change closure (Function.support χ) ⊆ _
    rw [hsupp]
    exact closure_minimal ball_subset_closedBall isClosed_closedBall
  have hβsupp : tsupport β ⊆ closedBall 0 ρ :=
    (tsupport_smul_subset_left χ (fun x => A x - B x)).trans hχsupp
  have hβsmooth : ContDiff ℝ ∞ β := contDiff_iff_contDiffAt.mpr fun x => by
    by_cases hx : x ∈ U
    · exact hχ.contDiffAt.smul ((hA.sub hB).contDiffAt (hU.mem_nhds hx))
    · have hnot : x ∉ closedBall (0 : V) ρ :=
        fun h => hx (hKU (closedBall_subset_closedBall hρR.le h))
      exact (contDiffAt_const (c := (0 : Alt 1))).congr_of_eventuallyEq (by
        filter_upwards [isClosed_closedBall.isOpen_compl.mem_nhds hnot] with y hy
        have hny : y ∉ Function.support χ :=
          fun h => hy (hχsupp (subset_closure h))
        simp [β, Function.notMem_support.mp hny])
  have hβcompact : HasCompactSupport β :=
    (isCompact_closedBall (0 : V) ρ).of_isClosed_subset isClosed_closure hβsupp
  have hβvariation : TameWallVariation g.radius β :=
    ⟨hβsmooth, hβcompact, hβsupp.trans (closedBall_subset_ball hρR)⟩
  have hd (x : V) (hx : x ∈ closedBall (0 : V) g.radius) :
      extDeriv β x = extDeriv A x - extDeriv B x := by
    have hlocal : β =ᶠ[𝓝 x] A - B := by
      by_cases hxt : x ∈ ball (0 : V) t
      · filter_upwards [isOpen_ball.mem_nhds hxt] with y hy
        have hy1 : χ y = 1 := (hone y).mp (ball_subset_closedBall hy)
        simp [β, hy1]
      · have hxr : r < ‖x‖ := hrt.trans_le (not_lt.mp (fun h => hxt (mem_ball_zero_iff.mpr h)))
        have hxR : ‖x‖ < g.radius + ε :=
          (mem_closedBall_zero_iff.mp hx).trans_lt (lt_add_of_pos_right _ hε)
        have hopen : IsOpen {x : V | r < ‖x‖ ∧ ‖x‖ < g.radius + ε} :=
          (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
        filter_upwards [hopen.mem_nhds ⟨hxr, hxR⟩] with y hy
        simp [β, hcollar hy]
    rw [hlocal.extDeriv_eq, extDeriv_sub_at
      ((hA.contDiffAt (hU.mem_nhds (hKU hx))).differentiableAt (by simp))
      ((hB.contDiffAt (hU.mem_nhds (hKU hx))).differentiableAt (by simp))]
  have hIA := T.integrable_normalizedEvaluation
    ((DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hKU)
  have hIB := T.integrable_normalizedEvaluation
    ((DifferentialForm.contDiffOn_extDeriv_infty B hB hU).continuousOn.mono hKU)
  have he (p : TameWallLine g) :
      g.normalizedEvaluation (extDeriv β) p =
        g.normalizedEvaluation (extDeriv A) p - g.normalizedEvaluation (extDeriv B) p := by
    simp only [TameWallGeometry.normalizedEvaluation, hd p.point p.point_mem, map_sub]
  have haction : T.evaluate (extDeriv β) = T.wallAction A - T.wallAction B := by
    unfold wallAction evaluate
    rw [integral_congr_ae (ae_of_all _ he), integral_sub hIA hIB]
  exact sub_eq_zero.mp (haction.symm.trans (T.evaluate_variation hβvariation))

/-- Positive normalized evaluation by a test over the fixed ball. -/
theorem evaluate_nonneg {g : TameWallGeometry} (T : TameWallTest g)
    {F : V → PoleTwoForm} (hF : ContinuousOn F (closedBall 0 g.radius))
    (h : ∀ p, 0 ≤ g.normalizedEvaluation F p) : 0 ≤ T.evaluate F :=
  T.le_evaluate_of_pointwise hF h

/-- A given uniform positive lower evaluation is a uniform fixed-wall bound. -/
theorem wallAction_ge_of_uniformlyPositive {g : TameWallGeometry} (T : TameWallTest g)
    {A : V → Alt 1} {U : Set V} {c : ℝ} (hU : IsOpen U)
    (hKU : closedBall 0 g.radius ⊆ U) (hA : ContDiffOn ℝ ∞ A U)
    (h : ∀ p, c ≤ g.normalizedEvaluation (extDeriv A) p) : c ≤ T.wallAction A :=
  T.le_evaluate_of_pointwise
    ((DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hKU) h

/-- A smooth extension whose curvature tames the fixed structure on the whole
closed ball has a positive wall-action bound uniform over all admissible tests. -/
theorem exists_positive_wallAction_lower_bound {g : TameWallGeometry}
    {A : V → Alt 1} {U : Set V} (hU : IsOpen U) (hKU : closedBall 0 g.radius ⊆ U)
    (hA : ContDiffOn ℝ ∞ A U)
    (htame : ∀ x ∈ closedBall 0 g.radius, ∀ v ≠ 0, 0 < extDeriv A x ![v, g.J x v]) :
    ∃ c : ℝ, 0 < c ∧ ∀ T : TameWallTest g, c ≤ T.wallAction A := by
  obtain ⟨c, hc, h⟩ := g.exists_uniform_normalized_lower_bound
    ((DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hKU) htame
  exact ⟨c, hc, fun T => T.wallAction_ge_of_uniformlyPositive hU hKU hA h⟩

private theorem variation_extDeriv_eq_zero_at_wall {β : V → Alt 1} {R : ℝ}
    (hβ : TameWallVariation R β) {x : V} (hx : x ∈ sphere (0 : V) R) :
    extDeriv β x = 0 := by
  have hnot : x ∉ tsupport β := by
    intro h
    exact (sphere_disjoint_ball (x := (0 : V)) (ε := R)).le_bot ⟨hx, hβ.2.2 h⟩
  have hzero : β =ᶠ[𝓝 x] 0 := notMem_tsupport_iff_eventuallyEq.mp hnot
  rw [hzero.extDeriv_eq]
  ext v
  simp [extDeriv, alternatizeUncurryFin_apply]

/-- A normalized point-plane mass on the actual wall is an admissible test. -/
def wallPointMass {g : TameWallGeometry} (p : TameWallLine g)
    (hp : p.point ∈ sphere 0 g.radius) : TameWallTest g where
  measure := Measure.dirac p
  probability := inferInstance
  interior_closed β hβ := by
    rw [integral_dirac]
    exact g.normalizedEvaluation_eq_zero p (variation_extDeriv_eq_zero_at_wall hβ hp)

@[simp] theorem evaluate_wallPointMass {g : TameWallGeometry} (p : TameWallLine g)
    (hp : p.point ∈ sphere 0 g.radius) (F : V → PoleTwoForm) :
    (wallPointMass p hp).evaluate F = g.normalizedEvaluation F p := by
  unfold evaluate
  exact integral_dirac _ _

@[simp] theorem spatialMarginal_wallPointMass {g : TameWallGeometry} (p : TameWallLine g)
    (hp : p.point ∈ sphere 0 g.radius) :
    (wallPointMass p hp).spatialMarginal = Measure.dirac p.point :=
  Measure.map_dirac p

/-- An interior point admits a compactly supported variation with any given
constant two-form as its curvature at that point. -/
theorem exists_variation_extDeriv_eq {R : ℝ} {x : V} (hx : x ∈ ball 0 R) (F : PoleTwoForm) :
    ∃ β : V → Alt 1, TameWallVariation R β ∧ extDeriv β x = F := by
  obtain ⟨ε, hε, hεsub⟩ := Metric.mem_nhds_iff.mp (isOpen_ball.mem_nhds hx)
  have hsmall : ε / 4 < ε / 2 := by linarith
  have hlarge : ε / 2 < ε := by linarith
  obtain ⟨χ, hχ, _, hsupp, hone⟩ := exists_contDiff_support_eq_eq_one_iff
    (n := ⊤) (E := V) (s := ball x (ε / 2)) (t := closedBall x (ε / 4))
    isOpen_ball isClosed_closedBall (closedBall_subset_ball hsmall)
  let L : V →L[ℝ] Alt 1 := (1 / 2 : ℝ) • F.curryLeft
  let β (y : V) := χ y • L y
  have hχsupp : tsupport χ ⊆ closedBall x (ε / 2) := by
    change closure (Function.support χ) ⊆ _
    rw [hsupp]
    exact closure_minimal ball_subset_closedBall isClosed_closedBall
  have hβsupp : tsupport β ⊆ closedBall x (ε / 2) :=
    (tsupport_smul_subset_left χ L).trans hχsupp
  have hβcompact : HasCompactSupport β :=
    (isCompact_closedBall x (ε / 2)).of_isClosed_subset isClosed_closure hβsupp
  have he : β =ᶠ[𝓝 x] L := by
    filter_upwards [isOpen_ball.mem_nhds (mem_ball_self (by positivity : 0 < ε / 4))]
      with y hy
    simp [β, (hone y).mp (ball_subset_closedBall hy)]
  refine ⟨β, ⟨hχ.smul L.contDiff, hβcompact, hβsupp.trans ((closedBall_subset_ball hlarge).trans hεsub)⟩,
    ?_⟩
  rw [he.extDeriv_eq]
  unfold extDeriv
  rw [L.fderiv, show L = (1 / 2 : ℝ) • F.curryLeft from rfl,
    alternatizeUncurryFin_smul, alternatizeUncurryFin_curryLeft]
  ext w
  simp only [ContinuousAlternatingMap.smul_apply, nsmul_eq_mul, smul_eq_mul]
  ring

/-- A Dirac mass at one interior point-plane fails the exact-variation test. -/
theorem measure_ne_interiorPointMass {g : TameWallGeometry} (T : TameWallTest g)
    (p : TameWallLine g) (hp : p.point ∈ ball 0 g.radius) : T.measure ≠ Measure.dirac p := by
  intro hm
  obtain ⟨β, hβ, hcurv⟩ := exists_variation_extDeriv_eq hp g.reference
  have ha := T.interior_closed β hβ
  rw [hm, integral_dirac] at ha
  have he : g.normalizedEvaluation (extDeriv β) p = 1 := by
    change p.val.2 (extDeriv β p.point) = 1
    rw [hcurv]
    exact g.normalizedEvaluation_reference p
  exact one_ne_zero (he.symm.trans ha)

end TameWallTest

end SmoothPoincare.QAF
