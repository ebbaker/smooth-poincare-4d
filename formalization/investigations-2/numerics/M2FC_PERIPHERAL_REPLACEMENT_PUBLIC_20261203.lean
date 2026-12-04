import SmoothPoincare

/-! Formal 03 R15 public audit, 3 December 2026, for Edward B. Baker III
with OpenAI Codex assistance. Inputs are the B48 follow-up at `2bf2fe8f26d5`
and E87's cyclic gluing across the four-punctured sphere.
Actual serving model and effort unavailable. Run in `formalization/` with
`lake env lean -DwarningAsError=true` on this file.
-/

open SmoothPoincare.MasterTwo.PeripheralReplacement

namespace M2FCPeripheralReplacementAudit

#check GluedGroup
#print axioms GluedGroup
#check drilledMap
#print axioms drilledMap
#check replacementMap
#print axioms replacementMap
#check maps_agree
#print axioms maps_agree
#check gluedHom
#print axioms gluedHom
#check gluedHom_drilledMap
#print axioms gluedHom_drilledMap
#check gluedHom_replacementMap
#print axioms gluedHom_replacementMap
#check gluedHom_ext
#print axioms gluedHom_ext
#check extends_trivially
#print axioms extends_trivially
#check surjective_of_agrees_drilled
#print axioms surjective_of_agrees_drilled
#check trivial_on_torus_of_basis
#print axioms trivial_on_torus_of_basis
#check cyclicBoundary_agrees_of_generators
#print axioms cyclicBoundary_agrees_of_generators

example {Drilled Replacement Target : Type*} [Group Drilled] [Group Replacement] [Group Target]
    (i : Multiplicative (ℤ × ℤ) →* Drilled) (j : Multiplicative (ℤ × ℤ) →* Replacement)
    (ρ : Drilled →* Target) (hρ : Function.Surjective ρ)
    (hμ : ρ (i (Multiplicative.ofAdd (1, 0))) = 1)
    (hLongitude : ρ (i (Multiplicative.ofAdd (0, 1))) = 1) {knotMeridian : Drilled}
    (hmeridian : ρ knotMeridian ≠ 1) :
    ∃ F : GluedGroup i j →* Target, Function.Surjective F ∧
      F (drilledMap i j knotMeridian) ≠ 1 ∧ ∀ x, F (replacementMap i j x) = 1 := by
  have htorus : ∀ t, ρ (i t) = 1 := trivial_on_torus_of_basis (ρ.comp i) hμ hLongitude
  obtain ⟨F, ⟨hD, hR⟩, _⟩ := extends_trivially i j ρ htorus
  exact ⟨F, surjective_of_agrees_drilled hD hρ, by simpa only [hD] using hmeridian, hR⟩

example {Drilled Replacement Target : Type*} [Group Drilled] [Group Replacement] [Group Target]
    (i : FreeGroup (Fin 3) →* Drilled) (j : FreeGroup (Fin 3) →* Replacement)
    (ρ : Drilled →* Target) (exponent : Replacement →* Multiplicative ℤ) (color : Target)
    (hcolors : ∀ t : Fin 3, ρ (i (FreeGroup.of t)) = color ^ (exponent (j (FreeGroup.of t))).toAdd) :
    ∃ F : GluedGroup i j →* Target, (∀ x, F (drilledMap i j x) = ρ x) ∧
      ∀ x, F (replacementMap i j x) = color ^ (exponent x).toAdd := by
  have h := cyclicBoundary_agrees_of_generators i j ρ exponent color (Set.range FreeGroup.of)
    (FreeGroup.closure_range_of (Fin 3)) (by rintro _ ⟨t, rfl⟩; exact hcolors t)
  let σ := (zpowersHom Target color).comp exponent
  exact ⟨gluedHom i j ρ σ h, gluedHom_drilledMap i j ρ σ h, gluedHom_replacementMap i j ρ σ h⟩

end M2FCPeripheralReplacementAudit
