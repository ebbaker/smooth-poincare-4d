import SmoothPoincare.MasterTwo.CompactSimplexFaces
import SmoothPoincare.MasterTwo.TriangleEdgeIntegrals
import SmoothPoincare.MasterTwo.TriangleGreen
import SmoothPoincare.MasterTwo.TrianglePullback

/-! # Stokes on the smooth singular simplices used for compact periods

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 6945e9e. Selected lead GPT-6.2 Astra/ultra. Exact serving settings unavailable.
-/

open AlgebraicTopology CategoryTheory DifferentialGeometry MeasureTheory Set
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

universe u v w
variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

omit [BoundarylessManifold I M] in
private theorem triangle_face_integral (a : DifferentialForm I M 1)
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋2⦌)
    {f : (Fin 2 → ℝ) → M} {U : Set (Fin 2 → ℝ)} (hU : IsOpen U)
    (hD : reducedBarycentricSimplex 2 ⊆ U) (hf : ContMDiffOn 𝓘(ℝ, Fin 2 → ℝ) I ∞ f U)
    (heq : EqOn f (smoothSingularSimplexParam σ) (reducedBarycentricSimplex 2))
    (i : Fin 3) (b v : Fin 2 → ℝ)
    (ha : ∀ x : Fin 1 → ℝ, reducedSimplexFace i x = b + x 0 • v) :
    smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ i σ) =
      ∫ t in Icc (0 : ℝ) 1, a (f (b + t • v))
        (fun _ => mfderiv 𝓘(ℝ, Fin 2 → ℝ) I f (b + t • v) v) := by
  apply smoothSingularSimplexIntegral_edge _ _ _ _ _ hU hf
  · intro t ht
    have hx : (fun _ : Fin 1 => t) ∈ reducedBarycentricSimplex 1 :=
      (mem_reducedBarycentricSimplex_one_iff _).mpr ht
    have hm := mapsTo_reducedSimplexFace i hx
    rw [ha] at hm
    exact hD hm
  · intro x hx
    rw [smoothSingularSimplexParam_face i σ hx, ← heq (mapsTo_reducedSimplexFace i hx), ha]

/-- The integral on an actual smooth singular triangle uses the positive sloping edge,
negative vertical edge and positive horizontal edge of its simplicial boundary. -/
theorem smoothSingularSimplexIntegral_stokes_one (a : DifferentialForm I M 1)
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋2⦌) :
    smoothSingularSimplexIntegral a.exteriorDerivative σ =
      ∑ i : Fin 3, (-1 : ℝ) ^ i.val *
        smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ i σ) := by
  obtain ⟨U, f, hU, hD, hf, heq⟩ := smoothSingularSimplexParam_exists_extension σ
  let e (i : Fin 2) : Fin 2 → ℝ := Pi.single i 1
  have hdiag (t : ℝ) : e 0 + t • (e 1 - e 0) = ![1 - t, t] := by
    ext j
    fin_cases j <;> simp [e]
    ring
  have hleft (t : ℝ) : (0 : Fin 2 → ℝ) + t • e 1 = ![0,t] := by
    ext j
    fin_cases j <;> simp [e]
  have hbottom (t : ℝ) : (0 : Fin 2 → ℝ) + t • e 0 = ![t,0] := by
    ext j
    fin_cases j <;> simp [e]
  have hd := triangle_face_integral a σ hU hD hf heq 0 (e 0) (e 1 - e 0)
    (fun x => (reducedSimplexFace_triangle_zero x).trans (hdiag _).symm)
  have hl := triangle_face_integral a σ hU hD hf heq 1 0 (e 1)
    (fun x => (reducedSimplexFace_triangle_one x).trans (hleft _).symm)
  have hb := triangle_face_integral a σ hU hD hf heq 2 0 (e 0)
    (fun x => (reducedSimplexFace_triangle_two x).trans (hbottom _).symm)
  have hdiff (z : Fin 2 → ℝ) :
      a (f z) (fun _ => mfderiv 𝓘(ℝ, Fin 2 → ℝ) I f z (e 1 - e 0)) =
      simplexPullbackComponent a f 1 z - simplexPullbackComponent a f 0 z := by
    let L := (ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ)
      (E := TangentSpace I (f z)) (F := ℝ) (0 : Fin 1)).symm (a (f z))
    let T := mfderiv 𝓘(ℝ, Fin 2 → ℝ) I f z
    change L (T (e 1 - e 0)) = L (T (e 1)) - L (T (e 0))
    rw [map_sub, map_sub]
  simp_rw [hdiff, hdiag] at hd
  change _ = ∫ t in Icc (0 : ℝ) 1, simplexPullbackComponent a f 1 (0 + t • e 1) at hl
  change _ = ∫ t in Icc (0 : ℝ) 1, simplexPullbackComponent a f 0 (0 + t • e 0) at hb
  simp_rw [hleft] at hl
  simp_rw [hbottom] at hb
  have hs (i : Fin 2) : ContDiffOn ℝ 1 (simplexPullbackComponent a f i)
      (reducedBarycentricSimplex 2) :=
    ((simplexPullbackComponent_contDiffOn a hU hf i).mono hD).of_le (by simp)
  rw [smoothSingularTriangleIntegral_exteriorDerivative a σ hU hD hf heq,
    integral_green_reducedBarycentricSimplex_two _ _ (hs 0) (hs 1), Fin.sum_univ_three, hd, hl, hb]
  simp [sub_eq_add_neg]

/-- Degree-one Stokes on the real smooth singular chain complex of the original carrier. -/
theorem integrateSmoothRealSingularChains_stokes_one (a : DifferentialForm I M 1) :
    integrateSmoothRealSingularChains a.exteriorDerivative =
      (smoothRealSingularChains I M).d 2 1 ≫ integrateSmoothRealSingularChains a :=
  integrateSmoothRealSingularChains_stokes_of_simplex a (smoothSingularSimplexIntegral_stokes_one a)

end SmoothPoincare.MasterTwo
