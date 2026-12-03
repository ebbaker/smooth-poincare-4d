import SmoothPoincare.MasterTwo.MarkedMeridianWitness
import Mathlib.RingTheory.Coprime.Basic

/-! # Pulling back a detected meridian on a changed placement

3 December 2026, prepared for Edward B. Baker III with OpenAI Codex assistance.
Formal 03 R14, fixed E packet at `8d67e6684994`. Inputs are the R13 marked
replay of B46 (B44 digest `dddc5892c991`) and the ambient slope argument of E81.
Actual serving model and effort unavailable.

The algebra uses a supplied map from the new full exterior group to the old
one. A map from a drilled presentation can be used once it kills the specified
true filling slopes. The primitive slope test uses a separately supplied
ambient map killing the new meridian and retaining an infinite-order longitude
image. Identifying these groups, slopes and maps on a new smooth placement is
geometric input.
-/

namespace SmoothPoincare.MasterTwo.CarveMeridianPullback

open MarkedMeridianWitness

variable {New Old Target Ambient Drilled : Type*}
variable [Group New] [Group Old] [Group Target] [Group Ambient] [Group Drilled]

/-- Pull back an old witness along a map carrying the new meridian to the old
meridian up to conjugacy and inversion. -/
theorem meridianWitness_pullback (f : New →* Old) (ρ : Old →* Target)
    {μNew : New} {μOld : Old}
    (hmeridian : IsConj (f μNew) μOld ∨ IsConj (f μNew) μOld⁻¹)
    (hdetected : ρ μOld ≠ 1) :
    (IsConj ((ρ.comp f) μNew) (ρ μOld) ∨ IsConj ((ρ.comp f) μNew) (ρ μOld)⁻¹) ∧
      (ρ.comp f) μNew ≠ 1 ∧ μNew ≠ 1 := by
  have himage : IsConj ((ρ.comp f) μNew) (ρ μOld) ∨
      IsConj ((ρ.comp f) μNew) (ρ μOld)⁻¹ := by
    rcases hmeridian with h | h
    · exact Or.inl (ρ.map_isConj h)
    · exact Or.inr (by simpa only [MonoidHom.comp_apply, map_inv] using ρ.map_isConj h)
  have hnontrivial : (ρ.comp f) μNew ≠ 1 := by
    intro h
    rw [h] at himage
    rcases himage with hc | hc
    · exact hdetected (isConj_one_right.mp hc)
    · exact hdetected (inv_eq_one.mp (isConj_one_right.mp hc))
  exact ⟨himage, hnontrivial, fun h => hnontrivial (h ▸ map_one (ρ.comp f))⟩

/-- The comparison on the drilled group descends through the normal closure
of its true filling slopes when every specified slope maps to the identity. -/
def filledExteriorHom (slopes : Set Drilled) (f : Drilled →* Old)
    (hfills : ∀ s ∈ slopes, f s = 1) : Drilled ⧸ Subgroup.normalClosure slopes →* Old :=
  QuotientGroup.lift (Subgroup.normalClosure slopes) f
    (Subgroup.normalClosure_le_normal hfills)

theorem filledExteriorHom_mk (slopes : Set Drilled) (f : Drilled →* Old)
    (hfills : ∀ s ∈ slopes, f s = 1) (x : Drilled) :
    filledExteriorHom slopes f hfills (QuotientGroup.mk' (Subgroup.normalClosure slopes) x) = f x :=
  QuotientGroup.lift_mk' _ _ x

/-- The actual quotient meridian is detected when the mark is checked before
filling and the drilled comparison kills the specified filling slopes. -/
theorem filledMeridianWitness_pullback (slopes : Set Drilled) (f : Drilled →* Old)
    (hfills : ∀ s ∈ slopes, f s = 1) (ρ : Old →* Target) {μDrilled : Drilled} {μOld : Old}
    (hmeridian : IsConj (f μDrilled) μOld ∨ IsConj (f μDrilled) μOld⁻¹)
    (hdetected : ρ μOld ≠ 1) :
    let μFilled := QuotientGroup.mk' (Subgroup.normalClosure slopes) μDrilled
    (ρ.comp (filledExteriorHom slopes f hfills)) μFilled ≠ 1 ∧ μFilled ≠ 1 := by
  refine (meridianWitness_pullback (filledExteriorHom slopes f hfills) ρ ?_ hdetected).2
  simpa only [filledExteriorHom_mk] using hmeridian

/-- An ambient null primitive slope is meridional up to orientation when
meridional refilling leaves the longitude with infinite-order image. A based
representative of a slope has the form `μ ^ p * longitude ^ q`; conjugating the
representative leaves the condition of triviality unchanged. -/
theorem primitiveSlope_meridional (ambient : New →* Ambient) {μ longitude : New}
    (hμ : ambient μ = 1) (hLongitude : orderOf (ambient longitude) = 0) {p q : ℤ}
    (hprimitive : IsCoprime p q) (hnull : ambient (μ ^ p * longitude ^ q) = 1) :
    q = 0 ∧ (p = 1 ∨ p = -1) := by
  have hqpow : (ambient longitude) ^ q = 1 := by
    simpa only [map_mul, map_zpow, hμ, one_zpow, one_mul] using hnull
  have hq := orderOf_dvd_iff_zpow_eq_one.mpr hqpow
  have hqzero : q = 0 := by simpa only [hLongitude, Nat.cast_zero, zero_dvd_iff] using hq
  subst q
  exact ⟨rfl, Int.isUnit_iff.mp (isCoprime_zero_right.mp hprimitive)⟩

/-- Every primitive slope stays nontrivial in the exterior once the marked
meridian is detected and the separately supplied ambient slope test applies.
An essential compressing disk would have a primitive slope with trivial
exterior image, so those geometric inputs suffice to exclude compression. -/
theorem primitiveSlope_ne_one (ambient : New →* Ambient) {μ longitude : New}
    (hμ : ambient μ = 1) (hLongitude : orderOf (ambient longitude) = 0) (hdetected : μ ≠ 1)
    {p q : ℤ} (hprimitive : IsCoprime p q) : μ ^ p * longitude ^ q ≠ 1 := by
  intro hnull
  have hambient : ambient (μ ^ p * longitude ^ q) = 1 := by rw [hnull, map_one]
  obtain ⟨rfl, hp⟩ := primitiveSlope_meridional ambient hμ hLongitude hprimitive hambient
  rcases hp with rfl | rfl
  · exact hdetected (by simpa using hnull)
  · exact hdetected (inv_eq_one.mp (by simpa using hnull))

/-- The pullback and the ambient slope test exclude every primitive null
slope on the changed placement. -/
theorem primitiveSlope_ne_one_of_pullback (f : New →* Old) (ρ : Old →* Target)
    {μNew longitude : New} {μOld : Old}
    (hmeridian : IsConj (f μNew) μOld ∨ IsConj (f μNew) μOld⁻¹) (hdetected : ρ μOld ≠ 1)
    (ambient : New →* Ambient) (hμ : ambient μNew = 1)
    (hLongitude : orderOf (ambient longitude) = 0)
    {p q : ℤ} (hprimitive : IsCoprime p q) : μNew ^ p * longitude ^ q ≠ 1 :=
  primitiveSlope_ne_one ambient hμ hLongitude (meridianWitness_pullback f ρ hmeridian hdetected).2.2
    hprimitive

/-- When the old marked presentation has the B46 assignment, the pulled-back
meridian has image of order three. The order assertion is in the finite
target, and uses only the old assignment's proved relator and marking data. -/
theorem b46_meridianWitness_pullback (relators : List (SignedWord (Fin 16281)))
    (assignment : Fin 16281 → alternatingGroup (Fin 5))
    (hrelators : ∀ w ∈ relators, evalWord assignment w = 1)
    (hold : assignment b46PositiveMeridianIndex = b46PositiveMeridian)
    (f : New →* PresentedGroup (relatorSet relators)) {μ : New}
    (hnew : IsConj (f μ) (PresentedGroup.of b46PositiveMeridianIndex) ∨
      IsConj (f μ) (PresentedGroup.of b46PositiveMeridianIndex)⁻¹) :
    ∃ φ : New →* alternatingGroup (Fin 5), orderOf (φ μ) = 3 ∧ μ ≠ 1 := by
  obtain ⟨ρ, hρ, _⟩ := b46_detectedPositiveMeridian relators assignment hrelators hold
  obtain ⟨himage, hnontrivial, hμ⟩ := meridianWitness_pullback f ρ hnew
    (hρ ▸ b46PositiveMeridian_ne_one)
  have hcube : ((ρ.comp f) μ) ^ 3 = 1 := by
    have holdCube := pow_orderOf_eq_one b46PositiveMeridian
    rw [b46PositiveMeridian_order] at holdCube
    rw [hρ] at himage
    rcases himage with h | h
    · exact isConj_one_left.mp (show IsConj (((ρ.comp f) μ) ^ 3) 1 by
        simpa only [holdCube] using h.pow 3)
    · have hinvCube : (b46PositiveMeridian⁻¹) ^ 3 = 1 := by
        rw [inv_pow, holdCube, inv_one]
      exact isConj_one_left.mp (show IsConj (((ρ.comp f) μ) ^ 3) 1 by
        simpa only [hinvCube] using h.pow 3)
  let : Fact (Nat.Prime 3) := ⟨by decide⟩
  exact ⟨ρ.comp f, orderOf_eq_prime hcube hnontrivial, hμ⟩

end SmoothPoincare.MasterTwo.CarveMeridianPullback
