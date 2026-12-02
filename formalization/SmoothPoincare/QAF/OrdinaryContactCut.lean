import SmoothPoincare.QAF.ContactCutHopfChart
import SmoothPoincare.QAF.ContactCutEndRestore
import SmoothPoincare.QAF.ContactSphereFloer

/-! # The outward contact cut on the given ordinary ball

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
M2F-02-E13 under B02, QAF-F-E06 contact branch, checkout `44c03691`.
The cut, marked radial sphere, reversed Floer comparison and extending
boundary parametrization use the supplied data. The application uses QAF
§8.3, owner 10's exact Hopf trace, and the single E05 end gauge.
-/

noncomputable section

open DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

open SecondPuncture

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

/-- An ambient one-form near a specified physical contact boundary. -/
structure ContactBoundaryGerm (I : ModelWithCorners ℝ PoleModel H) (M : Type*)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] where
  sphere : Set M
  collar : Opens M
  sphere_in : sphere ⊆ (collar : Set M)
  alpha : DifferentialForm I collar 1

/-- Liouville data on the given ball, tested against the actual exterior curvature. -/
structure OutwardContactCut (T : MarkedEnd I p) (D : Set M)
    (A : DifferentialForm I (twicePunctured p q) 1) where
  givenBall : ContactBallChart T q D
  collar : Opens M
  collar_in : collar ≤ twicePunctured p q
  rim_in : frontier D ⊆ (collar : Set M)
  level : C^∞⟮I, collar; ℝ⟯
  inside : ∀ x : collar, x.val ∈ D ↔ level x ≤ 0
  rim : ∀ x : collar, x.val ∈ frontier D ↔ level x = 0
  liouville : ContMDiffSection I PoleModel ∞ (TangentSpace I : collar → Type _)
  alpha : DifferentialForm I collar 1
  contraction : ∀ (x : collar) (w : TangentSpace I x), alpha x ![w] =
    (restrictSmoothFormOfLE collar_in A.exteriorDerivative) x ![liouville x, w]
  curvature : alpha.exteriorDerivative = restrictSmoothFormOfLE collar_in A.exteriorDerivative
  outward : ∀ x : collar, x.val ∈ frontier D →
    0 < (show ℝ from mfderiv I 𝓘(ℝ, ℝ) level x (liouville x))

namespace OutwardContactCut

variable {T : MarkedEnd I p} {D : Set M} {A : DifferentialForm I (twicePunctured p q) 1}
  (C : OutwardContactCut T D A)

/-- The same field points inward against the defining covector for the complement. -/
theorem concave_sign (x : C.collar) (hx : x.val ∈ frontier D) :
    -(show ℝ from mfderiv I 𝓘(ℝ, ℝ) C.level x (C.liouville x)) < 0 :=
  neg_neg_of_pos (C.outward x hx)

def innerGerm : ContactBoundaryGerm I M := ⟨frontier D, C.collar, C.rim_in, C.alpha⟩

end OutwardContactCut

/-- The outer sphere lies strictly inside the held end in compactifying coordinates. -/
def contactOuterGerm (T : MarkedEnd I p) (a : Fin 3 → ℝ) : ContactBoundaryGerm I M where
  sphere := {x | x ∈ T.neighborhood ∧ ‖T.poleChart.chart x‖ = T.held / 2}
  collar := T.neighborhood
  sphere_in := fun _ hx => hx.1
  alpha := radial T a

/-- Underlying region between the given cut and the outer sphere. -/
def contactCobordismRegion (T : MarkedEnd I p) (D : Set M) : Set M :=
  (interior D ∪ T.poleChart.chart.symm '' ball 0 (T.held / 2))ᶜ

/-- Floer groups of the negative of one named boundary, in the common sphere grading. -/
structure ContactSphereModel (Y : ContactBoundaryGerm I M) where
  Bar : Type
  Contact : Type
  [barGroup : AddCommGroup Bar]
  [barModule : Module (ZMod 2) Bar]
  [contactGroup : AddCommGroup Contact]
  [contactModule : Module (ZMod 2) Contact]
  tower : SphereContactTower Bar Contact
  contactClass : Contact

attribute [instance] ContactSphereModel.barGroup ContactSphereModel.barModule
  ContactSphereModel.contactGroup ContactSphereModel.contactModule

/-- Comparison assigned to the named region, from negative outer to negative inner.
The realization of these data by monopole Floer theory is an external input. -/
structure ReversedSphereComparison (region : Set M) {Y₁ Y₂ : ContactBoundaryGerm I M}
    (outer : ContactSphereModel Y₁) (inner : ContactSphereModel Y₂)
    extends SphereContactCobordism outer.tower inner.tower

/-- Readback at the actual ends with the canonical Spin-c map on the given cobordism. -/
structure OutwardCutFloerReadback {T : MarkedEnd I p} {D : Set M}
    {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A)
    (a : Fin 3 → ℝ) where
  outer : ContactSphereModel (contactOuterGerm T a)
  inner : ContactSphereModel C.innerGerm
  turned : ReversedSphereComparison (contactCobordismRegion T D) outer inner
  standard_nonzero : outer.contactClass ≠ 0
  naturality : turned.contactMap outer.contactClass = inner.contactClass

theorem OutwardCutFloerReadback.inner_nonzero {T : MarkedEnd I p} {D : Set M}
    {A : DifferentialForm I (twicePunctured p q) 1} {C : OutwardContactCut T D A}
    {a : Fin 3 → ℝ} (F : OutwardCutFloerReadback C a) : F.inner.contactClass ≠ 0 :=
  F.turned.toSphereContactCobordism.innerContact_ne_zero F.standard_nonzero F.naturality

/-- A cooriented boundary parametrization extended through D with center q. -/
structure ExtendedContactParametrization {T : MarkedEnd I p} {D : Set M}
    {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A)
    (model : MarkedEnd I p) where
  chart : ContactBallChart model q D
  profile : RoundLink → ℝ
  smooth : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ profile
  positive : ∀ n, 0 < profile n
  pullback : let h := fun n => C.rim_in (chart.range_rimMap_eq_frontier ▸ Set.mem_range_self n)
    C.alpha.pullback (chart.rimMapOn C.collar h) (chart.rimMapOn_smooth h) =
      hopfProfile profile smooth

/-- Relative scalar filling from the outward cut, given the geometric Floer readback
and the tight-sphere parametrization through the same ball. The result restores
the original primitive on both retained opens and the original end curvature. -/
theorem existsRelativeFilling_of_outwardContactCut
    (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hq : q ∈ interior D) (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin 3 → ℝ) (A : DifferentialForm I (twicePunctured p q) 1)
    (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      A.exteriorDerivative = (radial T a).exteriorDerivative)
    (C : OutwardContactCut T D A) (F : OutwardCutFloerReadback C a)
    (adapt : CompatibleContactEnd T a)
    (extend : F.inner.contactClass ≠ 0 → Nonempty (ExtendedContactParametrization C adapt.model)) :
    ∃ B, ContactCutFilling T D hD hq A B ∧
      restrictSmoothFormOfLE (hclear.trans inf_le_left) B.exteriorDerivative =
        (radial T a).exteriorDerivative := by
  obtain ⟨P⟩ := extend F.inner_nonzero
  apply exists_restoredContactFilling_of_markedSupplier T D hD hDX hq hclear a A hA hcurv adapt
  intro E hE
  have hrim (n : RoundLink) : (P.chart.rimMap n).val ∈ C.collar :=
    C.rim_in (P.chart.range_rimMap_eq_frontier ▸ Set.mem_range_self n)
  obtain ⟨B, G, hGV, hfront, hG, hout⟩ := P.chart.exists_positiveFilling_of_contactRim E
    C.collar_in hrim C.alpha (by rw [hE, C.curvature]) P.profile P.smooth P.positive P.pullback
  refine ⟨B.form, ⟨?_, ?_, G, hGV, hfront, hG⟩⟩
  · intro x v hv
    exact B.positive x v (by rwa [adapt.volume_eq])
  · exact restrict_eq_of_contactCut_exteriorAgreement hout (exterior_le_twice hD hq)
      (fun _ hx => hx.2)

end SmoothPoincare.QAF
