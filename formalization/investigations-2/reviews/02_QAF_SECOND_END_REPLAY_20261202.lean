import SmoothPoincare.QAF.SecondPunctureRecognition

/-!
Public application replay for Edward B. Baker III on 2 December 2026 (America/New_York),
with OpenAI Codex assistance. Actual serving model and effort unavailable.
Inputs: checkout 273b32711d0171b65d4b7fadfbbd292b512460f5 with the integrated E05
module, and the pinned Lake project. The request has SHA-256
440481bbf8ea0807a05c8b3b32cc9b332fda720cf20035390f6b40196bf8266a.
Master-2 Theorems 1.5 and 1.6 and blueprint m2:second-end provide the scientific scope.
This replay applies the public lemma to the normalized scalar row and one ordered triple.
The test keeps the original marked X, its twice-punctured open V, and the open exterior
W of the specified closed D. It supplies replacement data as a premise and uses the
same cutoff and held neighborhood for the whole triple.
-/

noncomputable section

open DifferentialGeometry Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo SmoothPoincare.QAF.SecondPuncture
open scoped BigOperators Manifold ContDiff

namespace SmoothPoincare.QAF.SecondEndReplay

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

private theorem scalarReplay (T : MarkedEnd I p)
    (D : Set M) (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hq : q ∈ interior D) (hclear : T.neighborhood ≤ exterior p D hD)
    (A : DifferentialForm I (twicePunctured p q) 1)
    (hcurv : restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      A.exteriorDerivative = T.endPrimitive.exteriorDerivative) :
    let hWV := exterior_le_twice (p := p) hD hq
    let hWX : exterior p D hD ≤ poleOpen p := inf_le_left
    ∃ (G : Opens M) (hG : G ≤ T.neighborhood) (g : C^∞⟮I, poleOpen p; ℝ⟯),
      T.heldTail ⊆ (G : Set M) ∧
      (normalized A g).exteriorDerivative = A.exteriorDerivative ∧
      restrictSmoothFormOfLE (hG.trans (hclear.trans hWV)) (normalized A g) =
        restrictSmoothFormOfLE hG T.endPrimitive ∧
      ∀ B : DifferentialForm I (poleOpen p) 1,
        restrictSmoothFormOfLE hWX B = restrictSmoothFormOfLE hWV (normalized A g) →
        (B + dGauge g).exteriorDerivative = B.exteriorDerivative ∧
        restrictSmoothFormOfLE hWX (B + dGauge g) = restrictSmoothFormOfLE hWV A ∧
        ∀ x : exterior p D hD, (B + dGauge g) (Opens.inclusion hWX x) =
          A (Opens.inclusion hWV x) := by
  have hr : radial T ![1, 0, 0] = T.endPrimitive := firstRadial_eq_endPrimitive T
  obtain ⟨G, hG, _, _, g, hheld, _, _, _, _, _, hsame, hnorm, hrestore⟩ :=
    normalizeEndGauge_restoreExterior (n := 1) T D hD hDX hq hclear
      (fun _ => ![1, 0, 0]) (fun _ => A) (fun _ => by simpa only [hr] using hcurv)
  refine ⟨G, hG, g 0, hheld, hsame 0, ?_, ?_⟩
  · simpa only [hr] using hnorm 0
  · intro B hB
    obtain ⟨hF, hW⟩ := hrestore (fun _ => B) (fun i => by
      have hi : i = 0 := Subsingleton.elim _ _
      simpa only [hi] using hB) 0
    refine ⟨hF, hW, ?_⟩
    intro x
    simpa only [restrictSmoothFormOfLE_apply] using
      congrArg (fun C : DifferentialForm I (exterior p D hD) 1 => C x) hW

/-- The three standard coefficient rows in their original order. -/
private def leftRows : Fin 3 → Fin 3 → ℝ := fun i j => if i = j then 1 else 0

private def combination {U : Opens M} (c : Fin 3 → ℝ)
    (C : Fin 3 → DifferentialForm I U 1) : DifferentialForm I U 1 :=
  ∑ i, c i • C i

omit [T2Space M] in
private theorem combination_curvature {U : Opens M} (c : Fin 3 → ℝ)
    (C B : Fin 3 → DifferentialForm I U 1)
    (h : ∀ i, (C i).exteriorDerivative = (B i).exteriorDerivative) :
    (combination c C).exteriorDerivative = (combination c B).exteriorDerivative := by
  change DifferentialForm.exteriorDerivativeLinearMap 1 (∑ i, c i • C i) =
    DifferentialForm.exteriorDerivativeLinearMap 1 (∑ i, c i • B i)
  simp only [map_sum, map_smul]
  apply Finset.sum_congr rfl
  intro i _
  exact congrArg (fun F : DifferentialForm I U 2 => c i • F) (h i)

private def PositiveCombinations {U : Opens M} (T : MarkedEnd I p)
    (C : Fin 3 → DifferentialForm I U 1) : Prop :=
  ∀ (c : Fin 3 → ℝ), c ≠ 0 → ∀ (x : U) (v : Fin 4 → TangentSpace I x.val),
    0 < T.volume x.val v →
      0 < ((combination c C).exteriorDerivative.wedge
        (combination c C).exteriorDerivative) x v

omit [T2Space M] [I.Boundaryless] in
private theorem restrictAgain {U V G : Opens M} (hVU : V ≤ U) (hGV : G ≤ V)
    (A : DifferentialForm I U 1) :
    restrictSmoothFormOfLE (hGV.trans hVU) A =
      restrictSmoothFormOfLE hGV (restrictSmoothFormOfLE hVU A) := by
  apply ContMDiffSection.ext
  intro x
  simp only [restrictSmoothFormOfLE_apply]

private theorem tripleReplay (T : MarkedEnd I p)
    (D : Set M) (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hq : q ∈ interior D) (hclear : T.neighborhood ≤ exterior p D hD)
    (A : Fin 3 → DifferentialForm I (twicePunctured p q) 1)
    (hcurv : ∀ i, restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      (A i).exteriorDerivative = (radial T (leftRows i)).exteriorDerivative) :
    let hWV := exterior_le_twice (p := p) hD hq
    let hWX : exterior p D hD ≤ poleOpen p := inf_le_left
    ∃ (G : Opens M) (hG : G ≤ T.neighborhood) (χ : C^∞⟮I, poleOpen p; ℝ⟯)
        (g : Fin 3 → C^∞⟮I, poleOpen p; ℝ⟯),
      T.heldTail ⊆ (G : Set M) ∧
      tsupport (χ : poleOpen p → ℝ) ⊆ {x | x.val ∈ T.neighborhood} ∧
      (∀ x : G, χ (Opens.inclusion ((hG.trans hclear).trans hWX) x) = 1) ∧
      (∀ i, (normalized (A i) (g i)).exteriorDerivative = (A i).exteriorDerivative) ∧
      (∀ i, restrictSmoothFormOfLE (hG.trans (hclear.trans hWV))
        (normalized (A i) (g i)) = restrictSmoothFormOfLE hG (radial T (leftRows i))) ∧
      ∀ B : Fin 3 → DifferentialForm I (poleOpen p) 1,
        (∀ i, restrictSmoothFormOfLE hWX (B i) =
          restrictSmoothFormOfLE hWV (normalized (A i) (g i))) →
        (∀ i, restrictSmoothFormOfLE ((hG.trans hclear).trans hWX) (B i) =
          restrictSmoothFormOfLE hG (radial T (leftRows i))) ∧
        (∀ i, (B i + dGauge (g i)).exteriorDerivative = (B i).exteriorDerivative ∧
          restrictSmoothFormOfLE hWX (B i + dGauge (g i)) = restrictSmoothFormOfLE hWV (A i)) ∧
        (PositiveCombinations T B → PositiveCombinations T (fun i => B i + dGauge (g i))) := by
  let hWV := exterior_le_twice (p := p) hD hq
  let hWX : exterior p D hD ≤ poleOpen p := inf_le_left
  obtain ⟨G, hG, χ, _, g, hheld, hsupp, hplateau, _, _, _, hsame, hnorm, hrestore⟩ :=
    normalizeEndGauge_restoreExterior (n := 3) T D hD hDX hq hclear leftRows A hcurv
  refine ⟨G, hG, χ, g, hheld, hsupp, hplateau, hsame, hnorm, ?_⟩
  intro B hB
  have hrestoreB := hrestore B hB
  refine ⟨?_, hrestoreB, ?_⟩
  · intro i
    rw [restrictAgain hWX (hG.trans hclear), hB i,
      ← restrictAgain hWV (hG.trans hclear)]
    exact hnorm i
  · intro hpos c hc x v hv
    have hF := combination_curvature c (fun i => B i + dGauge (g i)) B
      (fun i => (hrestoreB i).1)
    change 0 < ((combination c (fun i => B i + dGauge (g i))).exteriorDerivative.wedge
      (combination c (fun i => B i + dGauge (g i))).exteriorDerivative) x v
    rw [hF]
    exact hpos c hc x v hv

#print axioms SmoothPoincare.QAF.normalizeEndGauge_restoreExterior
#print axioms SmoothPoincare.QAF.SecondPuncture.radial_curvature
#print axioms SmoothPoincare.QAF.SecondPuncture.firstRadial_eq_endPrimitive
#print axioms scalarReplay
#print axioms tripleReplay

end SmoothPoincare.QAF.SecondEndReplay
