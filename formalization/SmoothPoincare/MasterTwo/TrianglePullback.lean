import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods
import DifferentialGeometry.Tensor.Exterior.Pullback

/-! # Exterior derivative in smooth simplex coordinates

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology Bundle DifferentialGeometry Filter MeasureTheory Set
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M] [BoundarylessManifold I M]

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Pull a smooth form back to coefficients on a vector-space domain. -/
def coordinatePullback {k : ℕ} (a : DifferentialForm I M k) (f : V → M)
    (x : V) : V [⋀^Fin k]→L[ℝ] ℝ :=
  (a (f x)).compContinuousLinearMap (mfderiv 𝓘(ℝ, V) I f x)

/-- Smoothness and naturality at every point of the open smoothness domain. -/
theorem coordinatePullback_germ {k : ℕ} (a : DifferentialForm I M k)
    {f : V → M} {U : Set V} {x : V} (hU : IsOpen U)
    (hf : ContMDiffOn 𝓘(ℝ, V) I ∞ f U) (hx : x ∈ U) :
    ContDiffAt ℝ ∞ (coordinatePullback a f) x ∧
      extDeriv (coordinatePullback a f) x = coordinatePullback a.exteriorDerivative f x := by
  have hfx := hf.contMDiffAt (hU.mem_nhds hx)
  let q := f x
  let c := extChartAt I q
  let T : V → E := c ∘ f
  let A (j : ℕ) := E [⋀^Fin j]→L[ℝ] ℝ
  let e (j : ℕ) := trivializationAt (A j)
    (Bundle.continuousAlternatingMap ℝ (Fin j) E (TangentSpace I) ℝ (Bundle.Trivial M ℝ)) q
  let rep {j : ℕ} (b : DifferentialForm I M j) (y : E) : A j :=
    (e j ⟨c.symm y, b (c.symm y)⟩).2
  have hchart {y : V} (hy : f y ∈ c.source) : f y ∈ (chartAt H q).source := by
    simpa only [c, extChartAt_source] using hy
  have hT {y : V} (hy : f y ∈ c.source) (hyf : ContMDiffAt 𝓘(ℝ, V) I ∞ f y) :
      ContDiffAt ℝ ∞ T y :=
    ((contMDiffAt_extChartAt' (I := I) (x := q) (n := ∞) (hchart hy)).comp y hyf).contDiffAt
  have htarget {y : V} (hy : f y ∈ c.source) : T y ∈ interior c.target :=
    (ModelWithCorners.isInteriorPoint_iff_of_mem_atlas (I := I) (n := ∞)
      (by simp) (chart_mem_atlas H q) (hchart hy)).mp BoundarylessManifold.isInteriorPoint
  have hsrc : f x ∈ c.source := mem_extChartAt_source q
  have hTx : ContDiffAt ℝ ∞ T x := hT hsrc hfx
  have hrep : ContDiffAt ℝ ∞ (rep a) (T x) :=
    (DifferentialForm.localRep_contDiffOn a q).contDiffAt
      (mem_interior_iff_mem_nhds.mp (htarget hsrc))
  have htransport {j : ℕ} (b : DifferentialForm I M j) {y : V} (hy : f y ∈ c.source)
      (hyf : ContMDiffAt 𝓘(ℝ, V) I ∞ f y) :
      coordinatePullback b f y =
        (rep b (T y)).compContinuousLinearMap (fderiv ℝ T y) := by
    have hne : c.symm ∘ T =ᶠ[𝓝 y] f := by
      filter_upwards [hyf.continuousAt.preimage_mem_nhds (extChartAt_source_mem_nhds' hy)]
        with z hz using c.left_inv hz
    have hint : c.target ∈ 𝓝 (T y) := mem_interior_iff_mem_nhds.mp (htarget hy)
    have hc : ContMDiffAt 𝓘(ℝ, E) I ∞ c.symm (T y) :=
      (contMDiffOn_extChartAt_symm q).contMDiffAt hint
    have hd := mfderiv_comp (I := 𝓘(ℝ, V)) (I' := 𝓘(ℝ, E)) (I'' := I) y
      (hc.mdifferentiableAt (by simp)) ((hT hy hyf).contMDiffAt.mdifferentiableAt (by simp))
    rw [hne.mfderiv_eq, mfderiv_eq_fderiv] at hd
    have htr := TangentBundle.symmL_trivializationAt (I := I) (hchart hy)
    change (trivializationAt E (TangentSpace I) q).symmL ℝ (f y) =
      mfderivWithin 𝓘(ℝ, E) I c.symm (range I) (T y) at htr
    rw [mfderivWithin_of_mem_nhds (Filter.mem_of_superset hint (extChartAt_target_subset_range q))]
      at htr
    have hrep_y : rep b (T y) = (b (f y)).compContinuousLinearMap
        (mfderiv 𝓘(ℝ, E) I c.symm (T y)) := by
      dsimp only [rep, e, T, Function.comp_apply]
      rw [c.left_inv hy, continuousAlternatingMap_trivializationAt_apply, htr]
      rfl
    rw [coordinatePullback, hrep_y]
    ext v
    change b (f y) (fun i => mfderiv 𝓘(ℝ, V) I f y (v i)) =
      b (f y) (fun i => mfderiv 𝓘(ℝ, E) I c.symm (T y) (fderiv ℝ T y (v i)))
    exact congrArg (b (f y)) (funext fun i => DFunLike.congr_fun hd (v i))
  have hrep_eq : coordinatePullback a f =ᶠ[𝓝 x]
      fun y => (rep a (T y)).compContinuousLinearMap (fderiv ℝ T y) := by
    filter_upwards [hfx.continuousAt.preimage_mem_nhds (extChartAt_source_mem_nhds q (I := I)),
      hU.mem_nhds hx] with y hy hyU
    exact htransport a hy (hf.contMDiffAt (hU.mem_nhds hyU))
  constructor
  · have hfd : ContDiffAt ℝ ∞ (fderiv ℝ T) x := hTx.fderiv_right (by simp)
    have hCLM := (ContinuousAlternatingMap.compContinuousLinearMapCLM_contDiff_of_space_real
      (F₁ := V) (F₁' := E) (F₂ := ℝ) (ι := Fin k)).of_le
        (show (∞ : ℕ∞ω) ≤ ⊤ from le_top)
    have hDiff : ContDiffAt ℝ ∞
        (fun y => (rep a (T y)).compContinuousLinearMap (fderiv ℝ T y)) x :=
      (hCLM.contDiffAt.comp x hfd).clm_apply (hrep.comp x hTx)
    exact hDiff.congr_of_eventuallyEq hrep_eq
  · have hext : rep a.exteriorDerivative (T x) = extDeriv (rep a) (T x) := by
      dsimp only [rep, T, Function.comp_apply]
      rw [c.left_inv hsrc, DifferentialForm.exteriorDerivative_apply]
      exact DifferentialForm.exteriorDerivative_localRepresentation a hsrc
        BoundarylessManifold.isInteriorPoint
    rw [hrep_eq.extDeriv_eq, extDeriv_pullback (hrep.differentiableAt (by simp)) hTx (by simp),
      ← hext, htransport a.exteriorDerivative hsrc hfx]

/-- The pullback of a form evaluated on a fixed tuple of vectors in simplex coordinates. -/
def simplexPullbackEval {k n : ℕ} (a : DifferentialForm I M k) (f : (Fin n → ℝ) → M)
    (v : Fin k → Fin n → ℝ) (z : Fin n → ℝ) : ℝ :=
  a (f z) (fun j => mfderiv 𝓘(ℝ, Fin n → ℝ) I f z (v j))

/-- These evaluations are smooth on the open domain of the extension. -/
theorem simplexPullbackEval_contDiffOn {k n : ℕ} (a : DifferentialForm I M k)
    {f : (Fin n → ℝ) → M} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin n → ℝ) I ∞ f U) (v : Fin k → Fin n → ℝ) :
    ContDiffOn ℝ ∞ (simplexPullbackEval a f v) U := by
  intro z hz
  have hp := (coordinatePullback_germ a hU hf hz).1
  let ev := ContinuousAlternatingMap.apply ℝ (Fin n → ℝ) ℝ v
  exact (ev.contDiff.contDiffAt.comp z hp).contDiffWithinAt

/-- A coordinate component of the pullback of a one-form along a simplex extension. -/
def simplexPullbackComponent {n : ℕ} (a : DifferentialForm I M 1) (f : (Fin n → ℝ) → M)
    (i : Fin n) : (Fin n → ℝ) → ℝ :=
  simplexPullbackEval a f (fun _ => Pi.single i 1)

/-- The one-form coefficients are smooth on the open domain of the extension. -/
theorem simplexPullbackComponent_contDiffOn {n : ℕ} (a : DifferentialForm I M 1)
    {f : (Fin n → ℝ) → M} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin n → ℝ) I ∞ f U) (i : Fin n) :
    ContDiffOn ℝ ∞ (simplexPullbackComponent a f i) U :=
  simplexPullbackEval_contDiffOn a hU hf _

/-- The ordered coefficient of a two-form pulled back to tetrahedron coordinates. -/
def tetrahedronPullbackComponent (a : DifferentialForm I M 2) (f : (Fin 3 → ℝ) → M)
    (i j : Fin 3) : (Fin 3 → ℝ) → ℝ :=
  simplexPullbackEval a f (fun r => Pi.single (![i, j] r) 1)

/-- The tetrahedron coefficients are smooth on the open domain of the extension. -/
theorem tetrahedronPullbackComponent_contDiffOn (a : DifferentialForm I M 2)
    {f : (Fin 3 → ℝ) → M} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin 3 → ℝ) I ∞ f U) (i j : Fin 3) :
    ContDiffOn ℝ ∞ (tetrahedronPullbackComponent a f i j) U :=
  simplexPullbackEval_contDiffOn a hU hf _

/-- The closed reduced simplex is Lebesgue measurable. -/
theorem measurableSet_reducedBarycentricSimplex (n : ℕ) : MeasurableSet (reducedBarycentricSimplex n) := by
  have hc : IsClosed (⋂ i : Fin n, Set.ofPred (fun z : Fin n → ℝ => 0 ≤ z i)) :=
    isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)
  have h2 : IsClosed (Set.ofPred (fun z : Fin n → ℝ => ∑ i, z i ≤ 1)) :=
    isClosed_le (by fun_prop) continuous_const
  convert (hc.inter h2).measurableSet using 1
  ext z
  simp [reducedBarycentricSimplex]

/-- In the ordered reduced coordinates, the simplex integral of the exterior derivative
equals the integral of the signed sum of within-simplex derivatives of the pullback. -/
theorem smoothSingularSimplexIntegral_exteriorDerivative {k : ℕ}
    (a : DifferentialForm I M k) (σ : (smoothSingularSubcomplex I M : SSet) _⦋k + 1⦌)
    {f : (Fin (k + 1) → ℝ) → M} {U : Set (Fin (k + 1) → ℝ)}
    (hU : IsOpen U) (hD : reducedBarycentricSimplex (k + 1) ⊆ U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin (k + 1) → ℝ) I ∞ f U)
    (heq : EqOn f (smoothSingularSimplexParam σ) (reducedBarycentricSimplex (k + 1))) :
    let e : Fin (k + 1) → Fin (k + 1) → ℝ := fun i => Pi.single i 1
    smoothSingularSimplexIntegral a.exteriorDerivative σ =
      ∫ z in reducedBarycentricSimplex (k + 1), ∑ i : Fin (k + 1),
        ((-1 : ℤ) ^ i.val) • fderivWithin ℝ (simplexPullbackEval a f (i.removeNth e))
          (reducedBarycentricSimplex (k + 1)) z (e i) := by
  intro e
  unfold smoothSingularSimplexIntegral
  apply setIntegral_congr_fun (measurableSet_reducedBarycentricSimplex (k + 1))
  intro z hz
  have hfd := hf.contMDiffAt (hU.mem_nhds (hD hz))
  have huniq := uniqueDiffOn_reducedBarycentricSimplex (k + 1) z hz
  have hcmp := mfderivWithin_congr_of_mem (I := 𝓘(ℝ, Fin (k + 1) → ℝ)) (I' := I) heq hz
  have hamb := mfderivWithin_eq_mfderiv huniq.uniqueMDiffWithinAt
    (hfd.mdifferentiableAt (by simp))
  have hder (v : Fin (k + 1) → ℝ) :
      (mfderivWithin 𝓘(ℝ, Fin (k + 1) → ℝ) I (smoothSingularSimplexParam σ)
          (reducedBarycentricSimplex (k + 1)) z v : E) =
        mfderiv 𝓘(ℝ, Fin (k + 1) → ℝ) I f z v :=
    (DFunLike.congr_fun hcmp v).symm.trans (DFunLike.congr_fun hamb v)
  have hval (y y' : M) (hy : y = y') (v : Fin (k + 1) → E) :
      a.exteriorDerivative y v = a.exteriorDerivative y' v := by
    cases hy
    rfl
  let β := coordinatePullback a f
  obtain ⟨hβ, hnat⟩ := coordinatePullback_germ a hU hf (hD hz)
  have hwithin : extDerivWithin β (reducedBarycentricSimplex (k + 1)) z = extDeriv β z := by
    unfold extDerivWithin extDeriv
    rw [fderivWithin_eq_fderiv huniq (hβ.differentiableAt (by simp))]
  change a.exteriorDerivative (smoothSingularSimplexParam σ z) (fun i =>
      mfderivWithin 𝓘(ℝ, Fin (k + 1) → ℝ) I (smoothSingularSimplexParam σ)
        (reducedBarycentricSimplex (k + 1)) z (e i)) = _
  rw [hval _ _ (heq hz).symm]
  simp_rw [hder]
  change coordinatePullback a.exteriorDerivative f z e = _
  rw [← hnat, ← hwithin,
    extDerivWithin_apply (hβ.differentiableAt (by simp)).differentiableWithinAt huniq]
  rfl

/-- Green's interior density for an oriented smooth singular triangle. -/
theorem smoothSingularTriangleIntegral_exteriorDerivative
    (a : DifferentialForm I M 1) (σ : (smoothSingularSubcomplex I M : SSet) _⦋2⦌)
    {f : (Fin 2 → ℝ) → M} {U : Set (Fin 2 → ℝ)}
    (hU : IsOpen U) (hD : reducedBarycentricSimplex 2 ⊆ U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin 2 → ℝ) I ∞ f U)
    (heq : EqOn f (smoothSingularSimplexParam σ) (reducedBarycentricSimplex 2)) :
    smoothSingularSimplexIntegral a.exteriorDerivative σ =
      ∫ z in reducedBarycentricSimplex 2,
        fderivWithin ℝ (simplexPullbackComponent a f 1) (reducedBarycentricSimplex 2) z
          (Pi.single 0 1) -
        fderivWithin ℝ (simplexPullbackComponent a f 0) (reducedBarycentricSimplex 2) z
          (Pi.single 1 1) := by
  rw [smoothSingularSimplexIntegral_exteriorDerivative a σ hU hD hf heq]
  apply setIntegral_congr_fun (measurableSet_reducedBarycentricSimplex 2)
  intro z _
  let e : Fin 2 → Fin 2 → ℝ := fun i => Pi.single i 1
  have h0 : (0 : Fin 2).removeNth e = fun _ : Fin 1 => e 1 := by
    funext i
    fin_cases i
    rfl
  have h1 : (1 : Fin 2).removeNth e = fun _ : Fin 1 => e 0 := by
    funext i
    fin_cases i
    rfl
  change (∑ i : Fin 2, ((-1 : ℤ) ^ i.val) •
    fderivWithin ℝ (simplexPullbackEval a f (i.removeNth e)) (reducedBarycentricSimplex 2)
      z (e i)) = _
  simp only [Fin.sum_univ_two, h0, h1, Fin.val_zero, Fin.val_one, pow_zero,
    pow_one, one_smul, neg_smul, sub_eq_add_neg]
  rfl

/-- The divergence density for an oriented smooth singular tetrahedron. -/
theorem smoothSingularTetrahedronIntegral_exteriorDerivative
    (a : DifferentialForm I M 2) (σ : (smoothSingularSubcomplex I M : SSet) _⦋3⦌)
    {f : (Fin 3 → ℝ) → M} {U : Set (Fin 3 → ℝ)}
    (hU : IsOpen U) (hD : reducedBarycentricSimplex 3 ⊆ U)
    (hf : ContMDiffOn 𝓘(ℝ, Fin 3 → ℝ) I ∞ f U)
    (heq : EqOn f (smoothSingularSimplexParam σ) (reducedBarycentricSimplex 3)) :
    smoothSingularSimplexIntegral a.exteriorDerivative σ =
      ∫ z in reducedBarycentricSimplex 3,
        fderivWithin ℝ (tetrahedronPullbackComponent a f 1 2) (reducedBarycentricSimplex 3) z
          (Pi.single 0 1) -
        fderivWithin ℝ (tetrahedronPullbackComponent a f 0 2) (reducedBarycentricSimplex 3) z
          (Pi.single 1 1) +
        fderivWithin ℝ (tetrahedronPullbackComponent a f 0 1) (reducedBarycentricSimplex 3) z
          (Pi.single 2 1) := by
  rw [smoothSingularSimplexIntegral_exteriorDerivative a σ hU hD hf heq]
  apply setIntegral_congr_fun (measurableSet_reducedBarycentricSimplex 3)
  intro z _
  let e : Fin 3 → Fin 3 → ℝ := fun i => Pi.single i 1
  have h0 : (0 : Fin 3).removeNth e = fun r : Fin 2 => e (![1, 2] r) := by
    funext r
    fin_cases r <;> rfl
  have h1 : (1 : Fin 3).removeNth e = fun r : Fin 2 => e (![0, 2] r) := by
    funext r
    fin_cases r <;> rfl
  have h2 : (2 : Fin 3).removeNth e = fun r : Fin 2 => e (![0, 1] r) := by
    funext r
    fin_cases r <;> rfl
  change (∑ i : Fin 3, ((-1 : ℤ) ^ i.val) •
    fderivWithin ℝ (simplexPullbackEval a f (i.removeNth e)) (reducedBarycentricSimplex 3)
      z (e i)) = _
  rw [Fin.sum_univ_three, h0, h1, h2]
  norm_num [Fin.val_natCast, sub_eq_add_neg]
  rfl

end SmoothPoincare.MasterTwo
