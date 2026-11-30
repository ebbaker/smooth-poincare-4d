import SmoothPoincare.MasterTwo.CompactHodgeTemperedFlux
import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram
import DifferentialGeometry.Analysis.Sobolev.Euclidean.WeakDerivative.ClassicalDivergence
import Mathlib.Data.Fin.Tuple.Sort

/-! # Classical divergence of the smooth compact Hodge chart rows

M2F-01 for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The original measured rows and the smooth representatives are related in the same chart volume.
-/

noncomputable section

open DifferentialGeometry Filter MeasureTheory Metric Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {z : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M z}

local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "Pairing" => (PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))
local notation "eᵢ" => (EuclideanSpace.basisFun (Fin 4) ℝ)
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

/-- Smooth representatives of a fixed measured column satisfy the classical divergence
identity at every point of the smaller chart ball, including the chart center. -/
theorem CompactHodgeChartTests.smooth_column_divergence
    {R r : ℝ} {A : M → Pairing} {F : M → PoleTwoForm}
    (ht : CompactHodgeChartTests g C R A F) (hrR : r ≤ R) (j : Fin 4)
    {k : Fin 4 → PoleModel → ℝ}
    (hk : ∀ i, ContDiff ℝ ∞ (k i))
    (hEq : ∀ i, k i =ᵐ[volume.restrict (ball (0 : PoleModel) r)]
      (fun x => compactHodgeFlux g C A F x (cᵢ i) (cᵢ j))) :
    ∀ x ∈ ball (0 : PoleModel) r, (∑ i : Fin 4, fderiv ℝ (k i) x (eᵢ i)) = 0 := by
  let L (x : PoleModel) : PoleModel := WithLp.toLp 2 (fun i => k i x)
  have hrows : ∀ᵐ x ∂(volume.restrict (ball (0 : PoleModel) r)), ∀ i,
      k i x = compactHodgeFlux g C A F x (cᵢ i) (cᵢ j) := eventually_all.mpr hEq
  have hsub : ball (0 : PoleModel) r ⊆ ball 0 R := ball_subset_ball hrR
  have hWeak : DeGiorgi.HasWeakDiv 0 L (ball (0 : PoleModel) r) := by
    intro ψ hψ _ hψs
    have hzLarge : (∫ x in ball (0 : PoleModel) R,
        compactHodgeFlux g C A F x (fderiv ℝ ψ x) (cᵢ j)) = 0 :=
      ht.2 ψ hψ (hψs.trans hsub) (cᵢ j)
    have hrestrict : (∫ x in ball (0 : PoleModel) R,
        compactHodgeFlux g C A F x (fderiv ℝ ψ x) (cᵢ j)) =
          ∫ x in ball (0 : PoleModel) r, compactHodgeFlux g C A F x (fderiv ℝ ψ x) (cᵢ j) := by
      apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_ball hsub
      intro x hx
      rw [fderiv_of_notMem_tsupport ℝ (fun hs => hx.2 (hψs hs))]
      simpa only [zero_smul, zero_mul] using
        (compactHodgeFlux_smul_left (g := g) (C := C) A F x 0 (0 : Cov) (cᵢ j))
    have hReplace : (∫ x in ball (0 : PoleModel) r, ∑ i : Fin 4,
        L x i * (fderiv ℝ ψ x) (EuclideanSpace.single i 1)) =
          ∫ x in ball (0 : PoleModel) r, compactHodgeFlux g C A F x (fderiv ℝ ψ x) (cᵢ j) := by
      apply integral_congr_ae
      filter_upwards [hrows] with x hx
      have hExpand := compactHodgeFlux_sum_columns (g := g) (C := C) A F (fun _ => 1)
        x (fderiv ℝ ψ x) (cᵢ j)
      simp only [compactHodgeLocalizedColumn, one_mul, Complex.ofReal_re,
        EuclideanSpace.basisFun_apply] at hExpand
      rw [hExpand]
      apply Finset.sum_congr rfl
      intro i _
      change k i x * _ = _
      rw [hx i, mul_comm]
    rw [hReplace, ← hrestrict, hzLarge]
    simp
  have hL (i : Fin 4) : ContDiffOn ℝ 1 (fun x => L x i) (ball (0 : PoleModel) r) :=
    ((hk i).of_le (by simp : (1 : WithTop ℕ∞) ≤ ∞)).contDiffOn
  intro x hx
  simpa only [L, EuclideanSpace.basisFun_apply, Pi.zero_apply] using
    ((hWeak.eqOn_sum_fderiv isOpen_ball continuousOn_const hL) hx).symm

private theorem threeForm_eq_zero_of_ordered_basis
    (α : PoleModel [⋀^Fin 3]→L[ℝ] ℝ)
    (h012 : α ![eᵢ 0, eᵢ 1, eᵢ 2] = 0)
    (h013 : α ![eᵢ 0, eᵢ 1, eᵢ 3] = 0)
    (h023 : α ![eᵢ 0, eᵢ 2, eᵢ 3] = 0)
    (h123 : α ![eᵢ 1, eᵢ 2, eᵢ 3] = 0) : α = 0 := by
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  apply (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.ext_alternating
  intro v hv
  change α (fun i => eᵢ (v i)) = 0
  let σ := Tuple.sort v
  let w := v ∘ σ
  have hm : StrictMono w := (Tuple.monotone_sort v).strictMono_of_injective
    (hv.comp σ.injective)
  have horder : ∀ i j k : Fin 4, i < j → j < k →
      (i = 0 ∧ j = 1 ∧ k = 2) ∨ (i = 0 ∧ j = 1 ∧ k = 3) ∨
      (i = 0 ∧ j = 2 ∧ k = 3) ∨ (i = 1 ∧ j = 2 ∧ k = 3) := by decide
  have hvectors (i j k : Fin 4) (hi : w 0 = i) (hj : w 1 = j) (hk : w 2 = k) :
      (fun t => eᵢ (w t)) = ![eᵢ i, eᵢ j, eᵢ k] := by
    funext t
    fin_cases t
    · exact congrArg eᵢ hi
    · exact congrArg eᵢ hj
    · exact congrArg eᵢ hk
  have hsorted : α (fun i => eᵢ (w i)) = 0 := by
    rcases horder (w 0) (w 1) (w 2) (hm (by decide : (0 : Fin 3) < 1))
      (hm (by decide : (1 : Fin 3) < 2)) with ⟨hi, hj, hk⟩ | ⟨hi, hj, hk⟩ | ⟨hi, hj, hk⟩ | ⟨hi, hj, hk⟩
    · rw [hvectors _ _ _ hi hj hk, h012]
    · rw [hvectors _ _ _ hi hj hk, h013]
    · rw [hvectors _ _ _ hi hj hk, h023]
    · rw [hvectors _ _ _ hi hj hk, h123]
  have hperm := α.toAlternatingMap.map_perm (fun i => eᵢ (w i)) σ.symm
  change α ((fun i => eᵢ (w i)) ∘ σ.symm) =
    Equiv.Perm.sign σ.symm • α (fun i => eᵢ (w i)) at hperm
  have heq : (fun i => eᵢ (w i)) ∘ σ.symm = fun i => eᵢ (v i) := by
    funext i
    change eᵢ (v (σ (σ.symm i))) = eᵢ (v i)
    rw [σ.apply_symm_apply]
  rw [heq, hsorted, smul_zero] at hperm
  exact hperm

private theorem extDeriv_apply_three_vectors
    {form : PoleModel → PoleTwoForm} {x : PoleModel} (hform : DifferentiableAt ℝ form x)
    (u v w : PoleModel) :
    extDeriv form x ![u, v, w] =
      fderiv ℝ (fun y => form y ![v, w]) x u -
      fderiv ℝ (fun y => form y ![u, w]) x v +
      fderiv ℝ (fun y => form y ![u, v]) x w := by
  have h0 : (0 : Fin 3).removeNth ![u, v, w] = ![v, w] := by
    ext i
    fin_cases i <;> rfl
  have h1 : (1 : Fin 3).removeNth ![u, v, w] = ![u, w] := by
    ext i
    fin_cases i <;> rfl
  have h2 : (2 : Fin 3).removeNth ![u, v, w] = ![u, v] := by
    ext i
    fin_cases i <;> rfl
  rw [extDeriv_apply hform, Fin.sum_univ_three, h0, h1, h2]
  norm_num [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, sub_eq_add_neg]

/-- The Euclidean exterior derivative of a two-form with the complementary signed
coefficients of a smooth skew flux array vanishes wherever all four columns have
zero divergence. The coefficient order is the standard orientation (0,1,2,3). -/
theorem compactHodge_extDeriv_eq_zero_of_complementary
    {U : Set PoleModel} (hU : IsOpen U) {form : PoleModel → PoleTwoForm} (hform : DifferentiableOn ℝ form U)
    {k : Fin 4 → Fin 4 → PoleModel → ℝ}
    (hskew : ∀ i j, EqOn (k i j) (fun y => -k j i y) U)
    (hDiv : ∀ j, ∀ x ∈ U, (∑ i : Fin 4, fderiv ℝ (k i j) x (eᵢ i)) = 0)
    (h01 : EqOn (fun y => form y ![eᵢ 0, eᵢ 1]) (k 2 3) U)
    (h02 : EqOn (fun y => form y ![eᵢ 0, eᵢ 2]) (fun y => -k 1 3 y) U)
    (h03 : EqOn (fun y => form y ![eᵢ 0, eᵢ 3]) (k 1 2) U)
    (h12 : EqOn (fun y => form y ![eᵢ 1, eᵢ 2]) (k 0 3) U)
    (h13 : EqOn (fun y => form y ![eᵢ 1, eᵢ 3]) (fun y => -k 0 2 y) U)
    (h23 : EqOn (fun y => form y ![eᵢ 2, eᵢ 3]) (k 0 1) U) :
    ∀ x ∈ U, extDeriv form x = 0 := by
  intro x hx
  have hNhd := hU.mem_nhds hx
  have hformAt := (hform x hx).differentiableAt hNhd
  have hfd {a b : PoleModel → ℝ} (heq : EqOn a b U) : fderiv ℝ a x = fderiv ℝ b x := by
    have he : a =ᶠ[𝓝 x] b := by filter_upwards [hNhd] with y hy using heq hy
    exact he.fderiv_eq
  have hn (i j : Fin 4) : fderiv ℝ (fun y => -k i j y) x = -fderiv ℝ (k i j) x := fderiv_neg
  have hS (i j : Fin 4) (v : PoleModel) :
      fderiv ℝ (k i j) x v = -fderiv ℝ (k j i) x v := by
    rw [hfd (hskew i j), hn, neg_apply]
  have hdiag (i : Fin 4) : fderiv ℝ (k i i) x (eᵢ i) = 0 := by
    linarith [hS i i (eᵢ i)]
  apply threeForm_eq_zero_of_ordered_basis
  · rw [extDeriv_apply_three_vectors hformAt, hfd h12, hfd h02, hfd h01, hn, neg_apply]
    have hh := hDiv 3 x hx
    rw [Fin.sum_univ_four, hdiag 3] at hh
    linarith only [hh]
  · rw [extDeriv_apply_three_vectors hformAt, hfd h13, hfd h03, hfd h01, hn, neg_apply]
    have hh := hDiv 2 x hx
    rw [Fin.sum_univ_four, hdiag 2, hS 3 2 (eᵢ 3)] at hh
    linarith only [hh]
  · rw [extDeriv_apply_three_vectors hformAt, hfd h23, hfd h03, hfd h02, hn, neg_apply]
    have hh := hDiv 1 x hx
    rw [Fin.sum_univ_four, hdiag 1, hS 2 1 (eᵢ 2), hS 3 1 (eᵢ 3)] at hh
    linarith only [hh]
  · rw [extDeriv_apply_three_vectors hformAt, hfd h23, hfd h13, hfd h12, hn, neg_apply]
    have hh := hDiv 0 x hx
    rw [Fin.sum_univ_four, hdiag 0, hS 1 0 (eᵢ 1), hS 2 0 (eᵢ 2), hS 3 0 (eᵢ 3)] at hh
    linarith only [hh]

/-- The two-form with complementary signed coefficients of a Cartesian flux array. -/
def compactHodgeComplementaryForm
    (k : Fin 4 → Fin 4 → PoleModel → ℝ) (x : PoleModel) : PoleTwoForm :=
  flatCoordinateFormEquiv.symm (flatCoordinateStar
    (fun a => k (increasingPair a 0) (increasingPair a 1) x))

/-- Smooth rows give a smooth actual Euclidean form under the complementary coefficient map. -/
theorem compactHodgeComplementaryForm_contDiff
    {k : Fin 4 → Fin 4 → PoleModel → ℝ} (hk : ∀ i j, ContDiff ℝ ∞ (k i j)) :
    ContDiff ℝ ∞ (compactHodgeComplementaryForm k) := by
  have h : ContDiff ℝ ∞ (fun x : PoleModel => fun a : Fin 6 =>
      k (increasingPair a 0) (increasingPair a 1) x) :=
    contDiff_pi.mpr fun a => hk (increasingPair a 0) (increasingPair a 1)
  exact flatCoordinateFormEquiv.symm.toContinuousLinearMap.contDiff.comp
    (flatCoordinateStar.toContinuousLinearMap.contDiff.comp h)

private theorem compactHodgeComplementaryForm_eval
    (k : Fin 4 → Fin 4 → PoleModel → ℝ) (x : PoleModel) (a : Fin 6) :
    compactHodgeComplementaryForm k x ![eᵢ (increasingPair a 0), eᵢ (increasingPair a 1)] =
      flatCoordinateStar (fun b => k (increasingPair b 0) (increasingPair b 1) x) a := by
  have h := congrFun (flatCoordinateFormEquiv.apply_symm_apply
    (flatCoordinateStar (fun b => k (increasingPair b 0) (increasingPair b 1) x))) a
  rw [flatCoordinateFormEquiv_apply] at h
  change compactHodgeComplementaryForm k x (fun j => eᵢ (increasingPair a j)) = _ at h
  have hv : (fun j => eᵢ (increasingPair a j)) =
      ![eᵢ (increasingPair a 0), eᵢ (increasingPair a 1)] := by
    funext j
    fin_cases j <;> rfl
  rwa [hv] at h

/-- The smooth complementary form is closed on the open set of skewness and zero divergence. -/
theorem compactHodgeComplementaryForm_extDeriv_eq_zero
    {U : Set PoleModel} (hU : IsOpen U)
    {k : Fin 4 → Fin 4 → PoleModel → ℝ} (hk : ∀ i j, ContDiff ℝ ∞ (k i j))
    (hskew : ∀ i j, EqOn (k i j) (fun y => -k j i y) U)
    (hDiv : ∀ j, ∀ x ∈ U, (∑ i : Fin 4, fderiv ℝ (k i j) x (eᵢ i)) = 0) :
    ∀ x ∈ U, extDeriv (compactHodgeComplementaryForm k) x = 0 := by
  apply compactHodge_extDeriv_eq_zero_of_complementary hU
    ((compactHodgeComplementaryForm_contDiff hk).differentiable (by simp)).differentiableOn hskew hDiv
  · intro x _
    exact compactHodgeComplementaryForm_eval k x 0
  · intro x _
    exact compactHodgeComplementaryForm_eval k x 1
  · intro x _
    exact compactHodgeComplementaryForm_eval k x 2
  · intro x _
    exact compactHodgeComplementaryForm_eval k x 3
  · intro x _
    exact compactHodgeComplementaryForm_eval k x 4
  · intro x _
    exact compactHodgeComplementaryForm_eval k x 5

end SmoothPoincare.MasterTwo
