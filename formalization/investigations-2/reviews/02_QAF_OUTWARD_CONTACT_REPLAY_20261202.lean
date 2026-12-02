import SmoothPoincare.QAF.OrdinaryContactCut

/-!
Independent application for Edward B. Baker III on 2 December 2026
(America/New_York), with OpenAI Codex assistance. Actual serving configuration
unavailable. M2F-02-E13 revision 1, checkout 44c03691, initial request SHA-256
prefix 357a39542e880f6c and joined module prefix d9a63c3eca2d4827. The pinned Lean
package supplies the algebra and relative paste. The indexed geometric
Floer comparison and extending positive chart are explicit hypotheses.
-/

noncomputable section

open DifferentialGeometry Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo SmoothPoincare.QAF.SecondPuncture
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF.OutwardContactReplay

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

/-- Instantiate the original marking as its own compatible model and extract
the agreements on the physical exterior, the entire frontier neighborhood,
and the original end. Also read the two sign and nonvanishing conclusions. -/
private theorem firstRowReplay
    (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D)
    (hDX : D ⊆ (poleOpen p : Set M)) (hq : q ∈ interior D)
    (hclear : T.neighborhood ≤ exterior p D hD)
    (A : DifferentialForm I (twicePunctured p q) 1) (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      A.exteriorDerivative = T.endPrimitive.exteriorDerivative)
    (C : OutwardContactCut T D A) (F : OutwardCutFloerReadback C ![1, 0, 0])
    (extend : F.inner.contactClass ≠ 0 → Nonempty (ExtendedContactParametrization C T)) :
    (∀ x : C.collar, x.val ∈ frontier D →
      -(show ℝ from mfderiv I 𝓘(ℝ, ℝ) C.level x (C.liouville x)) < 0) ∧
    F.inner.contactClass ≠ 0 ∧
    ∃ (B : DifferentialForm I (poleOpen p) 1) (N : Opens M)
      (hNV : N ≤ twicePunctured p q),
      PositivePrimitive T B ∧
      restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left) B =
        restrictSmoothFormOfLE (exterior_le_twice hD hq) A ∧
      frontier D ⊆ (N : Set M) ∧
      restrictSmoothFormOfLE (hNV.trans inf_le_left) B = restrictSmoothFormOfLE hNV A ∧
      restrictSmoothFormOfLE (hclear.trans inf_le_left) B.exteriorDerivative =
        T.endPrimitive.exteriorDerivative := by
  let adapt := CompatibleContactEnd.firstRow T
  have hr := firstRadial_eq_endPrimitive T
  obtain ⟨B, hB, hEnd⟩ := existsRelativeFilling_of_outwardContactCut
    T D hD hDX hq hclear ![1, 0, 0] A hA (by simpa only [hr] using hcurv) C F adapt
    (fun h => extend h)
  obtain ⟨N, hNV, hfrontier, hN⟩ := hB.collar_eq
  exact ⟨C.concave_sign, F.inner_nonzero, B, N, hNV, hB.positive, hB.exterior_eq,
    hfrontier, hN, by simpa only [hr] using hEnd⟩

#check @ReversedSphereComparison
#check @OutwardCutFloerReadback.inner_nonzero
#check @ContactBallChart.range_rimMap_eq_frontier
#check @ContactBallChart.singleSphereTrace_eq_contactCurvature
#check @CompatibleContactEnd.firstRow
#check @existsRelativeFilling_of_outwardContactCut
#check @firstRowReplay

#print axioms OutwardContactCut.concave_sign
#print axioms OutwardCutFloerReadback.inner_nonzero
#print axioms ContactBallChart.range_rimMap_eq_frontier
#print axioms ContactBallChart.singleSphereTrace_eq_contactCurvature
#print axioms exists_barEquiv_quotientMap_not_injective
#print axioms existsRelativeFilling_of_outwardContactCut
#print axioms firstRowReplay

end SmoothPoincare.QAF.OutwardContactReplay
