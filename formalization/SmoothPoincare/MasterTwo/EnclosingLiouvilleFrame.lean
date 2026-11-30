import SmoothPoincare.MasterTwo.CovariantHodge
import DifferentialGeometry.Tensor.Alternating.Curry

/-! # Liouville transversality in an outward frame
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19bfafd8acd4351a652b9194feb419c966d. Actual serving settings unavailable. -/

noncomputable section

open Module ContinuousAlternatingMap
open scoped BigOperators

namespace SmoothPoincare.MasterTwo

/-- The Pfaffian of the two-form in the ordered frame `(n,Q,u,v)`. -/
def enclosingFramePfaffian (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) : ℝ :=
  Ω ![b 0, b 1] * Ω ![b 2, b 3] - Ω ![b 0, b 2] * Ω ![b 1, b 3] +
    Ω ![b 0, b 3] * Ω ![b 1, b 2]

private theorem enclosingFrame_normalPair_pos (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel)
    (hpf : 0 < enclosingFramePfaffian Ω b) (huv : 0 < Ω ![b 2, b 3])
    (hQu : Ω ![b 1, b 2] = 0) (hQv : Ω ![b 1, b 3] = 0) : 0 < Ω ![b 0, b 1] := by
  simp only [enclosingFramePfaffian, hQu, hQv, mul_zero, sub_zero, add_zero] at hpf
  exact pos_of_mul_pos_left hpf huv.le

private theorem enclosureTwoForm_swap (Ω : PoleTwoForm) (u v : PoleModel) :
    Ω ![v, u] = -Ω ![u, v] := by
  simpa using Ω.toAlternatingMap.map_swap (v := ![u, v]) (i := (0 : Fin 2)) (j := 1)
    (by decide)

private theorem sum_perm_fin_succ {n : ℕ} (f : Equiv.Perm (Fin (n + 1)) → ℝ) :
    (∑ p, f p) = ∑ i, ∑ p : Equiv.Perm (Fin n), f (Equiv.Perm.decomposeFin.symm (i, p)) := by
  have h := Fintype.sum_equiv (Equiv.Perm.decomposeFin : Equiv.Perm (Fin (n + 1)) ≃
    Fin (n + 1) × Equiv.Perm (Fin n)) f (fun a => f (Equiv.Perm.decomposeFin.symm a))
    (fun p => (congrArg f (Equiv.Perm.decomposeFin.symm_apply_apply p)).symm)
  rwa [Fintype.sum_prod_type] at h

/-- The square of the actual continuous alternating form evaluates to twice
its Pfaffian in the ordered frame. -/
theorem enclosingFrame_wedge_square (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) :
    (Ω ∧[ℝ] Ω) b = 2 * enclosingFramePfaffian Ω b := by
  have hn := factorial_nsmul_wedge_product_eq_alternatization Ω Ω (ContinuousLinearMap.mul ℝ ℝ)
    (b : Fin 4 → PoleModel)
  rw [MultilinearMap.alternatization_apply] at hn
  simp only [MultilinearMap.domDomCongr_apply] at hn
  have ht (σ : Equiv.Perm (Fin 4)) :
      (tensorProductMap Ω Ω (ContinuousLinearMap.mul ℝ ℝ)).toMultilinearMap
        (fun i => b (σ i)) = Ω ![b (σ 0), b (σ (Fin.succ 0))] *
          Ω ![b (σ (Fin.succ (Fin.succ 0))), b (σ (Fin.succ (Fin.succ (Fin.succ 0))))] := by
    change tensorProductMap Ω Ω (ContinuousLinearMap.mul ℝ ℝ) (fun i => b (σ i)) = _
    have hleft : ((fun i => b (σ i)) ∘ Fin.castAdd 2 : Fin 2 → PoleModel) =
        ![b (σ 0), b (σ (Fin.succ 0))] := by
      funext i
      fin_cases i <;> rfl
    have hright : ((fun i => b (σ i)) ∘ Fin.natAdd 2 : Fin 2 → PoleModel) =
        ![b (σ (Fin.succ (Fin.succ 0))), b (σ (Fin.succ (Fin.succ (Fin.succ 0))))] := by
      funext i
      fin_cases i <;> rfl
    rw [tensorProductMap_apply, hleft, hright]
    rfl
  simp_rw [ht] at hn
  -- Decompose the signed sum into the four, three and two choices of successive images.
  rw [sum_perm_fin_succ (n := 3)] at hn
  simp_rw [sum_perm_fin_succ (n := 2), sum_perm_fin_succ (n := 1)] at hn
  have hbase (p : Equiv.Perm (Fin 1)) : p = 1 := Subsingleton.elim _ _
  simp only [hbase, Finset.sum_const, Finset.card_univ, Fintype.card_perm,
    Fintype.card_fin, Nat.factorial_one, one_nsmul] at hn
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero,
    Equiv.Perm.decomposeFin.symm_sign, Equiv.Perm.decomposeFin_symm_apply_zero,
    Equiv.Perm.decomposeFin_symm_apply_succ] at hn
  norm_num [Equiv.swap_apply_def] at hn
  simp only [enclosureTwoForm_swap Ω (b 0) (b 1), enclosureTwoForm_swap Ω (b 0) (b 2),
    enclosureTwoForm_swap Ω (b 0) (b 3), enclosureTwoForm_swap Ω (b 1) (b 2),
    enclosureTwoForm_swap Ω (b 1) (b 3), enclosureTwoForm_swap Ω (b 2) (b 3)] at hn
  unfold enclosingFramePfaffian
  linarith only [hn]

/-- Positive Pfaffian means positive evaluation of the actual wedge square in this frame. -/
theorem enclosingFramePfaffian_pos_iff_wedge_square
    (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) :
    0 < enclosingFramePfaffian Ω b ↔ 0 < (Ω ∧[ℝ] Ω) b := by
  rw [enclosingFrame_wedge_square]
  exact (mul_pos_iff_of_pos_left (by norm_num : (0 : ℝ) < 2)).symm

private theorem enclosureTwoForm_diagonal (Ω : PoleTwoForm) (v : PoleModel) :
    Ω ![v, v] = 0 :=
  Ω.map_eq_zero_of_eq _ (i := (0 : Fin 2)) (j := 1) rfl (by decide)

private def enclosureTwoForm_evaluate (Ω : PoleTwoForm) (v : PoleModel) :
    PoleModel →ₗ[ℝ] ℝ where
  toFun x := Ω.curryLeft x ![v]
  map_add' x y := by rw [map_add]; rfl
  map_smul' a x := by rw [map_smul]; rfl

@[simp] private theorem enclosureTwoForm_evaluate_apply (Ω : PoleTwoForm) (u v : PoleModel) :
    enclosureTwoForm_evaluate Ω v u = Ω ![u, v] := rfl

private theorem enclosingFrame_contract (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel)
    (hQu : Ω ![b 1, b 2] = 0) (hQv : Ω ![b 1, b 3] = 0) (L : PoleModel) :
    Ω ![L, b 1] = Ω ![b 0, b 1] * b.repr L 0 := by
  have hu : Ω ![b 2, b 1] = 0 := by rw [enclosureTwoForm_swap, hQu, neg_zero]
  have hv : Ω ![b 3, b 1] = 0 := by rw [enclosureTwoForm_swap, hQv, neg_zero]
  have hmap : enclosureTwoForm_evaluate Ω (b 1) = Ω ![b 0, b 1] • b.coord 0 := by
    apply b.ext
    intro i
    fin_cases i <;> simp [enclosureTwoForm_diagonal, hu, hv]
  exact DFunLike.congr_fun hmap L

private theorem enclosingFrame_definingCovector (b : Basis (Fin 4) ℝ PoleModel)
    (η : PoleCovector) (hηQ : η (b 1) = 0) (hηu : η (b 2) = 0) (hηv : η (b 3) = 0)
    (L : PoleModel) : η L = η (b 0) * b.repr L 0 := by
  have hmap : η = η (b 0) • b.coord 0 := by
    apply b.ext
    intro i
    fin_cases i <;> simp [hηQ, hηu, hηv]
  exact DFunLike.congr_fun hmap L

/-- In the positive outward frame, primitive positivity on the characteristic vector
is equivalent to positivity of the Liouville vector's first coordinate. -/
theorem enclosingLiouville_firstCoordinate_pos_iff
    (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) (α : PoleCovector) (L : PoleModel)
    (hpf : 0 < enclosingFramePfaffian Ω b) (huv : 0 < Ω ![b 2, b 3])
    (hQu : Ω ![b 1, b 2] = 0) (hQv : Ω ![b 1, b 3] = 0)
    (hL : Ω ![L, b 1] = α (b 1)) :
    0 < α (b 1) ↔ 0 < b.repr L 0 := by
  rw [← hL, enclosingFrame_contract Ω b hQu hQv L]
  exact mul_pos_iff_of_pos_left (enclosingFrame_normalPair_pos Ω b hpf huv hQu hQv)

/-- The primitive on the characteristic vector and the outward covector on the
Liouville vector have matching positive, negative and zero signs. -/
theorem enclosingLiouville_definingCovector_sign
    (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) (η α : PoleCovector) (L : PoleModel)
    (hpf : 0 < enclosingFramePfaffian Ω b) (huv : 0 < Ω ![b 2, b 3])
    (hQu : Ω ![b 1, b 2] = 0) (hQv : Ω ![b 1, b 3] = 0)
    (hηn : 0 < η (b 0)) (hηQ : η (b 1) = 0) (hηu : η (b 2) = 0) (hηv : η (b 3) = 0)
    (hL : Ω ![L, b 1] = α (b 1)) :
    (0 < α (b 1) ↔ 0 < η L) ∧ (α (b 1) < 0 ↔ η L < 0) ∧ (α (b 1) = 0 ↔ η L = 0) := by
  have hnQ := enclosingFrame_normalPair_pos Ω b hpf huv hQu hQv
  rw [← hL, enclosingFrame_contract Ω b hQu hQv L,
    enclosingFrame_definingCovector b η hηQ hηu hηv L]
  refine ⟨(mul_pos_iff_of_pos_left hnQ).trans (mul_pos_iff_of_pos_left hηn).symm, ?_, ?_⟩
  · have hneg {a x : ℝ} (ha : 0 < a) : a * x < 0 ↔ x < 0 := by
      simpa only [mul_zero] using (mul_lt_mul_iff_right₀ ha : a * x < a * 0 ↔ x < 0)
    exact (hneg hnQ).trans (hneg hηn).symm
  · simp [hnQ.ne', hηn.ne']

/-- Positive primitive evaluation is equivalent to outward transversality for any
defining covector with the positive outward coorientation. -/
theorem enclosingLiouville_definingCovector_pos_iff
    (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) (η α : PoleCovector) (L : PoleModel)
    (hpf : 0 < enclosingFramePfaffian Ω b) (huv : 0 < Ω ![b 2, b 3])
    (hQu : Ω ![b 1, b 2] = 0) (hQv : Ω ![b 1, b 3] = 0)
    (hηn : 0 < η (b 0)) (hηQ : η (b 1) = 0) (hηu : η (b 2) = 0) (hηv : η (b 3) = 0)
    (hL : Ω ![L, b 1] = α (b 1)) :
    0 < α (b 1) ↔ 0 < η L :=
  (enclosingLiouville_definingCovector_sign Ω b η α L hpf huv hQu hQv
    hηn hηQ hηu hηv hL).1

private def enclosingFrame_contraction (Ω : PoleTwoForm) : PoleModel →ₗ[ℝ] PoleCovector where
  toFun x := -enclosureTwoForm_evaluate Ω x
  map_add' x y := by
    ext v
    change -Ω ![v, x + y] = -Ω ![v, x] + -Ω ![v, y]
    simp only [enclosureTwoForm_swap Ω (x + y) v, enclosureTwoForm_swap Ω x v,
      enclosureTwoForm_swap Ω y v, neg_neg]
    exact (enclosureTwoForm_evaluate Ω v).map_add x y
  map_smul' a x := by
    ext v
    change -Ω ![v, a • x] = a * -Ω ![v, x]
    simp only [enclosureTwoForm_swap Ω (a • x) v, enclosureTwoForm_swap Ω x v, neg_neg]
    exact (enclosureTwoForm_evaluate Ω v).map_smul a x

@[simp] private theorem enclosingFrame_contraction_apply (Ω : PoleTwoForm) (u v : PoleModel) :
    enclosingFrame_contraction Ω u v = Ω ![u, v] := by
  change -Ω ![v, u] = Ω ![u, v]
  rw [enclosureTwoForm_swap, neg_neg]

/-- Nondegeneracy in the adapted frame supplies a unique pointwise Liouville vector
for every real covector. -/
theorem enclosingLiouville_existsUnique
    (Ω : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel) (α : PoleCovector)
    (hpf : 0 < enclosingFramePfaffian Ω b) (huv : 0 < Ω ![b 2, b 3])
    (hQu : Ω ![b 1, b 2] = 0) (hQv : Ω ![b 1, b 3] = 0) :
    ∃! L : PoleModel, ∀ v : PoleModel, Ω ![L, v] = α v := by
  let C := enclosingFrame_contraction Ω
  have hnQ := enclosingFrame_normalPair_pos Ω b hpf huv hQu hQv
  have hinj : Function.Injective C := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro L hL
    have he (v : PoleModel) : Ω ![L, v] = 0 := by
      simpa [C] using DFunLike.congr_fun hL v
    have h0 : b.repr L 0 = 0 := by
      have h := he (b 1)
      rw [enclosingFrame_contract Ω b hQu hQv L] at h
      exact (mul_eq_zero.mp h).resolve_left hnQ.ne'
    have hrow (v : PoleModel) : (∑ i, b.repr L i * Ω ![b i, v]) = 0 := by
      calc
        _ = enclosureTwoForm_evaluate Ω v (∑ i, b.repr L i • b i) := by
          simp only [_root_.map_sum, map_smul, enclosureTwoForm_evaluate_apply, smul_eq_mul]
        _ = Ω ![L, v] := by rw [b.sum_repr, enclosureTwoForm_evaluate_apply]
        _ = 0 := he v
    have h3 : b.repr L 3 = 0 := by
      have h := hrow (b 2)
      simp only [Fin.sum_univ_four, h0, zero_mul, hQu, mul_zero, zero_add,
        enclosureTwoForm_diagonal, enclosureTwoForm_swap Ω (b 2) (b 3)] at h
      exact (mul_eq_zero.mp h).resolve_right (neg_ne_zero.mpr huv.ne')
    have h2 : b.repr L 2 = 0 := by
      have h := hrow (b 3)
      simp only [Fin.sum_univ_four, h0, zero_mul, hQv, mul_zero, zero_add,
        enclosureTwoForm_diagonal, add_zero] at h
      exact (mul_eq_zero.mp h).resolve_right huv.ne'
    have h1 : b.repr L 1 = 0 := by
      have h := hrow (b 0)
      simp only [Fin.sum_univ_four, h0, h2, h3, zero_mul, zero_add, add_zero,
        enclosureTwoForm_swap Ω (b 0) (b 1)] at h
      exact (mul_eq_zero.mp h).resolve_right (neg_ne_zero.mpr hnQ.ne')
    apply b.repr.injective
    rw [_root_.map_zero]
    ext i
    fin_cases i <;> simp [h0, h1, h2, h3]
  have hsurj : Function.Surjective C :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq (K := ℝ) (V := PoleModel)).symm).mp hinj
  obtain ⟨L, hL⟩ := hsurj α
  refine ⟨L, fun v => ?_, fun L' hL' => hinj ?_⟩
  · simpa [C] using DFunLike.congr_fun hL v
  · rw [hL]
    ext v
    simpa [C] using hL' v

/-- Restricting the two-form along the tangent inclusion and identifying it with
the clock contraction gives the two characteristic zeros and the positive area. -/
theorem enclosingClock_adaptedFrame {T : Type*} [NormedAddCommGroup T] [NormedSpace ℝ T]
    (Ω : PoleTwoForm) (D : T →L[ℝ] PoleModel) (clock : T [⋀^Fin 3]→L[ℝ] ℝ) (Q u v : T)
    (hClock : Ω.compContinuousLinearMap D = clock.curryLeft Q)
    (hpos : 0 < clock ![Q, u, v]) :
    Ω ![D Q, D u] = 0 ∧ Ω ![D Q, D v] = 0 ∧ 0 < Ω ![D u, D v] := by
  have he (x y : T) : Ω ![D x, D y] = clock ![Q, x, y] := by
    have h := congrArg (fun A : T [⋀^Fin 2]→L[ℝ] ℝ => A ![x, y]) hClock
    have hD : (D ∘ ![x, y]) = ![D x, D y] := by
      funext i
      fin_cases i <;> rfl
    change Ω (D ∘ ![x, y]) = clock ![Q, x, y] at h
    rwa [hD] at h
  rw [he Q u, he Q v, he u v]
  exact ⟨clock.map_eq_zero_of_eq _ (i := (0 : Fin 3)) (j := 1) rfl (by decide),
    clock.map_eq_zero_of_eq _ (i := (0 : Fin 3)) (j := 1) rfl (by decide), hpos⟩

end SmoothPoincare.MasterTwo
