import SmoothPoincare.MasterTwo.CompactSimplexStokes
import SmoothPoincare.MasterTwo.SmoothSimplexCoordinates

/-! # Smooth two-forms are detected by triangle integrals

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e` with the smooth-simplex coordinate and Stokes modules.
Actual serving settings unavailable.
-/

noncomputable section

open AlgebraicTopology CategoryTheory DifferentialGeometry Filter MeasureTheory MeasureTheory.Measure Set
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

private abbrev TriangleCoordinates := Fin 2 → ℝ

private def triangleDirections (i : Fin 2) : TriangleCoordinates := Pi.single i 1

omit [BoundarylessManifold I M] in
private theorem integral_extension_triangle (a : DifferentialForm I M 2)
    {f : TriangleCoordinates → M} {U : Set TriangleCoordinates} (hU : IsOpen U)
    (hD : reducedBarycentricSimplex 2 ⊆ U)
    (hf : ContMDiffOn 𝓘(ℝ, TriangleCoordinates) I ∞ f U) :
    smoothSingularSimplexIntegral a (smoothSingularSimplexOfExtension f hU hD hf) =
      ∫ x in reducedBarycentricSimplex 2, simplexPullbackEval a f triangleDirections x := by
  unfold smoothSingularSimplexIntegral
  apply setIntegral_congr_fun (measurableSet_reducedBarycentricSimplex 2)
  intro x hx
  let σ := smoothSingularSimplexOfExtension f hU hD hf
  have heq := smoothSingularSimplexParam_ofExtension f hU hD hf
  have hcmp := mfderivWithin_congr_of_mem (I := 𝓘(ℝ, TriangleCoordinates)) (I' := I) heq hx
  have huniq := (uniqueDiffOn_reducedBarycentricSimplex 2 x hx).uniqueMDiffWithinAt
  have hfd := (hf.contMDiffAt (hU.mem_nhds (hD hx))).mdifferentiableAt (by simp)
  have hder (i : Fin 2) :
      (mfderivWithin 𝓘(ℝ, TriangleCoordinates) I (smoothSingularSimplexParam σ)
          (reducedBarycentricSimplex 2) x (triangleDirections i) : E) =
        mfderiv 𝓘(ℝ, TriangleCoordinates) I f x (triangleDirections i) :=
    (DFunLike.congr_fun hcmp _).trans
      (DFunLike.congr_fun (mfderivWithin_eq_mfderiv huniq hfd) _)
  have hval (y y' : M) (hy : y = y') (v : Fin 2 → E) : a y v = a y' v := by
    cases hy
    rfl
  change a (smoothSingularSimplexParam σ x) (fun i =>
    mfderivWithin 𝓘(ℝ, TriangleCoordinates) I (smoothSingularSimplexParam σ)
      (reducedBarycentricSimplex 2) x (triangleDirections i)) = _
  rw [hval _ _ (heq hx)]
  simp only [hder, simplexPullbackEval]

private theorem triangleCoordinates_norm_le_one {z : TriangleCoordinates}
    (hz : z ∈ reducedBarycentricSimplex 2) : ‖z‖ ≤ 1 := by
  rw [pi_norm_le_iff_of_nonneg zero_le_one]
  intro i
  rw [Real.norm_eq_abs, abs_of_nonneg (hz.1 i)]
  exact (Finset.single_le_sum (fun j _ => hz.1 j) (Finset.mem_univ i)).trans hz.2

private theorem triangleCoordinates_volume_pos :
    0 < volume.real (reducedBarycentricSimplex 2) := by
  refine ENNReal.toReal_pos ?_ (isCompact_reducedBarycentricSimplex 2).measure_ne_top
  apply ne_of_gt
  apply measure_pos_of_nonempty_interior
  let U : Set TriangleCoordinates := {z | 0 < z 0} ∩ {z | 0 < z 1} ∩ {z | z 0 + z 1 < 1}
  have hU : IsOpen U := by
    apply IsOpen.inter
    · exact (isOpen_lt continuous_const (continuous_apply 0)).inter
        (isOpen_lt continuous_const (continuous_apply 1))
    · exact isOpen_lt ((continuous_apply 0).add (continuous_apply 1)) continuous_const
  have hsub : U ⊆ reducedBarycentricSimplex 2 := by
    intro z hz
    refine ⟨?_, ?_⟩
    · intro i
      fin_cases i
      · exact le_of_lt hz.1.1
      · exact le_of_lt hz.1.2
    · rw [Fin.sum_univ_two]
      exact le_of_lt hz.2
  refine ⟨fun _ => 1 / 4, interior_maximal hsub hU ?_⟩
  change (((0 : ℝ) < 1 / 4) ∧ (0 : ℝ) < 1 / 4) ∧ (1 / 4 : ℝ) + 1 / 4 < 1
  norm_num

omit [BoundarylessManifold I M] in
private theorem triangle_eval_rescale (a : DifferentialForm I M 2) (g : TriangleCoordinates → M)
    (r : ℝ) (z : TriangleCoordinates)
    (hg : MDifferentiableAt 𝓘(ℝ, TriangleCoordinates) I g (r • z)) :
    simplexPullbackEval a (fun w => g (r • w)) triangleDirections z =
      r ^ 2 * simplexPullbackEval a g triangleDirections (r • z) := by
  let L := r • ContinuousLinearMap.id ℝ TriangleCoordinates
  have hL : MDifferentiableAt 𝓘(ℝ, TriangleCoordinates) 𝓘(ℝ, TriangleCoordinates) L z :=
    L.hasFDerivAt.differentiableAt.mdifferentiableAt
  have hgL : MDifferentiableAt 𝓘(ℝ, TriangleCoordinates) I g (L z) := hg
  have hder (i : Fin 2) :
      mfderiv 𝓘(ℝ, TriangleCoordinates) I (fun w => g (r • w)) z (triangleDirections i) =
        r • mfderiv 𝓘(ℝ, TriangleCoordinates) I g (r • z) (triangleDirections i) := by
    change mfderiv 𝓘(ℝ, TriangleCoordinates) I (g ∘ L) z (triangleDirections i) = _
    rw [mfderiv_comp_apply z hgL hL, mfderiv_eq_fderiv, L.hasFDerivAt.fderiv]
    change mfderiv 𝓘(ℝ, TriangleCoordinates) I g (r • z) (r • triangleDirections i) = _
    exact map_smul _ _ _
  simp only [simplexPullbackEval, hder]
  let b := (a (g (r • z))).toContinuousMultilinearMap
  let v (i : Fin 2) := mfderiv 𝓘(ℝ, TriangleCoordinates) I g (r • z) (triangleDirections i)
  change b (fun i => r • v i) = r ^ 2 * b v
  rw [b.map_smul_univ]
  simp [pow_two, smul_eq_mul]

private theorem triangle_eval_zero_at_origin (a : DifferentialForm I M 2)
    (h : ∀ σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋2⦌,
      smoothSingularSimplexIntegral a σ = 0)
    {g : TriangleCoordinates → M} {U : Set TriangleCoordinates} (hU : IsOpen U) (h0 : 0 ∈ U)
    (hg : ContMDiffOn 𝓘(ℝ, TriangleCoordinates) I ∞ g U) :
    simplexPullbackEval a g triangleDirections 0 = 0 := by
  let b := simplexPullbackEval a g triangleDirections
  have hb : ContinuousAt b 0 :=
    (simplexPullbackEval_contDiffOn a hU hg triangleDirections).continuousOn.continuousAt
      (hU.mem_nhds h0)
  by_contra hn
  change b 0 ≠ 0 at hn
  let c := (b 0) ^ 2 / 2
  have hc : 0 < c := by dsimp [c]; positivity
  have hcb : c < b 0 * b 0 := by dsimp [c]; nlinarith [sq_pos_of_ne_zero hn]
  have hcont : ContinuousAt (fun x => b 0 * b x) 0 := continuousAt_const.mul hb
  have hnb : U ∩ {x | c < b 0 * b x} ∈ 𝓝 (0 : TriangleCoordinates) :=
    inter_mem (hU.mem_nhds h0) (hcont.preimage_mem_nhds (Ioi_mem_nhds hcb))
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hnb
  let r := ε / 2
  have hr : 0 < r := by dsimp [r]; positivity
  let scale (z : TriangleCoordinates) := r • z
  have hs : ContDiff ℝ ∞ scale := by dsimp [scale]; fun_prop
  let U' := scale ⁻¹' U
  have hU' : IsOpen U' := hU.preimage hs.continuous
  have hsmall {z : TriangleCoordinates} (hz : z ∈ reducedBarycentricSimplex 2) :
      r • z ∈ Metric.ball (0 : TriangleCoordinates) ε := by
    rw [Metric.mem_ball, dist_zero_right, norm_smul, Real.norm_eq_abs, abs_of_pos hr]
    calc
      r * ‖z‖ ≤ r * 1 := mul_le_mul_of_nonneg_left (triangleCoordinates_norm_le_one hz) hr.le
      _ < ε := by dsimp [r]; linarith
  have hD : reducedBarycentricSimplex 2 ⊆ U' := fun z hz => (hball (hsmall hz)).1
  have hg' : ContMDiffOn 𝓘(ℝ, TriangleCoordinates) I ∞ (fun z => g (r • z)) U' :=
    hg.comp hs.contMDiff.contMDiffOn (fun _ hz => hz)
  have hrescale :
      (∫ z in reducedBarycentricSimplex 2, simplexPullbackEval a (fun w => g (r • w))
        triangleDirections z) =
      ∫ z in reducedBarycentricSimplex 2, r ^ 2 * b (r • z) := by
    apply setIntegral_congr_fun (measurableSet_reducedBarycentricSimplex 2)
    intro z hz
    exact triangle_eval_rescale a g r z
      ((hg.contMDiffAt (hU.mem_nhds (hD hz))).mdifferentiableAt (by simp))
  have hi := h (smoothSingularSimplexOfExtension _ hU' hD hg')
  rw [integral_extension_triangle a hU' hD hg', hrescale, integral_const_mul] at hi
  have hzero : (∫ z in reducedBarycentricSimplex 2, b (r • z)) = 0 :=
    (mul_eq_zero.mp hi).resolve_left (pow_ne_zero 2 hr.ne')
  have hb' : ContinuousOn (fun z => b 0 * b (r • z)) (reducedBarycentricSimplex 2) :=
    continuousOn_const.mul
      ((simplexPullbackEval_contDiffOn a hU hg triangleDirections).continuousOn.comp
        hs.continuous.continuousOn (fun _ hz => hD hz))
  have hle := setIntegral_ge_of_const_le
    (μ := volume) (measurableSet_reducedBarycentricSimplex 2)
    (isCompact_reducedBarycentricSimplex 2).measure_ne_top
    (fun z hz => (hball (hsmall hz)).2.le)
    (hb'.integrableOn_compact (isCompact_reducedBarycentricSimplex 2))
  rw [integral_const_mul, hzero, mul_zero, smul_eq_mul] at hle
  exact (not_le_of_gt (mul_pos triangleCoordinates_volume_pos hc)) hle

/-- Integrals on all smoothly extendible singular triangles determine a smooth two-form. -/
theorem differentialForm_two_eq_zero_of_triangle_integrals (a : DifferentialForm I M 2)
    (h : ∀ σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋2⦌,
      smoothSingularSimplexIntegral a σ = 0) : a = 0 := by
  apply ContMDiffSection.ext
  intro p
  apply ContinuousAlternatingMap.ext
  intro v
  let q := extChartAt I p
  let L : TriangleCoordinates →L[ℝ] E :=
    (ContinuousLinearMap.proj (0 : Fin 2)).smulRight (v 0) +
      (ContinuousLinearMap.proj (1 : Fin 2)).smulRight (v 1)
  have hL (i : Fin 2) : L (triangleDirections i) = (v i : E) := by
    change triangleDirections i 0 • (v 0 : E) + triangleDirections i 1 • (v 1 : E) = v i
    fin_cases i <;> simp [triangleDirections]
  let f (z : TriangleCoordinates) := q p + L z
  let g := q.symm ∘ f
  let U := f ⁻¹' interior q.target
  have hf : ContDiff ℝ ∞ f := contDiff_const.add L.contDiff
  have hU : IsOpen U := isOpen_interior.preimage hf.continuous
  have hp : q p ∈ interior q.target :=
    (ModelWithCorners.isInteriorPoint_iff_of_mem_atlas (I := I) (n := ∞)
      (by simp) (chart_mem_atlas H p) (mem_chart_source H p)).mp
      BoundarylessManifold.isInteriorPoint
  have hf0 : f 0 = q p := by simp [f]
  have h0 : 0 ∈ U := by change f 0 ∈ interior q.target; rwa [hf0]
  have hg : ContMDiffOn 𝓘(ℝ, TriangleCoordinates) I ∞ g U :=
    (contMDiffOn_extChartAt_symm p).comp hf.contMDiff.contMDiffOn
      (fun z hz => show f z ∈ q.target from interior_subset
        (show f z ∈ interior q.target from hz))
  have h0g : g 0 = p := by
    change q.symm (f 0) = p
    rw [hf0, q.left_inv (mem_extChartAt_source p)]
  have hq : MDifferentiableAt 𝓘(ℝ, E) I q.symm (f 0) := by
    rw [hf0]
    have hq' : ContMDiffAt 𝓘(ℝ, E) I ∞ q.symm (q p) :=
      (contMDiffOn_extChartAt_symm p).contMDiffAt (mem_interior_iff_mem_nhds.mp hp)
    exact hq'.mdifferentiableAt (by simp)
  have hqd : mfderiv 𝓘(ℝ, E) I q.symm (q p) = ContinuousLinearMap.id ℝ E := by
    rw [← mfderivWithin_of_mem_nhds
      (Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp hp) (extChartAt_target_subset_range p))]
    exact mfderivWithin_range_extChartAt_symm
  have hfd : HasFDerivAt f L 0 := L.hasFDerivAt.const_add (q p)
  have hd (i : Fin 2) :
      (mfderiv 𝓘(ℝ, TriangleCoordinates) I g 0 (triangleDirections i) : E) = v i := by
    rw [mfderiv_comp_apply 0 hq hfd.differentiableAt.mdifferentiableAt,
      mfderiv_eq_fderiv, hfd.fderiv, hf0, hqd]
    change L (triangleDirections i) = (v i : E)
    exact hL i
  have hz := triangle_eval_zero_at_origin a h hU h0 hg
  have hval (y y' : M) (hy : y = y') (w : Fin 2 → E) : a y w = a y' w := by
    cases hy
    rfl
  change a (g 0) (fun i => mfderiv 𝓘(ℝ, TriangleCoordinates) I g 0
    (triangleDirections i)) = 0 at hz
  rw [hval _ _ h0g] at hz
  change a p v = (0 : ℝ)
  simpa only [hd] using hz

/-- Equality on every smoothly extendible triangle implies equality of the two-forms. -/
theorem differentialForm_two_eq_of_triangle_integrals (a b : DifferentialForm I M 2)
    (h : ∀ σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋2⦌,
      smoothSingularSimplexIntegral a σ = smoothSingularSimplexIntegral b σ) : a = b := by
  apply sub_eq_zero.mp
  apply differentialForm_two_eq_zero_of_triangle_integrals
  intro σ
  let D := reducedBarycentricSimplex 2
  let p := smoothSingularSimplexParam σ
  let v (z : TriangleCoordinates) (i : Fin 2) : TangentSpace I (p z) :=
    mfderivWithin 𝓘(ℝ, TriangleCoordinates) I p D z (triangleDirections i)
  change (∫ z in D, (a - b) (p z) (v z)) = 0
  have hsub (z : TriangleCoordinates) : (a - b) (p z) (v z) =
      a (p z) (v z) - b (p z) (v z) := by simp [sub_eq_add_neg]
  simp_rw [hsub]
  have ha : IntegrableOn (fun z => a (p z) (v z)) D :=
    smoothSingularSimplexIntegrand_integrableOn a σ
  have hb : IntegrableOn (fun z => b (p z) (v z)) D :=
    smoothSingularSimplexIntegrand_integrableOn b σ
  calc
    _ = smoothSingularSimplexIntegral a σ - smoothSingularSimplexIntegral b σ :=
      integral_sub ha hb
    _ = 0 := sub_eq_zero.mpr (h σ)

/-- The degree-two integration map on the whole smooth singular chain group is injective. -/
theorem differentialForm_two_eq_of_integrateSmoothRealSingularChains_eq
    (a b : DifferentialForm I M 2)
    (h : integrateSmoothRealSingularChains a = integrateSmoothRealSingularChains b) : a = b := by
  apply differentialForm_two_eq_of_triangle_integrals a b
  intro σ
  have hσ := congrArg
    (fun c : (smoothRealSingularChains I M).X 2 ⟶ compactPeriodRealCoefficients =>
      (smoothSingularSubcomplex I M : SSet.{u}).ιChainComplex σ ≫ c) h
  rw [simplex_comp_integrateSmoothRealSingularChains,
    simplex_comp_integrateSmoothRealSingularChains] at hσ
  have hv := DFunLike.congr_fun (congrArg ModuleCat.Hom.hom hσ) (1 : ULift.{u} ℝ)
  simpa only [ModuleCat.hom_ofHom, LinearMap.mulLeft_apply, mul_one, ULift.up_inj] using hv

/-- A cochain coboundary realized by integration of a smooth one-form certifies that
the same one-form is a primitive of the prescribed two-form. -/
theorem exteriorDerivative_eq_of_integrated_coboundary
    (a : DifferentialForm I M 1) (b : DifferentialForm I M 2)
    (h : (smoothRealSingularChains I M).d 2 1 ≫ integrateSmoothRealSingularChains a =
      integrateSmoothRealSingularChains b) : a.exteriorDerivative = b :=
  differentialForm_two_eq_of_integrateSmoothRealSingularChains_eq _ _
    ((integrateSmoothRealSingularChains_stokes_one a).trans h)

end SmoothPoincare.MasterTwo
