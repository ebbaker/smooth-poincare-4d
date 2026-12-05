import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-! # Spinor half-density derivative (F3-RTS-B02.density)

Prepared for Edward B. Baker III with OpenAI Codex, 4 December 2026
(America/New_York). Helper configuration `gpt-6.2-sol` / ultra. Inputs at
`1c7c4dc8b301`: `eq:transport` of `inertial_twistor_energy.tex` (blob
`152d23fa84b3`) and equation (1) of the transverse-gap note (blob
`e0e9d59b9cfa`). At one point of the Riemannian spin manifold, the complex
spinor fibers, spin comparison and derivative of the volume ratio are inputs.
-/

namespace SmoothPoincare.Master3.RealTime

variable {S : ℝ → Type*} [∀ t, NormedAddCommGroup (S t)] [∀ t, NormedSpace ℂ (S t)]

/-- Pull back the spinor to the initial fiber and multiply by the square root
of the relative volume density. The real scalar acts by restriction from `ℂ`. -/
noncomputable def halfDensitySpinPullback (β : ∀ t, S 0 ≃ₗᵢ[ℂ] S t)
    (ρ : ℝ → ℝ) (ψ : ∀ t, S t) (t : ℝ) : S 0 :=
  Real.sqrt (ρ t) • (β t).symm (ψ t)

/-- A normalized volume ratio with derivative `trh / 2` contributes
`(trh / 4) • ψ 0` to the initial derivative in the fixed spinor fiber. -/
theorem hasDerivAt_halfDensitySpinPullback
    (β : ∀ t, S 0 ≃ₗᵢ[ℂ] S t) (ρ : ℝ → ℝ) (ψ : ∀ t, S t)
    {trh : ℝ} {zeta : S 0}
    (hβ : β 0 = LinearIsometryEquiv.refl ℂ (S 0)) (hρ : ρ 0 = 1)
    (hdρ : HasDerivAt ρ (trh / 2) 0)
    (hframe : HasDerivAt (fun t => (β t).symm (ψ t)) zeta 0) :
    HasDerivAt (halfDensitySpinPullback β ρ ψ) (zeta + (trh / 4) • ψ 0) 0 := by
  have hsqrt : HasDerivAt (fun t => Real.sqrt (ρ t)) (trh / 4) 0 := by
    simpa only [hρ, Real.sqrt_one, mul_one, div_div, show (2 : ℝ) * 2 = 4 by norm_num]
      using hdρ.sqrt (by simp [hρ])
  have hinitial : (β 0).symm (ψ 0) = ψ 0 := by
    rw [hβ]
    rfl
  unfold halfDensitySpinPullback
  simpa only [hρ, Real.sqrt_one, one_smul, hinitial] using hsqrt.fun_smul hframe

end SmoothPoincare.Master3.RealTime
