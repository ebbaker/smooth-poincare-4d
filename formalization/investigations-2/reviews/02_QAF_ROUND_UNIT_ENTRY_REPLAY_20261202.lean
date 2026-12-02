import SmoothPoincare.QAF.MonopoleNegativeInnerMarking
import SmoothPoincare.QAF.MonopoleRoundCobordismEntry

/-! # The round unit entry on the original turned contact cut

Prepared for Edward B. Baker III on 2 December 2026 (America/New_York) with
OpenAI Codex assistance. QAF-F-E06 / M2F-02-E13, base `a01ba9d4` and the
working inner-marking and round-entry modules. Bounded E replay. Actual
serving model and effort unavailable. Lean `v4.35.0-rc3`, mathlib `c55e6e78`,
DifferentialGeometry `788efe97`.

The stationary round equations, regular spectra, absolute grading origins,
geometric identification of the finite moduli on the ends and counted
cobordism, compactification identities, normalized sphere coordinates, and
the degree-zero nonvanishing of the bar map from KMOS Proposition 2.7 are
inputs. The nonzero homogeneous outer contact class is also an input, as in
the preceding outer replay. The independently counted inner contact cycle
and Echeverria's comparison with it are separate from the check image below.
-/

noncomputable section

open CategoryTheory DifferentialGeometry Set SmoothPoincare.MasterTwo
open SmoothPoincare.QAF.SecondPuncture TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF.RoundUnitEntryReplay

local notation "𝔽" => ZMod 2
set_option backward.isDefEq.respectTransparency false

variable {H M X : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}
  {A : DifferentialForm I (twicePunctured p q) 1}
  (C : OutwardContactCut T D A) (a : Fin 3 → ℝ)
  [NormedAddCommGroup X] [NormedSpace ℂ X]
  {RO RN : RimMonopoleEquations RoundLink X}
  (outerSpectrum : RoundRimSpectrum RO) (outerGrading : outerSpectrum.Grading)
  (innerSpectrum : RoundRimSpectrum RN) (innerGrading : innerSpectrum.Grading)
  (O : NegativeMonopoleEnd (contactOuterGerm T a)) (N : NegativeMonopoleEnd C.innerGerm)
  (hO : O.critical = roundRimCriticalPoints) (hN : N.critical = roundRimCriticalPoints)

private def markedOuterFirst : O.critical.stable 0 :=
  let e := (T.outerSphereHomeomorph a).toEquiv
  let S := outerSpectrum.reindex e
  let G := outerGrading.reindex outerSpectrum e
  hO.symm ▸ markedStableLevelEquiv S G 0 ⟨S.classAt 0, S.firstPositive, G.origin⟩

private def markedInnerFirst : N.critical.stable 0 :=
  let S := C.innerNegativeSphereSpectrum innerSpectrum
  let G := C.innerNegativeSphereGrading innerSpectrum innerGrading
  hN.symm ▸ C.innerNegativeStableLevelEquiv S G 0 ⟨S.classAt 0, S.firstPositive, G.origin⟩

private theorem stable_zero_eq_first (b : roundRimCriticalPoints.stable 0) : b = roundFirstStable := by
  apply Subtype.ext
  change b.val = 0
  have h := b.property.2
  omega

omit [I.Boundaryless] in
private theorem markedOuterFirst_check :
    (⟨0, .inr (markedOuterFirst a outerSpectrum outerGrading O hO)⟩ : O.critical.CheckGenerator) =
      MonopoleCriticalPoints.roundFirstStableCheckGenerator hO :=
  MonopoleCriticalPoints.eq_roundFirstStableCheckGenerator hO rfl

private theorem markedInnerFirst_check :
    (⟨0, .inr (markedInnerFirst C innerSpectrum innerGrading N hN)⟩ : N.critical.CheckGenerator) =
      MonopoleCriticalPoints.roundFirstStableCheckGenerator hN :=
  MonopoleCriticalPoints.eq_roundFirstStableCheckGenerator hN rfl

omit [I.Boundaryless] in
private theorem outerContactCycle_eq_first
    (nonzero : O.checkComplex.homologyπ O.contactCycle ≠ 0)
    (homogeneous : O.CheckClassInDegree 0 (O.checkComplex.homologyπ O.contactCycle)) :
    O.contactCycle = O.roundFirstStableCycle hO := by
  have coefficient := O.checkCoefficient_eq_one_of_round_class hO rfl nonzero homogeneous
  obtain ⟨z, hz, support⟩ := homogeneous
  have same : z = O.contactCycle := O.round_checkHomologyπ_injective hO hz
  subst z
  obtain ⟨z₀, hz₀, support₀⟩ := O.roundFirstStableClass_inDegreeZero hO
  have same₀ : z₀ = O.roundFirstStableCycle hO := O.round_checkHomologyπ_injective hO hz₀
  subst z₀
  apply O.checkCoefficient_injective
  funext i
  by_cases hi : i.1 = 0
  · rw [MonopoleCriticalPoints.eq_roundFirstStableCheckGenerator hO hi, coefficient,
      O.checkCoefficient_roundFirstStableCycle hO]
  · rw [support i hi, support₀ i hi]

variable (SO : O.SphereCoordinates) (SN : N.SphereCoordinates) {σ : Type*} (sω : σ)
  (moduli : σ → MonopoleModuliBlocks O.critical N.critical 0)

local notation "P" => moduli sω
local notation "K" => contactCobordismRegion T D
local notation "counts" => MonopoleModuliBlocks.turnedCounts O N SO SN K sω P

local notation "turned(" h ")" => ReversedMonopoleOperators.ofTrajectoryCounts counts h

private theorem actualFirstStableModuli_eq :
    (P).roundFirstStableModuli hO hN = (P).redSS.moduli 0
      (markedOuterFirst a outerSpectrum outerGrading O hO)
      (markedInnerFirst C innerSpectrum innerGrading N hN) := by
  have ho : Subsingleton (O.critical.stable 0) := by
    rw [hO]
    exact ⟨fun x y => (stable_zero_eq_first x).trans (stable_zero_eq_first y).symm⟩
  have hn : Subsingleton (N.critical.stable 0) := by
    rw [hN]
    exact ⟨fun x y => (stable_zero_eq_first x).trans (stable_zero_eq_first y).symm⟩
  unfold MonopoleModuliBlocks.roundFirstStableModuli
  congr 1
  · exact ho.elim _ _
  · exact hn.elim _ _

set_option maxHeartbeats 450000 in
/-- On the two original boundary spheres, the fixed Spin-c moduli count
gives the normalized bar unit, and its projected check image is the
degree-zero stable class from the outer contact cycle. -/
theorem actualRoundUnitAndOuterContactImage
    (identities : ReversedMonopoleTrajectoryCounts.ChainIdentities counts)
    (normalizeO : SO.coordinates (O.bar.homologyπ (O.roundFirstStableBarCycle hO)) = 1)
    (normalizeN : SN.coordinates (N.bar.homologyπ (N.roundFirstStableBarCycle hN)) = 1)
    (barImageNonzero : ShortComplex.homologyMap (turned(identities)).barMap
      (O.bar.homologyπ (O.roundFirstStableBarCycle hO)) ≠ 0)
    (outerNonzero : O.checkComplex.homologyπ O.contactCycle ≠ 0)
    (outerHomogeneous : O.CheckClassInDegree 0 (O.checkComplex.homologyπ O.contactCycle)) :
    (Nat.card ((P).redSS.moduli 0 (markedOuterFirst a outerSpectrum outerGrading O hO)
      (markedInnerFirst C innerSpectrum innerGrading N hN)) : 𝔽) = 1 ∧
    (Nat.card (O.contactModuli ⟨0, .inr (markedOuterFirst a outerSpectrum outerGrading O hO)⟩) : 𝔽) = 1 ∧
    (turned(identities)).multiplier = 1 ∧
    ShortComplex.homologyMap N.projection (ShortComplex.homologyMap (turned(identities)).barMap
      (O.bar.homologyπ (O.roundFirstStableBarCycle hO))) =
        ShortComplex.homologyMap (turned(identities)).checkMap (O.checkComplex.homologyπ O.contactCycle) ∧
    ShortComplex.cyclesMap (turned(identities)).checkMap O.contactCycle = N.roundFirstStableCycle hN := by
  have parity := (P).roundFirstStableModuli_count_eq_one_of_image_ne_zero SO SN hO hN K sω identities
    barImageNonzero
  have contactParity := O.contactCount_eq_one_of_round_class hO rfl outerNonzero outerHomogeneous
  have contactCycle := outerContactCycle_eq_first a O hO outerNonzero outerHomogeneous
  have barEntry := (P).round_barMap_firstStable SO SN hO hN K sω identities
  have checkEntry := (P).round_checkMap_firstStable SO SN hO hN K sω identities
  rw [parity, one_smul] at barEntry checkEntry
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rwa [← actualFirstStableModuli_eq C a outerSpectrum outerGrading innerSpectrum innerGrading
      O N hO hN sω moduli]
  · rwa [markedOuterFirst_check a outerSpectrum outerGrading O hO]
  · exact (P).round_multiplier_eq_one_of_count SO SN hO hN K sω identities normalizeO normalizeN parity
  · rw [barEntry, N.homologyMap_projection_roundFirstStableBarCycle, contactCycle, checkEntry]
  · apply N.round_checkHomologyπ_injective hN
    have mapCycle := DFunLike.congr_fun (congrArg ModuleCat.Hom.hom
      (ShortComplex.homologyπ_naturality (turned(identities)).checkMap)) O.contactCycle
    change ShortComplex.homologyMap (turned(identities)).checkMap (O.checkComplex.homologyπ O.contactCycle) =
      N.checkComplex.homologyπ (ShortComplex.cyclesMap (turned(identities)).checkMap O.contactCycle) at mapCycle
    rw [← mapCycle, contactCycle, checkEntry]

#print axioms MarkedEnd.outerSphere_normalFirst_volume_sign
#print axioms OutwardContactCut.innerNegativeSphere_normalFirst_volume_sign
#print axioms markedOuterFirst_check
#print axioms markedInnerFirst_check
#print axioms actualFirstStableModuli_eq
#print axioms NegativeMonopoleEnd.homologyMap_projection_roundFirstStableBarCycle
#print axioms MonopoleModuliBlocks.round_barMap_firstStable
#print axioms MonopoleModuliBlocks.round_checkMap_firstStable
#print axioms actualRoundUnitAndOuterContactImage

end SmoothPoincare.QAF.RoundUnitEntryReplay
