import DifferentialGeometry.Analysis.Elliptic.Euclidean.DivergenceOperator
import DifferentialGeometry.Analysis.Integration.L2.Basic

/-! # The first-order error of a compact divergence-form cutoff

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 01ac1ed919b0. Actual serving model and effort unavailable.
-/
noncomputable section

open DifferentialGeometry.Analysis DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open DeGiorgi Filter Set MeasureTheory
open scoped ContDiff Topology BigOperators InnerProductSpace ENNReal

namespace SmoothPoincare.MasterTwo

variable {d : ℕ} [NeZero d]
local notation "V" => EuclideanSpace ℝ (Fin d)
local notation "eᵢ" => fun i : Fin d => EuclideanSpace.single i (1 : ℝ)

/-- Classical divergence of a matrix times the Euclidean gradient. -/
def scalarDivergence (a : V → Matrix (Fin d) (Fin d) ℝ) (v : V → ℝ) (x : V) : ℝ :=
  ∑ i, fderiv ℝ (fun y => matMulE (a y) (smoothGradField v y) i) x (eᵢ i)

omit [NeZero d] in
/-- Divergence cannot enlarge the support of the test, even for a matrix
specified arbitrarily off its chart. -/
theorem scalarDivergence_eq_zero_of_notMem_tsupport
    (a : V → Matrix (Fin d) (Fin d) ℝ) {v : V → ℝ} {x : V} (hx : x ∉ tsupport v) :
    scalarDivergence a v x = 0 := by
  apply Finset.sum_eq_zero
  intro i _
  have he : (fun y => matMulE (a y) (smoothGradField v y) i) =ᶠ[𝓝 x] fun _ => 0 := by
    filter_upwards [(isClosed_tsupport v).isOpen_compl.mem_nhds hx] with y hy
    simp [matMulE_apply, Matrix.mulVec, dotProduct, smoothGradField,
      fderiv_of_notMem_tsupport ℝ hy]
  rw [he.fderiv_eq, fderiv_const_apply, zero_apply]

theorem scalarDivergence_continuous (B : SmoothEllipticBilinearForm d univ)
    {χ : V → ℝ} (hχ : ContDiff ℝ ∞ χ) : Continuous (scalarDivergence B.a χ) := by
  have hf := contDiffOn_matMulE_smoothGradField (n := (⊤ : ℕ∞)) isOpen_univ
    (fun i j => (B.smooth_a i j).contDiffOn) (by simpa using hχ.contDiffOn)
  apply continuous_finsetSum
  intro i _
  have hfi := (contDiff_piLp_apply (p := 2) (i := i)).comp (contDiffOn_univ.mp hf)
  exact (hfi.continuous_fderiv (by simp)).clm_apply continuous_const

private theorem scalar_divergence_mul (B : SmoothEllipticBilinearForm d univ)
    {χ v : V → ℝ} {x : V} (hχ : ContDiffAt ℝ 2 χ x) (hv : ContDiffAt ℝ 2 v x) :
    scalarDivergence B.a (fun y => χ y * v y) x =
      χ x * scalarDivergence B.a v x + v x * scalarDivergence B.a χ x +
        2 * ∑ i, ∑ j, B.a x i j * (smoothGradField χ x i) * (smoothGradField v x j) := by
  have ha := fun i j => (B.smooth_a i j).differentiable (by simp) x
  unfold scalarDivergence
  rw [divergence_matMulE_smoothGradField_eq_scalarEllipticOperator _ ha (hχ.mul hv),
    divergence_matMulE_smoothGradField_eq_scalarEllipticOperator _ ha hv,
    divergence_matMulE_smoothGradField_eq_scalarEllipticOperator _ ha hχ]
  exact scalarEllipticOperator_mul_of_isSymm _ _ hχ hv
    (Matrix.ext fun i j => B.symm x j i)

/-- On a fixed compact collar the commutator with a cutoff costs only the
value and the first derivative. The constant is chosen before the function. -/
theorem exists_scalar_divergence_cutoff_bound (B : SmoothEllipticBilinearForm d univ)
    {χ : V → ℝ} (hχ : ContDiff ℝ ∞ χ) {K : Set V} (hK : IsCompact K) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ {v : V → ℝ} {x : V}, x ∈ K → ContDiffAt ℝ 2 v x →
      |scalarDivergence B.a (fun y => χ y * v y) x - χ x * scalarDivergence B.a v x| ≤
        C * (‖v x‖ + ‖smoothGradField v x‖) := by
  let a (x : V) := ∑ i, ∑ j, |B.a x i j * smoothGradField χ x i|
  have ha : Continuous a := by
    apply continuous_finsetSum
    intro i _
    apply continuous_finsetSum
    intro j _
    exact ((B.continuous_a i j).mul
      ((hχ.continuous_fderiv (by simp)).clm_apply continuous_const)).abs
  let b (x : V) := |scalarDivergence B.a χ x| + 2 * a x
  have hb : Continuous b := (scalarDivergence_continuous B hχ).abs.add (continuous_const.mul ha)
  obtain ⟨L, hL⟩ := hK.bddAbove_image hb.continuousOn
  refine ⟨max 0 L, le_max_left _ _, ?_⟩
  intro v x hx hv
  have hC : b x ≤ max 0 L := (hL ⟨x, hx, rfl⟩).trans (le_max_right _ _)
  have hna : 0 ≤ a x := by dsimp [a]; positivity
  have hcoeff : |scalarDivergence B.a χ x| ≤ max 0 L := by dsimp [b] at hC; linarith
  have hgrad : 2 * a x ≤ max 0 L := by dsimp [b] at hC; linarith [abs_nonneg (scalarDivergence B.a χ x)]
  have hsum : |∑ i, ∑ j, B.a x i j * smoothGradField χ x i * smoothGradField v x j| ≤
      a x * ‖smoothGradField v x‖ := by
    dsimp only [a]
    rw [Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    rw [abs_mul]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    exact PiLp.norm_apply_le (p := 2) (smoothGradField v x) j
  rw [scalar_divergence_mul B (hχ.of_le (by simp)).contDiffAt hv]
  simp only [add_assoc, add_sub_cancel_left]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), mul_add]
  calc
    _ ≤ ‖v x‖ * (max 0 L) + 2 * (a x * ‖smoothGradField v x‖) :=
      add_le_add (mul_le_mul_of_nonneg_left hcoeff (abs_nonneg _))
        (mul_le_mul_of_nonneg_left hsum (by norm_num))
    _ ≤ _ := by rw [mul_comm ‖v x‖, ← mul_assoc]; gcongr

end SmoothPoincare.MasterTwo
