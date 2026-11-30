import SmoothPoincare.MasterTwo.WeightedCylinderComparison

/-! # The covector connection correction in the cylindrical first jet
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
All coefficient estimates use the marked inverse-chart Gram matrix. -/
noncomputable section
open Bundle DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

private def metricPartial (G : PoleModel → PoleCartesianGram) (x : PoleModel) (i j k : Fin 4) : ℝ :=
  fderiv ℝ G x (EuclideanSpace.single i 1) j k

/-- The Cartesian Levi-Civita formula on a covector is ∂ᵢaⱼ−Γˡᵢⱼ aₗ.
This coefficient includes the factor r from the scaled derivative. -/
def scaledCartesianChristoffel (G : PoleModel → PoleCartesianGram) (x : PoleModel) (l i j : Fin 4) : ℝ :=
  (‖x‖ / 2) * ∑ k : Fin 4, cartesianCometric (G x) l k *
    (metricPartial G x i j k + metricPartial G x j i k - metricPartial G x k i j)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]

/-- Simultaneous on every covector and every direction on the far end, the connection
correction in r∇ is bounded by K r⁻² times the Cartesian coefficient norm. -/
theorem markedConnectionCorrection_bound (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    let G := invertedCartesianGram g C
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity, ∀ a : Fin 4 → ℝ, ∀ i j : Fin 4,
      |∑ l, scaledCartesianChristoffel G x l i j * a l| ≤ K * ‖x‖⁻¹ ^ 2 * ‖a‖ := by
  let G := invertedCartesianGram g C
  obtain ⟨A, hA, hjet⟩ := invertedCartesianGram_bounds g C F hn ho
  have hinv (i j : Fin 4) : ∀ᶠ x in poleCoordinateInfinity, |cartesianCometric (G x) i j| ≤ 2 := by
    obtain ⟨B, _, h⟩ := markedGaugeCoefficient_bounds g C F hn ho i j
    have hzero : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_comap
    have hsmall := (show Tendsto (fun x : PoleModel => B * ‖x‖⁻¹ ^ 2) poleCoordinateInfinity (𝓝 0) by
      simpa using (hzero.pow 2).const_mul B).eventually_lt_const zero_lt_one
    filter_upwards [h, hsmall] with x hx hxs
    have he := abs_lt.mp (hx.2.2.1.trans_lt hxs)
    change |cartesianCometric (invertedCartesianGram g C x) i j| ≤ 2
    unfold flatCartesianGram at he
    split at he <;> exact abs_le.mpr ⟨by linarith [he.1], by linarith [he.2]⟩
  refine ⟨48 * A, by positivity, ?_⟩
  filter_upwards [hjet, Filter.eventually_all.mpr (fun i => Filter.eventually_all.mpr (hinv i)),
    Filter.Eventually.comap (eventually_gt_atTop (0 : ℝ)) (fun x : PoleModel => ‖x‖)] with x hx hi hpos
  let D := A * ‖x‖⁻¹ ^ 3
  have hD : 0 ≤ D := by dsimp [D]; positivity
  have hp (i j k : Fin 4) : |metricPartial G x i j k| ≤ D := by
    let w := fderiv ℝ G x (EuclideanSpace.single i 1)
    apply (norm_le_pi_norm (w j) k).trans ((norm_le_pi_norm w j).trans ?_)
    apply le_trans _ hx.2.1
    simpa using (fderiv ℝ G x).le_opNorm (EuclideanSpace.single i 1)
  have hΓ (l i j : Fin 4) : |scaledCartesianChristoffel G x l i j| ≤ 12 * A * ‖x‖⁻¹ ^ 2 := by
    have hz (k : Fin 4) : |metricPartial G x i j k + metricPartial G x j i k - metricPartial G x k i j| ≤ 3 * D := by
      apply (abs_sub _ _).trans
      linarith [abs_add_le (metricPartial G x i j k) (metricPartial G x j i k), hp i j k, hp j i k, hp k i j]
    have hsum := Finset.sum_le_sum (s := Finset.univ) (fun (k : Fin 4) _ =>
      mul_le_mul (hi l k) (hz k) (abs_nonneg _) (by norm_num))
    rw [scaledCartesianChristoffel, abs_mul, abs_of_nonneg (by positivity : 0 ≤ ‖x‖ / 2)]
    apply (mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) (by positivity)).trans
    simp only [abs_mul]
    apply (mul_le_mul_of_nonneg_left hsum (by positivity : 0 ≤ ‖x‖ / 2)).trans_eq
    simp [D]; field_simp [ne_of_gt hpos]; ring
  intro a i j
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  simp only [abs_mul]
  apply (Finset.sum_le_sum (fun l _ =>
    mul_le_mul (hΓ l i j) (norm_le_pi_norm a l) (abs_nonneg _) (by positivity))).trans_eq
  simp; ring

end SmoothPoincare.MasterTwo
