import SmoothPoincare.MasterTwo.CarveMeridianPullback

/-! # Signed crossing-circle filling

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Formal 03 R15, fixed E packet at `2bf2fe8f26d5`. Inputs are the B48
signed station-one freeze and the R14 crossing-circle read of B46 on
B44 digest `dddc5892c991`. Actual serving model and effort unavailable.

The signs are those of the marked circle `C` in B48. The new disk slope
is `meridian * longitude ^ n`. The other filling slopes may include the
two physical hole slopes. The geometric identification of these words
and the disk twist uses the oriented chart and basings in the B48 freeze.
-/

namespace SmoothPoincare.MasterTwo.CrossingCircleFilling

open CarveMeridianPullback (filledExteriorHom filledExteriorHom_mk)

variable {G H : Type*} [Group G] [Group H]

/-- The based image of the slope `(1, n)` in the signed meridian–longitude basis. -/
def signedSlope (meridian longitude : G) (n : ℤ) : G :=
  meridian * longitude ^ n

/-- The other slopes specify any simultaneous fillings of the drilled group. -/
abbrev SignedFilling (otherSlopes : Set G) (meridian longitude : G) (n : ℤ) :=
  G ⧸ Subgroup.normalClosure (insert (signedSlope meridian longitude n) otherSlopes)

/-- The group map induced by filling all specified slopes. -/
def fillingProjection (otherSlopes : Set G) (meridian longitude : G) (n : ℤ) :
    G →* SignedFilling otherSlopes meridian longitude n :=
  QuotientGroup.mk' (Subgroup.normalClosure (insert (signedSlope meridian longitude n) otherSlopes))

theorem fillingProjection_eq_one (otherSlopes : Set G) (meridian longitude : G) (n : ℤ)
    {s : G} (hs : s ∈ insert (signedSlope meridian longitude n) otherSlopes) :
    fillingProjection otherSlopes meridian longitude n s = 1 :=
  (QuotientGroup.eq_one_iff s).2 (Subgroup.subset_normalClosure hs)

/-- A map factors uniquely through the specified filling exactly when it
kills every other filling slope and the image of the crossing-circle meridian
is the negative `n`-th power of its longitude image. -/
theorem factorization_iff (otherSlopes : Set G) (meridian longitude : G) (n : ℤ) (f : G →* H) :
    (∃! F : SignedFilling otherSlopes meridian longitude n →* H,
      F.comp (fillingProjection otherSlopes meridian longitude n) = f) ↔
    (∀ s ∈ otherSlopes, f s = 1) ∧ f meridian = (f longitude) ^ (-n) := by
  constructor
  · rintro ⟨F, hF, _⟩
    have hkilled (s : G) (hs : s ∈ insert (signedSlope meridian longitude n) otherSlopes) :
        f s = 1 := by
      rw [← DFunLike.congr_fun hF s, MonoidHom.comp_apply, fillingProjection_eq_one _ _ _ _ hs,
        map_one]
    refine ⟨fun s hs => hkilled s (Set.mem_insert_of_mem _ hs), ?_⟩
    have hslope := hkilled _ (Set.mem_insert _ _)
    simpa only [signedSlope, map_mul, map_zpow, mul_eq_one_iff_eq_inv, zpow_neg] using hslope
  · rintro ⟨hother, hmark⟩
    have hkilled (s : G) (hs : s ∈ insert (signedSlope meridian longitude n) otherSlopes) :
        f s = 1 := by
      rcases Set.mem_insert_iff.mp hs with rfl | hs
      · rw [signedSlope, map_mul, map_zpow, hmark, ← zpow_add, neg_add_cancel, zpow_zero]
      · exact hother s hs
    let F := filledExteriorHom _ f hkilled
    have hF : F.comp (fillingProjection otherSlopes meridian longitude n) = f :=
      MonoidHom.ext (filledExteriorHom_mk _ f hkilled)
    exact ⟨F, hF, fun F' hF' => QuotientGroup.monoidHom_ext _ (hF'.trans hF.symm)⟩

/-- For a fixed map that kills the restoration meridian and every other
filling slope, the signed exponents allowing factorization are the multiples
of the order of its longitude image. Lean uses order zero for infinite order. -/
theorem factorization_iff_of_meridian_eq_one (otherSlopes : Set G) (meridian longitude : G)
    (n : ℤ) (f : G →* H) (hother : ∀ s ∈ otherSlopes, f s = 1) (hmeridian : f meridian = 1) :
    (∃! F : SignedFilling otherSlopes meridian longitude n →* H,
      F.comp (fillingProjection otherSlopes meridian longitude n) = f) ↔
    (orderOf (f longitude) : ℤ) ∣ n := by
  rw [factorization_iff, and_iff_right hother, hmeridian, zpow_neg, eq_comm, inv_eq_one,
    orderOf_dvd_iff_zpow_eq_one]

/-- The old B46 restrictions have order three on the disk-framed longitude
of `C`. This factorization test concerns each fixed restriction. -/
theorem b46_factorization_iff (otherSlopes : Set G) (meridian longitude : G) (n : ℤ)
    (f : G →* H) (hother : ∀ s ∈ otherSlopes, f s = 1) (hmeridian : f meridian = 1)
    (hlongitude : orderOf (f longitude) = 3) :
    (∃! F : SignedFilling otherSlopes meridian longitude n →* H,
      F.comp (fillingProjection otherSlopes meridian longitude n) = f) ↔ (3 : ℤ) ∣ n := by
  simpa only [hlongitude, Nat.cast_ofNat] using
    factorization_iff_of_meridian_eq_one otherSlopes meridian longitude n f hother hmeridian

/-- A comparison to the restoration group that agrees on every drilled
word must pass the order-three witness test. This is an obstruction to an
extension of the specified restoration map. -/
theorem restoration_extension_requires_three_dvd (otherSlopes : Set G) (meridian longitude : G)
    (n : ℤ) (ρ : SignedFilling otherSlopes meridian longitude 0 →* H)
    (horder : orderOf (ρ (fillingProjection otherSlopes meridian longitude 0 longitude)) = 3)
    (F : SignedFilling otherSlopes meridian longitude n →*
      SignedFilling otherSlopes meridian longitude 0)
    (hF : F.comp (fillingProjection otherSlopes meridian longitude n) =
      fillingProjection otherSlopes meridian longitude 0) : (3 : ℤ) ∣ n := by
  let restoration := fillingProjection otherSlopes meridian longitude 0
  have hother (s : G) (hs : s ∈ otherSlopes) : (ρ.comp restoration) s = 1 := by
    rw [MonoidHom.comp_apply, fillingProjection_eq_one _ _ _ _ (Set.mem_insert_of_mem _ hs), map_one]
  have hmeridian : (ρ.comp restoration) meridian = 1 := by
    have hzero := fillingProjection_eq_one otherSlopes meridian longitude 0 (Set.mem_insert _ _)
    rw [MonoidHom.comp_apply, show restoration meridian = 1 by simpa [restoration, signedSlope] using hzero,
      map_one]
  apply (b46_factorization_iff otherSlopes meridian longitude n _ hother hmeridian horder).1
  have hcomp : (ρ.comp F).comp (fillingProjection otherSlopes meridian longitude n) =
      ρ.comp restoration := by rw [MonoidHom.comp_assoc, hF]
  exact ⟨ρ.comp F, hcomp, fun F' hF' => QuotientGroup.monoidHom_ext _ (hF'.trans hcomp.symm)⟩

/-- A supplied signed shear sends `(p,q)` to `(p,q-np)` in commuting target
meridian–longitude marks. In particular `(1,n)` maps to `(1,0)`. -/
theorem map_peripheralWord_shear (f : G →* H) {meridian longitude : G}
    {restoredMeridian restoredLongitude : H} (n p q : ℤ)
    (hcommute : Commute restoredMeridian restoredLongitude)
    (hmeridian : f meridian = restoredMeridian * restoredLongitude ^ (-n))
    (hlongitude : f longitude = restoredLongitude) :
    f (meridian ^ p * longitude ^ q) = restoredMeridian ^ p * restoredLongitude ^ (q - n * p) := by
  rw [map_mul, map_zpow, map_zpow, hmeridian, hlongitude, (hcommute.zpow_right (-n)).mul_zpow,
    ← zpow_mul, mul_assoc, ← zpow_add, neg_mul, sub_eq_add_neg, add_comm (-(n * p)) q]

end SmoothPoincare.MasterTwo.CrossingCircleFilling
