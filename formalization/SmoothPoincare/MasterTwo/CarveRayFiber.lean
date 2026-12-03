import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Topology.Order.IntermediateValue

/-! # The supported scalar ray change for the one-survivor split rim

The fixed cutoff expands each vertical fiber with nonnegative height and width.
The inverse is defined on the whole real fiber. The width may vanish at zero
height, where the displacement estimate gives joint continuity.
-/

open Filter Set
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo.OneSurvivor

noncomputable section

/-- The cutoff of the R05 comparison, constant on both ends. -/
def rayCutoff (u : ℝ) : ℝ :=
  1 - Real.smoothTransition (2 * u - 1)

theorem rayCutoff_contDiff : ContDiff ℝ ∞ rayCutoff := by
  exact contDiff_const.sub (Real.smoothTransition.contDiff.comp (by fun_prop))

theorem rayCutoff_antitone : Antitone rayCutoff := by
  intro u v huv
  exact sub_le_sub_left (Real.smoothTransition.monotone (by linarith)) 1

theorem rayCutoff_nonneg (u : ℝ) : 0 ≤ rayCutoff u :=
  sub_nonneg.mpr (Real.smoothTransition.le_one _)

theorem rayCutoff_le_one (u : ℝ) : rayCutoff u ≤ 1 :=
  sub_le_self _ (Real.smoothTransition.nonneg _)

theorem rayCutoff_eq_one {u : ℝ} (hu : u ≤ 1 / 2) : rayCutoff u = 1 := by
  rw [rayCutoff, Real.smoothTransition.zero_of_nonpos (by linarith), sub_zero]

theorem rayCutoff_eq_zero {u : ℝ} (hu : 1 ≤ u) : rayCutoff u = 0 := by
  rw [rayCutoff, Real.smoothTransition.one_of_one_le (by linarith), sub_self]

/-- From the retained exterior normal coordinate to the flat one. -/
def rayStep (a δ t : ℝ) : ℝ :=
  t - a * rayCutoff ((t - a) / δ)

variable {a δ s t : ℝ}

theorem rayStep_contDiff (a δ : ℝ) : ContDiff ℝ ∞ (rayStep a δ) := by
  exact contDiff_id.sub (contDiff_const.mul (rayCutoff_contDiff.comp
    ((contDiff_id.sub contDiff_const).div_const δ)))

theorem rayStep_contDiffAt {p : ℝ × ℝ × ℝ} (hδ : 0 < p.2.1) :
    ContDiffAt ℝ ∞ (fun q : ℝ × ℝ × ℝ => rayStep q.1 q.2.1 q.2.2) p := by
  unfold rayStep
  apply (contDiff_snd.contDiffAt.snd).sub
  apply contDiff_fst.contDiffAt.mul
  apply rayCutoff_contDiff.contDiffAt.comp p
  exact (contDiff_snd.contDiffAt.snd.sub contDiff_fst.contDiffAt).div
    contDiff_snd.contDiffAt.fst hδ.ne'

theorem rayStep_abs_displacement_le (a δ t : ℝ) : |rayStep a δ t - t| ≤ |a| := by
  have hsub : t - a * rayCutoff ((t - a) / δ) - t =
      -(a * rayCutoff ((t - a) / δ)) := by ring
  rw [rayStep, hsub, abs_neg, abs_mul, abs_of_nonneg (rayCutoff_nonneg _)]
  exact mul_le_of_le_one_right (abs_nonneg _) (rayCutoff_le_one _)

theorem rayStep_abs_sub_le (ha : 0 ≤ a) (δ t : ℝ) : |rayStep a δ t - t| ≤ a := by
  simpa only [abs_of_nonneg ha] using rayStep_abs_displacement_le a δ t

theorem rayStep_le_self (ha : 0 ≤ a) (δ t : ℝ) : rayStep a δ t ≤ t :=
  sub_le_self _ (mul_nonneg ha (rayCutoff_nonneg _))

theorem sub_le_rayStep (ha : 0 ≤ a) (δ t : ℝ) : t - a ≤ rayStep a δ t :=
  sub_le_sub_left (mul_le_of_le_one_right ha (rayCutoff_le_one _)) t

theorem rayStep_sub_ge (ha : 0 ≤ a) (hδ : 0 ≤ δ) {x y : ℝ} (hxy : x ≤ y) :
    y - x ≤ rayStep a δ y - rayStep a δ x := by
  have hcut : rayCutoff ((y - a) / δ) ≤ rayCutoff ((x - a) / δ) :=
    rayCutoff_antitone (div_le_div_of_nonneg_right (sub_le_sub_right hxy _) hδ)
  have hmul := mul_le_mul_of_nonneg_left hcut ha
  unfold rayStep
  linarith

theorem rayStep_strictMono (ha : 0 ≤ a) (hδ : 0 ≤ δ) : StrictMono (rayStep a δ) := by
  intro x y hxy
  exact sub_pos.mp ((sub_pos.mpr hxy).trans_le (rayStep_sub_ge ha hδ hxy.le))

theorem rayStep_deriv_ge_one (ha : 0 ≤ a) (hδ : 0 ≤ δ) (t : ℝ) :
    1 ≤ deriv (rayStep a δ) t := by
  let χ : ℝ → ℝ := fun x => rayCutoff ((x - a) / δ)
  have hχ : Antitone χ := fun _ _ h =>
    rayCutoff_antitone (div_le_div_of_nonneg_right (sub_le_sub_right h _) hδ)
  have hχd : ContDiff ℝ ∞ χ :=
    rayCutoff_contDiff.comp ((contDiff_id.sub contDiff_const).div_const δ)
  have hd : HasDerivAt (rayStep a δ) (1 - a * deriv χ t) t :=
    (hasDerivAt_id' t).sub (((hχd.differentiable (by simp)) t).hasDerivAt.const_mul a)
  rw [hd.deriv]
  linarith [mul_nonpos_of_nonneg_of_nonpos ha (hχ.deriv_nonpos (x := t))]

theorem rayStep_surjective (ha : 0 ≤ a) (δ : ℝ) : Function.Surjective (rayStep a δ) := by
  intro s
  have hs : s ∈ Icc (rayStep a δ s) (rayStep a δ (s + a)) := by
    refine ⟨rayStep_le_self ha δ s, ?_⟩
    simpa using sub_le_rayStep ha δ (s + a)
  obtain ⟨t, _, ht⟩ := intermediate_value_Icc (le_add_of_nonneg_right ha)
    (rayStep_contDiff a δ).continuous.continuousOn hs
  exact ⟨t, ht⟩

theorem rayStep_bijective (ha : 0 ≤ a) (hδ : 0 ≤ δ) : Function.Bijective (rayStep a δ) :=
  ⟨(rayStep_strictMono ha hδ).injective, rayStep_surjective ha δ⟩

theorem rayStep_abs_sub_ge (ha : 0 ≤ a) (hδ : 0 ≤ δ) (s t : ℝ) :
    |s - t| ≤ |rayStep a δ s - rayStep a δ t| := by
  rcases le_total s t with hst | hts
  · rw [abs_sub_comm s t, abs_sub_comm (rayStep a δ s) (rayStep a δ t),
      abs_of_nonneg (sub_nonneg.mpr hst),
      abs_of_nonneg (sub_nonneg.mpr ((rayStep_strictMono ha hδ).monotone hst))]
    exact rayStep_sub_ge ha hδ hst
  · rw [abs_of_nonneg (sub_nonneg.mpr hts),
      abs_of_nonneg (sub_nonneg.mpr ((rayStep_strictMono ha hδ).monotone hts))]
    exact rayStep_sub_ge ha hδ hts

/-- The whole-fiber inverse, with the identity as default off the parameter domain. -/
def rayUndo (a δ s : ℝ) : ℝ :=
  if h : 0 ≤ a ∧ 0 ≤ δ then (Equiv.ofBijective _ (rayStep_bijective h.1 h.2)).symm s
  else s

theorem rayStep_rayUndo (ha : 0 ≤ a) (hδ : 0 ≤ δ) (s : ℝ) :
    rayStep a δ (rayUndo a δ s) = s := by
  rw [rayUndo, dite_eq_left ⟨ha, hδ⟩]
  exact (Equiv.ofBijective _ (rayStep_bijective ha hδ)).apply_symm_apply s

theorem rayUndo_rayStep (ha : 0 ≤ a) (hδ : 0 ≤ δ) (t : ℝ) :
    rayUndo a δ (rayStep a δ t) = t := by
  rw [rayUndo, dite_eq_left ⟨ha, hδ⟩]
  exact (Equiv.ofBijective _ (rayStep_bijective ha hδ)).symm_apply_apply t

theorem rayUndo_abs_sub_le (ha : 0 ≤ a) (hδ : 0 ≤ δ) (s t : ℝ) :
    |rayUndo a δ s - rayUndo a δ t| ≤ |s - t| := by
  simpa only [rayStep_rayUndo ha hδ] using
    rayStep_abs_sub_ge ha hδ (rayUndo a δ s) (rayUndo a δ t)

theorem rayUndo_abs_displacement_le (a δ s : ℝ) : |rayUndo a δ s - s| ≤ |a| := by
  by_cases h : 0 ≤ a ∧ 0 ≤ δ
  · simpa only [rayStep_rayUndo h.1 h.2, abs_sub_comm s (rayUndo a δ s)] using
      rayStep_abs_displacement_le a δ (rayUndo a δ s)
  · simp [rayUndo, h]

theorem rayStep_at_base (a δ : ℝ) : rayStep a δ a = 0 := by
  simp [rayStep, rayCutoff_eq_one (show (0 : ℝ) ≤ 1 / 2 by norm_num)]

theorem rayUndo_at_zero (ha : 0 ≤ a) (hδ : 0 ≤ δ) : rayUndo a δ 0 = a := by
  simpa only [rayStep_at_base] using rayUndo_rayStep ha hδ a

theorem rayStep_nonneg_iff (ha : 0 ≤ a) (hδ : 0 ≤ δ) :
    0 ≤ rayStep a δ t ↔ a ≤ t := by
  rw [← rayStep_at_base a δ]
  exact (rayStep_strictMono ha hδ).le_iff_le

theorem rayUndo_ge_base_iff (ha : 0 ≤ a) (hδ : 0 ≤ δ) :
    a ≤ rayUndo a δ s ↔ 0 ≤ s := by
  rw [← rayStep_nonneg_iff ha hδ, rayStep_rayUndo ha hδ]

@[simp] theorem rayStep_zero_base (δ t : ℝ) : rayStep 0 δ t = t := by
  simp [rayStep]

@[simp] theorem rayUndo_zero_base (hδ : 0 ≤ δ) (s : ℝ) : rayUndo 0 δ s = s := by
  simpa only [rayStep_zero_base] using rayUndo_rayStep le_rfl hδ s

theorem rayStep_eq_sub (hδ : 0 ≤ δ) (ht : t ≤ a + δ / 2) :
    rayStep a δ t = t - a := by
  have hw : (t - a) / δ ≤ 1 / 2 := by
    rcases hδ.eq_or_lt with h | h
    · simp [← h]
    · apply (div_le_iff₀ h).mpr
      linarith
  simp [rayStep, rayCutoff_eq_one hw]

theorem rayUndo_eq_add (ha : 0 ≤ a) (hδ : 0 ≤ δ) (hs : s ≤ δ / 2) :
    rayUndo a δ s = s + a := by
  simpa only [rayStep_eq_sub hδ (show s + a ≤ a + δ / 2 by linarith), add_sub_cancel_right] using
    rayUndo_rayStep ha hδ (s + a)

theorem rayStep_eq_self (hδ : 0 < δ) (ht : a + δ ≤ t) : rayStep a δ t = t := by
  rw [rayStep, rayCutoff_eq_zero ((le_div_iff₀ hδ).mpr (by linarith)), mul_zero, sub_zero]

theorem rayUndo_eq_self (ha : 0 ≤ a) (hδ : 0 < δ) (ht : a + δ ≤ s) :
    rayUndo a δ s = s := by
  simpa only [rayStep_eq_self hδ ht] using rayUndo_rayStep ha hδ.le s

private theorem continuousAt_of_rayDisplacement {f : ℝ × ℝ × ℝ → ℝ} {p : ℝ × ℝ × ℝ}
    (hp : p.1 = 0) (hf : ∀ q, |f q - q.2.2| ≤ |q.1|) : ContinuousAt f p := by
  have hmid : f p = p.2.2 := by
    have h := hf p
    rw [hp, abs_zero, abs_nonpos_iff] at h
    exact sub_eq_zero.mp h
  have hlow : ContinuousAt (fun q : ℝ × ℝ × ℝ => q.2.2 - |q.1|) p := by fun_prop
  have hhigh : ContinuousAt (fun q : ℝ × ℝ × ℝ => q.2.2 + |q.1|) p := by fun_prop
  show Tendsto f (𝓝 p) (𝓝 (f p))
  rw [hmid]
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le
    (g := fun q => q.2.2 - |q.1|) (h := fun q => q.2.2 + |q.1|) ?_ ?_ ?_ ?_
  · simpa only [hp, abs_zero, sub_zero] using hlow.tendsto
  · simpa only [hp, abs_zero, add_zero] using hhigh.tendsto
  · intro q
    linarith [(abs_le.mp (hf q)).1]
  · intro q
    linarith [(abs_le.mp (hf q)).2]

theorem rayStep_continuousAt_zero_base {p : ℝ × ℝ × ℝ} (ha : p.1 = 0) :
    ContinuousAt (fun q : ℝ × ℝ × ℝ => rayStep q.1 q.2.1 q.2.2) p :=
  continuousAt_of_rayDisplacement ha (fun q => rayStep_abs_displacement_le q.1 q.2.1 q.2.2)

theorem rayUndo_continuousAt_zero_base {p : ℝ × ℝ × ℝ} (ha : p.1 = 0) :
    ContinuousAt (fun q : ℝ × ℝ × ℝ => rayUndo q.1 q.2.1 q.2.2) p :=
  continuousAt_of_rayDisplacement ha (fun q => rayUndo_abs_displacement_le q.1 q.2.1 q.2.2)

private def rayJointStep (p : (ℝ × ℝ) × ℝ) : (ℝ × ℝ) × ℝ :=
  (p.1, rayStep p.1.1 p.1.2 p.2)

private def rayJointUndo (p : (ℝ × ℝ) × ℝ) : (ℝ × ℝ) × ℝ :=
  (p.1, rayUndo p.1.1 p.1.2 p.2)

private theorem rayJointScalar_contDiffAt {p : (ℝ × ℝ) × ℝ} (hδ : 0 < p.1.2) :
    ContDiffAt ℝ ∞ (fun q : (ℝ × ℝ) × ℝ => rayStep q.1.1 q.1.2 q.2) p := by
  have h := rayStep_contDiffAt (p := (p.1.1, p.1.2, p.2)) hδ
  exact h.comp p (show ContDiffAt ℝ ∞ (fun q : (ℝ × ℝ) × ℝ => (q.1.1, q.1.2, q.2)) p
    by fun_prop)

private theorem rayJointStep_hasFDerivAt_equiv {p : (ℝ × ℝ) × ℝ}
    (ha : 0 ≤ p.1.1) (hδ : 0 < p.1.2) :
    ∃ D : ((ℝ × ℝ) × ℝ) ≃L[ℝ] ((ℝ × ℝ) × ℝ),
      HasFDerivAt rayJointStep (D : ((ℝ × ℝ) × ℝ) →L[ℝ] ((ℝ × ℝ) × ℝ)) p := by
  let F : (ℝ × ℝ) × ℝ → ℝ := fun q => rayStep q.1.1 q.1.2 q.2
  let d := fderiv ℝ F p
  let v := deriv (rayStep p.1.1 p.1.2) p.2
  have hd : HasFDerivAt F d p := (rayJointScalar_contDiffAt hδ).differentiableAt (by simp)
    |>.hasFDerivAt
  have hv : 0 < v := zero_lt_one.trans_le (rayStep_deriv_ge_one ha hδ.le p.2)
  have hvertical : d.comp (ContinuousLinearMap.inr ℝ (ℝ × ℝ) ℝ) =
      ContinuousLinearMap.smulRight (1 : ℝ →L[ℝ] ℝ) v := by
    have h := hd.comp p.2 (f := fun z : ℝ => (p.1, z))
      (hasFDerivAt_prodMk_right (𝕜 := ℝ) p.1 p.2)
    have hs : DifferentiableAt ℝ (rayStep p.1.1 p.1.2) p.2 :=
      (rayStep_contDiff p.1.1 p.1.2).differentiable (by simp) p.2
    exact h.unique hs.hasDerivAt.hasFDerivAt
  let D := (ContinuousLinearEquiv.refl ℝ (ℝ × ℝ)).skewProd
    (ContinuousLinearEquiv.unitsEquivAut ℝ (Units.mk0 v hv.ne'))
    (d.comp (ContinuousLinearMap.inl ℝ (ℝ × ℝ) ℝ))
  refine ⟨D, ?_⟩
  have hprod := (hasFDerivAt_fst (𝕜 := ℝ) (p := p)).prodMk hd
  change HasFDerivAt rayJointStep _ p at hprod
  convert hprod using 1
  apply ContinuousLinearMap.ext
  intro w
  have hw : ((0, w.2) : (ℝ × ℝ) × ℝ) + (w.1, 0) = w := by simp
  apply Prod.ext
  · simp [D]
  · have hwv := congrArg (fun L : ℝ →L[ℝ] ℝ => L w.2) hvertical
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.inr_apply,
      ContinuousLinearMap.smulRight_apply, one_apply_eq_self, smul_eq_mul] at hwv
    calc
      _ = w.2 * v + d (w.1, 0) := by simp [D]
      _ = d (0, w.2) + d (w.1, 0) := by rw [hwv]
      _ = d w := by rw [← map_add, hw]

/-- The inverse varies smoothly in the ray parameters on the positive-width interior. -/
theorem rayUndo_contDiffAt {p : ℝ × ℝ × ℝ} (ha : 0 < p.1) (hδ : 0 < p.2.1) :
    ContDiffAt ℝ ∞ (fun q : ℝ × ℝ × ℝ => rayUndo q.1 q.2.1 q.2.2) p := by
  let x : (ℝ × ℝ) × ℝ := ((p.1, p.2.1), rayUndo p.1 p.2.1 p.2.2)
  have hforward : rayJointStep x = ((p.1, p.2.1), p.2.2) :=
    Prod.ext rfl (rayStep_rayUndo ha.le hδ.le p.2.2)
  have hstep : ContDiffAt ℝ ∞ rayJointStep x :=
    contDiff_fst.contDiffAt.prodMk (rayJointScalar_contDiffAt hδ)
  obtain ⟨D, hD⟩ := rayJointStep_hasFDerivAt_equiv (p := x) ha.le hδ
  have hne : (∞ : WithTop ℕ∞) ≠ 0 := by simp
  have hlocal := hstep.to_localInverse hD hne
  have hleft : ∀ᶠ y in 𝓝 x, rayJointUndo (rayJointStep y) = y := by
    have hpos_a : ∀ᶠ y : (ℝ × ℝ) × ℝ in 𝓝 x, 0 < y.1.1 :=
      (show ContinuousAt (fun y : (ℝ × ℝ) × ℝ => y.1.1) x by fun_prop).eventually
        (Ioi_mem_nhds ha)
    have hpos_δ : ∀ᶠ y : (ℝ × ℝ) × ℝ in 𝓝 x, 0 < y.1.2 :=
      (show ContinuousAt (fun y : (ℝ × ℝ) × ℝ => y.1.2) x by fun_prop).eventually
        (Ioi_mem_nhds hδ)
    filter_upwards [hpos_a, hpos_δ] with y hy hdy
    exact Prod.ext rfl (rayUndo_rayStep hy.le hdy.le y.2)
  have hundo := hlocal.congr_of_eventuallyEq
    ((hstep.hasStrictFDerivAt' hD hne).localInverse_unique hleft)
  rw [hforward] at hundo
  exact hundo.snd.comp p (show ContDiffAt ℝ ∞
    (fun q : ℝ × ℝ × ℝ => ((q.1, q.2.1), q.2.2)) p by fun_prop)

end

end SmoothPoincare.MasterTwo.OneSurvivor
