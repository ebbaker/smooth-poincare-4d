import SmoothPoincare.MasterTwo.WeightedIndicialStrip
import Mathlib.Analysis.Calculus.DerivativeTest
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-! # A maximum comparison for homogeneous harmonic scalars in four dimensions

Prepared for Edward B. Baker III, 29–30 November 2026, with OpenAI Codex assistance.
Actual serving model and effort unavailable. Source baseline 75adc0e.
The comparison uses only the Cartesian Laplacian and tests the substrip
`-2 < Re q < 0` of the first-order problem.
-/

noncomputable section

open Filter Set InnerProductSpace Laplacian
open scoped Topology BigOperators RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

private theorem deriv_deriv_nonpos_of_isLocalMax {f : ℝ → ℝ} {x : ℝ}
    (hm : IsLocalMax f x) (hf : ∀ᶠ y in 𝓝 x, ContinuousAt f y) :
    deriv (deriv f) x ≤ 0 := by
  by_contra! hp
  have hd := eventually_nhdsWithin_sign_eq_of_deriv_pos hp hm.deriv_eq_zero
  have hg := deriv_pos_right_of_sign_deriv (nhdsWithin_le_nhds hd)
  obtain ⟨u, hxu, hgu⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp hg
  obtain ⟨v, hxv, hv⟩ := exists_Ico_subset_of_mem_nhds (hf.and hm) (exists_gt x)
  let w := (x + min u v) / 2
  have hmin := lt_min hxu hxv
  have hxw : x < w := by dsimp [w]; linarith
  have hwm : w < min u v := by dsimp [w]; linarith
  have hwu := hwm.trans_le (min_le_left u v)
  have hwv := hwm.trans_le (min_le_right u v)
  have hcont : ContinuousOn f (Icc x w) := by
    intro y hy
    exact (hv ⟨hy.1, hy.2.trans_lt hwv⟩).1.continuousWithinAt
  have hm' := strictMonoOn_of_deriv_pos (convex_Icc x w) hcont (by
    intro y hy
    rw [interior_Icc] at hy
    exact hgu ⟨hy.1, hy.2.le.trans hwu.le⟩)
  have hlt := hm' (left_mem_Icc.mpr hxw.le) (right_mem_Icc.mpr hxw.le) hxw
  exact (not_lt_of_ge (hv ⟨hxw.le, hwv⟩).2) hlt

/-- At a local maximum the Cartesian sum of second derivatives of a real
`C²` function is nonpositive. The Laplacian here is Δ, without a sign flip. -/
theorem flatScalar_laplacian_nonpos_of_isLocalMax {f : PoleModel → ℝ} {x : PoleModel}
    (hm : IsLocalMax f x) (hf : ContDiffAt ℝ 2 f x) :
    (Δ f) x ≤ 0 := by
  rw [laplacian_eq_iteratedFDeriv_orthonormalBasis _ (EuclideanSpace.basisFun (Fin 4) ℝ)]
  refine Finset.sum_nonpos fun i _ => ?_
  let v := EuclideanSpace.basisFun (Fin 4) ℝ i
  let l : ℝ → PoleModel := fun t => x + t • v
  have hl (t : ℝ) : HasDerivAt l v t := by
    simpa [l] using ((hasDerivAt_id' t).smul_const v).const_add x
  have hlt : Tendsto l (𝓝 0) (𝓝 x) := by
    have ht := (hl 0).continuousAt.tendsto
    simpa [l] using ht
  have hlm : IsLocalMax (f ∘ l) 0 := by
    change ∀ᶠ t in 𝓝 (0 : ℝ), f (l t) ≤ f (l 0)
    rw [show l 0 = x by simp [l]]
    exact hlt.eventually hm
  have hlc : ∀ᶠ t in 𝓝 0, ContinuousAt (f ∘ l) t :=
    (hlt.eventually (hf.eventually (by norm_num))).mono fun t ht =>
      ht.continuousAt.comp (hl t).continuousAt
  have hd1 : deriv (f ∘ l) =ᶠ[𝓝 0] fun t => fderiv ℝ f (l t) v := by
    filter_upwards [hlt.eventually (hf.eventually (by norm_num))] with t ht
    exact (HasFDerivAt.comp_hasDerivAt t (ht.differentiableAt (by norm_num)).hasFDerivAt (hl t)).deriv
  have hdf : DifferentiableAt ℝ (fderiv ℝ f) x :=
    (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hd2 := ((ContinuousLinearMap.apply ℝ ℝ v).hasFDerivAt.comp x hdf.hasFDerivAt)
  have hd3 := HasFDerivAt.comp_hasDerivAt_of_eq 0 hd2 (hl 0) (by simp [l])
  rw [iteratedFDeriv_two_apply]
  have he : deriv (deriv (f ∘ l)) 0 = fderiv ℝ (fderiv ℝ f) x v v := by
    rw [hd1.deriv_eq]
    simpa [Function.comp_def, ContinuousLinearMap.comp_apply, ContinuousLinearMap.apply_apply] using hd3.deriv
  simpa [v, he] using deriv_deriv_nonpos_of_isLocalMax hlm hlc

private theorem fderiv_radiusSq_rpow {p : ℝ} {x : PoleModel} (hx : x ≠ 0) :
    fderiv ℝ (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ p) x =
      (p * (‖x‖ ^ (2 : ℕ)) ^ (p - 1)) • (2 • innerSL ℝ x) := by
  have hr : ‖x‖ ^ (2 : ℕ) ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.mpr hx)
  exact (HasDerivAt.comp_hasFDerivAt x (Real.hasDerivAt_rpow_const (p := p) (.inl hr))
    (hasStrictFDerivAt_norm_sq x).hasFDerivAt).fderiv

/-- The radial power formula, written with the squared radius as base. -/
theorem flatScalar_laplacian_radiusSq_rpow (p : ℝ) {x : PoleModel} (hx : x ≠ 0) :
    (Δ (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ p)) x =
      4 * p * (p + 1) * (‖x‖ ^ (2 : ℕ)) ^ (p - 1) := by
  let r : ℝ := ‖x‖ ^ (2 : ℕ)
  have hr : 0 < r := pow_pos (norm_pos_iff.mpr hx) _
  let c : PoleModel → ℝ := fun y => p * (‖y‖ ^ (2 : ℕ)) ^ (p - 1)
  have hc : HasFDerivAt c
      ((p * ((p - 1) * r ^ (p - 1 - 1))) • (2 • innerSL ℝ x)) x := by
    have h := (Real.hasDerivAt_rpow_const (p := p - 1) (.inl hr.ne')).comp_hasFDerivAt x
      (hasStrictFDerivAt_norm_sq x).hasFDerivAt
    simpa only [c, Function.comp_def, smul_smul, smul_eq_mul] using h.const_mul p
  let B : PoleModel →L[ℝ] PoleModel →L[ℝ] ℝ := (2 : ℝ) • innerSL ℝ
  have hB (y : PoleModel) : B y = (2 : ℝ) • innerSL ℝ y := by
    rfl
  have hi : HasFDerivAt (fun y : PoleModel => (2 : ℝ) • innerSL ℝ y) B x := by
    convert B.hasFDerivAt (x := x) using 1
  have h₂ := hc.smul hi
  have h₂' : fderiv ℝ (fun y => c y • ((2 : ℝ) • innerSL ℝ y)) x = _ := h₂.fderiv
  have hg : fderiv ℝ (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ p) =ᶠ[𝓝 x]
      fun y => c y • ((2 : ℝ) • innerSL ℝ y) := by
    filter_upwards [isOpen_ne.mem_nhds hx] with y hy
    simpa only [c, two_smul] using fderiv_radiusSq_rpow (p := p) hy
  have hsum (i : Fin 4) :
      fderiv ℝ (fderiv ℝ (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ p)) x
          (EuclideanSpace.single i 1) (EuclideanSpace.single i 1) =
        4 * (p * ((p - 1) * r ^ (p - 1 - 1))) * x i ^ 2 +
          2 * (p * r ^ (p - 1)) := by
    rw [hg.fderiv_eq, h₂']
    rw [add_apply, smul_apply, hB]
    have hei : innerSL ℝ (EuclideanSpace.single i (1 : ℝ)) (EuclideanSpace.single i 1) = 1 := by
      rw [innerSL_apply_apply, real_inner_self_eq_norm_sq]
      simp
    simp [smul_apply, ContinuousLinearMap.smulRight_apply, hei, c, r, innerSL_apply_apply,
      EuclideanSpace.inner_single_right]
    ring
  rw [laplacian_eq_iteratedFDeriv_orthonormalBasis _ (EuclideanSpace.basisFun (Fin 4) ℝ)]
  simp only [iteratedFDeriv_two_apply, EuclideanSpace.basisFun_apply]
  calc
    _ = ∑ i : Fin 4, (4 * (p * ((p - 1) * r ^ (p - 1 - 1))) * x i ^ 2 +
        2 * (p * r ^ (p - 1))) := Finset.sum_congr rfl fun i _ => hsum i
    _ = _ := ?_
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← EuclideanSpace.real_norm_sq_eq]
  change 4 * (p * ((p - 1) * r ^ (p - 1 - 1))) * r +
    (∑ _ : Fin 4, 2 * (p * r ^ (p - 1))) = _
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_ofNat]
  have he : r ^ (p - 1 - 1) * r = r ^ (p - 1) := by
    rw [← Real.rpow_add_one hr.ne']
    congr 1
    ring
  calc
    _ = 4 * p * (p - 1) * (r ^ (p - 1 - 1) * r) + 8 * p * r ^ (p - 1) := by ring
    _ = _ := by rw [he]; ring

private theorem scalarSphereNorm_bound {q : ℂ} {u : PoleModel → ℂ}
    (hom : FlatScalarHomogeneous q u) {B : ℝ}
    (hB : ∀ x : PoleModel, ‖x‖ = 1 → ‖u x‖ ≤ B)
    {x : PoleModel} (hx : x ≠ 0) :
    ‖u x‖ ≤ ‖x‖ ^ q.re * B := by
  let y : PoleModel := ‖x‖⁻¹ • x
  have hr : 0 < ‖x‖ := norm_pos_iff.mpr hx
  have hy : ‖y‖ = 1 := by simp [y, norm_smul, hr.ne']
  have hxy : ‖x‖ • y = x := by simp [y, smul_smul, hr.ne']
  have he := hom y (norm_ne_zero_iff.mp (hy ▸ one_ne_zero)) ‖x‖ hr
  rw [hxy] at he
  rw [he, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos hr]
  exact mul_le_mul_of_nonneg_left (hB y hy) (Real.rpow_nonneg hr.le _)

/-- A complex homogeneous harmonic scalar with `-2 < Re q < 0` vanishes.
The real part of its phase-adjusted value touches a radial upper barrier
at a maximum of its modulus on the unit sphere. -/
theorem flatScalar_zero_of_harmonic_substrip {q : ℂ} (hlo : -2 < q.re) (hhi : q.re < 0)
    {u : PoleModel → ℂ} (hom : FlatScalarHomogeneous q u)
    (har : ∀ x, x ≠ 0 → HarmonicAt (fun y => (u y).re) x ∧ HarmonicAt (fun y => (u y).im) x) :
    ∀ x, x ≠ 0 → u x = 0 := by
  let s := Metric.sphere (0 : PoleModel) 1
  have hn : s.Nonempty := ⟨EuclideanSpace.single 0 1, by simp [s]⟩
  have hct : ContinuousOn (fun y => ‖u y‖) s := by
    intro y hy
    have hy' : y ≠ 0 := by
      intro h
      simp [s, h] at hy
    simp only [Complex.norm_def, Complex.normSq_apply]
    exact Real.continuous_sqrt.continuousAt.comp
      (((har y hy').1.1.continuousAt.mul (har y hy').1.1.continuousAt).add
        ((har y hy').2.1.continuousAt.mul (har y hy').2.1.continuousAt)) |>.continuousWithinAt
  obtain ⟨x, hx, hm⟩ := (isCompact_sphere (0 : PoleModel) 1).exists_isMaxOn hn hct
  have hnx : ‖x‖ = 1 := by simpa [s, Metric.mem_sphere, dist_zero_right] using hx
  have hx0 : x ≠ 0 := norm_ne_zero_iff.mp (hnx ▸ one_ne_zero)
  have hb (y : PoleModel) (hy : y ≠ 0) : ‖u y‖ ≤ ‖y‖ ^ q.re * ‖u x‖ :=
    scalarSphereNorm_bound hom (fun z hz => hm (by simpa [s, Metric.mem_sphere, dist_zero_right] using hz)) hy
  by_cases hu : u x = 0
  · intro y hy
    exact norm_le_zero_iff.mp (by simpa [hu] using hb y hy)
  have hp : 0 < ‖u x‖ ^ 2 := pow_pos (norm_pos_iff.mpr hu) _
  let p := q.re / 2
  let f : PoleModel → ℝ := fun y => (star (u x) * u y).re
  let g : PoleModel → ℝ := fun y => ‖u x‖ ^ 2 * (‖y‖ ^ (2 : ℕ)) ^ p
  have hf : HarmonicAt f x := by
    convert (((har x hx0).1.const_smul (c := (u x).re)).add
      ((har x hx0).2.const_smul (c := (u x).im))) using 1
    funext y
    simp [f, Complex.mul_re]
  have hg' : ContDiffAt ℝ 2 (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ p) x :=
    (Real.contDiffAt_rpow_const_of_ne (pow_ne_zero _ (norm_ne_zero_iff.mpr hx0))).comp x
      (contDiff_norm_sq ℝ).contDiffAt
  have hg : ContDiffAt ℝ 2 g x := contDiffAt_const.mul hg'
  have hrpow (y : PoleModel) :
      (‖y‖ ^ (2 : ℕ)) ^ p = ‖y‖ ^ q.re := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (norm_nonneg _)]
    congr 1
    dsimp [p]
    ring
  have hfg : f x = g x := by
    rw [show g x = ‖u x‖ ^ 2 by simp [g, hnx]]
    simp [f, Complex.mul_re, Complex.sq_norm, Complex.normSq_apply]
  have hm' : IsLocalMax (f - g) x := by
    filter_upwards [isOpen_ne.mem_nhds hx0] with y hy
    change f y - g y ≤ f x - g x
    rw [hfg, sub_self, sub_nonpos]
    calc
      f y ≤ ‖star (u x) * u y‖ := Complex.re_le_norm _
      _ = ‖u x‖ * ‖u y‖ := by rw [norm_mul, norm_star]
      _ ≤ ‖u x‖ * (‖y‖ ^ q.re * ‖u x‖) := mul_le_mul_of_nonneg_left (hb y hy) (norm_nonneg _)
      _ = g y := by dsimp [g]; rw [hrpow]; ring
  have hl := flatScalar_laplacian_nonpos_of_isLocalMax hm' (hf.1.sub hg)
  have hlf : (Δ f) x = 0 := hf.2.eq_of_nhds
  have hlg : (Δ g) x = ‖u x‖ ^ 2 * (4 * p * (p + 1)) := by
    change (Δ ((‖u x‖ ^ 2 : ℝ) • (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ p))) x = _
    rw [laplacian_smul _ hg', flatScalar_laplacian_radiusSq_rpow p hx0, hnx]
    simp
  rw [hf.1.laplacian_sub hg, hlf, hlg] at hl
  have hp' : 4 * p * (p + 1) < 0 := mul_neg_of_neg_of_pos (by dsimp [p]; linarith)
    (by dsimp [p]; linarith)
  linarith [mul_neg_of_pos_of_neg hp hp']

/-- Every complex homogeneous solution of the first-order system vanishes in
the indicated substrip, with no spherical spectral premise. -/
theorem flatIndicial_openSubstrip {q : ℂ} (hlo : -2 < q.re) (hhi : q.re < 0)
    (a : PoleModel → Fin 4 → ℂ)
    (hom : ∀ j, FlatScalarHomogeneous q (fun x => a x j))
    (smoothRe : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).re) x)
    (smoothIm : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).im) x)
    (reD : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).re) x = 0)
    (imD : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).im) x = 0) :
    ∀ x, x ≠ 0 → a x = 0 := by
  intro x hx
  funext j
  apply flatScalar_zero_of_harmonic_substrip hlo hhi (hom j) _ x hx
  intro y hy
  have nbhd : ∀ᶠ z in 𝓝 y, z ≠ 0 := isOpen_ne.mem_nhds hy
  exact ⟨flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero (smoothRe y hy)
    (nbhd.mono fun z hz => reD z hz) j,
    flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero (smoothIm y hy)
      (nbhd.mono fun z hz => imD z hz) j⟩

end SmoothPoincare.MasterTwo
