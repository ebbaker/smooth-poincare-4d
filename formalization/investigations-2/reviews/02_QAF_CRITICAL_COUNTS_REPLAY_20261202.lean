import SmoothPoincare.QAF.ContactCutFromCriticalCounts

/-! # Critical-count filling on the original first radial row

Prepared for Edward B. Baker III with OpenAI Codex assistance on 2 December
2026 (America/New_York). E13-R, checkout `d0e3292c` and the working E13
critical-count modules. Actual serving model and effort unavailable. Lean
`v4.35.0-rc3`, mathlib `c55e6e78`, DifferentialGeometry `788efe97`.

The proof applies the public theorem to the original mark and the canonical
Spin-c label. Its source and target contact cycles come from their separate
cone counts. The finite moduli sets and boundary identities, the sphere
coordinates and unit computation, overtwisted vanishing and tight-sphere
isotopy remain explicit hypotheses.
-/

noncomputable section

open CategoryTheory Limits DifferentialGeometry DifferentialGeometry.Topology Manifold Set TopologicalSpace
open DifferentialGeometry.Topology.SingularPair SmoothPoincare.MasterTwo SmoothPoincare.QAF.SecondPuncture
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF.CriticalCountsReplay

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [CompactSpace M] [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}
  {A : DifferentialForm I (twicePunctured p q) 1}

local notation "Hᶻ" => singularHomology integerCoefficients (TopCat.of M)
local notation "a₀" => (![1, 0, 0] : Fin 3 → ℝ)

variable (C : OutwardContactCut T D A)
  (O : NegativeMonopoleEnd (contactOuterGerm T (![1, 0, 0] : Fin 3 → ℝ)))
  (N : NegativeMonopoleEnd C.innerGerm)
  (SO : O.SphereCoordinates) (SN : N.SphereCoordinates)
  {σ : Type*}
  [torsor : AddTorsor (integralSingularCohomology 2 (contactCobordismRegion T D)) σ] (sω : σ)
  (moduli : σ → MonopoleModuliBlocks O.critical N.critical 0)

local notation "counts" => MonopoleModuliBlocks.turnedCounts O N SO SN (contactCobordismRegion T D) sω (moduli sω)
variable (hc : ReversedMonopoleTrajectoryCounts.ChainIdentities
  (MonopoleModuliBlocks.turnedCounts O N SO SN (contactCobordismRegion T D) sω (moduli sω)))
local notation "W" => ReversedMonopoleOperators.ofTrajectoryCounts counts hc

include torsor hc

set_option maxHeartbeats 300000 in
/-- Use one witness to recover the two literal one-form restrictions and the
original fixed-end curvature, together with the inner contact conclusions. -/
theorem firstRowCriticalFilling
    (h₀ : Hᶻ 0 ≅ integerCoefficients) (hvanish : ∀ k, k ≠ 0 → k ≠ 4 → IsZero (Hᶻ k))
    (h₄ : Hᶻ 4 ≅ integerCoefficients)
    (scalar : ∀ x, SN.coordinates (ShortComplex.homologyMap (W).barMap x) =
      (W).multiplier * SO.coordinates x)
    (degreeZero : ∀ n, sphereBarDegree n ≠ 0 → (W).multiplier.coeff n = 0)
    (reducible : FintypeCat.{0}) (unitCoeff : (W).multiplier.coeff 0 = (Nat.card reducible : ZMod 2))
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
        T.endPrimitive.exteriorDerivative) :
    N.checkComplex.homologyπ N.contactCycle ≠ 0 ∧
      ¬ HasOvertwistedRimDisk C.boundaryContactForm ∧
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
        (radial T a₀).exteriorDerivative := by
    simpa only [hr] using hcurv
  have application := existsRelativeFilling_of_criticalModuli C a₀ O N SO SN
    (σ := σ) sω sω moduli hc
    h₀ hvanish h₄ scalar degreeZero reducible unitCoeff point
    standard G overtwistedVanishing tightSphere hD hDX hclear hA hradial
    (CompatibleContactEnd.firstRow T)
  obtain ⟨_, hn, ht, B, hfilling, hend⟩ := application
  obtain ⟨U, hUV, hfront, htrace⟩ := hfilling.collar_eq
  exact ⟨hn, ht, B, U, hUV, hfilling.positive, hfilling.exterior_eq, hfront, htrace,
    by simpa only [hr] using hend⟩

#print axioms firstRowCriticalFilling
#print axioms existsRelativeFilling_of_criticalModuli
#print axioms negativeMonopoleCompletionEquiv
#print axioms IsolatedMonopoleCounts.operator_coeff
#print axioms NegativeMonopoleEnd.contactCycle_coefficients
#print axioms NegativeMonopoleEnd.checkCoefficient_injective
#print axioms CriticalContactConeData.toContactConeCounts
#print axioms ContactBoundaryIsotopy.toExtendedContactParametrization

end SmoothPoincare.QAF.CriticalCountsReplay
