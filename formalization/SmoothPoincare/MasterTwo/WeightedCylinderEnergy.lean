import SmoothPoincare.MasterTwo.WeightedCylinderConnection

/-! # Uniform comparison of the physical coordinate energies on the end
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The two contractions use the actual inverse metric, once for covectors and
twice for covariant first derivatives. Bounds are uniform in all tensors. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Analysis Filter
open scoped Manifold ContDiff Topology Matrix.Norms.Elementwise

namespace SmoothPoincare.MasterTwo

/-- The squared Euclidean component norm on covectors or derivative tensors. -/
def cartesianEnergy {ι : Type*} [Fintype ι] (a : ι → ℝ) : ℝ := ∑ i, a i ^ 2

/-- Contract both component arrays against the supplied fibre Gram matrix. -/
def cartesianContraction {ι : Type*} [Fintype ι] (B : ι → ι → ℝ) (a : ι → ℝ) : ℝ :=
  ∑ i, ∑ j, B i j * a i * a j

private theorem contraction_perturbation {ι : Type*} [Fintype ι] [DecidableEq ι]
    (B : ι → ι → ℝ) (a : ι → ℝ) {ε : ℝ} (hε : 0 ≤ ε)
    (h : ∀ i j, |B i j - (if i = j then 1 else 0)| ≤ ε) :
    |cartesianContraction B a - cartesianEnergy a| ≤ ε * Fintype.card ι * cartesianEnergy a := by
  have heq : cartesianContraction B a - cartesianEnergy a =
      ∑ i, ∑ j, (B i j - (if i = j then 1 else 0)) * a i * a j := by
    simp [cartesianEnergy, cartesianContraction, sub_mul, Finset.sum_sub_distrib, ite_mul, sq]
  rw [heq]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply (Finset.sum_le_sum (fun i _ => Finset.abs_sum_le_sum_abs _ _)).trans
  have hh (i j : ι) : |(B i j - (if i = j then 1 else 0)) * a i * a j| ≤
      ε / 2 * (a i^2 + a j^2) := by
    rw [abs_mul, abs_mul, mul_assoc]
    apply (mul_le_mul_of_nonneg_right (h i j) (mul_nonneg (abs_nonneg _) (abs_nonneg _))).trans
    have hsq := sq_nonneg (|a i| - |a j|)
    have hbase : |a i| * |a j| ≤ (a i^2+a j^2)/2 := by
      nlinarith [sq_abs (a i), sq_abs (a j)]
    linarith [mul_le_mul_of_nonneg_left hbase hε]
  apply (Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => hh i j).trans_eq
  simp [cartesianEnergy, ← Finset.mul_sum, mul_add, Finset.sum_add_distrib]
  ring

private theorem invertGram_tendsto (G : PoleModel → PoleCartesianGram)
    (hG : Tendsto G poleCoordinateInfinity (𝓝 flatCartesianGram)) (i j : Fin 4) :
    Tendsto (fun x => cartesianCometric (G x) i j) poleCoordinateInfinity (𝓝 (flatCartesianGram i j)) := by
  have hm : Matrix.of flatCartesianGram = 1 := by ext k l; rfl
  have h := contDiffAt_inv_of_entries Matrix.of (by intro k l; change ContDiff ℝ ∞ fun Q : PoleCartesianGram => Q k l; fun_prop)
    (x₀ := flatCartesianGram) (by simp [hm]) i j
  simpa [cartesianCometric, hm, flatCartesianGram, Matrix.one_apply, Function.comp_def] using h.continuousAt.tendsto.comp hG

/-- A finite Gram matrix converging entrywise to the identity has uniform two-sided energy bounds. -/
theorem cartesianNearIdentityContraction {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (B : PoleModel → ι → ι → ℝ)
    (h : ∀ i j, Tendsto (fun x => B x i j) poleCoordinateInfinity (𝓝 (if i=j then 1 else 0))) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ a, cartesianEnergy a / 2 ≤ cartesianContraction (B x) a ∧
      cartesianContraction (B x) a ≤ 2 * cartesianEnergy a := by
  let n : ℝ := Fintype.card ι
  have hn : 0 < n := Nat.cast_pos.mpr Fintype.card_pos
  let ε := (2*n)⁻¹
  have hε : 0 < ε := by dsimp [ε]; positivity
  have hh (i j : ι) : ∀ᶠ x in poleCoordinateInfinity, |B x i j - (if i=j then 1 else 0)| ≤ ε := by
    exact ((h i j).eventually (Metric.ball_mem_nhds _ hε)).mono fun x hx =>
      (show |B x i j - _| < ε by simpa [Real.dist_eq] using hx).le
  filter_upwards [eventually_all.mpr fun i => eventually_all.mpr (hh i)] with x hx
  intro a
  have he := abs_le.mp (contraction_perturbation (B x) a hε.le hx)
  have heps : ε * (Fintype.card ι : ℝ) = 1/2 := by change (2*n)⁻¹ * n = _; field_simp [hn.ne']
  rw [heps] at he
  have ha : 0 ≤ cartesianEnergy a := Finset.sum_nonneg fun _ _ => sq_nonneg _
  constructor <;> linarith [he.1, he.2]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]

/-- In the physical Cartesian coframe the one-form and derivative-tensor contractions
are simultaneously comparable to the component norms, for every pair of tensors. -/
theorem markedFibreEnergy_bounds (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    let G := invertedCartesianGram g C
    let B := fun x (i j : Fin 4 × Fin 4) => cartesianCometric (G x) i.1 j.1 *
        cartesianCometric (G x) i.2 j.2
    ∀ᶠ x in poleCoordinateInfinity, ∀ a : Fin 4 → ℝ, ∀ w : Fin 4 × Fin 4 → ℝ,
      (cartesianEnergy a + cartesianEnergy w) / 2 ≤
        cartesianContraction (cartesianCometric (G x)) a + cartesianContraction (B x) w ∧
      cartesianContraction (cartesianCometric (G x)) a + cartesianContraction (B x) w ≤
        2 * (cartesianEnergy a + cartesianEnergy w) := by
  let G := invertedCartesianGram g C
  obtain ⟨A, _, he⟩ := invertedCartesianGram_bounds g C F hn ho
  have hG : Tendsto G poleCoordinateInfinity (𝓝 flatCartesianGram) := by
    rw [← tendsto_sub_nhds_zero_iff, tendsto_zero_iff_norm_tendsto_zero]
    apply squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) (he.mono fun _ h => h.1)
    have ht : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_comap
    simpa using (ht.pow 2).const_mul A
  let B := fun x (i j : Fin 4 × Fin 4) => cartesianCometric (G x) i.1 j.1 * cartesianCometric (G x) i.2 j.2
  have h₂ (i j : Fin 4 × Fin 4) : Tendsto (fun x => B x i j) poleCoordinateInfinity (𝓝 (if i=j then 1 else 0)) := by
    have h := (invertGram_tendsto G hG i.1 j.1).mul (invertGram_tendsto G hG i.2 j.2)
    convert h using 2
    rcases i with ⟨i,k⟩
    rcases j with ⟨j,l⟩
    by_cases hij : i=j <;> by_cases hkl : k=l <;> simp [flatCartesianGram, hij, hkl]
  filter_upwards [cartesianNearIdentityContraction _ (invertGram_tendsto G hG), cartesianNearIdentityContraction B h₂] with x hx hy
  intro a w
  constructor <;> linarith [(hx a).1, (hx a).2, (hy w).1, (hy w).2]


private theorem shear_energy_le (a : Fin 4 → ℝ) (w c : Fin 4 × Fin 4 → ℝ)
    (hc : ∀ ij, (c ij)^2 ≤ cartesianEnergy a) :
    cartesianEnergy (fun ij => w ij - c ij) ≤ 2 * cartesianEnergy w + 32 * cartesianEnergy a := by
  have he (ij : Fin 4 × Fin 4) : (w ij - c ij)^2 ≤ 2*(w ij)^2 + 2*cartesianEnergy a := by
    nlinarith [sq_nonneg (w ij + c ij), hc ij]
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun ij _ => he ij)
  simp [cartesianEnergy, Finset.sum_add_distrib, ← Finset.mul_sum, ← mul_assoc] at hs ⊢
  linarith

/-- With value components a and scaled ordinary derivative components w, include the
actual inverse Gram contractions, determinant density, and the Gram-formula connection
correction. Both bounds hold on one exterior for every first jet and hence after
multiplication by the common positive cylindrical weight. -/
theorem markedCoordinateSobolevEnergy_bounds (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    let G := invertedCartesianGram g C
    ∀ᶠ x in poleCoordinateInfinity, ∀ a : Fin 4 → ℝ, ∀ w : Fin 4 × Fin 4 → ℝ,
      let b := fun ij : Fin 4 × Fin 4 => w ij - ∑ l, scaledCartesianChristoffel G x l ij.1 ij.2 * a l
      let B := fun i j : Fin 4 × Fin 4 => cartesianCometric (G x) i.1 j.1 * cartesianCometric (G x) i.2 j.2
      let E := cartesianVolumeRatio (G x) *
        (cartesianContraction (cartesianCometric (G x)) a + cartesianContraction B b)
      (cartesianEnergy a + cartesianEnergy w) / 132 ≤ E ∧ E ≤ 132 * (cartesianEnergy a + cartesianEnergy w) := by
  let G := invertedCartesianGram g C
  obtain ⟨K, _, hK⟩ := markedConnectionCorrection_bound g C F hn ho
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  have ht : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_comap
  have hk : ∀ᶠ x in poleCoordinateInfinity, K * ‖x‖⁻¹^2 < 1 :=
    (show Tendsto (fun x : PoleModel => K * ‖x‖⁻¹^2) poleCoordinateInfinity (𝓝 0) by
      simpa using (ht.pow 2).const_mul K).eventually_lt_const zero_lt_one
  filter_upwards [hK, hk, hρ, markedFibreEnergy_bounds g C F hn ho] with x hKx hkx hr hf
  intro a w
  let c := fun ij : Fin 4 × Fin 4 => ∑ l, scaledCartesianChristoffel G x l ij.1 ij.2 * a l
  let b := fun ij => w ij - c ij
  have ha : 0 ≤ cartesianEnergy a := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hw : 0 ≤ cartesianEnergy w := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hb : 0 ≤ cartesianEnergy b := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hsup : ‖a‖ ≤ Real.sqrt (cartesianEnergy a) := by
    apply (pi_norm_le_iff_of_nonneg (Real.sqrt_nonneg _)).mpr
    intro i
    rw [Real.norm_eq_abs, ← Real.sqrt_sq_eq_abs]
    exact Real.sqrt_le_sqrt (Finset.single_le_sum (f := fun j => a j ^ 2) (fun j _ => sq_nonneg _) (Finset.mem_univ i))
  have hc (ij : Fin 4 × Fin 4) : (c ij)^2 ≤ cartesianEnergy a := by
    have hh := (hKx a ij.1 ij.2).trans ((mul_le_of_le_one_left (norm_nonneg _) hkx.le).trans hsup)
    change |c ij| ≤ _ at hh
    nlinarith [sq_abs (c ij), Real.sq_sqrt ha, pow_le_pow_left₀ (abs_nonneg (c ij)) hh 2]
  have hforward := shear_energy_le a w c hc
  have hback := shear_energy_le a b (fun ij => -c ij) (fun ij => by simpa using hc ij)
  change cartesianEnergy b ≤ _ at hforward
  simp only [b, sub_neg_eq_add, sub_add_cancel] at hback
  have he := hf a b
  have hp := mul_le_mul hr.1 he.1 (show 0 ≤ (cartesianEnergy a + cartesianEnergy b)/2 by positivity)
    (show 0 ≤ cartesianVolumeRatio (G x) by linarith [hr.1])
  have hen := (show 0 ≤ (cartesianEnergy a + cartesianEnergy b)/2 by positivity).trans he.1
  have hq := mul_le_mul hr.2.1 he.2 hen (by norm_num : (0:ℝ) ≤ 2)
  dsimp only
  constructor <;> linarith

end SmoothPoincare.MasterTwo
