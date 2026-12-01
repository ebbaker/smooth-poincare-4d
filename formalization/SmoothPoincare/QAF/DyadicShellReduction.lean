import SmoothPoincare.QAF.DyadicReplacement

/-! # Marked filling from a qualifying dyadic shell

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
The construction keeps the original exterior on the retained open set and
the positive cap on its original Cartesian chart.
-/

noncomputable section

open DifferentialGeometry Manifold Set SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

/-- A qualifying shell gives a replacement at the outer radius of that shell,
indexed by the same marked exterior that supplied the measurement. -/
theorem exists_localBallReplacement_of_qualifyingShell (C : OrdinaryCut T q)
    {s : ℝ} {E : MarkedPrimitive T (twicePunctured p q)} {F₀ : PoleTwoForm}
    (h : QualifyingShell C E F₀ s) : Nonempty (LocalBallReplacement C (2 * s) E) := by
  obtain ⟨D, _⟩ := C.exists_qualifyingDyadicCap h
  exact ⟨D.toLocalBallReplacement⟩

/-- The pasted form equals the transported positive cap on its open chart
ball and the original exterior on the retained open set, which contains
the rim and every point beyond it. The Cartesian cap has the Euler germ. -/
theorem exists_positiveFilling_of_dyadicShell (C : OrdinaryCut T q)
    {s : ℝ} {E : MarkedPrimitive T (twicePunctured p q)} {F₀ : PoleTwoForm}
    (h : QualifyingShell C E F₀ s) :
    ∃ D : DyadicCartesianCap C h.1 h.2.2.1 E,
      (∀ x : dyadicCapBall s, ‖x.val‖ < 9 * s / 8 → D.form x = constantEulerPrimitive F₀ x.val) ∧
      ∃ A : MarkedPrimitive T (poleOpen p),
        let R := D.toLocalBallReplacement
        restrictSmoothFormOfLE R.cap_in A.form = R.primitive ∧
          restrictSmoothFormOfLE (R.retained_in.trans inf_le_left) A.form =
            restrictSmoothFormOfLE R.retained_in E.form ∧
          ∀ x : twicePunctured p q, OutsideCut C (2 * s) x →
            A.form (Opens.inclusion inf_le_left x) = E.form x := by
  obtain ⟨D, hinner⟩ := C.exists_qualifyingDyadicCap h
  exact ⟨D, hinner, D.toLocalBallReplacement.paste⟩

end OrdinaryCut

/-- On a fixed ordinary marked chart, the existence of a marked filling is
equivalent to the existence of a marked exterior with a qualifying shell. -/
theorem markedFilling_iff_qualifyingShell (C : OrdinaryCut T q) :
    Nonempty (MarkedPrimitive T (poleOpen p)) ↔
      ∃ (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) (s : ℝ),
        QualifyingShell C E F₀ s :=
  markedFilling_iff_qualifyingShell_of_localReplacement C
    (fun _ _ _ h => C.exists_localBallReplacement_of_qualifyingShell h)

end SmoothPoincare.QAF
