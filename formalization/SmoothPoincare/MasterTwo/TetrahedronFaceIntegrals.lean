import SmoothPoincare.MasterTwo.CompactSimplexFaces
import SmoothPoincare.MasterTwo.TrianglePullback

/-! # Integrals over the four faces of a smooth singular tetrahedron

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Bounded implementation for the simplex Stokes packet.
Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology DifferentialGeometry Manifold MeasureTheory Set
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- The integral on a singular tetrahedral face uses the derivative of the same
extension along the ordered affine face vectors. -/
theorem smoothSingularSimplexIntegral_tetrahedron_face
    (a : DifferentialForm I M 2) (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋3⦌)
    (f : (Fin 3 → ℝ) → M) {U : Set (Fin 3 → ℝ)} (hU : IsOpen U)
    (hD : reducedBarycentricSimplex 3 ⊆ U) (hf : ContMDiffOn 𝓘(ℝ, Fin 3 → ℝ) I ∞ f U)
    (heq : EqOn f (smoothSingularSimplexParam σ) (reducedBarycentricSimplex 3)) (i : Fin 4) :
    smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ i σ) =
      ∫ x in reducedBarycentricSimplex 2,
        simplexPullbackEval a f (fun j => fderiv ℝ (reducedSimplexFace i) x (Pi.single j 1))
          (reducedSimplexFace i x) := by
  let τ := (smoothSingularSubcomplex I M : SSet.{u}).δ i σ
  let p := reducedSimplexFace i
  have hmatch : EqOn (smoothSingularSimplexParam τ) (f ∘ p) (reducedBarycentricSimplex 2) := by
    intro x hx
    exact (smoothSingularSimplexParam_face i σ hx).trans (heq (mapsTo_reducedSimplexFace i hx)).symm
  unfold smoothSingularSimplexIntegral simplexPullbackEval
  apply setIntegral_congr_fun (measurableSet_reducedBarycentricSimplex 2)
  intro x hx
  have hDx := (uniqueDiffOn_reducedBarycentricSimplex 2).uniqueMDiffOn x hx
  have hpx := ((contMDiff_reducedSimplexFace i).contMDiffAt (x := x)).mdifferentiableAt (by simp)
  have hxU : p x ∈ U := hD (mapsTo_reducedSimplexFace i hx)
  have hfx := (hf.contMDiffAt (hU.mem_nhds hxU)).mdifferentiableAt (by simp)
  have hcomp := hfx.comp x hpx
  have hder := mfderivWithin_congr_of_mem (I := 𝓘(ℝ, Fin 2 → ℝ)) (I' := I) hmatch hx
  have hvector (j : Fin 2) :
      mfderivWithin 𝓘(ℝ, Fin 2 → ℝ) I (smoothSingularSimplexParam τ)
        (reducedBarycentricSimplex 2) x (Pi.single j 1) =
      mfderiv 𝓘(ℝ, Fin 3 → ℝ) I f (p x) (fderiv ℝ p x (Pi.single j 1)) := by
    have heval := congrArg (fun L : TangentSpace 𝓘(ℝ, Fin 2 → ℝ) x →L[ℝ]
      TangentSpace I (smoothSingularSimplexParam τ x) => L (Pi.single j 1)) hder
    refine heval.trans ?_
    change mfderivWithin 𝓘(ℝ, Fin 2 → ℝ) I (f ∘ p) (reducedBarycentricSimplex 2) x
      (Pi.single j 1) = _
    erw [mfderivWithin_eq_mfderiv hDx hcomp, mfderiv_comp_apply x hfx hpx, mfderiv_eq_fderiv]
    rfl
  change a (smoothSingularSimplexParam τ x) (fun j =>
      mfderivWithin 𝓘(ℝ, Fin 2 → ℝ) I (smoothSingularSimplexParam τ)
        (reducedBarycentricSimplex 2) x (Pi.single j 1)) =
    a (f (p x)) (fun j => mfderiv 𝓘(ℝ, Fin 3 → ℝ) I f (p x) (fderiv ℝ p x (Pi.single j 1)))
  erw [show smoothSingularSimplexParam τ x = f (p x) from hmatch hx, funext hvector]

private theorem alternatingTwo_sub_sub {F : Type*} [AddCommGroup F] [Module ℝ F] [TopologicalSpace F]
    (A : F [⋀^Fin 2]→L[ℝ] ℝ) (u v w : F) :
    A ![v - u, w - u] = A ![v, w] - A ![u, w] + A ![u, v] := by
  have hswap (x y : F) : A ![y, x] = -A ![x, y] := by
    simpa using A.toAlternatingMap.map_swap (v := ![x, y]) (i := (0 : Fin 2)) (j := 1) (by decide)
  have hfirst (x y z : F) : A ![x - y, z] = A ![x, z] - A ![y, z] :=
    A.map_vecCons_sub x y ![z]
  have hsecond (x y z : F) : A ![x, y - z] = A ![x, y] - A ![x, z] := by
    rw [hswap (y - z) x, hfirst, hswap x y, hswap x z]
    ring
  have hdiag : A ![u, u] = 0 := A.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
  rw [hfirst, hsecond, hsecond, hswap u v, hdiag]
  ring

variable (a : DifferentialForm I M 2) (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋3⦌)
  (f : (Fin 3 → ℝ) → M) {U : Set (Fin 3 → ℝ)} (hU : IsOpen U)
  (hD : reducedBarycentricSimplex 3 ⊆ U) (hf : ContMDiffOn 𝓘(ℝ, Fin 3 → ℝ) I ∞ f U)
  (heq : EqOn f (smoothSingularSimplexParam σ) (reducedBarycentricSimplex 3))

include hU hD hf heq

/-- The face omitting vertex zero is the slanted triangle with ordered coefficient
`B₁₂ - B₀₂ + B₀₁`. -/
theorem smoothSingularSimplexIntegral_tetrahedron_face_zero :
    smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ 0 σ) =
      ∫ x in reducedBarycentricSimplex 2,
        let z : Fin 3 → ℝ := ![1 - (x 0 + x 1), x 0, x 1]
        tetrahedronPullbackComponent a f 1 2 z - tetrahedronPullbackComponent a f 0 2 z +
          tetrahedronPullbackComponent a f 0 1 z := by
  rw [smoothSingularSimplexIntegral_tetrahedron_face a σ f hU hD hf heq 0]
  apply integral_congr_ae
  filter_upwards with x
  rw [reducedSimplexFace_tetrahedron_zero]
  let z : Fin 3 → ℝ := ![1 - (x 0 + x 1), x 0, x 1]
  let D := mfderiv 𝓘(ℝ, Fin 3 → ℝ) I f z
  let e (i : Fin 3) : Fin 3 → ℝ := Pi.single i 1
  have hv : (fun j : Fin 2 => fderiv ℝ (reducedSimplexFace (0 : Fin 4)) x (Pi.single j 1)) =
      ![e 1 - e 0, e 2 - e 0] := by
    funext j k
    fin_cases j <;> fin_cases k <;> simp [fderiv_reducedSimplexFace_tetrahedron_zero, e, Pi.sub_apply]
  rw [hv]
  change a (f z) (fun j => D (![e 1 - e 0, e 2 - e 0] j)) = _
  have hslots : (fun j => D (![e 1 - e 0, e 2 - e 0] j)) = ![D (e 1) - D (e 0), D (e 2) - D (e 0)] := by
    funext j
    fin_cases j
    · exact D.map_sub (e 1) (e 0)
    · exact D.map_sub (e 2) (e 0)
  have hpair (i j : Fin 3) : tetrahedronPullbackComponent a f i j z = a (f z) ![D (e i), D (e j)] := by
    unfold tetrahedronPullbackComponent simplexPullbackEval
    congr 1
    funext k
    fin_cases k <;> rfl
  rw [hslots, alternatingTwo_sub_sub]
  change _ = tetrahedronPullbackComponent a f 1 2 z - tetrahedronPullbackComponent a f 0 2 z +
    tetrahedronPullbackComponent a f 0 1 z
  rw [hpair, hpair, hpair]

/-- The face omitting vertex one uses the ordered coordinate pair `(1,2)`. -/
theorem smoothSingularSimplexIntegral_tetrahedron_face_one :
    smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ 1 σ) =
      ∫ x in reducedBarycentricSimplex 2,
        tetrahedronPullbackComponent a f 1 2 (![0, x 0, x 1]) := by
  rw [smoothSingularSimplexIntegral_tetrahedron_face a σ f hU hD hf heq 1]
  apply integral_congr_ae
  filter_upwards with x
  rw [reducedSimplexFace_tetrahedron_one, tetrahedronPullbackComponent]
  congr 1
  funext j k
  fin_cases j <;> fin_cases k <;> simp [fderiv_reducedSimplexFace_tetrahedron_one]

/-- The face omitting vertex two uses the ordered coordinate pair `(0,2)`. -/
theorem smoothSingularSimplexIntegral_tetrahedron_face_two :
    smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ 2 σ) =
      ∫ x in reducedBarycentricSimplex 2,
        tetrahedronPullbackComponent a f 0 2 (![x 0, 0, x 1]) := by
  rw [smoothSingularSimplexIntegral_tetrahedron_face a σ f hU hD hf heq 2]
  apply integral_congr_ae
  filter_upwards with x
  rw [reducedSimplexFace_tetrahedron_two, tetrahedronPullbackComponent]
  congr 1
  funext j k
  fin_cases j <;> fin_cases k <;> simp [fderiv_reducedSimplexFace_tetrahedron_two]

/-- The face omitting vertex three uses the ordered coordinate pair `(0,1)`. -/
theorem smoothSingularSimplexIntegral_tetrahedron_face_three :
    smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ 3 σ) =
      ∫ x in reducedBarycentricSimplex 2,
        tetrahedronPullbackComponent a f 0 1 (![x 0, x 1, 0]) := by
  rw [smoothSingularSimplexIntegral_tetrahedron_face a σ f hU hD hf heq 3]
  apply integral_congr_ae
  filter_upwards with x
  rw [reducedSimplexFace_tetrahedron_three, tetrahedronPullbackComponent]
  congr 1
  funext j k
  fin_cases j <;> fin_cases k <;> simp [fderiv_reducedSimplexFace_tetrahedron_three]

end SmoothPoincare.MasterTwo
