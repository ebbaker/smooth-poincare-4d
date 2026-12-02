import SmoothPoincare.QAF.OrdinaryContactCut

/-! Frozen public application, M2F-02-E13 revision 1, 2 December 2026.
Prepared for Edward B. Baker III with OpenAI Codex assistance, checkout
44c03691 and the working E05/E13 interfaces. Actual serving settings unavailable.
Every geometric input, carrier, inclusion and output below is explicit. -/

noncomputable section
open DifferentialGeometry Manifold Set TopologicalSpace SmoothPoincare.MasterTwo
open SmoothPoincare.QAF SmoothPoincare.QAF.SecondPuncture
open scoped ContDiff Manifold

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

example (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hq : q ∈ interior D) (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin 3 → ℝ) (A : DifferentialForm I (twicePunctured p q) 1)
    (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      A.exteriorDerivative = (radial T a).exteriorDerivative)
    (C : OutwardContactCut T D A) (F : OutwardCutFloerReadback C a)
    (adapt : CompatibleContactEnd T a)
    (extend : F.inner.contactClass ≠ 0 → Nonempty (ExtendedContactParametrization C adapt.model)) :
    ∃ B : DifferentialForm I (poleOpen p) 1, ContactCutFilling T D hD hq A B ∧
      restrictSmoothFormOfLE (hclear.trans inf_le_left) B.exteriorDerivative =
        (radial T a).exteriorDerivative :=
  existsRelativeFilling_of_outwardContactCut T D hD hDX hq hclear a A hA hcurv C F adapt extend

#print axioms SmoothPoincare.QAF.existsRelativeFilling_of_outwardContactCut
