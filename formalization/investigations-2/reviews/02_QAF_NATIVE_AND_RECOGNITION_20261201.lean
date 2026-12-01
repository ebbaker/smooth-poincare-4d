import SmoothPoincare.QAF.NativeCurvature
import SmoothPoincare.MasterTwo.PoleExtension

/-! For Edward B. Baker III, 1 December 2026, with OpenAI Codex.
Lead readback of the two native candidates and the existing recognition owner,
using the numbered QAF source pins. -/
open SmoothPoincare.MasterTwo SmoothPoincare.QAF

#check rawBeta_toLp_eq_nativeNorthRawBeta
#print axioms rawBeta_toLp_eq_nativeNorthRawBeta
#check hasFDerivAt_nativeNorthMap_axis
#print axioms hasFDerivAt_nativeNorthMap_axis
#check nativeNorthPulledBackBeta_projection
#print axioms nativeNorthPulledBackBeta_projection
#check nativeNorthEndAxisWitness
#print axioms nativeNorthEndAxisWitness
#check nativeNorthOneEighthAxisWitness
#print axioms nativeNorthOneEighthAxisWitness

-- Test the signs on a point of the actual prescribed end for every allowed R.
example {R : ℝ} (hR : 32 ≤ R) :
    let h := 1 / (2*R)
    let F := nativeNorthPulledBackBeta (fderiv ℝ nativeNorthMap (nativeNorthAxis h))
    let a := flatCoordinateFormCoefficients F
    (2 : ℝ)⁻¹ • (a - flatCoordinateStar a) =
      nativeNorthAxisCoefficient h • flatCoordinateFormCoefficients rawBeta ∧
      nativeNorthAxisCoefficient h < 0 := by
  dsimp only
  have hden : 0 < 2 * R := by linarith
  have hh : 0 < 1 / (2 * R) := one_div_pos.mpr hden
  have h₁ : 1 / (2 * R) < 1 := (div_lt_iff₀ hden).mpr (by linarith)
  have ⟨hproj, hneg⟩ := nativeNorthPulledBackBeta_projection hh h₁
  have hcoeff := congrArg flatCoordinateFormEquiv hproj
  simpa only [ContinuousLinearEquiv.apply_symm_apply, map_smul, flatCoordinateFormEquiv_apply] using
    And.intro hcoeff hneg

#check poleInversion_similarity
#print axioms poleInversion_similarity
#check poleSimilarityExtension_agrees
#print axioms poleSimilarityExtension_agrees
#check existsSmoothPunctureExtension
#print axioms existsSmoothPunctureExtension
