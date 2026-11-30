import SmoothPoincare.MasterTwo.WeightedFlatProjection
import SmoothPoincare.MasterTwo.MetricHodgeBundle
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # The negative target frame under a small Hodge perturbation

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
Execution model and effort unavailable. Input checkout `75adc0e`.
The frozen star has the orientation of the physical end, hence is the negative
of the usual Cartesian star. All norms here use a single fixed coefficient space.
-/

noncomputable section

namespace SmoothPoincare.MasterTwo

section Projection

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The negative eigenspace for an endomorphism in a fixed coefficient space. -/
def negativeHodgeSpace (S : E →L[ℝ] E) : Submodule ℝ E :=
  LinearMap.ker (S.toLinearMap + LinearMap.id)

theorem mem_negativeHodgeSpace (S : E →L[ℝ] E) (u : E) :
    u ∈ negativeHodgeSpace S ↔ S u = -u := by
  simp [negativeHodgeSpace, LinearMap.mem_ker, add_eq_zero_iff_eq_neg]

/-- The unnormalized projection `(1 - S)/2`. -/
def negativeHodgeProjection (S : E →L[ℝ] E) : E →L[ℝ] E :=
  (2 : ℝ)⁻¹ • (ContinuousLinearMap.id ℝ E - S)

@[simp] theorem negativeHodgeProjection_apply (S : E →L[ℝ] E) (u : E) :
    negativeHodgeProjection S u = (2 : ℝ)⁻¹ • (u - S u) := rfl

theorem negativeHodgeProjection_mem (S : E →L[ℝ] E) (hS : Function.Involutive S) (u : E) :
    negativeHodgeProjection S u ∈ negativeHodgeSpace S := by
  rw [mem_negativeHodgeSpace, negativeHodgeProjection_apply, map_smul, map_sub, hS u,
    ← smul_neg, neg_sub]

theorem negativeHodgeProjection_of_mem (S : E →L[ℝ] E) {u : E}
    (hu : u ∈ negativeHodgeSpace S) : negativeHodgeProjection S u = u := by
  rw [negativeHodgeProjection_apply, (mem_negativeHodgeSpace S u).mp hu, sub_neg_eq_add,
    ← two_smul ℝ u, smul_smul]
  norm_num

/-- The change of projection is half the change of star in the same norm. -/
theorem negativeHodgeProjection_diff_norm (S T : E →L[ℝ] E) :
    ‖negativeHodgeProjection S - negativeHodgeProjection T‖ = ‖S - T‖ / 2 := by
  have h : negativeHodgeProjection S - negativeHodgeProjection T = (-(2 : ℝ)⁻¹) • (S - T) := by
    unfold negativeHodgeProjection
    module
  rw [h, norm_smul]
  norm_num [Real.norm_eq_abs, div_eq_mul_inv, mul_comm]

/-- Restrict the physical projection to the negative space of the frozen physical star. -/
def negativeHodgeFrameMap (S T : E →L[ℝ] E) (hS : Function.Involutive S) :
    negativeHodgeSpace T →L[ℝ] negativeHodgeSpace S :=
  ((negativeHodgeProjection S).comp (negativeHodgeSpace T).subtypeL).codRestrict _
    (fun u => negativeHodgeProjection_mem S hS u)

@[simp] theorem negativeHodgeFrameMap_apply (S T : E →L[ℝ] E)
    (hS : Function.Involutive S) (u : negativeHodgeSpace T) :
    ((negativeHodgeFrameMap S T hS u : negativeHodgeSpace S) : E) = negativeHodgeProjection S u :=
  rfl

/-- With stars at distance at most `2ε`, the projection frame differs from the inclusion
by at most `ε` in the common ambient norm. -/
theorem negativeHodgeFrameMap_dist_le (S T : E →L[ℝ] E) (hS : Function.Involutive S) {ε : ℝ}
    (hε : ‖S - T‖ / 2 ≤ ε) (u : negativeHodgeSpace T) :
    ‖(negativeHodgeFrameMap S T hS u : E) - (u : E)‖ ≤ ε * ‖u‖ := by
  rw [negativeHodgeFrameMap_apply]
  have heq : negativeHodgeProjection S u - (u : E) =
      (negativeHodgeProjection S - negativeHodgeProjection T) (u : E) := by
    rw [sub_apply, negativeHodgeProjection_of_mem T u.property]
  rw [heq]
  exact ((negativeHodgeProjection S - negativeHodgeProjection T).le_opNorm (u : E)).trans
    (mul_le_mul_of_nonneg_right ((negativeHodgeProjection_diff_norm S T).trans_le hε) (norm_nonneg _))

theorem negativeHodgeFrameMap_norm_bounds (S T : E →L[ℝ] E) (hS : Function.Involutive S)
    {ε : ℝ} (hε : ‖S - T‖ / 2 ≤ ε) (u : negativeHodgeSpace T) :
    (1 - ε) * ‖u‖ ≤ ‖negativeHodgeFrameMap S T hS u‖ ∧
      ‖negativeHodgeFrameMap S T hS u‖ ≤ (1 + ε) * ‖u‖ := by
  have ht := negativeHodgeFrameMap_dist_le S T hS hε u
  let v : E := negativeHodgeFrameMap S T hS u
  have hlower := norm_sub_norm_le (u : E) v
  rw [norm_sub_rev] at hlower
  have hupper := norm_sub_norm_le v (u : E)
  change ‖v - (u : E)‖ ≤ ε * ‖u‖ at ht
  change (1 - ε) * ‖u‖ ≤ ‖v‖ ∧ ‖v‖ ≤ (1 + ε) * ‖u‖
  constructor <;> linarith only [ht, hlower, hupper, show ‖(u : E)‖ = ‖u‖ from rfl]

variable [FiniteDimensional ℝ E]

/-- On equal-rank chiral spaces the physical projection is a continuous linear isomorphism
when the stars are strictly less than two apart. -/
def negativeHodgeFrameEquiv (S T : E →L[ℝ] E) (hS : Function.Involutive S)
    (hdim : Module.finrank ℝ (negativeHodgeSpace T) = Module.finrank ℝ (negativeHodgeSpace S))
    (hsmall : ‖S - T‖ / 2 < 1) : negativeHodgeSpace T ≃L[ℝ] negativeHodgeSpace S := by
  let A := negativeHodgeFrameMap S T hS
  have hinj : Function.Injective A := by
    apply A.toLinearMap.ker_eq_bot.mp
    rw [LinearMap.ker_eq_bot']
    intro u hu
    have hl := (negativeHodgeFrameMap_norm_bounds S T hS le_rfl u).1
    change (1 - ‖S - T‖ / 2) * ‖u‖ ≤ ‖A u‖ at hl
    have hnorm : ‖u‖ = 0 := by
      rw [show A u = 0 from hu, norm_zero] at hl
      by_contra! hz
      exact (not_lt_of_ge hl) (mul_pos (sub_pos.mpr hsmall)
        (lt_of_le_of_ne (norm_nonneg u) hz.symm))
    exact norm_eq_zero.mp hnorm
  exact (LinearEquiv.ofBijective A.toLinearMap ⟨hinj,
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp hinj⟩).toContinuousLinearEquiv

@[simp] theorem negativeHodgeFrameEquiv_apply (S T : E →L[ℝ] E) (hS : Function.Involutive S)
    (hdim : Module.finrank ℝ (negativeHodgeSpace T) = Module.finrank ℝ (negativeHodgeSpace S))
    (hsmall : ‖S - T‖ / 2 < 1) (u : negativeHodgeSpace T) :
    negativeHodgeFrameEquiv S T hS hdim hsmall u = negativeHodgeFrameMap S T hS u := rfl

/-- Quantitative operator norm control for both directions of the target frame. -/
theorem negativeHodgeFrameEquiv_opNorm (S T : E →L[ℝ] E) (hS : Function.Involutive S)
    (hdim : Module.finrank ℝ (negativeHodgeSpace T) = Module.finrank ℝ (negativeHodgeSpace S))
    {ε : ℝ} (hε : ‖S - T‖ / 2 ≤ ε) (hsmall : ε < 1) :
    let J := negativeHodgeFrameEquiv S T hS hdim (hε.trans_lt hsmall)
    ‖J.toContinuousLinearMap‖ ≤ 1 + ε ∧ ‖J.symm.toContinuousLinearMap‖ ≤ (1 - ε)⁻¹ := by
  dsimp only
  let J := negativeHodgeFrameEquiv S T hS hdim (hε.trans_lt hsmall)
  have hε₀ : 0 ≤ ε := (div_nonneg (norm_nonneg _) (by norm_num)).trans hε
  refine ⟨ContinuousLinearMap.opNorm_le_bound _ (by linarith) ?_,
    ContinuousLinearMap.opNorm_le_bound _ (by positivity) ?_⟩
  · intro u
    exact (negativeHodgeFrameMap_norm_bounds S T hS hε u).2
  · intro v
    let u := J.symm v
    have hl := (negativeHodgeFrameMap_norm_bounds S T hS hε u).1
    change (1 - ε) * ‖u‖ ≤ ‖J u‖ at hl
    rw [show J u = v from J.apply_symm_apply v, mul_comm] at hl
    exact ((le_div_iff₀ (sub_pos.mpr hsmall)).mpr hl).trans_eq (by rw [div_eq_mul_inv, mul_comm])

/-- The (J^{-1} P_h^-) coefficients approach the frozen projection in the same
coordinate norm, including on inputs outside the frozen negative space. -/
theorem negativeHodgeFrameEquiv_project_error (S T : E →L[ℝ] E) (hS : Function.Involutive S)
    (hT : Function.Involutive T)
    (hdim : Module.finrank ℝ (negativeHodgeSpace T) = Module.finrank ℝ (negativeHodgeSpace S))
    {ε : ℝ} (hε : ‖S - T‖ / 2 ≤ ε) (hsmall : ε < 1) (u : E) :
    let J := negativeHodgeFrameEquiv S T hS hdim (hε.trans_lt hsmall)
    let v : negativeHodgeSpace S := ⟨negativeHodgeProjection S u, negativeHodgeProjection_mem S hS u⟩
    let w : negativeHodgeSpace T := ⟨negativeHodgeProjection T u, negativeHodgeProjection_mem T hT u⟩
    ‖J.symm v - w‖ ≤ (1 - ε)⁻¹ * ε * ‖u - negativeHodgeProjection T u‖ := by
  dsimp only
  let J := negativeHodgeFrameEquiv S T hS hdim (hε.trans_lt hsmall)
  let v : negativeHodgeSpace S := ⟨negativeHodgeProjection S u, negativeHodgeProjection_mem S hS u⟩
  let w : negativeHodgeSpace T := ⟨negativeHodgeProjection T u, negativeHodgeProjection_mem T hT u⟩
  have hkill : negativeHodgeProjection T (u - (w : E)) = 0 := by
    rw [map_sub, negativeHodgeProjection_of_mem T w.property]
    exact sub_self _
  have hdiff : ‖v - J w‖ ≤ ε * ‖u - (w : E)‖ := by
    change ‖negativeHodgeProjection S u - negativeHodgeProjection S (w : E)‖ ≤ _
    rw [← map_sub, ← sub_zero (negativeHodgeProjection S (u - (w : E))), ← hkill]
    exact ((negativeHodgeProjection S - negativeHodgeProjection T).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right ((negativeHodgeProjection_diff_norm S T).trans_le hε) (norm_nonneg _))
  change ‖J.symm v - w‖ ≤ _
  rw [← J.symm_apply_apply w, ← map_sub]
  calc
    _ ≤ (1 - ε)⁻¹ * ‖v - J w‖ := J.symm.toContinuousLinearMap.le_of_opNorm_le
      (negativeHodgeFrameEquiv_opNorm S T hS hdim hε hsmall).2 _
    _ ≤ _ := by
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left hdiff (inv_nonneg.mpr (sub_nonneg.mpr hsmall.le))

end Projection

section Pairings

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

set_option maxHeartbeats 600000 in
/-- A metric and wedge estimate gives a star estimate in the same fixed coordinates. -/
theorem hodgeStar_diff_le_of_pairings (G : E ≃L[ℝ] F) (G₀ W W₀ : E →L[ℝ] F)
    (S S₀ : E →L[ℝ] E) (hS : G.toContinuousLinearMap.comp S = W) (hS₀ : G₀.comp S₀ = W₀) :
    ‖S - S₀‖ ≤ ‖G.symm.toContinuousLinearMap‖ * (‖W - W₀‖ +
      ‖G.toContinuousLinearMap - G₀‖ * ‖S₀‖) := by
  have heq : S - S₀ = G.symm.toContinuousLinearMap.comp
      ((W - W₀) - (G.toContinuousLinearMap - G₀).comp S₀) := by
    ext u : 1
    apply G.injective
    simp only [sub_apply, ContinuousLinearMap.comp_apply,
      ContinuousLinearEquiv.coe_coe, ContinuousLinearEquiv.apply_symm_apply, map_sub]
    have h₁ := DFunLike.congr_fun hS u
    have h₂ := DFunLike.congr_fun hS₀ u
    change G (S u) = W u at h₁
    change G₀ (S₀ u) = W₀ u at h₂
    change G (S u) - G (S₀ u) = W u - W₀ u - (G (S₀ u) - G₀ (S₀ u))
    rw [h₁, h₂]
    abel
  let Q : E →L[ℝ] F := (W - W₀) - (G.toContinuousLinearMap - G₀).comp S₀
  have hcomp : ‖(G.toContinuousLinearMap - G₀).comp S₀‖ ≤
      ‖G.toContinuousLinearMap - G₀‖ * ‖S₀‖ :=
    ContinuousLinearMap.opNorm_comp_le (G.toContinuousLinearMap - G₀) S₀
  have hQ : ‖Q‖ ≤ ‖W - W₀‖ + ‖G.toContinuousLinearMap - G₀‖ * ‖S₀‖ :=
    (norm_sub_le (W - W₀) ((G.toContinuousLinearMap - G₀).comp S₀)).trans
      (add_le_add le_rfl hcomp)
  calc
    ‖S - S₀‖ = ‖G.symm.toContinuousLinearMap.comp Q‖ := congrArg norm heq
    _ ≤ ‖G.symm.toContinuousLinearMap‖ * ‖Q‖ :=
      ContinuousLinearMap.opNorm_comp_le G.symm.toContinuousLinearMap Q
    _ ≤ _ := mul_le_mul_of_nonneg_left hQ (norm_nonneg _)

/-- Invertible metric pairings near an invertible frozen pairing have a uniform inverse bound. -/
theorem metricPairing_inverse_norm_le (G G₀ : E ≃L[ℝ] F) {ε : ℝ}
    (hε : ‖G₀.symm.toContinuousLinearMap‖ * ‖G.toContinuousLinearMap - G₀.toContinuousLinearMap‖ ≤ ε)
    (hsmall : ε < 1) :
    ‖G.symm.toContinuousLinearMap‖ ≤ (1 - ε)⁻¹ * ‖G₀.symm.toContinuousLinearMap‖ := by
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) ?_
  intro v
  let u := G.symm v
  have hG : G u = v := G.apply_symm_apply v
  have h₁ : ‖u‖ ≤ ‖G₀.symm.toContinuousLinearMap‖ * ‖G₀ u‖ := by
    simpa only [ContinuousLinearEquiv.coe_coe, ContinuousLinearEquiv.symm_apply_apply] using
      G₀.symm.toContinuousLinearMap.le_opNorm (G₀ u)
  have h₂ : ‖G₀ u‖ ≤ ‖v‖ + ‖G.toContinuousLinearMap - G₀.toContinuousLinearMap‖ * ‖u‖ := by
    have hd : ‖G u - G₀ u‖ ≤ ‖G.toContinuousLinearMap - G₀.toContinuousLinearMap‖ * ‖u‖ :=
      (G.toContinuousLinearMap - G₀.toContinuousLinearMap).le_opNorm u
    have hl := norm_sub_norm_le (G₀ u) (G u)
    rw [norm_sub_rev, hG] at hl
    rw [hG] at hd
    linarith only [hd, hl]
  have h₃ := h₁.trans (mul_le_mul_of_nonneg_left h₂ (norm_nonneg G₀.symm.toContinuousLinearMap))
  rw [mul_add, ← mul_assoc] at h₃
  have h₄ := mul_le_mul_of_nonneg_right hε (norm_nonneg u)
  have h₅ : ‖u‖ * (1 - ε) ≤ ‖G₀.symm.toContinuousLinearMap‖ * ‖v‖ := by
    linarith only [h₃, h₄, mul_comm ‖u‖ ε]
  change ‖u‖ ≤ _
  apply (le_div_iff₀ (sub_pos.mpr hsmall)).mpr h₅ |>.trans_eq
  rw [div_eq_mul_inv]
  ring

end Pairings

end SmoothPoincare.MasterTwo
