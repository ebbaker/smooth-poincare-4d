import SmoothPoincare.QAF.ContactCutPrimitive

/-! # Restoring the actual primitive after contact-cut filling

For Edward B. Baker III, 2 December 2026, with OpenAI Codex assistance.
M2F-02-E13, checkout `44c03691`. Actual serving model and effort unavailable.
The contact filling is a supplier on the normalized end of this one primitive.
The adapter uses the same end gauge on both retained open sets.
-/

noncomputable section

open DifferentialGeometry Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

open SecondPuncture

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

/-- A positive primitive on the original puncture retaining the actual exterior
and a whole open neighborhood of the specified cut's frontier. -/
structure ContactCutFilling (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D)
    (hq : q ∈ interior D) (A : DifferentialForm I (twicePunctured p q) 1)
    (B : DifferentialForm I (poleOpen p) 1) : Prop where
  positive : PositivePrimitive T B
  exterior_eq :
    restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left) B =
      restrictSmoothFormOfLE (exterior_le_twice hD hq) A
  collar_eq : ∃ (G : Opens M) (hGV : G ≤ twicePunctured p q),
    frontier D ⊆ (G : Set M) ∧ restrictSmoothFormOfLE (hGV.trans inf_le_left) B =
      restrictSmoothFormOfLE hGV A

/-- A second marking with the same volume and actual prescribed radial
primitive on the portion of the original end that it uses. -/
structure CompatibleContactEnd (T : MarkedEnd I p) (a : Fin 3 → ℝ) where
  model : MarkedEnd I p
  volume_eq : model.volume = T.volume
  near_le : model.neighborhood ≤ T.neighborhood
  held_subset : model.heldTail ⊆ T.heldTail
  endPrimitive_eq : model.endPrimitive = restrictSmoothFormOfLE near_le (radial T a)

/-- For the first normalized row the original marking is already compatible. -/
def CompatibleContactEnd.firstRow (T : MarkedEnd I p) : CompatibleContactEnd T ![1, 0, 0] where
  model := T
  volume_eq := rfl
  near_le := le_rfl
  held_subset := Subset.rfl
  endPrimitive_eq := by
    rw [firstRadial_eq_endPrimitive]
    apply ContMDiffSection.ext
    intro x
    rw [restrictSmoothFormOfLE_apply]
    rfl

/-- Normalize once on the specified end, apply the supplier to that same
curvature, and add back the very same gauge on the original puncture. -/
theorem exists_restoredContactFilling_of_markedSupplier
    (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hq : q ∈ interior D) (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin 3 → ℝ) (A : DifferentialForm I (twicePunctured p q) 1)
    (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      A.exteriorDerivative = (radial T a).exteriorDerivative)
    (adapt : CompatibleContactEnd T a)
    (supplier : ∀ E : MarkedPrimitive adapt.model (twicePunctured p q),
      E.form.exteriorDerivative = A.exteriorDerivative →
      ∃ B, ContactCutFilling T D hD hq E.form B) :
    ∃ B, ContactCutFilling T D hD hq A B ∧
      restrictSmoothFormOfLE (hclear.trans inf_le_left) B.exteriorDerivative =
        (radial T a).exteriorDerivative := by
  let hWV := exterior_le_twice (p := p) hD hq
  have hn := normalizeEndGauge_restoreExterior (n := 1) T D hD hDX hq hclear
    (fun _ => a) (fun _ => A) (fun _ => hcurv)
  obtain ⟨G, hGN, _, _, g, hheld, _, _, _, _, _, hnorm, hmatch, hrestore⟩ := hn
  let P := G ⊓ adapt.model.neighborhood
  let hPV : P ≤ twicePunctured p q :=
    (show P ≤ G from inf_le_left).trans (hGN.trans (hclear.trans hWV))
  let E : MarkedPrimitive adapt.model (twicePunctured p q) := {
    form := normalized A (g 0)
    positive := fun x v hv => (hA.of_curvature_eq (hnorm 0)) x v
      (by simpa only [adapt.volume_eq] using hv)
    agreement := by
      refine ⟨P, inf_le_right, hPV, ?_, ?_⟩
      · intro x hx
        exact ⟨hheld (adapt.held_subset hx), adapt.model.heldTail_subset hx⟩
      · rw [adapt.endPrimitive_eq]
        apply ContMDiffSection.ext
        intro x
        have he := DFunLike.congr_fun (hmatch 0)
          (Opens.inclusion (show P ≤ G from inf_le_left) x)
        simpa only [restrictSmoothFormOfLE_apply] using he }
  obtain ⟨B, hB⟩ := supplier E (hnorm 0)
  have hRest := hrestore (fun _ => B) (by
    intro i
    rw [Fin.eq_zero i]
    exact hB.exterior_eq) 0
  let B' := B + dGauge (g 0)
  have hW : restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left) B' =
      restrictSmoothFormOfLE hWV A := hRest.2
  refine ⟨B', ⟨hB.positive.of_curvature_eq hRest.1, hW, ?_⟩, ?_⟩
  · obtain ⟨N, hNV, hboundary, hN⟩ := hB.collar_eq
    exact ⟨N, hNV, hboundary, restoreNormalizedRestriction hNV A (g 0) B hN⟩
  · have hD_W := congrArg DifferentialForm.exteriorDerivative hW
    rw [curvature_restrict, curvature_restrict] at hD_W
    apply ContMDiffSection.ext
    intro x
    have he := DFunLike.congr_fun hD_W (Opens.inclusion hclear x)
    have ha := DFunLike.congr_fun hcurv x
    simp only [restrictSmoothFormOfLE_apply] at he ha ⊢
    exact he.trans ha

end SmoothPoincare.QAF
