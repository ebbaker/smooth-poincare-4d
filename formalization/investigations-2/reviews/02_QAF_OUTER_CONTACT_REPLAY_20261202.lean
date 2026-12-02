import SmoothPoincare.QAF.MonopoleOuterContact

/-! # Contact count on the original marked outer rim

Prepared for Edward B. Baker III with OpenAI Codex assistance on 2 December
2026 (America/New_York). QAF-F-E06 / M2F-02-E13, base `a01ba9d4` and the working
outer-contact and sphere-tower lemmas. Actual serving model and effort
unavailable. Lean `v4.35.0-rc3`, mathlib `c55e6e78`, DifferentialGeometry
`788efe97`.

Transport the round spectrum and grading to the literal negative rim. Check
the contact-cone coefficient there for stationary round data and after a
contact-compatible, degree-zero homology continuation from other data. The
solutions, count realization and continuation are inputs of the replay.
-/

noncomputable section

open CategoryTheory DifferentialGeometry SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF.OuterContactReplay

local notation "𝔽" => ZMod 2

variable {H M W : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [NormedAddCommGroup W] [NormedSpace ℂ W] {p : M}
  (T : MarkedEnd I p) (a : Fin 3 → ℝ)
  {R : RimMonopoleEquations RoundLink W} (S₀ : RoundRimSpectrum R) (G₀ : S₀.Grading)
  (O : NegativeMonopoleEnd (contactOuterGerm T a))
  (hround : O.critical = roundRimCriticalPoints)

private def markedFirst : O.critical.CheckGenerator :=
  let e := (T.outerSphereHomeomorph a).toEquiv
  let S := S₀.reindex e
  let G := G₀.reindex S₀ e
  hround.symm ▸ (⟨0, .inr (markedStableLevelEquiv S G 0
    ⟨S.classAt 0, S.firstPositive, G.origin⟩)⟩ : roundRimCriticalPoints.CheckGenerator)

private theorem markedFirst_eq :
    markedFirst T a S₀ G₀ O hround =
      MonopoleCriticalPoints.roundFirstStableCheckGenerator hround := by
  let e := (T.outerSphereHomeomorph a).toEquiv
  let S := S₀.reindex e
  let G := G₀.reindex S₀ e
  exact congrArg (fun i : roundRimCriticalPoints.CheckGenerator =>
    (hround.symm ▸ i : O.critical.CheckGenerator)) (markedStableLevelEquiv_first S G)

/-- The stationary round cone count on the actual marked outer sphere. -/
theorem markedRoundConeParity {x : O.checkComplex.homology}
    (represents : O.checkComplex.homologyπ O.contactCycle = x)
    (nonzero : x ≠ 0) (homogeneous : O.CheckClassInDegree 0 x) :
    (Nat.card (O.contactModuli (markedFirst T a S₀ G₀ O hround)) : 𝔽) = 1 := by
  rw [markedFirst_eq]
  exact O.contactCount_eq_one_of_round_class hround represents nonzero homogeneous

/-- A change of endpoint data yields the round count and the `standard`
hypothesis for the critical-moduli filling theorem. -/
theorem markedRoundConeParityAndStandard (A : NegativeMonopoleEnd (contactOuterGerm T a))
    (continuation : A.checkComplex.homology ≃ₗ[𝔽] O.checkComplex.homology)
    (preservesDegreeZero : ∀ x,
      A.CheckClassInDegree 0 x → O.CheckClassInDegree 0 (continuation x))
    (agrees : O.checkComplex.homologyπ O.contactCycle = continuation (A.checkComplex.homologyπ A.contactCycle))
    (nonzero : A.checkComplex.homologyπ A.contactCycle ≠ 0)
    (homogeneous : A.CheckClassInDegree 0 (A.checkComplex.homologyπ A.contactCycle)) :
    (Nat.card (O.contactModuli (markedFirst T a S₀ G₀ O hround)) : 𝔽) = 1 ∧
      O.checkComplex.homologyπ O.contactCycle ≠ 0 := by
  have parity : (Nat.card (O.contactModuli (markedFirst T a S₀ G₀ O hround)) : 𝔽) = 1 := by
    rw [markedFirst_eq]
    exact O.contactCount_eq_one_of_continuation hround A continuation preservesDegreeZero agrees
      nonzero homogeneous
  refine ⟨parity, ?_⟩
  apply O.contactClass_ne_zero_of_coefficient_eq_one hround
    (i := markedFirst T a S₀ G₀ O hround)
  rwa [O.checkCoefficient_contactCycle]

/-- The completed sphere computation also gives the marked parity directly
from the nonzero contact class killed by the degree-minus-two action. -/
theorem markedRoundConeParityOfUZero
    (coordinates : O.checkComplex.homology ≃ₗ[𝔽] (SphereBarTower ⧸ sphereBarKernel))
    (normalized : coordinates (O.checkComplex.homologyπ (O.roundFirstStableCycle hround)) =
      Submodule.Quotient.mk 1)
    (x : SphereBarTower)
    (lifts : coordinates (O.checkComplex.homologyπ O.contactCycle) = Submodule.Quotient.mk x)
    (nonzero : O.checkComplex.homologyπ O.contactCycle ≠ 0)
    (killed : HahnSeries.single (1 : ℤ) (1 : 𝔽) * x ∈ sphereBarKernel) :
    (Nat.card (O.contactModuli (markedFirst T a S₀ G₀ O hround)) : 𝔽) = 1 := by
  rw [markedFirst_eq]
  exact O.contactCount_eq_one_of_round_U_zero hround coordinates normalized x lifts nonzero killed

#print axioms markedRoundConeParity
#print axioms markedRoundConeParityAndStandard
#print axioms markedRoundConeParityOfUZero
#print axioms markedStableLevelEquiv_first
#print axioms NegativeMonopoleEnd.round_checkHomologyπ_injective
#print axioms NegativeMonopoleEnd.contactCount_eq_one_of_round_class
#print axioms NegativeMonopoleEnd.contactCount_eq_one_of_continuation
#print axioms NegativeMonopoleEnd.contactClass_ne_zero_of_coefficient_eq_one
#print axioms NegativeMonopoleEnd.contactCount_eq_one_of_round_U_zero
#print axioms SmoothPoincare.QAF.sphereCheck_eq_unit_of_U_zero

end SmoothPoincare.QAF.OuterContactReplay
