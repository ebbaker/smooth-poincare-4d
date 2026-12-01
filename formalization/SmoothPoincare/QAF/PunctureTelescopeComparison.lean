import SmoothPoincare.QAF.HomotopicTelescopes
import SmoothPoincare.QAF.PunctureTelescope

/-! # Changing the attaching map on the cubical carrier of the marked puncture

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Input `87c61261`. Selected lead GPT-6.2 Astra/ultra; independent serving
metadata unavailable. Hatcher, *Algebraic Topology*, proof of Proposition
A.11, property (1), p. 528. Both level maps retain all original labels.
-/

open Set Metric Topology SmoothPoincare.MasterTwo
open DifferentialGeometry.Topology.PiecewiseLinear
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

namespace MappingTelescope

variable {P : Type*} [TopologicalSpace P] [LocallyCompactSpace P]

/-- A homotopy of attaching maps gives an equivalence whose two maps act
as the identity on the labels of every bottom face. -/
theorem exists_equiv_preserving_levels {d g : C(P, P)} (h : d.Homotopic g) :
    ∃ e : MappingTelescope d ≃ₕ MappingTelescope g,
      (∀ n, e.toFun.comp (level d n) = level g n) ∧
      (∀ n, e.invFun.comp (level g n) = level d n) := by
  obtain ⟨H⟩ := h
  let p : Path d g := ⟨H.toContinuousMap.curry,
    ContinuousMap.ext (fun x => H.apply_zero x), ContinuousMap.ext (fun x => H.apply_one x)⟩
  exact ⟨homotopyEquivOfPath p, comparison_level p, comparison_level p.symm⟩

end MappingTelescope

open MappingTelescope

universe u

/-- A small Hausdorff CW model for one representative's telescope can be
used at the universe of the original space. The representative may be chosen
after the original attaching map and its carrier have been fixed. -/
theorem hasCWHomotopyType_of_telescopeRepresentative (X : TopCat.{u})
    {P : Type} [TopologicalSpace P] [LocallyCompactSpace P]
    {d g : C(P, P)} (j : X ≃ₕ MappingTelescope d) (h : d.Homotopic g)
    (hg : HasCWHomotopyType (TopCat.of (MappingTelescope g))) : HasCWHomotopyType X := by
  obtain ⟨e, _, _⟩ := exists_equiv_preserving_levels h
  obtain ⟨Y, sep, ⟨cells⟩, ⟨k⟩⟩ := hg
  let := sep
  let := cells
  exact hasCWHomotopyType_of_small_model X Y ((j.trans e).trans k)

namespace MarkedEnd

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- Fix the split retract of the actual marked compact side before choosing
the error bound. Every positive tolerance then admits an approximant on that
carrier. Its telescope equivalence with the open puncture carries the copy
of the compact side on each labelled level back to the original inclusion. -/
theorem poleOpen_piecewiseAffineTelescope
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
        ∀ ε : ℝ, 0 < ε →
          ∃ (g : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes))
            (φ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)),
            IsPiecewiseAffineOn φ (cubicalCarrier mesh cubes) ∧
            (∀ x : cubicalCarrier mesh cubes, (g x : EuclideanSpace ℝ (Fin n)) = φ x) ∧
            (∀ x, dist (g x) (d x) < ε) ∧ d.Homotopic g ∧ T2Space (MappingTelescope g) ∧
            ∃ e : MappingTelescope d ≃ₕ MappingTelescope g,
              (∀ l, e.toFun.comp (level d l) = level g l) ∧
              (∀ l, e.invFun.comp (level g l) = level d l) ∧
              ∀ l, ((j.trans e).invFun.comp (level g l)).comp i = inc.toFun := by
  obtain ⟨n, mesh, cubes, inc, i, b, R, hm, hc, hinc, hbi, hR, split, idem⟩ :=
    T.compactSide_cubical_strict_retract sphereType hheld hr
  let : CompactSpace (cubicalCarrier mesh cubes) := isCompact_iff_compactSpace.mp hc
  let d := i.comp (R.comp b)
  let j := inc.symm.trans (splitHomotopyEquiv i (R.comp b) split).symm
  have hj (l : ℕ) : (j.invFun.comp (level d l)).comp i = inc.toFun := by
    apply ContinuousMap.ext
    intro x
    change inc (((R.comp b).comp i) x) = inc x
    rw [split]
    rfl
  refine ⟨n, mesh, cubes, inc, i, b, R, hm, hinc, hbi, hR, split, idem, t2Space d, j, hj, ?_⟩
  intro ε hε
  obtain ⟨g, φ, haff, hφ, hdist, h⟩ := exists_piecewiseAffine_cubical_selfmap_homotopic d hε
  obtain ⟨e, ef, er⟩ := exists_equiv_preserving_levels h
  refine ⟨g, φ, haff, hφ, hdist, h, t2Space g, e, ef, er, ?_⟩
  intro l
  change (j.invFun.comp (e.invFun.comp (level g l))).comp i = inc.toFun
  rw [er, hj]

end MarkedEnd
end SmoothPoincare.QAF
