import SmoothPoincare.QAF.DyadicCutoff
import SmoothPoincare.QAF.RoundHelicityVolume
import SmoothPoincare.QAF.TamePointTest

/-! # The dyadic transition at the fixed outer wall

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E05, checkout `54ac9cca2b03`. Independent serving telemetry is unavailable.
The Stokes identity in TAM §12 and its TAM-E29 replay use the positive Cartesian
frame, the unhalved curvature square, and the original primitive at the wall.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter MeasureTheory Metric Set
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

local notation "E" => EuclideanSpace ℝ (Fin 4)
local notation "e" => EuclideanSpace.basisFun (Fin 4) ℝ
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- The normalized dyadic profile, composed with the Euclidean radius. -/
def dyadicRadialCutoff {s : ℝ} (hs : 0 < s) (x : E) : ℝ :=
  dyadicCutoff hs ‖x‖

/-- The signed Cartesian coefficient of `2χ dχ ∧ P ∧ F`, with `F = da`. -/
def dyadicCutoffTransitionDensity {s : ℝ} (hs : 0 < s) (a P : E → Alt 1) (x : E) : ℝ :=
  (2 * dyadicRadialCutoff hs x) *
    (cartesianGaugeDifferential (dyadicRadialCutoff hs) x ∧[ℝ] (P x ∧[ℝ] extDeriv a x)) e

/-- The signed transition is integrated over the one open dyadic shell. -/
def dyadicCutoffTransition {s : ℝ} (hs : 0 < s) (a P : E → Alt 1) : ℝ :=
  ∫ x in roundShell s (2 * s), dyadicCutoffTransitionDensity hs a P x

private theorem dyadicRadialCutoff_eventuallyEq_zero {s : ℝ} (hs : 0 < s) {x : E}
    (hx : ‖x‖ < 9 * s / 8) :
    dyadicRadialCutoff hs =ᶠ[𝓝 x] fun _ => 0 := by
  filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hx] with y hy
  exact dyadicCutoff_eq_zero hs (le_of_lt (show ‖y‖ < 9 * s / 8 from hy))

private theorem dyadicRadialCutoff_eventuallyEq_one {s : ℝ} (hs : 0 < s) {x : E}
    (hx : 15 * s / 8 < ‖x‖) :
    dyadicRadialCutoff hs =ᶠ[𝓝 x] fun _ => 1 := by
  filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hx] with y hy
  exact dyadicCutoff_eq_one hs (le_of_lt (show 15 * s / 8 < ‖y‖ from hy))

/-- The cutoff is smooth at the origin by its zero plateau. -/
theorem dyadicRadialCutoff_contDiff {s : ℝ} (hs : 0 < s) :
    ContDiff ℝ ∞ (dyadicRadialCutoff hs) := by
  apply contDiff_iff_contDiffAt.mpr
  intro x
  by_cases hx : x = 0
  · subst x
    exact contDiffAt_const.congr_of_eventuallyEq
      (dyadicRadialCutoff_eventuallyEq_zero hs (by simpa using (show 0 < 9 * s / 8 by positivity)))
  · exact (dyadicCutoff_contDiff hs).contDiffAt.comp x (contDiffAt_norm ℝ hx)

/-- The differential has the scale-invariant Cartesian bound inherited from the profile. -/
theorem dyadicRadialCutoff_differential_norm_le {s : ℝ} (hs : 0 < s) (x : E) :
    ‖cartesianGaugeDifferential (dyadicRadialCutoff hs) x‖ ≤ 2 / s := by
  rw [cartesianGaugeDifferential_eq_fderiv]
  let L : (E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] Alt 1 := ofSubsingletonLIE (0 : Fin 1)
  change ‖L (fderiv ℝ (dyadicRadialCutoff hs) x)‖ ≤ _
  rw [L.norm_map]
  by_cases hx : x = 0
  · subst x
    rw [(dyadicRadialCutoff_eventuallyEq_zero hs
      (by simpa using (show 0 < 9 * s / 8 by positivity))).fderiv_eq, fderiv_const_apply, norm_zero]
    positivity
  · have hnorm := (contDiffAt_norm (𝕜 := ℝ) (n := ∞) hx).differentiableAt (by simp)
    have hφ := ((dyadicCutoff_contDiff hs).differentiable (by simp) ‖x‖).hasDerivAt
    have hcomp := (hφ.comp_hasFDerivAt x hnorm.hasFDerivAt).fderiv
    rw [show fderiv ℝ (dyadicRadialCutoff hs) x = deriv (dyadicCutoff hs) ‖x‖ •
      fderiv ℝ (norm : E → ℝ) x from hcomp, norm_smul, Real.norm_eq_abs]
    have hnorm_le : ‖fderiv ℝ (norm : E → ℝ) x‖ ≤ 1 := by
      simpa only [NNReal.coe_one] using
        norm_fderiv_le_of_lipschitz (x₀ := x) ℝ lipschitzWith_one_norm
    exact (mul_le_of_le_one_right (abs_nonneg _) hnorm_le).trans
      (dyadicCutoff_abs_deriv_le hs _)

private theorem dyadicCutoffTransitionDensity_eq_zero_of_eventuallyEq {s : ℝ}
    (hs : 0 < s) (a P : E → Alt 1) {x : E} {c : ℝ}
    (hc : dyadicRadialCutoff hs =ᶠ[𝓝 x] fun _ => c) :
    dyadicCutoffTransitionDensity hs a P x = 0 := by
  have hzero : cartesianGaugeDifferential (dyadicRadialCutoff hs) x = 0 := by
    rw [cartesianGaugeDifferential_eq_fderiv, hc.fderiv_eq, fderiv_const_apply]
    let L : (E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] Alt 1 := ofSubsingletonLIE (0 : Fin 1)
    exact L.map_zero
  simp [dyadicCutoffTransitionDensity, hzero, ← wedge_productL_apply]

private theorem isOpen_roundShell (r R : ℝ) : IsOpen (roundShell r R) :=
  (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)

private theorem scalar_wedge {k : ℕ} (c : ℝ) (β : Alt k) :
    (constOfIsEmpty ℝ E (Fin 0) c ∧[ℝ] β) =
      domDomCongr (finCongr (Nat.zero_add k).symm) (c • β) := by
  classical
  let σ₀ : Equiv.Perm (Fin 0 ⊕ Fin k) := 1
  let e₀ : Equiv.Perm.ModSumCongr (Fin 0) (Fin k) := Quotient.mk'' σ₀
  have he₀ : ∀ q : Equiv.Perm.ModSumCongr (Fin 0) (Fin k), q = e₀ := by
    intro q
    refine Quotient.inductionOn' q fun σ => ?_
    apply Quotient.sound'
    rw [QuotientGroup.leftRel_apply]
    exact Equiv.Perm.mem_sumCongrHom_range_of_perm_mapsTo_inl
      (fun _ ⟨i, _⟩ => Fin.elim0 i)
  apply ContinuousAlternatingMap.ext
  intro v
  rw [wedge_product_mul, uncurryFinAdd, domDomCongr_apply, uncurrySum_apply, _root_.sum_apply,
    Finset.sum_eq_single e₀ (fun q _ h => (h (he₀ q)).elim) (by simp)]
  change uncurrySum.summand _ (Quotient.mk'' σ₀) (v ∘ finSumFinEquiv) = _
  rw [uncurrySum_summand_eval, domDomCongr_apply]
  have hv : (fun i : Fin k => (v ∘ finSumFinEquiv) (σ₀ (Sum.inr i))) =
      v ∘ finCongr (Nat.zero_add k).symm := by
    funext i
    apply congrArg v
    apply Fin.ext
    exact Nat.zero_add _
  rw [hv]
  simp only [σ₀, map_one, one_smul]
  rfl

private theorem extDeriv_scalar_smul {χ : E → ℝ} {β : E → Alt 3} {x : E}
    (hχ : DifferentiableAt ℝ χ x) (hβ : DifferentiableAt ℝ β x) :
    extDeriv (fun y => χ y • β y) x = χ x • extDeriv β x +
      (cartesianGaugeDifferential χ x ∧[ℝ] β x) := by
  let L := constOfIsEmptyLIE ℝ E ℝ (Fin 0)
  have hL : DifferentiableAt ℝ (fun y => L (χ y)) x :=
    L.toContinuousLinearMap.differentiableAt.comp x hχ
  have h₃ : finCongr (Nat.zero_add 3).symm = Equiv.refl (Fin 3) := rfl
  have h₄ : finCongr (Nat.zero_add 4).symm = Equiv.refl (Fin 4) := rfl
  have hassoc : finCongr (Nat.add_assoc 0 3 1) = Equiv.refl (Fin 4) := rfl
  have hflip : Fin.finAddFlipAssoc (m := 0) (n := 3) (p := 1) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  have h := DifferentialForm.extDeriv_wedge_at (fun y => L (χ y)) β hL hβ
  have hsmul : (fun y => L (χ y) ∧[ℝ] β y) = fun y => χ y • β y := by
    funext y
    change (constOfIsEmpty ℝ E (Fin 0) (χ y) ∧[ℝ] β y) = _
    rw [scalar_wedge, h₃, domDomCongr_refl]
  rw [hsmul, hassoc, hflip, domDomCongr_refl, domDomCongr_refl] at h
  rw [add_comm (χ x • extDeriv β x)]
  change extDeriv (fun y => χ y • β y) x =
    (extDeriv (fun y => L (χ y)) x ∧[ℝ] β x) + χ x • extDeriv β x
  convert h using 2
  change (χ x • extDeriv β x) = (-1 : ℝ) ^ 0 •
    (constOfIsEmpty ℝ E (Fin 0) (χ x) ∧[ℝ] extDeriv β x)
  rw [scalar_wedge, h₄, domDomCongr_refl, pow_zero, one_smul]

private theorem cartesianGaugeDifferential_sq {χ : E → ℝ} {x : E}
    (hχ : DifferentiableAt ℝ χ x) :
    cartesianGaugeDifferential (fun y => χ y ^ 2) x =
      (2 * χ x) • cartesianGaugeDifferential χ x := by
  have hpow : fderiv ℝ (fun y => χ y ^ 2) x = (2 * χ x) • fderiv ℝ χ x := by
    change fderiv ℝ (χ ^ 2) x = _
    simpa using fderiv_pow 2 hχ
  rw [cartesianGaugeDifferential_eq_fderiv, hpow, cartesianGaugeDifferential_eq_fderiv]
  let L : (E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] Alt 1 := ofSubsingletonLIE (0 : Fin 1)
  exact L.map_smul _ _

private theorem integral_roundShell_dyadicWeighted_add_transition
    {U : Set E} {a : E → Alt 1} {s r R : ℝ}
    (hs : 0 < s) (hr : 0 < r) (hrR : r < R)
    (hU : IsOpen U) (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (ha : ContDiffOn ℝ ∞ a U) (hinner : r ≤ 9 * s / 8) (houter : 15 * s / 8 ≤ R) :
    (∫ x in roundShell r R, dyadicRadialCutoff hs x ^ 2 * cartesianCurvatureSquareDensity a x) +
      (∫ x in roundShell r R, dyadicCutoffTransitionDensity hs a a x) =
        outwardRoundFlux (cartesianHelicityForm a) R := by
  let χ := dyadicRadialCutoff hs
  let β := cartesianHelicityForm a
  let γ (x : E) := χ x ^ 2 • β x
  let K : Set E := {x | r ≤ ‖x‖ ∧ ‖x‖ ≤ R}
  have hsub : roundShell r R ⊆ K := fun _ hx => ⟨hx.1.le, hx.2.le⟩
  have hK : IsCompact K := (isCompact_closedBall (0 : E) R).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const))
    (fun _ hx => mem_closedBall_zero_iff.mpr hx.2)
  have hχ : ContDiff ℝ ∞ χ := dyadicRadialCutoff_contDiff hs
  have hβ : ContDiffOn ℝ ∞ β U := cartesianHelicityForm_contDiffOn hU ha
  have hγ : ContDiffOn ℝ ∞ γ U := (hχ.pow 2).contDiffOn.smul hβ
  have hleft : outwardRoundFlux γ r = 0 := by
    have htrace : EqOn γ 0 (sphere 0 r) := by
      intro x hx
      have hn := mem_sphere_zero_iff_norm.mp hx
      simp [γ, χ, dyadicRadialCutoff, dyadicCutoff_eq_zero hs (hn ▸ hinner)]
    rw [outwardRoundFlux_congr htrace]
    simp [outwardRoundFlux, cartesianFluxCoefficient]
  have hright : outwardRoundFlux γ R = outwardRoundFlux β R := by
    apply outwardRoundFlux_congr
    intro x hx
    have hn := mem_sphere_zero_iff_norm.mp hx
    simp [γ, χ, dyadicRadialCutoff, dyadicCutoff_eq_one hs (hn ▸ houter)]
  have hbulk : ContinuousOn (fun x => χ x ^ 2 * cartesianCurvatureSquareDensity a x) U := by
    apply (hχ.continuous.pow 2).continuousOn.mul
    refine ((ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp_continuousOn'
      (DifferentialForm.contDiffOn_extDeriv_infty β hβ hU).continuousOn).congr ?_
    intro x hx
    change cartesianCurvatureSquareDensity a x = extDeriv β x e
    rw [extDeriv_cartesianHelicityForm hU ha hx]
    rfl
  have hpoint {x : E} (hx : x ∈ U) :
      extDeriv γ x e = χ x ^ 2 * cartesianCurvatureSquareDensity a x +
        dyadicCutoffTransitionDensity hs a a x := by
    have hχx := hχ.differentiable (by simp) x
    have hχsq : DifferentiableAt ℝ (fun y => χ y ^ 2) x := hχx.pow 2
    change extDeriv (fun y => χ y ^ 2 • β y) x e = _
    rw [extDeriv_scalar_smul hχsq
      ((hβ.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)),
      cartesianGaugeDifferential_sq hχx, smul_wedge,
      extDeriv_cartesianHelicityForm hU ha hx]
    rfl
  have herror : ContinuousOn (dyadicCutoffTransitionDensity hs a a) U := by
    refine (((ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp_continuousOn'
      (DifferentialForm.contDiffOn_extDeriv_infty γ hγ hU).continuousOn).sub hbulk).congr ?_
    intro x hx
    change dyadicCutoffTransitionDensity hs a a x =
      extDeriv γ x e - χ x ^ 2 * cartesianCurvatureSquareDensity a x
    rw [hpoint hx]
    ring
  rw [← integral_add ((hbulk.mono hKU).integrableOn_compact hK |>.mono_set hsub)
    ((herror.mono hKU).integrableOn_compact hK |>.mono_set hsub)]
  calc
    _ = ∫ x in roundShell r R, extDeriv γ x e :=
      setIntegral_congr_fun (isOpen_roundShell r R).measurableSet
        (fun _ hx => (hpoint (hKU (hsub hx))).symm)
    _ = _ := by
      rw [integral_roundShell_extDeriv_eq_outwardFlux_sub hU hr hrR hKU hγ,
        hright, hleft, sub_zero]

/-- The weighted original curvature square extends through the whole shell to
the fixed wall, with only the one dyadic transition subtracted. -/
theorem integral_roundShell_dyadicWeighted_eq_outwardFlux_sub_transition
    {U : Set E} {a : E → Alt 1} {s R : ℝ}
    (hs : 0 < s) (hR : 2 * s ≤ R)
    (hU : IsOpen U) (hKU : {x : E | s ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (ha : ContDiffOn ℝ ∞ a U) :
    (∫ x in roundShell s R, dyadicRadialCutoff hs x ^ 2 * cartesianCurvatureSquareDensity a x) =
      outwardRoundFlux (cartesianHelicityForm a) R - dyadicCutoffTransition hs a a := by
  have h := integral_roundShell_dyadicWeighted_add_transition hs hs (by linarith) hU hKU ha
    (by linarith) (by linarith)
  have hsub : roundShell s (2 * s) ⊆ roundShell s R :=
    fun _ hx => ⟨hx.1, hx.2.trans_le hR⟩
  have htransition : (∫ x in roundShell s R, dyadicCutoffTransitionDensity hs a a x) =
      dyadicCutoffTransition hs a a := by
    apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
      (isOpen_roundShell s R).measurableSet hsub
    intro x hx
    have hlo : 2 * s ≤ ‖x‖ := le_of_not_gt (fun hi => hx.2 ⟨hx.1.1, hi⟩)
    exact dyadicCutoffTransitionDensity_eq_zero_of_eventuallyEq hs a a
      (dyadicRadialCutoff_eventuallyEq_one hs (x := x) (by linarith))
  rw [htransition] at h
  exact eq_sub_of_add_eq h

/-- The exact differential is smooth on the open domain of the scalar gauge. -/
theorem cartesianGaugeDifferential_contDiffOn {f : E → ℝ} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) :
    ContDiffOn ℝ ∞ (cartesianGaugeDifferential f) U := by
  let L := constOfIsEmptyLIE ℝ E ℝ (Fin 0)
  exact DifferentialForm.contDiffOn_extDeriv_infty (fun x => L (f x))
    (L.toContinuousLinearEquiv.contDiff.comp_contDiffOn hf) hU

/-- Subtracting the differential of a smooth gauge preserves curvature on its open domain. -/
theorem extDeriv_sub_cartesianGaugeDifferential {a : E → Alt 1} {f : E → ℝ} {U : Set E}
    (hU : IsOpen U) (ha : ContDiffOn ℝ ∞ a U) (hf : ContDiffOn ℝ ∞ f U) {x : E} (hx : x ∈ U) :
    extDeriv (a - cartesianGaugeDifferential f) x = extDeriv a x := by
  let L := constOfIsEmptyLIE ℝ E ℝ (Fin 0)
  have hL := (L.toContinuousLinearEquiv.contDiff.comp_contDiffOn hf).contDiffAt (hU.mem_nhds hx)
  have hdd : extDeriv (cartesianGaugeDifferential f) x = 0 :=
    extDeriv_extDeriv_apply hL (by simp)
  have ha' := (ha.contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
  have hf' := ((cartesianGaugeDifferential_contDiffOn hU hf).contDiffAt
    (hU.mem_nhds hx)).differentiableAt (by simp)
  rw [sub_eq_add_neg, ← neg_one_smul ℝ (cartesianGaugeDifferential f),
    extDeriv_add ha' (hf'.const_smul (-1 : ℝ)), extDeriv_smul, hdd, smul_zero, add_zero]

/-- The transition is unchanged by an exact gauge smooth only on the open
dyadic shell. Its derivative support lies between two spheres strictly inside
that shell, where the weighted Stokes identities have identical boundary flux. -/
theorem dyadicCutoffTransition_sub_cartesianGaugeDifferential
    {a : E → Alt 1} {f : E → ℝ} {s : ℝ} (hs : 0 < s)
    (ha : ContDiffOn ℝ ∞ a (roundShell s (2 * s)))
    (hf : ContDiffOn ℝ ∞ f (roundShell s (2 * s))) :
    dyadicCutoffTransition hs a (a - cartesianGaugeDifferential f) =
      dyadicCutoffTransition hs a a := by
  let U := roundShell s (2 * s)
  let r : ℝ := 17 * s / 16
  let R : ℝ := 31 * s / 16
  let P := a - cartesianGaugeDifferential f
  have hr : 0 < r := by dsimp [r]; positivity
  have hrR : r < R := by dsimp [r, R]; linarith
  have hinner : r < 9 * s / 8 := by dsimp [r]; linarith
  have houter : 15 * s / 8 < R := by dsimp [R]; linarith
  have hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U := by
    intro x hx
    exact ⟨(show s < r by dsimp [r]; linarith).trans_le hx.1,
      hx.2.trans_lt (show R < 2 * s by dsimp [R]; linarith)⟩
  have hopen : IsOpen U := isOpen_roundShell s (2 * s)
  have hP : ContDiffOn ℝ ∞ P U := ha.sub (cartesianGaugeDifferential_contDiffOn hopen hf)
  have hsub : roundShell r R ⊆ U := fun _ hx => hKU ⟨hx.1.le, hx.2.le⟩
  have hrestrict (Q : E → Alt 1) :
      dyadicCutoffTransition hs a Q =
        ∫ x in roundShell r R, dyadicCutoffTransitionDensity hs a Q x := by
    apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hopen.measurableSet hsub
    intro x hx
    by_cases hw : ‖x‖ ≤ r
    · exact dyadicCutoffTransitionDensity_eq_zero_of_eventuallyEq hs a Q
        (dyadicRadialCutoff_eventuallyEq_zero hs (hw.trans_lt hinner))
    · have hlo : R ≤ ‖x‖ := le_of_not_gt (fun hi => hx.2 ⟨lt_of_not_ge hw, hi⟩)
      exact dyadicCutoffTransitionDensity_eq_zero_of_eventuallyEq hs a Q
        (dyadicRadialCutoff_eventuallyEq_one hs (houter.trans_le hlo))
  have hsame {x : E} (hx : x ∈ roundShell r R) :
      extDeriv P x = extDeriv a x :=
    extDeriv_sub_cartesianGaugeDifferential hopen ha hf (hsub hx)
  have hsq : (∫ x in roundShell r R, dyadicRadialCutoff hs x ^ 2 *
      cartesianCurvatureSquareDensity P x) =
      ∫ x in roundShell r R, dyadicRadialCutoff hs x ^ 2 * cartesianCurvatureSquareDensity a x := by
    apply setIntegral_congr_fun (isOpen_roundShell r R).measurableSet
    intro x hx
    simp only [cartesianCurvatureSquareDensity, hsame hx]
  have htransition : (∫ x in roundShell r R, dyadicCutoffTransitionDensity hs P P x) =
      ∫ x in roundShell r R, dyadicCutoffTransitionDensity hs a P x := by
    apply setIntegral_congr_fun (isOpen_roundShell r R).measurableSet
    intro x hx
    simp only [dyadicCutoffTransitionDensity, hsame hx]
  have hflux : outwardRoundFlux (cartesianHelicityForm P) R =
      outwardRoundFlux (cartesianHelicityForm a) R := by
    refine outwardRoundFlux_cartesianHelicityForm_sub_gauge hopen (fun x hx => hKU ?_) ha hf
    change r ≤ ‖x‖ ∧ ‖x‖ ≤ R
    rw [mem_sphere_zero_iff_norm.mp hx]
    exact ⟨hrR.le, le_rfl⟩
  have hga := integral_roundShell_dyadicWeighted_add_transition hs hr hrR hopen hKU ha
    hinner.le houter.le
  have hgP := integral_roundShell_dyadicWeighted_add_transition hs hr hrR hopen hKU hP
    hinner.le houter.le
  rw [hsq, htransition, hflux] at hgP
  rw [hrestrict P, hrestrict a]
  linarith

/-- The weighted square on the original punctured ball is the original wall
helicity minus the transition computed in any smooth gauge on the open
dyadic shell. The inner plateau removes the integral at radii at most `s`. -/
theorem integral_puncturedBall_dyadicWeighted_eq_outwardFlux_sub_gaugeTransition
    {U : Set E} {a : E → Alt 1} {f : E → ℝ} {s R : ℝ}
    (hs : 0 < s) (hR : 2 * s ≤ R)
    (hU : IsOpen U) (hKU : {x : E | s ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (ha : ContDiffOn ℝ ∞ a U) (hf : ContDiffOn ℝ ∞ f (roundShell s (2 * s))) :
    (∫ x in roundShell 0 R, dyadicRadialCutoff hs x ^ 2 * cartesianCurvatureSquareDensity a x) =
      outwardRoundFlux (cartesianHelicityForm a) R -
        dyadicCutoffTransition hs a (a - cartesianGaugeDifferential f) := by
  have hsub : roundShell s R ⊆ roundShell 0 R := fun _ hx => ⟨hs.trans hx.1, hx.2⟩
  have hrestrict : (∫ x in roundShell 0 R, dyadicRadialCutoff hs x ^ 2 *
      cartesianCurvatureSquareDensity a x) =
      ∫ x in roundShell s R, dyadicRadialCutoff hs x ^ 2 * cartesianCurvatureSquareDensity a x := by
    apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
      (isOpen_roundShell 0 R).measurableSet hsub
    intro x hx
    have hlo : ‖x‖ ≤ s := le_of_not_gt (fun hi => hx.2 ⟨hi, hx.1.2⟩)
    have hz : dyadicRadialCutoff hs x = 0 := dyadicCutoff_eq_zero hs (by linarith)
    simp [hz]
  have ha' : ContDiffOn ℝ ∞ a (roundShell s (2 * s)) :=
    ha.mono (fun _ hx => hKU ⟨hx.1.le, hx.2.le.trans hR⟩)
  rw [hrestrict, dyadicCutoffTransition_sub_cartesianGaugeDifferential hs ha' hf]
  exact integral_roundShell_dyadicWeighted_eq_outwardFlux_sub_transition hs hR hU hKU ha

end SmoothPoincare.QAF
