import SmoothPoincare.QAF.StrongContactCobordism
import SmoothPoincare.QAF.ContactCobordismHomology
import SmoothPoincare.QAF.MonopoleTrajectoryOperators

/-! # Application on the original strong contact cut

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026
(America/New_York), checkout `da84286b` with the E13 strong-cobordism modules.
Actual serving model and effort are unavailable. Lean v4.35.0-rc3, mathlib
`c55e6e78`, and DifferentialGeometry `788efe97`.

The replay constructs the exact signed region on the original marked cut and
applies the integral homology theorem to both actual inclusions. The application
uses the Spin-c torsor for the actual integral H² and the first prescribed
radial row. The completed trajectory counts and their compactification
identities, the endpoint cycles and sphere models, the grading and rank-zero
normalization, the geometric cone-count record, and the extending contact
parametrization remain inputs. Echeverria (arXiv:1808.06564v2), §5
(28)–(33) gives the stretching parity at each generator. Theorem 46 and
§6 (53) match the large-dilation counts to the inner contact cycle. The
one-parameter continuation boundary corresponding to (54) gives the
remaining comparison used to obtain (52).
-/

noncomputable section

open CategoryTheory Limits DifferentialGeometry DifferentialGeometry.Topology Manifold Set TopologicalSpace
open DifferentialGeometry.Topology.SingularPair SmoothPoincare.MasterTwo SmoothPoincare.QAF.SecondPuncture
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF.StrongCobordismReplay

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}
  {A : DifferentialForm I (twicePunctured p q) 1}

local notation "K" => contactCobordismRegion T D
local notation "Hᶻ" => singularHomology integerCoefficients (TopCat.of M)
local notation "Hᴷ" => singularHomology integerCoefficients (TopCat.of K)
local notation "a₀" => (![1, 0, 0] : Fin 3 → ℝ)

/-- The same marked subset carries the smooth boundary atlas, opposite
Liouville signs, the positive exact curvature, and the two homology maps. -/
theorem geometryAndHomology
    (C : OutwardContactCut T D A) (a : Fin 3 → ℝ)
    (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hclear : T.neighborhood ≤ exterior p D hD) (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE
      (hclear.trans (exterior_le_twice hD C.givenBall.center_mem_interior)) A.exteriorDerivative =
        (radial T a).exteriorDerivative)
    (h₀ : Hᶻ 0 ≅ integerCoefficients)
    (hvanish : ∀ k, k ≠ 0 → k ≠ 4 → IsZero (Hᶻ k))
    (h₄ : Hᶻ 4 ≅ integerCoefficients) :
    ∃ B : ExactContactCobordism C a C.givenBall.center_mem_interior,
      IsCompact K ∧
      (letI := B.atlas.toChartedSpace
       ∀ x : K, (𝓡∂ 4).IsBoundaryPoint x ↔
         x.val ∈ frontier D ∪ (contactOuterGerm T a).sphere) ∧
      (∀ x : C.collar, x.val ∈ frontier D →
        (show ℝ from mfderiv I 𝓘(ℝ, ℝ) C.innerLevel x (C.liouville x)) < 0) ∧
      (∀ x : T.neighborhood, x.val ∈ (contactOuterGerm T a).sphere →
        0 < (show ℝ from mfderiv I 𝓘(ℝ, ℝ) T.outerLevel x (T.outerLiouville x))) ∧
      (letI := B.atlas.toChartedSpace
       letI := B.atlas.isManifold
       let F := contactRegionCurvature B.atlas C.givenBall.center_mem_interior A
       ∀ x : K, (F.wedge F) x ≠ 0) ∧
      (letI := B.atlas.toChartedSpace
       letI := B.atlas.isManifold
       let U := DifferentialGeometry.Manifold.intrinsicInterior (𝓡∂ 4) ∞ (by simp) (M := K)
       let j : U → K := Subtype.val
       let hj : ContMDiff (𝓡∂ 4) (𝓡∂ 4) ∞ j := contMDiff_subtype_val
       ((contactRegionPrimitive B.atlas C.givenBall.center_mem_interior A).pullback j hj).exteriorDerivative =
         (contactRegionCurvature B.atlas C.givenBall.center_mem_interior A).pullback j hj) ∧
      (∀ k : ℕ,
        IsIso (singularHomologyMap integerCoefficients (contactInnerInclusion C.givenBall) k) ∧
        IsIso (singularHomologyMap integerCoefficients (contactOuterInclusion C.givenBall a) k)) ∧
      Nonempty (Hᴷ 0 ≅ integerCoefficients) ∧ Nonempty (Hᴷ 3 ≅ integerCoefficients) ∧
      (∀ k, k ≠ 0 → k ≠ 3 → IsZero (Hᴷ k)) ∧ Subsingleton (integralSingularCohomology 2 K) := by
  let hq := C.givenBall.center_mem_interior
  obtain ⟨B⟩ := exists_exactContactCobordism C a hD hDX hq hclear hA hcurv
  obtain ⟨hzero, hthree, hrest⟩ := contactCobordism_integralHomology C.givenBall a h₀ hvanish h₄
  exact ⟨B, B.compact, B.boundary, B.inner.sign, B.outer.sign,
    contactRegionCurvatureSquare_ne B.atlas hq A hA, contactRegionCurvature_interior B.atlas hq A,
    contactCobordism_homologyIso_of_integralHomologySphere C.givenBall a h₀ hvanish h₄,
    hzero, hthree, hrest, contactCobordism_cohomologyTwo C.givenBall a h₀ hvanish h₄⟩

/-- Transport the supplied trajectory label to the symplectic class on the
actual cobordism, recover the independently supplied inner cycle, and fill the
same ball with the first radial row and the original gauge on the exterior. -/
theorem canonicalTrajectoryFilling
    (C : OutwardContactCut T D A)
    (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hclear : T.neighborhood ≤ exterior p D hD) (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE
      (hclear.trans (exterior_le_twice hD C.givenBall.center_mem_interior)) A.exteriorDerivative =
        T.endPrimitive.exteriorDerivative)
    (h₀ : Hᶻ 0 ≅ integerCoefficients)
    (hvanish : ∀ k, k ≠ 0 → k ≠ 4 → IsZero (Hᶻ k))
    (h₄ : Hᶻ 4 ≅ integerCoefficients)
    (O : MonopoleSphereChains (contactOuterGerm T a₀)) (N : MonopoleSphereChains C.innerGerm)
    (EO : MonopoleEndTrajectoryModel O) (EN : MonopoleEndTrajectoryModel N)
    {σ : Type*} [AddTorsor (integralSingularCohomology 2 K) σ] (s sω : σ)
    (counts : ReversedMonopoleTrajectoryCounts K s EO EN) (hc : counts.ChainIdentities)
    (scalar : ∀ x,
      N.coordinates
        (ShortComplex.homologyMap (ReversedMonopoleOperators.ofTrajectoryCounts counts hc).barMap x) =
        (ReversedMonopoleOperators.ofTrajectoryCounts counts hc).multiplier * O.coordinates x)
    (degreeZero : ∀ n, sphereBarDegree n ≠ 0 →
      (ReversedMonopoleOperators.ofTrajectoryCounts counts hc).multiplier.coeff n = 0)
    (unitCount : (ReversedMonopoleOperators.ofTrajectoryCounts counts hc).multiplier.coeff 0 = 1)
    (standard : O.checkComplex.homologyπ O.contactCycle ≠ 0)
    (G : ContactConeCounts N
      (ShortComplex.cyclesMap (ReversedMonopoleOperators.ofTrajectoryCounts counts hc).checkMap
        O.contactCycle))
    (extend : N.checkComplex.homologyπ N.contactCycle ≠ 0 →
      Nonempty (ExtendedContactParametrization C T)) :
    Nonempty (ExactContactCobordism C a₀ C.givenBall.center_mem_interior) ∧
    s = sω ∧ N.checkComplex.homologyπ N.contactCycle ≠ 0 ∧
    ∃ (B : DifferentialForm I (poleOpen p) 1) (U : Opens M) (hUV : U ≤ twicePunctured p q),
      PositivePrimitive T B ∧
      restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left) B =
        restrictSmoothFormOfLE (exterior_le_twice hD C.givenBall.center_mem_interior) A ∧
      frontier D ⊆ (U : Set M) ∧
      restrictSmoothFormOfLE (hUV.trans inf_le_left) B = restrictSmoothFormOfLE hUV A ∧
      restrictSmoothFormOfLE (hclear.trans inf_le_left) B.exteriorDerivative =
        T.endPrimitive.exteriorDerivative := by
  have hr := firstRadial_eq_endPrimitive T
  have hradial : restrictSmoothFormOfLE
      (hclear.trans (exterior_le_twice hD C.givenBall.center_mem_interior)) A.exteriorDerivative =
        (radial T a₀).exteriorDerivative := by simpa only [hr] using hcurv
  obtain ⟨regionGeometry, _⟩ := geometryAndHomology C a₀ hD hDX hclear hA hradial h₀ hvanish h₄
  have hs := contactCobordism_spinC_eq C.givenBall a₀ h₀ hvanish h₄ s sω
  subst s
  let F := OutwardCutFloerReadback.ofTrajectoryCounts C a₀ O N EO EN sω counts hc
    scalar degreeZero unitCount standard G.mixed G.stretchingChain G.stretching G.cone_comparison
  let hq := C.givenBall.center_mem_interior
  obtain ⟨B, hb, hend⟩ := existsRelativeFilling_of_outwardContactCut
    T D hD hDX hq hclear a₀ A hA hradial C F
    (CompatibleContactEnd.firstRow T) (fun h => extend h)
  obtain ⟨U, hUV, hfront, htrace⟩ := hb.collar_eq
  exact ⟨⟨regionGeometry⟩, rfl, F.inner_nonzero, B, U, hUV, hb.positive, hb.exterior_eq, hfront, htrace,
    by simpa only [hr] using hend⟩

#print axioms geometryAndHomology
#print axioms canonicalTrajectoryFilling
#print axioms contactRegionCurvature_interior
#print axioms contactCobordism_spinC_eq
#print axioms ReversedMonopoleOperators.ofTrajectoryCounts_projection_boundary
#print axioms OutwardCutFloerReadback.ofTrajectoryCounts
#print axioms ContactConeCounts.stretching
#print axioms ContactConeCounts.cone_comparison

end SmoothPoincare.QAF.StrongCobordismReplay
