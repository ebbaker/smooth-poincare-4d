import SmoothPoincare
import Lean.Data.Json
import Mathlib.Data.List.Defs

/-! Public replay of the 19/B46 marked meridian, 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. The input is the fixed
assignment on B44 digest `dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82`.
Actual serving model and effort unavailable. Run from `formalization/`.
The I/O check reads witness fields. The kernel theorem retains its relator
hypothesis. E80 independently evaluates the raw relators.
-/

open Lean
open SmoothPoincare.MasterTwo.MarkedMeridianWitness

namespace M2FCB46MeridianReplay

#check SignedWord
#print axioms SignedWord
#check relatorSet
#print axioms relatorSet
#check evalWord
#print axioms evalWord
#check freeGroupLift_mk_eq_evalWord
#print axioms freeGroupLift_mk_eq_evalWord
#check presentationHom
#print axioms presentationHom
#check presentationHom_of
#print axioms presentationHom_of
#check presentationHom_mk
#print axioms presentationHom_mk
#check markedWord_ne_one
#print axioms markedWord_ne_one
#check markedGenerator_ne_one
#print axioms markedGenerator_ne_one
#check b46PositiveMeridianIndex
#print axioms b46PositiveMeridianIndex
#check b46PositiveMeridianPerm
#print axioms b46PositiveMeridianPerm
#check b46PositiveMeridianPerm_oneLine
#print axioms b46PositiveMeridianPerm_oneLine
#check b46PositiveMeridianPerm_sign
#print axioms b46PositiveMeridianPerm_sign
#check b46PositiveMeridianPerm_cube
#print axioms b46PositiveMeridianPerm_cube
#check b46PositiveMeridianPerm_ne_one
#print axioms b46PositiveMeridianPerm_ne_one
#check b46PositiveMeridian
#print axioms b46PositiveMeridian
#check b46PositiveMeridian_ne_one
#print axioms b46PositiveMeridian_ne_one
#check b46PositiveMeridian_order
#print axioms b46PositiveMeridian_order
#check b46_detectedPositiveMeridian
#print axioms b46_detectedPositiveMeridian

example : b46PositiveMeridianIndex.val + 1 = 32 := rfl

example (assignment : α → G) [Group G] (x : α) :
    evalWord assignment [(x, true), (x, false)] = 1 := by
  simp [evalWord]

private def inversionCount : List Nat → Nat
  | [] => 0
  | x :: xs => xs.countP (· < x) + inversionCount xs

private def witnessPalette : List (List Nat) :=
  ((([0, 1, 2, 3, 4] : List Nat).permutations').filter
    (fun p => inversionCount p % 2 == 0)).mergeSort (fun p q => !(q.lex p))

private def witnessFields (raw : String) : Except String Unit := do
  let json ← Json.parse raw
  let markedHash ← json.getObjValAs? String "marked_hash"
  let colors ← json.getObjValAs? (List Nat) "assignment"
  let image ← json.getObjValAs? (List Nat) "h_one_line"
  unless markedHash == "dddc5892c991181ae9f10e3dddde92c40ee00d38dab7c81d1999f7c9cc803a82" do
    throw "unexpected marked digest in B46 witness"
  unless colors.length == 61 && colors.all (· < witnessPalette.length) do
    throw "unexpected candidate palette in B46 witness"
  let rootImage := colors.head?.bind fun color => witnessPalette[color]?
  unless rootImage == some image && image == List.ofFn (fun i => (b46PositiveMeridianPerm i).val) do
    throw "positive image disagrees with the B46 witness"

#eval show IO Unit from do
  let raw ← IO.FS.readFile "../papers/master-2/numerics/m2c_b46_witness.json"
  match witnessFields raw with
  | .ok () => IO.println "B46 witness fields agree with the checked positive image."
  | .error e => throw (IO.userError e)

end M2FCB46MeridianReplay
