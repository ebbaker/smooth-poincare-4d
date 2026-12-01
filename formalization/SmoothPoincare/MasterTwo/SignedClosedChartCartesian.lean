import SmoothPoincare.MasterTwo.WeightedNegativeFrameMarked
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.InnerProductSpace.Harmonic.Basic

/-! # Harmonic Cartesian coefficients of a closed positive two-form

M2F-03-E03 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The four first-order equations use the increasing slots 01, 02, 03, 12, 13, 23.
-/

noncomputable section

open Filter Set
open scoped ContDiff Laplacian Topology RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

local notation "eᵢ" => (EuclideanSpace.basisFun (Fin 4) ℝ)
local notation "pᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 6))

private def cartPartial (i : Fin 4) (f : PoleModel → ℝ) (x : PoleModel) : ℝ :=
  fderiv ℝ f x (eᵢ i)

private theorem partial_differentiableAt {f : PoleModel → ℝ} {x : PoleModel}
    (hf : ContDiffAt ℝ 2 f x) (i : Fin 4) :
    DifferentiableAt ℝ (cartPartial i f) x :=
  (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt_one.clm_apply
    (differentiableAt_const _)

private theorem cartPartial_second {f : PoleModel → ℝ} {x : PoleModel} (hf : ContDiffAt ℝ 2 f x)
    (i j : Fin 4) :
    cartPartial i (cartPartial j f) x = fderiv ℝ (fderiv ℝ f) x (eᵢ i) (eᵢ j) := by
  have hd : DifferentiableAt ℝ (fderiv ℝ f) x :=
    (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt_one
  change fderiv ℝ (fun y => fderiv ℝ f y (eᵢ j)) x (eᵢ i) = _
  rw [fderiv_clm_apply hd (differentiableAt_const (eᵢ j))]
  simp

private theorem partial_comm {f : PoleModel → ℝ} {x : PoleModel} (hf : ContDiffAt ℝ 2 f x)
    (i j : Fin 4) : cartPartial i (cartPartial j f) x = cartPartial j (cartPartial i f) x := by
  rw [cartPartial_second hf, cartPartial_second hf]
  exact hf.isSymmSndFDerivAt (by simp) (eᵢ i) (eᵢ j)

private theorem laplacian_eq_partial (f : PoleModel → ℝ) (x : PoleModel)
    (hf : ContDiffAt ℝ 2 f x) :
    Δ f x = ∑ i : Fin 4, cartPartial i (cartPartial i f) x := by
  rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis f eᵢ]
  simp [iteratedFDeriv_two_apply, cartPartial_second hf]

private theorem extDeriv_apply_three {form : PoleModel → PoleTwoForm} {x : PoleModel}
    (hform : DifferentiableAt ℝ form x) (u v w : PoleModel) :
    extDeriv form x ![u, v, w] =
      fderiv ℝ (fun y => form y ![v, w]) x u -
      fderiv ℝ (fun y => form y ![u, w]) x v +
      fderiv ℝ (fun y => form y ![u, v]) x w := by
  have h0 : (0 : Fin 3).removeNth ![u, v, w] = ![v, w] := by
    ext i
    fin_cases i <;> rfl
  have h1 : (1 : Fin 3).removeNth ![u, v, w] = ![u, w] := by
    ext i
    fin_cases i <;> rfl
  have h2 : (2 : Fin 3).removeNth ![u, v, w] = ![u, v] := by
    ext i
    fin_cases i <;> rfl
  rw [extDeriv_apply hform, Fin.sum_univ_three, h0, h1, h2]
  norm_num [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, sub_eq_add_neg]

/-- Six increasing Cartesian evaluations, with their Euclidean inner product. -/
def signedCartesianCoefficients (β : PoleTwoForm) : EuclideanSpace ℝ (Fin 6) :=
  WithLp.toLp 2 (flatCoordinateFormEquiv β)

private def signedCartesianCoefficientsCLM : PoleTwoForm →L[ℝ] EuclideanSpace ℝ (Fin 6) :=
  (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 6 => ℝ)).symm.toContinuousLinearMap.comp
      flatCoordinateFormEquiv.toContinuousLinearMap

theorem signedCartesianCoefficients_contDiffAt {β : PoleModel → PoleTwoForm}
    {x : PoleModel} (hβ : ContDiffAt ℝ ∞ β x) :
    ContDiffAt ℝ ∞ (fun z => signedCartesianCoefficients (β z)) x :=
  signedCartesianCoefficientsCLM.contDiff.contDiffAt.comp x hβ

private theorem coefficient_eval (β : PoleTwoForm) (j : Fin 6) :
    signedCartesianCoefficients β j =
      β ![eᵢ ( (![0, 0, 0, 1, 1, 2] : Fin 6 → Fin 4) j),
        eᵢ ((![1, 2, 3, 2, 3, 3] : Fin 6 → Fin 4) j)] := by
  change flatCoordinateFormCoefficients β j = _
  unfold flatCoordinateFormCoefficients
  congr 1
  funext k
  fin_cases j <;> fin_cases k <;> rfl

private theorem signedCartesian_laplacian_sums {U : Set PoleModel} (hU : IsOpen U)
    {β : PoleModel → PoleTwoForm} (hβ : ∀ x ∈ U, ContDiffAt ℝ ∞ β x)
    (hclosed : ∀ x ∈ U, extDeriv β x = 0)
    (hstar : ∀ x ∈ U, flatCoordinateStar (flatCoordinateFormEquiv (β x)) =
      flatCoordinateFormEquiv (β x)) :
    ∀ x ∈ U, ∀ j : Fin 6, Δ (fun z => signedCartesianCoefficients (β z) j) x = 0 := by
  let u (j : Fin 6) (z : PoleModel) := signedCartesianCoefficients (β z) j
  let a := u 0
  let b := u 1
  let c := u 2
  have hs (j : Fin 6) (x : PoleModel) (hx : x ∈ U) : ContDiffAt ℝ 2 (u j) x :=
    pᵢ j |>.contDiff.contDiffAt.comp x ((signedCartesianCoefficients_contDiffAt (hβ x hx)).of_le (by simp))
  have hs3 : EqOn (u 3) c U := fun z hz => (congrFun (hstar z hz) 3).symm
  have hs4 : EqOn (u 4) (-b) U := fun z hz => (congrFun (hstar z hz) 4).symm
  have hs5 : EqOn (u 5) a U := fun z hz => (congrFun (hstar z hz) 5).symm
  let F₀ (z : PoleModel) := cartPartial 0 c z - cartPartial 1 b z + cartPartial 2 a z
  let F₁ (z : PoleModel) := -cartPartial 0 b z - cartPartial 1 c z + cartPartial 3 a z
  let F₂ (z : PoleModel) := cartPartial 0 a z - cartPartial 2 c z + cartPartial 3 b z
  let F₃ (z : PoleModel) := cartPartial 1 a z + cartPartial 2 b z + cartPartial 3 c z
  have hEq : ∀ z ∈ U, F₀ z = 0 ∧ F₁ z = 0 ∧ F₂ z = 0 ∧ F₃ z = 0 := by
    intro x hx
    have hn : ∀ {f g : PoleModel → ℝ}, EqOn f g U → ∀ i, cartPartial i f x = cartPartial i g x := by
      intro f g h i
      have he : f =ᶠ[𝓝 x] g := eventuallyEq_of_mem (hU.mem_nhds hx) (fun y hy => h hy)
      exact DFunLike.congr_fun he.fderiv_eq _
    have heval (j : Fin 6) :
        (fun z => β z ![eᵢ ((![0, 0, 0, 1, 1, 2] : Fin 6 → Fin 4) j),
          eᵢ ((![1, 2, 3, 2, 3, 3] : Fin 6 → Fin 4) j)]) = u j :=
      funext fun z => (coefficient_eval (β z) j).symm
    have h (i j k : Fin 4) :
        fderiv ℝ (fun z => β z ![eᵢ j, eᵢ k]) x (eᵢ i) -
        fderiv ℝ (fun z => β z ![eᵢ i, eᵢ k]) x (eᵢ j) +
        fderiv ℝ (fun z => β z ![eᵢ i, eᵢ j]) x (eᵢ k) = 0 := by
      rw [← extDeriv_apply_three ((hβ x hx).differentiableAt (by simp)), hclosed x hx]
      rfl
    have h012 : cartPartial 0 (u 3) x - cartPartial 1 b x + cartPartial 2 a x = 0 := by
      simpa [cartPartial, a, b, ← heval 3, ← heval 1, ← heval 0] using h 0 1 2
    have h013 : cartPartial 0 (u 4) x - cartPartial 1 c x + cartPartial 3 a x = 0 := by
      simpa [cartPartial, c, a, ← heval 4, ← heval 2, ← heval 0] using h 0 1 3
    have h023 : cartPartial 0 (u 5) x - cartPartial 2 c x + cartPartial 3 b x = 0 := by
      simpa [cartPartial, c, b, ← heval 5, ← heval 2, ← heval 1] using h 0 2 3
    have h123 : cartPartial 1 (u 5) x - cartPartial 2 (u 4) x + cartPartial 3 (u 3) x = 0 := by
      simpa [cartPartial, ← heval 5, ← heval 4, ← heval 3] using h 1 2 3
    have hneg (i : Fin 4) : cartPartial i (-b) x = -cartPartial i b x := by
      unfold cartPartial
      rw [fderiv_neg, neg_apply]
    rw [hn hs3] at h012
    rw [hn hs4, hneg] at h013
    rw [hn hs5] at h023
    rw [hn hs5, hn hs4, hn hs3, hneg, sub_neg_eq_add] at h123
    exact ⟨h012, h013, h023, h123⟩
  intro x hx j
  have hzero (F : PoleModel → ℝ) (hF : EqOn F 0 U) (i : Fin 4) :
      cartPartial i F x = 0 := by
    have he : F =ᶠ[𝓝 x] 0 := eventuallyEq_of_mem (hU.mem_nhds hx) (fun y hy => hF hy)
    unfold cartPartial
    rw [he.fderiv_eq]
    change fderiv ℝ (fun _ : PoleModel => (0 : ℝ)) x (eᵢ i) = 0
    simp
  have h₀ := hzero F₀ (fun z hz => (hEq z hz).1)
  have h₁ := hzero F₁ (fun z hz => (hEq z hz).2.1)
  have h₂ := hzero F₂ (fun z hz => (hEq z hz).2.2.1)
  have h₃ := hzero F₃ (fun z hz => (hEq z hz).2.2.2)
  have d (j : Fin 6) (i : Fin 4) := partial_differentiableAt (hs j x hx) i
  have add (f g : PoleModel → ℝ) (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x)
      (i : Fin 4) : cartPartial i (f + g) x = cartPartial i f x + cartPartial i g x := by
    simp [cartPartial, fderiv_add hf hg]
  have sub (f g : PoleModel → ℝ) (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x)
      (i : Fin 4) : cartPartial i (f - g) x = cartPartial i f x - cartPartial i g x := by
    simp [cartPartial, fderiv_sub hf hg]
  have neg (f : PoleModel → ℝ) (i : Fin 4) :
      cartPartial i (-f) x = -cartPartial i f x := by
    simp [cartPartial, fderiv_neg]
  have aDiff (i : Fin 4) : DifferentiableAt ℝ (cartPartial i a) x := d 0 i
  have bDiff (i : Fin 4) : DifferentiableAt ℝ (cartPartial i b) x := d 1 i
  have cDiff (i : Fin 4) : DifferentiableAt ℝ (cartPartial i c) x := d 2 i
  change ∀ i, cartPartial i (cartPartial 0 c - cartPartial 1 b + cartPartial 2 a) x = 0 at h₀
  change ∀ i, cartPartial i (-cartPartial 0 b - cartPartial 1 c + cartPartial 3 a) x = 0 at h₁
  change ∀ i, cartPartial i (cartPartial 0 a - cartPartial 2 c + cartPartial 3 b) x = 0 at h₂
  change ∀ i, cartPartial i (cartPartial 1 a + cartPartial 2 b + cartPartial 3 c) x = 0 at h₃
  simp only [add _ _ ((cDiff 0).sub (bDiff 1)) (aDiff 2), sub _ _ (cDiff 0) (bDiff 1)] at h₀
  simp only [add _ _ ((bDiff 0).neg.sub (cDiff 1)) (aDiff 3),
    sub _ _ (bDiff 0).neg (cDiff 1), neg] at h₁
  simp only [add _ _ ((aDiff 0).sub (cDiff 2)) (bDiff 3), sub _ _ (aDiff 0) (cDiff 2)] at h₂
  simp only [add _ _ ((aDiff 1).add (bDiff 2)) (cDiff 3), add _ _ (aDiff 1) (bDiff 2)] at h₃
  have ha : Δ a x = 0 := by
    rw [laplacian_eq_partial a x (hs 0 x hx), Fin.sum_univ_four]
    linarith only [h₀ 2, h₁ 3, h₂ 0, h₃ 1,
      partial_comm (hs 2 x hx) 2 0, partial_comm (hs 1 x hx) 2 1,
      partial_comm (hs 1 x hx) 3 0, partial_comm (hs 2 x hx) 3 1]
  have hb : Δ b x = 0 := by
    rw [laplacian_eq_partial b x (hs 1 x hx), Fin.sum_univ_four]
    linarith only [h₀ 1, h₁ 0, h₂ 3, h₃ 2,
      partial_comm (hs 2 x hx) 1 0, partial_comm (hs 0 x hx) 1 2,
      partial_comm (hs 0 x hx) 0 3, partial_comm (hs 2 x hx) 3 2]
  have hc : Δ c x = 0 := by
    rw [laplacian_eq_partial c x (hs 2 x hx), Fin.sum_univ_four]
    linarith only [h₀ 0, h₁ 1, h₂ 2, h₃ 3,
      partial_comm (hs 1 x hx) 0 1, partial_comm (hs 0 x hx) 0 2,
      partial_comm (hs 0 x hx) 1 3, partial_comm (hs 1 x hx) 2 3]
  have hΔ {f g : PoleModel → ℝ} (h : EqOn f g U) : Δ f x = Δ g x :=
    (InnerProductSpace.laplacian_congr_nhds (eventuallyEq_of_mem (hU.mem_nhds hx)
      (fun y hy => h hy))).eq_of_nhds
  change Δ (u j) x = 0
  fin_cases j
  · exact ha
  · exact hb
  · exact hc
  · exact (hΔ hs3).trans hc
  · change Δ (u 4) x = 0
    rw [hΔ hs4, InnerProductSpace.laplacian_neg, Pi.neg_apply, hb, neg_zero]
  · exact (hΔ hs5).trans ha

/-- A smooth closed positive two-form in a Euclidean four-chart has harmonic
increasing coefficients. Any fixed Euclidean two-form gives a harmonic scalar. -/
theorem signedCartesianProjection_harmonic {U : Set PoleModel} (hU : IsOpen U)
    (β : PoleModel → PoleTwoForm) (hβ : ∀ x ∈ U, ContDiffAt ℝ ∞ β x)
    (hclosed : ∀ x ∈ U, extDeriv β x = 0)
    (hstar : ∀ x ∈ U, flatCoordinateStar (flatCoordinateFormEquiv (β x)) =
      flatCoordinateFormEquiv (β x))
    (γ : EuclideanSpace ℝ (Fin 6)) :
    InnerProductSpace.HarmonicOnNhd (fun x => ⟪signedCartesianCoefficients (β x), γ⟫) U := by
  let w := fun z => signedCartesianCoefficients (β z)
  have hw (x : PoleModel) (hx : x ∈ U) : ContDiffAt ℝ 2 w x :=
    (signedCartesianCoefficients_contDiffAt (hβ x hx)).of_le (by simp)
  have hv : InnerProductSpace.HarmonicOnNhd w U := by
    intro x hx
    refine ⟨hw x hx, ?_⟩
    filter_upwards [hU.mem_nhds hx] with z hz
    ext j
    change pᵢ j (Δ w z) = 0
    have h := (hw z hz).laplacian_CLM_comp_left (l := pᵢ j)
    exact h.symm.trans (signedCartesian_laplacian_sums hU hβ hclosed hstar z hz j)
  exact hv.comp_CLM ((innerSL ℝ).flip γ)

end SmoothPoincare.MasterTwo
