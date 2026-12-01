import SmoothPoincare.QAF.PunctureTelescopeComparison
import SmoothPoincare.QAF.SimplicialCarrierCW
import SmoothPoincare.QAF.SkeletalApproximation

/-! # A cellular attaching map on the marked finite stage

QAF-F09-E02, 1 December 2026, for Edward B. Baker III with OpenAI Codex.
Checkout `c273fe95`. Selected lead GPT-6.2 Astra/ultra; independent serving
metadata unavailable. The CW structure is on the whole finite stage. The
countable telescope below has its actual quotient topology.
-/

open Set Metric Topology SmoothPoincare.MasterTwo
open DifferentialGeometry.Topology.PiecewiseLinear
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

variable {n : ℕ}
local notation "Ambient" => EuclideanSpace ℝ (Fin n)

open Classical in
/-- All witnesses for one tolerance, with a single finite CW structure on the
original stage. Its classical skeleta coincide with the specified target
triangulation's geometric skeleta in every dimension. -/
structure CellularApproximation (P : Set Ambient) (d : C(P, P)) (ε : ℝ) where
  target : Geometry.SimplicialComplex ℝ Ambient
  finiteFaces : target.faces.Finite
  space_eq : target.space = P
  cells : CWComplex (univ : Set P)
  finiteCells : letI := cells; CWComplex.Finite (univ : Set P)
  skeleton_eq (k : ℕ) : letI := cells
    (CWComplex.skeleton (univ : Set P) k : Set P) =
      Subtype.val ⁻¹' (DifferentialGeometry.Topology.Engulfing.skeleton target k).space
  map : C(P, P)
  affineMap : Ambient → Ambient
  piecewiseAffine : IsPiecewiseAffineOn affineMap P
  restriction (x : P) : (map x : Ambient) = affineMap x
  dist_lt (x : P) : dist (map x) (d x) < ε
  homotopic : d.Homotopic map
  cellular (k : ℕ) : letI := cells
    MapsTo map (CWComplex.skeleton (univ : Set P) k) (CWComplex.skeleton (univ : Set P) k)

open Classical in
private theorem exists_faceCW_on_carrier (L : Geometry.SimplicialComplex ℝ Ambient)
    (hf : L.faces.Finite) (P : Set Ambient) (hP : L.space = P) :
    ∃ cells : CWComplex (univ : Set P), letI := cells
      CWComplex.Finite (univ : Set P) ∧ ∀ k : ℕ,
        (CWComplex.skeleton (univ : Set P) k : Set P) =
          Subtype.val ⁻¹' (DifferentialGeometry.Topology.Engulfing.skeleton L k).space := by
  subst P
  let : Finite L.faces := hf.to_subtype
  exact ⟨cwComplex_simplicialCarrier L, finite_cwComplex_simplicialCarrier L,
    cwComplex_simplicialCarrier_skeleton L⟩

/-- A representative of each continuous endomorphism of a finite cubical
carrier at each positive tolerance, cellular for a single finite
triangulation of that carrier. -/
theorem exists_cellularApproximation {mesh : ℝ} {cubes : Finset (Fin n → ℤ)}
    (d : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes)) {ε : ℝ} (hε : 0 < ε) :
    Nonempty (CellularApproximation (cubicalCarrier mesh cubes) d ε) := by
  classical
  obtain ⟨L, g, φ, hfin, hP, hφ, hres, hdist, hhom, hsk⟩ :=
    exists_skeletal_cubical_selfmap_homotopic d hε
  obtain ⟨cells, hfinite, hcells⟩ := exists_faceCW_on_carrier L hfin _ hP
  let := cells
  refine ⟨⟨L, hfin, hP, cells, hfinite, hcells, g, φ, hφ, hres, hdist, hhom, ?_⟩⟩
  intro k
  simpa only [hcells k] using hsk k

namespace MarkedEnd

open MappingTelescope

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- On the original strict split, the cellular representative's telescope
has the specified comparison in both directions on every bottom. The
composite inverse on the marked subspace is the original inclusion. -/
theorem poleOpen_cellularTelescope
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
          T2Space (MappingTelescope A.map) ∧ ∃ e : MappingTelescope d ≃ₕ MappingTelescope A.map,
            (∀ l, e.toFun.comp (level d l) = level A.map l) ∧
            (∀ l, e.invFun.comp (level A.map l) = level d l) ∧
            ∀ l, ((j.trans e).invFun.comp (level A.map l)).comp i = inc.toFun := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, hm, hinc, hbi, hR, hsplit, hidem, sep, j, hj, _⟩ :=
    T.poleOpen_piecewiseAffineTelescope sphereType hheld hr
  let : CompactSpace (cubicalCarrier mesh cubes) :=
    isCompact_iff_compactSpace.mp (isCompact_cubicalCarrier mesh cubes)
  let d := i.comp (R.comp b)
  refine ⟨n, mesh, cubes, inc, i, b, R, hm, hinc, hbi, hR, hsplit, hidem, sep, j, hj, ?_⟩
  intro ε hε
  obtain ⟨A⟩ := exists_cellularApproximation d hε
  obtain ⟨e, ef, er⟩ := exists_equiv_preserving_levels A.homotopic
  refine ⟨A, t2Space A.map, e, ef, er, ?_⟩
  intro l
  change (j.invFun.comp (e.invFun.comp (level A.map l))).comp i = inc.toFun
  rw [er, hj]

end MarkedEnd
end SmoothPoincare.QAF
