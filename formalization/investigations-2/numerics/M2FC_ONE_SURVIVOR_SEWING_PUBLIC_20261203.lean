import SmoothPoincare

/-! Public replay of owner 19-E02 common-block sewing, 3 December 2026.
Prepared for Edward B. Baker III with OpenAI Codex assistance. Inputs are
`67d962dafe80`, the R04 transport return and the one-survivor request.
The pin for DifferentialGeometry is `788efe978944`. Actual serving variant
and effort unavailable. The control sews three intervals end to end.
-/

open DifferentialGeometry.Topology SmoothPoincare.MasterTwo

namespace M2FCOneSurvivorSewingReplay

#check carveOneSurvivorSewing
#print axioms carveOneSurvivorSewing
#check carveOneSurvivorSewing_puncture
#print axioms carveOneSurvivorSewing_puncture
#check carveOneSurvivorSewing_block
#print axioms carveOneSurvivorSewing_block
#check carveOneSurvivorSewing_unchanged
#print axioms carveOneSurvivorSewing_unchanged
#check carveOneSurvivorSewing_punctureFace
#print axioms carveOneSurvivorSewing_punctureFace
#check carveOneSurvivorSewing_attachingFace
#print axioms carveOneSurvivorSewing_attachingFace
#check carveOneSurvivorSewing_collars
#print axioms carveOneSurvivorSewing_collars

private def zeroEnd : Unit → unitInterval := fun _ ↦ 0
private def oneEnd : Unit → unitInterval := fun _ ↦ 1

local notation "afterPuncture" => adjunctionLower (i := oneEnd) zeroEnd ∘ oneEnd
local notation "afterAttaching" => adjunctionLower (i := zeroEnd) oneEnd ∘ zeroEnd
local notation "punctureFirstP" => adjunctionLower (i := zeroEnd) afterPuncture ∘
  adjunctionCell oneEnd zeroEnd
local notation "punctureFirstBlock" => adjunctionLower (i := zeroEnd) afterPuncture ∘
  adjunctionLower (i := oneEnd) zeroEnd
local notation "punctureFirstQ" => adjunctionCell zeroEnd afterPuncture
local notation "attachingFirstP" => adjunctionCell oneEnd afterAttaching
local notation "attachingFirstBlock" => adjunctionLower (i := oneEnd) afterAttaching ∘
  adjunctionLower (i := zeroEnd) oneEnd
local notation "attachingFirstQ" => adjunctionLower (i := oneEnd) afterAttaching ∘
  adjunctionCell zeroEnd oneEnd
local notation "sewing" => carveOneSurvivorSewing oneEnd zeroEnd zeroEnd oneEnd

-- Read the middle interval as [1, 2] and the last as [2, 3].
private noncomputable def readBand : AdjunctionSpace zeroEnd oneEnd → ℝ :=
  Quot.lift (Sum.elim (fun t : unitInterval ↦ 2 + (t : ℝ)) (fun t ↦ 1 + (t : ℝ))) (by
    rintro _ _ ⟨_, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ <;> norm_num [zeroEnd, oneEnd])

private noncomputable def readSewn : AdjunctionSpace oneEnd afterAttaching → ℝ :=
  Quot.lift (Sum.elim (fun t : unitInterval ↦ (t : ℝ)) readBand) (by
    rintro _ _ ⟨_, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
    · change (1 : ℝ) = 1 + 0
      norm_num
    · change (1 : ℝ) + 0 = 1
      norm_num)

private noncomputable def quarter : unitInterval := ⟨1 / 4, by constructor <;> norm_num⟩
private noncomputable def halfway : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩
private noncomputable def threeQuarters : unitInterval := ⟨3 / 4, by constructor <;> norm_num⟩

-- The two seams use different endpoints, and each order gives the same seam values.
example :
    sewing (punctureFirstBlock 0) = attachingFirstP 1 ∧
    (sewing).symm (attachingFirstBlock 0) = punctureFirstP 1 ∧
    sewing (punctureFirstBlock 1) = attachingFirstQ 0 ∧
    (sewing).symm (attachingFirstBlock 1) = punctureFirstQ 0 :=
  ⟨(carveOneSurvivorSewing_punctureFace oneEnd zeroEnd zeroEnd oneEnd ()).1,
    (carveOneSurvivorSewing_punctureFace oneEnd zeroEnd zeroEnd oneEnd ()).2,
    carveOneSurvivorSewing_attachingFace oneEnd zeroEnd zeroEnd oneEnd ()⟩

-- Read both sides of each seam. Parameters count away from the seam.
example :
    readSewn (sewing (punctureFirstP threeQuarters)) = 3 / 4 ∧
    readSewn (sewing (punctureFirstBlock quarter)) = 5 / 4 ∧
    readSewn (sewing (punctureFirstBlock threeQuarters)) = 7 / 4 ∧
    readSewn (sewing (punctureFirstQ quarter)) = 9 / 4 := by
  change (3 / 4 : ℝ) = 3 / 4 ∧ 1 + 1 / 4 = 5 / 4 ∧ 1 + 3 / 4 = 7 / 4 ∧ 2 + 1 / 4 = 9 / 4
  norm_num

example :
    (sewing).symm (attachingFirstP threeQuarters) = punctureFirstP threeQuarters ∧
    (sewing).symm (attachingFirstBlock quarter) = punctureFirstBlock quarter ∧
    (sewing).symm (attachingFirstBlock threeQuarters) = punctureFirstBlock threeQuarters ∧
    (sewing).symm (attachingFirstQ quarter) = punctureFirstQ quarter :=
  ⟨rfl, rfl, rfl, rfl⟩

-- The midpoint remains outside both seams and is returned pointwise.
example :
    sewing (punctureFirstBlock halfway) ≠ attachingFirstP 1 ∧
    sewing (punctureFirstBlock halfway) ≠ attachingFirstQ 0 ∧
    (sewing).symm (attachingFirstBlock halfway) = punctureFirstBlock halfway := by
  refine ⟨?_, ?_, rfl⟩
  · intro h
    have hread := congrArg readSewn h
    change (1 : ℝ) + 1 / 2 = 1 at hread
    norm_num at hread
  · intro h
    have hread := congrArg readSewn h
    change (1 : ℝ) + 1 / 2 = 2 + 0 at hread
    norm_num at hread

end M2FCOneSurvivorSewingReplay
