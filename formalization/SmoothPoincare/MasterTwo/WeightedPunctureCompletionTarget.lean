import SmoothPoincare.MasterTwo.WeightedPunctureDomains
import DifferentialGeometry.Tensor.Exterior.Pullback
import Mathlib.Analysis.InnerProductSpace.ExteriorPower

/-! # The physical two-form metric on the whole marked puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `75adc0e`. Actual serving model and effort are unavailable.
The negative two-form fibre uses the original marking and the cometric of
`h = r⁴g` in the alternating bundle. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

@[instance_reducible] private def poleCovectorInnerCore (t : PoleFibreScale) : InnerProductSpace.Core ℝ PoleCovector where
  inner a b := t.dualMetric a b
  conj_inner_symm a b := t.symmetric b a
  re_inner_nonneg a := by
    by_cases h : a = 0
    · simp [h]
    · exact (t.positive a h).le
  add_left a b c := LinearMap.BilinForm.add_left (B := t.dualMetric) a b c
  smul_left a b c := LinearMap.BilinForm.smul_left (B := t.dualMetric) c a b
  definite a ha := by
    by_contra h
    exact (t.positive a h).ne' ha

set_option backward.isDefEq.respectTransparency false in
private theorem formMetric_innerProperties (t : PoleFibreScale) :
    (∀ a b, t.formMetric a b = t.formMetric b a) ∧
      (∀ a, a ≠ 0 → 0 < t.formMetric a a) := by
  let core := poleCovectorInnerCore t
  let : NormedAddCommGroup PoleCovector := @InnerProductSpace.Core.toNormedAddCommGroup ℝ _ _ _ _ core
  let : InnerProductSpace ℝ PoleCovector := InnerProductSpace.ofCore core.toCore
  let L := (covariantExteriorBridge PoleModel 2).symm
  have hm (a b : PoleTwoForm) : t.formMetric a b = inner ℝ (L a) (L b) := rfl
  exact ⟨fun a b => by rw [hm, hm, real_inner_comm], fun a ha => by
    rw [hm, real_inner_self_pos]
    intro hz
    exact ha (L.injective (hz.trans (L.map_zero).symm))⟩

theorem PoleFibreScale.formMetric_symm (t : PoleFibreScale) (a b : PoleTwoForm) :
    t.formMetric a b = t.formMetric b a := (formMetric_innerProperties t).1 a b

theorem PoleFibreScale.formMetric_pos (t : PoleFibreScale) (a : PoleTwoForm) (ha : a ≠ 0) :
    0 < t.formMetric a a := (formMetric_innerProperties t).2 a ha

theorem PoleFibreScale.formMetric_nonneg (t : PoleFibreScale) (a : PoleTwoForm) :
    0 ≤ t.formMetric a a := by
  by_cases h : a = 0
  · simp [h]
  · exact (t.formMetric_pos a h).le

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p}

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem metricSharp_restrict_pole (x : poleOpen p) (a : PoleCovector) :
    metricSharp (g.restrictOpen (poleOpen p)) x a = metricSharp g x.val a := by
  apply (metricFlatMap (g.restrictOpen (poleOpen p)) x).injective
  ext v
  change (g.restrictOpen _).inner x (metricSharp (g.restrictOpen _) x a) v =
    g.inner x.val (metricSharp g x.val a) v
  rw [inner_metricSharp, inner_metricSharp]
  rfl

omit [I.Boundaryless] in
/-- The conformally scaled fibre supplies exactly the inverse physical metric. -/
theorem poleGaugeConformalScale_cometric (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (x : poleOpen p) (a b : PoleCovector) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    ((d.scale x.val).conformal (e.logFactor x)).dualMetric a b =
      h.inner x (metricSharp h x a) (metricSharp h x b) := by
  dsimp only
  rw [← riemannianCometric_apply, poleEndMetric, riemannianCometric_conformal]
  change Real.exp (-(2 * e.logFactor x)) * (d.scale x.val).dualMetric a b =
    Real.exp (-(2 * e.logFactor x)) * riemannianCometric I (g.restrictOpen (poleOpen p)) x a b
  rw [d.dualMetric_eq, riemannianCometric_apply, SmoothRiemannianMetric.restrictOpen_inner,
    metricSharp_restrict_pole I, metricSharp_restrict_pole I]

omit [I.Boundaryless] in
/-- The scaled form metric and star vary smoothly in the actual bundle charts. -/
theorem poleGaugeConformalScale_smooth (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) :
    SmoothHodgePairings I (fun x : poleOpen p => (d.scale x.val).conformal (e.logFactor x)) := by
  let inc : poleOpen p → M := Subtype.val
  let ν' := DifferentialForm.pullback inc (contMDiff_subtype_val (I := I)) ν
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  apply smoothHodgePairings_of_metric_volume I h (conformalTopForm I ν' e.logFactor e.smooth_logFactor)
  · exact poleGaugeConformalScale_cometric I d e
  · intro x
    rw [PoleFibreScale.conformal_unitVolume, map_smul, d.unitVolume_eq, conformalTopForm_apply]
    congr 1
    apply ContinuousAlternatingMap.ext
    intro v
    change ν x.val v = ν x.val (fun i => mfderiv I I inc x (v i))
    exact congrArg (ν x.val) (funext fun i => (mfderiv_subtype_val_apply (I := I) (poleOpen p) x (v i)).symm)

end SmoothPoincare.MasterTwo
