import SmoothPoincare.QAF.HopfFrame
import SmoothPoincare.QAF.RoundSpherePrimitive
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.LinearAlgebra.CrossProduct

/-! # Pointwise contact bounds for the tangentially pinched cap

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Matrix
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Matrix RealInnerProductSpace

namespace SmoothPoincare.QAF

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "AngularForm" k => DifferentialForm 𝓘₃ RoundLink k
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

/-- The three cyclic terms of the wedge evaluated on the outward Hopf frame. -/
def hopfContactCoefficient (n : RoundLink) (A : AngularForm 1) (B : AngularForm 2) : ℝ :=
  A n ![hopfAngular n 0] * B n ![hopfAngular n 1, hopfAngular n 2] +
    A n ![hopfAngular n 1] * B n ![hopfAngular n 2, hopfAngular n 0] +
    A n ![hopfAngular n 2] * B n ![hopfAngular n 0, hopfAngular n 1]

private def angularCombination (n : RoundLink) (v : Fin 3 → ℝ) : TangentSpace 𝓘₃ n :=
  ∑ i, v i • hopfAngular n i

private theorem angularCombination_length (n : RoundLink) (v : Fin 3 → ℝ) :
    roundLength 1 n (angularCombination n v) = ‖(WithLp.toLp 2 v : EuclideanSpace ℝ (Fin 3))‖ := by
  rw [roundLength_eq zero_le_one, one_mul]
  change ‖hopfInclusionD n (∑ i, v i • hopfAngular n i)‖ = _
  simp only [_root_.map_sum, map_smul, hopfInclusionD_angular]
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq]
  exact ((hopfFrame_orthonormal n).comp Fin.succ (Fin.succ_injective 3)).inner_sum v v Finset.univ

private theorem angular_unit_length (n : RoundLink) (i : Fin 3) :
    roundLength 1 n (hopfAngular n i) = 1 := by
  rw [roundLength_eq zero_le_one, one_mul]
  change ‖hopfInclusionD n (hopfAngular n i)‖ = 1
  rw [hopfInclusionD_angular]
  exact (hopfFrame_orthonormal n).norm_eq_one _

private def angularOneCoefficients (n : RoundLink) (A : AngularForm 1) : Fin 3 → ℝ :=
  fun i => A n ![hopfAngular n i]

private def angularTwoCoefficients (n : RoundLink) (B : AngularForm 2) : Fin 3 → ℝ :=
  ![B n ![hopfAngular n 1, hopfAngular n 2], B n ![hopfAngular n 2, hopfAngular n 0],
    B n ![hopfAngular n 0, hopfAngular n 1]]

private def singleSlot {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (A : V [⋀^Fin 1]→L[ℝ] ℝ) : V →L[ℝ] ℝ :=
  (ContinuousAlternatingMap.ofSubsingleton ℝ V ℝ (0 : Fin 1)).symm A

private theorem singleSlot_apply {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (A : V [⋀^Fin 1]→L[ℝ] ℝ) (x : V) : singleSlot A x = A ![x] := by
  change A (fun _ : Fin 1 => x) = A ![x]
  congr 1
  funext i
  fin_cases i
  rfl

private theorem angularOne_eval (n : RoundLink) (A : AngularForm 1) (v : Fin 3 → ℝ) :
    A n ![angularCombination n v] = v ⬝ᵥ angularOneCoefficients n A := by
  rw [← singleSlot_apply, angularCombination, _root_.map_sum]
  simp only [map_smul, singleSlot_apply, smul_eq_mul]
  rfl

private theorem omega_flip {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (B : V [⋀^Fin 2]→L[ℝ] ℝ) (x y : V) : B ![y, x] = - B ![x, y] := by
  have h : ![x, y] ∘ Equiv.swap (0 : Fin 2) 1 = ![y, x] := by
    funext i
    fin_cases i <;> rfl
  exact h ▸ B.toAlternatingMap.map_swap ![x, y] (by decide : (0 : Fin 2) ≠ 1)

private theorem angularTwo_eval (n : RoundLink) (B : AngularForm 2) (v w : Fin 3 → ℝ) :
    B n ![angularCombination n v, angularCombination n w] =
      angularTwoCoefficients n B ⬝ᵥ (v ⨯₃ w) := by
  let β := B n
  let e := hopfAngular n
  let d := angularTwoCoefficients n B
  have hentry (i j : Fin 3) : β ![e i, e j] =
      (![![0,d 2,-d 1],![-d 2,0,d 0],![d 1,-d 0,0]] : Fin 3 → Fin 3 → ℝ) i j := by
    have hz (x : TangentSpace 𝓘₃ n) : β ![x, x] = 0 :=
      β.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
    fin_cases i <;> fin_cases j <;> simp [d, angularTwoCoefficients, e, β, hz]
    all_goals exact omega_flip _ _ _
  calc
    _ = ∑ i, ∑ j, v i * (w j * β ![e i, e j]) := by
      change β.curryLeft (∑ i, v i • e i) ![∑ j, w j • e j] = _
      simp only [_root_.map_sum, map_smul, ContinuousAlternatingMap.sum_apply,
        ContinuousAlternatingMap.smul_apply, smul_eq_mul, ← singleSlot_apply]
      simp only [singleSlot_apply, Finset.mul_sum]
      rfl
    _ = _ := by
      simp only [hentry, Fin.sum_univ_three, cross_apply, vec3_dotProduct]
      simp only [Matrix.cons_val]
      ring

private theorem dot_self_eq_norm_sq (v : Fin 3 → ℝ) :
    v ⬝ᵥ v = ‖(WithLp.toLp 2 v : EuclideanSpace ℝ (Fin 3))‖ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, EuclideanSpace.inner_toLp_toLp, star_trivial]

private theorem angularOne_norm_le (n : RoundLink) (A : AngularForm 1) {C : ℝ}
    (hA : C ∈ roundBounds 1 A) :
    ‖(WithLp.toLp 2 (angularOneCoefficients n A) : EuclideanSpace ℝ (Fin 3))‖ ≤ C := by
  let v := angularOneCoefficients n A
  let r := ‖(WithLp.toLp 2 v : EuclideanSpace ℝ (Fin 3))‖
  change r ≤ C
  by_cases hr : r = 0
  · rw [hr]
    exact hA.1
  have h := hA.2 n ![angularCombination n v]
  rw [Fin.prod_univ_one] at h
  change |A n ![angularCombination n v]| ≤ C * roundLength 1 n (angularCombination n v) at h
  rw [angularOne_eval, show angularOneCoefficients n A = v from rfl, dot_self_eq_norm_sq,
    abs_of_nonneg (sq_nonneg _), angularCombination_length] at h
  change r ^ 2 ≤ C * r at h
  have hpos : 0 < r := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hr)
  exact (mul_le_mul_iff_left₀ hpos).mp (by simpa [pow_two, mul_comm C r] using h)

private theorem exists_dot_perp_ne_zero (d : Fin 3 → ℝ) :
    ∃ v : Fin 3 → ℝ, v ≠ 0 ∧ d ⬝ᵥ v = 0 := by
  by_cases h : d 0 = 0
  · refine ⟨![1,0,0], ?_, ?_⟩
    · intro hz
      have hv := congrFun hz 0
      norm_num at hv
    · rw [vec3_dotProduct]
      simp [h]
  · refine ⟨![-d 1, d 0, 0], ?_, ?_⟩
    · intro hz
      exact h (by simpa using congrFun hz 1)
    · simp only [vec3_dotProduct, Matrix.cons_val]
      ring

private theorem angularTwo_norm_le (n : RoundLink) (B : AngularForm 2) {C : ℝ}
    (hB : C ∈ roundBounds 1 B) :
    ‖(WithLp.toLp 2 (angularTwoCoefficients n B) : EuclideanSpace ℝ (Fin 3))‖ ≤ C := by
  let d := angularTwoCoefficients n B
  let r := ‖(WithLp.toLp 2 d : EuclideanSpace ℝ (Fin 3))‖
  change r ≤ C
  by_cases hr : r = 0
  · rw [hr]
    exact hB.1
  obtain ⟨v, hv, hdv⟩ := exists_dot_perp_ne_zero d
  let w := d ⨯₃ v
  let q := ‖(WithLp.toLp 2 v : EuclideanSpace ℝ (Fin 3))‖
  have hq : 0 < q := norm_pos_iff.mpr (by exact fun h => hv (congrArg (WithLp.ofLp :
    EuclideanSpace ℝ (Fin 3) → (Fin 3 → ℝ)) h))
  have hnorm : ‖(WithLp.toLp 2 w : EuclideanSpace ℝ (Fin 3))‖ = r * q := by
    apply (sq_eq_sq₀ (norm_nonneg _) (mul_nonneg (norm_nonneg _) (norm_nonneg _))).mp
    rw [← dot_self_eq_norm_sq, show w = d ⨯₃ v from rfl, cross_dot_cross, hdv, zero_mul,
      sub_zero, dot_self_eq_norm_sq, dot_self_eq_norm_sq, mul_pow]
  have heval : d ⬝ᵥ (v ⨯₃ w) = r ^ 2 * q ^ 2 := by
    rw [show w = d ⨯₃ v from rfl, ← triple_product_permutation, cross_dot_cross,
      hdv, zero_mul, sub_zero, dot_self_eq_norm_sq, dot_self_eq_norm_sq]
  have hb := hB.2 n ![angularCombination n v, angularCombination n w]
  rw [Fin.prod_univ_two] at hb
  change |B n ![angularCombination n v, angularCombination n w]| ≤
    C * (roundLength 1 n (angularCombination n v) * roundLength 1 n (angularCombination n w)) at hb
  rw [angularTwo_eval, show angularTwoCoefficients n B = d from rfl, heval,
    abs_of_nonneg (mul_nonneg (sq_nonneg _) (sq_nonneg _)), angularCombination_length,
    angularCombination_length, hnorm] at hb
  change r ^ 2 * q ^ 2 ≤ C * (q * (r * q)) at hb
  have hpos : 0 < r * q ^ 2 :=
    mul_pos (lt_of_le_of_ne (norm_nonneg _) (Ne.symm hr)) (sq_pos_of_pos hq)
  apply (mul_le_mul_iff_left₀ hpos).mp
  linarith only [show r * (r * q ^ 2) = r ^ 2 * q ^ 2 by ring,
    show C * (r * q ^ 2) = C * (q * (r * q)) by ring, hb]

/-- The pointwise wedge of complementary forms has the product of their comass bounds. -/
theorem abs_hopfContactCoefficient_le (n : RoundLink) (A : AngularForm 1) (B : AngularForm 2)
    {C D : ℝ} (hA : C ∈ roundBounds 1 A) (hB : D ∈ roundBounds 1 B) :
    |hopfContactCoefficient n A B| ≤ C * D := by
  let a := angularOneCoefficients n A
  let b := angularTwoCoefficients n B
  have he : hopfContactCoefficient n A B = b ⬝ᵥ a := by
    rw [dotProduct_comm, vec3_dotProduct]
    rfl
  rw [he, ← star_trivial a, ← EuclideanSpace.inner_toLp_toLp]
  exact (abs_real_inner_le_norm (WithLp.toLp 2 a) (WithLp.toLp 2 b)).trans
    (mul_le_mul (angularOne_norm_le n A hA) (angularTwo_norm_le n B hB) (norm_nonneg _) hA.1)

/-- The strict coefficients used in the pinched-ball curvature estimate. -/
theorem hopfContactBounds (η : AngularForm 1) (D : AngularForm 2)
    (hη : Real.pi / 10 ∈ roundBounds 1 η) (hD : 1 / 10 ∈ roundBounds 1 D)
    {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) (n : RoundLink) :
    73 / 700 < hopfContactCoefficient n (hopfAlpha + t • η)
      (hopfAlpha.exteriorDerivative + t • D) ∧
    |hopfContactCoefficient n η (hopfAlpha.exteriorDerivative + t • D)| < 121 / 350 := by
  let e := hopfAngular n
  have hD0 := hD.2 n ![e 1, e 2]
  have hη0 := hη.2 n ![e 0]
  rw [Fin.prod_univ_two] at hD0
  rw [Fin.prod_univ_one] at hη0
  simp only [e, Matrix.cons_val_zero, Matrix.cons_val_one, angular_unit_length, mul_one] at hD0 hη0
  have hcross := abs_hopfContactCoefficient_le n η D hη hD
  have hπ : Real.pi < 22 / 7 := Real.pi_lt_d4.trans (by norm_num)
  have ht2 : 0 ≤ t ^ 2 ∧ t ^ 2 ≤ 1 := ⟨sq_nonneg _, by nlinarith [ht.1, ht.2]⟩
  have hA0 : hopfContactCoefficient n (hopfAlpha + t • η)
        (hopfAlpha.exteriorDerivative + t • D) =
      1 / 2 + t * (D n ![e 1,e 2] / 2 + η n ![e 0]) +
        t ^ 2 * hopfContactCoefficient n η D := by
    simp only [hopfContactCoefficient, DifferentialForm.add_apply, DifferentialForm.smul_apply,
      ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply, smul_eq_mul,
      hopfAlpha_angular, hopfAlpha_curvature_angular, e]
    norm_num
    ring
  have hB0 : hopfContactCoefficient n η (hopfAlpha.exteriorDerivative + t • D) =
      η n ![e 0] + t * hopfContactCoefficient n η D := by
    simp only [hopfContactCoefficient, DifferentialForm.add_apply, DifferentialForm.smul_apply,
      ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply, smul_eq_mul,
      hopfAlpha_curvature_angular, e]
    norm_num
    ring
  constructor
  · rw [hA0]
    have hlow : -(1 / 20 + Real.pi / 10) ≤ D n ![e 1,e 2] / 2 + η n ![e 0] := by
      dsimp [e]
      linarith [(abs_le.mp hD0).1, (abs_le.mp hη0).1]
    have hlinear := mul_le_mul_of_nonneg_left hlow ht.1
    have hquad := mul_le_mul_of_nonneg_left (abs_le.mp hcross).1 ht2.1
    have hb₁ := mul_le_mul_of_nonneg_right ht.2 (show 0 ≤ 1 / 20 + Real.pi / 10 by positivity)
    have hb₂ := mul_le_mul_of_nonneg_right ht2.2 (show 0 ≤ Real.pi / 10 * (1 / 10) by positivity)
    linarith
  · rw [hB0]
    calc
      _ ≤ |η n ![e 0]| + |t * hopfContactCoefficient n η D| := abs_add_le _ _
      _ ≤ Real.pi / 10 + Real.pi / 10 * (1 / 10) := by
        rw [abs_mul, abs_of_nonneg ht.1]
        exact add_le_add hη0 (mul_le_mul ht.2 hcross (abs_nonneg _) zero_le_one |>.trans_eq (one_mul _))
      _ < _ := by linarith

end SmoothPoincare.QAF
