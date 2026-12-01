import SmoothPoincare.QAF.CompactFrameTopology
import SmoothPoincare.QAF.CubicalCells
import SmoothPoincare.QAF.PunctureNeighborhoodRetract

/-! # A finite cubical carrier dominating the original puncture

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
checkout e4ed8396. Selected lead GPT-6.2 Astra/ultra; independent serving
metadata unavailable. The round trip through the cubes restricts as specified
on the marked compact side and is homotopic to the identity on the puncture.
-/

open Set Topology Metric SmoothPoincare.MasterTwo
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

universe u v

/-- Finite-source case of Hatcher, Proposition A.11. The two carrier universes
may differ. The composite is required to be homotopic to the identity on X. -/
def FiniteCWDominationHasCWType : Prop :=
  ∀ (X : TopCat.{u}) (P : TopCat.{v}) [T2Space P] [CWComplex (univ : Set P)]
    [CWComplex.Finite (univ : Set P)] (f : C(X, P)) (g : C(P, X)),
    (g.comp f).Homotopic (ContinuousMap.id X) → HasCWHomotopyType X

namespace MarkedEnd

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- The compact-side inclusion factors exactly through a finite cubical carrier.
Precomposition with its homotopy inverse gives a domination of the actual puncture.
Only this direction of the homotopy is claimed. -/
theorem poleOpen_cubical_domination
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer) :
    ∃ (n : ℕ) (mesh : ℝ) (cubes : Finset (Fin n → ℤ))
      (inc : T.compactSide r ≃ₕ poleOpen p)
      (into : C(T.compactSide r, cubicalCarrier mesh cubes))
      (back : C(cubicalCarrier mesh cubes, poleOpen p)),
      0 < mesh ∧ IsCompact (cubicalCarrier mesh cubes) ∧
      (∀ x : T.compactSide r, (inc x : M) = x) ∧
      back.comp into = inc.toFun ∧
      (back.comp (into.comp inc.invFun)).Homotopic (ContinuousMap.id (poleOpen p)) := by
  obtain ⟨hK, _, ⟨inc, hinc⟩, _, _⟩ :=
    T.compactSide_inclusion_and_homology sphereType hheld hr
  let : CompactSpace (T.compactSide r) := isCompact_iff_compactSpace.mp hK
  obtain ⟨n, U, embed, retract, _, hleft⟩ :=
    poleOpen_exists_euclidean_neighborhood_retract (I := I) p
  let physical : C(T.compactSide r, EuclideanSpace ℝ (Fin n)) :=
    (⟨Subtype.val, continuous_subtype_val⟩ : C(U, _)).comp (embed.comp inc.toFun)
  have hU : range physical ⊆ (U : Set _) := by
    rintro _ ⟨x, rfl⟩
    exact (embed (inc x)).property
  obtain ⟨mesh, cubes, hmesh, hcompact, hinside, hout⟩ :=
    exists_finite_cubical_neighborhood (isCompact_range physical.continuous) U.isOpen hU
  let into : C(T.compactSide r, cubicalCarrier mesh cubes) :=
    ⟨fun x => ⟨physical x, interior_subset (hinside (mem_range_self x))⟩,
      physical.continuous.subtype_mk _⟩
  let toOpen : C(cubicalCarrier mesh cubes, U) :=
    ⟨fun z => ⟨z.val, hout z.property⟩, continuous_subtype_val.subtype_mk _⟩
  let back := retract.comp toOpen
  have hfactor : back.comp into = inc.toFun :=
    ContinuousMap.ext fun x => DFunLike.congr_fun hleft (inc x)
  refine ⟨n, mesh, cubes, inc, into, back, hmesh, hcompact, hinc, hfactor, ?_⟩
  change ((back.comp into).comp inc.invFun).Homotopic _
  rw [hfactor]
  exact inc.right_inv

/-- Take the actual finite-cube factorization as input to the classical CW
domination theorem. No equivalence between the puncture and the cube union is used. -/
theorem poleOpen_hasCWHomotopyType_of_finite_domination
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer)
    (upgrade : FiniteCWDominationHasCWType.{u, 0}) :
    HasCWHomotopyType (TopCat.of (poleOpen p)) := by
  obtain ⟨n, mesh, cubes, inc, into, back, hm, _, _, _, roundTrip⟩ :=
    T.poleOpen_cubical_domination sphereType hheld hr
  let P := TopCat.of (cubicalCarrier mesh cubes)
  let : CWComplex (univ : Set P) := cwComplex_cubicalCarrier hm cubes
  let : CWComplex.Finite (univ : Set P) := finite_cwComplex_cubicalCarrier hm cubes
  exact upgrade _ P (into.comp inc.invFun) back roundTrip

end MarkedEnd
end SmoothPoincare.QAF
