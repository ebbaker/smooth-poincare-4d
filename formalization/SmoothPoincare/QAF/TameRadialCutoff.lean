import SmoothPoincare.MasterTwo.EnclosingLiouvilleFrame
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.InnerProductSpace.Calculus

/-! # The favorable radial cutoff term in real dimension four

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E07, checkout `ef772fc2f015`. Effective serving settings are unavailable.
The pointwise input is the trace estimate in master R04 (SHA-256 prefix
`0f371b2609f1`). The order of a positive complex frame is `(u, Ju, v, Jv)`.
-/

noncomputable section

open ContinuousAlternatingMap Module SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

/-- The real covector with the sign convention `dᶜs = −ds ∘ J`. -/
def tameConjugateCovector (J : PoleModel →L[ℝ] PoleModel)
    (α : PoleModel →L[ℝ] ℝ) : PoleModel →L[ℝ] ℝ :=
  -(α.comp J)

/-- The actual two-form `α ∧ (−α ∘ J)`, including when `α = ds`. -/
def tameRadialCutoffForm (J : PoleModel →L[ℝ] PoleModel)
    (α : PoleModel →L[ℝ] ℝ) : PoleTwoForm :=
  let toForm := ofSubsingleton ℝ PoleModel ℝ (0 : Fin 1)
  toForm α ∧[ℝ] toForm (tameConjugateCovector J α)

private theorem covector_wedge_apply (α β : PoleModel →L[ℝ] ℝ) (u v : PoleModel) :
    let toForm := ofSubsingleton ℝ PoleModel ℝ (0 : Fin 1)
    (toForm α ∧[ℝ] toForm β) ![u, v] = α u * β v - α v * β u := by
  let toForm := ofSubsingleton ℝ PoleModel ℝ (0 : Fin 1)
  have h := factorial_nsmul_wedge_product_eq_alternatization (toForm α)
    (toForm β) (ContinuousLinearMap.mul ℝ ℝ) (![u, v])
  rw [MultilinearMap.alternatization_apply] at h
  have hsum (f : Equiv.Perm (Fin 2) → ℝ) :
      (∑ σ, f σ) = ∑ i, ∑ σ : Equiv.Perm (Fin 1), f (Equiv.Perm.decomposeFin.symm (i, σ)) := by
    have hf := Fintype.sum_equiv
      (Equiv.Perm.decomposeFin : Equiv.Perm (Fin 2) ≃ Fin 2 × Equiv.Perm (Fin 1))
      f (fun a => f (Equiv.Perm.decomposeFin.symm a))
      (fun σ => (congrArg f (Equiv.Perm.decomposeFin.symm_apply_apply σ)).symm)
    rwa [Fintype.sum_prod_type] at hf
  have hbase (σ : Equiv.Perm (Fin 1)) : σ = 1 := Subsingleton.elim _ _
  simp only [MultilinearMap.domDomCongr_apply] at h
  rw [hsum] at h
  simp only [hbase, Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin,
    Nat.factorial_one, one_nsmul, mul_one, Fin.sum_univ_two,
    Equiv.Perm.decomposeFin.symm_sign] at h
  have hσ₀ : Equiv.Perm.decomposeFin.symm ((0 : Fin 2), 1) = 1 := by
    ext i
    fin_cases i <;> rfl
  have hσ₁ : Equiv.Perm.decomposeFin.symm ((1 : Fin 2), 1) = Equiv.swap 0 1 := by
    ext i
    fin_cases i <;> rfl
  have swap : (fun i : Fin 2 => ![u, v] (Equiv.swap 0 1 i)) = ![v, u] := by
    funext i
    fin_cases i <;> rfl
  norm_num [hσ₀, hσ₁, swap, ContinuousMultilinearMap.coe_coe, tensorProductMap_apply] at h
  change (toForm α ∧[ℝ] toForm β) ![u, v] = α u * β v + -(α v * β u) at h
  exact h.trans (by ring)

theorem tameRadialCutoffForm_apply (J : PoleModel →L[ℝ] PoleModel)
    (α : PoleModel →L[ℝ] ℝ) (u v : PoleModel) :
    tameRadialCutoffForm J α ![u, v] = α v * α (J u) - α u * α (J v) := by
  unfold tameRadialCutoffForm
  rw [covector_wedge_apply]
  change α u * -(α (J v)) - α v * -(α (J u)) = _
  ring

/-- This rank-one Hermitian form is semipositive on each complex line. -/
theorem tameRadialCutoffForm_complexLine (J : PoleModel →L[ℝ] PoleModel)
    (hJ : ∀ v, J (J v) = -v) (α : PoleModel →L[ℝ] ℝ) (v : PoleModel) :
    tameRadialCutoffForm J α ![v, J v] = (α v)^2 + (α (J v))^2 := by
  rw [tameRadialCutoffForm_apply, hJ, map_neg]
  ring

theorem tameRadialCutoffForm_invariant (J : PoleModel →L[ℝ] PoleModel)
    (hJ : ∀ v, J (J v) = -v) (α : PoleModel →L[ℝ] ℝ) (u v : PoleModel) :
    tameRadialCutoffForm J α ![J u, J v] = tameRadialCutoffForm J α ![u, v] := by
  simp only [tameRadialCutoffForm_apply, hJ, map_neg]
  ring

private theorem twoForm_wedge_comm (F K : PoleTwoForm) :
    (F ∧[ℝ] K) = (K ∧[ℝ] F) := by
  have h := wedge_antisymm F K
  have hre : (Fin.finAddCongr (m := 2) (n := 2)) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  rw [hre] at h
  norm_num at h
  exact h

/-- The mixed wedge of two actual real two-forms in ordered four coordinates. -/
theorem tame_wedge_apply_basis (F K : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) :
    (F ∧[ℝ] K) b =
      F ![b 0, b 1] * K ![b 2, b 3] + F ![b 2, b 3] * K ![b 0, b 1] -
      F ![b 0, b 2] * K ![b 1, b 3] - F ![b 1, b 3] * K ![b 0, b 2] +
      F ![b 0, b 3] * K ![b 1, b 2] + F ![b 1, b 2] * K ![b 0, b 3] := by
  have h := enclosingFrame_wedge_square (F + K) b
  rw [add_wedge, wedge_add, wedge_add, twoForm_wedge_comm K F] at h
  simp only [ContinuousAlternatingMap.add_apply] at h
  rw [enclosingFrame_wedge_square F, enclosingFrame_wedge_square K] at h
  unfold enclosingFramePfaffian at h
  simp only [ContinuousAlternatingMap.add_apply] at h
  linarith only [h]

private theorem twoForm_skew (F : PoleTwoForm) (u v : PoleModel) :
    F ![v, u] = -F ![u, v] := by
  simpa using F.toAlternatingMap.map_swap (v := ![u, v]) (i := (0 : Fin 2)) (j := 1)
    (by decide)

private theorem twoForm_diag (F : PoleTwoForm) (u : PoleModel) : F ![u, u] = 0 :=
  F.map_eq_zero_of_eq _ (i := (0 : Fin 2)) (j := 1) rfl (by decide)

private theorem twoForm_add_left (F : PoleTwoForm) (u v w : PoleModel) :
    F ![u + v, w] = F ![u, w] + F ![v, w] := by
  change F.curryLeft (u + v) ![w] = F.curryLeft u ![w] + F.curryLeft v ![w]
  rw [map_add]
  rfl

private theorem twoForm_smul_left (F : PoleTwoForm) (c : ℝ) (u v : PoleModel) :
    F ![c • u, v] = c * F ![u, v] := by
  change F.curryLeft (c • u) ![v] = c * F.curryLeft u ![v]
  rw [map_smul]
  rfl

private theorem twoForm_add_right (F : PoleTwoForm) (u v w : PoleModel) :
    F ![u, v + w] = F ![u, v] + F ![u, w] := by
  rw [twoForm_skew F (v + w) u, twoForm_add_left, twoForm_skew F v u,
    twoForm_skew F w u]
  ring

private theorem twoForm_smul_right (F : PoleTwoForm) (c : ℝ) (u v : PoleModel) :
    F ![u, c • v] = c * F ![u, v] := by
  rw [twoForm_skew F (c • v) u, twoForm_smul_left, twoForm_skew F v u]
  ring

/-- An explicit vector in the common kernel of `α` and `α ∘ J`.
Its complex-line evaluation is the coefficient of the cutoff wedge. -/
def tameRadialCutoffVector (α : PoleModel →L[ℝ] ℝ) (b : Basis (Fin 4) ℝ PoleModel) :
    PoleModel :=
  α (b 2) • b 0 + (-α (b 3)) • b 1 + (-α (b 0)) • b 2 + α (b 1) • b 3

/-- In a positive complex frame the cutoff wedge is exactly one evaluation of
the original form on a complex line. No metric on the frame is needed. -/
theorem tameRadialCutoff_wedge_eq_complexLine
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (α : PoleModel →L[ℝ] ℝ) (F : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel)
    (h01 : J (b 0) = b 1) (h23 : J (b 2) = b 3) :
    (F ∧[ℝ] tameRadialCutoffForm J α) b =
      F ![tameRadialCutoffVector α b, J (tameRadialCutoffVector α b)] := by
  have h10 : J (b 1) = -b 0 := h01 ▸ hJ (b 0)
  have h32 : J (b 3) = -b 2 := h23 ▸ hJ (b 2)
  have hw : J (tameRadialCutoffVector α b) =
      α (b 3) • b 0 + α (b 2) • b 1 + (-α (b 1)) • b 2 + (-α (b 0)) • b 3 := by
    simp only [tameRadialCutoffVector, map_add, map_smul, map_neg, h01, h10, h23, h32, smul_neg,
      neg_smul, neg_neg]
    abel
  rw [tame_wedge_apply_basis, hw]
  simp only [tameRadialCutoffForm_apply, h01, h10, h23, h32, map_neg,
    tameRadialCutoffVector, twoForm_add_left, twoForm_smul_left, twoForm_add_right,
    twoForm_smul_right, twoForm_diag,
    twoForm_skew F (b 0) (b 1), twoForm_skew F (b 0) (b 2), twoForm_skew F (b 0) (b 3),
    twoForm_skew F (b 1) (b 2), twoForm_skew F (b 1) (b 3), twoForm_skew F (b 2) (b 3)]
  ring

/-- Taming implies the favorable sign in the complex orientation, including
where the cutoff covector vanishes. -/
theorem tameRadialCutoff_wedge_nonneg
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (α : PoleModel →L[ℝ] ℝ) (F : PoleTwoForm)
    (hF : ∀ v, v ≠ 0 → 0 < F ![v, J v]) (b : Basis (Fin 4) ℝ PoleModel)
    (h01 : J (b 0) = b 1) (h23 : J (b 2) = b 3) :
    0 ≤ (F ∧[ℝ] tameRadialCutoffForm J α) b := by
  rw [tameRadialCutoff_wedge_eq_complexLine J hJ α F b h01 h23]
  by_cases hz : tameRadialCutoffVector α b = 0
  · simp [hz, twoForm_diag]
  · exact (hF _ hz).le

/-- A `J`-anti-invariant two-form annihilates the cutoff wedge as a four-form. -/
theorem tameRadialCutoff_antiInvariant_wedge_eq_zero
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (α : PoleModel →L[ℝ] ℝ) (B : PoleTwoForm)
    (hB : ∀ u v, B ![J u, J v] = -B ![u, v]) (b : Basis (Fin 4) ℝ PoleModel)
    (h01 : J (b 0) = b 1) (h23 : J (b 2) = b 3) :
    (B ∧[ℝ] tameRadialCutoffForm J α) = 0 := by
  have hline (v : PoleModel) : B ![v, J v] = 0 := by
    have h := hB v (J v)
    rw [hJ, ← neg_one_smul ℝ v, twoForm_smul_right, twoForm_skew B v (J v)] at h
    linarith only [h]
  have hb : (B ∧[ℝ] tameRadialCutoffForm J α) b = 0 := by
    rw [tameRadialCutoff_wedge_eq_complexLine J hJ α B b h01 h23, hline]
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  rw [(B ∧[ℝ] tameRadialCutoffForm J α).toAlternatingMap.eq_smul_basis_det b]
  change (B ∧[ℝ] tameRadialCutoffForm J α) b • b.det = _
  simp [hb]

/-- The same sign holds after multiplying the cutoff form by the nonnegative
scalar derivative of a monotone radial cutoff. -/
theorem tameRadialCutoff_weighted_wedge_nonneg
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (α : PoleModel →L[ℝ] ℝ) (F : PoleTwoForm)
    (hF : ∀ v, v ≠ 0 → 0 < F ![v, J v]) (b : Basis (Fin 4) ℝ PoleModel)
    (h01 : J (b 0) = b 1) (h23 : J (b 2) = b 3)
    {weight : ℝ} (hweight : 0 ≤ weight) :
    0 ≤ (F ∧[ℝ] (weight • tameRadialCutoffForm J α)) b := by
  rw [wedge_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul]
  exact mul_nonneg hweight (tameRadialCutoff_wedge_nonneg J hJ α F hF b h01 h23)

/-- The radial one-form `dᶜ_J |x|²` on the coordinate model. The field of real
linear maps `J` may vary with the coordinate point. -/
def tameRadialConjugateForm (J : PoleModel → PoleModel →L[ℝ] PoleModel)
    (x : PoleModel) : PoleModel [⋀^Fin 1]→L[ℝ] ℝ :=
  ofSubsingleton ℝ PoleModel ℝ (0 : Fin 1)
    (tameConjugateCovector (J x) (fderiv ℝ (fun y : PoleModel => ‖y‖ ^ 2) x))

theorem differentiableAt_tameRadialConjugateForm
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (x : PoleModel)
    (hJ : DifferentiableAt ℝ J x) : DifferentiableAt ℝ (tameRadialConjugateForm J) x := by
  let toForm := (ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ)
    (0 : Fin 1)).toContinuousLinearMap
  let radialDifferential : PoleModel →L[ℝ] PoleModel →L[ℝ] ℝ :=
    2 • innerSL ℝ
  have hcomp : DifferentiableAt ℝ
      (fun y => -(radialDifferential y).comp (J y)) x :=
    (radialDifferential.differentiableAt.clm_comp hJ).neg
  have heq : tameRadialConjugateForm J =
      fun y => toForm (-(radialDifferential y).comp (J y)) := by
    funext y
    rw [tameRadialConjugateForm, fderiv_norm_sq_apply]
    rfl
  rw [heq]
  exact toForm.differentiableAt.comp x hcomp

private theorem alternating_derivative_apply_pair
    (L : PoleModel →L[ℝ] (PoleModel [⋀^Fin 1]→L[ℝ] ℝ)) (u v : PoleModel) :
    alternatizeUncurryFin L ![u, v] = L u ![v] - L v ![u] := by
  have h₀ : (0 : Fin 2).removeNth ![u, v] = ![v] := by
    funext i
    fin_cases i
    rfl
  have h₁ : (1 : Fin 2).removeNth ![u, v] = ![u] := by
    funext i
    fin_cases i
    rfl
  rw [alternatizeUncurryFin_apply, Fin.sum_univ_two, h₀, h₁]
  norm_num [sub_eq_add_neg]

/-- The ordinary exterior derivative of the cut-off radial one-form has the
exact unscaled product term, with its coefficient given by the scalar derivative. -/
theorem tameRadialConjugateForm_extDeriv_cutoff
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (cutoff : ℝ → ℝ) (x : PoleModel)
    (hcutoff : DifferentiableAt ℝ cutoff (‖x‖ ^ 2)) (hJ : DifferentiableAt ℝ J x) :
    extDeriv (fun y => cutoff (‖y‖ ^ 2) • tameRadialConjugateForm J y) x =
      cutoff (‖x‖ ^ 2) • extDeriv (tameRadialConjugateForm J) x +
        deriv cutoff (‖x‖ ^ 2) • tameRadialCutoffForm (J x)
          (fderiv ℝ (fun y : PoleModel => ‖y‖ ^ 2) x) := by
  let s (y : PoleModel) : ℝ := ‖y‖ ^ 2
  let α := fderiv ℝ s x
  have hs : HasFDerivAt s α x :=
    (hasStrictFDerivAt_norm_sq x).hasFDerivAt.differentiableAt.hasFDerivAt
  have hc : HasFDerivAt (fun y => cutoff (s y)) (deriv cutoff (s x) • α) x :=
    hcutoff.hasDerivAt.comp_hasFDerivAt x hs
  change extDeriv (fun y => cutoff (s y) • tameRadialConjugateForm J y) x =
    cutoff (s x) • extDeriv (tameRadialConjugateForm J) x +
      deriv cutoff (s x) • tameRadialCutoffForm (J x) α
  rw [extDeriv, fderiv_fun_smul hc.differentiableAt
    (differentiableAt_tameRadialConjugateForm J x hJ), hc.fderiv,
    alternatizeUncurryFin_add, alternatizeUncurryFin_smul]
  congr 1
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = ![v 0, v 1] := by
    funext i
    fin_cases i <;> rfl
  conv_lhs => rw [hv]
  conv_rhs => rw [hv]
  rw [alternating_derivative_apply_pair, ContinuousAlternatingMap.smul_apply,
    tameRadialCutoffForm_apply, smul_eq_mul]
  change (deriv cutoff (s x) * α (v 0)) * -(α (J x (v 1))) -
    (deriv cutoff (s x) * α (v 1)) * -(α (J x (v 0))) = _
  ring

/-- For a nondecreasing radial cutoff its actual derivative coefficient has
the favorable sign in every supplied positive complex frame. -/
theorem tameRadialCutoff_deriv_wedge_nonneg
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (x : PoleModel)
    (hJ : ∀ v, J x (J x v) = -v) (cutoff : ℝ → ℝ) (hcutoff : Monotone cutoff)
    (F : PoleTwoForm) (hF : ∀ v, v ≠ 0 → 0 < F ![v, J x v])
    (b : Basis (Fin 4) ℝ PoleModel) (h01 : J x (b 0) = b 1) (h23 : J x (b 2) = b 3) :
    0 ≤ (F ∧[ℝ] (deriv cutoff (‖x‖ ^ 2) • tameRadialCutoffForm (J x)
      (fderiv ℝ (fun y : PoleModel => ‖y‖ ^ 2) x))) b :=
  tameRadialCutoff_weighted_wedge_nonneg (J x) hJ _ F hF b h01 h23 hcutoff.deriv_nonneg

/-- Dropping the nonnegative derivative term gives the pointwise inequality
used before integrating over a punctured ball. -/
theorem tameRadialConjugateForm_cutoff_wedge_lowerBound
    (J : PoleModel → PoleModel →L[ℝ] PoleModel) (x : PoleModel)
    (hJ : ∀ v, J x (J x v) = -v) (hdJ : DifferentiableAt ℝ J x)
    (cutoff : ℝ → ℝ) (hcutoff : Monotone cutoff)
    (hdcutoff : DifferentiableAt ℝ cutoff (‖x‖ ^ 2))
    (F : PoleTwoForm) (hF : ∀ v, v ≠ 0 → 0 < F ![v, J x v])
    (b : Basis (Fin 4) ℝ PoleModel) (h01 : J x (b 0) = b 1) (h23 : J x (b 2) = b 3) :
    cutoff (‖x‖ ^ 2) * (F ∧[ℝ] extDeriv (tameRadialConjugateForm J) x) b ≤
      (F ∧[ℝ] extDeriv (fun y => cutoff (‖y‖ ^ 2) • tameRadialConjugateForm J y) x) b := by
  rw [tameRadialConjugateForm_extDeriv_cutoff J cutoff x hdcutoff hdJ, wedge_add, wedge_smul,
    ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply, smul_eq_mul]
  exact le_add_of_nonneg_right (tameRadialCutoff_deriv_wedge_nonneg J x hJ cutoff hcutoff
    F hF b h01 h23)

end SmoothPoincare.QAF
