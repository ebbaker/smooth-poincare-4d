import SmoothPoincare.MasterTwo.RoundedCarveChart
import SmoothPoincare.MasterTwo.RoundedCarveProfile
import SmoothPoincare.MasterTwo.RoundedCarveSpectator
import Mathlib.Geometry.Manifold.Diffeomorph

/-! # The CRV E01 standard inverse attachment

This specializes the chart to the actual normalized smoothings at 1/32
and 1/64. The angle in a local lift is an unchanged fourth coordinate.
-/

open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo

noncomputable section

private theorem crvHeightData :
    RegularizedPositivePart (1 / 32 : ℝ) (crvRegularizedPositivePart (1 / 32)) :=
  regularizedPositivePart_crv (by norm_num)

private theorem crvCutoffData :
    RegularizedPositivePart (1 / 64 : ℝ) (crvRegularizedPositivePart (1 / 64)) :=
  regularizedPositivePart_crv (by norm_num)

/-- The specific CRV profile, including its value at the center. -/
def standardRoundedCarve : RoundedCarveProfile ℂ where
  height := roundedCarveProfile (crvRegularizedPositivePart (1 / 32))
  cutoff := roundedCarveCutoff (crvRegularizedPositivePart (1 / 64))
  smooth_height := contDiff_roundedCarveProfile crvHeightData
  smooth_cutoff := contDiff_roundedCarveCutoff crvCutoffData
  height_nonneg := roundedCarveProfile_nonneg crvHeightData
  cutoff_mono := monotone_roundedCarveCutoff crvCutoffData
  cutoff_deep _ := roundedCarveCutoff_eq_zero crvCutoffData
  cutoff_upper _ := roundedCarveCutoff_eq_one crvCutoffData

theorem standardRoundedCarve_outer (u : ℂ) (hu : Real.exp (1 / 32 : ℝ) ≤ ‖u‖) :
    standardRoundedCarve.height u = 0 := roundedCarveProfile_eq_zero crvHeightData hu

theorem standardRoundedCarve_height_le (u : ℂ) : standardRoundedCarve.height u ≤ 1 / 2 :=
  roundedCarveProfile_le crvHeightData u

@[simp] theorem standardRoundedCarve_center : standardRoundedCarve.height 0 = 1 / 2 :=
  roundedCarveProfile_eq_half crvHeightData (by simpa using (Real.exp_pos (-(17 / 32 : ℝ))).le)

/-- The actual four-dimensional auxiliary coordinates (angle lift, w, level).
The forward direction flattens the rounded graph. -/
def standardInverseCarveChart :
    (ℝ × (ℂ × ℝ)) ≃ₘ[ℝ] (ℝ × (ℂ × ℝ)) where
  toFun q := (q.1, standardRoundedCarve.shellFlatten q.2)
  invFun q := (q.1, standardRoundedCarve.shellExpand q.2)
  left_inv q := Prod.ext (by rfl) (standardRoundedCarve.shellExpand_flatten q.2)
  right_inv q := Prod.ext (by rfl) (standardRoundedCarve.shellFlatten_expand q.2)
  contMDiff_toFun := (contDiff_fst.prodMk
    (standardRoundedCarve.contDiff_shellFlatten.comp contDiff_snd)).contMDiff
  contMDiff_invFun := (contDiff_fst.prodMk
    (standardRoundedCarve.contDiff_shellExpand.comp contDiff_snd)).contMDiff

/-- At the center the new boundary and old attaching level have distinct images. -/
theorem standardInverseCarve_center_faces (θ : ℝ) :
    standardInverseCarveChart (θ, 0, 1 / 2) = (θ, 0, 0) ∧
    (standardInverseCarveChart (θ, 0, 0)).2.2 < 0 := by
  refine ⟨?_, standardRoundedCarve.shellFlatten_old_face 0 (by simp)⟩
  have h := standardRoundedCarve.shellFlatten_collar 0 (s := 0) (by norm_num)
  change (θ, standardRoundedCarve.shellFlatten (0, 1 / 2)) = (θ, 0, 0)
  exact congrArg (fun p : ℂ × ℝ ↦ (θ, p)) (by simpa using h)

/-- The physical ball value of the flattening in the first attaching chart. -/
def standardInverseCarveBallValue (phase : ℂ) (p : ℂ × ℝ) : ℂ × ℂ :=
  let q := standardRoundedCarve.shellFlatten p
  (1 + q.2) • roundedCarveFirstAttachment phase q.1

/-- On the transported collar this is the original parametrized radial point.
The formula covers either sign of the collar parameter in its extending chart. -/
theorem standardInverseCarveBallValue_collar (phase w : ℂ) {s : ℝ} (hs : |s| < 1 / 64) :
    let u := Real.exp s • w
    let t := -s + standardRoundedCarve.height u
    standardInverseCarveBallValue phase (Real.exp t • u, t) =
      (1 - s) • roundedCarveFirstAttachment phase w := by
  dsimp only
  unfold standardInverseCarveBallValue
  rw [standardRoundedCarve.shellFlatten_collar w hs]
  rfl

/-- Every point on the bounded rounded shell is in the enlarged attachment
chart, including the top graph and its normal rim. -/
theorem standardRoundedCarve_shell_bounds {p : ℂ × ℝ}
    (hp : p ∈ RoundedCarveProfile.shellCarrier standardRoundedCarve.height) :
    -(1 / 8 : ℝ) < p.2 ∧ p.2 < 5 / 8 ∧ ‖Real.exp p.2 • p.1‖ < 4 := by
  have htop : p.2 ≤ 1 / 2 := hp.2.2.trans (standardRoundedCarve_height_le _)
  have ht : p.2 < 5 / 8 := by linarith
  exact ⟨hp.2.1, ht, roundedCarve_shear_norm_lt_four _ _ hp.1 ht⟩

/-- On either side of the signed collar the rounded level stays in the
auxiliary strip. The collar is written where its sheared angular chart is valid. -/
theorem standardRoundedCarve_collar_bounds (w : ℂ) {s : ℝ} (hs : |s| < 1 / 64)
    (hu : ‖Real.exp s • w‖ < 2) :
    let u := Real.exp s • w
    let t := -s + standardRoundedCarve.height u
    (-(1 / 8 : ℝ) < t ∧ t < 5 / 8 ∧ ‖Real.exp t • u‖ < 4) := by
  let u := Real.exp s • w
  let t := -s + standardRoundedCarve.height u
  have hs' := abs_lt.mp hs
  have hlo : -(1 / 8 : ℝ) < t := by
    dsimp only [t]
    linarith [standardRoundedCarve.height_nonneg u]
  have hhi : t < 5 / 8 := by
    dsimp only [t]
    linarith [standardRoundedCarve_height_le u]
  exact ⟨hlo, hhi, roundedCarve_shear_norm_lt_four u t hu hhi⟩

end
end SmoothPoincare.MasterTwo
