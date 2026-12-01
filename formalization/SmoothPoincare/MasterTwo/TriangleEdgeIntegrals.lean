import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods
import Mathlib.Dynamics.Ergodic.MeasurePreserving

/-! # Integrals on affine simplex edges

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Bounded implementation for the simplex Stokes packet.
Actual serving model and effort unavailable.
-/

noncomputable section

open DifferentialGeometry Manifold MeasureTheory Set
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

/-- The single reduced barycentric coordinate ranges over the closed unit interval. -/
theorem mem_reducedBarycentricSimplex_one_iff (x : Fin 1 → ℝ) :
    x ∈ reducedBarycentricSimplex 1 ↔ x 0 ∈ Icc (0 : ℝ) 1 := by
  simp [reducedBarycentricSimplex, Fin.forall_fin_one]

private theorem reducedBarycentricSimplex_one_eq_preimage :
    reducedBarycentricSimplex 1 = (fun x : Fin 1 → ℝ => x 0) ⁻¹' Icc (0 : ℝ) 1 :=
  Set.ext mem_reducedBarycentricSimplex_one_iff

/-- Evaluation at the unique coordinate transports the product Lebesgue measure to
ordinary Lebesgue measure on the real interval. -/
theorem integral_reducedBarycentricSimplex_one (g : ℝ → ℝ) :
    (∫ x in reducedBarycentricSimplex 1, g (x 0)) = ∫ t in Icc (0 : ℝ) 1, g t := by
  rw [reducedBarycentricSimplex_one_eq_preimage]
  exact MeasurePreserving.integral_comp'
    ((volume_preserving_funUnique (Fin 1) ℝ).restrict_preimage measurableSet_Icc) g

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- If a smooth singular edge agrees on the closed simplex with the restriction of `f`
to the affine path `b + t • v`, its integral is the ordinary integral along that path.
The vector `v` points from the first vertex to the second. -/
theorem smoothSingularSimplexIntegral_edge {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (a : DifferentialForm I M 1) (τ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋1⦌)
    (f : V → M) (b v : V) {U : Set V} (hU : IsOpen U) (hf : ContMDiffOn 𝓘(ℝ, V) I ∞ f U)
    (hmem : MapsTo (fun t : ℝ => b + t • v) (Icc (0 : ℝ) 1) U)
    (hmatch : EqOn (smoothSingularSimplexParam τ) (fun x : Fin 1 → ℝ => f (b + x 0 • v))
      (reducedBarycentricSimplex 1)) :
    smoothSingularSimplexIntegral a τ = ∫ t in Icc (0 : ℝ) 1,
      a (f (b + t • v)) (fun _ => mfderiv 𝓘(ℝ, V) I f (b + t • v) v) := by
  let p (x : Fin 1 → ℝ) := b + x 0 • v
  let L : (Fin 1 → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj 0
  have hp (x : Fin 1 → ℝ) : HasFDerivAt p (L.smulRight v) x := by
    exact (L.hasFDerivAt.smul_const v).const_add b
  unfold smoothSingularSimplexIntegral
  rw [← integral_reducedBarycentricSimplex_one]
  apply setIntegral_congr_fun
  · rw [reducedBarycentricSimplex_one_eq_preimage]
    exact measurableSet_Icc.preimage (continuous_apply 0).measurable
  intro x hx
  have hDx := (uniqueDiffOn_reducedBarycentricSimplex 1).uniqueMDiffOn x hx
  have hpx : MDifferentiableAt 𝓘(ℝ, Fin 1 → ℝ) 𝓘(ℝ, V) p x :=
    (hp x).differentiableAt.mdifferentiableAt
  have hxU : p x ∈ U := hmem ((mem_reducedBarycentricSimplex_one_iff x).mp hx)
  have hfx : MDifferentiableAt 𝓘(ℝ, V) I f (p x) :=
    ((hf (p x) hxU).contMDiffAt (hU.mem_nhds hxU)).mdifferentiableAt (by simp)
  have hcomp : MDifferentiableAt 𝓘(ℝ, Fin 1 → ℝ) I (f ∘ p) x := hfx.comp x hpx
  have hder := mfderivWithin_congr_of_mem (I := 𝓘(ℝ, Fin 1 → ℝ)) (I' := I)
    (hmatch : EqOn (smoothSingularSimplexParam τ) (f ∘ p) (reducedBarycentricSimplex 1)) hx
  have hvelocity (i : Fin 1) : mfderiv 𝓘(ℝ, Fin 1 → ℝ) 𝓘(ℝ, V) p x (Pi.single i 1) = v := by
    rw [mfderiv_eq_fderiv, (hp x).fderiv]
    have hi : i = 0 := Subsingleton.elim i 0
    subst i
    change ((Pi.single (0 : Fin 1) 1 : Fin 1 → ℝ) 0) • v = v
    simp
  have hvector (i : Fin 1) :
      mfderivWithin 𝓘(ℝ, Fin 1 → ℝ) I (smoothSingularSimplexParam τ)
        (reducedBarycentricSimplex 1) x (Pi.single i 1) = mfderiv 𝓘(ℝ, V) I f (p x) v := by
    have heval := congrArg (fun L : TangentSpace 𝓘(ℝ, Fin 1 → ℝ) x →L[ℝ]
      TangentSpace I (smoothSingularSimplexParam τ x) => L (Pi.single i 1)) hder
    refine heval.trans ?_
    change mfderivWithin 𝓘(ℝ, Fin 1 → ℝ) I (f ∘ p) (reducedBarycentricSimplex 1) x
      (Pi.single i 1) = _
    erw [mfderivWithin_eq_mfderiv hDx hcomp, mfderiv_comp_apply x hfx hpx, hvelocity i]
  change a (smoothSingularSimplexParam τ x) (fun i =>
      mfderivWithin 𝓘(ℝ, Fin 1 → ℝ) I (smoothSingularSimplexParam τ)
        (reducedBarycentricSimplex 1) x (Pi.single i 1)) =
    a (f (p x)) (fun _ => mfderiv 𝓘(ℝ, V) I f (p x) v)
  erw [show smoothSingularSimplexParam τ x = f (p x) from hmatch hx, funext hvector]

end SmoothPoincare.MasterTwo
