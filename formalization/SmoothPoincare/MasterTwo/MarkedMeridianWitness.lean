import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Tactic.FinCases

/-! # Detecting a marked meridian using a permutation assignment

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Input is the fixed 19/B46 replay at `28f3f69e6ee6`, with marked digest
`dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82`.
Actual serving model and effort unavailable. The quotient implication is
conditional on satisfaction of the supplied relators. The positive meridian's
concrete five-letter image is checked here.
-/

namespace SmoothPoincare.MasterTwo.MarkedMeridianWitness

/-- The sign is true for a generator and false for its inverse. -/
abbrev SignedWord (α : Type*) := List (α × Bool)

variable {α G : Type*} [Group G]

def relatorSet (relators : List (SignedWord α)) : Set (FreeGroup α) :=
  FreeGroup.mk '' {w | w ∈ relators}

def evalWord (assignment : α → G) (w : SignedWord α) : G :=
  (w.map fun x => bif x.2 then assignment x.1 else (assignment x.1)⁻¹).prod

theorem freeGroupLift_mk_eq_evalWord (assignment : α → G) (w : SignedWord α) :
    FreeGroup.lift assignment (FreeGroup.mk w) = evalWord assignment w :=
  FreeGroup.lift_mk

/-- Evaluating all listed relators to one allows the assignment to descend
through the normal closure of the actual relators. -/
def presentationHom (relators : List (SignedWord α)) (assignment : α → G)
    (h : ∀ w ∈ relators, evalWord assignment w = 1) :
    PresentedGroup (relatorSet relators) →* G :=
  PresentedGroup.toGroup (f := assignment) (by
    rintro _ ⟨w, hw, rfl⟩
    exact (freeGroupLift_mk_eq_evalWord assignment w).trans (h w hw))

theorem presentationHom_of (relators : List (SignedWord α)) (assignment : α → G)
    (h : ∀ w ∈ relators, evalWord assignment w = 1) (x : α) :
    presentationHom relators assignment h (PresentedGroup.of x) = assignment x :=
  PresentedGroup.toGroup.of _

theorem presentationHom_mk (relators : List (SignedWord α)) (assignment : α → G)
    (h : ∀ w ∈ relators, evalWord assignment w = 1) (w : SignedWord α) :
    presentationHom relators assignment h (PresentedGroup.mk _ (FreeGroup.mk w)) =
      evalWord assignment w :=
  freeGroupLift_mk_eq_evalWord assignment w

theorem markedWord_ne_one (relators : List (SignedWord α)) (assignment : α → G)
    (h : ∀ w ∈ relators, evalWord assignment w = 1) (w : SignedWord α)
    (hw : evalWord assignment w ≠ 1) :
    PresentedGroup.mk (relatorSet relators) (FreeGroup.mk w) ≠ 1 := by
  intro he
  apply hw
  rw [← presentationHom_mk relators assignment h w, he, map_one]

theorem markedGenerator_ne_one (relators : List (SignedWord α)) (assignment : α → G)
    (h : ∀ w ∈ relators, evalWord assignment w = 1) (x : α) (hx : assignment x ≠ 1) :
    PresentedGroup.of (rels := relatorSet relators) x ≠ 1 := by
  intro he
  apply hx
  rw [← presentationHom_of relators assignment h x, he, map_one]

/-- The ordinal of the positive generator `+g32` in the zero-based Lean index. -/
def b46PositiveMeridianIndex : Fin 16281 := 31

/-- The positive image in the permutation product convention of the witness. -/
def b46PositiveMeridianPerm : Equiv.Perm (Fin 5) :=
  Equiv.swap 2 3 * Equiv.swap 3 4

theorem b46PositiveMeridianPerm_oneLine :
    List.ofFn (fun i => (b46PositiveMeridianPerm i).val) = [0, 1, 3, 4, 2] := by
  decide

theorem b46PositiveMeridianPerm_sign : Equiv.Perm.sign b46PositiveMeridianPerm = 1 := by
  rw [b46PositiveMeridianPerm, map_mul,
    Equiv.Perm.sign_swap (by decide : (2 : Fin 5) ≠ 3),
    Equiv.Perm.sign_swap (by decide : (3 : Fin 5) ≠ 4)]
  simp

theorem b46PositiveMeridianPerm_cube : b46PositiveMeridianPerm ^ 3 = 1 := by
  apply Equiv.ext
  intro i
  fin_cases i <;> decide

theorem b46PositiveMeridianPerm_ne_one : b46PositiveMeridianPerm ≠ 1 := by
  intro h
  have h2 := congrArg (fun σ : Equiv.Perm (Fin 5) => σ 2) h
  exact (by decide : (3 : Fin 5) ≠ 2) h2

def b46PositiveMeridian : alternatingGroup (Fin 5) :=
  ⟨b46PositiveMeridianPerm, Equiv.Perm.mem_alternatingGroup.mpr b46PositiveMeridianPerm_sign⟩

theorem b46PositiveMeridian_ne_one : b46PositiveMeridian ≠ 1 := by
  intro h
  exact b46PositiveMeridianPerm_ne_one (congrArg Subtype.val h)

theorem b46PositiveMeridian_order : orderOf b46PositiveMeridian = 3 := by
  let : Fact (Nat.Prime 3) := ⟨by decide⟩
  exact orderOf_eq_prime (Subtype.ext b46PositiveMeridianPerm_cube)
    b46PositiveMeridian_ne_one

/-- If the literal evaluation of the filled relators is trivial and the
assignment has the displayed value at `+g32`, then the presented group
admits the finite image and the positive meridian is nonidentity. -/
theorem b46_detectedPositiveMeridian (relators : List (SignedWord (Fin 16281)))
    (assignment : Fin 16281 → alternatingGroup (Fin 5))
    (h : ∀ w ∈ relators, evalWord assignment w = 1)
    (hmeridian : assignment b46PositiveMeridianIndex = b46PositiveMeridian) :
    ∃ φ : PresentedGroup (relatorSet relators) →* alternatingGroup (Fin 5),
      φ (PresentedGroup.of b46PositiveMeridianIndex) = b46PositiveMeridian ∧
      PresentedGroup.of (rels := relatorSet relators) b46PositiveMeridianIndex ≠ 1 := by
  refine ⟨presentationHom relators assignment h, ?_, ?_⟩
  · rw [presentationHom_of, hmeridian]
  · exact markedGenerator_ne_one relators assignment h _ (hmeridian ▸ b46PositiveMeridian_ne_one)

end SmoothPoincare.MasterTwo.MarkedMeridianWitness
