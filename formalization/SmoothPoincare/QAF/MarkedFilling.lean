import SmoothPoincare.QAF.RealCurvature
import SmoothPoincare.MasterTwo.MarkedPoleSpace
import SmoothPoincare.MasterTwo.SmoothPrimitiveDescent
import SmoothPoincare.MasterTwo.WeightedInvertedMetric

/-! # Restriction of a marked real primitive
For Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF §1, eq:end and the forward restriction in thm:reduction, source d3a456c.
-/

noncomputable section

open Bundle DifferentialGeometry Filter Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

/-- The inverse chart sends the increasing Cartesian basis to a positive frame. -/
def PositiveChart {a : M} (ν : DifferentialForm I M 4) (C : SmoothPoleChart I M a) : Prop :=
  ∀ z ∈ C.chart.target, 0 < ν (C.chart.symm z)
    (fun i => mfderiv 𝓘₄ I C.chart.symm z (EuclideanSpace.basisFun (Fin 4) ℝ i))

/-- Radii are in the positive compactifying chart. The prescribed tail is the
punctured closed inner ball. Its neighborhood of literal agreement may vary. -/
structure MarkedEnd (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] (p : M) where
  volume : DifferentialForm I M 4
  volume_ne : ∀ x, volume x ≠ 0
  poleChart : SmoothPoleChart I M p
  chart_positive : PositiveChart volume poleChart
  held : ℝ
  outer : ℝ
  held_pos : 0 < held
  margin : held < outer
  ball_in_chart : Metric.closedBall 0 outer ⊆ poleChart.chart.target

namespace MarkedEnd

variable (T : MarkedEnd I p)

/-- The enlarged tail with both the pole and the compact-side rim deleted. -/
def neighborhood : Opens M :=
  poleOpen p ⊓ ⟨T.poleChart.chart.source ∩ T.poleChart.chart ⁻¹' Metric.ball 0 T.outer,
    T.poleChart.chart.contMDiffOn.continuousOn.isOpen_inter_preimage
      T.poleChart.chart.open_source Metric.isOpen_ball⟩

def heldTail : Set M :=
  (poleOpen p : Set M) ∩ T.poleChart.chart.source ∩
    T.poleChart.chart ⁻¹' Metric.closedBall 0 T.held

omit [I.Boundaryless] in
theorem heldTail_subset : T.heldTail ⊆ (T.neighborhood : Set M) := by
  rintro x ⟨⟨hxp, hchart⟩, hr⟩
  exact ⟨hxp, hchart, Metric.closedBall_subset_ball T.margin hr⟩

omit [I.Boundaryless] in
/-- In raw radius the closed held tail starts at the reciprocal inner cut,
and its larger open neighborhood begins strictly before that cut. -/
theorem inverted_tail_cuts {x : M} (hx : x ≠ p) (hc : x ∈ T.poleChart.chart.source) :
    (x ∈ T.heldTail ↔ T.held⁻¹ ≤ ‖poleInversion (T.poleChart.chart x)‖) ∧
    (x ∈ T.neighborhood ↔ T.outer⁻¹ < ‖poleInversion (T.poleChart.chart x)‖) ∧
    T.outer⁻¹ < T.held⁻¹ := by
  have hn : 0 < ‖T.poleChart.chart x‖ := norm_pos_iff.mpr (fun h =>
    hx (T.poleChart.chart.injOn hc T.poleChart.pole_mem (h.trans T.poleChart.pole_eq_zero.symm)))
  have ho := T.held_pos.trans T.margin
  rw [norm_poleInversion, inv_le_inv₀ T.held_pos hn, inv_lt_inv₀ ho hn]
  refine ⟨?_, ?_, (inv_lt_inv₀ ho T.held_pos).mpr T.margin⟩
  · exact ⟨fun h => mem_closedBall_zero_iff.mp h.2,
      fun h => ⟨⟨hx, hc⟩, mem_closedBall_zero_iff.mpr h⟩⟩
  · exact ⟨fun h => mem_ball_zero_iff.mp h.2.2,
      fun h => ⟨hx, hc, mem_ball_zero_iff.mpr h⟩⟩

/-- The original inverted coordinate, smooth on the whole enlarged punctured end. -/
def invertedCoord (x : T.neighborhood) : PoleModel := poleInversion (T.poleChart.chart x.val)

omit [I.Boundaryless] in
theorem invertedCoord_smooth : ContMDiff I 𝓘₄ ∞ T.invertedCoord := by
  intro x
  have hn : T.poleChart.chart x.val ≠ 0 := fun h =>
    x.property.1 (T.poleChart.chart.injOn x.property.2.1 T.poleChart.pole_mem
      (h.trans T.poleChart.pole_eq_zero.symm))
  have hI : ContDiffAt ℝ ∞ poleInversion (T.poleChart.chart x.val) :=
    contDiffAt_const.inversion contDiffAt_const contDiffAt_id hn
  exact hI.contMDiffAt.comp x ((T.poleChart.chart.contMDiffOn.contMDiffAt
    (T.poleChart.chart.open_source.mem_nhds x.property.2.1)).comp x
      contMDiff_subtype_val.contMDiffAt)

/-- Pullback of the normalized real Euler primitive in the actual inverted chart. -/
def endPrimitive : DifferentialForm I T.neighborhood 1 :=
  rawLambda.pullback T.invertedCoord T.invertedCoord_smooth

theorem endPrimitive_curvature (x : T.neighborhood) :
    T.endPrimitive.exteriorDerivative x =
      rawBeta.compContinuousLinearMap (mfderiv I 𝓘₄ T.invertedCoord x) := by
  rw [endPrimitive, ← DifferentialForm.exteriorDerivative_pullback,
    DifferentialForm.pullback_apply, rawLambda_exteriorDerivative]
  rfl

end MarkedEnd

/-- Both complements have the original smooth atlas. -/
abbrev twicePunctured (p q : M) : Opens M := poleOpen p ⊓ poleOpen q

/-- The given ordinary chart is on the open submanifold X, so its inverse can
be applied directly to forms on X, including their curvature at q. -/
structure OrdinaryCut (T : MarkedEnd I p) (q : M) where
  distinct : q ≠ p
  clear : q ∉ closure (T.neighborhood : Set M)
  chart : SmoothPoleChart I (poleOpen p) ⟨q, distinct⟩
  positive : PositiveChart (restrictSmoothForm (poleOpen p) T.volume) chart

omit [I.Boundaryless] in
theorem OrdinaryCut.end_le {T : MarkedEnd I p} (C : OrdinaryCut T q) :
    T.neighborhood ≤ twicePunctured p q := by
  intro x hx
  exact ⟨hx.1, fun he => C.clear (he ▸ subset_closure hx)⟩

/-- A marked primitive on this very open submanifold. Positivity tests every
positive frame using the fixed volume. Germ equality uses smooth forms on the
same open neighborhood of the entire held tail. -/
structure MarkedPrimitive (T : MarkedEnd I p) (U : Opens M) where
  form : DifferentialForm I U 1
  positive : ∀ x : U, ∀ v : Fin 4 → TangentSpace I x.val, 0 < T.volume x.val v →
    0 < (form.exteriorDerivative.wedge form.exteriorDerivative) x v
  agreement : ∃ G : Opens M, ∃ he : G ≤ T.neighborhood, ∃ hu : G ≤ U,
    T.heldTail ⊆ (G : Set M) ∧ restrictSmoothFormOfLE hu form = restrictSmoothFormOfLE he T.endPrimitive

omit [T2Space M] in
/-- The open-inclusion pullback commutes with the geometric curvature on this carrier. -/
theorem curvature_restrict {U V : Opens M} (h : V ≤ U) (A : DifferentialForm I U 1) :
    (restrictSmoothFormOfLE h A).exteriorDerivative = restrictSmoothFormOfLE h A.exteriorDerivative :=
  (DifferentialForm.exteriorDerivative_pullback (Opens.inclusion h) (contMDiff_inclusion h) A).symm

omit [I.Boundaryless] in
/-- Restrict on the same named neighborhood, with no shrinking or choice of a gauge. -/
theorem restrict_agreement_on {T : MarkedEnd I p} (C : OrdinaryCut T q)
    {G : Opens M} (he : G ≤ T.neighborhood) (hu : G ≤ poleOpen p)
    (a : DifferentialForm I (poleOpen p) 1)
    (h : restrictSmoothFormOfLE hu a = restrictSmoothFormOfLE he T.endPrimitive) :
    restrictSmoothFormOfLE (he.trans C.end_le)
      (restrictSmoothFormOfLE (show twicePunctured p q ≤ poleOpen p from inf_le_left) a) =
      restrictSmoothFormOfLE he T.endPrimitive := by
  apply ContMDiffSection.ext
  intro x
  simpa only [restrictSmoothFormOfLE_apply] using
    congrArg (fun B : DifferentialForm I G 1 => B x) h

/-- Delete the specified ordinary point from this particular filling. -/
def restrictMarkedFilling {T : MarkedEnd I p} (C : OrdinaryCut T q)
    (A : MarkedPrimitive T (poleOpen p)) : MarkedPrimitive T (twicePunctured p q) where
  form := restrictSmoothFormOfLE inf_le_left A.form
  positive := by
    intro x v hv
    have h := A.positive (Opens.inclusion (show twicePunctured p q ≤ poleOpen p from inf_le_left) x) v hv
    rw [curvature_restrict]
    change 0 < ContinuousAlternatingMap.wedgeProduct
      (restrictSmoothFormOfLE _ A.form.exteriorDerivative x)
      (restrictSmoothFormOfLE _ A.form.exteriorDerivative x) (ContinuousLinearMap.mul ℝ ℝ) v
    simp only [restrictSmoothFormOfLE_apply]
    exact h
  agreement := by
    obtain ⟨G, he, hu, hg, hA⟩ := A.agreement
    exact ⟨G, he, he.trans C.end_le, hg, restrict_agreement_on C he hu A.form hA⟩

@[simp] theorem restrictMarkedFilling_curvature {T : MarkedEnd I p} (C : OrdinaryCut T q)
    (A : MarkedPrimitive T (poleOpen p)) :
    (restrictMarkedFilling C A).form.exteriorDerivative =
      restrictSmoothFormOfLE inf_le_left A.form.exteriorDerivative :=
  curvature_restrict _ _

end SmoothPoincare.QAF
