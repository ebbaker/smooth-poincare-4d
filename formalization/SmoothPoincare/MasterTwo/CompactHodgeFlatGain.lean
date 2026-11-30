import SmoothPoincare.MasterTwo.CompactHodgeFourierEntry

/-! # Negative Sobolev orders for the frozen Euclidean Laplacian
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The Laplacian acts on the original tempered distribution in the Euclidean chart.
The physical, variable-coefficient localization has separate error terms. -/

noncomputable section
open TemperedDistribution FourierTransform
open scoped SchwartzMap Real Laplacian LineDeriv

namespace SmoothPoincare.MasterTwo

private theorem bessel_two_eq (u : 𝓢'(PoleModel, ℂ)) :
    besselPotential PoleModel ℂ 2 u = u + ((-(2 * π) ^ 2 : ℂ)⁻¹) • Δ u := by
  let a : PoleModel → ℂ := fun _ => 1
  let b : PoleModel → ℂ := fun x => (‖x‖ ^ 2 : ℝ)
  have ha : a.HasTemperateGrowth := by dsimp [a]; fun_prop
  have hb : b.HasTemperateGrowth := by dsimp [b]; fun_prop
  have e : besselPotential PoleModel ℂ 2 u = fourierMultiplierCLM ℂ (a + b) u := by
    unfold besselPotential
    congr 2
    ext x
    simp [a, b]
  have hπ : (-(2 * π) ^ 2 : ℂ) ≠ 0 := by exact_mod_cast (by positivity : (2 * π : ℝ) ^ 2 ≠ 0) |> neg_ne_zero.mpr
  rw [e, laplacian_eq_fourierMultiplierCLM, ← Complex.coe_smul, smul_smul]
  simp only [Complex.ofReal_neg, Complex.ofReal_pow, Complex.ofReal_mul, Complex.ofReal_ofNat,
    inv_mul_cancel₀ hπ, one_smul]
  rw [fourierMultiplierCLM_apply, smulLeftCLM_add ha hb, add_apply,
    fourierInv_add, show a = (fun _ => (1 : ℂ)) from rfl, smulLeftCLM_const, one_smul,
    fourierInv_fourier_eq, ← fourierMultiplierCLM_apply]
  simp only [b, Complex.ofReal_pow]

/-- Gain two full orders for the flat Laplacian at any real order, including
the negative orders of the compact chart coefficients. -/
theorem compactHodgeFlatGain {s : ℝ} {u : 𝓢'(PoleModel, ℂ)}
    (hu : MemSobolev s 2 u) (hd : MemSobolev s 2 (Δ u)) :
    MemSobolev (s + 2) 2 u := by
  rw [add_comm, ← memSobolev_besselPotential_iff, bessel_two_eq]
  exact hu.add (hd.smul _)

/-- One derivative is gained if the localized flat Laplacian lies one order
below the current field. Applied at -3, -2, -1 this reaches L². -/
theorem compactHodgeFlatGain_one {s : ℝ} {u : 𝓢'(PoleModel, ℂ)}
    (hu : MemSobolev s 2 u) (hd : MemSobolev (s - 1) 2 (Δ u)) :
    MemSobolev (s + 1) 2 u := by
  convert compactHodgeFlatGain (hu.mono (show s - 1 ≤ s by linarith)) hd using 1
  ring

end SmoothPoincare.MasterTwo
