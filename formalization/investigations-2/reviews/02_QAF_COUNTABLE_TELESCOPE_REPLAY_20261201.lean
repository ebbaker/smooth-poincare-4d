import SmoothPoincare.QAF.PunctureCountableCW
import SmoothPoincare.QAF.StandardPunctureCW
import SmoothPoincare.QAF.MarkedClutchSmoothing

/-! For Edward B. Baker III with OpenAI Codex, 1 December 2026.
QAF-F09-E02, checkout 71ed31c1. Selected GPT-6.2 Astra/ultra lead.
Independent serving metadata unavailable. Replay the actual CW constructor,
the marked inverse, the separate universe transport and downstream hypotheses. -/

open Set Metric Topology SmoothPoincare.MasterTwo SmoothPoincare.QAF
open SmoothPoincare.QAF.MappingTelescope
open scoped ContDiff ContinuousMap Manifold

set_option pp.universes true in
#check stage_eq_stage_iff
#print axioms stage_eq_stage_iff
set_option pp.universes true in
#check isEmbedding_level
#print axioms isEmbedding_level
set_option pp.universes true in
#check isOpenEmbedding_interiorStage
#print axioms isOpenEmbedding_interiorStage
set_option pp.universes true in
#check levelCellMap
#print axioms levelCellMap
set_option pp.universes true in
#check levelCellMap_source
#print axioms levelCellMap_source
set_option pp.universes true in
#check continuousOn_levelCellMap
#print axioms continuousOn_levelCellMap
set_option pp.universes true in
#check continuousOn_levelCellMap_symm
#print axioms continuousOn_levelCellMap_symm
set_option pp.universes true in
#check levelCellMap_image_sphere
#print axioms levelCellMap_image_sphere
set_option pp.universes true in
#check prismCellMap
#print axioms prismCellMap
set_option pp.universes true in
#check prismCellMap_source
#print axioms prismCellMap_source
set_option pp.universes true in
#check continuousOn_prismCellMap
#print axioms continuousOn_prismCellMap
set_option pp.universes true in
#check continuousOn_prismCellMap_symm
#print axioms continuousOn_prismCellMap_symm
set_option pp.universes true in
#check prismCellMap_image_ball
#print axioms prismCellMap_image_ball
set_option pp.universes true in
#check prismCellMap_image_closedBall
#print axioms prismCellMap_image_closedBall
set_option pp.universes true in
#check prismCellMap_image_sphere_subset
#print axioms prismCellMap_image_sphere_subset
set_option pp.universes true in
#check isClosed_iff_stage_preimage
#print axioms isClosed_iff_stage_preimage
set_option pp.universes true in
#check isClosed_of_isClosed_inter_prisms
#print axioms isClosed_of_isClosed_inter_prisms
set_option pp.universes true in
#check cwComplex
#print axioms cwComplex
set_option pp.universes true in
#check countable_cells
#print axioms countable_cells
set_option pp.universes true in
#check CellularApproximation.countable_telescope
#print axioms CellularApproximation.countable_telescope
set_option pp.universes true in
#check MarkedEnd.poleOpen_countableCellularTelescope
#print axioms MarkedEnd.poleOpen_countableCellularTelescope
set_option pp.universes true in
#check hasCWHomotopyType_of_small_model
#print axioms hasCWHomotopyType_of_small_model
set_option pp.universes true in
#check MarkedEnd.poleOpen_hasCWHomotopyType
#print axioms MarkedEnd.poleOpen_hasCWHomotopyType

section TwoPointStage
private theorem twoPointsFinite : CWComplex.Finite (univ : Set (Fin 2)) where
  eventually_isEmpty_cell := Filter.eventually_atTop.mpr ⟨1, by
    rintro (_ | n) h
    · omega
    · exact ⟨fun i => PEmpty.elim i⟩⟩
  finite_cell n := by
    cases n with
    | zero => exact inferInstanceAs (Finite (univ : Set (Fin 2)))
    | succ n => exact inferInstanceAs (Finite PEmpty)

private def collapse := ContinuousMap.const (Fin 2) (0 : Fin 2)

private theorem collapse_cellular (k : ℕ) :
    MapsTo collapse (CWComplex.skeleton (univ : Set (Fin 2)) k)
      (CWComplex.skeleton (univ : Set (Fin 2)) k) := by
  intro x _
  apply CWComplex.mem_skeleton_iff.mpr
  let i : RelCWComplex.cell (univ : Set (Fin 2)) 0 := ⟨0, mem_univ _⟩
  exact ⟨0, by simp, i, CWComplex.map_zero_mem_openCell 0 i⟩

example (l : ℕ) : stage collapse l (0, 1) = stage collapse l (1, 1) :=
  (stage_seam collapse l 0).trans (stage_seam collapse l 1).symm

-- The constant map collapses its top; both bottom labels still embed.
example (l : ℕ) : level collapse l 0 ≠ level collapse l 1 :=
  (isEmbedding_level collapse l).injective.ne (by decide)

example : ∃ c : CWComplex (univ : Set (MappingTelescope collapse)), letI := c
    Countable (Σ k, RelCWComplex.cell (univ : Set (MappingTelescope collapse)) k) := by
  let := twoPointsFinite
  exact ⟨cwComplex collapse collapse_cellular, countable_cells collapse collapse_cellular⟩

end TwoPointStage

section

universe u

variable {P : Type u} [TopologicalSpace P]
  [CWComplex (univ : Set P)] (f : C(P, P)) (l : ℕ)
  (i : RelCWComplex.cell (D := (∅ : Set P)) (univ : Set P) 0)

private theorem sphere_fin_zero : sphere (0 : Fin 0 → ℝ) 1 = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro z hz
  have h : z = 0 := Subsingleton.elim _ _
  rw [h, mem_sphere, dist_self] at hz
  exact zero_ne_one hz

example : prismCellMap f l 0 i '' sphere 0 1 ⊆
    level f l '' RelCWComplex.closedCell (D := (∅ : Set P)) 0 i ∪
      level f (l + 1) '' (f '' RelCWComplex.closedCell (D := (∅ : Set P)) 0 i) := by
  have h := prismCellMap_image_sphere_subset f l 0 i
  simpa only [RelCWComplex.cellFrontier, sphere_fin_zero, image_empty, empty_prod,
    union_empty] using h

example (x y : P) (hxy : f x = f y) : stage f l (x, 1) = stage f l (y, 1) := by
  rw [stage_seam, stage_seam, hxy]

end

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
        (∃ c : CWComplex (univ : Set (MappingTelescope A.map)), letI := c
          Countable (Σ k, RelCWComplex.cell (univ : Set (MappingTelescope A.map)) k)) ∧
        ∀ l (x : T.compactSide r),
          e (stage d l (i x, 0)) = stage A.map l (i x, 0) ∧
          e.invFun (stage A.map l (i x, 0)) = stage d l (i x, 0) ∧
          ((j.trans e).invFun (stage A.map l (i x, 0)) : M) = x ∧
          (((j.trans e).trans (Homeomorph.ulift.symm :
            MappingTelescope A.map ≃ₜ ULift.{u} (MappingTelescope A.map)).toHomotopyEquiv).invFun
            (ULift.up (stage A.map l (i x, 0))) : M) = x := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, _, hinc, _, _, _, _, _, j, _, chooseA⟩ :=
    T.poleOpen_countableCellularTelescope sphereType hr₀ hr₁
  refine ⟨n, mesh, cubes, i, i.comp (R.comp b), j, fun ε hε => ?_⟩
  obtain ⟨A, _, cw, e, ef, er, h⟩ := chooseA ε hε
  refine ⟨A, e, cw, fun l x => ?_⟩
  have marked : ((j.trans e).invFun (stage A.map l (i x, 0)) : M) = x :=
    (congrArg (fun F : C(T.compactSide r, poleOpen p) => (F x : M)) (h l)).trans (hinc x)
  exact ⟨DFunLike.congr_fun (ef l) (i x), DFunLike.congr_fun (er l) (i x), marked, marked⟩

example (whitehead : HomologicalWhiteheadAtPoint.{u}) :
    ContractibleSpace (T.compactSide r) ∧ ContractibleSpace (poleOpen p) :=
  T.compactSide_and_poleOpen_contractible sphereType hr₀ hr₁
    (T.poleOpen_hasCWHomotopyType sphereType) whitehead

variable {a s : ℝ} (ha : T.held < a) (has : a < s) (hsr : s < r)
  (whitehead : HomologicalWhiteheadAtPoint.{u})
  (bundle : ContractibleSpace (poleOpen p) → MarkedEnd.PunctureTangentTrivialization I p)

#print HomologicalWhiteheadAtPoint
#check T.existsFrame_of_clutchSpinDegrees ha has (hsr.trans_le hr₁)
  (T.existsCompactFrame_of_cw_and_bundle_suppliers sphereType hr₀ hr₁
    (T.held_pos.trans (ha.trans has)).le hsr
    (T.poleOpen_hasCWHomotopyType sphereType) whitehead bundle).choose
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
