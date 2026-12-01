import SmoothPoincare.QAF.PunctureCellularTelescope
import SmoothPoincare.QAF.TelescopeCW

/-! # A countable CW telescope for the actual marked puncture

QAF-F09-E02, 1 December 2026, for Edward B. Baker III with OpenAI Codex.
Input `71ed31c1`. Selected GPT-6.2 Astra/ultra lead; independent serving
metadata unavailable. Hatcher, *Algebraic Topology*, §3.F, p. 312 and
Proposition A.11, pp. 528–529. We use the previously specified equivalence
and its inverse, including the inverse on each labelled compact-side bottom.
-/

open Set Metric Topology SmoothPoincare.MasterTwo
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

/-- The chosen representative supplies both the CW stage and the cellular
map. Its actual quotient carries a CW structure with countably many cells. -/
theorem CellularApproximation.countable_telescope {n : ℕ}
    {P : Set (EuclideanSpace ℝ (Fin n))} [CompactSpace P]
    {d : C(P, P)} {ε : ℝ} (A : CellularApproximation P d ε) :
    ∃ c : CWComplex (univ : Set (MappingTelescope A.map)), letI := c
      Countable (Σ k, RelCWComplex.cell (univ : Set (MappingTelescope A.map)) k) := by
  let := A.cells
  let := A.finiteCells
  exact ⟨MappingTelescope.cwComplex A.map A.cellular,
    MappingTelescope.countable_cells A.map A.cellular⟩

namespace MarkedEnd

open MappingTelescope

universe u

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- Fix the compact-side split before the tolerance. The same small telescope
has the countable CW structure and the specified marked homotopy inverse. -/
theorem poleOpen_countableCellularTelescope
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) :
    ∃ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ))
      (inc : T.compactSide r ≃ₕ poleOpen p)
      (i : C(T.compactSide r, cubicalCarrier mesh cubes))
      (b : C(cubicalCarrier mesh cubes, poleOpen p)) (R : C(poleOpen p, T.compactSide r)),
      let d := i.comp (R.comp b)
      0 < mesh ∧ (∀ x : T.compactSide r, (inc x : M) = x) ∧ b.comp i = inc.toFun ∧
      R.comp inc.toFun = ContinuousMap.id _ ∧ (R.comp b).comp i = ContinuousMap.id _ ∧
      d.comp d = d ∧ T2Space (MappingTelescope d) ∧
      ∃ j : poleOpen p ≃ₕ MappingTelescope d,
        (∀ l, (j.invFun.comp (level d l)).comp i = inc.toFun) ∧
        ∀ ε : ℝ, 0 < ε → ∃ A : CellularApproximation _ d ε,
          T2Space (MappingTelescope A.map) ∧
          (∃ c : CWComplex (univ : Set (MappingTelescope A.map)), letI := c
            Countable (Σ k, RelCWComplex.cell (univ : Set (MappingTelescope A.map)) k)) ∧
          ∃ e : MappingTelescope d ≃ₕ MappingTelescope A.map,
            (∀ l, e.toFun.comp (level d l) = level A.map l) ∧
            (∀ l, e.invFun.comp (level A.map l) = level d l) ∧
            ∀ l, ((j.trans e).invFun.comp (level A.map l)).comp i = inc.toFun := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, hm, hi, hbi, hR, hs, hd, sep, j, hj, chooseA⟩ :=
    T.poleOpen_cellularTelescope sphereType hheld hr
  let : CompactSpace (cubicalCarrier mesh cubes) :=
    isCompact_iff_compactSpace.mp (isCompact_cubicalCarrier mesh cubes)
  refine ⟨n, mesh, cubes, inc, i, b, R, hm, hi, hbi, hR, hs, hd, sep, j, hj, ?_⟩
  intro ε hε
  obtain ⟨A, sepA, e, ef, er, he⟩ := chooseA ε hε
  exact ⟨A, sepA, A.countable_telescope, e, ef, er, he⟩

include T in
/-- The puncture of a marked smooth homotopy four-sphere has CW homotopy
type in the original manifold universe. -/
theorem poleOpen_hasCWHomotopyType
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) :
    HasCWHomotopyType (TopCat.of (poleOpen p)) := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, _, _, _, _, _, _, _, j, _, chooseA⟩ :=
    T.poleOpen_countableCellularTelescope sphereType T.margin le_rfl
  obtain ⟨A, sep, ⟨cells, _⟩, e, _, _, _⟩ := chooseA 1 zero_lt_one
  let := sep
  let := cells
  exact hasCWHomotopyType_of_small_model _ (TopCat.of (MappingTelescope A.map)) (j.trans e)

end MarkedEnd
end SmoothPoincare.QAF
