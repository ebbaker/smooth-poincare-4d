import SmoothPoincare.QAF.PunctureCountableCW
import SmoothPoincare.QAF.PointMapHomology

/-! # The integral point map on the marked cellular telescope

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
input `f6277bf5`, selected lead GPT-6.2 Astra/ultra. Independent serving
metadata unavailable. Hatcher, *Algebraic Topology*, Theorem 4.32 and
Corollary 4.33. Here the absolute Hurewicz calculation reaches degrees two
and three. The point-map calculation covers all natural degrees.
-/

open CategoryTheory Metric Set Topology SmoothPoincare.MasterTwo
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF.MarkedEnd

open MappingTelescope

universe u

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- At each positive tolerance, lift the specified equivalence to the actual countable
cellular telescope. In the manifold universe its point map induces integral homology
isomorphisms in all degrees, and its second and third homotopy groups vanish at every
basepoint. The inverse still recovers each compact-side label at every level. -/
theorem poleOpen_countableTelescope_pointMap
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) :
    ∃ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ))
      (inc : T.compactSide r ≃ₕ poleOpen p)
      (i : C(T.compactSide r, cubicalCarrier mesh cubes))
      (b : C(cubicalCarrier mesh cubes, poleOpen p)) (R : C(poleOpen p, T.compactSide r)),
      let d := i.comp (R.comp b)
      0 < mesh ∧ (∀ x : T.compactSide r, (inc x : M) = x) ∧ b.comp i = inc.toFun ∧
      R.comp inc.toFun = ContinuousMap.id _ ∧ (R.comp b).comp i = ContinuousMap.id _ ∧
      d.comp d = d ∧ ∃ j : poleOpen p ≃ₕ MappingTelescope d,
        (∀ l, (j.invFun.comp (level d l)).comp i = inc.toFun) ∧
        ∀ ε : ℝ, 0 < ε → ∃ (A : CellularApproximation _ d ε)
          (e : MappingTelescope d ≃ₕ MappingTelescope A.map),
          let Y := ULift.{u} (MappingTelescope A.map)
          let up : MappingTelescope A.map ≃ₜ Y := Homeomorph.ulift.symm
          let model := (j.trans e).trans up.toHomotopyEquiv
          T2Space (MappingTelescope A.map) ∧
          (∃ c : CWComplex (univ : Set (MappingTelescope A.map)), letI := c
            Countable (Σ k, RelCWComplex.cell (univ : Set (MappingTelescope A.map)) k)) ∧
          (∀ l, e.toFun.comp (level d l) = level A.map l) ∧
          (∀ l, e.invFun.comp (level A.map l) = level d l) ∧
          (∀ l, ((j.trans e).invFun.comp (level A.map l)).comp i = inc.toFun) ∧
          (∀ l (x : T.compactSide r), (model.invFun (up (level A.map l (i x))) : M) = x) ∧
          T2Space Y ∧ Nonempty (CWComplex (univ : Set Y)) ∧ SimplyConnectedSpace Y ∧
          IntegralHomologyEquivToPoint (TopCat.of Y) ∧
          ∀ y : Y, Subsingleton (HomotopyGroup (Fin 2) Y y) ∧
            Subsingleton (HomotopyGroup (Fin 3) Y y) := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, hm, hi, hbi, hR, hs, hd, _, j, hj, chooseA⟩ :=
    T.poleOpen_countableCellularTelescope sphereType hheld hr
  refine ⟨n, mesh, cubes, inc, i, b, R, hm, hi, hbi, hR, hs, hd, j, hj, ?_⟩
  intro ε hε
  obtain ⟨A, sep, ⟨cells, count⟩, e, ef, er, marked⟩ := chooseA ε hε
  let Y := ULift.{u} (MappingTelescope A.map)
  let up : MappingTelescope A.map ≃ₜ Y := Homeomorph.ulift.symm
  let model := (j.trans e).trans up.toHomotopyEquiv
  have eqOnLabels (l : ℕ) (x : T.compactSide r) :
      (model.invFun (up (level A.map l (i x))) : M) = x :=
    (congrArg (fun f : C(T.compactSide r, poleOpen p) => (f x : M)) (marked l)).trans (hi x)
  obtain ⟨_, _, sc, acyclic⟩ := T.compactSide_inclusion_and_model_acyclic
    sphereType hheld hr (Y := TopCat.of Y) model
  let := sc
  have pointMap : IntegralHomologyEquivToPoint (TopCat.of Y) :=
    (integralHomologyEquivToPoint_iff_acyclic _).2 acyclic
  let := sep
  let := cells
  exact ⟨A, e, sep, ⟨cells, count⟩, ef, er, marked, eqOnLabels, up.t2Space,
    ⟨cwComplex_ulift⟩, sc, pointMap, homotopyTwoThree_of_integralHomologyEquivToPoint
      (TopCat.of Y) pointMap⟩

end SmoothPoincare.QAF.MarkedEnd
