import SmoothPoincare.QAF.CompactSideRadialRetraction
import SmoothPoincare.QAF.CubicalApproximation
import SmoothPoincare.QAF.CWModelTransport
import SmoothPoincare.QAF.SplitTelescope
import SmoothPoincare.QAF.TelescopeSeparation

/-! # A concrete telescope homotopy equivalent to the marked puncture

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
checkout e4ed8396. Selected lead GPT-6.2 Astra/ultra; independent serving
metadata unavailable. The selfmap of the finite carrier is a strict idempotent.
The equivalence concerns its actual continuous attaching map; a piecewise-affine
approximation is recorded with its own homotopy on the same carrier.
-/

open Set Metric Topology SmoothPoincare.MasterTwo
open DifferentialGeometry.Topology.PiecewiseLinear
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

/-- Remaining CW input in the explicit telescope construction. It permits
replacing an attaching map by a homotopic cellular representative and the
resulting telescope by a homotopy equivalent classical CW complex. -/
def IdempotentCubicalTelescopesHaveCWType : Prop :=
  ∀ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ)) (_ : 0 < mesh)
    (d : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes)), d.comp d = d →
      HasCWHomotopyType (TopCat.of (MappingTelescope d))

namespace MarkedEnd

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- On the chosen cubical carrier the telescope of the original split
endomorphism is homotopy equivalent to the actual puncture. Any requested
positive approximation tolerance applies after the carrier and maps are fixed. -/
theorem poleOpen_splitTelescope
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) :
    ∃ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ))
      (inc : T.compactSide r ≃ₕ poleOpen p)
      (i : C(T.compactSide r, cubicalCarrier mesh cubes))
      (b : C(cubicalCarrier mesh cubes, poleOpen p))
      (R : C(poleOpen p, T.compactSide r)),
      let d := i.comp (R.comp b)
      0 < mesh ∧ (∀ x : T.compactSide r, (inc x : M) = x) ∧
      b.comp i = inc.toFun ∧ (R.comp b).comp i = ContinuousMap.id _ ∧ d.comp d = d ∧
      T2Space (MappingTelescope d) ∧ Nonempty (poleOpen p ≃ₕ MappingTelescope d) ∧
      ∀ ε : ℝ, 0 < ε →
        ∃ (g : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes))
          (φ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)),
          IsPiecewiseAffineOn φ (cubicalCarrier mesh cubes) ∧
          (∀ x : cubicalCarrier mesh cubes, (g x : EuclideanSpace ℝ (Fin n)) = φ x) ∧
          (∀ x, dist (g x) (d x) < ε) ∧ d.Homotopic g := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, hm, hcompact, hinc, hbi, _, split, idem⟩ :=
    T.compactSide_cubical_strict_retract sphereType hheld hr
  let : CompactSpace (cubicalCarrier mesh cubes) := isCompact_iff_compactSpace.mp hcompact
  exact ⟨n, mesh, cubes, inc, i, b, R, hm, hinc, hbi, split, idem, MappingTelescope.t2Space _,
    ⟨inc.symm.trans (MappingTelescope.splitHomotopyEquiv i (R.comp b) split).symm⟩,
    fun _ hε => exists_piecewiseAffine_cubical_selfmap_homotopic _ hε⟩

/-- Supply CW type only for strict idempotent telescopes of finite unions of
Euclidean lattice cubes. The actual puncture equivalence and universe transport
then give precisely the input to the marked contractibility theorem. -/
theorem poleOpen_hasCWHomotopyType_of_idempotentTelescopes
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer)
    (telCW : IdempotentCubicalTelescopesHaveCWType) :
    HasCWHomotopyType (TopCat.of (poleOpen p)) := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, hm, _, _, _, hidem, _, ⟨equiv⟩, _⟩ :=
    T.poleOpen_splitTelescope sphereType hheld hr
  obtain ⟨Y, sep, ⟨cells⟩, ⟨toY⟩⟩ := telCW n mesh cubes hm (i.comp (R.comp b)) hidem
  let := sep
  let := cells
  exact hasCWHomotopyType_of_small_model _ Y (equiv.trans toY)

end MarkedEnd
end SmoothPoincare.QAF
