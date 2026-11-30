import SmoothPoincare.MasterTwo.WeightedScalarResolutionEnergy

/-! # Direct exclusion of the open flat indicial strip

Prepared for Edward B. Baker III, 29–30 November 2026, with OpenAI Codex assistance.
Actual serving model and effort unavailable. Source baseline 75adc0e.
The homogeneous norm has a radial upper barrier at a sphere maximum.
The component Laplacian and the first-order radial derivative bound
give a strictly larger Laplacian at any such point of nonzero norm.
-/

noncomputable section
open Filter Set InnerProductSpace Laplacian
open scoped Topology BigOperators RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private abbrev e (i : Fin 4) : PoleModel := EuclideanSpace.single i 1

private theorem laplacian_norm_sq_of_harmonic {f : PoleModel → PoleModel} {x : PoleModel}
    (hf : HarmonicAt f x) :
    (Δ (fun y => ‖f y‖ ^ 2)) x = 2 * ∑ i : Fin 4, ‖fderiv ℝ f x (e i)‖ ^ 2 := by
  let g : PoleModel → ℝ := fun y => ‖f y‖ ^ 2
  have hg : ContDiffAt ℝ 2 g x := hf.1.norm_sq ℝ
  have hdf : DifferentiableAt ℝ (fderiv ℝ f) x :=
    (hf.1.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hdg : DifferentiableAt ℝ (fderiv ℝ g) x :=
    (hg.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have htrace : ∑ i : Fin 4, fderiv ℝ (fderiv ℝ f) x (e i) (e i) = 0 := by
    simpa [laplacian_eq_iteratedFDeriv_orthonormalBasis _ (EuclideanSpace.basisFun (Fin 4) ℝ),
      iteratedFDeriv_two_apply, EuclideanSpace.basisFun_apply] using hf.2.eq_of_nhds
  have hsecond (v : PoleModel) :
      fderiv ℝ (fderiv ℝ g) x v v =
        2 * (‖fderiv ℝ f x v‖ ^ 2 + ⟪f x, fderiv ℝ (fderiv ℝ f) x v v⟫_ℝ) := by
    have hnear : (fun y => fderiv ℝ g y v) =ᶠ[𝓝 x]
        (fun y => 2 * ⟪f y, fderiv ℝ f y v⟫_ℝ) := by
      filter_upwards [hf.1.eventually (by norm_num)] with y hy
      rw [show fderiv ℝ g y = _ from ((hy.differentiableAt (by norm_num)).hasFDerivAt.norm_sq).fderiv]
      simp [ContinuousLinearMap.comp_apply, smul_apply, innerSL_apply_apply]
    have h₁ := (ContinuousLinearMap.apply ℝ ℝ v).hasFDerivAt.comp x hdg.hasFDerivAt
    have h₂ := (ContinuousLinearMap.apply ℝ PoleModel v).hasFDerivAt.comp x hdf.hasFDerivAt
    have h₃ := (((hf.1.differentiableAt (by norm_num)).hasFDerivAt.inner ℝ h₂).const_mul 2)
    have h₁' : fderiv ℝ (fun y => fderiv ℝ g y v) x v =
        fderiv ℝ (fderiv ℝ g) x v v := by
      simpa [Function.comp_def, ContinuousLinearMap.comp_apply] using congrArg (fun D => D v) h₁.fderiv
    rw [← h₁', hnear.fderiv_eq]
    have h₃' : fderiv ℝ (fun y => 2 * ⟪f y, fderiv ℝ f y v⟫_ℝ) x = _ := h₃.fderiv
    rw [h₃']
    simp [ContinuousLinearMap.comp_apply, smul_apply]
    ring
  change (Δ g) x = _
  rw [laplacian_eq_iteratedFDeriv_orthonormalBasis _ (EuclideanSpace.basisFun (Fin 4) ℝ)]
  simp only [iteratedFDeriv_two_apply, EuclideanSpace.basisFun_apply]
  calc
    _ = ∑ i : Fin 4, 2 * (‖fderiv ℝ f x (e i)‖ ^ 2 +
        ⟪f x, fderiv ℝ (fderiv ℝ f) x (e i) (e i)⟫_ℝ) :=
      Finset.sum_congr rfl fun i _ => hsecond (e i)
    _ = _ := by
      rw [← Finset.mul_sum, Finset.sum_add_distrib, ← inner_sum, htrace]
      simp

private def euclideanCoefficients : (Fin 4 → ℝ) →L[ℝ] PoleModel :=
  ((WithLp.linearEquiv 2 ℝ (Fin 4 → ℝ)).symm.toLinearMap.toContinuousLinearMap)

private theorem fderiv_euclideanCoefficients {b : PoleModel → Fin 4 → ℝ} {x : PoleModel}
    (hb : DifferentiableAt ℝ b x) (v : PoleModel) :
    fderiv ℝ (fun y => euclideanCoefficients (b y)) x v =
      WithLp.toLp 2 (fderiv ℝ b x v) :=
  congrArg (fun f : PoleModel →L[ℝ] PoleModel => f v)
    (euclideanCoefficients.hasFDerivAt.comp x hb.hasFDerivAt).fderiv

private theorem radial_complex_components {q : ℂ} (hq : q ≠ 0) {a : PoleModel → Fin 4 → ℂ}
    {x : PoleModel} (hx : x ≠ 0) (hom : ∀ j, FlatScalarHomogeneous q (fun y => a y j))
    (hR : DifferentiableAt ℝ (fun y j => (a y j).re) x)
    (hI : DifferentiableAt ℝ (fun y j => (a y j).im) x) (j : Fin 4) :
    fderiv ℝ (fun y j => (a y j).re) x x j = (q * a x j).re ∧
      fderiv ℝ (fun y j => (a y j).im) x x j = (q * a x j).im := by
  let l : ℝ → PoleModel := fun t => t • x
  have hl : HasDerivAt l x 1 := by simpa [l] using (hasDerivAt_id' (1 : ℝ)).smul_const x
  have hcp : HasDerivAt (fun t : ℝ => (t : ℂ) ^ q * a x j) (q * a x j) 1 := by
    simpa using (hasDerivAt_ofReal_cpow_const (x := 1) one_ne_zero hq).mul_const (a x j)
  have he : (fun t => a (l t) j) =ᶠ[𝓝 (1 : ℝ)] fun t => (t : ℂ) ^ q * a x j := by
    filter_upwards [eventually_gt_nhds (show (0 : ℝ) < 1 by norm_num)] with t ht
    exact hom j x hx t ht
  have hre := HasFDerivAt.comp_hasDerivAt (1 : ℝ)
    (Complex.reCLM.hasFDerivAt (x := (1 : ℂ) ^ q * a x j)) hcp
  have him := HasFDerivAt.comp_hasDerivAt (1 : ℝ)
    (Complex.imCLM.hasFDerivAt (x := (1 : ℂ) ^ q * a x j)) hcp
  have hpolyR := HasFDerivAt.comp_hasDerivAt_of_eq (1 : ℝ)
    ((ContinuousLinearMap.proj (R := ℝ) j).hasFDerivAt.comp x hR.hasFDerivAt) hl
    (by simp [l])
  have hpolyI := HasFDerivAt.comp_hasDerivAt_of_eq (1 : ℝ)
    ((ContinuousLinearMap.proj (R := ℝ) j).hasFDerivAt.comp x hI.hasFDerivAt) hl
    (by simp [l])
  exact ⟨hpolyR.unique (hre.congr_of_eventuallyEq (he.mono fun t ht => congrArg Complex.re ht)),
    hpolyI.unique (him.congr_of_eventuallyEq (he.mono fun t ht => congrArg Complex.im ht))⟩

private theorem coe_energy_eq (a : Fin 4 → ℂ) :
    ‖euclideanCoefficients (fun j => (a j).re)‖ ^ 2 +
      ‖euclideanCoefficients (fun j => (a j).im)‖ ^ 2 = ∑ j : Fin 4, ‖a j‖ ^ 2 := by
  rw [EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  change (a j).re ^ 2 + (a j).im ^ 2 = ‖a j‖ ^ 2
  rw [Complex.sq_norm, Complex.normSq_apply]
  ring

private theorem radial_energy_eq {q : ℂ} (hq : q ≠ 0) {a : PoleModel → Fin 4 → ℂ}
    {x : PoleModel} (hx : x ≠ 0) (hom : ∀ j, FlatScalarHomogeneous q (fun y => a y j))
    (hR : DifferentiableAt ℝ (fun y j => (a y j).re) x)
    (hI : DifferentiableAt ℝ (fun y j => (a y j).im) x) :
    ‖fderiv ℝ (fun y => euclideanCoefficients (fun j => (a y j).re)) x x‖ ^ 2 +
      ‖fderiv ℝ (fun y => euclideanCoefficients (fun j => (a y j).im)) x x‖ ^ 2 =
      ‖q‖ ^ 2 * ∑ j : Fin 4, ‖a x j‖ ^ 2 := by
  rw [fderiv_euclideanCoefficients hR, fderiv_euclideanCoefficients hI]
  have heR : fderiv ℝ (fun y j => (a y j).re) x x = fun j => (q * a x j).re :=
    funext fun j => (radial_complex_components hq hx hom hR hI j).1
  have heI : fderiv ℝ (fun y j => (a y j).im) x x = fun j => (q * a x j).im :=
    funext fun j => (radial_complex_components hq hx hom hR hI j).2
  rw [heR, heI]
  change _ = _
  calc
    _ = ∑ j : Fin 4, ‖q * a x j‖ ^ 2 := coe_energy_eq _
    _ = _ := by simp_rw [norm_mul, mul_pow, Finset.mul_sum]

/-- Every complex (C²) homogeneous solution of the Cartesian first-order
model with `-3 < Re q < 0` vanishes at every nonzero point. -/
theorem flatIndicial_openStrip {q : ℂ} (hlo : -3 < q.re) (hhi : q.re < 0)
    (a : PoleModel → Fin 4 → ℂ)
    (hom : ∀ j, FlatScalarHomogeneous q (fun x => a x j))
    (smoothRe : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).re) x)
    (smoothIm : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).im) x)
    (reD : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).re) x = 0)
    (imD : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).im) x = 0) :
    ∀ x, x ≠ 0 → a x = 0 := by
  let R : PoleModel → PoleModel := fun x => euclideanCoefficients (fun j => (a x j).re)
  let I : PoleModel → PoleModel := fun x => euclideanCoefficients (fun j => (a x j).im)
  let F : PoleModel → ℝ := fun x => ‖R x‖ ^ 2 + ‖I x‖ ^ 2
  have hF (x : PoleModel) : F x = ∑ j : Fin 4, ‖a x j‖ ^ 2 := coe_energy_eq (a x)
  let s := Metric.sphere (0 : PoleModel) 1
  have hs : s.Nonempty := ⟨e 0, by simp [s, e]⟩
  have hct (x : PoleModel) (hx : x ≠ 0) : ContDiffAt ℝ 2 F x :=
    ((euclideanCoefficients.contDiff.contDiffAt.comp x (smoothRe x hx)).norm_sq ℝ).add
      ((euclideanCoefficients.contDiff.contDiffAt.comp x (smoothIm x hx)).norm_sq ℝ)
  have hs0 (x : PoleModel) (hx : x ∈ s) : x ≠ 0 := by
    intro h
    simp [s, h] at hx
  obtain ⟨x, hx, hm⟩ := (isCompact_sphere (0 : PoleModel) 1).exists_isMaxOn hs
    (fun y hy => (hct y (hs0 y hy)).continuousAt.continuousWithinAt)
  have hx0 := hs0 x hx
  have hx1 : ‖x‖ = 1 := by simpa [s, Metric.mem_sphere, dist_zero_right] using hx
  have hq : q ≠ 0 := by
    intro h
    simp [h] at hhi
  have hbound (y : PoleModel) (hy : y ≠ 0) :
      F y ≤ F x * (‖y‖ ^ (2 : ℕ)) ^ q.re := by
    let v : PoleModel := ‖y‖⁻¹ • y
    have hr : 0 < ‖y‖ := norm_pos_iff.mpr hy
    have hv : ‖v‖ = 1 := by simp [v, norm_smul, hr.ne']
    have hv0 := norm_ne_zero_iff.mp (hv ▸ one_ne_zero)
    have hv' : v ∈ s := by simpa [s, Metric.mem_sphere, dist_zero_right] using hv
    have hyv : ‖y‖ • v = y := by simp [v, smul_smul, hr.ne']
    have hscale (j : Fin 4) : ‖a y j‖ ^ 2 = (‖y‖ ^ (2 : ℕ)) ^ q.re * ‖a v j‖ ^ 2 := by
      have he := hom j v hv0 ‖y‖ hr
      change a (‖y‖ • v) j = _ at he
      rw [hyv] at he
      rw [he, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos hr, mul_pow]
      rw [Real.rpow_pow_comm hr.le]
    rw [hF y]
    simp_rw [hscale, ← Finset.mul_sum, ← hF v, mul_comm _ (F v)]
    exact mul_le_mul_of_nonneg_right (hm hv') (Real.rpow_nonneg (by positivity) _)
  suffices h0 : F x = 0 by
    intro y hy
    funext j
    have hle := hbound y hy
    rw [h0, zero_mul, hF] at hle
    have hj := Finset.single_le_sum (f := fun i => ‖a y i‖ ^ 2)
      (fun i _ => sq_nonneg (‖a y i‖)) (Finset.mem_univ j)
    exact norm_eq_zero.mp (by nlinarith [norm_nonneg (a y j)])
  let G : PoleModel → ℝ := fun y => F x * (‖y‖ ^ (2 : ℕ)) ^ q.re
  have hg' : ContDiffAt ℝ 2 (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ q.re) x :=
    (Real.contDiffAt_rpow_const_of_ne (pow_ne_zero _ (norm_ne_zero_iff.mpr hx0))).comp x
      (contDiff_norm_sq ℝ).contDiffAt
  have hg : ContDiffAt ℝ 2 G x := contDiffAt_const.mul hg'
  have hxG : G x = F x := by simp [G, hx1]
  have hm' : IsLocalMax (F - G) x := by
    filter_upwards [isOpen_ne.mem_nhds hx0] with y hy
    change F y - G y ≤ F x - G x
    rw [hxG, sub_self, sub_nonpos]
    exact hbound y hy
  have hupper := flatScalar_laplacian_nonpos_of_isLocalMax hm' ((hct x hx0).sub hg)
  have hG : (Δ G) x = F x * (4 * q.re * (q.re + 1)) := by
    change (Δ ((F x : ℝ) • (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ q.re))) x = _
    rw [laplacian_smul _ hg', flatScalar_laplacian_radiusSq_rpow _ hx0, hx1]
    simp
  rw [(hct x hx0).laplacian_sub hg, hG] at hupper
  have nbhd : ∀ᶠ y in 𝓝 x, y ≠ 0 := isOpen_ne.mem_nhds hx0
  have hR : HarmonicAt R x := (flatWeightedHarmonicAt_of_D0_eventuallyEq_zero (smoothRe x hx0)
    (nbhd.mono fun y hy => reD y hy)).comp_CLM euclideanCoefficients
  have hI : HarmonicAt I x := (flatWeightedHarmonicAt_of_D0_eventuallyEq_zero (smoothIm x hx0)
    (nbhd.mono fun y hy => imD y hy)).comp_CLM euclideanCoefficients
  have hRd := (smoothRe x hx0).differentiableAt (by norm_num)
  have hId := (smoothIm x hx0).differentiableAt (by norm_num)
  have hRlower := flatWeighted_radial_derivative_bound hx1 _ (reD x hx0)
  have hIlower := flatWeighted_radial_derivative_bound hx1 _ (imD x hx0)
  have hRlower' : 4 * ‖fderiv ℝ R x x‖ ^ 2 ≤ 3 * ∑ i : Fin 4, ‖fderiv ℝ R x (e i)‖ ^ 2 := by
    dsimp only [R]
    simp_rw [fderiv_euclideanCoefficients hRd]
    exact hRlower
  have hIlower' : 4 * ‖fderiv ℝ I x x‖ ^ 2 ≤ 3 * ∑ i : Fin 4, ‖fderiv ℝ I x (e i)‖ ^ 2 := by
    dsimp only [I]
    simp_rw [fderiv_euclideanCoefficients hId]
    exact hIlower
  have hrad : ‖fderiv ℝ R x x‖ ^ 2 + ‖fderiv ℝ I x x‖ ^ 2 = ‖q‖ ^ 2 * F x := by
    rw [hF]
    exact radial_energy_eq hq hx0 hom hRd hId
  have hΔF : (Δ F) x = 2 * ∑ i : Fin 4, ‖fderiv ℝ R x (e i)‖ ^ 2 +
        2 * ∑ i : Fin 4, ‖fderiv ℝ I x (e i)‖ ^ 2 := by
    change (Δ ((fun y => ‖R y‖ ^ 2) + fun y => ‖I y‖ ^ 2)) x = _
    rw [(hR.1.norm_sq ℝ).laplacian_add (hI.1.norm_sq ℝ),
      laplacian_norm_sq_of_harmonic hR, laplacian_norm_sq_of_harmonic hI]
  have hlo' : 0 < q.re + 3 := by linarith
  have hgap : q.re * (q.re + 3) < 0 := mul_neg_of_neg_of_pos hhi hlo'
  have hnorm : q.re ^ 2 ≤ ‖q‖ ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    nlinarith [sq_nonneg q.im]
  have hFnonneg : 0 ≤ F x := by dsimp [F]; positivity
  by_contra hn
  have hFpos : 0 < F x := lt_of_le_of_ne hFnonneg (Ne.symm hn)
  have hbad := mul_neg_of_pos_of_neg hFpos hgap
  have hle := mul_le_mul_of_nonneg_right hnorm hFnonneg
  nlinarith only [hbad, hle, hrad, hΔF, hRlower', hIlower', hupper]

end SmoothPoincare.MasterTwo
