import Mathlib.Analysis.Calculus.Deriv.ZPow
import Mathlib.Analysis.Calculus.IteratedDeriv.FaaDiBruno
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-! # The chordal coefficient on the original exterior product patch

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and `EXTERIOR_COMPACT_DIRECTION_20261201.md`.
Actual serving model and effort unavailable.

This calculation checks the scalar differential expression for the planar angular
coefficient in the original product coordinates.
-/

noncomputable section

open Filter Set
open scoped Topology

namespace SmoothPoincare.MasterTwo

/-- The planar angular coefficient in squared radial and chordal angular coordinates. -/
def exteriorChordalCoefficient (s z : ℝ) : ℝ :=
  (s / (s + 2 * z) ^ 2) / (2 * Real.sqrt 2)

private theorem hasDerivAt_radial₁ {s z : ℝ} (h : s + 2 * z ≠ 0) :
    HasDerivAt (fun t => exteriorChordalCoefficient t z)
      (((s + 2 * z) ^ (-2 : ℤ) - 2 * s * (s + 2 * z) ^ (-3 : ℤ)) /
        (2 * Real.sqrt 2)) s := by
  have hd := (hasDerivAt_id s).add_const (2 * z)
  have hp := (hasDerivAt_zpow (-2) (s + 2 * z) (Or.inl h)).comp s hd
  convert ((hasDerivAt_id s).mul hp).div_const (2 * Real.sqrt 2) using 1
  · funext t
    simp [exteriorChordalCoefficient, Function.comp_def, zpow_neg, div_eq_mul_inv]
  · norm_num [Function.comp_def]
    ring

private theorem deriv_radial₂ {s z : ℝ} (h : s + 2 * z ≠ 0) :
    deriv (deriv (fun t => exteriorChordalCoefficient t z)) s =
      (-4 * (s + 2 * z) ^ (-3 : ℤ) + 6 * s * (s + 2 * z) ^ (-4 : ℤ)) /
        (2 * Real.sqrt 2) := by
  have hd := (hasDerivAt_id s).add_const (2 * z)
  have hp (n : ℤ) := (hasDerivAt_zpow n (s + 2 * z) (Or.inl h)).comp s hd
  have hcalc := ((hp (-2)).sub (((hasDerivAt_id s).const_mul 2).mul (hp (-3)))).div_const
    (2 * Real.sqrt 2)
  have hne : ∀ᶠ t : ℝ in 𝓝 s, t + 2 * z ≠ 0 :=
    (isOpen_ne_fun (f := fun t : ℝ => t + 2 * z) (g := fun _ => 0) (by fun_prop)
      continuous_const).mem_nhds h
  have heq : deriv (fun t => exteriorChordalCoefficient t z) =ᶠ[𝓝 s]
      fun t => ((t + 2 * z) ^ (-2 : ℤ) - 2 * t * (t + 2 * z) ^ (-3 : ℤ)) /
        (2 * Real.sqrt 2) :=
    hne.mono fun _ ht => (hasDerivAt_radial₁ ht).deriv
  have hcalc' := hcalc.congr_of_eventuallyEq (by
    simpa only [Function.comp_def, id_eq, Pi.sub_apply, Pi.mul_apply] using heq)
  convert hcalc'.deriv using 1
  norm_num [Function.comp_def]
  ring

private theorem hasDerivAt_angular₁ {s z : ℝ} (h : s + 2 * z ≠ 0) :
    HasDerivAt (exteriorChordalCoefficient s)
      ((-4 * s * (s + 2 * z) ^ (-3 : ℤ)) / (2 * Real.sqrt 2)) z := by
  have hd := ((hasDerivAt_id z).const_mul 2).const_add s
  have hp := (hasDerivAt_zpow (-2) (s + 2 * z) (Or.inl h)).comp z hd
  convert (hp.const_mul s).div_const (2 * Real.sqrt 2) using 1
  · funext t
    simp [exteriorChordalCoefficient, zpow_neg, div_eq_mul_inv]
  · norm_num [Function.comp_def]
    ring

private theorem deriv_angular₂ {s z : ℝ} (h : s + 2 * z ≠ 0) :
    deriv (deriv (exteriorChordalCoefficient s)) z =
      (24 * s * (s + 2 * z) ^ (-4 : ℤ)) / (2 * Real.sqrt 2) := by
  have hd := ((hasDerivAt_id z).const_mul 2).const_add s
  have hp := (hasDerivAt_zpow (-3) (s + 2 * z) (Or.inl h)).comp z hd
  have hcalc := (hp.const_mul (-4 * s)).div_const (2 * Real.sqrt 2)
  have hne : ∀ᶠ t : ℝ in 𝓝 z, s + 2 * t ≠ 0 :=
    (isOpen_ne_fun (f := fun t : ℝ => s + 2 * t) (g := fun _ => 0) (by fun_prop)
      continuous_const).mem_nhds h
  have heq : deriv (exteriorChordalCoefficient s) =ᶠ[𝓝 z]
      fun t => (-4 * s * (s + 2 * t) ^ (-3 : ℤ)) / (2 * Real.sqrt 2) :=
    hne.mono fun _ ht => (hasDerivAt_angular₁ ht).deriv
  have hcalc' := hcalc.congr_of_eventuallyEq (by
    simpa only [Function.comp_def, id_eq] using heq)
  convert hcalc'.deriv using 1
  norm_num [Function.comp_def]
  ring

/-- The differential expression in squared radial and chordal angular coordinates. -/
def exteriorChordalReducedOperator (s z : ℝ) : ℝ :=
  4 * s * deriv (deriv (fun t => exteriorChordalCoefficient t z)) s +
    (2 * z - z ^ 2) * deriv (deriv (exteriorChordalCoefficient s)) z +
    2 * (1 - z) * deriv (exteriorChordalCoefficient s) z

/-- The negative reduced expression, with the original normalization. -/
theorem exteriorChordalReducedOperator_neg {s z : ℝ} (h : s + 2 * z ≠ 0) :
    -exteriorChordalReducedOperator s z =
      -(2 * Real.sqrt 2 * s * z * (s - z) / (s + 2 * z) ^ 4) := by
  rw [exteriorChordalReducedOperator, deriv_radial₂ h, deriv_angular₂ h,
    (hasDerivAt_angular₁ h).deriv]
  have hc : 8 / (2 * Real.sqrt 2) = 2 * Real.sqrt 2 := by
    apply (div_eq_iff (by positivity)).mpr
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  have hsqrt : Real.sqrt 2 ≠ 0 := by positivity
  calc
    _ = -(8 / (2 * Real.sqrt 2) * s * z * (s - z) / (s + 2 * z) ^ 4) := by
      norm_num [zpow_neg]
      field_simp [h, hsqrt]
      ring
    _ = _ := by rw [hc]

/-- The same angular coefficient in the original product polar coordinates. -/
def exteriorChordalPolarCoefficient (ρ φ : ℝ) : ℝ :=
  exteriorChordalCoefficient (ρ ^ 2) (1 - Real.cos φ)

/-- The radial and angular differential expression whose negative is the coordinate
codifferential component for the chordal primitive on the product patch. -/
def exteriorChordalPolarOperator (ρ φ : ℝ) : ℝ :=
  deriv (deriv (fun r => exteriorChordalPolarCoefficient r φ)) ρ -
    ρ⁻¹ * deriv (fun r => exteriorChordalPolarCoefficient r φ) ρ +
    deriv (deriv (exteriorChordalPolarCoefficient ρ)) φ +
    (Real.cos φ / Real.sin φ) * deriv (exteriorChordalPolarCoefficient ρ) φ

/-- The change of variables applied to the two radial derivatives and two angular derivatives. -/
theorem exteriorChordalPolarOperator_eq_reduced {ρ φ : ℝ} (hρ : ρ ≠ 0) (hφ : Real.sin φ ≠ 0)
    (h : ρ ^ 2 + 2 * (1 - Real.cos φ) ≠ 0) :
    exteriorChordalPolarOperator ρ φ =
      exteriorChordalReducedOperator (ρ ^ 2) (1 - Real.cos φ) := by
  let s : ℝ → ℝ := fun r => r ^ 2
  let z : ℝ → ℝ := fun t => 1 - Real.cos t
  let bs : ℝ → ℝ := fun t => exteriorChordalCoefficient t (z φ)
  let bz : ℝ → ℝ := exteriorChordalCoefficient (s ρ)
  have hs : ContDiffAt ℝ 2 s ρ := by dsimp [s]; fun_prop
  have hz : ContDiffAt ℝ 2 z φ := by dsimp [z]; fun_prop
  have hbs : ContDiffAt ℝ 2 bs (s ρ) := by
    unfold bs exteriorChordalCoefficient
    refine ContDiffAt.div_const (contDiffAt_id.div (by fun_prop) ?_) _
    exact pow_ne_zero 2 h
  have hbz : ContDiffAt ℝ 2 bz (z φ) := by
    unfold bz exteriorChordalCoefficient
    refine ContDiffAt.div_const (contDiffAt_const.div (by fun_prop) ?_) _
    exact pow_ne_zero 2 h
  have hs₁ (r : ℝ) : deriv s r = 2 * r := by
    simp [s]
  have hs₂ : deriv (deriv s) ρ = 2 := by
    rw [show deriv s = fun r => 2 * r from funext hs₁]
    simp
  have hz₁ (t : ℝ) : deriv z t = Real.sin t := by
    simp [z]
  have hz₂ : deriv (deriv z) φ = Real.cos φ := by
    rw [show deriv z = Real.sin from funext hz₁]
    exact (Real.hasDerivAt_sin φ).deriv
  have hrs₁ := deriv_comp ρ (hbs.differentiableAt (by decide)) (hs.differentiableAt (by decide))
  have hrz₁ := deriv_comp φ (hbz.differentiableAt (by decide)) (hz.differentiableAt (by decide))
  have hrs₂ := iteratedDeriv_comp_two hbs hs
  have hrz₂ := iteratedDeriv_comp_two hbz hz
  have hsecond (f : ℝ → ℝ) : iteratedDeriv 2 f = deriv (deriv f) := by
    rw [show (2 : ℕ) = 1 + 1 by decide, iteratedDeriv_succ, iteratedDeriv_one]
  simp only [hsecond] at hrs₂ hrz₂
  change deriv (deriv (bs ∘ s)) ρ - ρ⁻¹ * deriv (bs ∘ s) ρ +
    deriv (deriv (bz ∘ z)) φ + Real.cos φ / Real.sin φ * deriv (bz ∘ z) φ =
    4 * s ρ * deriv (deriv bs) (s ρ) + (2 * z φ - (z φ) ^ 2) * deriv (deriv bz) (z φ) +
      2 * (1 - z φ) * deriv bz (z φ)
  rw [hrs₁, hrz₁, hrs₂, hrz₂, hs₁, hs₂, hz₁, hz₂]
  have hrad : ρ⁻¹ * (deriv bs (s ρ) * (2 * ρ)) = 2 * deriv bs (s ρ) := by
    field_simp [hρ]
  have hang : Real.cos φ / Real.sin φ * (deriv bz (z φ) * Real.sin φ) =
      Real.cos φ * deriv bz (z φ) := by
    field_simp [hφ]
  have hc : Real.sin φ ^ 2 = 2 * z φ - (z φ) ^ 2 := by
    dsimp [z]
    nlinarith [Real.sin_sq_add_cos_sq φ]
  rw [hrad, hang, hc]
  dsimp [s, z]
  ring

/-- On the specified original patch, the negative polar differential expression is
strictly negative at every point. -/
theorem exteriorChordalPolarOperator_neg_on_patch {ρ φ : ℝ}
    (hρ : ρ ∈ Ioo (3 / 32 : ℝ) (1 / 8)) (hφ : φ ∈ Ioo (1 / 12 : ℝ) (1 / 8)) :
    -exteriorChordalPolarOperator ρ φ < 0 := by
  have hp : 0 < ρ := by linarith [hρ.1]
  have hf : 0 < φ := by linarith [hφ.1]
  have hsin : 0 < Real.sin φ := Real.sin_pos_of_pos_of_lt_pi hf (by
    linarith [hφ.2, Real.two_le_pi])
  let z := 1 - Real.cos φ
  have hz : z = 2 * Real.sin (φ / 2) ^ 2 := by
    have he := Real.cos_two_mul (φ / 2)
    rw [show 2 * (φ / 2) = φ by ring] at he
    dsimp [z]
    nlinarith [Real.sin_sq_add_cos_sq (φ / 2)]
  have hzpos : 0 < z := by
    rw [hz]
    have hhalf := Real.sin_pos_of_pos_of_lt_pi (show 0 < φ / 2 by positivity)
      (by linarith [hφ.2, Real.two_le_pi])
    positivity
  have hzsmall : z < 1 / 128 := by
    rw [hz]
    have ht : (φ / 2) ^ 2 < (1 / 16 : ℝ) ^ 2 :=
      pow_lt_pow_left₀ (by linarith [hφ.2]) (by positivity) (by decide)
    nlinarith [Real.sin_sq_le_sq (x := φ / 2)]
  have hs : (9 / 1024 : ℝ) < ρ ^ 2 := by
    have ht := pow_lt_pow_left₀ hρ.1 (by norm_num : (0 : ℝ) ≤ 3 / 32) (n := 2) (by decide)
    norm_num at ht ⊢
    exact ht
  have hsz : 0 < ρ ^ 2 - z := by linarith
  have hd : 0 < ρ ^ 2 + 2 * z := by positivity
  rw [exteriorChordalPolarOperator_eq_reduced hp.ne' hsin.ne' hd.ne',
    exteriorChordalReducedOperator_neg hd.ne']
  apply neg_lt_zero.mpr
  change 0 < 2 * Real.sqrt 2 * ρ ^ 2 * z * (ρ ^ 2 - z) / (ρ ^ 2 + 2 * z) ^ 4
  positivity

end SmoothPoincare.MasterTwo
