import SmoothPoincare.MasterTwo.AnnularCutoffInverse
import SmoothPoincare.MasterTwo.AnnularPointwiseFourierBound
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier

/-! # Order-three pointwise embedding in the ordered Cartesian norm

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `8b71c689`, M2F-01-H3. Bounded helper configured GPT-6.2 Sol/ultra.
Actual serving settings unavailable.
-/
noncomputable section

open MeasureTheory
open scoped ContDiff FourierTransform LineDeriv SchwartzMap

namespace SmoothPoincare.MasterTwo

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

private abbrev direction (i : Fin 4) : PoleModel := EuclideanSpace.single i 1

private def schwartzDerivatives (f : 𝓢(PoleModel, ℂ)) : List PoleModel → 𝓢(PoleModel, ℂ)
  | [] => f
  | v :: vs => ∂_{v} (schwartzDerivatives f vs)

private abbrev orderedDirections {k : ℕ} (ds : Fin k → Fin 4) : List PoleModel :=
  List.ofFn fun j => direction (ds j)

private theorem fourier_direction_sq (f : 𝓢(PoleModel, ℂ)) (i : Fin 4) (ξ : PoleModel) :
    ‖(𝓕 (∂_{direction i} f)) ξ‖ ^ 2 =
      (2 * Real.pi) ^ 2 * ξ i ^ 2 * ‖(𝓕 f) ξ‖ ^ 2 := by
  have h : (fun x : PoleModel => inner ℝ x (direction i)).HasTemperateGrowth :=
    ((innerSL ℝ).flip (direction i)).hasTemperateGrowth
  rw [SchwartzMap.fourier_lineDerivOp_eq, smul_apply, SchwartzMap.smulLeftCLM_apply_apply h,
    norm_smul, norm_smul, EuclideanSpace.inner_single_right]
  simp [mul_pow, Real.norm_eq_abs, abs_of_nonneg Real.pi_pos.le]
  ring

private theorem fourier_ordered_sq (f : 𝓢(PoleModel, ℂ)) (k : ℕ) (ξ : PoleModel) :
    (∑ ds : Fin k → Fin 4, ‖(𝓕 (schwartzDerivatives f (orderedDirections ds))) ξ‖ ^ 2) =
      ((2 * Real.pi) ^ 2 * ‖ξ‖ ^ 2) ^ k * ‖(𝓕 f) ξ‖ ^ 2 := by
  induction k with
  | zero => simp [orderedDirections, schwartzDerivatives, List.ofFn_zero]
  | succ k ih =>
    have hcons (i : Fin 4) (ds : Fin k → Fin 4) :
        orderedDirections (Fin.cons i ds) = direction i :: orderedDirections ds := by
      rw [orderedDirections, List.ofFn_succ]
      rfl
    rw [← (Fin.consEquiv (fun _ : Fin (k + 1) => Fin 4)).sum_comp, Fintype.sum_prod_type]
    change (∑ i : Fin 4, ∑ ds : Fin k → Fin 4,
      ‖(𝓕 (schwartzDerivatives f (orderedDirections (Fin.cons i ds)))) ξ‖ ^ 2) = _
    simp_rw [hcons, schwartzDerivatives, fourier_direction_sq, ← Finset.mul_sum, ih]
    let a := (2 * Real.pi) ^ 2 * ‖ξ‖ ^ 2
    calc
      _ = ∑ i : Fin 4, ξ i ^ 2 * ((2 * Real.pi) ^ 2 * (a ^ k * ‖(𝓕 f) ξ‖ ^ 2)) := by
        apply Finset.sum_congr rfl
        intro i _
        dsimp only [a]
        ring
      _ = _ := by
        rw [← Finset.sum_mul, ← EuclideanSpace.real_norm_sq_eq, pow_succ]
        dsimp only [a]
        ring

private theorem schwartz_sq_integrable (f : 𝓢(PoleModel, ℂ)) :
    Integrable (fun ξ => ‖f ξ‖ ^ 2) (volume : Measure PoleModel) :=
  (memLp_two_iff_integrable_sq_norm f.continuous.aestronglyMeasurable).mp (f.memLp 2)

private theorem weighted_le_fourier_sum (f : 𝓢(PoleModel, ℂ)) (ξ : PoleModel) :
    (1 + ‖ξ‖ ^ 2) ^ 3 * ‖(𝓕 f) ξ‖ ^ 2 ≤
      3 * ∑ k ∈ Finset.range 4, ∑ ds : Fin k → Fin 4,
        ‖(𝓕 (schwartzDerivatives f (orderedDirections ds))) ξ‖ ^ 2 := by
  let a := (2 * Real.pi) ^ 2 * ‖ξ‖ ^ 2
  have hπ : 1 ≤ (2 * Real.pi) ^ 2 := by nlinarith [Real.pi_gt_three]
  have ha : ‖ξ‖ ^ 2 ≤ a := by
    simpa only [one_mul] using mul_le_mul_of_nonneg_right hπ (sq_nonneg ‖ξ‖)
  simp_rw [fourier_ordered_sq, ← Finset.sum_mul]
  change (1 + ‖ξ‖ ^ 2) ^ 3 * ‖(𝓕 f) ξ‖ ^ 2 ≤
    3 * ((∑ k ∈ Finset.range 4, a ^ k) * ‖(𝓕 f) ξ‖ ^ 2)
  rw [← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
  calc
    _ ≤ (1 + a) ^ 3 := pow_le_pow_left₀ (by positivity) (add_le_add_right ha 1) 3
    _ ≤ _ := by
      norm_num [Finset.sum_range_succ]
      nlinarith [sq_nonneg a, pow_nonneg (show 0 ≤ a by positivity) 3]

private def spectralEnergy (f : 𝓢(PoleModel, ℂ)) (k : ℕ) (ξ : PoleModel) : ℝ :=
  ∑ ds : Fin k → Fin 4, ‖(𝓕 (schwartzDerivatives f (orderedDirections ds))) ξ‖ ^ 2

private def physicalEnergy (f : 𝓢(PoleModel, ℂ)) (k : ℕ) : ℝ :=
  ∑ ds : Fin k → Fin 4, ∫ x : PoleModel, ‖schwartzDerivatives f (orderedDirections ds) x‖ ^ 2

private theorem spectralEnergy_integrable (f : 𝓢(PoleModel, ℂ)) (k : ℕ) :
    Integrable (spectralEnergy f k) (volume : Measure PoleModel) :=
  integrable_finsetSum _ fun ds _ => schwartz_sq_integrable
    (𝓕 (schwartzDerivatives f (orderedDirections ds)))

private theorem spectralEnergy_integral (f : 𝓢(PoleModel, ℂ)) (k : ℕ) :
    ∫ ξ : PoleModel, spectralEnergy f k ξ = physicalEnergy f k := by
  unfold spectralEnergy physicalEnergy
  rw [integral_finsetSum _ (fun ds _ => schwartz_sq_integrable
    (𝓕 (schwartzDerivatives f (orderedDirections ds))))]
  simp_rw [SchwartzMap.integral_norm_sq_fourier]

private theorem weighted_fourier_le_schwartz_energy (f : 𝓢(PoleModel, ℂ)) :
    (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ 3 * ‖(𝓕 f) ξ‖ ^ 2) ≤
      3 * ∑ k ∈ Finset.range 4, physicalEnergy f k := by
  have hsum : Integrable (fun ξ : PoleModel => ∑ k ∈ Finset.range 4, spectralEnergy f k ξ)
      (volume : Measure PoleModel) := integrable_finsetSum _ fun k _ => spectralEnergy_integrable f k
  calc
    _ ≤ ∫ ξ : PoleModel, 3 * ∑ k ∈ Finset.range 4, spectralEnergy f k ξ :=
      integral_mono (annular_weighted_fourier_integrable f) (hsum.const_mul 3)
        (weighted_le_fourier_sum f)
    _ = _ := by
      rw [integral_const_mul, integral_finsetSum _ (fun k _ => spectralEnergy_integrable f k)]
      simp_rw [spectralEnergy_integral]

private theorem coefficientDerivatives_smooth {f : PoleModel → ℝ} (hf : ContDiff ℝ ∞ f)
    (vs : List PoleModel) : ContDiff ℝ ∞ (coefficientDerivatives f vs) := by
  induction vs with
  | nil => exact hf
  | cons v _ ih => exact (ih.fderiv_right (by simp)).clm_apply contDiff_const

private theorem componentSmooth {w : AnnularColumn} (hw : ContDiff ℝ ∞ w) (i : Fin 4) :
    ContDiff ℝ ∞ (fun x => w x i) := (contDiff_apply ℝ ℝ i).comp hw

private theorem componentCompact {w : AnnularColumn} (hw : HasCompactSupport w) (i : Fin 4) :
    HasCompactSupport (fun x => w x i) := hw.comp_left (g := fun v : Fin 4 → ℝ => v i) rfl

private def componentSchwartz {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) (i : Fin 4) : 𝓢(PoleModel, ℂ) :=
  ((componentCompact hc i).comp_left (g := Complex.ofReal) Complex.ofReal_zero).toSchwartzMap
    (Complex.ofRealCLM.contDiff.comp (componentSmooth hw i))

private theorem schwartzDerivatives_ofReal {f : PoleModel → ℝ} (hf : ContDiff ℝ ∞ f)
    (F : 𝓢(PoleModel, ℂ)) (hF : ∀ x, F x = (f x : ℂ)) (vs : List PoleModel) :
    ∀ x, schwartzDerivatives F vs x = (coefficientDerivatives f vs x : ℂ) := by
  induction vs with
  | nil => exact hF
  | cons v vs ih =>
    intro x
    rw [schwartzDerivatives, SchwartzMap.lineDerivOp_apply_eq_fderiv, funext ih,
      coefficientDerivatives]
    exact DFunLike.congr_fun (Complex.ofRealCLM.hasFDerivAt.comp x
      ((coefficientDerivatives_smooth hf vs).differentiable (by simp) x).hasFDerivAt).fderiv v

private theorem component_sq_integrable {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) (vs : List PoleModel) (i : Fin 4) :
    Integrable (fun x => coefficientDerivatives (fun y => w y i) vs x ^ 2)
      (volume : Measure PoleModel) := by
  have h := schwartz_sq_integrable (schwartzDerivatives (componentSchwartz hw hc i) vs)
  simpa only [schwartzDerivatives_ofReal (componentSmooth hw i) (componentSchwartz hw hc i)
    (fun _ => rfl), Complex.norm_real, Real.norm_eq_abs, sq_abs] using h

private theorem column_sq_integrable {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) (vs : List PoleModel) :
    Integrable (fun x => cartesianEnergy (fun i => coefficientDerivatives (fun y => w y i) vs x))
      (volume : Measure PoleModel) :=
  integrable_finsetSum _ fun i _ => component_sq_integrable hw hc vs i

private def orderedColumnEnergy (w : AnnularColumn) (k : ℕ) : ℝ :=
  ∑ ds : Fin k → Fin 4, ∫ x : PoleModel,
    cartesianEnergy (fun i => coefficientDerivatives (fun y => w y i) (orderedDirections ds) x)

private theorem orderedColumnEnergy_nonneg (w : AnnularColumn) (k : ℕ) :
    0 ≤ orderedColumnEnergy w k :=
  Finset.sum_nonneg fun _ _ => integral_nonneg fun _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

private theorem annularSobolevNorm_sq_eq_orderedColumnEnergy (w : AnnularColumn) (n : ℕ) :
    annularSobolevNorm n Set.univ w ^ 2 = ∑ k ∈ Finset.range (n + 1), orderedColumnEnergy w k := by
  have hzero : orderedColumnEnergy w 0 = ∫ x : PoleModel, cartesianEnergy (w x) := by
    simp [orderedColumnEnergy, orderedDirections, List.ofFn_zero, coefficientDerivatives]
  rw [annularSobolevNorm, Finset.sum_range_succ', hzero, add_comm]
  simp only [Measure.restrict_univ, ← hzero]
  exact Real.sq_sqrt (add_nonneg (Finset.sum_nonneg fun _ _ => orderedColumnEnergy_nonneg w _)
    (orderedColumnEnergy_nonneg w 0))

private theorem weighted_fourier_le_columnEnergy {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) (i : Fin 4) :
    (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ 3 * ‖(𝓕 (componentSchwartz hw hc i)) ξ‖ ^ 2) ≤
      3 * annularSobolevNorm 3 Set.univ w ^ 2 := by
  apply (weighted_fourier_le_schwartz_energy (componentSchwartz hw hc i)).trans
  rw [annularSobolevNorm_sq_eq_orderedColumnEnergy]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply Finset.sum_le_sum
  intro k _
  unfold physicalEnergy orderedColumnEnergy
  apply Finset.sum_le_sum
  intro ds _
  simp only [schwartzDerivatives_ofReal (componentSmooth hw i) (componentSchwartz hw hc i)
    (fun _ => rfl), Complex.norm_real, Real.norm_eq_abs, sq_abs]
  apply integral_mono (component_sq_integrable hw hc _ i) (column_sq_integrable hw hc _)
  intro x
  exact Finset.single_le_sum (fun j _ => sq_nonneg (coefficientDerivatives (fun y => w y j)
    (orderedDirections ds) x)) (Finset.mem_univ i)

/-- One uniform constant for pointwise evaluation in the order-three column norm. -/
def annularPointwiseConstant : ℝ :=
  2 * (Real.sqrt (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ (-(3 : ℝ))) * Real.sqrt 3)

/-- The ordered order-three norm controls evaluation at every point of the model. -/
theorem annularPointwiseEstimate {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) (y : PoleModel) :
    Real.sqrt (cartesianEnergy (w y)) ≤ annularPointwiseConstant * annularSobolevNorm 3 Set.univ w := by
  let K := Real.sqrt (∫ ξ : PoleModel, (1 + ‖ξ‖ ^ 2) ^ (-(3 : ℝ)))
  let N := annularSobolevNorm 3 Set.univ w
  have hN : 0 ≤ N := Real.sqrt_nonneg _
  have hK : 0 ≤ K := Real.sqrt_nonneg _
  have hcomponent (i : Fin 4) : |w y i| ≤ K * (Real.sqrt 3 * N) := by
    have h := annularPointwise_le_weightedFourier (componentSchwartz hw hc i) y
    have hvalue : componentSchwartz hw hc i y = (w y i : ℂ) := rfl
    rw [hvalue, Complex.norm_real, Real.norm_eq_abs] at h
    have hcompare := mul_le_mul_of_nonneg_left
      (Real.sqrt_le_sqrt (weighted_fourier_le_columnEnergy hw hc i)) hK
    rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 3), Real.sqrt_sq hN] at hcompare
    exact h.trans hcompare
  have henergy : cartesianEnergy (w y) ≤ 4 * (K * (Real.sqrt 3 * N)) ^ 2 := by
    calc
      _ ≤ ∑ _i : Fin 4, (K * (Real.sqrt 3 * N)) ^ 2 := by
        apply Finset.sum_le_sum
        intro i _
        simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (hcomponent i) 2
      _ = _ := by simp
  refine (Real.sqrt_le_sqrt henergy).trans_eq ?_
  rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 4),
    Real.sqrt_sq (mul_nonneg hK (mul_nonneg (Real.sqrt_nonneg _) hN)),
    show Real.sqrt (4 : ℝ) = 2 by norm_num]
  change 2 * (K * (Real.sqrt 3 * N)) = (2 * (K * Real.sqrt 3)) * N
  ring

/-- Uniform pointwise control in the original order-three Cartesian norm. -/
def markedAnnularEmbeddingInput : MarkedAnnularEmbeddingInput where
  embedConstant := annularPointwiseConstant
  embedNonneg := by unfold annularPointwiseConstant; positivity
  innerEmbedding := fun _ hw hc _ y _ => annularPointwiseEstimate hw hc y

end SmoothPoincare.MasterTwo
