import SmoothPoincare.QAF.MonopoleNegativeRimMarking
import SmoothPoincare.QAF.MonopoleRimLevels

/-! # Reducible levels on the original outer rim

Prepared for Edward B. Baker III on 2 December 2026 (America/New_York) with
OpenAI Codex assistance. E13-RV on checkout d0e3292c and the working geometric
marking, gauge, eigenline and grading modules. Sol/ultra requested for the
bounded E replay. Actual serving model and effort are unavailable. Lean
v4.35.0-rc3, mathlib c55e6e78, DifferentialGeometry 788efe97.

The gauge quotient is on the literal outer germ. The spectra and ordinary
index inputs are supplied, as in the marked level equivalences. -/

noncomputable section

open DifferentialGeometry SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF.ReducibleLevelsReplay

variable {H M W : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} {T : MarkedEnd I p} {a : Fin 3 → ℝ}
  [NormedAddCommGroup W] [NormedSpace ℂ W]
  {P : RimMonopoleEquations (contactOuterGerm T a).sphere W}
  (S : RoundRimSpectrum P) (G : S.Grading)

theorem stableDegreeZeroCard :
    Nat.card {x : P.AllReducibles // 0 < x.1 ∧ G.degree x = 0} = 1 := by
  rw [Nat.card_congr (markedStableLevelEquiv S G 0), Nat.card_eq_one_iff_exists]
  change ∃ x : {i : ℤ // 0 ≤ i ∧ 2 * i = 0}, ∀ y, y = x
  refine ⟨⟨0, by decide⟩, ?_⟩
  rintro ⟨i, _, hi⟩
  apply Subtype.ext
  change i = 0
  omega

theorem unstableDegreeNegOneCard :
    Nat.card {x : P.AllReducibles // x.1 < 0 ∧ G.degree x = -1} = 1 := by
  rw [Nat.card_congr (markedUnstableLevelEquiv S G (-1)), Nat.card_eq_one_iff_exists]
  change ∃ x : {i : ℤ // i < 0 ∧ 2 * i + 1 = -1}, ∀ y, y = x
  refine ⟨⟨-1, by decide⟩, ?_⟩
  rintro ⟨i, _, hi⟩
  apply Subtype.ext
  change i = -1
  omega

theorem unstableDegreeZeroEmpty :
    IsEmpty {x : P.AllReducibles // x.1 < 0 ∧ G.degree x = 0} := by
  refine ⟨fun x => ?_⟩
  have y := markedUnstableLevelEquiv S G 0 x
  change {i : ℤ // i < 0 ∧ 2 * i + 1 = 0} at y
  obtain ⟨i, _, hi⟩ := y
  omega

theorem stableDegreeNegOneEmpty :
    IsEmpty {x : P.AllReducibles // 0 < x.1 ∧ G.degree x = -1} := by
  refine ⟨fun x => ?_⟩
  have y := markedStableLevelEquiv S G (-1) x
  change {i : ℤ // 0 ≤ i ∧ 2 * i = -1} at y
  obtain ⟨i, _, hi⟩ := y
  omega

theorem unstableOrdinaryDegreeNegTwoEmpty :
    IsEmpty {x : P.AllReducibles // x.1 < 0 ∧ G.degree x = -2} := by
  refine ⟨fun x => ?_⟩
  have y := markedUnstableLevelEquiv S G (-2) x
  change {i : ℤ // i < 0 ∧ 2 * i + 1 = -2} at y
  obtain ⟨i, _, hi⟩ := y
  omega

theorem lastNegativeOrdinaryAndBarDegrees :
    S.eigenvalue (-1) < 0 ∧
      G.degree (S.classAt (-1)) = -1 ∧ G.degree (S.classAt (-1)) - 1 = -2 := by
  refine ⟨S.lastNegative, ?_, ?_⟩
  · simpa [RoundRimSpectrum.ordinaryDegree] using
      RoundRimSpectrum.Grading.degree_classAt S G (-1)
  · simpa [S.lastNegative, sphereBarDegree] using
      RoundRimSpectrum.Grading.bar_degree S G (-1)

/-- Transport round input through the marked rim, including the absolute
degree of every transported full gauge class. -/
theorem transportedRoundLevelCards (T : MarkedEnd I p) (a : Fin 3 → ℝ)
    {R : RimMonopoleEquations RoundLink W} (S₀ : RoundRimSpectrum R) (G₀ : S₀.Grading) :
    let e := (T.outerSphereHomeomorph a).toEquiv
    let actual := T.outerSphereRimEquations a R
    let grade := RoundRimSpectrum.Grading.reindex S₀ G₀ e
    Nat.card {x : actual.AllReducibles // 0 < x.1 ∧ grade.degree x = 0} = 1 ∧
      Nat.card {x : actual.AllReducibles // x.1 < 0 ∧ grade.degree x = -1} = 1 ∧
      ∀ x : R.AllReducibles,
        grade.degree ⟨x.1, T.outerSphereGaugeClassesEquiv a R x.1 x.2⟩ = G₀.degree x := by
  let e := (T.outerSphereHomeomorph a).toEquiv
  let S₁ := S₀.reindex e
  let G₁ := RoundRimSpectrum.Grading.reindex S₀ G₀ e
  refine ⟨stableDegreeZeroCard (T := T) (a := a) S₁ G₁,
    unstableDegreeNegOneCard (T := T) (a := a) S₁ G₁, ?_⟩
  rintro ⟨t, x⟩
  change G₀.degree ⟨t, (R.reindexGaugeClassesEquiv e t).symm
    ((R.reindexGaugeClassesEquiv e t) x)⟩ = G₀.degree ⟨t, x⟩
  rw [Equiv.symm_apply_apply]

#print axioms RimMonopoleEquations.gaugeClassEquivPhase
#print axioms RimMonopoleEquations.gaugeClassEquivEigenline
#print axioms eigenspinorPhaseQuotientEquivEigenline
#print axioms RoundRimSpectrum.indexEquiv
#print axioms RoundRimSpectrum.Grading.degree_classAt
#print axioms RoundRimSpectrum.Grading.bar_degree
#print axioms markedStableLevelEquiv
#print axioms markedUnstableLevelEquiv
#print axioms MarkedEnd.outerSphereDiffeomorph
#print axioms MarkedEnd.outerSphere_normalFirst_volume_sign
#print axioms stableDegreeZeroCard
#print axioms unstableDegreeNegOneCard
#print axioms unstableOrdinaryDegreeNegTwoEmpty
#print axioms lastNegativeOrdinaryAndBarDegrees
#print axioms transportedRoundLevelCards
#print axioms roundRimCylinderOperators

end SmoothPoincare.QAF.ReducibleLevelsReplay
