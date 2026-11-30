import SmoothPoincare.MasterTwo.WeightedCylinderEnergy
import SmoothPoincare.MasterTwo.WeightedPunctureCompletion

/-! # Intrinsic value and Hilbert–Schmidt norms in a Cartesian coframe
For Edward B. Baker III, with OpenAI Codex assistance, 30 November 2026.
Both inverse-Gram contractions are derived for an arbitrary tangent basis. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Riemannian.NormalCoordinates Module Matrix
open scoped Manifold ContDiff BigOperators

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

private theorem inner_normal_repr (h : SmoothRiemannianMetric I M) (q : M)
    (v w : TangentSpace I q) :
    h.inner q v w = ∑ k, (normalBasis h q).repr v k * (normalBasis h q).repr w k := by
  classical
  let n := normalBasis h q
  conv_lhs => rw [← n.sum_repr v, ← n.sum_repr w]
  simp only [map_sum, map_smul, _root_.sum_apply, _root_.smul_apply,
    smul_eq_mul, n, normalBasis_inner, mul_ite, mul_one, mul_zero]
  simp [mul_comm]

private theorem inverseGram_entry (h : SmoothRiemannianMetric I M) (q : M)
    (b : Basis (Fin 4) ℝ (TangentSpace I q)) (Q : PoleCartesianGram)
    (hQ : ∀ i j, Q i j = h.inner q (b i) (b j)) (i j : Fin 4) :
    cartesianCometric Q i j =
      ∑ k, (b.repr (normalBasis h q k) i) * (b.repr (normalBasis h q k) j) := by
  classical
  let n := normalBasis h q
  let S := n.toMatrix b
  let P := b.toMatrix n
  have hG : Matrix.of Q = Sᵀ * S := by
    ext i j
    exact (hQ i j).trans (inner_normal_repr h q _ _)
  have hSP : S * P = 1 := n.toMatrix_mul_toMatrix_flip b
  have hPS : P * S = 1 := b.toMatrix_mul_toMatrix_flip n
  have hleft : (Sᵀ * S) * (P * Pᵀ) = 1 := by
    calc
      _ = (Sᵀ * (S * P)) * Pᵀ := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hSP, Matrix.mul_one, ← Matrix.transpose_mul, hPS, Matrix.transpose_one]
  rw [cartesianCometric, hG, Matrix.inv_eq_right_inv hleft]
  rfl

private theorem contracted_slots (h : SmoothRiemannianMetric I M) (q : M)
    (b : Basis (Fin 4) ℝ (TangentSpace I q)) (Q : PoleCartesianGram)
    (hQ : ∀ i j, Q i j = h.inner q (b i) (b j))
    (u v : TangentSpace I q →ₗ[ℝ] ℝ) :
    ∑ k, u (normalBasis h q k) * v (normalBasis h q k) =
      ∑ i, ∑ j, cartesianCometric Q i j * u (b i) * v (b j) := by
  classical
  let n := normalBasis h q
  have expand (f : TangentSpace I q →ₗ[ℝ] ℝ) k :
      f (n k) = ∑ i, b.repr (n k) i * f (b i) := by
    conv_lhs => rw [← b.sum_repr (n k)]
    simp only [map_sum, map_smul, smul_eq_mul]
  simp only [← show n = normalBasis h q from rfl, expand, Finset.sum_mul, Finset.mul_sum,
    inverseGram_entry h q b Q hQ]
  conv_rhs => rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro k _
  dsimp only [n]
  ring

/-- The physical metric of a vector equals the inverse-Gram contraction of
its four lowered frame values, also for a nonorthogonal frame. -/
theorem physicalFrameContraction (h : SmoothRiemannianMetric I M) (q : M)
    (b : Basis (Fin 4) ℝ (TangentSpace I q)) (Q : PoleCartesianGram)
    (hQ : ∀ i j, Q i j = h.inner q (b i) (b j)) (v w : TangentSpace I q) :
    h.inner q v w = ∑ i, ∑ j, cartesianCometric Q i j * h.inner q v (b i) * h.inner q w (b j) := by
  have hc := contracted_slots h q b Q hQ (h.inner q v).toLinearMap (h.inner q w).toLinearMap
  have hn (v : TangentSpace I q) k : h.inner q v (normalBasis h q k) = (normalBasis h q).repr v k := by
    conv_lhs => rw [← (normalBasis h q).sum_repr v]
    simp only [map_sum, map_smul, _root_.sum_apply, _root_.smul_apply,
      smul_eq_mul, normalBasis_inner, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  rw [inner_normal_repr]
  convert hc using 1
  simp only [ContinuousLinearMap.coe_coe, hn]

/-- The two inverse-Gram factors give the Hilbert–Schmidt norm of the actual
linear first derivative in an arbitrary tangent frame. -/
theorem physicalFrameJetContraction (h : SmoothRiemannianMetric I M) (q : M)
    (b : Basis (Fin 4) ℝ (TangentSpace I q)) (Q : PoleCartesianGram)
    (hQ : ∀ i j, Q i j = h.inner q (b i) (b j)) (L : TangentSpace I q →L[ℝ] TangentSpace I q) :
    ∑ k, h.inner q (L (normalBasis h q k)) (L (normalBasis h q k)) =
      cartesianContraction (fun i j : Fin 4 × Fin 4 => cartesianCometric Q i.1 j.1 * cartesianCometric Q i.2 j.2)
        (fun i => h.inner q (L (b i.1)) (b i.2)) := by
  classical
  let f (i : Fin 4) := ((h.inner q).flip (b i)).comp L
  have hc (i j : Fin 4) := contracted_slots h q b Q hQ (f i).toLinearMap (f j).toLinearMap
  change ∀ i j : Fin 4, ∑ k, h.inner q (L (normalBasis h q k)) (b i) *
      h.inner q (L (normalBasis h q k)) (b j) = _ at hc
  have hp k := physicalFrameContraction h q b Q hQ (L (normalBasis h q k)) (L (normalBasis h q k))
  rw [Finset.sum_congr rfl (fun k _ => hp k)]
  simp only [cartesianContraction, Fintype.sum_prod_type]
  rw [Finset.sum_comm]
  simp_rw [Finset.sum_comm (f := fun k j =>
    cartesianCometric Q _ j * h.inner q (L (normalBasis h q k)) _ * h.inner q (L (normalBasis h q k)) _)]
  simp_rw [mul_assoc, ← Finset.mul_sum, hc, Finset.mul_sum]
  simp only [f, ContinuousLinearMap.coe_coe, ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply]
  conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro l _
  ring

end SmoothPoincare.MasterTwo
