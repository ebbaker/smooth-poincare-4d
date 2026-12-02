import SmoothPoincare.QAF.MarkedCompactSide
import Mathlib.Topology.CWComplex.Classical.Basic

/-! # Contractibility on the marked compact side and open puncture

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Bounded component A at input 5c5ede04. Actual serving metadata unavailable.
The CW model and the homological Whitehead implication are supplied as hypotheses.
-/

open CategoryTheory DifferentialGeometry.Topology Metric Set Topology
open SmoothPoincare.MasterTwo
open scoped ContDiff ContinuousMap Manifold

namespace SmoothPoincare.QAF

universe u

/-- A homotopy model with a Hausdorff classical CW structure on its entire carrier. -/
def HasCWHomotopyType (X : TopCat.{u}) : Prop :=
  ∃ Y : TopCat.{u}, T2Space Y ∧ Nonempty (CWComplex (univ : Set Y)) ∧ Nonempty (X ≃ₕ Y)

/-- The map to a point induces an isomorphism in every integral singular homology degree.
The lifted point type keeps both homology objects in the same universe. -/
def IntegralHomologyEquivToPoint (Y : TopCat.{u}) : Prop :=
  ∀ n : ℕ, IsIso (SingularPair.singularHomologyMap SingularPair.integerCoefficients
    (TopCat.ofHom (ContinuousMap.const Y (PUnit.unit : PUnit.{u+1}))) n)

/-- The specialization of homological Whitehead (Hatcher, Corollary 4.33) to the map
from a simply connected Hausdorff CW complex to a point. -/
def HomologicalWhiteheadAtPoint : Prop :=
  ∀ (Y : TopCat.{u}) [T2Space Y] [CWComplex (univ : Set Y)] [SimplyConnectedSpace Y],
    IntegralHomologyEquivToPoint Y → ContractibleSpace Y

/-- A nonempty acyclic space has the integral homology of the point via its actual point map. -/
theorem integralHomologyEquivToPoint_of_acyclic (Y : TopCat.{u}) [Nonempty Y]
    (h : SingularPair.acyclic SingularPair.integerCoefficients Y) :
    IntegralHomologyEquivToPoint Y := by
  let R := SingularPair.integerCoefficients.{u}
  let point := TopCat.of PUnit.{u+1}
  let f : Y ⟶ point := TopCat.ofHom (ContinuousMap.const Y PUnit.unit)
  intro n
  change IsIso (SingularPair.singularHomologyMap R f n)
  cases n with
  | zero =>
    let := SingularPair.isIso_ε_of_isZero_reducedHomologyZero R Y h.2
    let : IsIso (SingularPair.ε R point) := SingularPair.isIso_ε_of_contractible R _
    have hcomp : IsIso (SingularPair.singularHomologyMap R f 0 ≫ SingularPair.ε R point) := by
      rw [SingularPair.ε_natural]
      infer_instance
    exact IsIso.of_isIso_comp_right _ (SingularPair.ε R point)
  | succ n =>
    exact SingularPair.isIso_of_isZero_src_tgt (h.1 (n + 1) (Nat.succ_pos n))
      (SingularPair.isZero_of_contractible R PUnit.{u+1} (n + 1) (Nat.succ_ne_zero n)) _

namespace MarkedEnd

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M]
  [T2Space M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [IsManifold I ∞ M] [I.Boundaryless] {p : M} (T : MarkedEnd I p)

/-- Transport the checked compact-side topology through its actual inclusion into the
puncture and the supplied homotopy equivalence of the puncture with a model. -/
theorem compactSide_inclusion_and_model_acyclic [CompactSpace M]
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer)
    {Y : TopCat.{u}} (modelEquiv : (poleOpen p) ≃ₕ Y) :
    ∃ inclusion : T.compactSide r ≃ₕ poleOpen p,
      (∀ x : T.compactSide r, (inclusion x : M) = x) ∧ SimplyConnectedSpace Y ∧
      SingularPair.acyclic SingularPair.integerCoefficients Y := by
  obtain ⟨_, _, ⟨inclusion, hinclusion⟩, hsc, hac⟩ :=
    T.compactSide_inclusion_and_homology sphereType hheld hr
  let toCompact := modelEquiv.symm.trans inclusion.symm
  let := hsc
  exact ⟨inclusion, hinclusion, toCompact.simplyConnectedSpace,
    SingularPair.acyclic.of_homotopyEquiv _ toCompact hac⟩

/-- Given a CW model for the original puncture and the specialized homological
Whitehead theorem, both the original compact side and open puncture are contractible. -/
theorem compactSide_and_poleOpen_contractible [CompactSpace M]
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    {r : ℝ} (hheld : T.held < r) (hr : r ≤ T.outer)
    (cwModel : HasCWHomotopyType (TopCat.of (poleOpen p)))
    (whitehead : HomologicalWhiteheadAtPoint.{u}) :
    ContractibleSpace (T.compactSide r) ∧ ContractibleSpace (poleOpen p) := by
  obtain ⟨Y, hT2, ⟨hCW⟩, ⟨modelEquiv⟩⟩ := cwModel
  obtain ⟨inclusion, _, hsc, hac⟩ :=
    T.compactSide_inclusion_and_model_acyclic sphereType hheld hr modelEquiv
  let := hT2
  let := hCW
  let := hsc
  let := whitehead Y (integralHomologyEquivToPoint_of_acyclic Y hac)
  let := modelEquiv.contractibleSpace
  exact ⟨inclusion.contractibleSpace, inferInstance⟩

end MarkedEnd
end SmoothPoincare.QAF
