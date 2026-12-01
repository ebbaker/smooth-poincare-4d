import SmoothPoincare.MasterTwo.CompactSimplexFaces
import SmoothPoincare.MasterTwo.TetrahedronFaceIntegrals
import SmoothPoincare.MasterTwo.TetrahedronFlux
import SmoothPoincare.MasterTwo.TrianglePullback

/-! # Stokes on smooth singular tetrahedra

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Actual serving model and effort unavailable.
-/

open AlgebraicTopology CategoryTheory DifferentialGeometry MeasureTheory Set
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

/-- Stokes for a smooth singular tetrahedron, with the simplicial order on all four faces. -/
theorem smoothSingularSimplexIntegral_stokes_two (a : DifferentialForm I M 2)
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋3⦌) :
    smoothSingularSimplexIntegral a.exteriorDerivative σ =
      ∑ i : Fin 4, (-1 : ℝ) ^ i.val *
        smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ i σ) := by
  obtain ⟨U, f, hU, hD, hf, heq⟩ := smoothSingularSimplexParam_exists_extension σ
  let B := tetrahedronPullbackComponent a f
  let F : Fin 3 → (Fin 3 → ℝ) → ℝ := ![B 1 2, -B 0 2, B 0 1]
  have hB (i j : Fin 3) : ContDiffOn ℝ 1 (B i j) (reducedBarycentricSimplex 3) :=
    ((tetrahedronPullbackComponent_contDiffOn a hU hf i j).mono hD).of_le (by simp)
  have hF (i : Fin 3) : ContDiffOn ℝ 1 (F i) (reducedBarycentricSimplex 3) := by
    fin_cases i
    · exact hB 1 2
    · exact (hB 0 2).neg
    · exact hB 0 1
  have hdensity : smoothSingularSimplexIntegral a.exteriorDerivative σ =
      ∫ z in reducedBarycentricSimplex 3,
        ∑ i : Fin 3, fderivWithin ℝ (F i) (reducedBarycentricSimplex 3) z (Pi.single i 1) := by
    rw [smoothSingularTetrahedronIntegral_exteriorDerivative a σ hU hD hf heq]
    apply setIntegral_congr_fun (measurableSet_reducedBarycentricSimplex 3)
    intro z hz
    simp only [Fin.sum_univ_three]
    change _ =
      fderivWithin ℝ (B 1 2) (reducedBarycentricSimplex 3) z (Pi.single 0 1) +
      fderivWithin ℝ (-B 0 2) (reducedBarycentricSimplex 3) z (Pi.single 1 1) +
      fderivWithin ℝ (B 0 1) (reducedBarycentricSimplex 3) z (Pi.single 2 1)
    rw [fderivWithin_neg (uniqueDiffOn_reducedBarycentricSimplex 3 z hz)]
    simp only [neg_apply, sub_eq_add_neg]
    rfl
  have htop (z : Fin 3 → ℝ) : (∑ i : Fin 3, F i z) = B 1 2 z - B 0 2 z + B 0 1 z := by
    rw [Fin.sum_univ_three]
    change B 1 2 z + -(B 0 2 z) + B 0 1 z = _
    rw [sub_eq_add_neg]
  have hins0 (x : Fin 2 → ℝ) : (0 : Fin 3).insertNth 0 x = ![0, x 0, x 1] := by
    ext i
    fin_cases i <;> rfl
  have hins1 (x : Fin 2 → ℝ) : (1 : Fin 3).insertNth 0 x = ![x 0, 0, x 1] := by
    ext i
    fin_cases i <;> rfl
  have hins2 (x : Fin 2 → ℝ) : (2 : Fin 3).insertNth 0 x = ![x 0, x 1, 0] := by
    ext i
    fin_cases i <;> rfl
  rw [hdensity, integral_divergence_reducedBarycentricSimplex_three F hF, Fin.sum_univ_four,
    smoothSingularSimplexIntegral_tetrahedron_face_zero a σ f hU hD hf heq,
    smoothSingularSimplexIntegral_tetrahedron_face_one a σ f hU hD hf heq,
    smoothSingularSimplexIntegral_tetrahedron_face_two a σ f hU hD hf heq,
    smoothSingularSimplexIntegral_tetrahedron_face_three a σ f hU hD hf heq]
  simp_rw [htop, Fin.sum_univ_three, hins0, hins1, hins2]
  change
    (∫ x in reducedBarycentricSimplex 2, B 1 2 ![1 - (x 0 + x 1), x 0, x 1] -
      B 0 2 ![1 - (x 0 + x 1), x 0, x 1] + B 0 1 ![1 - (x 0 + x 1), x 0, x 1]) -
      ((∫ x in reducedBarycentricSimplex 2, B 1 2 ![0, x 0, x 1]) +
       (∫ x in reducedBarycentricSimplex 2, -(B 0 2 ![x 0, 0, x 1])) +
       (∫ x in reducedBarycentricSimplex 2, B 0 1 ![x 0, x 1, 0])) = _
  simp only [integral_neg]
  norm_num [Fin.val_natCast, B]
  ring

/-- Degree-two Stokes on the real smooth singular chain complex of the original carrier. -/
theorem integrateSmoothRealSingularChains_stokes_two (a : DifferentialForm I M 2) :
    integrateSmoothRealSingularChains a.exteriorDerivative =
      (smoothRealSingularChains I M).d 3 2 ≫ integrateSmoothRealSingularChains a :=
  integrateSmoothRealSingularChains_stokes_of_simplex a (smoothSingularSimplexIntegral_stokes_two a)

end SmoothPoincare.MasterTwo
