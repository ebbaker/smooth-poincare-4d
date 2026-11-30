import SmoothPoincare.MasterTwo.WeightedChiralCoefficients
import Mathlib.LinearAlgebra.Matrix.ToLin

/-! # Uniform chiral coefficient estimates on the marked inverted end
Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
Actual execution model and effort unavailable. Input checkout `75adc0e`.
Both the six wedge-input coefficients and the three output coefficients use
fixed Cartesian product norms. The estimate quantifies over every input on one tail.
-/

noncomputable section
open Bundle DifferentialGeometry Filter Matrix
open scoped Manifold ContDiff Topology BigOperators

namespace SmoothPoincare.MasterTwo

private def leadingCoordinates : (Fin 6 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) where
  toFun u i := u (i.castLE (by decide))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private def chiralOutputLinear (Q : PoleCartesianGram) : (Fin 6 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) :=
  let M := Matrix.of (cartesianExteriorCometric Q)
  let P := (2 : ℝ)⁻¹ • (LinearMap.id +
    (cartesianVolumeRatio Q • flatCoordinateStar).comp M.mulVecLin)
  (2 : ℝ) • ((cartesianProjectedFrame Q)⁻¹.mulVecLin.comp (leadingCoordinates.comp P))

private theorem chiralOutputLinear_apply (Q : PoleCartesianGram) (u : Fin 6 → ℝ) :
    chiralOutputLinear Q u = cartesianChiralOutput Q u := by
  have hp : ((2 : ℝ)⁻¹ • (u + cartesianVolumeRatio Q • flatCoordinateStar
      ((Matrix.of (cartesianExteriorCometric Q)).mulVec u))) = cartesianEndNegativePart Q u := by
    funext i
    change (2 : ℝ)⁻¹ * (u i + cartesianVolumeRatio Q * flatCoordinateStar
      (fun a => ∑ b, cartesianExteriorCometric Q a b * u b) i) = _
    rw [cartesianEndNegativePart, div_eq_inv_mul]
  change (2 : ℝ) • (cartesianProjectedFrame Q)⁻¹.mulVec
    (leadingCoordinates ((2 : ℝ)⁻¹ • (u + cartesianVolumeRatio Q • flatCoordinateStar
      ((Matrix.of (cartesianExteriorCometric Q)).mulVec u)))) = _
  rw [hp]
  rfl

/-- The matrix of the chiral row on the six elementary Cartesian wedge inputs. -/
def cartesianChiralCoefficientMatrix (Q : PoleCartesianGram) : Matrix (Fin 3) (Fin 6) ℝ :=
  Matrix.of (fun i j => cartesianChiralOutput Q (Pi.single j 1) i)

/-- The six tested columns reconstruct the chiral output on an arbitrary wedge input. -/
theorem cartesianChiralCoefficientMatrix_mulVec (Q : PoleCartesianGram) (u : Fin 6 → ℝ) :
    (cartesianChiralCoefficientMatrix Q).mulVec u = cartesianChiralOutput Q u := by
  have hu : (∑ j, u j • Pi.single j (1 : ℝ)) = u := by
    funext j
    simp [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite]
  rw [← chiralOutputLinear_apply]
  nth_rw 2 [← hu]
  rw [map_sum]
  simp only [map_smul, chiralOutputLinear_apply]
  funext i
  simp only [cartesianChiralCoefficientMatrix, Matrix.mulVec, dotProduct, Matrix.of_apply,
    Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  exact Finset.sum_congr rfl (fun _ _ => mul_comm _ _)

private theorem mulVec_sub_norm_le_of_entries (A B : Matrix (Fin 3) (Fin 6) ℝ)
    {k : ℝ} (hk : 0 ≤ k) (h : ∀ i j, |A i j - B i j| ≤ k) (u : Fin 6 → ℝ) :
    ‖A.mulVec u - B.mulVec u‖ ≤ 6 * k * ‖u‖ := by
  refine (pi_norm_le_iff_of_nonneg (by positivity)).mpr fun i => ?_
  have he : (A.mulVec u - B.mulVec u) i = ∑ j, (A i j - B i j) * u j := by
    simp only [Pi.sub_apply, Matrix.mulVec, dotProduct, sub_mul, Finset.sum_sub_distrib]
  rw [he, Real.norm_eq_abs]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  calc
    _ ≤ ∑ _ : Fin 6, k * ‖u‖ := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      exact mul_le_mul (h i j) (by simpa [Real.norm_eq_abs] using norm_le_pi_norm u j)
        (abs_nonneg _) hk
    _ = _ := by simp [mul_assoc]

section Marked

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]

/-- One constant and one tail control the complete chiral coefficient matrix
and each Cartesian first derivative. The same constant controls the three
outputs for every wedge input, after its input norm is factored out. -/
theorem markedChiralCoefficient_uniform (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    let G := invertedCartesianGram g C
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity,
      IsUnit (cartesianProjectedFrame (G x)).det ∧
      (∀ i j, |cartesianChiralCoefficientMatrix (G x) i j -
          cartesianChiralCoefficientMatrix flatCartesianGram i j| ≤ K * ‖x‖⁻¹ ^ 2 ∧
        ‖fderiv ℝ ((fun Q => cartesianChiralCoefficientMatrix Q i j) ∘ G) x‖ ≤ K * ‖x‖⁻¹ ^ 3) ∧
      ∀ u : Fin 6 → ℝ, ‖cartesianChiralOutput (G x) u - cartesianChiralOutput flatCartesianGram u‖ ≤
        K * ‖x‖⁻¹ ^ 2 * ‖u‖ := by
  let G := invertedCartesianGram g C
  have h (i : Fin 3) (j : Fin 6) := markedChiralCoefficient_bounds g C F hn ho (Pi.single j 1) i
  choose K hK hcol using h
  let B := ∑ i, ∑ j, K i j
  have hB : 0 ≤ B := Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => hK i j))
  have hmax (i : Fin 3) (j : Fin 6) : K i j ≤ B :=
    (Finset.single_le_sum (fun k _ => hK i k) (Finset.mem_univ j)).trans
      (Finset.single_le_sum (fun k _ => Finset.sum_nonneg (fun l _ => hK k l)) (Finset.mem_univ i))
  have ht := Filter.eventually_all.mpr (fun i => Filter.eventually_all.mpr (hcol i))
  refine ⟨6 * B, by positivity, ?_⟩
  filter_upwards [ht] with x hx
  have hentry (i : Fin 3) (j : Fin 6) :
      |cartesianChiralCoefficientMatrix (G x) i j - cartesianChiralCoefficientMatrix flatCartesianGram i j| ≤
        B * ‖x‖⁻¹ ^ 2 := by
    change |cartesianChiralOutput (G x) (Pi.single j 1) i -
      cartesianChiralOutput flatCartesianGram (Pi.single j 1) i| ≤ _
    rw [cartesianChiralOutput_flat]
    exact (hx i j).2.1.trans (mul_le_mul_of_nonneg_right (hmax i j) (sq_nonneg _))
  have hBK : B ≤ 6 * B := by linarith
  refine ⟨(hx 0 0).1, fun i j => ⟨(hentry i j).trans
    (mul_le_mul_of_nonneg_right hBK (sq_nonneg _)), ?_⟩, fun u => ?_⟩
  · exact (hx i j).2.2.trans (mul_le_mul_of_nonneg_right ((hmax i j).trans hBK) (by positivity))
  · rw [← cartesianChiralCoefficientMatrix_mulVec, ← cartesianChiralCoefficientMatrix_mulVec]
    simpa only [mul_assoc] using mulVec_sub_norm_le_of_entries _ _ (by positivity) hentry u

/-- All Cartesian scalar principal entries, the cylindrical scalar drift,
and the three chiral rows admit the same constant on a common marked tail. -/
theorem markedGaugeAndChiralCoefficient_uniform
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    let G := invertedCartesianGram g C
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity,
      (1 / 2 : ℝ) ≤ cartesianVolumeRatio (G x) ∧ cartesianVolumeRatio (G x) ≤ 2 ∧
      IsUnit (cartesianProjectedFrame (G x)).det ∧
      (∀ i j, |cartesianCometric (G x) i j - flatCartesianGram i j| ≤ K * ‖x‖⁻¹ ^ 2) ∧
      (∀ j, |cylindricalGaugeDrift G j x| ≤ K * ‖x‖⁻¹ ^ 2) ∧
      (∀ i j, |cartesianChiralCoefficientMatrix (G x) i j -
          cartesianChiralCoefficientMatrix flatCartesianGram i j| ≤ K * ‖x‖⁻¹ ^ 2 ∧
        ‖fderiv ℝ ((fun Q => cartesianChiralCoefficientMatrix Q i j) ∘ G) x‖ ≤ K * ‖x‖⁻¹ ^ 3) ∧
      ∀ u : Fin 6 → ℝ, ‖cartesianChiralOutput (G x) u - cartesianChiralOutput flatCartesianGram u‖ ≤
        K * ‖x‖⁻¹ ^ 2 * ‖u‖ := by
  have hs (i j : Fin 4) := markedGaugeCoefficient_bounds g C F hn ho i j
  choose L hL hscalar using hs
  obtain ⟨A, hA, hchiral⟩ := markedChiralCoefficient_uniform g C F hn ho
  let B := ∑ i, ∑ j, L i j
  have hB : 0 ≤ B := Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => hL i j))
  have hmax (i j : Fin 4) : L i j ≤ B :=
    (Finset.single_le_sum (fun k _ => hL i k) (Finset.mem_univ j)).trans
      (Finset.single_le_sum (fun k _ => Finset.sum_nonneg (fun l _ => hL k l)) (Finset.mem_univ i))
  have ht := Filter.eventually_all.mpr (fun i => Filter.eventually_all.mpr (hscalar i))
  have hAB : A ≤ A + B := by linarith
  have hBA : B ≤ A + B := by linarith
  refine ⟨A + B, by positivity, ?_⟩
  filter_upwards [ht, hchiral] with x sx cx
  obtain ⟨hlo, hhi, _, _⟩ := sx 0 0
  obtain ⟨hdet, hentry, houtput⟩ := cx
  refine ⟨hlo, hhi, hdet, fun i j => ?_, fun j => ?_, fun i j => ?_, fun u => ?_⟩
  · exact (sx i j).2.2.1.trans (mul_le_mul_of_nonneg_right ((hmax i j).trans hBA) (sq_nonneg _))
  · exact (sx 0 j).2.2.2.trans (mul_le_mul_of_nonneg_right ((hmax 0 j).trans hBA) (sq_nonneg _))
  · exact ⟨(hentry i j).1.trans (mul_le_mul_of_nonneg_right hAB (sq_nonneg _)),
      (hentry i j).2.trans (mul_le_mul_of_nonneg_right hAB (by positivity))⟩
  · exact (houtput u).trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hAB (sq_nonneg _)) (norm_nonneg _))

end Marked

end SmoothPoincare.MasterTwo
