import SmoothPoincare.QAF.MonopoleRimTransport
import SmoothPoincare.QAF.MonopoleCriticalCounts

/-! # Ordinary and bar degrees of the reducibles on the marked negative rim

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
QAF-F-E06 on checkout d0e3292c and the working E13 files. The ordered simple
spectrum, the absolute origin and the relative Fredholm indices are the primary
inputs from KM Cor. 14.6.2, §§22.7, 27.4, Def. 28.3.1. From these the file
derives the complete ordinary degree formula, the shifted bar degree and the
two inverse comparisons with the finite levels of the critical-point constructor. -/

noncomputable section

open CategoryTheory DifferentialGeometry TopologicalSpace SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

variable {Y W : Type*} [NormedAddCommGroup W] [NormedSpace ℂ W]

/-- Ordered spectrum of the selected round perturbation. Exhaustion concerns
the nonzero eigenspaces of the actual operator at the reference connection. -/
structure RoundRimSpectrum (P : RimMonopoleEquations Y W) where
  eigenvalue : ℤ → ℝ
  increasing : StrictMono eigenvalue
  lastNegative : eigenvalue (-1) < 0
  firstPositive : 0 < eigenvalue 0
  simple : ∀ i, Module.finrank ℂ (P.kernelAt (eigenvalue i)) = 1
  exhaustive : ∀ t, P.kernelAt t ≠ ⊥ → ∃ i, eigenvalue i = t

abbrev RimMonopoleEquations.AllReducibles (P : RimMonopoleEquations Y W) := Σ t, P.GaugeClasses t

namespace RoundRimSpectrum

variable {P : RimMonopoleEquations Y W} (S : RoundRimSpectrum P)

theorem positive_iff (i : ℤ) : 0 < S.eigenvalue i ↔ 0 ≤ i := by
  constructor
  · intro h
    by_contra! hi
    have := S.increasing.monotone (show i ≤ -1 by omega)
    linarith [S.lastNegative]
  · intro h
    exact lt_of_lt_of_le S.firstPositive (S.increasing.monotone h)

theorem negative_iff (i : ℤ) : S.eigenvalue i < 0 ↔ i < 0 := by
  constructor
  · intro h
    by_contra! hi
    exact (lt_asymm h) ((S.positive_iff i).2 hi)
  · intro h
    exact lt_of_le_of_lt (S.increasing.monotone (show i ≤ -1 by omega)) S.lastNegative

/-- The solution with initial normal component one of the linearized downward
flow at a reducible, KM (10.9). -/
theorem normal_mode_derivative (t s : ℝ) :
    HasDerivAt (fun v : ℝ => Real.exp (-t * v)) (-t * Real.exp (-t * s)) s := by
  simpa [mul_comm] using ((hasDerivAt_id s).const_mul (-t)).exp

theorem stable_normal_decay {i : ℤ} (hi : 0 ≤ i) :
    Filter.Tendsto (fun s : ℝ => Real.exp (-S.eigenvalue i * s)) Filter.atTop (nhds 0) :=
  Real.tendsto_exp_atBot.comp
    (Filter.tendsto_id.const_mul_atTop_of_neg (neg_lt_zero.mpr ((S.positive_iff i).2 hi)))

theorem unstable_normal_growth {i : ℤ} (hi : i < 0) :
    Filter.Tendsto (fun s : ℝ => Real.exp (-S.eigenvalue i * s)) Filter.atTop Filter.atTop :=
  Real.tendsto_exp_atTop.comp
    (Filter.tendsto_id.const_mul_atTop (neg_pos.mpr ((S.negative_iff i).2 hi)))

def atSimple (i : ℤ) : P.GaugeClasses (S.eigenvalue i) ≃ PUnit.{1} :=
  (P.gaugeClassEquivPhase _).trans (simpleEigenvaluePhaseQuotientEquiv _ (S.simple i))

/-- Each integer gives the full gauge orbit obtained from its unique eigenline. -/
def classAt (i : ℤ) : P.AllReducibles := ⟨S.eigenvalue i, (S.atSimple i).symm PUnit.unit⟩

private theorem eigenspace_ne_bot (x : P.AllReducibles) : P.kernelAt x.1 ≠ ⊥ := by
  obtain ⟨φ, _⟩ := Quotient.exists_rep ((P.gaugeClassEquivPhase _) x.2)
  intro h
  have hv := (le_of_eq h) φ.val.property
  exact φ.ne_zero (Subtype.ext hv)

/-- Every solution orbit yields an index, including orbits initially supplied
with an arbitrary real normal eigenvalue. -/
def indexEquiv : ℤ ≃ P.AllReducibles := by
  apply Equiv.ofBijective S.classAt
  constructor
  · intro i k hik
    exact S.increasing.injective (congrArg Sigma.fst hik)
  · rintro ⟨t, x⟩
    obtain ⟨i, rfl⟩ := S.exhaustive t (eigenspace_ne_bot ⟨t, x⟩)
    refine ⟨i, congrArg (Sigma.mk (S.eigenvalue i)) ((S.atSimple i).injective ?_)⟩
    exact Subsingleton.elim _ _

/-- KM's absolute grading restricted to the actual quotient. The origin and
the exceptional crossing between −1 and 0 are independent index inputs. -/
structure Grading where
  degree : P.AllReducibles → ℤ
  origin : degree (S.classAt 0) = 0
  adjacent : ∀ i, degree (S.classAt (i + 1)) =
    degree (S.classAt i) + if i = -1 then 1 else 2

def ordinaryDegree (i : ℤ) : ℤ := if 0 ≤ i then 2 * i else 2 * i + 1

theorem Grading.degree_classAt (G : S.Grading) (i : ℤ) :
    G.degree (S.classAt i) = ordinaryDegree i := by
  induction i using Int.inductionOn' (b := 0) with
  | zero => simpa [ordinaryDegree] using G.origin
  | succ i hi ih =>
    rw [G.adjacent, ih]
    simp [ordinaryDegree, hi, show 0 ≤ i + 1 by omega, show i ≠ -1 by omega]
    omega
  | pred i hi ih =>
    have step := G.adjacent (i - 1)
    rw [sub_add_cancel, ih] at step
    simp only [ordinaryDegree] at step ⊢
    split_ifs at step ⊢ <;> omega

/-- KM (22.17) moves each unstable generator one degree down in bar. In the
E13 Laurent coordinate the exponent of the class indexed by i is −i. -/
theorem Grading.bar_degree (G : S.Grading) (i : ℤ) :
    G.degree (S.classAt i) - (if S.eigenvalue i < 0 then 1 else 0) = sphereBarDegree (-i) := by
  simp only [G.degree_classAt, S.negative_iff, ordinaryDegree, sphereBarDegree]
  split_ifs <;> omega

/-- Transport uses the same spectral problem expressed in the carried spin frame. -/
def reindex {Z : Type*} (e : Y ≃ Z) : RoundRimSpectrum (P.reindex e) where
  eigenvalue := S.eigenvalue
  increasing := S.increasing
  lastNegative := S.lastNegative
  firstPositive := S.firstPositive
  simple i := (congrArg (fun E : Submodule ℂ P.domain => Module.finrank ℂ E)
    (P.kernelAt_reindex e (S.eigenvalue i))).trans (S.simple i)
  exhaustive t ht := S.exhaustive t (fun h => ht ((P.kernelAt_reindex e t).trans h))

/-- Apply the inverse geometric gauge-orbit equivalence at each eigenvalue
before evaluating the round absolute grading. -/
def Grading.reindex {Z : Type*} (G : S.Grading) (e : Y ≃ Z) : (S.reindex e).Grading := by
  let back : (P.reindex e).AllReducibles → P.AllReducibles :=
    fun x => ⟨x.1, (P.reindexGaugeClassesEquiv e x.1).symm x.2⟩
  have same (i : ℤ) : back ((S.reindex e).classAt i) = S.classAt i := by
    apply congrArg (Sigma.mk (S.eigenvalue i))
    exact (S.atSimple i).injective (Subsingleton.elim _ _)
  exact {
    degree := G.degree ∘ back
    origin := by simpa only [Function.comp_apply, same] using G.origin
    adjacent i := by simpa only [Function.comp_apply, same] using G.adjacent i }

end RoundRimSpectrum

private abbrev StableIndex (j : ℤ) := {i : ℤ // 0 ≤ i ∧ 2 * i = j}
private abbrev UnstableIndex (j : ℤ) := {i : ℤ // i < 0 ∧ 2 * i + 1 = j}

private instance (j : ℤ) : Subsingleton (StableIndex j) :=
  ⟨fun x y => Subtype.ext (by have := x.property.2; have := y.property.2; omega)⟩
private instance (j : ℤ) : Subsingleton (UnstableIndex j) :=
  ⟨fun x y => Subtype.ext (by have := x.property.2; have := y.property.2; omega)⟩

/-- The round calculation has no irreducibles (KM §22.7); its two reducible
strata are finite in each ordinary degree. These levels are suitable for the
negative completion and graded cylinder/cone count construction. -/
def roundRimCriticalPoints : MonopoleCriticalPoints where
  irreducible := fun _ => FintypeCat.of Empty
  stable := fun j => FintypeCat.of (StableIndex j)
  unstable := fun j => FintypeCat.of (UnstableIndex j)

attribute [local instance] FintypeCat.fintype
set_option backward.isDefEq.respectTransparency false

private theorem operator_zero_of_no_pair {G H : MonopoleLevels} {d : ℤ}
    (C : IsolatedMonopoleCounts G H d) (noPair : ∀ j, G (j - d) → H j → False) :
    C.operator = 0 := by
  apply LinearMap.ext
  intro x
  apply Subtype.ext
  funext j b
  exact Finset.sum_eq_zero fun a _ => (noPair j a b).elim

/-- No pair of round generators has the source and target degrees of an
isolated term in the E13 cylinder matrices. This includes the exceptional
stable-to-unstable block, whose ordinary shift is zero on the cylinder. -/
theorem roundRimCylinderOperators (C : MonopoleModuliBlocks roundRimCriticalPoints
    roundRimCriticalPoints (-1)) :
    C.cylinder.barDifferential = 0 ∧ C.cylinder.checkDifferential = 0 ∧
    ∀ x : C.cylinder.Bar, C.cylinder.projection x = (0, x.1) := by
  have ss := operator_zero_of_no_pair C.redSS (fun _ x y => by
    have := x.property.2; have := y.property.2; omega)
  have uu := operator_zero_of_no_pair C.redUU (fun _ x y => by
    have := x.property.2; have := y.property.2; omega)
  have su := operator_zero_of_no_pair C.redSU (fun _ x y => by
    obtain ⟨_, a, b⟩ := x; obtain ⟨_, c, d⟩ := y; omega)
  have us := operator_zero_of_no_pair C.redUS (fun _ x y => by
    obtain ⟨_, a, b⟩ := x; obtain ⟨_, c, d⟩ := y; omega)
  have uo := operator_zero_of_no_pair C.uo (fun _ _ y => nomatch y)
  have os := operator_zero_of_no_pair C.os (fun _ x _ => nomatch x)
  have oo := operator_zero_of_no_pair C.oo (fun _ x _ => nomatch x)
  have ordinaryUS := operator_zero_of_no_pair C.us (fun _ x y => by
    obtain ⟨_, a, b⟩ := x; obtain ⟨_, c, d⟩ := y; omega)
  refine ⟨LinearMap.ext (fun x => ?_), LinearMap.ext (fun x => ?_), fun x => ?_⟩
  · change (C.redSS.operator x.1 + C.redUS.operator x.2,
      C.redSU.operator x.1 + C.redUU.operator x.2) = 0
    simp [ss, us, su, uu]
  · change (C.oo.operator x.1 + C.uo.operator (C.redSU.operator x.2),
      C.os.operator x.1 + (C.redSS.operator x.2 + C.us.operator (C.redSU.operator x.2))) = 0
    simp [oo, os, uo, ss, su]
  · obtain ⟨s, u⟩ := x
    change negativeMonopoleChains roundRimCriticalPoints.stable at s
    change negativeMonopoleChains roundRimCriticalPoints.unstable at u
    change (0 + C.uo.operator u, s + C.us.operator u) = (0, s)
    simp [uo, ordinaryUS]

/- The domain is the original pole rim, oriented out of the pole ball when
used as the incoming negative end. The operator, gauge maps, connection
forms and spinors in the two source fibers all live on this very subtype. -/
section Marked

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p : M} {T : MarkedEnd I p} {a : Fin 3 → ℝ}
  {P : RimMonopoleEquations (contactOuterGerm T a).sphere W}
  (S : RoundRimSpectrum P) (G : S.Grading)

def markedStableLevelEquiv (j : ℤ) :
    {x : P.AllReducibles // 0 < x.1 ∧ G.degree x = j} ≃ roundRimCriticalPoints.stable j := by
  apply Equiv.symm (S.indexEquiv.subtypeEquiv ?_)
  intro i
  change (0 ≤ i ∧ 2 * i = j) ↔ (0 < S.eigenvalue i ∧ G.degree (S.classAt i) = j)
  rw [S.positive_iff, G.degree_classAt]
  by_cases hi : 0 ≤ i <;> simp [RoundRimSpectrum.ordinaryDegree, hi]

def markedUnstableLevelEquiv (j : ℤ) :
    {x : P.AllReducibles // x.1 < 0 ∧ G.degree x = j} ≃ roundRimCriticalPoints.unstable j := by
  apply Equiv.symm (S.indexEquiv.subtypeEquiv ?_)
  intro i
  change (i < 0 ∧ 2 * i + 1 = j) ↔ (S.eigenvalue i < 0 ∧ G.degree (S.classAt i) = j)
  rw [S.negative_iff, G.degree_classAt]
  by_cases hi : i < 0
  · simp [RoundRimSpectrum.ordinaryDegree, hi, Int.not_le.mpr hi]
  · simp [hi]

end Marked
end SmoothPoincare.QAF
