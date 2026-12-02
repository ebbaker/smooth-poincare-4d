import SmoothPoincare.QAF.PuncturePointMap
import SmoothPoincare.QAF.StandardPunctureCW
import SmoothPoincare.QAF.MarkedClutchSmoothing
import Mathlib.AlgebraicTopology.ModelCategory.Homotopy

/-! Owner 09 point-map readback, 1 December 2026, for Edward B. Baker III
with OpenAI Codex. Input f6277bf5, selected GPT-6.2 Astra/ultra lead,
independent serving metadata unavailable. -/

open CategoryTheory DifferentialGeometry.Topology Metric Set Topology
open SmoothPoincare.MasterTwo SmoothPoincare.QAF SmoothPoincare.QAF.MappingTelescope
open scoped ContDiff ContinuousMap Manifold

universe u

set_option pp.universes true

#print HomologicalWhiteheadAtPoint
#print IntegralHomologyEquivToPoint
#check integralHomologyEquivToPoint_of_acyclic
#print axioms integralHomologyEquivToPoint_of_acyclic
#check integralHomologyEquivToPoint_iff_acyclic
#print axioms integralHomologyEquivToPoint_iff_acyclic
#check homotopyTwoThree_of_integralHomologyEquivToPoint
#print axioms homotopyTwoThree_of_integralHomologyEquivToPoint
#check hurewicz_two_isomorphism
#print axioms hurewicz_two_isomorphism
#check hurewicz_three_isomorphism
#print axioms hurewicz_three_isomorphism
#check integralLiftedSphereGenerator_isGenerator
#print axioms integralLiftedSphereGenerator_isGenerator
#check MarkedEnd.poleOpen_countableTelescope_pointMap
#print axioms MarkedEnd.poleOpen_countableTelescope_pointMap
#check cwComplex_ulift
#print axioms cwComplex_ulift

-- Inspect the next map and the hypotheses of the abstract Whitehead theorem.
section
variable {Y : Type u} [TopologicalSpace Y] [SimplyConnectedSpace Y] (y : Y)
#check (sphereHurewicz 3 y (integralLiftedSphereGenerator.{u} 3) :
  HomotopyGroup (Fin 4) Y y → integralSingularHomology 4 Y)
#check HomotopicalAlgebra.RightHomotopyClass.whitehead
#print axioms HomotopicalAlgebra.RightHomotopyClass.whitehead
end

example (Y : TopCat.{u}) (n : ℕ) :
    integralSingularHomology n Y = SingularPair.singularHomology
      SingularPair.integerCoefficients Y n := rfl

-- An empty source isolates the zero-degree test at every universe.
namespace EmptyPointReplay

open AlgebraicTopology CategoryTheory.Limits DifferentialGeometry.Topology.SingularPair

private abbrev emptyPointMap : TopCat.of PEmpty.{u+1} ⟶ TopCat.of PUnit.{u+1} :=
  TopCat.ofHom (ContinuousMap.const PEmpty PUnit.unit)

private theorem positive (n : ℕ) :
    IsIso (singularHomologyMap integerCoefficients emptyPointMap.{u} (n + 1)) :=
  isIso_of_isZero_src_tgt
    (isZero_singularHomologyFunctor_of_totallyDisconnectedSpace (ModuleCat.{u} ℤ) _
      integerCoefficients (TopCat.of PEmpty.{u+1}) (Nat.succ_ne_zero n))
    (isZero_of_contractible integerCoefficients PUnit.{u+1} _ (Nat.succ_ne_zero n)) _

private theorem zero :
    ¬ IsIso (singularHomologyMap integerCoefficients emptyPointMap.{u} 0) := by
  intro h
  let R := integerCoefficients.{u}
  let X := TopCat.of PEmpty.{u+1}
  have hcoprod : IsZero (∐ fun _ : X ↦ R) := by
    rw [IsZero.iff_id_eq_zero]
    exact Sigma.hom_ext _ _ fun x => isEmptyElim x
  have hzero : IsZero (singularHomology R X 0) := hcoprod.of_iso
    (singularHomologyFunctorZeroOfTotallyDisconnectedSpace (ModuleCat.{u} ℤ) R X)
  let : IsIso (ε R (TopCat.of PUnit.{u+1})) := isIso_ε_of_contractible R _
  have hR : IsZero R := hzero.of_iso
    ((asIso (singularHomologyMap R emptyPointMap 0)) ≪≫ asIso (ε R _)).symm
  let := ModuleCat.subsingleton_of_isZero hR
  exact (zero_ne_one : (0 : ℤ) ≠ 1)
    (congrArg ULift.down (Subsingleton.elim (ULift.up 0 : R) (ULift.up 1)))

#print axioms positive
#print axioms zero
end EmptyPointReplay

section Marked

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)
  (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
  {r : ℝ} (hr₀ : T.held < r) (hr₁ : r ≤ T.outer)

include sphereType hr₀ hr₁

-- One choice supplies the map in degree zero and every successor, with the original labels.
private theorem markedPointMapReadback :
    ∃ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ))
      (i : C(T.compactSide r, cubicalCarrier mesh cubes))
      (d : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes))
      (j : poleOpen p ≃ₕ MappingTelescope d),
      ∀ ε : ℝ, 0 < ε → ∃ (A : CellularApproximation _ d ε)
        (e : MappingTelescope d ≃ₕ MappingTelescope A.map),
        let Y := ULift.{u} (MappingTelescope A.map)
        let up : MappingTelescope A.map ≃ₜ Y := Homeomorph.ulift.symm
        let f := TopCat.ofHom (ContinuousMap.const Y (PUnit.unit : PUnit.{u+1}))
        IsIso (SingularPair.singularHomologyMap SingularPair.integerCoefficients f 0) ∧
        (∀ k, IsIso (SingularPair.singularHomologyMap SingularPair.integerCoefficients f (k+1))) ∧
        (∀ y : Y, Subsingleton (HomotopyGroup (Fin 2) Y y) ∧
          Subsingleton (HomotopyGroup (Fin 3) Y y)) ∧
        ∀ l (x : T.compactSide r),
          e (level d l (i x)) = level A.map l (i x) ∧
          e.invFun (level A.map l (i x)) = level d l (i x) ∧
          (((j.trans e).trans up.toHomotopyEquiv).invFun (up (level A.map l (i x))) : M) = x := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, _, _, _, _, _, _, j, _, chooseA⟩ :=
    T.poleOpen_countableTelescope_pointMap sphereType hr₀ hr₁
  refine ⟨n, mesh, cubes, i, i.comp (R.comp b), j, fun ε hε => ?_⟩
  obtain ⟨A, e, _, _, ef, er, _, labelled, _, _, _, pointMap, groups⟩ := chooseA ε hε
  exact ⟨A, e, pointMap 0, fun k => pointMap (k+1), groups, fun l x =>
    ⟨DFunLike.congr_fun (ef l) (i x), DFunLike.congr_fun (er l) (i x), labelled l x⟩⟩

#print axioms markedPointMapReadback

-- Apply the remaining supplier to this tolerance's model at this cut.
private theorem contractionWithWhitehead (ε : ℝ) (hε : 0 < ε)
    (whitehead : HomologicalWhiteheadAtPoint.{u}) :
    ContractibleSpace (T.compactSide r) ∧ ContractibleSpace (poleOpen p) := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, _, _, _, _, _, _, j, _, chooseA⟩ :=
    T.poleOpen_countableTelescope_pointMap sphereType hr₀ hr₁
  obtain ⟨A, e, _, _, _, _, _, _, sep, ⟨cells⟩, sc, pointMap, _⟩ := chooseA ε hε
  let Y := ULift.{u} (MappingTelescope A.map)
  let up : MappingTelescope A.map ≃ₜ Y := Homeomorph.ulift.symm
  let := sep
  let := cells
  let := sc
  let := whitehead (TopCat.of Y) pointMap
  let := ((j.trans e).trans up.toHomotopyEquiv).contractibleSpace
  exact ⟨inc.contractibleSpace, inferInstance⟩

#print axioms contractionWithWhitehead

#check MarkedEnd.compactSide_and_poleOpen_contractible
#print axioms MarkedEnd.compactSide_and_poleOpen_contractible
#check MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers
#print axioms MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers
#check MarkedEnd.existsFrame_of_clutchSpinDegrees
#print axioms MarkedEnd.existsFrame_of_clutchSpinDegrees
#check standardSphere_poleOpen_tangentTrivialization
#print axioms standardSphere_poleOpen_tangentTrivialization
#check MarkedEnd.existsCompactFrame_on_standardSphere
#print axioms MarkedEnd.existsCompactFrame_on_standardSphere

end Marked
