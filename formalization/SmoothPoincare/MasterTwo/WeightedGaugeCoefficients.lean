import SmoothPoincare.MasterTwo.WeightedInvertedMetric
import DifferentialGeometry.Analysis.Calculus.Inverse.MatrixSmoothness

/-! # The rescaled principal and divergence coefficients in the marked end coordinates
Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
The Cartesian divergence formula uses the determinant density and the inverse metric.
The coefficient bounds are on the actual inverted Gram matrix. -/
noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Analysis Filter Set
open scoped Manifold ContDiff Topology Matrix.Norms.Elementwise

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]

private theorem invRadius_tendsto :
    Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
  tendsto_inv_atTop_zero.comp (tendsto_comap : Tendsto (fun x : PoleModel => ‖x‖) _ _)

/-- Every smooth function of the physical Gram matrix has quadratic convergence and
a cubically decaying first Cartesian derivative, uniformly over the full sphere. -/
theorem smooth_invertedGram_bounds
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (Φ : PoleCartesianGram → V)
    (hs : ContDiffAt ℝ 1 Φ flatCartesianGram) :
    let G := invertedCartesianGram g C
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity,
      ‖Φ (G x) - Φ flatCartesianGram‖ ≤ K * ‖x‖⁻¹ ^ 2 ∧
      ‖fderiv ℝ (Φ ∘ G) x‖ ≤ K * ‖x‖⁻¹ ^ 3 := by
  let G := invertedCartesianGram g C
  obtain ⟨A, hA, he⟩ := invertedCartesianGram_bounds g C F hn ho
  have hconv : Tendsto G poleCoordinateInfinity (𝓝 flatCartesianGram) := by
    rw [← tendsto_sub_nhds_zero_iff, tendsto_zero_iff_norm_tendsto_zero]
    apply squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _)
      (he.mono fun _ h => h.1)
    simpa using (invRadius_tendsto.pow 2).const_mul A
  obtain ⟨B, hB, hlocal⟩ := (hs.differentiableAt one_ne_zero).isBigO_sub.exists_pos
  let D := ‖fderiv ℝ Φ flatCartesianGram‖ + 1
  have hbound : ∀ᶠ y in 𝓝 flatCartesianGram, ‖fderiv ℝ Φ y‖ < D :=
    (hs.continuousAt_fderiv (by simp)).norm.eventually_lt_const (by dsimp [D]; linarith)
  refine ⟨max B D * A, by positivity, ?_⟩
  filter_upwards [he, hconv.eventually hlocal.bound, hconv.eventually hbound,
    hconv.eventually (hs.eventually (by simp))] with x hx h₀ h₁ hreg
  refine ⟨h₀.trans ?_, ?_⟩
  · exact (mul_le_mul (le_max_left ..) hx.1 (norm_nonneg _) (hB.le.trans (le_max_left ..))).trans_eq
      (by ring)
  · rw [fderiv_comp x (hreg.differentiableAt one_ne_zero) hx.2.2]
    apply ((fderiv ℝ Φ (G x)).opNorm_comp_le _).trans
    exact (mul_le_mul (h₁.le.trans (le_max_right ..)) hx.2.1 (norm_nonneg _)
      (hB.le.trans (le_max_left ..))).trans_eq (by ring)

/-- Physical density relative to Cartesian volume. -/
def cartesianVolumeRatio (G : PoleCartesianGram) : ℝ := Real.sqrt (Matrix.of G).det

/-- Coefficient of the derivative of a covector in its metric divergence. -/
def cartesianCometric (G : PoleCartesianGram) (i j : Fin 4) : ℝ := (Matrix.of G)⁻¹ i j

/-- The flux density in the negative-divergence formula. -/
def cartesianGaugeFlux (G : PoleCartesianGram) (i j : Fin 4) : ℝ :=
  cartesianVolumeRatio G * cartesianCometric G i j

private theorem flat_matrix : Matrix.of flatCartesianGram = 1 := by
  ext i j; rfl

private theorem density_flat : cartesianVolumeRatio flatCartesianGram = 1 := by
  simp [cartesianVolumeRatio, flat_matrix]

private theorem density_smooth : ContDiffAt ℝ ∞ cartesianVolumeRatio flatCartesianGram := by
  have h : ContDiff ℝ ∞ (fun G : PoleCartesianGram => (Matrix.of G).det) :=
    contDiff_det_of_entries _ (by intro i j; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G i j; fun_prop)
  exact h.contDiffAt.sqrt (by simp [flat_matrix])

private theorem cometric_smooth (i j : Fin 4) : ContDiffAt ℝ ∞
    (fun G => cartesianCometric G i j) flatCartesianGram :=
  contDiffAt_inv_of_entries _ (by intro k l; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G k l; fun_prop)
    (by simp [flat_matrix]) i j

/-- The Cartesian zeroth-order coefficient on a covector component in r d*. -/
def cylindricalGaugeDrift (G : PoleModel → PoleCartesianGram) (j : Fin 4) (x : PoleModel) : ℝ :=
  -(‖x‖ / cartesianVolumeRatio (G x)) * ∑ i : Fin 4,
    fderiv ℝ ((fun Q => cartesianGaugeFlux Q i j) ∘ G) x (EuclideanSpace.single i 1)

/-- For the original normal chart, the density stays uniformly positive, the inverse
metric differs from its Euclidean value by O(r⁻²), and the zeroth-order scalar row
in the r-scaled divergence is O(r⁻²). -/
theorem markedGaugeCoefficient_bounds (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) (i j : Fin 4) :
    let G := invertedCartesianGram g C
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity,
      (1/2 : ℝ) ≤ cartesianVolumeRatio (G x) ∧ cartesianVolumeRatio (G x) ≤ 2 ∧
      |cartesianCometric (G x) i j - flatCartesianGram i j| ≤ K * ‖x‖⁻¹ ^ 2 ∧
      |cylindricalGaugeDrift G j x| ≤ K * ‖x‖⁻¹ ^ 2 := by
  let G := invertedCartesianGram g C
  obtain ⟨A, hA, ha⟩ := smooth_invertedGram_bounds g C F hn ho (fun Q => cartesianCometric Q i j)
    ((cometric_smooth i j).of_le (by simp))
  obtain ⟨B, _, hb⟩ := smooth_invertedGram_bounds g C F hn ho _ (density_smooth.of_le (by simp))
  have hflux (k : Fin 4) := smooth_invertedGram_bounds g C F hn ho
    (fun Q => cartesianGaugeFlux Q k j) ((density_smooth.mul (cometric_smooth k j)).of_le (by simp))
  choose K hK hdf using hflux
  have hsmall : ∀ᶠ x in poleCoordinateInfinity, B * ‖x‖⁻¹ ^ 2 < 1/2 :=
    (show Tendsto (fun x : PoleModel => B * ‖x‖⁻¹ ^ 2) poleCoordinateInfinity (𝓝 0) by
      simpa using (invRadius_tendsto.pow 2).const_mul B).eventually_lt_const (by norm_num)
  have hflat : cartesianCometric flatCartesianGram i j = flatCartesianGram i j := by
    simp [cartesianCometric, flat_matrix, flatCartesianGram, Matrix.one_apply]
  let S := ∑ k, K k
  have hS : 0 ≤ S := Finset.sum_nonneg fun k _ => hK k
  refine ⟨max A (2*S), hA.trans (le_max_left ..), ?_⟩
  filter_upwards [ha, hb, hsmall, (Filter.eventually_all.mpr hdf),
    Filter.Eventually.comap (eventually_gt_atTop (0 : ℝ)) (fun x : PoleModel => ‖x‖)] with x ax bx sx df xp
  have hρ := bx.1.trans_lt sx
  rw [density_flat, Real.norm_eq_abs, abs_lt] at hρ
  have hlo : 1 / 2 ≤ cartesianVolumeRatio (G x) := by dsimp [G]; linarith [hρ.1]
  have hhi : cartesianVolumeRatio (G x) ≤ 2 := by dsimp [G]; linarith [hρ.2]
  refine ⟨hlo, hhi, ?_, ?_⟩
  · exact (hflat ▸ ax.1).trans (mul_le_mul_of_nonneg_right (le_max_left ..) (sq_nonneg _))
  · have hsum : |∑ k : Fin 4, fderiv ℝ ((fun Q => cartesianGaugeFlux Q k j) ∘ G) x
        (EuclideanSpace.single k 1)| ≤ S * ‖x‖⁻¹ ^ 3 := by
      apply (Finset.abs_sum_le_sum_abs _ _).trans
      rw [Finset.sum_mul]
      apply Finset.sum_le_sum
      intro k _
      apply le_trans _ (df k).2
      simpa using (fderiv ℝ ((fun Q => cartesianGaugeFlux Q k j) ∘ G) x).le_opNorm (EuclideanSpace.single k 1)
    have hfrac : ‖x‖ / cartesianVolumeRatio (G x) ≤ 2 * ‖x‖ := by
      apply (div_le_iff₀ (by linarith : 0 < cartesianVolumeRatio (G x))).mpr
      nlinarith [mul_le_mul_of_nonneg_left hlo (norm_nonneg x)]
    rw [cylindricalGaugeDrift, abs_mul, abs_neg, abs_of_nonneg (div_nonneg (norm_nonneg _) (by linarith))]
    apply (mul_le_mul hfrac hsum (abs_nonneg _) (by positivity)).trans
    have hcancel : 2 * ‖x‖ * (S * ‖x‖⁻¹ ^ 3) = (2*S) * ‖x‖⁻¹ ^ 2 := by field_simp [ne_of_gt xp]
    rw [hcancel]
    exact mul_le_mul_of_nonneg_right (le_max_right ..) (sq_nonneg _)

end SmoothPoincare.MasterTwo
