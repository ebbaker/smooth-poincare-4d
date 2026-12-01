import Mathlib.Analysis.Convex.Contractible
import Mathlib.Geometry.Manifold.Instances.Sphere
import SmoothPoincare.QAF.CompactTangentTrivialization

/-! # CW type of a puncture of the standard four-sphere

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `e4ed83968571` and mathlib `c55e6e786f49`. Actual serving metadata unavailable.
-/

open Bundle Metric Set Topology SmoothPoincare.MasterTwo
open scoped Bundle Manifold

namespace SmoothPoincare.QAF

universe u

/-- A contractible carrier has a CW model consisting of one zero-cell. -/
theorem HasCWHomotopyType.of_contractible (X : TopCat.{u}) [ContractibleSpace X] :
    HasCWHomotopyType X := by
  refine ⟨TopCat.of PUnit.{u+1}, inferInstance, ⟨inferInstance⟩, ?_⟩
  exact ContractibleSpace.hequiv X PUnit.{u+1}

local notation "S₄" => sphere (0 : EuclideanSpace ℝ (Fin 5)) 1

/-- Stereographic projection at the deleted point gives a one-cell CW model. -/
theorem standardSphere_poleOpen_hasCWHomotopyType (p : S₄) :
    HasCWHomotopyType (TopCat.of (poleOpen p)) := by
  let : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 5)) = 4 + 1) := ⟨by simp⟩
  let e := stereographic' 4 p
  let chart : poleOpen p ≃ₜ EuclideanSpace ℝ (Fin 4) :=
    (Homeomorph.setCongr (stereographic'_source p).symm).trans
      (e.toHomeomorphSourceTarget.trans
        ((Homeomorph.setCongr (stereographic'_target p)).trans (Homeomorph.Set.univ _)))
  let : ContractibleSpace (poleOpen p) := chart.contractibleSpace
  exact HasCWHomotopyType.of_contractible _

/-- The preferred chart at the antipode covers the original puncture, so its tangent
trivialization is global on that puncture. -/
theorem standardSphere_poleOpen_tangentTrivialization (p : S₄) :
    MarkedEnd.PunctureTangentTrivialization (𝓡 4) p := by
  let x : poleOpen p := ⟨-p, (ne_neg_of_mem_unit_sphere ℝ p).symm⟩
  refine ⟨trivializationAt PoleModel (TangentSpace (𝓡 4)) x, inferInstance, ?_⟩
  rw [TangentBundle.trivializationAt_baseSet, TopologicalSpace.Opens.chartAt_eq,
    OpenPartialHomeomorph.subtypeRestr_source]
  let : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 5)) = 4 + 1) := ⟨by simp⟩
  change ((↑) : poleOpen p → S₄) ⁻¹' (stereographic' 4 (-(-p))).source = univ
  rw [neg_neg, stereographic'_source, eq_univ_iff_forall]
  exact fun y => y.property

/-- The global stereographic tangent trivialization supplies a smooth positive frame near
the actual compact side of any marking of the standard sphere. -/
theorem MarkedEnd.existsCompactFrame_on_standardSphere {p : S₄}
    (T : MarkedEnd (𝓡 4) p) {b r : ℝ} (hb : 0 ≤ b) (hbr : b < r) (hr : r ≤ T.outer) :
    ∃ _G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
      T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set S₄) := by
  obtain ⟨e, he, hbase⟩ := standardSphere_poleOpen_tangentTrivialization p
  let := he
  exact T.existsCompactFrame_of_tangentTrivialization hb hbr hr e hbase

/-- Replay the CW supplier in the marked compact-frame theorem on the standard sphere. -/
example {p : S₄} (T : MarkedEnd (𝓡 4) p) {b r : ℝ}
    (hheld : T.held < r) (hr : r ≤ T.outer) (hb : 0 ≤ b) (hbr : b < r)
    (whitehead : HomologicalWhiteheadAtPoint.{0})
    (bundle : ContractibleSpace (poleOpen p) → MarkedEnd.PunctureTangentTrivialization (𝓡 4) p) :
    ∃ _G : PositiveTangentFrame T (T.outerFrameDomain b (hbr.le.trans hr)),
      T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set S₄) :=
  T.existsCompactFrame_of_cw_and_bundle_suppliers (.refl S₄) hheld hr hb hbr
    (standardSphere_poleOpen_hasCWHomotopyType p) whitehead bundle

end SmoothPoincare.QAF
