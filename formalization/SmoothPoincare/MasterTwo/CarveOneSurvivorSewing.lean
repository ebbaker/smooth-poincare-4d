import DifferentialGeometry.Topology.Attachment.Commutation

/-! # Sewing the two faces of a common block

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 19-E02 one-survivor request, base `67d962dafe80` with the R04 transport
return, and CRV B03. Actual serving variant and effort unavailable.

`P` is the coordinate puncture, `B` the common block and `Q` the unchanged
piece. `S` and `D` index the puncture sphere and attaching disk. The sewing
is in the topological category and takes both face parametrizations as input.
The geometric placements and compatibility of smooth charts at the rim are
separate inputs to the comparison of the two compact exteriors.
-/

open DifferentialGeometry.Topology

namespace SmoothPoincare.MasterTwo

variable {S D P B Q : Type*} [TopologicalSpace P] [TopologicalSpace B] [TopologicalSpace Q]
  (punctureFace : S → P) (blockPuncture : S → B)
  (unchangedFace : D → Q) (blockAttaching : D → B)

local notation "attachingAfterPuncture" => adjunctionLower (i := punctureFace)
  blockPuncture ∘ blockAttaching
local notation "punctureAfterAttaching" => adjunctionLower (i := unchangedFace)
  blockAttaching ∘ blockPuncture

local notation "punctureFirstP" => adjunctionLower (i := unchangedFace) attachingAfterPuncture ∘
  adjunctionCell punctureFace blockPuncture
local notation "punctureFirstBlock" => adjunctionLower (i := unchangedFace) attachingAfterPuncture ∘
  adjunctionLower (i := punctureFace) blockPuncture
local notation "punctureFirstQ" => adjunctionCell unchangedFace attachingAfterPuncture

local notation "attachingFirstP" => adjunctionCell punctureFace punctureAfterAttaching
local notation "attachingFirstBlock" => adjunctionLower (i := punctureFace) punctureAfterAttaching ∘
  adjunctionLower (i := unchangedFace) blockAttaching
local notation "attachingFirstQ" => adjunctionLower (i := punctureFace) punctureAfterAttaching ∘
  adjunctionCell unchangedFace blockAttaching

/-- The two ways to sew `P` and `Q` to `B` give the same marked quotient.
Each map descends from the identity on the three named pieces. -/
def carveOneSurvivorSewing :
    AdjunctionSpace unchangedFace attachingAfterPuncture ≃ₜ
      AdjunctionSpace punctureFace punctureAfterAttaching :=
  adjunctionAttachmentsHomeomorphComm punctureFace blockPuncture unchangedFace blockAttaching

local notation "sewing" => carveOneSurvivorSewing punctureFace blockPuncture unchangedFace blockAttaching

theorem carveOneSurvivorSewing_puncture (p : P) :
    sewing (punctureFirstP p) = attachingFirstP p ∧
      (sewing).symm (attachingFirstP p) = punctureFirstP p :=
  ⟨rfl, rfl⟩

theorem carveOneSurvivorSewing_block (b : B) :
    sewing (punctureFirstBlock b) = attachingFirstBlock b ∧
      (sewing).symm (attachingFirstBlock b) = punctureFirstBlock b :=
  ⟨rfl, rfl⟩

theorem carveOneSurvivorSewing_unchanged (q : Q) :
    sewing (punctureFirstQ q) = attachingFirstQ q ∧
      (sewing).symm (attachingFirstQ q) = punctureFirstQ q :=
  ⟨rfl, rfl⟩

/-- Read the puncture mark using the block in the domain and the puncture in
the codomain, and likewise for the inverse. -/
theorem carveOneSurvivorSewing_punctureFace (s : S) :
    sewing (punctureFirstBlock (blockPuncture s)) = attachingFirstP (punctureFace s) ∧
      (sewing).symm (attachingFirstBlock (blockPuncture s)) = punctureFirstP (punctureFace s) :=
  ⟨(adjunction_coherence punctureFace punctureAfterAttaching s).symm,
    congrArg (adjunctionLower (i := unchangedFace) attachingAfterPuncture)
      (adjunction_coherence punctureFace blockPuncture s).symm⟩

/-- Every attaching mark is read the same from the common block and from the
unchanged piece, in both orders. The domain includes any rim marks of `D`. -/
theorem carveOneSurvivorSewing_attachingFace (d : D) :
    sewing (punctureFirstBlock (blockAttaching d)) = attachingFirstQ (unchangedFace d) ∧
      (sewing).symm (attachingFirstBlock (blockAttaching d)) = punctureFirstQ (unchangedFace d) :=
  ⟨congrArg (adjunctionLower (i := punctureFace) punctureAfterAttaching)
      (adjunction_coherence unchangedFace blockAttaching d).symm,
    (adjunction_coherence unchangedFace attachingAfterPuncture d).symm⟩

/-- Both directions read back each supplied collar parameter. A signed collar
can use the sum on the respective seam to specify the representative on each
side. The parameter types can be restricted to the chart domains. At zero,
the face theorems identify the choices whenever the inputs give the face marks. -/
theorem carveOneSurvivorSewing_collars {PunctureMark AttachingMark : Type*}
    (punctureCollar : PunctureMark → P ⊕ B) (attachingCollar : AttachingMark → B ⊕ Q) :
    sewing ∘ Sum.elim punctureFirstP punctureFirstBlock ∘ punctureCollar =
        Sum.elim attachingFirstP attachingFirstBlock ∘ punctureCollar ∧
      (sewing).symm ∘ Sum.elim attachingFirstP attachingFirstBlock ∘ punctureCollar =
        Sum.elim punctureFirstP punctureFirstBlock ∘ punctureCollar ∧
      sewing ∘ Sum.elim punctureFirstBlock punctureFirstQ ∘ attachingCollar =
        Sum.elim attachingFirstBlock attachingFirstQ ∘ attachingCollar ∧
      (sewing).symm ∘ Sum.elim attachingFirstBlock attachingFirstQ ∘ attachingCollar =
        Sum.elim punctureFirstBlock punctureFirstQ ∘ attachingCollar := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · funext mark
    simp only [Function.comp_apply]
    cases punctureCollar mark <;> rfl
  · funext mark
    simp only [Function.comp_apply]
    cases punctureCollar mark <;> rfl
  · funext mark
    simp only [Function.comp_apply]
    cases attachingCollar mark <;> rfl
  · funext mark
    simp only [Function.comp_apply]
    cases attachingCollar mark <;> rfl

end SmoothPoincare.MasterTwo
