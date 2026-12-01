import SmoothPoincare.QAF.PunctureTelescopeComparison
import SmoothPoincare.QAF.StandardPunctureCW
import SmoothPoincare.QAF.MarkedClutchSmoothing

/-! Types, axioms, level labels and the same-frame application for F09-E02.
For Edward B. Baker III with OpenAI Codex, 1 December 2026. Input `87c61261`.
Selected GPT-6.2 Astra/ultra lead; independent serving metadata unavailable. -/

open Set Metric Topology SmoothPoincare.MasterTwo SmoothPoincare.QAF
open SmoothPoincare.QAF.MappingTelescope
open scoped ContDiff ContinuousMap Manifold

#check pathsLift
#print axioms pathsLift
#check pathsLift_stage
#print axioms pathsLift_stage
#check pathsLift_homotopic
#print axioms pathsLift_homotopic
#check verticalPath
#print axioms verticalPath
#check comparison_stage
#print axioms comparison_stage
#check comparison_level
#print axioms comparison_level
set_option pp.universes true in
#check homotopyEquivOfPath
#print axioms homotopyEquivOfPath
#check exists_equiv_preserving_levels
#print axioms exists_equiv_preserving_levels
set_option pp.universes true in
#check hasCWHomotopyType_of_telescopeRepresentative
#print axioms hasCWHomotopyType_of_telescopeRepresentative
#check MarkedEnd.poleOpen_piecewiseAffineTelescope
#print axioms MarkedEnd.poleOpen_piecewiseAffineTelescope

universe u

section Quotient
variable {P : Type u} [TopologicalSpace P] [LocallyCompactSpace P] {d g : C(P,P)}

example (h : d.Homotopic g) : Nonempty (MappingTelescope d ≃ₕ MappingTelescope g) :=
  ⟨(exists_equiv_preserving_levels h).choose⟩

-- Each direction fixes the original label, with no injectivity premise on d or g.
example (h : Path d g) (n : ℕ) (x : P) :
    homotopyEquivOfPath h (stage d n (x, 0)) = stage g n (x, 0) ∧
    (homotopyEquivOfPath h).invFun (stage g n (x, 0)) = stage d n (x, 0) :=
  ⟨comparison_level_apply h n x, comparison_level_apply h.symm n x⟩
end Quotient

section Marked
variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)
  (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
  {a s r : ℝ} (ha : T.held < a) (has : a < s) (hsr : s < r) (hr : r ≤ T.outer)
  {P : Type} [TopologicalSpace P] [LocallyCompactSpace P] {d g : C(P,P)}
  (j : poleOpen p ≃ₕ MappingTelescope d) (h : d.Homotopic g)
  (repCW : HasCWHomotopyType (TopCat.of (MappingTelescope g)))
  (whitehead : HomologicalWhiteheadAtPoint.{u})
  (bundle : ContractibleSpace (poleOpen p) → MarkedEnd.PunctureTangentTrivialization I p)

example : ContractibleSpace (T.compactSide r) ∧ ContractibleSpace (poleOpen p) :=
  T.compactSide_and_poleOpen_contractible sphereType ((ha.trans has).trans hsr) hr
    (hasCWHomotopyType_of_telescopeRepresentative _ j h repCW) whitehead

-- The displayed residual signature quantifies flatness on the entire overlap,
-- the ordered smooth lift, and its two signed degree equations on this frame.
#check T.existsFrame_of_clutchSpinDegrees ha has (hsr.trans_le hr)
  (T.existsCompactFrame_of_cw_and_bundle_suppliers sphereType ((ha.trans has).trans hsr) hr
    (T.held_pos.trans (ha.trans has)).le hsr
    (hasCWHomotopyType_of_telescopeRepresentative _ j h repCW) whitehead bundle).choose
#print axioms MarkedEnd.compactSide_and_poleOpen_contractible
#print axioms MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers
#print axioms MarkedEnd.existsFrame_of_clutchSpinDegrees
#print axioms standardSphere_poleOpen_tangentTrivialization
end Marked
