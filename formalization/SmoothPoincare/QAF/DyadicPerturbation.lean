import SmoothPoincare.QAF.ShellEstimate
import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Topology.Order.IntermediateValue

/-! # The radial and pointwise perturbation estimates of a dyadic shell

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Packet QAF-F10-E02 uses checkout `d3fa7e6` and was routed to `gpt-6.2-sol` at ultra effort.
The square is evaluated in the ordered Euclidean frame of the positive
ordinary chart, as in the dyadic-shell proposition of `ball_filling.tex`.
-/

noncomputable section

open ContinuousAlternatingMap Matrix Set SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace

namespace SmoothPoincare.QAF

local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ

private theorem oneForm_as_linear_apply (a : OneForm) (x : PoleModel) :
    (ofSubsingletonLIE (0 : Fin 1)).symm a x = a ![x] :=
  DFunLike.congr_fun ((ofSubsingletonLIE (0 : Fin 1)).apply_symm_apply a) ![x]

/-- The physical angular factor has its uniform upper bound on the whole closed shell. -/
theorem dyadicAngularRadial_bound {s r : ℝ} (hs : 0 < s) (hsr : s ≤ r) (hrs : r ≤ 2 * s) :
    (Real.pi * s ^ 2 + (r ^ 2 - s ^ 2) / 2) / r ≤ Real.pi * s := by
  have hπ : (3 : ℝ) / 2 ≤ Real.pi := by linarith [Real.pi_gt_three]
  have hfactor : 0 ≤ Real.pi * s - (r + s) / 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hπ) hs.le]
  rw [div_le_iff₀ (hs.trans_le hsr)]
  nlinarith [mul_nonneg (sub_nonneg.mpr hsr) hfactor]

/-- The Cartesian Pfaffian formula in the original ordered chart. -/
theorem orientedSquare_eq_coordinates (F : PoleTwoForm) :
    orientedSquare F = flatCoordinateTopWedge (flatCoordinateFormEquiv F)
      (flatCoordinateFormEquiv F) := by
  let c := flatCoordinateFormEquiv F
  have hdecode : covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor c) = F := by
    rw [flatCoordinateExteriorTensor, _root_.map_sum]
    simp only [_root_.map_smul]
    change (∑ i, c i • flatCartesianWedgeForm i) = F
    apply flatCoordinateFormEquiv.injective
    rw [_root_.map_sum]
    simp only [_root_.map_smul, flatCartesianWedgeForm_coordinates]
    funext j
    simp [c, Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite]
  rw [flatCoordinateTopWedge_eq_exterior]
  change _ = covariantExteriorBridge PoleModel (2 + 2)
    (exteriorPower.wedge ℝ (Module.Dual ℝ PoleModel) 2 2
      (flatCoordinateExteriorTensor c) (flatCoordinateExteriorTensor c)) weightedCartesianTangentBasis
  rw [covariantExteriorBridge_wedge, hdecode]
  rfl

private theorem twoForm_same (F : PoleTwoForm) (x : PoleModel) : F ![x, x] = 0 :=
  F.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)

private theorem twoForm_flip (F : PoleTwoForm) (x y : PoleModel) : F ![y, x] = - F ![x, y] := by
  have hs : ![x, y] ∘ Equiv.swap (0 : Fin 2) 1 = ![y, x] := by
    funext i
    fin_cases i <;> rfl
  have h := F.toAlternatingMap.map_swap ![x, y] (show (0 : Fin 2) ≠ 1 by decide)
  rwa [hs] at h

/-- The columns are the covectors given by contracting with the basis vectors. -/
private def contractionMatrix (F : PoleTwoForm) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j => F ![weightedCartesianTangentBasis j, weightedCartesianTangentBasis i]

private theorem contractionMatrix_det (F : PoleTwoForm) :
    (contractionMatrix F).det = (orientedSquare F / 2) ^ 2 := by
  let c := flatCoordinateFormEquiv F
  let b := weightedCartesianTangentBasis
  have hc (k : Fin 6) : c k = F ![b (increasingPair k 0), b (increasingPair k 1)] := by
    change F (fun i => b (increasingPair k i)) = _
    congr 1
    funext i
    fin_cases i <;> rfl
  have hmat : contractionMatrix F =
      !![0, -c 0, -c 1, -c 2;
        c 0, 0, -c 3, -c 4;
        c 1, c 3, 0, -c 5;
        c 2, c 4, c 5, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [contractionMatrix, hc, increasingPair, twoForm_same, b] <;>
      exact twoForm_flip F _ _
  rw [hmat, orientedSquare_eq_coordinates]
  change _ = (flatCoordinateTopWedge c c / 2) ^ 2
  norm_num [det_succ_row_zero, Fin.sum_univ_succ, submatrix_apply, Fin.succAbove,
    flatCoordinateTopWedge]
  ring

private theorem exists_kernel_of_orientedSquare_zero {F : PoleTwoForm} (hF : orientedSquare F = 0) :
    ∃ x : PoleModel, x ≠ 0 ∧ F.curryLeft x = 0 := by
  have hdet : (contractionMatrix F).det = 0 := by simp [contractionMatrix_det, hF]
  obtain ⟨v, hv, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  let b := weightedCartesianTangentBasis
  let x := b.equivFun.symm v
  have hx : x ≠ 0 := by simpa [x] using b.equivFun.symm.map_ne_zero_iff.mpr hv
  refine ⟨x, hx, ?_⟩
  let L := (ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1))
  apply L.symm.injective
  suffices h : (L.symm (F.curryLeft x)).toLinearMap = (L.symm 0).toLinearMap from
    ContinuousLinearMap.ext fun y => LinearMap.congr_fun h y
  apply b.ext
  intro i
  change L.symm (F.curryLeft x) (b i) = L.symm 0 (b i)
  rw [show L.symm 0 = 0 from L.symm.toLinearEquiv.map_zero, _root_.zero_apply]
  rw [oneForm_as_linear_apply]
  change F.curryLeft x ![b i] = 0
  rw [show x = ∑ j, v j • b j from b.equivFun_symm_apply v, _root_.map_sum,
    ContinuousAlternatingMap.sum_apply]
  have hi := congrFun hker i
  change (∑ j, F ![b j, b i] * v j) = 0 at hi
  simpa only [_root_.map_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul, mul_comm,
    curryLeft_apply_apply] using hi

/-- Subtracting the comass error bounds the loss of the least unit contraction. -/
theorem minSkewSingularValue_sub_le (F₀ G : PoleTwoForm) :
    minSkewSingularValue F₀ - ‖G - F₀‖ ≤ minSkewSingularValue G := by
  obtain ⟨x, hx, hg, _⟩ := minSkewSingularValue_attained G
  obtain ⟨_, _, _, hmin⟩ := minSkewSingularValue_attained F₀
  have hdiff : ‖(G - F₀).curryLeft x‖ ≤ ‖G - F₀‖ := by
    simpa only [norm_curryLeft, hx, mul_one] using (G - F₀).curryLeft.le_opNorm x
  have hsplit : (G - F₀).curryLeft x = G.curryLeft x - F₀.curryLeft x := by
    apply ContinuousAlternatingMap.ext
    intro v
    simp only [ContinuousAlternatingMap.sub_apply, curryLeft_apply_apply]
  have ht := norm_sub_le (G.curryLeft x) ((G - F₀).curryLeft x)
  rw [hsplit, sub_sub_cancel] at ht
  rw [← hsplit] at ht
  linarith [hmin x hx]

private theorem orientedSquare_ne_zero_of_min_pos {F : PoleTwoForm}
    (hF : 0 < minSkewSingularValue F) : orientedSquare F ≠ 0 := by
  intro h
  obtain ⟨x, hx, hker⟩ := exists_kernel_of_orientedSquare_zero h
  let u := ‖x‖⁻¹ • x
  have hu : ‖u‖ = 1 := by
    simp [u, norm_smul, norm_ne_zero_iff.mpr hx]
  obtain ⟨_, _, _, hmin⟩ := minSkewSingularValue_attained F
  have hzero : F.curryLeft u = 0 := by simp [u, hker]
  have := hmin u hu
  rw [hzero, norm_zero] at this
  exact hF.not_ge this

theorem continuous_orientedSquare : Continuous orientedSquare := by
  unfold orientedSquare
  simp only [← wedge_productL_apply]
  let w := wedgeProductL (M := PoleModel) (m := 2) (n := 2) (ContinuousLinearMap.mul ℝ ℝ)
  let ev := ContinuousAlternatingMap.apply ℝ PoleModel ℝ (EuclideanSpace.basisFun (Fin 4) ℝ)
  exact ev.continuous.comp (w.continuous.clm_apply continuous_id)

/-- A comass perturbation smaller than the least skew singular value preserves the
positive oriented square of the actual form. -/
theorem orientedSquare_pos_of_norm_sub_lt {F₀ G : PoleTwoForm} (h₀ : 0 < orientedSquare F₀)
    (h : ‖G - F₀‖ < minSkewSingularValue F₀) : 0 < orientedSquare G := by
  let path (t : ℝ) := F₀ + t • (G - F₀)
  have hn (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : orientedSquare (path t) ≠ 0 := by
    apply orientedSquare_ne_zero_of_min_pos
    have hclose : ‖path t - F₀‖ ≤ ‖G - F₀‖ := by
      rw [show path t - F₀ = t • (G - F₀) from add_sub_cancel_left F₀ _,
        norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1]
      exact mul_le_of_le_one_left (norm_nonneg _) ht.2
    linarith [minSkewSingularValue_sub_le F₀ (path t)]
  have hcont : Continuous (orientedSquare ∘ path) := by
    apply continuous_orientedSquare.comp
    dsimp [path]
    fun_prop
  by_contra! hg
  have h0 : path 0 = F₀ := by simp [path]
  have h1 : path 1 = G := by simp [path]
  have hz : (0 : ℝ) ∈ Icc ((orientedSquare ∘ path) 1) ((orientedSquare ∘ path) 0) := by
    simpa only [Function.comp_apply, h0, h1] using
      (show (0 : ℝ) ∈ Icc (orientedSquare G) (orientedSquare F₀) from ⟨hg, h₀.le⟩)
  obtain ⟨t, ht, ht0⟩ := intermediate_value_Icc' zero_le_one hcont.continuousOn hz
  exact hn t ht ht0

private theorem oneFormWedge_eval (a b : OneForm) (v : Fin 2 → PoleModel) :
    wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ) v =
      a ![v 0] * b ![v 1] - a ![v 1] * b ![v 0] := by
  let σ := Equiv.swap (0 : Fin 2) 1
  have hσ : (1 : Equiv.Perm (Fin 2)) ≠ σ := by decide
  have huniv : (Finset.univ : Finset (Equiv.Perm (Fin 2))) = {1, σ} := by
    symm
    apply Finset.eq_of_subset_of_card_le (Finset.subset_univ _)
    simp [hσ, Fintype.card_perm]
  rw [wedge_product_eq_alternatization, MultilinearMap.alternatization_apply, huniv,
    Finset.sum_pair hσ]
  simp only [Nat.factorial_one, Nat.mul_one, Nat.cast_one, inv_one, one_smul,
    map_one, MultilinearMap.domDomCongr_apply, Equiv.Perm.coe_one]
  have hsign : Equiv.Perm.sign σ = -1 := Equiv.Perm.sign_swap (by decide)
  rw [hsign]
  let T := a.tensorProductMap b (ContinuousLinearMap.mul ℝ ℝ)
  change T v + (-1 : ℤˣ) • T (v ∘ σ) = _
  have hT (w : Fin 2 → PoleModel) : T w = a ![w 0] * b ![w 1] := by
    dsimp only [T]
    rw [tensorProductMap_apply]
    have hleft : w ∘ Fin.castAdd 1 = ![w 0] := by
      funext i
      fin_cases i
      rfl
    have hright : w ∘ Fin.natAdd 1 = ![w 1] := by
      funext i
      fin_cases i
      rfl
    rw [hleft, hright]
    rfl
  rw [hT, hT]
  simp [σ, Units.smul_def, sub_eq_add_neg]

private theorem inner_determinant_le (p q x y : PoleModel) :
    |⟪p, x⟫ * ⟪q, y⟫ - ⟪p, y⟫ * ⟪q, x⟫| ≤ ‖p‖ * ‖q‖ * ‖x‖ * ‖y‖ := by
  by_cases hp : p = 0
  · simp [hp]
  let P := ℝ ∙ p
  let z := q - P.starProjection q
  have hz_le : ‖z‖ ≤ ‖q‖ := by
    have hz : z = Pᗮ.starProjection q := by
      rw [Submodule.starProjection_orthogonal]
      rfl
    rw [hz]
    exact Pᗮ.norm_starProjection_apply_le q
  obtain ⟨k, hk⟩ := Submodule.mem_span_singleton.mp (P.starProjection_apply_mem q)
  have hq : q = z + k • p := by
    change q = q - P.starProjection q + k • p
    rw [hk, sub_add_cancel]
  have hdet : ⟪p, x⟫ * ⟪q, y⟫ - ⟪p, y⟫ * ⟪q, x⟫ =
      ⟪p, x⟫ * ⟪z, y⟫ - ⟪p, y⟫ * ⟪z, x⟫ := by
    nth_rw 1 2 [hq]
    simp only [inner_add_left, real_inner_smul_left]
    ring
  by_cases hz : z = 0
  · rw [hdet, hz]
    simp
    positivity
  have hpz : ⟪z, p⟫ = 0 := P.starProjection_inner_eq_zero q p (Submodule.mem_span_singleton_self p)
  have hzp : ⟪p, z⟫ = 0 := (real_inner_comm _ _).trans hpz
  let u := ‖p‖⁻¹ • p
  let w := ‖z‖⁻¹ • z
  have hu : ‖u‖ = 1 := by simp [u, norm_smul, norm_ne_zero_iff.mpr hp]
  have hw : ‖w‖ = 1 := by simp [w, norm_smul, norm_ne_zero_iff.mpr hz]
  let e : Fin 2 → PoleModel := ![u, w]
  have he : Orthonormal ℝ e := by
    rw [orthonormal_iff_ite]
    intro i j
    fin_cases i <;> fin_cases j <;>
      norm_num [e, real_inner_self_eq_norm_sq, hu, hw]
    · simp [u, w, real_inner_smul_left, real_inner_smul_right, hzp]
    · simp [u, w, real_inner_smul_left, real_inner_smul_right, hpz]
  have hb (v : PoleModel) : ⟪u, v⟫ ^ 2 + ⟪w, v⟫ ^ 2 ≤ ‖v‖ ^ 2 := by
    simpa [e, Fin.sum_univ_two, Real.norm_eq_abs, sq_abs] using
      he.sum_inner_products_le v (s := Finset.univ)
  have hunit : |⟪u, x⟫ * ⟪w, y⟫ - ⟪u, y⟫ * ⟪w, x⟫| ≤ ‖x‖ * ‖y‖ := by
    apply (sq_le_sq₀ (abs_nonneg _) (by positivity)).mp
    rw [sq_abs, mul_pow]
    calc
      _ ≤ (⟪u, x⟫ ^ 2 + ⟪w, x⟫ ^ 2) * (⟪u, y⟫ ^ 2 + ⟪w, y⟫ ^ 2) := by
        nlinarith [sq_nonneg (⟪u, x⟫ * ⟪u, y⟫ + ⟪w, x⟫ * ⟪w, y⟫)]
      _ ≤ _ := mul_le_mul (hb x) (hb y) (by positivity) (by positivity)
  have hpu (v : PoleModel) : ⟪p, v⟫ = ‖p‖ * ⟪u, v⟫ := by
    change _ = ‖p‖ * ⟪‖p‖⁻¹ • p, v⟫
    rw [real_inner_smul_left, ← mul_assoc, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hp), one_mul]
  have hzw (v : PoleModel) : ⟪z, v⟫ = ‖z‖ * ⟪w, v⟫ := by
    change _ = ‖z‖ * ⟪‖z‖⁻¹ • z, v⟫
    rw [real_inner_smul_left, ← mul_assoc, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hz), one_mul]
  rw [hdet, hpu x, hpu y, hzw x, hzw y]
  rw [show ‖p‖ * ⟪u, x⟫ * (‖z‖ * ⟪w, y⟫) - ‖p‖ * ⟪u, y⟫ * (‖z‖ * ⟪w, x⟫) =
    (‖p‖ * ‖z‖) * (⟪u, x⟫ * ⟪w, y⟫ - ⟪u, y⟫ * ⟪w, x⟫) by ring,
    abs_mul, abs_of_nonneg (by positivity : 0 ≤ ‖p‖ * ‖z‖)]
  calc
    _ ≤ (‖p‖ * ‖z‖) * (‖x‖ * ‖y‖) := mul_le_mul_of_nonneg_left hunit (by positivity)
    _ ≤ _ := by
      calc
        _ = ‖p‖ * ‖z‖ * ‖x‖ * ‖y‖ := by ring
        _ ≤ _ := by gcongr

/-- The actual wedge of two real one-forms has comass at most the product
of the two dual norms, with constant one. -/
theorem oneFormWedge_norm_le (a b : OneForm) :
    ‖wedgeProduct a b (ContinuousLinearMap.mul ℝ ℝ)‖ ≤ ‖a‖ * ‖b‖ := by
  let L := ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  let R := InnerProductSpace.toDual ℝ PoleModel
  let p := R.symm (L.symm a)
  let q := R.symm (L.symm b)
  have ha (x : PoleModel) : a ![x] = ⟪p, x⟫ :=
    (oneForm_as_linear_apply a x).symm.trans
      (InnerProductSpace.toDual_symm_apply (𝕜 := ℝ) (y := L.symm a)).symm
  have hb (x : PoleModel) : b ![x] = ⟪q, x⟫ :=
    (oneForm_as_linear_apply b x).symm.trans
      (InnerProductSpace.toDual_symm_apply (𝕜 := ℝ) (y := L.symm b)).symm
  refine ContinuousAlternatingMap.opNorm_le_bound _ (by positivity) fun v => ?_
  rw [oneFormWedge_eval, ha, ha, hb, hb, Real.norm_eq_abs, Fin.prod_univ_two, ← mul_assoc]
  simpa only [p, q, LinearIsometryEquiv.norm_map] using inner_determinant_le p q (v 0) (v 1)

/-- Pointwise positivity for the full cutoff curvature on the qualifying shell. -/
theorem orientedSquare_pos_of_dyadicCutoff {s ε χ : ℝ} (hs : 0 < s)
    {F₀ Ω : PoleTwoForm} (h₀ : 0 < orientedSquare F₀)
    (hmargin : (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀)
    (hΩ : ‖Ω‖ ≤ ε) (hχ : 0 ≤ χ) (hχ₁ : χ ≤ 1)
    {dχ a : OneForm} (hdχ : ‖dχ‖ ≤ 2 / s) (ha : ‖a‖ ≤ Real.pi * s * ε) :
    0 < orientedSquare (F₀ + χ • Ω + wedgeProduct dχ a (ContinuousLinearMap.mul ℝ ℝ)) := by
  apply orientedSquare_pos_of_norm_sub_lt h₀
  have hχΩ : ‖χ • Ω‖ ≤ ε := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hχ]
    exact (mul_le_of_le_one_left (norm_nonneg Ω) hχ₁).trans hΩ
  have hwedge := (oneFormWedge_norm_le dχ a).trans
    (mul_le_mul hdχ ha (norm_nonneg a) (by positivity))
  have hc : 2 / s * (Real.pi * s * ε) = 2 * Real.pi * ε := by field_simp
  rw [hc] at hwedge
  rw [show F₀ + χ • Ω + wedgeProduct dχ a (ContinuousLinearMap.mul ℝ ℝ) - F₀ =
    χ • Ω + wedgeProduct dχ a (ContinuousLinearMap.mul ℝ ℝ) by abel]
  refine (norm_add_le _ _).trans_lt ?_
  nlinarith

end SmoothPoincare.QAF
