import SmoothPoincare.QAF.MonopoleCriticalCounts

/-! # Contact-cone comparison at the negative inner generators

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
E13-G, checkout `d0e3292c` with the working E13 count modules. Actual serving
model and effort unavailable. Echeverria, arXiv:1808.06564v2, §5 and §6,
especially (53)–(54). Coefficient evaluation and the independent inner contact
count come from the given negative boundary complex. Stretching parity, the
large-cone gluing bijections and the continuation boundary are geometric inputs.
-/

noncomputable section

open CategoryTheory DifferentialGeometry TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝔽" => ZMod 2
set_option backward.isDefEq.respectTransparency false

/-- A generator in either check summand, with its actual degree. -/
abbrev MonopoleCriticalPoints.CheckGenerator (G : MonopoleCriticalPoints) :=
  (j : ℤ) × (G.irreducible j ⊕ G.stable j)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {Y : ContactBoundaryGerm I M}

namespace NegativeMonopoleEnd

variable (E : NegativeMonopoleEnd Y)

private def checkChainCoefficient :
    E.checkComplex.X₂ →ₗ[𝔽] (E.critical.CheckGenerator → 𝔽) where
  toFun x
    | ⟨j, .inl b⟩ => x.1.val j b
    | ⟨j, .inr b⟩ => x.2.val j b
  map_add' x y := by
    funext i
    rcases i with ⟨j, b | b⟩ <;> rfl
  map_smul' r x := by
    funext i
    rcases i with ⟨j, b | b⟩ <;> rfl

/-- Evaluate the underlying completed chain at a degree and check generator. -/
def checkCoefficient : E.checkComplex.cycles →ₗ[𝔽] (E.critical.CheckGenerator → 𝔽) :=
  E.checkChainCoefficient.comp E.checkComplex.iCycles.hom

theorem checkCoefficient_injective : Function.Injective E.checkCoefficient := by
  intro x y h
  apply (ModuleCat.mono_iff_injective E.checkComplex.iCycles).mp inferInstance
  apply Prod.ext
  · apply Subtype.ext
    funext j b
    exact congrFun h ⟨j, .inl b⟩
  · apply Subtype.ext
    funext j b
    exact congrFun h ⟨j, .inr b⟩

/-- The inner cone spaces used for the contact cycle before the cobordism. -/
def contactModuli : E.critical.CheckGenerator → FintypeCat.{0}
  | ⟨j, .inl b⟩ => E.contactO.moduli j b
  | ⟨j, .inr b⟩ => E.contactS.moduli j b

theorem checkCoefficient_contactCycle (i : E.critical.CheckGenerator) :
    E.checkCoefficient E.contactCycle i = Nat.card (E.contactModuli i) := by
  rcases i with ⟨j, b | b⟩
  · change (E.checkComplex.iCycles E.contactCycle).1.val j b = _
    rw [E.contactCycle_coefficients]
    rfl
  · change (E.checkComplex.iCycles E.contactCycle).2.val j b = _
    rw [E.contactCycle_coefficients]
    rfl

end NegativeMonopoleEnd

/-- The comparison inputs after fixing the coefficient system and the inner
contact moduli. The two families have their own cycles and boundary chains. -/
structure CriticalContactConeData (E : NegativeMonopoleEnd Y)
    (mapped : E.checkComplex.cycles) where
  mixed : E.checkComplex.cycles
  large : E.checkComplex.cycles
  stretchingChain : E.checkComplex.X₁
  continuationChain : E.checkComplex.X₁
  mappedEnds : E.critical.CheckGenerator → FintypeCat.{0}
  mixedEnds : E.critical.CheckGenerator → FintypeCat.{0}
  brokenEnds : E.critical.CheckGenerator → FintypeCat.{0}
  mapped_count : ∀ i, E.checkCoefficient mapped i = Nat.card (mappedEnds i)
  mixed_count : ∀ i, E.checkCoefficient mixed i = Nat.card (mixedEnds i)
  broken_count : ∀ i, E.checkCoefficient (E.checkComplex.toCycles stretchingChain) i =
    Nat.card (brokenEnds i)
  ends_even : ∀ i, Even (Nat.card (mappedEnds i) + Nat.card (mixedEnds i) + Nat.card (brokenEnds i))
  dilatedModuli : E.critical.CheckGenerator → FintypeCat.{0}
  dilated_count : ∀ i, E.checkCoefficient large i = Nat.card (dilatedModuli i)
  cone_gluing : ∀ i, dilatedModuli i ≃ E.contactModuli i
  continuation : mixed - large = E.checkComplex.toCycles continuationChain

/-- Use the independently constructed contact cycle in the existing chain
comparison. The two boundary comparisons remain the inputs of this constructor.
-/
def CriticalContactConeData.toContactConeCounts {E : NegativeMonopoleEnd Y}
    {mapped : E.checkComplex.cycles} (G : CriticalContactConeData E mapped)
    (S : E.SphereCoordinates) : ContactConeCounts (E.sphereChains S) mapped where
  generator := E.critical.CheckGenerator
  coefficient := E.checkCoefficient
  separates := E.checkCoefficient_injective
  mixed := G.mixed
  large := G.large
  stretchingChain := G.stretchingChain
  continuationChain := G.continuationChain
  mappedEnds := G.mappedEnds
  mixedEnds := G.mixedEnds
  brokenEnds := G.brokenEnds
  mapped_count := G.mapped_count
  mixed_count := G.mixed_count
  broken_count := G.broken_count
  ends_even := G.ends_even
  dilatedModuli := G.dilatedModuli
  innerModuli := E.contactModuli
  dilated_count := G.dilated_count
  contact_count := E.checkCoefficient_contactCycle
  cone_gluing := G.cone_gluing
  continuation := G.continuation

end SmoothPoincare.QAF
