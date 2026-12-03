import SmoothPoincare

/-! # Independent kernel replay of the B42 moving split-handle ledger

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Bounded reader routing GPT-6.2 Sol/ultra. Independent serving telemetry is unavailable.
The E56 request freezes checkout b707ea99dfa8 and the original outward minus
n = 2 Miller–Schupp diagram. The two relators are the signed slots of
`papers/investigations-2/05_certificates/numerics/e06_handles.json`
(SHA-256 f898a239259886909d3831361a4fc93c908ac7198e65dd1bf4f3750d26fe5f21).
The ledger is `papers/master-2/numerics/m2c_b42_split_handle.json`
(SHA-256 0fb5da6ebdfa081d436e9ae04f3fdb31cd882c62f0afea15d187d914b9de5a96).
Read uppercase as inverse, and a ledger entry as the signed relator conjugated
by the given path. The Lean kernel reduces the frozen word directly by Mathlib's
constructive `FreeGroup.reduce`, independently of the producer's Britton algorithm.

The missing geometric input is a framing-preserving geometric first cancellation
in the actual slid diagram, with a single geometric passage through the chosen
1-handle and the remaining framed diagram and boundary data carried along.
-/

namespace M2FCB42SplitWordReplay

abbrev Word := List (Bool × Bool)
abbrev Slide := String × ℤ

/-- The first Bool is the generator (false = x, true = y).
The second Bool is the exponent sign (true = positive). -/
def parse (word : String) : Word :=
  word.toList.map fun c => (c == 'y' || c == 'Y', c == 'x' || c == 'y')

def r₁ : Word := parse "XyyxYYY"
def r₂ : Word := parse "XyxxYXX"

def firstSlides : List Slide := [
  ("XXXXXXXXXXXXXXXXXXXXXXXXyy", -1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXXXXX", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXX", -1)]

def secondSlides : List Slide := [
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXYx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXYx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXYx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXyyXYYx", -1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXyyXYxxYx", -1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXyyXYxxxxYx", -1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXyyXYx", -1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXyyxYx", -1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXyx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXXXyxxxx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyXXXX", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyX", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyyxx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXXXyxxxx", 1),
  ("XXXXXXXXXXXXXXXXXXXXXXXX", 1),
  ("XXXXXXXXXXXXXXXXXXXXX", 1),
  ("XXXXXXXXXXXXXXXXXX", 1),
  ("XXXXXXXXXXXXXXXXYx", -1),
  ("XXXXXXXXXXXXXXYx", -1),
  ("XXXXXXXXXXXXYx", -1),
  ("XXXXXXXXXXYx", -1),
  ("XXXXXXXXYx", -1),
  ("XXXXXXYx", -1),
  ("XXXXYx", -1),
  ("XXYx", -1)]

private def validWord (word : String) : Bool :=
  word.toList.all fun c => c == 'x' || c == 'X' || c == 'y' || c == 'Y'

private def validSlide (slide : Slide) : Bool :=
  validWord slide.1 && (slide.2 == -1 || slide.2 == 1)

theorem ledgerSignsAndCounts :
    firstSlides.length = 3 ∧ secondSlides.length = 26 ∧
    firstSlides.map Prod.snd = [-1, 1, -1] ∧
    secondSlides.map Prod.snd =
      List.replicate 3 1 ++ List.replicate 5 (-1) ++
        List.replicate 10 1 ++ List.replicate 8 (-1) ∧
    validWord "XyyxYYY" = true ∧ validWord "XyxxYXX" = true ∧
    (firstSlides ++ secondSlides).all validSlide = true := by decide

def signedWord (relator : Word) (slide : Slide) : Word :=
  let path := parse slide.1
  let signedRelator := if slide.2 = -1 then FreeGroup.invRev relator else relator
  path ++ signedRelator ++ FreeGroup.invRev path

def slideProduct (relator : Word) (slides : List Slide) : FreeGroup Bool :=
  (slides.map fun slide =>
    let path := FreeGroup.mk (parse slide.1)
    let signedRelator := if slide.2 = -1 then (FreeGroup.mk relator)⁻¹ else FreeGroup.mk relator
    path * signedRelator * path⁻¹).prod

private theorem slideProduct_eq_mk (relator : Word) (slides : List Slide) :
    slideProduct relator slides = FreeGroup.mk (slides.flatMap (signedWord relator)) := by
  induction slides with
  | nil => rfl
  | cons slide slides ih =>
    change _ * slideProduct relator slides =
      FreeGroup.mk (signedWord relator slide ++ slides.flatMap (signedWord relator))
    rw [ih]
    by_cases hs : slide.2 = -1 <;> simp [signedWord, hs]

def totalWord : Word := firstSlides.flatMap (signedWord r₁) ++ secondSlides.flatMap (signedWord r₂)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
/-- The raw concatenation of the 29 independently read signed conjugates
reduces to the single original positive y letter. -/
theorem ledgerReducedWord : FreeGroup.reduce totalWord = [(true, true)] := by decide

/-- The exact ledger identity in the original free group on x and y. -/
theorem ledgerInFreeGroup :
    slideProduct r₁ firstSlides * slideProduct r₂ secondSlides = FreeGroup.of true := by
  rw [slideProduct_eq_mk, slideProduct_eq_mk, FreeGroup.mul_mk]
  exact FreeGroup.reduce.exact ledgerReducedWord

/-- In the ledger order, the 26 second-relator factors spell the discrepancy
between the three first-relator factors and the target generator. -/
theorem ledgerDiscrepancy :
    slideProduct r₂ secondSlides = (slideProduct r₁ firstSlides)⁻¹ * FreeGroup.of true := by
  rw [← ledgerInFreeGroup, ← mul_assoc, inv_mul_cancel, one_mul]

#check ledgerInFreeGroup
#print axioms ledgerSignsAndCounts
#print axioms ledgerReducedWord
#print axioms ledgerInFreeGroup
#print axioms ledgerDiscrepancy

end M2FCB42SplitWordReplay
