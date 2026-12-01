import SmoothPoincare.MasterTwo.SimplexCoordinateFlux
import SmoothPoincare.MasterTwo.TriangleEdgeIntegrals

/-! # Green's formula on the reduced barycentric triangle

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e`. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

noncomputable section

open MeasureTheory Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

private abbrev triangle := reducedBarycentricSimplex 2

private theorem triangle_mem_vec (x y : ℝ) :
    ![x, y] ∈ triangle ↔ 0 ≤ x ∧ 0 ≤ y ∧ x + y ≤ 1 := by
  simp [triangle, reducedBarycentricSimplex, Fin.forall_fin_two, Fin.sum_univ_two, and_assoc]

private theorem insertNth_zero_vec (x : Fin 1 → ℝ) (t : ℝ) :
    (0 : Fin 2).insertNth (α := fun _ => ℝ) t x = ![t, x 0] := by
  ext j
  fin_cases j <;> rfl

private theorem insertNth_one_vec (x : Fin 1 → ℝ) (t : ℝ) :
    (1 : Fin 2).insertNth (α := fun _ => ℝ) t x = ![x 0, t] := by
  ext j
  fin_cases j <;> rfl

private theorem integrableOn_triangle_derivative {f : (Fin 2 → ℝ) → ℝ}
    (hf : ContDiffOn ℝ 1 f triangle) (v : Fin 2 → ℝ) :
    IntegrableOn (fun z => fderivWithin ℝ f triangle z v) triangle :=
  ((hf.continuousOn_fderivWithin (uniqueDiffOn_reducedBarycentricSimplex 2) le_rfl).clm_apply
    continuousOn_const).integrableOn_compact (isCompact_reducedBarycentricSimplex 2)

private theorem integrableOn_triangle_edge {f : (Fin 2 → ℝ) → ℝ} (hf : ContinuousOn f triangle)
    {g : ℝ → (Fin 2 → ℝ)} (hg : Continuous g) (hm : MapsTo g (Icc 0 1) triangle) :
    IntegrableOn (fun t => f (g t)) (Icc 0 1) :=
  (hf.comp hg.continuousOn hm).integrableOn_compact isCompact_Icc

private theorem diagonal_reverse (f : (Fin 2 → ℝ) → ℝ) :
    (∫ t in Icc (0 : ℝ) 1, f ![t, 1 - t]) =
      ∫ t in Icc (0 : ℝ) 1, f ![1 - t, t] := by
  simp only [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one]
  have h := intervalIntegral.integral_comp_sub_left (a := (0 : ℝ)) (b := 1)
      (fun t => f ![1 - t, t]) 1
  simpa using h

/-- Green's formula in the standard barycentric orientation, with face signs (+,-,+).
On each edge the integral uses ordinary Lebesgue measure in its increasing parameter. -/
theorem integral_green_reducedBarycentricSimplex_two (P Q : (Fin 2 → ℝ) → ℝ)
    (hP : ContDiffOn ℝ 1 P (reducedBarycentricSimplex 2))
    (hQ : ContDiffOn ℝ 1 Q (reducedBarycentricSimplex 2)) :
    (∫ z in reducedBarycentricSimplex 2,
      fderivWithin ℝ Q (reducedBarycentricSimplex 2) z (Pi.single 0 1) -
      fderivWithin ℝ P (reducedBarycentricSimplex 2) z (Pi.single 1 1)) =
      (∫ t in Icc (0 : ℝ) 1, Q ![1 - t, t] - P ![1 - t, t]) -
      (∫ t in Icc (0 : ℝ) 1, Q ![0, t]) +
      (∫ t in Icc (0 : ℝ) 1, P ![t, 0]) := by
  have hIntQ : (∫ z in triangle, fderivWithin ℝ Q triangle z (Pi.single 0 1)) =
      ∫ t in Icc (0 : ℝ) 1, Q ![1 - t, t] - Q ![0, t] := by
    rw [integral_partial_reducedSimplex (n := 1) 0 Q hQ]
    simp_rw [insertNth_zero_vec, Fin.sum_univ_one]
    exact integral_reducedBarycentricSimplex_one (fun t => Q ![1 - t, t] - Q ![0, t])
  have hIntP : (∫ z in triangle, fderivWithin ℝ P triangle z (Pi.single 1 1)) =
      ∫ t in Icc (0 : ℝ) 1, P ![t, 1 - t] - P ![t, 0] := by
    rw [integral_partial_reducedSimplex (n := 1) 1 P hP]
    simp_rw [insertNth_one_vec, Fin.sum_univ_one]
    exact integral_reducedBarycentricSimplex_one (fun t => P ![t, 1 - t] - P ![t, 0])
  have hdiag (f : (Fin 2 → ℝ) → ℝ) (hf : ContDiffOn ℝ 1 f triangle) :
      IntegrableOn (fun t : ℝ => f ![1 - t, t]) (Icc 0 1) := by
    refine integrableOn_triangle_edge hf.continuousOn (by fun_prop) fun t ht => ?_
    exact (triangle_mem_vec _ _).2 ⟨sub_nonneg.mpr ht.2, ht.1, by linarith⟩
  have hdiagRev : IntegrableOn (fun t : ℝ => P ![t, 1 - t]) (Icc 0 1) := by
    refine integrableOn_triangle_edge hP.continuousOn (by fun_prop) fun t ht => ?_
    exact (triangle_mem_vec _ _).2 ⟨ht.1, sub_nonneg.mpr ht.2, by linarith⟩
  have hleft : IntegrableOn (fun t : ℝ => Q ![0, t]) (Icc 0 1) := by
    refine integrableOn_triangle_edge hQ.continuousOn (by fun_prop) fun t ht => ?_
    exact (triangle_mem_vec _ _).2 ⟨le_rfl, ht.1, by simpa using ht.2⟩
  have hbottom : IntegrableOn (fun t : ℝ => P ![t, 0]) (Icc 0 1) := by
    refine integrableOn_triangle_edge hP.continuousOn (by fun_prop) fun t ht => ?_
    exact (triangle_mem_vec _ _).2 ⟨ht.1, le_rfl, by simpa using ht.2⟩
  rw [integral_sub (integrableOn_triangle_derivative hQ _) (integrableOn_triangle_derivative hP _),
    hIntQ, hIntP, integral_sub (hdiag Q hQ) hleft, integral_sub hdiagRev hbottom,
    diagonal_reverse P, integral_sub (hdiag Q hQ) (hdiag P hP)]
  ring

end SmoothPoincare.MasterTwo
