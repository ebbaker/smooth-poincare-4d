import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram

/-! # Positive complex frames near the centre of a tame puncture

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
Two vectors of a complex frame at the origin suffice on a neighborhood.
No regular choice of eigenvectors of the two-form is needed.
-/

noncomputable section

open Module Filter SmoothPoincare.MasterTwo
open scoped Topology

namespace SmoothPoincare.QAF

local notation "E" => PoleModel

/-- A positively oriented complex frame for the given endomorphism at one point. -/
def HasPositivePairedBasis (J : E →L[ℝ] E) : Prop :=
  ∃ b : Basis (Fin 4) ℝ E, J (b 0) = b 1 ∧ J (b 2) = b 3 ∧ 0 < b.det weightedCartesianTangentBasis

/-- A positive determinant for the literal four columns constructs the required basis. -/
theorem hasPositivePairedBasis_of_det {J : E →L[ℝ] E} (u v : E)
    (hd : 0 < weightedCartesianTangentBasis.det ![u, J u, v, J v]) : HasPositivePairedBasis J := by
  let cols := ![u, J u, v, J v]
  obtain ⟨hi, hs⟩ := (weightedCartesianTangentBasis.is_basis_iff_det (v := cols)).mpr (isUnit_iff_ne_zero.mpr hd.ne')
  let b := Basis.mk hi hs.ge
  have hb : ⇑b = cols := Basis.coe_mk ..
  refine ⟨b, ?_, ?_, ?_⟩
  · rw [hb]; rfl
  · rw [hb]; rfl
  · have h : weightedCartesianTangentBasis.det b * b.det weightedCartesianTangentBasis = 1 := (weightedCartesianTangentBasis.det_mul_det b weightedCartesianTangentBasis).trans weightedCartesianTangentBasis.det_self
    have hp : 0 < weightedCartesianTangentBasis.det b := by simpa only [hb] using hd
    exact pos_of_mul_pos_right (by linarith : 0 < weightedCartesianTangentBasis.det b * b.det weightedCartesianTangentBasis) hp.le

/-- Continuity of the extending structure propagates its centre orientation
to every point of a single neighborhood using the same two seed vectors. -/
theorem eventually_hasPositivePairedBasis {J : E → E →L[ℝ] E}
    (hJ : ContinuousAt J 0) (h0 : HasPositivePairedBasis (J 0)) :
    ∀ᶠ x in 𝓝 (0 : E), HasPositivePairedBasis (J x) := by
  obtain ⟨b, hb1, hb3, hpos⟩ := h0
  let cols (x : E) := ![b 0, J x (b 0), b 2, J x (b 2)]
  have heq : cols 0 = ⇑b := by
    funext i
    fin_cases i <;> simp [cols, hb1, hb3]
  have hcont : ContinuousAt cols 0 := by
    apply continuousAt_pi.mpr
    intro i
    fin_cases i <;> dsimp [cols] <;> fun_prop
  have hdet : ContinuousAt (fun x => weightedCartesianTangentBasis.det (cols x)) 0 := by
    simp only [Basis.det_apply]
    apply (continuous_id.matrix_det (A := id)).continuousAt.comp
    apply continuousAt_pi.mpr
    intro i
    apply continuousAt_pi.mpr
    intro j
    change ContinuousAt (fun x => weightedCartesianTangentBasis.coord i (cols x j)) 0
    exact (weightedCartesianTangentBasis.coord i).continuous_of_finiteDimensional.continuousAt.comp
      ((continuous_apply j).continuousAt.comp hcont)
  have hmul : weightedCartesianTangentBasis.det b * b.det weightedCartesianTangentBasis = 1 := (weightedCartesianTangentBasis.det_mul_det b weightedCartesianTangentBasis).trans weightedCartesianTangentBasis.det_self
  have hbase : 0 < weightedCartesianTangentBasis.det (cols 0) := by
    rw [heq]
    exact pos_of_mul_pos_left (by linarith : 0 < weightedCartesianTangentBasis.det b * b.det weightedCartesianTangentBasis) hpos.le
  filter_upwards [hdet.eventually (lt_mem_nhds hbase)] with x hx
  exact hasPositivePairedBasis_of_det (b 0) (b 2) hx

end SmoothPoincare.QAF
