import SmoothPoincare.QAF.MonopoleCriticalCone
import SmoothPoincare.QAF.MonopoleRimLevels

/-! # The contact coefficient on the marked round negative end

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
QAF-F-E06 / M2F-02-E13 on checkout `a01ba9d4`. Actual serving settings
unavailable. The round critical-point and cylinder calculations use Kronheimer–
Mrowka §22.7 and Definition 28.3.1. The independent contact-cycle moduli are inputs
as in Kronheimer–Mrowka–Ozsváth–Szabó §6.3 and Echeverria (5). Nonvanishing,
homogeneity, and agreement of the contact class are geometric inputs. For
different endpoint choices the comparison is on completed homology (KM Theorem
23.1.5, Corollary 23.1.6 and (28.3)), with contact-class compatibility supplied.
The alternative tower argument takes nonvanishing from Echeverria Corollary 4
and annihilation by U from Muñoz-Echániz, arXiv:2104.14638, Theorem 1.5(A,B).
-/

noncomputable section

open CategoryTheory DifferentialGeometry SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝔽" => ZMod 2
set_option backward.isDefEq.respectTransparency false

/-- The finite-level representative of the first stable line. -/
def roundFirstStable : roundRimCriticalPoints.stable 0 := ⟨0, by decide⟩

namespace MonopoleCriticalPoints

/-- The check generator represented by the first stable line under the
round identification of critical levels. -/
def roundFirstStableCheckGenerator {G : MonopoleCriticalPoints}
    (hround : G = roundRimCriticalPoints) : G.CheckGenerator :=
  hround.symm ▸ ⟨0, .inr roundFirstStable⟩

@[simp]
theorem roundFirstStableCheckGenerator_degree {G : MonopoleCriticalPoints}
    (hround : G = roundRimCriticalPoints) : (roundFirstStableCheckGenerator hround).1 = 0 := by
  subst G
  rfl

/-- The degree-zero check level contains exactly the first stable generator. -/
theorem eq_roundFirstStableCheckGenerator {G : MonopoleCriticalPoints}
    (hround : G = roundRimCriticalPoints) {i : G.CheckGenerator} (hi : i.1 = 0) :
    i = roundFirstStableCheckGenerator hround := by
  subst G
  rcases i with ⟨j, b | b⟩
  · change Empty at b
    exact b.elim
  · change j = 0 at hi
    subst j
    have h : b = roundFirstStable := by
      change {n : ℤ // 0 ≤ n ∧ 2 * n = 0} at b
      apply Subtype.ext
      change b.val = 0
      have := b.property.2
      omega
    subst b
    rfl

end MonopoleCriticalPoints

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

section Marked

variable [T2Space M] {p : M} {T : MarkedEnd I p} {a : Fin 3 → ℝ}
  {W : Type*} [NormedAddCommGroup W] [NormedSpace ℂ W]
  {P : RimMonopoleEquations (contactOuterGerm T a).sphere W}
  (S : RoundRimSpectrum P) (G : S.Grading)

/-- Under the pre-existing equivalence on the actual rim, the first positive
Dirac eigenline maps to the distinguished check generator. -/
theorem markedStableLevelEquiv_first :
    (⟨0, .inr (markedStableLevelEquiv S G 0
      ⟨S.classAt 0, S.firstPositive, G.origin⟩)⟩ : roundRimCriticalPoints.CheckGenerator) =
        MonopoleCriticalPoints.roundFirstStableCheckGenerator rfl :=
  MonopoleCriticalPoints.eq_roundFirstStableCheckGenerator rfl rfl

end Marked

namespace NegativeMonopoleEnd

variable {Y : ContactBoundaryGerm I M} (E : NegativeMonopoleEnd Y)

/-- Homogeneity in the completed check complex means having a cycle
representative supported in the specified degree. -/
def CheckClassInDegree (j : ℤ) (x : E.checkComplex.homology) : Prop :=
  ∃ z : E.checkComplex.cycles, E.checkComplex.homologyπ z = x ∧
    ∀ i : E.critical.CheckGenerator, i.1 ≠ j → E.checkCoefficient z i = 0

theorem round_checkDifferential_zero (hround : E.critical = roundRimCriticalPoints) :
    E.trajectories.cylinder.checkDifferential = 0 := by
  cases E with
  | mk critical trajectories _ _ _ _ _ _ =>
    change critical = roundRimCriticalPoints at hround
    subst critical
    exact (roundRimCylinderOperators trajectories).2.1

theorem round_checkHomologyπ_injective (hround : E.critical = roundRimCriticalPoints) :
    Function.Injective E.checkComplex.homologyπ := by
  have hf : E.checkComplex.f = 0 := by
    apply ModuleCat.hom_ext
    exact E.round_checkDifferential_zero hround
  have := E.checkComplex.isIso_homologyπ hf
  exact (ModuleCat.mono_iff_injective _).mp inferInstance

/-- The degree-zero stable basis vector in the actual completed round check complex. -/
def roundFirstStableCycle (hround : E.critical = roundRimCriticalPoints) : E.checkComplex.cycles :=
  E.checkComplex.moduleCatCyclesIso.inv ⟨(0, ⟨fun j _ => if j = 0 then 1 else 0,
    ⟨0, fun j hj _ => ite_eq_right (ne_of_gt hj)⟩⟩), by
    change E.trajectories.cylinder.checkDifferential _ = 0
    rw [E.round_checkDifferential_zero hround, LinearMap.zero_apply]⟩

private theorem roundFirstStableCycle_coefficients (hround : E.critical = roundRimCriticalPoints)
    (i : E.critical.CheckGenerator) :
    E.checkCoefficient (E.roundFirstStableCycle hround) i = if i.1 = 0 then 1 else 0 := by
  have incl := E.checkComplex.moduleCatCyclesIso_inv_iCycles_apply
  rcases i with ⟨j, b | b⟩
  · rw [hround] at b
    change Empty at b
    exact b.elim
  · change (E.checkComplex.iCycles (E.roundFirstStableCycle hround)).2.val j b = _
    unfold roundFirstStableCycle
    rw [incl]
    rfl

@[simp]
theorem checkCoefficient_roundFirstStableCycle (hround : E.critical = roundRimCriticalPoints) :
    E.checkCoefficient (E.roundFirstStableCycle hround)
      (MonopoleCriticalPoints.roundFirstStableCheckGenerator hround) = 1 := by
  rw [E.roundFirstStableCycle_coefficients, MonopoleCriticalPoints.roundFirstStableCheckGenerator_degree,
    ite_eq_left rfl]

theorem roundFirstStableClass_inDegreeZero (hround : E.critical = roundRimCriticalPoints) :
    E.CheckClassInDegree 0 (E.checkComplex.homologyπ (E.roundFirstStableCycle hround)) := by
  exact ⟨E.roundFirstStableCycle hround, rfl, fun i hi => by
    rw [E.roundFirstStableCycle_coefficients, ite_eq_right hi]⟩

/-- A nonzero degree-zero class has coefficient one in the unique degree-zero
check generator when it is represented by a cycle in the round complex. -/
theorem checkCoefficient_eq_one_of_round_class (hround : E.critical = roundRimCriticalPoints)
    {z : E.checkComplex.cycles} {x : E.checkComplex.homology}
    (represents : E.checkComplex.homologyπ z = x) (nonzero : x ≠ 0)
    (homogeneous : E.CheckClassInDegree 0 x) :
    E.checkCoefficient z (MonopoleCriticalPoints.roundFirstStableCheckGenerator hround) = 1 := by
  obtain ⟨z₀, hz₀, support⟩ := homogeneous
  have same : z = z₀ := E.round_checkHomologyπ_injective hround (represents.trans hz₀.symm)
  subst z₀
  by_contra coefficient_ne_one
  have coefficient_zero :
      E.checkCoefficient z (MonopoleCriticalPoints.roundFirstStableCheckGenerator hround) = 0 := by
    generalize E.checkCoefficient z (MonopoleCriticalPoints.roundFirstStableCheckGenerator hround) = v
      at coefficient_ne_one ⊢
    fin_cases v <;> simp_all
  apply nonzero
  have hz : z = 0 := by
    apply E.checkCoefficient_injective
    funext i
    rw [map_zero, Pi.zero_apply]
    by_cases hi : i.1 = 0
    · rw [MonopoleCriticalPoints.eq_roundFirstStableCheckGenerator hround hi, coefficient_zero]
    · exact support i hi
  rw [← represents, hz, map_zero]

/-- Evaluate the actual contact-cone count when its round cycle represents
the independently known nonzero homogeneous contact class. -/
theorem contactCount_eq_one_of_round_class (hround : E.critical = roundRimCriticalPoints)
    {x : E.checkComplex.homology} (represents : E.checkComplex.homologyπ E.contactCycle = x)
    (nonzero : x ≠ 0) (homogeneous : E.CheckClassInDegree 0 x) :
    (Nat.card (E.contactModuli (MonopoleCriticalPoints.roundFirstStableCheckGenerator hround)) : 𝔽) = 1 := by
  rw [← E.checkCoefficient_contactCycle]
  exact E.checkCoefficient_eq_one_of_round_class hround represents nonzero homogeneous

/-- For contact-adapted data, use the degree-zero continuation on homology.
The contact compatibility compares the class of the supplied round cone to
the continued class. The conclusion evaluates the round cone only. -/
theorem contactCount_eq_one_of_continuation (hround : E.critical = roundRimCriticalPoints)
    (A : NegativeMonopoleEnd Y) (continuation : A.checkComplex.homology ≃ₗ[𝔽] E.checkComplex.homology)
    (preservesDegreeZero : ∀ x, A.CheckClassInDegree 0 x → E.CheckClassInDegree 0 (continuation x))
    (agrees : E.checkComplex.homologyπ E.contactCycle = continuation (A.checkComplex.homologyπ A.contactCycle))
    (nonzero : A.checkComplex.homologyπ A.contactCycle ≠ 0)
    (homogeneous : A.CheckClassInDegree 0 (A.checkComplex.homologyπ A.contactCycle)) :
    (Nat.card (E.contactModuli (MonopoleCriticalPoints.roundFirstStableCheckGenerator hround)) : 𝔽) = 1 :=
  E.contactCount_eq_one_of_round_class hround agrees
    (fun h => nonzero (continuation.injective (h.trans continuation.map_zero.symm)))
    (preservesDegreeZero _ homogeneous)

/-- In the normalized round quotient, a nonzero contact class killed by `U`
is the homology class of the first stable cycle. Normalization is the separate
sphere calculation at that explicit basis cycle. -/
theorem contactCount_eq_one_of_round_U_zero (hround : E.critical = roundRimCriticalPoints)
    (coordinates : E.checkComplex.homology ≃ₗ[𝔽] (SphereBarTower ⧸ sphereBarKernel))
    (normalized : coordinates (E.checkComplex.homologyπ (E.roundFirstStableCycle hround)) =
      Submodule.Quotient.mk 1)
    (x : SphereBarTower)
    (lifts : coordinates (E.checkComplex.homologyπ E.contactCycle) = Submodule.Quotient.mk x)
    (nonzero : E.checkComplex.homologyπ E.contactCycle ≠ 0)
    (killed : HahnSeries.single (1 : ℤ) (1 : 𝔽) * x ∈ sphereBarKernel) :
    (Nat.card (E.contactModuli (MonopoleCriticalPoints.roundFirstStableCheckGenerator hround)) : 𝔽) = 1 := by
  have unitClass := sphereCheck_eq_unit_of_U_zero x
    (fun h => nonzero (coordinates.injective ((lifts.trans h).trans coordinates.map_zero.symm))) killed
  have sameClass : E.checkComplex.homologyπ E.contactCycle =
      E.checkComplex.homologyπ (E.roundFirstStableCycle hround) :=
    coordinates.injective (lifts.trans (unitClass.trans normalized.symm))
  have sameCycle := E.round_checkHomologyπ_injective hround sameClass
  rw [← E.checkCoefficient_contactCycle, sameCycle, E.checkCoefficient_roundFirstStableCycle]

/-- A unit coefficient certifies nonvanishing of the round contact class,
since the round check differential has no boundaries. -/
theorem contactClass_ne_zero_of_coefficient_eq_one (hround : E.critical = roundRimCriticalPoints)
    {i : E.critical.CheckGenerator} (coefficient : E.checkCoefficient E.contactCycle i = 1) :
    E.checkComplex.homologyπ E.contactCycle ≠ 0 := by
  intro h
  have hz : E.contactCycle = 0 := E.round_checkHomologyπ_injective hround (h.trans (map_zero _).symm)
  rw [hz, map_zero, Pi.zero_apply] at coefficient
  exact zero_ne_one coefficient

end NegativeMonopoleEnd

end SmoothPoincare.QAF
