import SmoothPoincare.QAF.MonopoleOuterContact

/-! # The first stable entry of a degree-zero cobordism between round ends

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
QAF-F-E06 / M2F-02-E13 on `a01ba9d4` and the working outer contact module.
Actual serving settings unavailable. The finite moduli and the chain identities
are supplied as in Kronheimer–Mrowka §§22.7, 25.3 and 39.1. Nonvanishing in
degree zero is an explicit input from the graded mod-two bar isomorphism of
Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007), Proposition 2.7
for the rank-zero cobordism. An adapted calculation may instead supply a
singleton equivalence for this isolated space, as in KM §39.1.
-/

noncomputable section

open CategoryTheory DifferentialGeometry SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝔽" => ZMod 2
attribute [local instance] FintypeCat.fintype
set_option backward.isDefEq.respectTransparency false

private def stableDegreeZeroVector (G : MonopoleCriticalPoints) : negativeMonopoleChains G.stable :=
  ⟨fun j _ => if j = 0 then 1 else 0, ⟨0, fun _ hj _ => ite_eq_right (ne_of_gt hj)⟩⟩

private def stableAtZero {G : MonopoleCriticalPoints} (hG : G = roundRimCriticalPoints) : G.stable 0 :=
  hG.symm ▸ roundFirstStable

private theorem stableAtZero_unique (b : roundRimCriticalPoints.stable 0) : b = roundFirstStable := by
  change {i : ℤ // 0 ≤ i ∧ 2 * i = 0} at b
  apply Subtype.ext
  change b.val = 0
  have := b.property.2
  omega

namespace MonopoleModuliBlocks

/-- The actual reducible stable-to-stable moduli at the two first stable lines. -/
def roundFirstStableModuli {G H : MonopoleCriticalPoints} (P : MonopoleModuliBlocks G H 0)
    (hG : G = roundRimCriticalPoints) (hH : H = roundRimCriticalPoints) : FintypeCat.{0} :=
  P.redSS.moduli 0 (stableAtZero hG) (stableAtZero hH)

@[simp]
theorem roundFirstStableModuli_rfl (P : MonopoleModuliBlocks roundRimCriticalPoints
    roundRimCriticalPoints 0) :
    P.roundFirstStableModuli rfl rfl = P.redSS.moduli 0 roundFirstStable roundFirstStable := rfl

theorem roundFirstStableModuli_count_eq_one_of_equiv {G H : MonopoleCriticalPoints}
    (P : MonopoleModuliBlocks G H 0) (hG : G = roundRimCriticalPoints) (hH : H = roundRimCriticalPoints)
    (onePoint : P.roundFirstStableModuli hG hH ≃ PUnit.{1}) :
    (Nat.card (P.roundFirstStableModuli hG hH) : 𝔽) = 1 := by
  rw [Nat.card_congr onePoint]
  simp

private theorem redSS_stableDegreeZeroVector (P : MonopoleModuliBlocks roundRimCriticalPoints
    roundRimCriticalPoints 0) :
    P.redSS.operator (stableDegreeZeroVector roundRimCriticalPoints) =
      (Nat.card (P.roundFirstStableModuli rfl rfl) : 𝔽) •
        stableDegreeZeroVector roundRimCriticalPoints := by
  classical
  apply Subtype.ext
  funext j b
  rw [IsolatedMonopoleCounts.operator_coeff]
  change ∑ a, (Nat.card (P.redSS.moduli j a b) : 𝔽) * (if j - 0 = 0 then 1 else 0) =
    (Nat.card (P.roundFirstStableModuli rfl rfl) : 𝔽) * (if j = 0 then 1 else 0)
  by_cases hj : j = 0
  · subst j
    rw [stableAtZero_unique b, ite_eq_left rfl, mul_one]
    simp only [ite_eq_left (show (0 : ℤ) - 0 = 0 from rfl), mul_one]
    let a₀ : roundRimCriticalPoints.stable ((0 : ℤ) - 0) := roundFirstStable
    rw [Finset.sum_eq_single a₀]
    · rfl
    · exact fun a _ ha => (ha (stableAtZero_unique a)).elim
    · simp
  · have hs : j - 0 ≠ 0 := by simpa only [sub_zero] using hj
    simp only [ite_eq_right hs, ite_eq_right hj, mul_zero, Finset.sum_const_zero]

private theorem redSU_stableDegreeZeroVector (P : MonopoleModuliBlocks roundRimCriticalPoints
    roundRimCriticalPoints 0) :
    P.redSU.operator (stableDegreeZeroVector roundRimCriticalPoints) = 0 := by
  apply Subtype.ext
  funext j b
  rw [IsolatedMonopoleCounts.operator_coeff]
  change ∑ a, (Nat.card (P.redSU.moduli j a b) : 𝔽) * (if j - (0 + 1) = 0 then 1 else 0) = 0
  have hj : j - (0 + 1) ≠ 0 := by
    change {i : ℤ // i < 0 ∧ 2 * i + 1 = j} at b
    obtain ⟨i, hneg, hdeg⟩ := b
    omega
  simp only [ite_eq_right hj, mul_zero, Finset.sum_const_zero]

end MonopoleModuliBlocks

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

private theorem cyclesMap_underlying {S T : ShortComplex (ModuleCat.{0} 𝔽)}
    (f : S ⟶ T) (z : S.cycles) : T.iCycles (ShortComplex.cyclesMap f z) = f.τ₂ (S.iCycles z) :=
  DFunLike.congr_fun (congrArg ModuleCat.Hom.hom (ShortComplex.cyclesMap_i f)) z

private theorem cycleClass_map {S T : ShortComplex (ModuleCat.{0} 𝔽)}
    (f : S ⟶ T) (z : S.cycles) :
    ShortComplex.homologyMap f (S.homologyπ z) = T.homologyπ (ShortComplex.cyclesMap f z) :=
  DFunLike.congr_fun (congrArg ModuleCat.Hom.hom (ShortComplex.homologyπ_naturality f)) z

namespace NegativeMonopoleEnd

variable {Y : ContactBoundaryGerm I M} (E : NegativeMonopoleEnd Y)

theorem round_barDifferential_zero (hround : E.critical = roundRimCriticalPoints) :
    E.trajectories.cylinder.barDifferential = 0 := by
  cases E with
  | mk critical trajectories _ _ _ _ _ _ =>
    change critical = roundRimCriticalPoints at hround
    subst critical
    exact (roundRimCylinderOperators trajectories).1

/-- The degree-zero stable basis vector in the actual completed round bar complex. -/
def roundFirstStableBarCycle (hround : E.critical = roundRimCriticalPoints) : E.bar.cycles :=
  E.bar.moduleCatCyclesIso.inv ⟨(stableDegreeZeroVector E.critical, 0), by
    change E.trajectories.cylinder.barDifferential _ = 0
    rw [E.round_barDifferential_zero hround, LinearMap.zero_apply]⟩

private theorem iCycles_roundFirstStableBarCycle (hround : E.critical = roundRimCriticalPoints) :
    E.bar.iCycles (E.roundFirstStableBarCycle hround) = (stableDegreeZeroVector E.critical, 0) := by
  unfold roundFirstStableBarCycle
  rw [E.bar.moduleCatCyclesIso_inv_iCycles_apply]
  rfl

/-- The actual bar projection takes the stable degree-zero basis cycle to its
check counterpart. -/
theorem cyclesMap_projection_roundFirstStableBarCycle (hround : E.critical = roundRimCriticalPoints) :
    ShortComplex.cyclesMap E.projection (E.roundFirstStableBarCycle hround) =
      E.roundFirstStableCycle hround := by
  apply (ModuleCat.mono_iff_injective E.checkComplex.iCycles).mp inferInstance
  rw [cyclesMap_underlying, E.iCycles_roundFirstStableBarCycle]
  unfold roundFirstStableCycle
  rw [E.checkComplex.moduleCatCyclesIso_inv_iCycles_apply]
  change (0 + E.trajectories.uo.operator 0, stableDegreeZeroVector E.critical +
    E.trajectories.us.operator 0) = (0, stableDegreeZeroVector E.critical)
  simp

theorem homologyMap_projection_roundFirstStableBarCycle (hround : E.critical = roundRimCriticalPoints) :
    ShortComplex.homologyMap E.projection (E.bar.homologyπ (E.roundFirstStableBarCycle hround)) =
      E.checkComplex.homologyπ (E.roundFirstStableCycle hround) := by
  rw [cycleClass_map, E.cyclesMap_projection_roundFirstStableBarCycle]

private theorem roundFirstStableBarClass_ne_zero (hround : E.critical = roundRimCriticalPoints) :
    E.bar.homologyπ (E.roundFirstStableBarCycle hround) ≠ 0 := by
  intro h
  have hz := E.homologyMap_projection_roundFirstStableBarCycle hround
  rw [h, map_zero] at hz
  have hc := E.round_checkHomologyπ_injective hround (hz.symm.trans (map_zero _).symm)
  have h1 := E.checkCoefficient_roundFirstStableCycle hround
  rw [hc, map_zero, Pi.zero_apply] at h1
  exact zero_ne_one h1

end NegativeMonopoleEnd

namespace MonopoleModuliBlocks

variable {Yout Yin : ContactBoundaryGerm I M} {O : NegativeMonopoleEnd Yout} {N : NegativeMonopoleEnd Yin}
  (P : MonopoleModuliBlocks O.critical N.critical 0)
  (SO : O.SphereCoordinates) (SN : N.SphereCoordinates)
  (hO : O.critical = roundRimCriticalPoints) (hN : N.critical = roundRimCriticalPoints)
  (region : Set M) {σ : Type*} (sω : σ)
  (identities : (P.turnedCounts O N SO SN region sω).ChainIdentities)

local notation "W" => ReversedMonopoleOperators.ofTrajectoryCounts
  (P.turnedCounts O N SO SN region sω) identities

/-- The full output of the bar map on the first stable basis is the actual
`redSS` count times the first stable basis at the target. -/
theorem round_cyclesMap_bar_firstStable :
    ShortComplex.cyclesMap (W).barMap (O.roundFirstStableBarCycle hO) =
      (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) • N.roundFirstStableBarCycle hN := by
  let f : O.bar ⟶ N.bar := (W).barMap
  change ShortComplex.cyclesMap f _ = _
  apply (ModuleCat.mono_iff_injective N.bar.iCycles).mp inferInstance
  rw [cyclesMap_underlying, map_smul, O.iCycles_roundFirstStableBarCycle, N.iCycles_roundFirstStableBarCycle]
  change (P.redSS.operator (stableDegreeZeroVector _) + P.redUS.operator 0,
    P.redSU.operator (stableDegreeZeroVector _) + P.redUU.operator 0) =
      (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) • (stableDegreeZeroVector _, 0)
  simp only [map_zero, add_zero, Prod.smul_mk, smul_zero]
  cases O with
  | mk co _ _ _ _ _ _ _ =>
    cases N with
    | mk cn _ _ _ _ _ _ _ =>
      change co = roundRimCriticalPoints at hO
      change cn = roundRimCriticalPoints at hN
      subst co
      subst cn
      exact Prod.ext (redSS_stableDegreeZeroVector P) (redSU_stableDegreeZeroVector P)

theorem round_barMap_firstStable :
    ShortComplex.homologyMap (W).barMap (O.bar.homologyπ (O.roundFirstStableBarCycle hO)) =
      (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) •
        N.bar.homologyπ (N.roundFirstStableBarCycle hN) := by
  let f : O.bar ⟶ N.bar := (W).barMap
  change ShortComplex.homologyMap f _ = _
  refine (cycleClass_map f _).trans ?_
  have cycles : ShortComplex.cyclesMap f (O.roundFirstStableBarCycle hO) =
      (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) • N.roundFirstStableBarCycle hN :=
    P.round_cyclesMap_bar_firstStable SO SN hO hN region sω identities
  rw [cycles, map_smul]

/-- On the stable check generator the coefficient is the same count, by the
bar-to-check projection square for the actual turned operators. -/
theorem round_checkMap_firstStable :
    ShortComplex.homologyMap (W).checkMap (O.checkComplex.homologyπ (O.roundFirstStableCycle hO)) =
      (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) •
        N.checkComplex.homologyπ (N.roundFirstStableCycle hN) := by
  let f : O.bar ⟶ N.bar := (W).barMap
  let g : O.checkComplex ⟶ N.checkComplex := (W).checkMap
  let e := O.bar.homologyπ (O.roundFirstStableBarCycle hO)
  change ShortComplex.homologyMap g (O.checkComplex.homologyπ (O.roundFirstStableCycle hO)) = _
  rw [← O.homologyMap_projection_roundFirstStableBarCycle hO]
  have square : ShortComplex.homologyMap g (ShortComplex.homologyMap O.projection e) =
      ShortComplex.homologyMap N.projection (ShortComplex.homologyMap f e) :=
    (W).projection_square (ReversedMonopoleOperators.ofTrajectoryCounts_projection_boundary _ identities) e
  have entry : ShortComplex.homologyMap f e =
      (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) • N.bar.homologyπ (N.roundFirstStableBarCycle hN) :=
    P.round_barMap_firstStable SO SN hO hN region sω identities
  change ShortComplex.homologyMap g (ShortComplex.homologyMap O.projection e) = _
  rw [square, entry, map_smul, N.homologyMap_projection_roundFirstStableBarCycle]

/-- Nonvanishing of the degree-zero image forces the actual entry to be odd. -/
theorem roundFirstStableModuli_count_eq_one_of_image_ne_zero
    (nonzero : ShortComplex.homologyMap (W).barMap (O.bar.homologyπ (O.roundFirstStableBarCycle hO)) ≠ 0) :
    (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) = 1 := by
  have hne : (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) ≠ 0 := by
    intro hzero
    have entry := P.round_barMap_firstStable SO SN hO hN region sω identities
    rw [hzero, zero_smul] at entry
    exact nonzero entry
  exact (show ∀ c : 𝔽, c ≠ 0 → c = 1 from by decide) _ hne

/-- Injectivity on completed bar homology implies nonvanishing of the image
of the first stable basis class. -/
theorem roundFirstStableModuli_count_eq_one
    (injective : Function.Injective (ShortComplex.homologyMap (W).barMap)) :
    (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) = 1 :=
  P.roundFirstStableModuli_count_eq_one_of_image_ne_zero SO SN hO hN region sω identities
    (fun h => O.roundFirstStableBarClass_ne_zero hO (injective (h.trans (map_zero _).symm)))

/-- With the sphere coordinates normalized at the first stable bar classes,
the actual parity calculation determines the Laurent multiplier. -/
theorem round_multiplier_eq_one_of_count
    (normalizeO : SO.coordinates (O.bar.homologyπ (O.roundFirstStableBarCycle hO)) = 1)
    (normalizeN : SN.coordinates (N.bar.homologyπ (N.roundFirstStableBarCycle hN)) = 1)
    (count : (Nat.card (P.roundFirstStableModuli hO hN) : 𝔽) = 1) :
    (W).multiplier = 1 := by
  have entry := P.round_barMap_firstStable SO SN hO hN region sω identities
  rw [count, one_smul] at entry
  have sourceUnit : SO.coordinates.symm 1 = O.bar.homologyπ (O.roundFirstStableBarCycle hO) := by
    rw [← normalizeO, LinearEquiv.symm_apply_apply]
  change SN.coordinates (ShortComplex.homologyMap (W).barMap (SO.coordinates.symm 1)) = 1
  rw [sourceUnit, entry, normalizeN]

theorem round_multiplier_eq_one
    (normalizeO : SO.coordinates (O.bar.homologyπ (O.roundFirstStableBarCycle hO)) = 1)
    (normalizeN : SN.coordinates (N.bar.homologyπ (N.roundFirstStableBarCycle hN)) = 1)
    (injective : Function.Injective (ShortComplex.homologyMap (W).barMap)) :
    (W).multiplier = 1 :=
  P.round_multiplier_eq_one_of_count SO SN hO hN region sω identities normalizeO normalizeN
    (P.roundFirstStableModuli_count_eq_one SO SN hO hN region sω identities injective)

end MonopoleModuliBlocks

end SmoothPoincare.QAF
