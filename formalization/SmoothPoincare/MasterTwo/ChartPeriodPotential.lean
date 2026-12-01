import SmoothPoincare.MasterTwo.SmoothContractionPrism
import SmoothPoincare.MasterTwo.CompactSimplexStokes
import SmoothPoincare.MasterTwo.SmoothSimplexCoordinates

/-! # Local endpoint potentials for a primitive of the compact period cochain

Prepared for Edward B. Baker III with Codex assistance, 1 December 2026, at 6945e9e.
-/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits Convexity DifferentialGeometry Set Opposite
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

private abbrev supportedInclusion (A : Set M) :
    (smoothSupportedSingularSubcomplex I M A : SSet) ⟶ (smoothSingularSubcomplex I M : SSet) :=
  SSet.Subcomplex.homOfLE inf_le_left

/-- Restricting the integral cochain to simplices in a patch depends only on the form there. -/
theorem supported_integral_eq_of_eqOn {k : ℕ} {A : Set M} (a b : DifferentialForm I M k)
    (heq : ∀ x ∈ A, a x = b x) :
    (smoothSupportedRealSingularInclusion I M A).f k ≫ integrateSmoothRealSingularChains a =
    (smoothSupportedRealSingularInclusion I M A).f k ≫ integrateSmoothRealSingularChains b := by
  apply SSet.chainComplex_hom_ext
  intro σ
  dsimp only [smoothSupportedRealSingularInclusion, smoothSupportedRealSingularChains, smoothRealSingularChains]
  erw [SSet.ι_chainComplexMap_f_assoc, SSet.ι_chainComplexMap_f_assoc,
    simplex_comp_integrateSmoothRealSingularChains, simplex_comp_integrateSmoothRealSingularChains]
  congr 2
  let τ := (supportedInclusion (I := I) A).app _ σ
  have hmem (x : Fin k → ℝ) (hx : x ∈ reducedBarycentricSimplex k) :
      smoothSingularSimplexParam τ x ∈ A := by
    unfold smoothSingularSimplexParam
    rw [dite_eq_left hx]
    exact (DifferentialGeometry.Topology.SingularPair.mem_singSub_iff (TopCat.of M) A σ.val).1
      σ.property.2 ⟨simplexPoint hx, rfl⟩
  apply congrArg ULift.up
  change smoothSingularSimplexIntegral a τ = smoothSingularSimplexIntegral b τ
  unfold smoothSingularSimplexIntegral
  apply MeasureTheory.setIntegral_congr_fun (isCompact_reducedBarycentricSimplex k).measurableSet
  intro x hx
  exact congrArg (fun u : TangentSpace I (smoothSingularSimplexParam τ x) [⋀^Fin k]→L[ℝ] ℝ => u _) (heq _ (hmem x hx))

/-- A closed additive edge cochain on a smoothly contracting patch is an actual vertex
coboundary. The primitive evaluates every supported real vertex chain. -/
theorem supported_edge_cocycle_is_vertex_coboundary {A : Set M} (hA : SmoothLocalContraction I A)
    (q : (smoothSupportedRealSingularChains I M A).X 1 ⟶ compactPeriodRealCoefficients)
    (hq : (smoothSupportedRealSingularChains I M A).d 2 1 ≫ q = 0) :
    ∃ f : (smoothSupportedRealSingularChains I M A).X 0 ⟶ compactPeriodRealCoefficients,
      (smoothSupportedRealSingularChains I M A).d 1 0 ≫ f = q := by
  let K := smoothSupportedRealSingularChains I M A
  have he : K.ExactAt 1 := (K.exactAt_iff_isZero_homology 1).mpr (hA.isZero_homology 1 (by decide))
  have hex := (K.exactAt_iff' 2 1 0 (by simp) (by simp)).mp he
  let : CategoryTheory.Injective (compactPeriodRealCoefficients.{u}) :=
    Module.injective_object_of_injective_module ℤ (ULift ℝ)
      (inj := (Module.Baer.of_divisible (ULift ℝ)).injective)
  exact ⟨hex.descToInjective q hq, hex.comp_descToInjective q hq⟩

/-- The discrepancy between an algebraic edge primitive and a smooth local primitive
is the difference of endpoint values for every supported edge chain. -/
theorem chartPeriod_endpointPotential [BoundarylessManifold I M] {A : Set M}
    (hA : SmoothLocalContraction I A) (a : DifferentialForm I M 1) (b : DifferentialForm I M 2)
    (ha : ∀ x ∈ A, a.exteriorDerivative x = b x)
    (q : (smoothRealSingularChains I M).X 1 ⟶ compactPeriodRealCoefficients)
    (hq : (smoothRealSingularChains I M).d 2 1 ≫ q = integrateSmoothRealSingularChains b) :
    ∃ f : (smoothSupportedRealSingularChains I M A).X 0 ⟶ compactPeriodRealCoefficients,
      (smoothSupportedRealSingularChains I M A).d 1 0 ≫ f =
      (smoothSupportedRealSingularInclusion I M A).f 1 ≫ (q - integrateSmoothRealSingularChains a) := by
  apply supported_edge_cocycle_is_vertex_coboundary hA
  let L := smoothSupportedRealSingularInclusion I M A
  change _ ≫ L.f 1 ≫ _ = _
  rw [← Category.assoc, ← L.comm, Category.assoc, Preadditive.comp_sub, hq,
    ← integrateSmoothRealSingularChains_stokes_one, Preadditive.comp_sub,
    supported_integral_eq_of_eqOn _ _ ha, sub_self]

private abbrev Ambient := smoothSingularSubcomplex I M
private abbrev Patch (A : Set M) := smoothSupportedSingularSubcomplex I M A

/-- Evaluate an ambient smooth edge cochain at coefficient one. -/
def edgeCochainValue (q : (smoothRealSingularChains I M).X 1 ⟶ compactPeriodRealCoefficients)
    (σ : (Ambient (I := I) (M := M) : SSet) _⦋1⦌) : ℝ :=
  (q (((smoothSingularSubcomplex I M : SSet).ιChainComplex (R := compactPeriodRealCoefficients) σ) (ULift.up 1))).down

/-- The point of the actual face omitting vertex `i`. Face zero is the terminal point. -/
def edgeFacePoint (σ : (smoothSingularSubcomplex I M : SSet) _⦋1⦌) (i : Fin 2) : M :=
  TopCat.toSSetObj₀Equiv (((smoothSingularSubcomplex I M : SSet).δ i σ).val)

private def supportedVertex {A : Set M} (x : M) (hx : x ∈ A) :
    (Patch (I := I) A : SSet) _⦋0⦌ := by
  let p : (TopCat.toSSet.obj (TopCat.of M)) _⦋0⦌ := TopCat.toSSetObj₀Equiv.symm x
  refine ⟨p, ⟨univ, fun _ => x, isOpen_univ, fun _ => mem_univ _, contMDiffOn_const,
    fun _ => rfl⟩, (Topology.SingularPair.mem_singSub_iff (TopCat.of M) A p).2 ?_⟩
  rintro _ ⟨_, rfl⟩
  exact hx

/-- The local vertex primitive determines a function on points, with its endpoint rule
on every parametrized smooth edge in the patch. Individual values may be nonsmooth. -/
theorem chartPeriod_edge_increment [BoundarylessManifold I M] {A : Set M}
    (hA : SmoothLocalContraction I A) (a : DifferentialForm I M 1) (b : DifferentialForm I M 2)
    (ha : ∀ x ∈ A, a.exteriorDerivative x = b x)
    (q : (smoothRealSingularChains I M).X 1 ⟶ compactPeriodRealCoefficients)
    (hq : (smoothRealSingularChains I M).d 2 1 ≫ q = integrateSmoothRealSingularChains b) :
    ∃ f : M → ℝ, ∀ (σ : (smoothSingularSubcomplex I M : SSet) _⦋1⦌),
      range ((TopCat.of M).toSSetObjEquiv _ σ.val) ⊆ A →
      f (edgeFacePoint σ 0) - f (edgeFacePoint σ 1) =
        edgeCochainValue q σ - smoothSingularSimplexIntegral a σ := by
  classical
  obtain ⟨P, hP⟩ := chartPeriod_endpointPotential hA a b ha q hq
  let S : SSet := Patch (I := I) A
  let R := compactPeriodRealCoefficients.{u}
  let val (v : S _⦋0⦌) := ((S.ιChainComplex v ≫ P) (ULift.up 1)).down
  let f (x : M) := if hx : x ∈ A then val (supportedVertex x hx) else 0
  refine ⟨f, fun σ hσ => ?_⟩
  let τ : S _⦋1⦌ := ⟨σ.val, σ.property,
    (Topology.SingularPair.mem_singSub_iff (TopCat.of M) A σ.val).2 hσ⟩
  have hv (i : Fin 2) : f (edgeFacePoint σ i) = val (S.δ i τ) := by
    let v := S.δ i τ
    have hvA := (Topology.SingularPair.mem_singSub_iff (TopCat.of M) A v.val).1 v.property.2
    have hpt : edgeFacePoint σ i ∈ A := hvA ⟨StdSimplex.single 0, rfl⟩
    simp only [f, dite_eq_left hpt]
    apply congrArg val
    apply Subtype.ext
    exact TopCat.toSSetObj₀Equiv.symm_apply_apply v.val
  rw [hv, hv]
  have h := congrArg (fun G => (S.ιChainComplex τ (R := R)) ≫ G) hP
  dsimp only [smoothSupportedRealSingularInclusion, smoothSupportedRealSingularChains,
    smoothRealSingularChains] at h
  erw [SSet.ιChainComplex_d_assoc, SSet.ι_chainComplexMap_f_assoc, Fin.sum_univ_two,
    Preadditive.comp_sub, simplex_comp_integrateSmoothRealSingularChains] at h
  have hx := ConcreteCategory.congr_hom h (ULift.up (1 : ℝ))
  have hh := congrArg ULift.down hx
  simp [LinearMap.mulLeft_apply, R] at hh
  exact hh

end SmoothPoincare.MasterTwo
