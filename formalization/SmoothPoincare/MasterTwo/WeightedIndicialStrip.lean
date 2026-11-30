import SmoothPoincare.MasterTwo.WeightedIndicialModes
import SmoothPoincare.MasterTwo.WeightedFlatLaplacian
import Mathlib.Analysis.SpecialFunctions.Pow.Complex

/-! # The open flat indicial strip from scalar spherical separation
Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
The outstanding supplier concerns scalar harmonic functions and angular degree
zero only. The first-order exclusion and both real and imaginary equations are derived. -/
noncomputable section
open Filter InnerProductSpace
open scoped Topology
namespace SmoothPoincare.MasterTwo

/-- Homogeneity only on the puncture, including complex oscillatory exponents. -/
def FlatScalarHomogeneous (q : ℂ) (u : PoleModel → ℂ) : Prop :=
  ∀ (x : PoleModel), x ≠ 0 → ∀ t : ℝ, 0 < t → u (t • x) = (t : ℂ) ^ q * u x

/-- Scalar harmonic separation on S³, restricted to the exponent being tested.
Degree zero says only that the restriction to the unit sphere is constant. -/
def FlatScalarSphericalResolution (q : ℂ) : Prop :=
  ∀ u : PoleModel → ℂ, FlatScalarHomogeneous q u →
    (∀ x, x ≠ 0 → HarmonicAt (fun z => (u z).re) x ∧ HarmonicAt (fun z => (u z).im) x) →
    (∃ x, x ≠ 0 ∧ u x ≠ 0) →
    ∃ l : ℕ, q * (q + 2) = (l : ℂ) * (l + 2) ∧
      (l = 0 → ∀ x y : PoleModel, ‖x‖ = 1 → ‖y‖ = 1 → u x = u y)

private theorem flatD0_congrAt {a b : PoleModel → Fin 4 → ℝ} {x : PoleModel}
    (h : a =ᶠ[𝓝 x] b) : flatWeightedD0 a x = flatWeightedD0 b x := by
  simp only [flatWeightedD0, h.fderiv_eq]

/-- Every complex homogeneous solution of the complexified flat equation in the
open strip vanishes, conditional on the stated scalar spherical resolution. -/
theorem flatIndicial_openStrip_of_scalarResolution {q : ℂ} (hlo : -3 < q.re) (hhi : q.re < 0)
    (hs : FlatScalarSphericalResolution q) (a : PoleModel → Fin 4 → ℂ)
    (hom : ∀ j, FlatScalarHomogeneous q (fun x => a x j))
    (smoothRe : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).re) x)
    (smoothIm : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).im) x)
    (reD : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).re) x = 0)
    (imD : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).im) x = 0) :
    ∀ x, x ≠ 0 → a x = 0 := by
  let e : PoleModel := EuclideanSpace.single 0 1
  have he : ‖e‖ = 1 := by simp [e]
  have profile (j : Fin 4) (x : PoleModel) (hx : x ≠ 0) :
      a x j = ((‖x‖ ^ 2)⁻¹ : ℝ) * a e j := by
    by_cases hz : ∃ y, y ≠ 0 ∧ a y j ≠ 0
    · have harmonic (y : PoleModel) (hy : y ≠ 0) :
          HarmonicAt (fun z => (a z j).re) y ∧ HarmonicAt (fun z => (a z j).im) y := by
        have near : ∀ᶠ z in 𝓝 y, z ≠ 0 := isOpen_ne.mem_nhds hy
        exact ⟨flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero (smoothRe y hy)
          (near.mono fun z hz => reD z hz) j,
          flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero (smoothIm y hy)
          (near.mono fun z hz => imD z hz) j⟩
      obtain ⟨l, hl, hc⟩ := hs _ (hom j) harmonic hz
      obtain ⟨hq, hl0⟩ := flatScalarIndicial_openStrip hl hlo hhi
      let u := ‖x‖⁻¹ • x
      have hu : ‖u‖ = 1 := by simp [u, norm_smul, norm_ne_zero_iff.mpr hx]
      have hxu : ‖x‖ • u = x := by simp [u, smul_smul, norm_ne_zero_iff.mpr hx]
      have h := hom j u (norm_ne_zero_iff.mp (hu ▸ one_ne_zero)) ‖x‖ (norm_pos_iff.mpr hx)
      dsimp only at h
      rw [hxu, hc hl0 u e hu he, hq] at h
      simpa only [Complex.cpow_neg, Complex.cpow_two, Complex.ofReal_inv, Complex.ofReal_pow] using h
    · push Not at hz
      rw [hz x hx, hz e (norm_ne_zero_iff.mp (he ▸ one_ne_zero)), mul_zero]
  let vR : Fin 4 → ℝ := fun j => (a e j).re
  let vI : Fin 4 → ℝ := fun j => (a e j).im
  have hr (x : PoleModel) (hx : x ≠ 0) :
      flatMinusTwoProfile vR =ᶠ[𝓝 x] fun z j => (a z j).re := by
    filter_upwards [isOpen_ne.mem_nhds hx] with z hz
    funext j
    rw [profile j z hz]
    simp only [flatMinusTwoProfile, vR, Pi.smul_apply, smul_eq_mul, Complex.mul_re,
      Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
  have hi (x : PoleModel) (hx : x ≠ 0) :
      flatMinusTwoProfile vI =ᶠ[𝓝 x] fun z j => (a z j).im := by
    filter_upwards [isOpen_ne.mem_nhds hx] with z hz
    funext j
    rw [profile j z hz]
    simp only [flatMinusTwoProfile, vI, Pi.smul_apply, smul_eq_mul, Complex.mul_im,
      Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
  have hR := (flatMinusTwoProfile_kernel_iff vR).mp
    (fun x hx => (flatD0_congrAt (hr x hx)).trans (reD x hx))
  have hI := (flatMinusTwoProfile_kernel_iff vI).mp
    (fun x hx => (flatD0_congrAt (hi x hx)).trans (imD x hx))
  intro x hx
  funext j
  have hz : a e j = 0 := Complex.ext (congrFun hR j) (congrFun hI j)
  rw [profile j x hx, hz, mul_zero]
  rfl

end SmoothPoincare.MasterTwo
