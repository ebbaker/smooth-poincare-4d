import SmoothPoincare

/-! 3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Public R14 audit on the two companion exteriors. Actual serving and effort
unavailable. The larger literal replay reads the root values on the full lift. -/

open SmoothPoincare.MasterTwo.BandCompanionColors
open SmoothPoincare.MasterTwo.MarkedMeridianWitness (b46PositiveMeridian)

#check firstRoot
#print axioms firstRoot
#check penultimateRoot
#print axioms penultimateRoot
#print figureEightRead
#print axioms figureEightRead
#print figureEight_extension
#print axioms figureEight_extension
#print trefoil_extension
#print axioms trefoil_extension
#print hom_count_lt_of_commuting_images
#print axioms hom_count_lt_of_commuting_images

example : List.ofFn (fun i => ((b46PositiveMeridian * firstRoot⁻¹).val i).val) =
    [0, 4, 1, 3, 2] := by decide +kernel

example : List.ofFn (fun i => ((penultimateRoot * b46PositiveMeridian⁻¹).val i).val) =
    [0, 4, 2, 1, 3] := by decide +kernel

example {G : Type*} [Group G] (m : G) : figureEightRead m m m = ((m, m, m), 1) := by
  simp [figureEightRead]
