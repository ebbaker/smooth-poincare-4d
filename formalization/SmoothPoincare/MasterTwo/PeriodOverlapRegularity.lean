import SmoothPoincare.MasterTwo.SmoothEdgePotential
import SmoothPoincare.MasterTwo.SmoothPeriodCochainPrimitive

/-! # Smooth transition functions from the period cochain on chart overlaps

Prepared for Edward B. Baker III with Codex assistance, 1 December 2026, at 6945e9e.
-/

open AlgebraicTopology CategoryTheory DifferentialGeometry MeasureTheory Set
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {E H M ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- Subtraction of form integrals on each parametrized smooth simplex. -/
theorem smoothSingularSimplexIntegral_sub {k : ℕ} (a b : DifferentialForm I M k)
    (σ : (smoothSingularSubcomplex I M : SSet) _⦋k⦌) :
    smoothSingularSimplexIntegral (a - b) σ =
      smoothSingularSimplexIntegral a σ - smoothSingularSimplexIntegral b σ := by
  let D := reducedBarycentricSimplex k
  let p := smoothSingularSimplexParam σ
  let v (z : Fin k → ℝ) (i : Fin k) : TangentSpace I (p z) :=
    mfderivWithin 𝓘(ℝ, Fin k → ℝ) I p D z (Pi.single i 1)
  change (∫ z in D, (a - b) (p z) (v z)) = _
  have hsub (z : Fin k → ℝ) : (a - b) (p z) (v z) = a (p z) (v z) - b (p z) (v z) := by
    simp [sub_eq_add_neg]
  simp_rw [hsub]
  exact integral_sub (smoothSingularSimplexIntegrand_integrableOn a σ)
    (smoothSingularSimplexIntegrand_integrableOn b σ)

/-- Vanishing periods produce point gauges whose *differences* on all overlaps
are smooth primitives of the differences of the chosen local one-forms. -/
theorem exists_smooth_period_overlap_gauges [FiniteDimensional ℝ E] [BoundarylessManifold I M]
    (b : DifferentialForm I M 2)
    (hperiod : (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0)
    (U : ι → Set M) (hU : ∀ i, IsOpen (U i)) (hc : ∀ i, Nonempty (SmoothLocalContraction I (U i)))
    (a : ι → DifferentialForm I M 1) (ha : ∀ i x, x ∈ U i → (a i).exteriorDerivative x = b x) :
    ∃ f : ι → M → ℝ,
      (∀ i j, ContMDiffOn I 𝓘(ℝ, ℝ) ∞ (fun x => f i x - f j x) (U i ∩ U j)) ∧
      (∀ i j x, x ∈ U i → x ∈ U j → ∀ v : TangentSpace I x,
        mvfderiv I (fun y => f i y - f j y) x v = a j x (fun _ => v) - a i x (fun _ => v)) := by
  classical
  obtain ⟨q, hq⟩ := exists_smoothPeriodCochainPrimitive b hperiod
  choose f hf using fun i => chartPeriod_edge_increment (hc i).some (a i) b (ha i) q hq
  have h (i j : ι) := by
    let α := a j - a i
    have hcα (x : M) (hx : x ∈ U i ∩ U j) : α.exteriorDerivative x = 0 := by
      have hd : α.exteriorDerivative = (a j).exteriorDerivative - (a i).exteriorDerivative :=
        map_sub (DifferentialForm.exteriorDerivativeLinearMap (IM := I) (M := M) 1) _ _
      rw [hd]
      ext v
      simp [sub_eq_add_neg, ha j x hx.2, ha i x hx.1]
    apply smooth_of_period_edge_increment ((hU i).inter (hU j)) α hcα (fun x => f i x - f j x)
    intro σ hs
    have hi := hf i σ (hs.trans inter_subset_left)
    have hj := hf j σ (hs.trans inter_subset_right)
    rw [show α = a j - a i from rfl, smoothSingularSimplexIntegral_sub]
    linarith
  refine ⟨f, fun i j => (h i j).1, fun i j x hi hj v => ?_⟩
  simpa [sub_eq_add_neg] using (h i j).2 x ⟨hi, hj⟩ v

end SmoothPoincare.MasterTwo
