import SmoothPoincare.QAF.TamePairedFrame

/-! # A unitary frame for the averaged metric of the given complex structure

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
Complex Gram--Schmidt only normalizes two nonzero real vectors. The second
pair is projected off the entire first complex line.
-/

noncomputable section

open Module SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace

namespace SmoothPoincare.QAF

local notation "E" => PoleModel

/-- The given real inner product averaged with its pullback by the endomorphism. -/
def tameMetricBilin (J : E →L[ℝ] E) : LinearMap.BilinForm ℝ E :=
  (2 : ℝ)⁻¹ • (innerₗ E + (innerₗ E).compl₁₂ J.toLinearMap J.toLinearMap)

abbrev tameMetric (J : E →L[ℝ] E) (u v : E) : ℝ := tameMetricBilin J u v

theorem tameMetric_eq (J : E →L[ℝ] E) (u v : E) :
    tameMetric J u v = (⟪u, v⟫ + ⟪J u, J v⟫) / 2 := by
  change (2 : ℝ)⁻¹ * (⟪u, v⟫ + ⟪J u, J v⟫) = _
  ring

theorem tameMetric_comm (J : E →L[ℝ] E) (u v : E) : tameMetric J u v = tameMetric J v u := by
  rw [tameMetric_eq, tameMetric_eq, real_inner_comm u v, real_inner_comm (J u) (J v)]

theorem tameMetric_pos (J : E →L[ℝ] E) {v : E} (hv : v ≠ 0) : 0 < tameMetric J v v := by
  rw [tameMetric_eq, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq]
  positivity

theorem tameMetric_J (J : E →L[ℝ] E) (hJ : ∀ v, J (J v) = -v) (u v : E) :
    tameMetric J (J u) (J v) = tameMetric J u v := by
  simp only [tameMetric_eq, hJ, inner_neg_left, inner_neg_right, neg_neg]
  ring

private theorem skew (J : E →L[ℝ] E) (hJ : ∀ v, J (J v) = -v) (u v : E) :
    tameMetric J u (J v) = -tameMetric J (J u) v := by
  have h := tameMetric_J J hJ (J u) v
  apply neg_eq_iff_eq_neg.mp
  simpa [hJ, tameMetric] using h

private theorem self_skew (J : E →L[ℝ] E) (hJ : ∀ v, J (J v) = -v) (u : E) :
    tameMetric J u (J u) = 0 := by
  have h := skew J hJ u u
  rw [tameMetric_comm J (J u) u] at h
  linarith

/-- Every positive complex structure admits a positively oriented unitary basis for
its own averaged metric. The statement permits repeated eigenvalues of the curvature. -/
theorem exists_tameUnitaryBasis (J : E →L[ℝ] E) (hJ : ∀ v, J (J v) = -v)
    (hpos : HasPositivePairedBasis J) :
    ∃ b : Basis (Fin 4) ℝ E, J (b 0) = b 1 ∧ J (b 2) = b 3 ∧
      0 < b.det weightedCartesianTangentBasis ∧
      ∀ i j, tameMetric J (b i) (b j) = if i = j then 1 else 0 := by
  classical
  obtain ⟨b, h1, h3, hb⟩ := hpos
  let g := tameMetricBilin J
  let l := (Real.sqrt (g (b 0) (b 0)))⁻¹
  let u := l • b 0
  have h00 := tameMetric_pos J (b.ne_zero 0)
  have hl : 0 < l := inv_pos.mpr (Real.sqrt_pos.mpr h00)
  have hu : g u u = 1 := by
    have hs := Real.sq_sqrt h00.le
    have hn : Real.sqrt (g (b 0) (b 0)) ≠ 0 := (Real.sqrt_pos.mpr h00).ne'
    simp [u, l, smul_eq_mul]
    field_simp
    nlinarith [hs]
  have huJ : g u (J u) = 0 := self_skew J hJ u
  have hJu : g (J u) u = 0 := (tameMetric_comm ..).trans huJ
  have hJuJu : g (J u) (J u) = 1 := (tameMetric_J J hJ ..).trans hu
  let p := g u (b 2)
  let q := g (J u) (b 2)
  let w := b 2 - p • u - q • J u
  have hJu' : J u = l • b 1 := by simp [u, h1]
  have hw0 : w ≠ 0 := by
    intro hz
    have ht := congrArg (b.coord 2) hz
    simp [w, hJu', u, Basis.coord_apply] at ht
  have hwpos := tameMetric_pos J hw0
  let m := (Real.sqrt (g w w))⁻¹
  let v := m • w
  have hm : 0 < m := inv_pos.mpr (Real.sqrt_pos.mpr hwpos)
  have hv : g v v = 1 := by
    have hs := Real.sq_sqrt hwpos.le
    have hn : Real.sqrt (g w w) ≠ 0 := (Real.sqrt_pos.mpr hwpos).ne'
    simp [v, m, smul_eq_mul]
    field_simp
    nlinarith [hs]
  have huv : g u v = 0 := by simp [v, w, hu, huJ, p, q]
  have hJuv : g (J u) v = 0 := by simp [v, w, hJu, hJuJu, p, q]
  have huJv : g u (J v) = 0 := (skew J hJ u v).trans ((congrArg Neg.neg hJuv).trans neg_zero)
  have hJuJv : g (J u) (J v) = 0 := (tameMetric_J J hJ u v).trans huv
  let cols := ![u, J u, v, J v]
  have hJ1 : J (b 1) = -b 0 := h1 ▸ hJ (b 0)
  have hd : 0 < b.det cols := by
    have ht : (b.toMatrix cols).IsUpperTriangular := by
      intro i j hij
      change j < i at hij
      fin_cases i <;> fin_cases j <;> norm_num at hij <;>
        simp [Basis.toMatrix_apply, cols, v, w, hJu', u]
    rw [Basis.det_apply, Matrix.det_of_isUpperTriangular ht]
    simpa [Fin.prod_univ_succ, Basis.toMatrix_apply, cols, v, w, hJu', u, h1, h3, hJ1] using mul_pos hl (mul_pos hl (mul_pos hm hm))
  obtain ⟨hi, hs⟩ := (b.is_basis_iff_det (v := cols)).mpr (isUnit_iff_ne_zero.mpr hd.ne')
  let c := Basis.mk hi hs.ge
  have hc : ⇑c = cols := Basis.coe_mk ..
  have hbc : 0 < b.det c := by simpa only [hc] using hd
  have hor : 0 < c.det weightedCartesianTangentBasis := by
    exact pos_of_mul_pos_right ((b.det_mul_det c _).symm ▸ hb) hbc.le
  refine ⟨c, ?_, ?_, hor, ?_⟩
  · rw [hc]; rfl
  · rw [hc]; rfl
  · intro i j
    have hvJv : g v (J v) = 0 := self_skew J hJ v
    have hJvJv : g (J v) (J v) = 1 := (tameMetric_J J hJ v v).trans hv
    rw [hc]
    change g (cols i) (cols j) = _
    fin_cases i <;> fin_cases j <;> dsimp [cols] <;>
      first | assumption | exact (tameMetric_comm ..).trans (by assumption)

end SmoothPoincare.QAF
