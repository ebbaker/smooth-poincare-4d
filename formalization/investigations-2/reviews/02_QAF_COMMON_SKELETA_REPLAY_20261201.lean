import SmoothPoincare.QAF.PunctureCellularTelescope
import SmoothPoincare.QAF.StandardPunctureCW
import SmoothPoincare.QAF.MarkedClutchSmoothing

/-! F09-E02, 1 December 2026, for Edward B. Baker III with OpenAI Codex.
Input c273fe95, selected GPT-6.2 Astra/ultra lead; independent serving
metadata unavailable. The finite CW structure and the map belong to the
same witness. Test the specified homotopy inverse as a map back into M.
-/

open Set Metric Topology SmoothPoincare.MasterTwo SmoothPoincare.QAF
open SmoothPoincare.QAF.MappingTelescope
open scoped ContDiff ContinuousMap Manifold

#check simplexFaceChart
#print axioms simplexFaceChart
#check simplexFaceChart_source
#print axioms simplexFaceChart_source
#check continuousOn_simplexFaceChart
#print axioms continuousOn_simplexFaceChart
#check continuousOn_simplexFaceChart_symm
#print axioms continuousOn_simplexFaceChart_symm
#check simplexFaceChart_image_closedBall
#print axioms simplexFaceChart_image_closedBall
#check simplexFaceChart_image_ball
#print axioms simplexFaceChart_image_ball
#check simplexFaceChart_image_sphere
#print axioms simplexFaceChart_image_sphere
#check cwComplex_simplicialCarrier
#print axioms cwComplex_simplicialCarrier
#check finite_cwComplex_simplicialCarrier
#print axioms finite_cwComplex_simplicialCarrier
#check cwComplex_simplicialCarrier_skeleton
#print axioms cwComplex_simplicialCarrier_skeleton
#check exists_skeletal_cubical_selfmap_homotopic
#print axioms exists_skeletal_cubical_selfmap_homotopic
#print CellularApproximation
#print exists_cellularApproximation
#print axioms exists_cellularApproximation
set_option pp.universes true in
#check MarkedEnd.poleOpen_cellularTelescope
#print axioms MarkedEnd.poleOpen_cellularTelescope
#check hasCWHomotopyType_of_telescopeRepresentative
#print axioms hasCWHomotopyType_of_telescopeRepresentative

section Finite
variable {n : ℕ} {P : Set (EuclideanSpace ℝ (Fin n))} {d : C(P, P)} {ε : ℝ}
  (A : CellularApproximation P d ε)

-- The same CW instance occurs twice, including on the vertex set.
example (x : P) : letI := A.cells
    x ∈ CWComplex.skeleton (univ : Set P) 0 →
      A.map x ∈ CWComplex.skeleton (univ : Set P) 0 :=
  fun hx => A.cellular 0 hx

example (k : ℕ) (x : P)
    (hx : x.val ∈ (DifferentialGeometry.Topology.Engulfing.skeleton A.target k).space) :
    letI := A.cells
    A.map x ∈ CWComplex.skeleton (univ : Set P) k := by
  let := A.cells
  apply A.cellular k
  change x ∈ (CWComplex.skeleton (univ : Set P) k : Set P)
  rw [A.skeleton_eq]
  exact hx
end Finite

universe u
section Marked
variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)
  (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
  {r : ℝ} (hr₀ : T.held < r) (hr₁ : r ≤ T.outer)

-- Choose the carrier, split and j before the tolerance. Evaluate the inverse
-- on each original compact-side point, including the linking sphere.
example :
    ∃ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ))
      (i : C(T.compactSide r, cubicalCarrier mesh cubes))
      (d : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes))
      (j : poleOpen p ≃ₕ MappingTelescope d),
      ∀ ε : ℝ, 0 < ε → ∃ (A : CellularApproximation _ d ε)
        (e : MappingTelescope d ≃ₕ MappingTelescope A.map),
        ∀ l (x : T.compactSide r),
          ((j.trans e).invFun (stage A.map l (i x, 0)) : M) = x := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, _, hinc, _, _, _, _, _, j, _, chooseA⟩ :=
    T.poleOpen_cellularTelescope sphereType hr₀ hr₁
  refine ⟨n, mesh, cubes, i, i.comp (R.comp b), j, fun ε hε => ?_⟩
  obtain ⟨A, _, e, _, _, h⟩ := chooseA ε hε
  exact ⟨A, e, fun l x =>
    (congrArg (fun F : C(T.compactSide r, poleOpen p) => (F x : M)) (h l)).trans (hinc x)⟩

-- The universe transfer uses a separate small CW model of THIS telescope.
example {n : ℕ} {P : Set (EuclideanSpace ℝ (Fin n))} [LocallyCompactSpace P]
    {d : C(P,P)} {ε : ℝ} (j : poleOpen p ≃ₕ MappingTelescope d)
    (A : CellularApproximation P d ε)
    (repCW : HasCWHomotopyType (TopCat.of (MappingTelescope A.map))) :
    HasCWHomotopyType (TopCat.of (poleOpen p)) :=
  hasCWHomotopyType_of_telescopeRepresentative _ j A.homotopic repCW

#check HomologicalWhiteheadAtPoint
#check MarkedEnd.compactSide_and_poleOpen_contractible
#print axioms MarkedEnd.compactSide_and_poleOpen_contractible
#check MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers
#print axioms MarkedEnd.existsCompactFrame_of_cw_and_bundle_suppliers
#check MarkedEnd.existsFrame_of_clutchSpinDegrees
#print axioms MarkedEnd.existsFrame_of_clutchSpinDegrees
#check MarkedEnd.existsCompactFrame_on_standardSphere
#print axioms MarkedEnd.existsCompactFrame_on_standardSphere
end Marked
