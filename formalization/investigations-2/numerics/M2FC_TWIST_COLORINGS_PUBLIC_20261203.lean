import SmoothPoincare

/-! Public R15 tests, 3 December 2026, for Edward B. Baker III with OpenAI Codex
assistance. Physical input is the B48 signed twist of the untied station-one
ribbon. Actual serving and realized effort unavailable. -/

open SmoothPoincare.MasterTwo.CrossingCircleFilling
open SmoothPoincare.MasterTwo.TwistColorings

#check a5_order_dvd_thirty
#print axioms a5_order_dvd_thirty
#check sameRestriction_iff
#print axioms sameRestriction_iff
#check allTwists_of_longitude_one
#print axioms allTwists_of_longitude_one
#check a5ColorEquiv
#print axioms a5ColorEquiv
#check a5ColorEquiv_on_drilled_word
#print axioms a5ColorEquiv_on_drilled_word
#check noComparison_of_missingMarkedColor
#print axioms noComparison_of_missingMarkedColor

example {G : Type*} [Group G] (holes : Set G) (μ longitude knot : G)
    (ρ : SignedFilling holes μ longitude 1 →* alternatingGroup (Fin 5)) :
    ∃ ψ : SignedFilling holes μ longitude (-29) →* alternatingGroup (Fin 5),
      ψ (fillingProjection holes μ longitude (-29) knot) =
        ρ (fillingProjection holes μ longitude 1 knot) := by
  have h : (-29 : ℤ) ≡ 1 [ZMOD 30] := by decide
  exact ⟨a5ColorEquiv holes μ longitude h ρ, a5ColorEquiv_on_drilled_word _ _ _ h ρ knot⟩

example {G : Type*} [Group G] (holes : Set G) (μ longitude knot : G)
    (ρ : SignedFilling holes μ longitude 1 →* alternatingGroup (Fin 5))
    (h : ρ (fillingProjection holes μ longitude 1 longitude) = 1) (n : ℤ) :
    ∃ ψ : SignedFilling holes μ longitude n →* alternatingGroup (Fin 5),
      ψ (fillingProjection holes μ longitude n knot) =
        ρ (fillingProjection holes μ longitude 1 knot) := by
  obtain ⟨ψ, hψ, _⟩ := allTwists_of_longitude_one holes μ longitude 1 ρ h n
  exact ⟨ψ, DFunLike.congr_fun hψ knot⟩
