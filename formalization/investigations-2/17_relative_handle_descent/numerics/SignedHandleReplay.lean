import SmoothPoincare

/-! Public-import replay of 17-E01, E02 and the R05/R07 ledgers, 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. The carriers in these controls
model the labelled points of each supplied table. Geometric realization is separate. -/

namespace SmoothPoincare.MasterTwo.HandleReplay

abbrev Counts (k : ℕ) := Fin k → Fin k → ℕ
abbrev Labels {k : ℕ} (p n : Counts k) :=
  Σ ij : Fin k × Fin k, Fin (p ij.1 ij.2) ⊕ Fin (n ij.1 ij.2)

def row {k : ℕ} (p n : Counts k) (i : Fin k) : Set (Labels p n) :=
  { x | x.1.1 = i }

def col {k : ℕ} (p n : Counts k) (j : Fin k) : Set (Labels p n) :=
  { x | x.1.2 = j }

def cellEquiv {k : ℕ} (p n : Counts k) (i j : Fin k) :
    (Fin (p i j) ⊕ Fin (n i j)) ≃ ↥(row p n i ∩ col p n j) where
  toFun t := ⟨⟨(i,j), t⟩, rfl, rfl⟩
  invFun := fun ⟨⟨(a,b),t⟩, ha, hb⟩ => by
    change a = i at ha
    change b = j at hb
    subst a
    subst b
    exact t
  left_inv _ := rfl
  right_inv := fun ⟨⟨(a,b),t⟩, ha, hb⟩ => by
    change a = i at ha
    change b = j at hb
    subst a
    subst b
    rfl

abbrev tabulate {k : ℕ} (p n : Counts k)
    (hn : ∀ i j, (p i j : ℤ) - (n i j : ℤ) = if i = j then 1 else 0) :
    HandleIncidenceLevel where
  rank := k
  carrier := Labels p n
  belt := row p n
  upper := col p n
  positive := fun _ _ x => x.1.2.isLeft
  diagram := {
    pos := p
    neg := n
    points := cellEquiv p n
    sign_pos := fun _ _ _ => rfl
    sign_neg := fun _ _ _ => rfl
    normalized := hn }

abbrev empty := tabulate (k := 0) (fun _ _ => 0) (fun _ _ => 0) (by decide)
abbrev singleton := tabulate (k := 1) (fun _ _ => 1) (fun _ _ => 0) (by decide)

/-- The standard positive pair on the product of two spheres, in product orientation. -/
abbrev TwoSphere := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

noncomputable def north : TwoSphere := ⟨EuclideanSpace.single 0 1, by simp⟩

def horizontal (_ : Fin 1) : Set (TwoSphere × TwoSphere) := {x | x.2 = north}
def vertical (_ : Fin 1) : Set (TwoSphere × TwoSphere) := {x | x.1 = north}

noncomputable def productPair : SignedIncidence horizontal vertical (fun _ _ _ => true) where
  pos _ _ := 1
  neg _ _ := 0
  points _ _ := {
    toFun := fun _ => ⟨(north,north), rfl,rfl⟩
    invFun := fun _ => .inl 0
    left_inv := by
      rintro (a | b)
      · exact congrArg Sum.inl (Subsingleton.elim _ _)
      · exact Fin.elim0 b
    right_inv := by
      rintro ⟨⟨a,b⟩,hb,ha⟩
      exact Subtype.ext (Prod.ext ha.symm hb.symm) }
  sign_pos _ _ _ := rfl
  sign_neg _ _ t := Fin.elim0 t
  normalized i j := by simp [Subsingleton.elim i j]

example : productPair.total = 1 ∧ productPair.excess = 0 := by decide

example : empty.diagram.excess = 0 ∧ singleton.diagram.excess = 0 := by decide
example {k : ℕ} {X : Type*} {A B : Fin k → Set X}
    {sgn : (i j : Fin k) → ↥(A i ∩ B j) → Bool} (D : SignedIncidence A B sgn)
    (h : D.excess = 0) (i : Fin k) : ∃! x : ↥(A i ∩ B i), sgn i i x = true := by
  obtain ⟨hp, hn⟩ := (normalizedExcess_eq_zero_iff D).mp h i i
  simp at hp
  let z : Fin (D.pos i i) := ⟨0, by omega⟩
  refine ⟨D.points i i (.inl z), D.sign_pos i i z, ?_⟩
  intro x _
  obtain ⟨t, rfl⟩ := (D.points i i).surjective x
  cases t with
  | inl a =>
    have ha : a = z := Fin.ext (by have := a.isLt; change a.val = 0; omega)
    rw [ha]
  | inr b => have := b.isLt; omega

example {k : ℕ} {X : Type*} {A B : Fin k → Set X}
    {sgn : (i j : Fin k) → ↥(A i ∩ B j) → Bool} (D : SignedIncidence A B sgn)
    (h : D.excess = 0) {i j : Fin k} (hij : i ≠ j) : IsEmpty ↥(A i ∩ B j) := by
  obtain ⟨hp, hn⟩ := (normalizedExcess_eq_zero_iff D).mp h i j
  simp [hij] at hp
  refine ⟨fun x => ?_⟩
  cases (D.points i j).symm x with
  | inl a => have := a.isLt; omega
  | inr b => have := b.isLt; omega

abbrev start2 := tabulate !![2,0; 1,1] !![1,0; 1,0] (by decide)
abbrev direct2 := tabulate !![1,0; 2,1] !![0,0; 2,0] (by decide)
abbrev cleared2 := tabulate !![1,0; 1,1] !![0,0; 1,0] (by decide)

abbrev start3 := tabulate !![2,0,0; 1,1,0; 0,1,1] !![1,0,0; 1,0,0; 0,1,0] (by decide)
abbrev direct3 := tabulate !![1,0,0; 2,1,0; 2,1,1] !![0,0,0; 2,0,0; 2,1,0] (by decide)
abbrev cleared3 := tabulate !![1,0,0; 1,1,0; 0,1,1] !![0,0,0; 1,0,0; 0,1,0] (by decide)

example : [start2, direct2, cleared2].map (fun d => d.diagram.excess) = [4,4,2] := by decide
example : [start3, direct3, cleared3].map (fun d => d.diagram.excess) = [6,10,4] := by decide

/-- One belt hit of sign s uses a donor of orientation -s after deleting its positive foot. -/
def offspring (d : HandleIncidenceLevel) (i j : Fin d.rank) (s : Bool) : ℕ × ℕ :=
  let p := d.diagram.pos i j - (if i = j then 1 else 0)
  let n := d.diagram.neg i j
  if s then (n,p) else (p,n)

/-- A positive preliminary parallel keeps the entire donor column. -/
def initialHits (i : Fin 3) : ℕ × ℕ := (start3.diagram.pos i 1, start3.diagram.neg i 1)

example : (List.finRange 3).map initialHits = [(0,0),(1,0),(1,1)] := by decide
example : initialHits 2 + offspring start3 2 1 true = (2,2) := by decide
example : ∀ i : Fin 3, ∀ s : Bool, offspring start3 i 2 s = (0,0) := by decide

/-- Keep the identity of each donor crossing through the reversal. At row 3
the two physical signs are exchanged even though their counts coincide. -/
def copySign (source donor : Bool) : Bool := if source then !donor else donor

example : [true,false].map (copySign true) = [false,true] ∧
    [true,false].map (copySign false) = [true,false] ∧
    ([true,false] ++ [true,false].map (copySign true)).count true = 2 ∧
    ([true,false] ++ [true,false].map (copySign true)).count false = 2 := by decide

/-- After cancelling the target pair, each unresolved disk hit contributes one point
of each sign in column 1 (Lean index 0). This is evaluated on every row and column. -/
def postMove {k : ℕ} (counts : Counts k) (hits : Fin k → ℕ) : Counts k := fun i j =>
  counts i j - (if i.val = 0 ∧ j.val = 0 then 1 else 0) + (if j.val = 0 then hits i else 0)

example : ∀ i j : Fin 2,
    postMove start2.diagram.pos ![0,1] i j = direct2.diagram.pos i j ∧
    postMove start2.diagram.neg ![0,1] i j = direct2.diagram.neg i j ∧
    postMove start2.diagram.pos (fun _ => 0) i j = cleared2.diagram.pos i j ∧
    postMove start2.diagram.neg (fun _ => 0) i j = cleared2.diagram.neg i j := by decide

example : ∀ i j : Fin 3,
    postMove start3.diagram.pos (fun r => (initialHits r).1 + (initialHits r).2) i j =
      direct3.diagram.pos i j ∧
    postMove start3.diagram.neg (fun r => (initialHits r).1 + (initialHits r).2) i j =
      direct3.diagram.neg i j ∧
    postMove start3.diagram.pos (fun _ => 0) i j = cleared3.diagram.pos i j ∧
    postMove start3.diagram.neg (fun _ => 0) i j = cleared3.diagram.neg i j := by decide

abbrev feedback := tabulate !![1,0,0; 0,1,1; 0,1,1] !![0,0,0; 0,0,1; 0,1,0] (by decide)
example : ∀ s : Bool, offspring feedback 2 1 s = (1,1) ∧ offspring feedback 1 2 s = (1,1) ∧
    offspring feedback 1 1 s = (0,0) ∧ offspring feedback 2 2 s = (0,0) ∧
    offspring feedback 0 1 s = (0,0) ∧ offspring feedback 0 2 s = (0,0) := by decide

inductive CycleStep : ℕ × ℕ → ℕ × ℕ → Prop where
  | fromFirst (a b : ℕ) : CycleStep (a+1,b) (a,b+2)
  | fromSecond (a b : ℕ) : CycleStep (a,b+1) (a+2,b)

example {u v : ℕ × ℕ} (step : CycleStep u v) : v.1 + v.2 = u.1 + u.2 + 1 := by
  cases step <;> dsimp <;> omega

example {u v : ℕ × ℕ} (path : Relation.ReflTransGen CycleStep u v)
    (initial : 0 < u.1 + u.2) : 0 < v.1 + v.2 := by
  induction path with
  | refl => exact initial
  | tail _ step _ => cases step <;> dsimp <;> omega

/-- The third state has positive excess and no outgoing edge. Only the first two
are reachable; the return from rank three to rank zero needs no fixed rank. -/
def testLevel : Fin 3 → HandleIncidenceLevel := ![start3,empty,direct2]
def testReturn (x y : Fin 3) := x = 0 ∧ y = 1

example : ∃ t, Relation.ReflTransGen testReturn 0 t ∧ (testLevel t).diagram.excess = 0 := by
  apply existsZeroExcess_of_returnDescent testLevel
  intro s reached pos
  have casesReached : s = 0 ∨ s = 1 := by
    induction reached with
    | refl => exact Or.inl rfl
    | tail _ step _ => exact Or.inr step.2
  rcases casesReached with rfl | rfl
  · exact ⟨1, ⟨rfl,rfl⟩, by decide⟩
  · exact False.elim ((by decide : ¬ 0 < (testLevel 1).diagram.excess) pos)

/-- Delete the one positive split pair. The survivor and added families are empty.
Taking every old slot as removed also checks the signs of the rank correction. -/
def deleteSingleton :
    SignedPointTransport singleton.diagram empty.diagram (Fin 1) (Fin 1)
      Empty singleton.diagram.Slot empty.diagram.Slot where
  oldRow := Function.Embedding.refl _
  newRow := ⟨Fin.elim0, fun x => Fin.elim0 x⟩
  oldColumn := Function.Embedding.refl _
  newColumn := ⟨Fin.elim0, fun x => Fin.elim0 x⟩
  before := Equiv.emptySum Empty _
  after := Equiv.emptySum Empty _
  row_agree := fun s => nomatch s
  column_agree := fun s => nomatch s
  sign_agree := fun s => nomatch s

example : (empty.diagram.excess : ℤ) - (singleton.diagram.excess : ℤ) = 0 := by
  rw [excessChange_of_signedPointTransport deleteSingleton]
  decide

/-- Label the common points first in each signed cell, as permitted by the two
enumerations. This placement fixes the old spectator finger and the positive feet. -/
abbrev Slots {k : ℕ} (p n : Counts k) := Σ i : Fin k, Σ j : Fin k, Fin (p i j) ⊕ Fin (n i j)

def includeSlots {k : ℕ} {p n p' n' : Counts k}
    (hp : ∀ i j, p i j ≤ p' i j) (hn : ∀ i j, n i j ≤ n' i j) :
    Slots p n ↪ Slots p' n' :=
  (Function.Embedding.refl _).sigmaMap fun i =>
    (Function.Embedding.refl _).sigmaMap fun j =>
      (Fin.castLEEmb (hp i j)).sumMap (Fin.castLEEmb (hn i j))

noncomputable def splitRange {S T : Type*} (e : S ↪ T) :
    S ⊕ ↥(Set.range e)ᶜ ≃ T := by
  classical
  exact ((Equiv.ofInjective e e.injective).sumCongr (Equiv.refl _)).trans
    (Equiv.Set.sumCompl (Set.range e))

/-- Both E08 branches retain exactly the signed points of the cleared ledger.
Two old points disappear in each branch; only the direct branch adds points. -/
private theorem rankThreeCensus (out : HandleIncidenceLevel) (hr : out.rank = 3)
    (h₁ : ∀ i j, cleared3.diagram.pos i j ≤ out.diagram.pos (Fin.cast hr.symm i) (Fin.cast hr.symm j))
    (h₂ : ∀ i j, cleared3.diagram.neg i j ≤ out.diagram.neg (Fin.cast hr.symm i) (Fin.cast hr.symm j)) :
    ∃ (Removed Added : Type) (_ : Fintype Removed) (_ : Fintype Added),
      Nonempty (SignedPointTransport start3.diagram out.diagram (Fin 3) (Fin 3)
        cleared3.diagram.Slot Removed Added) := by
  classical
  obtain ⟨k, X, A, B, sign, D⟩ := out
  change k = 3 at hr
  subst k
  let old := includeSlots (p := cleared3.diagram.pos) (n := cleared3.diagram.neg)
    (p' := start3.diagram.pos) (n' := start3.diagram.neg) (by decide) (by decide)
  let new := includeSlots h₁ h₂
  refine ⟨↥(Set.range old)ᶜ, ↥(Set.range new)ᶜ, inferInstance, inferInstance, ⟨?_⟩⟩
  exact {
    oldRow := Function.Embedding.refl _
    newRow := Function.Embedding.refl _
    oldColumn := Function.Embedding.refl _
    newColumn := Function.Embedding.refl _
    before := splitRange old
    after := splitRange new
    row_agree := fun _ => rfl
    column_agree := fun _ => rfl
    sign_agree := by rintro ⟨i,j,s | s⟩ <;> rfl }

/-- Read the cardinalities of the two exhaustive complements and check the E04
formula on each branch of the rank-three table. -/
private theorem rankThreeDelta (out : HandleIncidenceLevel) (hr : out.rank = 3)
    (h₁ : ∀ i j, cleared3.diagram.pos i j ≤ out.diagram.pos (Fin.cast hr.symm i) (Fin.cast hr.symm j))
    (h₂ : ∀ i j, cleared3.diagram.neg i j ≤ out.diagram.neg (Fin.cast hr.symm i) (Fin.cast hr.symm j)) :
    ∃ a : ℕ, (out.diagram.excess : ℤ) - start3.diagram.excess = a - (2 : ℤ) ∧
      Fintype.card out.diagram.Slot = 7 + a := by
  obtain ⟨Rem, Add, instR, instA, ⟨transport⟩⟩ := rankThreeCensus out hr h₁ h₂
  have before := Fintype.card_congr transport.before
  have after := Fintype.card_congr transport.after
  have old : Fintype.card start3.diagram.Slot = 9 := by decide
  have common : Fintype.card cleared3.diagram.Slot = 7 := by decide
  rw [Fintype.card_sum, common, old] at before
  rw [Fintype.card_sum, common] at after
  have change := excessChange_of_signedPointTransport transport
  refine ⟨Fintype.card Add, ?_, after.symm⟩
  have rem : Fintype.card Rem = 2 := by omega
  simpa [rem, hr] using change

example : ∃ a : ℕ, (direct3.diagram.excess : ℤ) - start3.diagram.excess = a - (2 : ℤ) ∧ a = 6 := by
  obtain ⟨a,h,hc⟩ := rankThreeDelta direct3 rfl (by decide) (by decide)
  have card : Fintype.card direct3.diagram.Slot = 13 := by decide
  exact ⟨a,h,by omega⟩

example : ∃ a : ℕ, (cleared3.diagram.excess : ℤ) - start3.diagram.excess = a - (2 : ℤ) ∧ a = 0 := by
  obtain ⟨a,h,hc⟩ := rankThreeDelta cleared3 rfl (by decide) (by decide)
  have card : Fintype.card cleared3.diagram.Slot = 7 := by decide
  exact ⟨a,h,by omega⟩

end SmoothPoincare.MasterTwo.HandleReplay
