import SmoothPoincare.MasterTwo.CovariantHodge
import DifferentialGeometry.Tensor.Alternating.Wedge
import Mathlib.Analysis.Normed.Module.Alternating.Curry
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Order.Compact

/-! # A dyadic shell for a curvature field continuous at its center

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
The comparison uses the Euclidean alternating-map norm and the minimum of the
norms of actual contractions on the Euclidean unit sphere.
-/

noncomputable section

open Filter Set
open scoped Topology
open SmoothPoincare.MasterTwo
open ContinuousAlternatingMap

namespace SmoothPoincare.QAF

/-- The coefficient of the square in the standard oriented Euclidean volume. -/
def orientedSquare (F : PoleTwoForm) : ℝ :=
  wedgeProduct F F (ContinuousLinearMap.mul ℝ ℝ) (EuclideanSpace.basisFun (Fin 4) ℝ)

/-- The least skew singular value, expressed in the dual norm of the
one-slot form obtained by contraction with a unit vector. -/
def minSkewSingularValue (F : PoleTwoForm) : ℝ :=
  sInf ((fun x : PoleModel => ‖F.curryLeft x‖) '' Metric.sphere 0 1)

/-- Compactness of the Euclidean unit sphere attains the least contraction norm. -/
theorem minSkewSingularValue_attained (F : PoleTwoForm) :
    ∃ x : PoleModel, ‖x‖ = 1 ∧ minSkewSingularValue F = ‖F.curryLeft x‖ ∧
      ∀ y : PoleModel, ‖y‖ = 1 → minSkewSingularValue F ≤ ‖F.curryLeft y‖ := by
  let S := Metric.sphere (0 : PoleModel) 1
  have hS : S.Nonempty := NormedSpace.sphere_nonempty.mpr zero_le_one
  have hcont : Continuous (fun x : PoleModel => ‖F.curryLeft x‖) :=
    F.curryLeft.continuous.norm
  obtain ⟨x, hx, hmin⟩ := (isCompact_sphere (0 : PoleModel) 1).exists_isMinOn hS
    hcont.continuousOn
  have hvalue : minSkewSingularValue F = ‖F.curryLeft x‖ := by
    apply IsLeast.csInf_eq
    refine ⟨⟨x, hx, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hmin hy
  refine ⟨x, by simpa [S, dist_zero_right] using hx, hvalue, ?_⟩
  intro y hy
  rw [hvalue]
  exact hmin (by simpa [S, dist_zero_right] using hy)

private theorem twoForm_eval_eq_zero_of_contraction_eq_zero {F : PoleTwoForm} {x : PoleModel}
    (hx : F.curryLeft x = 0) (v : Fin 2 → PoleModel) (i : Fin 2) (hi : v i = x) :
    F v = 0 := by
  let w := v ∘ Equiv.swap 0 i
  have hw : w 0 = x := by simp [w, hi]
  have hwzero : F w = 0 := by
    have hcons := Matrix.cons_head_tail w
    change Matrix.vecCons (w 0) (Matrix.vecTail w) = w at hcons
    rw [← hcons, hw, ← curryLeft_apply_apply, hx]
    rfl
  have hperm := F.toAlternatingMap.map_perm v (Equiv.swap 0 i)
  change F w = _ • F v at hperm
  calc
    F v = (Equiv.Perm.sign (Equiv.swap 0 i))⁻¹ •
        (Equiv.Perm.sign (Equiv.swap 0 i) • F v) := (inv_smul_smul _ _).symm
    _ = 0 := by rw [← hperm, hwzero, smul_zero]

private theorem square_eval_eq_zero_of_contraction_eq_zero {F : PoleTwoForm} {x : PoleModel}
    (hx : F.curryLeft x = 0) (v : Fin 4 → PoleModel) (i : Fin 4) (hi : v i = x) :
    wedgeProduct F F (ContinuousLinearMap.mul ℝ ℝ) v = 0 := by
  rw [wedge_product_eq_alternatization, MultilinearMap.alternatization_apply]
  suffices hsum : (∑ σ : Equiv.Perm (Fin 4), Equiv.Perm.sign σ •
      ((F.tensorProductMap F (ContinuousLinearMap.mul ℝ ℝ)).toMultilinearMap.domDomCongr σ)
        v) = 0 by rw [hsum, smul_zero]
  refine Finset.sum_eq_zero fun σ _ => ?_
  rw [MultilinearMap.domDomCongr_apply]
  change Equiv.Perm.sign σ • (F.tensorProductMap F (ContinuousLinearMap.mul ℝ ℝ))
    (v ∘ σ) = 0
  rw [tensorProductMap_apply]
  change Equiv.Perm.sign σ •
    (F ((v ∘ σ) ∘ Fin.castAdd 2) * F ((v ∘ σ) ∘ Fin.natAdd 2)) = 0
  have hslot : (v ∘ σ) (σ.symm i) = x := by simpa using hi
  obtain ⟨j, hj | hj⟩ : ∃ j : Fin 2,
      Fin.castAdd 2 j = σ.symm i ∨ Fin.natAdd 2 j = σ.symm i :=
    Fin.addCases (motive := fun k => ∃ j : Fin 2, Fin.castAdd 2 j = k ∨ Fin.natAdd 2 j = k)
      (fun j => ⟨j, Or.inl rfl⟩) (fun j => ⟨j, Or.inr rfl⟩) (σ.symm i)
  · have hleft := twoForm_eval_eq_zero_of_contraction_eq_zero hx
      ((v ∘ σ) ∘ Fin.castAdd 2) j (by simpa only [Function.comp_apply, hj] using hslot)
    rw [hleft, zero_mul, smul_zero]
  · have hright := twoForm_eval_eq_zero_of_contraction_eq_zero hx
      ((v ∘ σ) ∘ Fin.natAdd 2) j (by simpa only [Function.comp_apply, hj] using hslot)
    rw [hright, mul_zero, smul_zero]

private theorem topForm_kernel_eq_zero {τ : PoleModel [⋀^Fin 4]→L[ℝ] ℝ}
    (hτ : τ (EuclideanSpace.basisFun (Fin 4) ℝ) ≠ 0) {x : PoleModel}
    (hx : ∀ v : Fin 4 → PoleModel, ∀ i, v i = x → τ v = 0) : x = 0 := by
  classical
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  have hτb : τ b ≠ 0 := hτ
  suffices hcoeff : ∀ i, b.repr x i = 0 by
    rw [← b.sum_repr x]
    simp [hcoeff]
  intro i
  have hzero : τ (Function.update b i x) = 0 := hx _ i (Function.update_self i x b)
  have hsum : ∑ j : Fin 4, τ (Function.update b i (b.repr x j • b j)) = 0 := by
    change ∑ j : Fin 4, τ.toAlternatingMap (Function.update b i (b.repr x j • b j)) = 0
    rw [← τ.toAlternatingMap.map_update_sum]
    change τ (Function.update b i (∑ j : Fin 4, b.repr x j • b j)) = 0
    rwa [b.sum_repr]
  rw [Finset.sum_eq_single i] at hsum
  · rw [map_update_smul, Function.update_eq_self, smul_eq_mul, mul_eq_zero] at hsum
    exact hsum.resolve_right hτb
  · intro j _ hji
    rw [map_update_smul]
    have hrep : (Function.update b i (b j)) i = (Function.update b i (b j)) j := by
      rw [Function.update_self, Function.update_of_ne hji]
    rw [τ.map_eq_zero_of_eq _ hrep hji.symm, smul_zero]
  · simp

/-- Positive oriented square implies every nonzero vector has a nonzero contraction. -/
theorem contraction_ne_zero_of_orientedSquare_pos {F : PoleTwoForm}
    (hF : 0 < orientedSquare F) {x : PoleModel} (hx : x ≠ 0) : F.curryLeft x ≠ 0 := by
  intro hzero
  apply hx
  exact topForm_kernel_eq_zero hF.ne' (fun v i hi =>
    square_eval_eq_zero_of_contraction_eq_zero hzero v i hi)

/-- The least skew singular value is positive for a form with positive oriented square. -/
theorem minSkewSingularValue_pos {F : PoleTwoForm} (hF : 0 < orientedSquare F) :
    0 < minSkewSingularValue F := by
  obtain ⟨x, hx, heq, _⟩ := minSkewSingularValue_attained F
  have hxne : x ≠ 0 := by
    intro hzero
    simp [hzero] at hx
  rw [heq]
  exact norm_pos_iff.mpr (contraction_ne_zero_of_orientedSquare_pos hF hxne)

/-- Continuity at the origin supplies a small dyadic shell in any neighborhood
with the required strict bound relative to the least center contraction. -/
theorem exists_dyadicShell_estimate (B : PoleModel → PoleTwoForm)
    (hB : ContinuousAt B 0) (hpos : 0 < orientedSquare (B 0))
    {W : Set PoleModel} (hW : W ∈ 𝓝 0) :
    ∃ s > 0, Metric.closedBall (0 : PoleModel) (2 * s) ⊆ W ∧
      ∃ ε ≥ 0, (∀ z : PoleModel, s ≤ ‖z‖ → ‖z‖ ≤ 2 * s → ‖B z - B 0‖ ≤ ε) ∧
        (1 + 2 * Real.pi) * ε < minSkewSingularValue (B 0) := by
  let m := minSkewSingularValue (B 0)
  let K := 1 + 2 * Real.pi
  have hm : 0 < m := minSkewSingularValue_pos hpos
  have hK : 0 < K := by dsimp [K]; positivity
  let ε := m / (2 * K)
  have hε : 0 < ε := div_pos hm (by positivity)
  obtain ⟨δ, hδ, hosc⟩ := Metric.continuousAt_iff.mp hB ε hε
  obtain ⟨ρ, hρ, hball⟩ := Metric.mem_nhds_iff.mp hW
  let s := min δ ρ / 4
  have hs : 0 < s := div_pos (lt_min hδ hρ) (by norm_num)
  have hsmall : 2 * s < min δ ρ := by
    dsimp [s]
    linarith [lt_min hδ hρ]
  refine ⟨s, hs, ?_, ε, hε.le, ?_, ?_⟩
  · intro z hz
    exact hball (Metric.mem_ball.mpr ((Metric.mem_closedBall.mp hz).trans_lt
      (hsmall.trans_le (min_le_right δ ρ))))
  · intro z _ hz
    have hzd : dist z 0 < δ := by
      rw [dist_zero_right]
      exact hz.trans_lt (hsmall.trans_le (min_le_left δ ρ))
    simpa only [dist_eq_norm] using (hosc hzd).le
  · change K * ε < m
    dsimp [ε]
    rw [← mul_div_assoc, div_lt_iff₀ (by positivity : 0 < 2 * K)]
    nlinarith [mul_pos hK hm]

end SmoothPoincare.QAF
