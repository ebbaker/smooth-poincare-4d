import SmoothPoincare.MasterTwo.CarveMeridianPullback
import Mathlib.GroupTheory.Coprod.Basic

/-! # Extension across a peripheral replacement

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Formal 03 R15, fixed E packet at `2bf2fe8f26d5`, with the B48 drilling-torus
return and E87's cyclic gluing across a four-punctured sphere.
Actual serving model and effort unavailable.

The pushout uses the two supplied peripheral inclusion homomorphisms.
Applying it to a replacement exterior requires identifying the pieces,
gluing maps and physical marks by van Kampen. The peripheral maps in the
group theorem are arbitrary homomorphisms.
-/

namespace SmoothPoincare.MasterTwo.PeripheralReplacement

open CarveMeridianPullback (filledExteriorHom filledExteriorHom_mk)

variable {Peripheral Drilled Replacement Target : Type*}
variable [Group Peripheral] [Group Drilled] [Group Replacement] [Group Target]

private def gluingRelators (i : Peripheral →* Drilled) (j : Peripheral →* Replacement) :
    Set (Monoid.Coprod Drilled Replacement) :=
  Set.range fun t => Monoid.Coprod.inl (i t) * (Monoid.Coprod.inr (j t))⁻¹

/-- The pushout of the two peripheral maps, presented as a quotient of the
free product. -/
abbrev GluedGroup (i : Peripheral →* Drilled) (j : Peripheral →* Replacement) :=
  Monoid.Coprod Drilled Replacement ⧸ Subgroup.normalClosure (gluingRelators i j)

/-- The canonical homomorphism from the common drilled group. -/
def drilledMap (i : Peripheral →* Drilled) (j : Peripheral →* Replacement) :
    Drilled →* GluedGroup i j :=
  (QuotientGroup.mk' _).comp Monoid.Coprod.inl

/-- The canonical homomorphism from the replacement piece. -/
def replacementMap (i : Peripheral →* Drilled) (j : Peripheral →* Replacement) :
    Replacement →* GluedGroup i j :=
  (QuotientGroup.mk' _).comp Monoid.Coprod.inr

theorem maps_agree (i : Peripheral →* Drilled) (j : Peripheral →* Replacement) (t : Peripheral) :
    drilledMap i j (i t) = replacementMap i j (j t) := by
  apply eq_of_mul_inv_eq_one
  have h := (QuotientGroup.eq_one_iff (N := Subgroup.normalClosure (gluingRelators i j))
    (Monoid.Coprod.inl (i t) * (Monoid.Coprod.inr (j t))⁻¹)).2
      (Subgroup.subset_normalClosure ⟨t, rfl⟩)
  change QuotientGroup.mk' _ _ = 1 at h
  simpa only [map_mul, map_inv, drilledMap, replacementMap, MonoidHom.comp_apply] using h

/-- Compatible homomorphisms on the two pieces induce a homomorphism on the
pushout. -/
def gluedHom (i : Peripheral →* Drilled) (j : Peripheral →* Replacement)
    (ρ : Drilled →* Target) (σ : Replacement →* Target) (h : ∀ t, ρ (i t) = σ (j t)) :
    GluedGroup i j →* Target :=
  filledExteriorHom (gluingRelators i j) (Monoid.Coprod.lift ρ σ) (by
    rintro _ ⟨t, rfl⟩
    simp only [map_mul, map_inv, Monoid.Coprod.lift_apply_inl, Monoid.Coprod.lift_apply_inr, h t,
      mul_inv_cancel])

@[simp]
theorem gluedHom_drilledMap (i : Peripheral →* Drilled) (j : Peripheral →* Replacement)
    (ρ : Drilled →* Target) (σ : Replacement →* Target) (h : ∀ t, ρ (i t) = σ (j t)) (x : Drilled) :
    gluedHom i j ρ σ h (drilledMap i j x) = ρ x :=
  (filledExteriorHom_mk _ _ _ _).trans (Monoid.Coprod.lift_apply_inl ρ σ x)

@[simp]
theorem gluedHom_replacementMap (i : Peripheral →* Drilled) (j : Peripheral →* Replacement)
    (ρ : Drilled →* Target) (σ : Replacement →* Target) (h : ∀ t, ρ (i t) = σ (j t))
    (x : Replacement) : gluedHom i j ρ σ h (replacementMap i j x) = σ x :=
  (filledExteriorHom_mk _ _ _ _).trans (Monoid.Coprod.lift_apply_inr ρ σ x)

theorem gluedHom_ext {i : Peripheral →* Drilled} {j : Peripheral →* Replacement}
    {F F' : GluedGroup i j →* Target}
    (hD : ∀ x, F (drilledMap i j x) = F' (drilledMap i j x))
    (hR : ∀ x, F (replacementMap i j x) = F' (replacementMap i j x)) : F = F' :=
  QuotientGroup.monoidHom_ext _ (Monoid.Coprod.hom_ext (MonoidHom.ext hD) (MonoidHom.ext hR))

/-- A homomorphism that kills the entire interface extends uniquely with
trivial image on the replacement group. -/
theorem extends_trivially (i : Peripheral →* Drilled) (j : Peripheral →* Replacement)
    (ρ : Drilled →* Target) (h : ∀ t, ρ (i t) = 1) :
    ∃! F : GluedGroup i j →* Target,
      (∀ x, F (drilledMap i j x) = ρ x) ∧ (∀ x, F (replacementMap i j x) = 1) := by
  let hcompat : ∀ t, ρ (i t) = (1 : Replacement →* Target) (j t) := h
  refine ⟨gluedHom i j ρ 1 hcompat, ⟨gluedHom_drilledMap i j ρ 1 hcompat,
    gluedHom_replacementMap i j ρ 1 hcompat⟩, ?_⟩
  rintro F ⟨hD, hR⟩
  apply gluedHom_ext
  · intro x
    rw [hD, gluedHom_drilledMap]
  · intro x
    rw [hR, gluedHom_replacementMap, MonoidHom.one_apply]

/-- Agreement on every drilled word transfers surjectivity from the drilled
homomorphism, in particular for the unique trivial extension. -/
theorem surjective_of_agrees_drilled {i : Peripheral →* Drilled} {j : Peripheral →* Replacement}
    {ρ : Drilled →* Target} {F : GluedGroup i j →* Target}
    (hD : ∀ x, F (drilledMap i j x) = ρ x) (hρ : Function.Surjective ρ) :
    Function.Surjective F := by
  intro y
  obtain ⟨x, hx⟩ := hρ y
  exact ⟨drilledMap i j x, (hD x).trans hx⟩

/-- The two marked basis loops suffice to test that a representation kills
the entire torus group, with arbitrary signed integer coefficients. -/
theorem trivial_on_torus_of_basis (φ : Multiplicative (ℤ × ℤ) →* Target)
    (hμ : φ (Multiplicative.ofAdd (1, 0)) = 1)
    (hLongitude : φ (Multiplicative.ofAdd (0, 1)) = 1) :
    ∀ t, φ t = 1 := by
  intro t
  obtain ⟨⟨p, q⟩, rfl⟩ := Multiplicative.ofAdd.surjective t
  have hword : (Multiplicative.ofAdd (p, q) : Multiplicative (ℤ × ℤ)) =
      (Multiplicative.ofAdd (1, 0)) ^ p * (Multiplicative.ofAdd (0, 1)) ^ q := by
    apply Multiplicative.toAdd.injective
    simp [Prod.smul_mk]
  simp only [hword, map_mul, map_zpow, hμ, hLongitude, one_zpow, mul_one]

/-- For a supplied integer meridional-exponent homomorphism, matching the
outside colors and its cyclic colors on a generating set gives agreement on
the entire interface. The generators may be three free meridians of a
four-punctured sphere, as in E87. -/
theorem cyclicBoundary_agrees_of_generators (i : Peripheral →* Drilled)
    (j : Peripheral →* Replacement) (ρ : Drilled →* Target)
    (exponent : Replacement →* Multiplicative ℤ) (color : Target) (generators : Set Peripheral)
    (hgenerates : Subgroup.closure generators = ⊤)
    (hcolors : ∀ t ∈ generators, ρ (i t) = color ^ (exponent (j t)).toAdd) :
    ∀ t, ρ (i t) = ((zpowersHom Target color).comp exponent) (j t) := by
  have h : ρ.comp i = ((zpowersHom Target color).comp exponent).comp j :=
    MonoidHom.eq_of_eqOn_dense hgenerates (by
      intro t ht
      exact hcolors t ht)
  exact DFunLike.congr_fun h

end SmoothPoincare.MasterTwo.PeripheralReplacement
