import SmoothPoincare.QAF.HopfFrame
import Mathlib.GroupTheory.Perm.Fin

/-! # The quotient and Reeb test for an exact Hopf trace

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
QAF-F10-E04, following `prop:ball-hopf` in the manuscript at `4e1ddafc`.
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Manifold Metric
open scoped Manifold ContDiff RealInnerProductSpace Topology

set_option backward.isDefEq.respectTransparency false

namespace SmoothPoincare.QAF

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem perm_sign_smul_twice {ι : Type*} [Fintype ι] [DecidableEq ι]
    (σ : Equiv.Perm ι) (z : ℝ) : σ.sign • (σ.sign • z) = z := by
  rw [smul_smul]
  nth_rw 1 [← Int.units_inv_eq_self σ.sign]
  rw [inv_mul_cancel, one_smul]

private theorem zero_wedge_apply {k : ℕ} (f : E [⋀^Fin 0]→L[ℝ] ℝ)
    (b : E [⋀^Fin k]→L[ℝ] ℝ) (v : Fin k → E) :
    wedgeProduct f b (ContinuousLinearMap.mul ℝ ℝ) (v ∘ finCongr (Nat.zero_add k)) = f 0 * b v := by
  classical
  let e := finCongr (Nat.zero_add k)
  rw [wedge_product_eq_alternatization, MultilinearMap.alternatization_apply]
  simp only [Nat.factorial_zero, one_mul, MultilinearMap.domDomCongr_apply,
    ContinuousMultilinearMap.coe_coe, tensorProductMap_apply, ContinuousLinearMap.mul_apply']
  have hTerm (σ : Equiv.Perm (Fin (0 + k))) :
      σ.sign • (f ((fun i => (v ∘ e) (σ i)) ∘ Fin.castAdd k) *
        b ((fun i => (v ∘ e) (σ i)) ∘ Fin.natAdd 0)) = f 0 * b v := by
    have hZero : ((fun i => (v ∘ e) (σ i)) ∘ Fin.castAdd k) = 0 :=
      Subsingleton.elim _ _
    have hRight : ((fun i => (v ∘ e) (σ i)) ∘ Fin.natAdd 0) = v ∘ e.permCongr σ := by
      funext j
      have hj : e.symm j = Fin.natAdd 0 j := Fin.ext (by simp [e])
      simp [hj]
    rw [hZero, hRight]
    have hPerm := b.toAlternatingMap.map_perm v (e.permCongr σ)
    change b (v ∘ (e.permCongr σ)) = _ at hPerm
    rw [Equiv.Perm.sign_permCongr] at hPerm
    rw [hPerm, mul_smul_comm, perm_sign_smul_twice]
    rfl
  have hSum :
      (∑ σ : Equiv.Perm (Fin (0 + k)),
        σ.sign • (f ((fun i => (v ∘ e) (σ i)) ∘ Fin.castAdd k) *
          b ((fun i => (v ∘ e) (σ i)) ∘ Fin.natAdd 0))) =
      ∑ _ : Equiv.Perm (Fin (0 + k)), f 0 * b v :=
    Finset.sum_congr rfl (fun σ _ => hTerm σ)
  rw [hSum, Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin,
    Nat.zero_add, nsmul_eq_mul, smul_eq_mul]
  exact inv_mul_cancel_left₀ (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k)) _

private theorem wedge_one_apply {k : ℕ}
    (a : E [⋀^Fin 1]→L[ℝ] ℝ) (b : E [⋀^Fin (k+1)]→L[ℝ] ℝ) (v : Fin (k+2) → E) :
    wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ) (v ∘ finCongr (Nat.add_comm 1 (k+1))) =
      ∑ j : Fin (k+2), ((-1 : ℤˣ)^j.val) • (a ![v j] * b (j.removeNth v)) := by
  classical
  let e := finCongr (Nat.add_comm 1 (k+1))
  rw [wedge_product_eq_alternatization, MultilinearMap.alternatization_apply]
  simp only [Nat.factorial_one, one_mul, MultilinearMap.domDomCongr_apply,
    ContinuousMultilinearMap.coe_coe, tensorProductMap_apply, ContinuousLinearMap.mul_apply']
  let p : Equiv.Perm (Fin (1 + (k + 1))) ≃ Fin (k + 2) × Equiv.Perm (Fin (k+1)) :=
    (Equiv.permCongr e).trans Equiv.Perm.decomposeFin'
  -- reorder the full permutation sum into fibers over the first value
  rw [← p.symm.sum_comp _]
  simp only [Fintype.sum_prod_type]
  have hTerm (j : Fin (k+2)) (τ : Equiv.Perm (Fin (k+1))) :
      Equiv.Perm.sign (p.symm (j, τ)) •
        (a ((fun i => (v ∘ e) (p.symm (j, τ) i)) ∘ Fin.castAdd (k+1)) *
         b ((fun i => (v ∘ e) (p.symm (j, τ) i)) ∘ Fin.natAdd 1)) =
      ((-1 : ℤˣ)^j.val) • (a ![v j] * b (j.removeNth v)) := by
    let σ := Equiv.Perm.decomposeFin'Symm j τ
    have hPerm : p.symm (j, τ) = e.symm.permCongr σ := rfl
    have hApply (i : Fin (1+(k+1))) : (v ∘ e) (p.symm (j, τ) i) = v (σ (e i)) := by
      simp [hPerm]
    have hLeft : ((fun i => (v ∘ e) (p.symm (j, τ) i)) ∘ Fin.castAdd (k+1)) = ![v j] := by
      funext i
      rw [Fin.eq_zero i]
      change (v ∘ e) (p.symm (j, τ) (Fin.castAdd (k+1) 0)) = v j
      rw [hApply]
      rfl
    have hRight : ((fun i => (v ∘ e) (p.symm (j, τ) i)) ∘ Fin.natAdd 1) =
        j.removeNth v ∘ τ := by
      funext i
      change (v ∘ e) (p.symm (j, τ) (Fin.natAdd 1 i)) = v (j.succAbove (τ i))
      rw [hApply]
      have hi : e (Fin.natAdd 1 i) = i.succ := Fin.ext (by simp [e])
      rw [hi]
      rfl
    rw [hLeft, hRight, hPerm, Equiv.Perm.sign_permCongr, Equiv.Perm.sign_decomposeFin'Symm]
    have hSwap := b.toAlternatingMap.map_perm (j.removeNth v) τ
    change b (j.removeNth v ∘ τ) = _ at hSwap
    rw [hSwap, mul_smul_comm, mul_smul, perm_sign_smul_twice]
    rfl
  rw [Finset.smul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have hSum :
      (∑ τ : Equiv.Perm (Fin (k+1)), Equiv.Perm.sign (p.symm (j, τ)) •
        (a ((fun i => (v ∘ e) (p.symm (j, τ) i)) ∘ Fin.castAdd (k+1)) *
         b ((fun i => (v ∘ e) (p.symm (j, τ) i)) ∘ Fin.natAdd 1))) =
      ∑ _ : Equiv.Perm (Fin (k+1)),
        ((-1 : ℤˣ)^j.val) • (a ![v j] * b (j.removeNth v)) :=
    Finset.sum_congr rfl (fun τ _ => hTerm j τ)
  rw [hSum, Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin,
    nsmul_eq_mul, smul_eq_mul]
  exact inv_mul_cancel_left₀ (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero (k+1))) _


private theorem wedge_one_one_apply (a b : E [⋀^Fin 1]→L[ℝ] ℝ) (u v : E) :
    wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ) ![u, v] =
      a ![u] * b ![v] - a ![v] * b ![u] := by
  have hw := wedge_one_apply a b ![u, v]
  have hu : (0 : Fin 2).removeNth (![u, v] : Fin 2 → E) = ![v] := by
    funext j
    fin_cases j
    rfl
  have hv : (1 : Fin 2).removeNth (![u, v] : Fin 2 → E) = ![u] := by
    funext j
    fin_cases j
    rfl
  rw [Fin.sum_univ_two, hu, hv] at hw
  simpa [sub_eq_add_neg, Units.neg_smul] using hw

/-- The full product derivative of the profile one-form in the two actual tangent slots. -/
theorem hopfProfile_exteriorDerivative_apply (h : RoundLink → ℝ)
    (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h) (n : RoundLink) (u v : TangentSpace 𝓘₃ n) :
    (hopfProfile h hh).exteriorDerivative n ![u, v] =
      (show ℝ from mfderiv 𝓘₃ 𝓘(ℝ, ℝ) h n u) * (show ℝ from hopfAlpha n ![v]) -
        (show ℝ from mfderiv 𝓘₃ 𝓘(ℝ, ℝ) h n v) * (show ℝ from hopfAlpha n ![u]) +
          h n * (show ℝ from hopfAlpha.exteriorDerivative n ![u, v]) := by
  let f := DifferentialForm.ofFunction h hh
  have hf (p : RoundLink) : f p 0 = h p :=
    congrFun (DifferentialForm.toFunction_ofFunction h hh) p
  have hProd : hopfProfile h hh = f.wedge hopfAlpha := by
    ext p w
    change h p * hopfAlpha p w = wedgeProduct (f p) (hopfAlpha p) (ContinuousLinearMap.mul ℝ ℝ) w
    have he := zero_wedge_apply (f p) (hopfAlpha p) w
    rw [hf] at he
    exact he.symm
  have hLeibniz := DifferentialForm.exteriorDerivative_wedge f hopfAlpha
  have hFlip : Fin.finAddFlipAssoc (m := 0) (p := 1) (n := 1) = Equiv.refl (Fin 2) := by
    ext i
    rfl
  rw [hFlip, DifferentialForm.reindex_refl] at hLeibniz
  change DifferentialForm.reindex (Equiv.refl (Fin 2)) _ = _ at hLeibniz
  rw [DifferentialForm.reindex_refl, pow_zero, one_smul] at hLeibniz
  rw [hProd, hLeibniz]
  change wedgeProduct (f.exteriorDerivative n) (hopfAlpha n) (ContinuousLinearMap.mul ℝ ℝ) ![u, v] +
    wedgeProduct (f n) (hopfAlpha.exteriorDerivative n) (ContinuousLinearMap.mul ℝ ℝ) ![u, v] = _
  rw [wedge_one_one_apply]
  have hZero := zero_wedge_apply (f n) (hopfAlpha.exteriorDerivative n) ![u, v]
  change wedgeProduct (f n) (hopfAlpha.exteriorDerivative n)
    (ContinuousLinearMap.mul ℝ ℝ) ![u, v] = _ at hZero
  rw [hZero, hf]
  have hd (w : TangentSpace 𝓘₃ n) : f.exteriorDerivative n ![w] = mfderiv 𝓘₃ 𝓘(ℝ, ℝ) h n w := by
    have he := DifferentialForm.exteriorDerivative_ofFunction_apply h hh n w
    rw [mvfderiv_real_eq_mfderiv] at he
    have hTuple : (![w] : Fin 1 → TangentSpace 𝓘₃ n) = fun _ => w := by
      funext i
      fin_cases i
      rfl
    rw [hTuple]
    exact he
  rw [hd, hd]

/-- The frame consisting of the outward unit normal and the three physical angular
columns has Cartesian determinant one. -/
theorem hopfFrame_cartesian_det (n : RoundLink) :
    Matrix.det (Matrix.of (fun i j : Fin 4 => hopfFrame n j i)) = 1 := by
  have hNorm := real_inner_self_eq_norm_sq n.val
  rw [mem_sphere_zero_iff_norm.mp n.property, PiLp.inner_apply] at hNorm
  have hSum : n.val 0 * n.val 0 + n.val 1 * n.val 1 + n.val 2 * n.val 2 + n.val 3 * n.val 3 = 1 := by
    simpa [PiLp.inner_apply, Fin.sum_univ_succ, Real.inner_apply, add_assoc, pow_two] using hNorm
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero, Matrix.det_fin_three, Matrix.submatrix_apply]
  norm_num [hopfFrame, PiLp.toLp_apply, Fin.succAbove, Matrix.of_apply]
  convert congrArg (fun y : ℝ => y ^ 2) hSum using 1 <;> ring

/-- The endpoint of the horizontal coefficient calculation in the outward angular frame. -/
theorem hopfAlpha_wedge_angular (b : DifferentialForm 𝓘₃ RoundLink 2) (n : RoundLink) :
    (hopfAlpha.wedge b) n (hopfAngular n) =
      (1 / 2 : ℝ) * b n ![hopfAngular n 1, hopfAngular n 2] := by
  have hw := wedge_one_apply (hopfAlpha n) (b n) (hopfAngular n)
  change (hopfAlpha.wedge b) n (hopfAngular n) = _ at hw
  rw [hw, Fin.sum_univ_three, hopfAlpha_angular, hopfAlpha_angular, hopfAlpha_angular]
  have hTail : (0 : Fin 3).removeNth (hopfAngular n) = ![hopfAngular n 1, hopfAngular n 2] := by
    funext j
    fin_cases j <;> rfl
  rw [hTail]
  norm_num

/-- The quotient of the two three-forms evaluated in the common angular frame. -/
def hopfTraceQuotient (b : DifferentialForm 𝓘₃ RoundLink 2) (n : RoundLink) : ℝ :=
  (hopfAlpha.wedge b) n (hopfAngular n) /
    (hopfAlpha.wedge hopfAlpha.exteriorDerivative) n (hopfAngular n)

/-- The quotient reads exactly the horizontal component of the full trace. -/
theorem hopfTraceQuotient_eq_horizontal (b : DifferentialForm 𝓘₃ RoundLink 2) (n : RoundLink) :
    hopfTraceQuotient b n = b n ![hopfAngular n 1, hopfAngular n 2] := by
  rw [hopfTraceQuotient, hopfAlpha_wedge_angular, hopfAlpha_wedge_angular, hopfAlpha_curvature_angular]
  norm_num

/-- The contact volume has coefficient one half in the angular frame. -/
theorem hopfAlpha_wedge_curvature_angular (n : RoundLink) :
    (hopfAlpha.wedge hopfAlpha.exteriorDerivative) n (hopfAngular n) = (1 / 2 : ℝ) := by
  rw [hopfAlpha_wedge_angular, hopfAlpha_curvature_angular]
  norm_num

/-- The quotient is smooth for every smooth trace two-form. In a local trivialization it
is the ratio of the two scalar coefficients obtained from a common fixed test tuple. -/
theorem contMDiff_hopfTraceQuotient (b : DifferentialForm 𝓘₃ RoundLink 2) :
    ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ (hopfTraceQuotient b) := by
  let num := hopfAlpha.wedge b
  let den := hopfAlpha.wedge hopfAlpha.exteriorDerivative
  have hRatio (x : RoundLink) : num x = hopfTraceQuotient b x • den x := by
    let e := hopfAngularBasis x
    have hTuple : (e : Fin 3 → TangentSpace 𝓘₃ x) = hopfAngular x :=
      funext (hopfAngularBasis_apply x)
    apply ContinuousAlternatingMap.toAlternatingMap_injective
    change (num x).toAlternatingMap = hopfTraceQuotient b x • (den x).toAlternatingMap
    rw [(num x).toAlternatingMap.eq_smul_basis_det e,
      (den x).toAlternatingMap.eq_smul_basis_det e, smul_smul, hTuple, hopfTraceQuotient]
    change num x (hopfAngular x) • e.det =
      ((num x (hopfAngular x) / den x (hopfAngular x)) * den x (hopfAngular x)) • e.det
    rw [div_mul_cancel₀ _ (by rw [hopfAlpha_wedge_curvature_angular]; norm_num)]
  intro n
  let V := EuclideanSpace ℝ (Fin 3)
  let F := V [⋀^Fin 3]→L[ℝ] ℝ
  let E := Bundle.continuousAlternatingMap ℝ (Fin 3) V
    (TangentSpace 𝓘₃ : RoundLink → Type) ℝ (Bundle.Trivial RoundLink ℝ)
  let e := trivializationAt F E n
  have hn : n ∈ e.baseSet := mem_baseSet_trivializationAt F E n
  let chart (τ : DifferentialForm 𝓘₃ RoundLink 3) (x : RoundLink) : F := (e ⟨x, τ x⟩).2
  have hSmooth (τ : DifferentialForm 𝓘₃ RoundLink 3) :
      ContMDiffAt 𝓘₃ 𝓘(ℝ, F) ∞ (chart τ) n :=
    (Bundle.contMDiffAt_section (IB := 𝓘₃) (F := F) (E := E) (s := fun x => τ x) n).mp
      (τ.contMDiff_toFun n)
  have hCoeff : chart den n ≠ 0 := by
    have hnz : den n ≠ 0 := by
      intro hz
      have hv := hopfAlpha_wedge_curvature_angular n
      change den n (hopfAngular n) = (1 / 2 : ℝ) at hv
      rw [hz] at hv
      norm_num at hv
    change (e.continuousLinearEquivAt ℝ n hn) (den n) ≠ 0
    intro hz
    apply hnz
    apply (e.continuousLinearEquivAt ℝ n hn).injective
    rwa [_root_.map_zero]
  obtain ⟨v, hv⟩ : ∃ v, chart den n v ≠ 0 := by
    by_contra! h
    exact hCoeff (ContinuousAlternatingMap.ext h)
  let ev : F →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ V ℝ v
  have hTop := (contMDiffAt_const (c := ev)).clm_apply (hSmooth num)
  have hBottom := (contMDiffAt_const (c := ev)).clm_apply (hSmooth den)
  have hNonzero : ev (chart den n) ≠ 0 := hv
  refine (hTop.div₀ hBottom hNonzero).congr_of_eventuallyEq ?_
  filter_upwards [e.open_baseSet.mem_nhds hn, hBottom.continuousAt.eventually_ne hNonzero] with x hx hdx
  symm
  apply (div_eq_iff hdx).mpr
  have hLine := congrArg (e.continuousLinearEquivAt ℝ x hx) (hRatio x)
  rw [map_smul] at hLine
  exact congrArg ev hLine

/-- The Reeb vector projects to twice the first angular column. -/
def hopfReeb (n : RoundLink) : TangentSpace 𝓘₃ n := (2 : ℝ) • hopfAngular n 0

private theorem form_first_slot_double {n : RoundLink}
    (b : TangentSpace 𝓘₃ n [⋀^Fin 2]→L[ℝ] ℝ) (u v : TangentSpace 𝓘₃ n) :
    b ![(2 : ℝ) • u, v] = 2 * b ![u, v] :=
  b.toAlternatingMap.map_vecCons_smul ![v] 2 u

private theorem hopfProfile_horizontal (h : RoundLink → ℝ)
    (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h) (n : RoundLink) :
    (hopfProfile h hh).exteriorDerivative n ![hopfAngular n 1, hopfAngular n 2] = h n := by
  rw [hopfProfile_exteriorDerivative_apply, hopfAlpha_angular, hopfAlpha_angular,
    hopfAlpha_curvature_angular]
  norm_num

private theorem hopfProfile_reeb (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h)
    (n : RoundLink) (i : Fin 3) (hi : i ≠ 0) :
    (hopfProfile h hh).exteriorDerivative n ![hopfReeb n, hopfAngular n i] =
      -(show ℝ from mfderiv 𝓘₃ 𝓘(ℝ, ℝ) h n (hopfAngular n i)) := by
  rw [hopfReeb, form_first_slot_double, hopfProfile_exteriorDerivative_apply,
    hopfAlpha_angular, hopfAlpha_angular, hopfAlpha_curvature_angular]
  fin_cases i
  · exact (hi rfl).elim
  · norm_num
    ring
  · norm_num
    ring

private theorem form_swap {n : RoundLink} (b : TangentSpace 𝓘₃ n [⋀^Fin 2]→L[ℝ] ℝ)
    (u v : TangentSpace 𝓘₃ n) : b ![v, u] = -b ![u, v] := by
  have he : (![u, v] : Fin 2 → TangentSpace 𝓘₃ n) ∘ Equiv.swap 0 1 = ![v, u] := by
    funext i
    fin_cases i <;> rfl
  have h := b.toAlternatingMap.map_swap ![u, v] (show (0 : Fin 2) ≠ 1 by decide)
  rw [he] at h
  exact h

/-- The horizontal quotient and the two horizontal Reeb equations determine
the entire two-form on each tangent space of the unit sphere. -/
theorem hopfProfile_curvature_iff (b : DifferentialForm 𝓘₃ RoundLink 2)
    (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h) :
    b = (hopfProfile h hh).exteriorDerivative ↔
      (∀ n, h n = hopfTraceQuotient b n) ∧
      (∀ (n : RoundLink) (i : Fin 3), i ≠ 0 →
        b n ![hopfReeb n, hopfAngular n i] =
          -(show ℝ from mfderiv 𝓘₃ 𝓘(ℝ, ℝ) h n (hopfAngular n i))) := by
  constructor
  · rintro rfl
    exact ⟨fun n => ((hopfTraceQuotient_eq_horizontal _ n).trans (hopfProfile_horizontal h hh n)).symm,
      hopfProfile_reeb h hh⟩
  · rintro ⟨hHorizontal, hReeb⟩
    apply ContMDiffSection.ext
    intro n
    apply ContinuousAlternatingMap.toAlternatingMap_injective
    apply (hopfAngularBasis n).ext_alternating
    intro ij hInj
    have hNe : ij 0 ≠ ij 1 := fun he => (show (0 : Fin 2) ≠ 1 by decide) (hInj he)
    have hPair : (fun i => hopfAngularBasis n (ij i)) =
        ![hopfAngular n (ij 0), hopfAngular n (ij 1)] := by
      funext i
      fin_cases i <;> exact hopfAngularBasis_apply _ _
    rw [hPair]
    let B := (hopfProfile h hh).exteriorDerivative n
    change b n ![hopfAngular n (ij 0), hopfAngular n (ij 1)] =
      B ![hopfAngular n (ij 0), hopfAngular n (ij 1)]
    have h₁₂ : b n ![hopfAngular n 1, hopfAngular n 2] = B ![hopfAngular n 1, hopfAngular n 2] := by
      rw [← hopfTraceQuotient_eq_horizontal, ← hHorizontal n]
      exact (hopfProfile_horizontal h hh n).symm
    have h₀i (i : Fin 3) (hi : i ≠ 0) :
        b n ![hopfAngular n 0, hopfAngular n i] = B ![hopfAngular n 0, hopfAngular n i] := by
      have e := (hReeb n i hi).trans (hopfProfile_reeb h hh n i hi).symm
      change b n ![hopfReeb n, hopfAngular n i] = B ![hopfReeb n, hopfAngular n i] at e
      rw [hopfReeb, form_first_slot_double, form_first_slot_double] at e
      linarith
    have hReverse (i j : Fin 3)
        (he : b n ![hopfAngular n i, hopfAngular n j] = B ![hopfAngular n i, hopfAngular n j]) :
        b n ![hopfAngular n j, hopfAngular n i] = B ![hopfAngular n j, hopfAngular n i] := by
      rw [form_swap (b n), form_swap B, he]
    generalize ij 0 = e₀ at hNe ⊢
    generalize ij 1 = e₁ at hNe ⊢
    fin_cases e₀ <;> fin_cases e₁ <;> first
    | contradiction
    | exact h₁₂
    | exact h₀i _ (by decide)
    | exact hReverse _ _ h₁₂
    | exact hReverse _ _ (h₀i _ (by decide))

/-- The computed quotient only needs to pass positivity and the two Reeb equations. -/
theorem exists_positive_hopfProfile_iff (b : DifferentialForm 𝓘₃ RoundLink 2) :
    (∃ (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ, ℝ) ∞ h),
      (∀ n, 0 < h n) ∧ b = (hopfProfile h hh).exteriorDerivative) ↔
    (∀ n, 0 < hopfTraceQuotient b n) ∧
      (∀ (n : RoundLink) (i : Fin 3), i ≠ 0 →
        b n ![hopfReeb n, hopfAngular n i] =
          -(show ℝ from mfderiv 𝓘₃ 𝓘(ℝ, ℝ) (hopfTraceQuotient b) n (hopfAngular n i))) := by
  constructor
  · rintro ⟨h, hh, hPos, hTrace⟩
    obtain ⟨hValue, hReeb⟩ := (hopfProfile_curvature_iff b h hh).mp hTrace
    have he : h = hopfTraceQuotient b := funext hValue
    subst h
    exact ⟨hPos, hReeb⟩
  · rintro ⟨hPos, hReeb⟩
    let h := hopfTraceQuotient b
    have hh := contMDiff_hopfTraceQuotient b
    exact ⟨h, hh, hPos, (hopfProfile_curvature_iff b h hh).mpr ⟨fun _ => rfl, hReeb⟩⟩

end SmoothPoincare.QAF
