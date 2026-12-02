import SmoothPoincare.QAF.MonopoleCriticalCone
import SmoothPoincare.QAF.ContactBallReparametrization
import SmoothPoincare.QAF.ContactCobordismHomology
import DifferentialGeometry.Topology.Manifold.ClosedBall.Charts

/-! # From critical-point counts to a relative filling of the original ball

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026,
checkout d0e3292c and the working E13 count and parametrization modules.
Actual serving model and effort unavailable. The monopole solution spaces,
their regular compactifications, KM's sphere and reducible computations,
Echeverria's vanishing for an overtwisted contact structure, and the
Eliashberg–Gray boundary isotopy enter as explicit hypotheses.
-/

noncomputable section

open CategoryTheory Limits DifferentialGeometry DifferentialGeometry.Topology Manifold Set TopologicalSpace
open DifferentialGeometry.Topology.SingularPair SmoothPoincare.MasterTwo SmoothPoincare.QAF.SecondPuncture
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝔽" => ZMod 2
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
attribute [local instance] Handle.closedCellChartedSpaceSucc Handle.closedCellIsManifold
set_option backward.isDefEq.respectTransparency false

/-- The tangent-plane definition of an overtwisted disk, in the original
positive chart of the contact rim. Both tangent directions of the embedded
disk belong to the contact plane at every boundary point. -/
def HasOvertwistedRimDisk (β : DifferentialForm 𝓘₃ RoundLink 1) : Prop :=
  ∃ f : ClosedCell 2 → RoundLink, IsSmoothEmbedding (𝓡∂ 2) 𝓘₃ ∞ f ∧
    ∀ x : ClosedCell 2, ‖x.val‖ = 1 → ∀ v : TangentSpace (𝓡∂ 2) x,
      β (f x) ![mfderiv (𝓡∂ 2) 𝓘₃ f x v] = 0

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M] [CompactSpace M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}
  {A : DifferentialForm I (twicePunctured p q) 1}
  (C : OutwardContactCut T D A) (a : Fin 3 → ℝ)

local notation "K" => contactCobordismRegion T D
local notation "Hᶻ" => singularHomology integerCoefficients (TopCat.of M)

variable (O : NegativeMonopoleEnd (contactOuterGerm T a)) (N : NegativeMonopoleEnd C.innerGerm)
  (SO : O.SphereCoordinates) (SN : N.SphereCoordinates)
  {σ : Type*} [AddTorsor (integralSingularCohomology 2 (contactCobordismRegion T D)) σ] (s sω : σ)
  (moduli : σ → MonopoleModuliBlocks O.critical N.critical 0)

local notation "counts" => MonopoleModuliBlocks.turnedCounts O N SO SN (contactCobordismRegion T D) s (moduli s)
variable (hc : ReversedMonopoleTrajectoryCounts.ChainIdentities
  (MonopoleModuliBlocks.turnedCounts O N SO SN (contactCobordismRegion T D) s (moduli s)))
local notation "W" => ReversedMonopoleOperators.ofTrajectoryCounts counts hc

/-- On the checked integral-homology cobordism the counted summand is the
symplectic one. The rank-zero computation uses the isolated reducible in
absolute unit coordinates. The geometric compactifications compare two
independently counted contact cycles. Vanishing on overtwisted disks and
classification of the tight cooriented sphere supply the boundary isotopy.
The positive extension through D and both original one-form equalities follow. -/
theorem existsRelativeFilling_of_criticalModuli
    (h₀ : Hᶻ 0 ≅ integerCoefficients) (hvanish : ∀ k, k ≠ 0 → k ≠ 4 → IsZero (Hᶻ k))
    (h₄ : Hᶻ 4 ≅ integerCoefficients)
    (scalar : ∀ x, SN.coordinates (ShortComplex.homologyMap (W).barMap x) =
      (W).multiplier * SO.coordinates x)
    (degreeZero : ∀ n, sphereBarDegree n ≠ 0 → (W).multiplier.coeff n = 0)
    (reducible : FintypeCat.{0}) (unitCoeff : (W).multiplier.coeff 0 = (Nat.card reducible : 𝔽))
    (point : reducible ≃ Unit)
    (standard : O.checkComplex.homologyπ O.contactCycle ≠ 0)
    (G : CriticalContactConeData N (ShortComplex.cyclesMap (W).checkMap O.contactCycle))
    (overtwistedVanishing : HasOvertwistedRimDisk C.boundaryContactForm →
      N.checkComplex.homologyπ N.contactCycle = 0)
    (tightSphere : ¬ HasOvertwistedRimDisk C.boundaryContactForm → Nonempty (ContactBoundaryIsotopy C))
    (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hclear : T.neighborhood ≤ exterior p D hD) (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE
      (hclear.trans (exterior_le_twice hD C.givenBall.center_mem_interior)) A.exteriorDerivative =
        (radial T a).exteriorDerivative)
    (adapt : CompatibleContactEnd T a) :
    s = sω ∧ N.checkComplex.homologyπ N.contactCycle ≠ 0 ∧
      ¬ HasOvertwistedRimDisk C.boundaryContactForm ∧
      ∃ B, ContactCutFilling T D hD C.givenBall.center_mem_interior A B ∧
        restrictSmoothFormOfLE (hclear.trans inf_le_left) B.exteriorDerivative =
          (radial T a).exteriorDerivative := by
  have hs := contactCobordism_spinC_eq C.givenBall a h₀ hvanish h₄ s sω
  subst s
  have hunit : (ReversedMonopoleOperators.ofTrajectoryCounts
      ((moduli sω).turnedCounts O N SO SN K sω) hc).multiplier.coeff 0 = 1 := by
    rw [unitCoeff, Nat.card_congr point]
    simp
  let cone := G.toContactConeCounts SN
  let F := OutwardCutFloerReadback.ofTrajectoryCounts C a (O.sphereChains SO) (N.sphereChains SN)
    (O.trajectoryModel SO) (N.trajectoryModel SN) sω ((moduli sω).turnedCounts O N SO SN K sω)
    hc scalar degreeZero hunit standard cone.mixed cone.stretchingChain cone.stretching cone.cone_comparison
  have hn : N.checkComplex.homologyπ N.contactCycle ≠ 0 := F.inner_nonzero
  have ht : ¬ HasOvertwistedRimDisk C.boundaryContactForm := fun disk => hn (overtwistedVanishing disk)
  refine ⟨rfl, hn, ht, ?_⟩
  apply existsRelativeFilling_of_outwardContactCut T D hD hDX _ hclear a A hA hcurv C F adapt
  intro _
  obtain ⟨P⟩ := tightSphere ht
  exact ⟨P.toExtendedContactParametrization adapt⟩

end SmoothPoincare.QAF
