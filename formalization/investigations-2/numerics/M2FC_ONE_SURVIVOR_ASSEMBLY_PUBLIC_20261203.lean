import SmoothPoincare

/-! Public replay of owner 19-E02 coordinate assembly, 3 December 2026.
Prepared for Edward B. Baker III with OpenAI Codex assistance. Inputs are
the one-survivor request, R04 transport return and CRV B03. Base `67d962dafe80`.
Actual serving variant and effort unavailable. -/

open DifferentialGeometry.Topology SmoothPoincare.MasterTwo.OneSurvivor

namespace M2FCOneSurvivorAssemblyReplay

#check PunctureSphere
#print axioms PunctureSphere
#check AttachingDisk
#print axioms AttachingDisk
#check sourcePunctureFace
#print axioms sourcePunctureFace
#check targetAttachingFace
#print axioms targetAttachingFace
#check sourceFaces
#print axioms sourceFaces
#check targetFaces
#print axioms targetFaces
#check targetFaces_puncture_iff
#print axioms targetFaces_puncture_iff
#check targetFaces_attaching_iff
#print axioms targetFaces_attaching_iff
#check exteriorFaces
#print axioms exteriorFaces
#check assembledHomeomorph
#print axioms assembledHomeomorph
#check assembledHomeomorph_exterior
#print axioms assembledHomeomorph_exterior
#check assembledHomeomorph_block
#print axioms assembledHomeomorph_block
#check assembledHomeomorph_puncture
#print axioms assembledHomeomorph_puncture
#check assembledHomeomorph_attaching
#print axioms assembledHomeomorph_attaching
#check assembledHomeomorph_attachingCollar
#print axioms assembledHomeomorph_attachingCollar

private def coreMark (_ : PunctureSphere) : Unit := ()
private def unchangedMark (_ : AttachingDisk) : Bool := false

private noncomputable def puncturePole : PunctureSphere := ⟨(0, 2), by norm_num [square]⟩
private noncomputable def rimMark : AttachingDisk :=
  ⟨EuclideanSpace.single (0 : Fin 3) (1 : ℝ), by simp⟩
private noncomputable def collarPoint : targetBlock :=
  ⟨(0, 7 / 2), by norm_num [targetBlock, square, offset]⟩

example : (blockHomeomorph (sourcePunctureFace puncturePole)).val = (0, 3) := by
  change exchange (0, 2) = (0, 3)
  apply Prod.ext <;> norm_num [exchange, square, offset]

example : (targetAttachingFace rimMark).val = ((4 : ℝ) • rimMark.val, 0) := by
  change (4 : ℝ) • SmoothPoincare.MasterTwo.CarveOneSurvivorShell.hemisphere rimMark.val = _
  rw [SmoothPoincare.MasterTwo.CarveOneSurvivorShell.hemisphere_rim (by simp [rimMark])]
  ext <;> simp

example : (blockHomeomorph.symm collarPoint).val = (0, 9 / 5) := by
  change exchange (0, 7 / 2) = (0, 9 / 5)
  apply Prod.ext <;> norm_num [exchange, square, offset]

-- This collar point is distinct from either face in the concrete block.
example : (¬ ∃ z : PunctureSphere, targetFaces (Sum.inl z) = collarPoint) ∧
    (¬ ∃ u : AttachingDisk, targetFaces (Sum.inr u) = collarPoint) := by
  rw [targetFaces_puncture_iff, targetFaces_attaching_iff]
  norm_num [collarPoint, offset, square]

-- The off-seam part of Q is fixed in both directions.
example :
    assembledHomeomorph coreMark unchangedMark
        (adjunctionLower (i := sourceFaces) (exteriorFaces coreMark unchangedMark) (Sum.inr true)) =
      adjunctionLower (i := targetFaces) (exteriorFaces coreMark unchangedMark) (Sum.inr true) ∧
    (assembledHomeomorph coreMark unchangedMark).symm
        (adjunctionLower (i := targetFaces) (exteriorFaces coreMark unchangedMark) (Sum.inr true)) =
      adjunctionLower (i := sourceFaces) (exteriorFaces coreMark unchangedMark) (Sum.inr true) :=
  assembledHomeomorph_exterior coreMark unchangedMark (Sum.inr true)

example :
    (assembledHomeomorph coreMark unchangedMark).symm
        (adjunctionCell targetFaces (exteriorFaces coreMark unchangedMark) (targetAttachingFace rimMark)) =
      adjunctionLower (i := sourceFaces) (exteriorFaces coreMark unchangedMark) (Sum.inr false) :=
  (assembledHomeomorph_attaching coreMark unchangedMark rimMark).2

end M2FCOneSurvivorAssemblyReplay
