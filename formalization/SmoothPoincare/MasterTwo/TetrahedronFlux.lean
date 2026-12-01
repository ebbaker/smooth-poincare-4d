import SmoothPoincare.MasterTwo.SimplexCoordinateFlux

/-! # Flux through the reduced barycentric tetrahedron

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e`. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

noncomputable section

open MeasureTheory Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

private abbrev triangle := reducedBarycentricSimplex 2
private abbrev tetrahedron := reducedBarycentricSimplex 3

private def slopingFace (i : Fin 3) (x : Fin 2 → ℝ) : Fin 3 → ℝ :=
  i.insertNth (1 - ∑ j, x j) x

private theorem slopingFace_zero (x : Fin 2 → ℝ) :
    slopingFace 0 x = ![1 - (x 0 + x 1), x 0, x 1] := by
  rw [slopingFace, Fin.sum_univ_two]
  ext j
  fin_cases j <;> rfl

private theorem slopingFace_one (x : Fin 2 → ℝ) :
    slopingFace 1 x = ![x 0, 1 - (x 0 + x 1), x 1] := by
  rw [slopingFace, Fin.sum_univ_two]
  ext j
  fin_cases j <;> rfl

private theorem slopingFace_two (x : Fin 2 → ℝ) :
    slopingFace 2 x = ![x 0, x 1, 1 - (x 0 + x 1)] := by
  rw [slopingFace, Fin.sum_univ_two]
  ext j
  fin_cases j <;> rfl

private theorem continuous_insertNth {i : Fin 3} {b : (Fin 2 → ℝ) → ℝ} (hb : Continuous b) :
    Continuous (fun x : Fin 2 → ℝ => i.insertNth (α := fun _ => ℝ) (b x) x) := by
  apply continuous_pi
  rw [i.forall_iff_succAbove]
  exact ⟨by simpa using hb, fun j => by simpa using (continuous_apply j)⟩

private theorem mapsTo_insertNth {i : Fin 3} {b : (Fin 2 → ℝ) → ℝ}
    (hb : ∀ x ∈ triangle, b x ∈ Icc 0 (1 - ∑ j, x j)) :
    MapsTo (fun x : Fin 2 → ℝ => i.insertNth (b x) x) triangle tetrahedron := by
  intro x hx
  have hbx := hb x hx
  change (∀ j, 0 ≤ i.insertNth (α := fun _ => ℝ) (b x) x j) ∧
    ∑ j, i.insertNth (α := fun _ => ℝ) (b x) x j ≤ 1
  rw [i.forall_iff_succAbove, Fin.sum_univ_succAbove _ i]
  simp only [Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove]
  exact ⟨⟨hbx.1, hx.1⟩, by linarith [hbx.2]⟩

private theorem integrableOn_slopingFace {f : (Fin 3 → ℝ) → ℝ}
    (hf : ContinuousOn f tetrahedron) (i : Fin 3) :
    IntegrableOn (fun x => f (slopingFace i x)) triangle :=
  (hf.comp (continuous_insertNth (by fun_prop)).continuousOn
    (mapsTo_insertNth fun x hx => right_mem_Icc.mpr (sub_nonneg.mpr hx.2))).integrableOn_compact
    (isCompact_reducedBarycentricSimplex 2)

private theorem integrableOn_zeroFace {f : (Fin 3 → ℝ) → ℝ}
    (hf : ContinuousOn f tetrahedron) (i : Fin 3) :
    IntegrableOn (fun x : Fin 2 → ℝ => f (i.insertNth 0 x)) triangle :=
  (hf.comp (continuous_insertNth continuous_const).continuousOn
    (mapsTo_insertNth fun _x hx => left_mem_Icc.mpr (sub_nonneg.mpr hx.2))).integrableOn_compact
    (isCompact_reducedBarycentricSimplex 2)

private theorem integral_reflect_triangle (i : Fin 2) {f g : (Fin 2 → ℝ) → ℝ}
    (hf : IntegrableOn f triangle) (hg : IntegrableOn g triangle)
    (heq : ∀ (x : Fin 1 → ℝ) (t : ℝ),
      g (i.insertNth t x) = f (i.insertNth ((1 - ∑ j, x j) - t) x)) :
    (∫ x in triangle, g x) = ∫ x in triangle, f x := by
  rw [integral_reducedSimplex_slice i g hg, integral_reducedSimplex_slice i f hf]
  apply setIntegral_congr_fun (isCompact_reducedBarycentricSimplex 1).measurableSet
  intro x hx
  let b := 1 - ∑ j, x j
  have hb : 0 ≤ b := sub_nonneg.mpr hx.2
  change (∫ t in Icc 0 b, g (i.insertNth t x)) = ∫ t in Icc 0 b, f (i.insertNth t x)
  simp_rw [heq]
  simp only [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le hb]
  change (∫ t in 0..b, f (i.insertNth (b - t) x)) = ∫ t in 0..b, f (i.insertNth t x)
  simpa only [sub_self, sub_zero] using intervalIntegral.integral_comp_sub_left (a := 0) (b := b)
    (fun t => f (i.insertNth t x)) b

private theorem integral_slopingFace_one_eq_zero {f : (Fin 3 → ℝ) → ℝ}
    (hf : ContinuousOn f tetrahedron) :
    (∫ x in triangle, f (slopingFace 1 x)) = ∫ x in triangle, f (slopingFace 0 x) := by
  apply integral_reflect_triangle 0 (integrableOn_slopingFace hf 0) (integrableOn_slopingFace hf 1)
  intro x t
  rw [slopingFace_one, slopingFace_zero, Fin.sum_univ_one]
  congr 1
  change ![t, 1 - (t + x 0), x 0] =
    ![1 - ((1 - x 0 - t) + x 0), 1 - x 0 - t, x 0]
  ext j
  fin_cases j <;> simp <;> ring

private theorem integral_slopingFace_two_eq_one {f : (Fin 3 → ℝ) → ℝ}
    (hf : ContinuousOn f tetrahedron) :
    (∫ x in triangle, f (slopingFace 2 x)) = ∫ x in triangle, f (slopingFace 1 x) := by
  apply integral_reflect_triangle 1 (integrableOn_slopingFace hf 1) (integrableOn_slopingFace hf 2)
  intro x t
  rw [slopingFace_two, slopingFace_one, Fin.sum_univ_one]
  congr 1
  change ![x 0, t, 1 - (x 0 + t)] =
    ![x 0, 1 - (x 0 + (1 - x 0 - t)), 1 - x 0 - t]
  ext j
  fin_cases j <;> simp <;> ring

private theorem integral_slopingFace_eq_zero {f : (Fin 3 → ℝ) → ℝ}
    (hf : ContinuousOn f tetrahedron) (i : Fin 3) :
    (∫ x in triangle, f (slopingFace i x)) = ∫ x in triangle, f (slopingFace 0 x) := by
  fin_cases i
  · rfl
  · exact integral_slopingFace_one_eq_zero hf
  · exact (integral_slopingFace_two_eq_one hf).trans (integral_slopingFace_one_eq_zero hf)

/-- Coordinate divergence on the ordered barycentric tetrahedron. The three upper
contributions use one common parametrization of the sloping face. Each lower
contribution uses the order of the remaining coordinates, with Lebesgue measure. -/
theorem integral_divergence_reducedBarycentricSimplex_three
    (F : Fin 3 → (Fin 3 → ℝ) → ℝ)
    (hF : ∀ i, ContDiffOn ℝ 1 (F i) (reducedBarycentricSimplex 3)) :
    (∫ z in reducedBarycentricSimplex 3,
      ∑ i, fderivWithin ℝ (F i) (reducedBarycentricSimplex 3) z (Pi.single i 1)) =
      (∫ x in reducedBarycentricSimplex 2, ∑ i, F i ![1 - (x 0 + x 1), x 0, x 1]) -
      ∑ i : Fin 3, ∫ x in reducedBarycentricSimplex 2, F i (i.insertNth 0 x) := by
  have hder (i : Fin 3) :
      IntegrableOn (fun z => fderivWithin ℝ (F i) tetrahedron z (Pi.single i 1)) tetrahedron :=
    (((hF i).continuousOn_fderivWithin (uniqueDiffOn_reducedBarycentricSimplex 3) le_rfl).clm_apply
      continuousOn_const).integrableOn_compact (isCompact_reducedBarycentricSimplex 3)
  have hup (i : Fin 3) :
      IntegrableOn (fun x => F i (slopingFace 0 x)) triangle :=
    integrableOn_slopingFace (hF i).continuousOn 0
  simp_rw [← slopingFace_zero]
  rw [integral_finsetSum _ (fun i _ => hder i), integral_finsetSum _ (fun i _ => hup i),
    ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [integral_partial_reducedSimplex i (F i) (hF i)]
  change (∫ x in triangle, F i (slopingFace i x) - F i (i.insertNth 0 x)) = _
  rw [integral_sub (integrableOn_slopingFace (hF i).continuousOn i)
    (integrableOn_zeroFace (hF i).continuousOn i),
    integral_slopingFace_eq_zero (hF i).continuousOn i]

end SmoothPoincare.MasterTwo
