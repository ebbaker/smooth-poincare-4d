import SmoothPoincare.QAF.OrdinaryTrace
import SmoothPoincare.QAF.CollarPasting

/-! # Applications conditional on a local filling for the measured exterior
For Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF thm:reduction and thm:cut. Both local replacement suppliers remain explicit.
-/

noncomputable section
open DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff

namespace SmoothPoincare.QAF

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

/-- Points outside the open ball include the whole chart rim and every point
of the exterior outside the chart. -/
def OutsideCut (C : OrdinaryCut T q) (r : ℝ) (x : twicePunctured p q) : Prop :=
  (⟨x.val, x.property.1⟩ : poleOpen p) ∉
    C.chart.chart.source ∩ C.chart.chart ⁻¹' ball 0 r

/-- The supplied local filling must leave the measured exterior in place up
to and including the gluing sphere, with an open collar there. -/
structure LocalBallReplacement (C : OrdinaryCut T q) (r : ℝ)
    (E : MarkedPrimitive T (twicePunctured p q)) extends CollarReplacement T q E where
  retains_outside : ∀ x : twicePunctured p q, OutsideCut C r x → x.val ∈ retained

/-- Assembly preserves all exterior values outside the replacement radius. -/
theorem LocalBallReplacement.paste {C : OrdinaryCut T q} {r : ℝ}
    {E : MarkedPrimitive T (twicePunctured p q)} (R : LocalBallReplacement C r E) :
    ∃ A : MarkedPrimitive T (poleOpen p),
      restrictSmoothFormOfLE R.cap_in A.form = R.primitive ∧
      restrictSmoothFormOfLE (R.retained_in.trans inf_le_left) A.form =
        restrictSmoothFormOfLE R.retained_in E.form ∧
      ∀ x : twicePunctured p q, OutsideCut C r x →
        A.form (Opens.inclusion inf_le_left x) = E.form x := by
  obtain ⟨A, hc, he⟩ := existsMarkedFilling_of_collarReplacement E R.toCollarReplacement
  refine ⟨A, hc, he, fun x hx => ?_⟩
  let y : R.retained := ⟨x.val, R.retains_outside x hx⟩
  have h := congrArg (fun a : DifferentialForm I R.retained 1 => a y) he
  simp only [restrictSmoothFormOfLE_apply] at h
  exact h

/-- The forward direction is unconditional. The reverse takes owner 10's
geometric dyadic replacement at the exact shell and on the given exterior. -/
theorem markedFilling_iff_qualifyingShell_of_localReplacement (C : OrdinaryCut T q)
    (fill : ∀ (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) (s : ℝ),
      QualifyingShell C E F₀ s → Nonempty (LocalBallReplacement C (2*s) E)) :
    Nonempty (MarkedPrimitive T (poleOpen p)) ↔
      ∃ (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) (s : ℝ),
        QualifyingShell C E F₀ s := by
  constructor
  · rintro ⟨A⟩
    exact ⟨restrictMarkedFilling C A, C.fillingCurvature A 0, existsQualifyingShell_of_markedFilling C A⟩
  · rintro ⟨E, F₀, s, h⟩
    obtain ⟨R⟩ := fill E F₀ s h
    exact ⟨R.paste.choose⟩

/-- One-cut application for a chosen disk and scale. The full disk estimate
and the exact complement are taken on the identical exterior; the local
one-cut theorem is an explicit supplier. -/
theorem fillFromDiskBound_of_localReplacement (C : OrdinaryCut T q) {s c : ℝ}
    (hs : 0 < s) (hball : closedBall 0 (2*s) ⊆ C.freeChart)
    (D : Set (sphere (0 : PoleModel) 1)) (hc : 0 < c)
    (E : MarkedPrimitive T (twicePunctured p q))
    (hoff : ∀ n ∉ D, ∀ u v, C.traceError hs hball E c n u v = 0)
    (hdisk : ∀ n ∈ D, C.TracePinchAt hs hball E c n)
    (fill : C.WholeTracePinch hs hball E c → Nonempty (LocalBallReplacement C s E)) :
    ∃ A : MarkedPrimitive T (poleOpen p), ∀ x : twicePunctured p q, OutsideCut C s x →
      A.form (Opens.inclusion inf_le_left x) = E.form x := by
  obtain ⟨R⟩ := fill (C.wholeTracePinch_of_disk_bound hs hball D hc E hoff hdisk)
  obtain ⟨A, _, _, he⟩ := R.paste
  exact ⟨A, he⟩

end SmoothPoincare.QAF
