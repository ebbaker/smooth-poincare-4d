import SmoothPoincare.QAF.CartesianRadialEstimate
import SmoothPoincare.QAF.DyadicCoordinateCap

/-! # A positive Cartesian cap from the full shell of the given exterior
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section
open DifferentialGeometry Manifold Metric Set SmoothPoincare.MasterTwo
open scoped Manifold ContDiff
namespace SmoothPoincare.QAF

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

/-- One qualifying shell supplies both literal plateau germs of a positive cap. -/
theorem exists_qualifyingDyadicCap (C : OrdinaryCut T q) {s : ℝ}
    {E : MarkedPrimitive T (twicePunctured p q)} {F₀ : PoleTwoForm}
    (h : QualifyingShell C E F₀ s) :
    ∃ D : DyadicCartesianCap C h.1 h.2.2.1 E, ∀ x : dyadicCapBall s,
      ‖x.val‖ < 9*s/8 → D.form x = constantEulerPrimitive F₀ x.val := by
  obtain ⟨ε, _, hm, hfull, a, hda, ha⟩ := C.exists_boundedDyadicRadialForm h
  exact C.exists_dyadicCoordinateCap h.1 h.2.2.1 E F₀ h.2.1 hm hfull a hda ha

end OrdinaryCut
end SmoothPoincare.QAF
