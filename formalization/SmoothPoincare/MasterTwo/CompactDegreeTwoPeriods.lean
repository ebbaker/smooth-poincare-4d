import DifferentialGeometry.Topology.Homology.SingularPair
import Mathlib.Algebra.Category.Grp.Injective
import Mathlib.AlgebraicTopology.SimplicialSet.Subcomplex
import Mathlib.Analysis.Calculus.TangentCone.Real
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import SmoothPoincare.MasterTwo.WeightedDeRhamPrimitives

/-! # Compact degree-two periods on smooth singular chains

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `31ec30b9`. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/

noncomputable section

open AlgebraicTopology Bundle CategoryTheory CategoryTheory.Limits Convexity DifferentialGeometry Filter MeasureTheory Set
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- The map on full barycentric coordinates that sums the weights over each fiber of `g`. -/
def simplexAmbientMap {n m : ℕ} (g : Fin (n + 1) → Fin (m + 1))
    (x : Fin (n + 1) → ℝ) (j : Fin (m + 1)) : ℝ :=
  ∑ i ∈ Finset.univ.filter (fun i => g i = j), x i

private theorem simplexAmbientMap_smooth {n m : ℕ} (g : Fin (n + 1) → Fin (m + 1)) :
    ContMDiff 𝓘(ℝ, Fin (n + 1) → ℝ) 𝓘(ℝ, Fin (m + 1) → ℝ) ∞ (simplexAmbientMap g) := by
  apply contMDiff_iff_contDiff.mpr
  rw [contDiff_pi]
  intro j
  unfold simplexAmbientMap
  fun_prop

theorem simplexAmbientMap_weights {n m : ℕ} (g : Fin (n + 1) → Fin (m + 1))
    (x : StdSimplex ℝ (Fin (n + 1))) :
    simplexAmbientMap g x.weights = (StdSimplex.map g x).weights := by
  funext j
  unfold simplexAmbientMap
  rw [StdSimplex.weights_map, Finsupp.mapDomain_fintype, Finsupp.coe_finsetSum, Finset.sum_apply]
  calc
    _ = ∑ i ∈ Finset.univ.filter (fun i => g i = j),
        Finsupp.single (g i) (x.weights i) j := by
      refine Finset.sum_congr rfl fun i hi => ?_
      obtain rfl : g i = j := (Finset.mem_filter.mp hi).2
      simp
    _ = _ := Finset.sum_subset (Finset.filter_subset _ _) fun i _ hi =>
      Finsupp.single_eq_of_ne' (by simpa using hi)

/-- The simplices are continuous singular simplices whose barycentric formulas extend smoothly
to an open neighborhood of the closed standard simplex. -/
def smoothSingularSubcomplex (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] :
    (TopCat.toSSet.obj (TopCat.of M)).Subcomplex where
  obj n := {σ | ∃ (V : Set (Fin (n.unop.len + 1) → ℝ)) (f : (Fin (n.unop.len + 1) → ℝ) → M),
    IsOpen V ∧ (∀ x : StdSimplex ℝ (Fin (n.unop.len + 1)), (x.weights : _ → ℝ) ∈ V) ∧
    ContMDiffOn 𝓘(ℝ, Fin (n.unop.len + 1) → ℝ) I ∞ f V ∧
    ∀ x, f x.weights = (TopCat.of M).toSSetObjEquiv n σ x}
  map {n m} g := by
    rintro σ ⟨V, f, hV, hmem, hf, heq⟩
    let A := simplexAmbientMap (n := m.unop.len) (m := n.unop.len) (fun j => g.unop j)
    have hA := simplexAmbientMap_smooth (fun j => g.unop j)
    refine ⟨A ⁻¹' V, f ∘ A, hV.preimage hA.continuous, ?_,
      hf.comp (hA.contMDiffOn) (fun _ hy => hy), ?_⟩
    · intro x
      change A x.weights ∈ V
      rw [show A x.weights = (StdSimplex.map g.unop x).weights from
        simplexAmbientMap_weights (fun j => g.unop j) x]
      exact hmem (StdSimplex.map g.unop x)
    · intro x
      change f (A x.weights) = _
      rw [show A x.weights = (StdSimplex.map g.unop x).weights from
        simplexAmbientMap_weights (fun j => g.unop j) x, heq]
      exact (TopCat.toSSetObjEquiv_naturality_apply g.unop σ x).symm

/-- Real coefficients in the pinned singular-homology API over the category of abelian groups. -/
abbrev compactPeriodRealCoefficients : ModuleCat.{u} ℤ := ModuleCat.of ℤ (ULift.{u} ℝ)

/-- The ordinary alternating boundary maps restricted to smoothly extendible simplices. -/
abbrev smoothRealSingularChains (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] :
    ChainComplex (ModuleCat.{u} ℤ) ℕ :=
  (smoothSingularSubcomplex I M : SSet.{u}).chainComplex compactPeriodRealCoefficients

/-- Forget the smooth extension and use the same singular simplex and real coefficient. -/
abbrev smoothRealSingularInclusion (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] :
    smoothRealSingularChains I M ⟶
      DifferentialGeometry.Topology.SingularPair.singularChains compactPeriodRealCoefficients
        (TopCat.of M) :=
  SSet.chainComplexMap (smoothSingularSubcomplex I M).ι compactPeriodRealCoefficients

/-- The standard simplex in the coordinates of vertices `1, …, k`, with vertex zero
at the origin. The coordinate order gives the orientation. -/
def reducedBarycentricSimplex (k : ℕ) : Set (Fin k → ℝ) :=
  {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i ≤ 1}

theorem uniqueDiffOn_reducedBarycentricSimplex (k : ℕ) :
    UniqueDiffOn ℝ (reducedBarycentricSimplex k) := by
  apply uniqueDiffOn_convex
  · intro x hx y hy a b ha hb hab
    change (∀ i, 0 ≤ a * x i + b * y i) ∧ ∑ i, (a * x i + b * y i) ≤ 1
    constructor
    · exact fun i => add_nonneg (mul_nonneg ha (hx.1 i)) (mul_nonneg hb (hy.1 i))
    · rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← hab]
      exact add_le_add (mul_le_of_le_one_right ha hx.2) (mul_le_of_le_one_right hb hy.2)
  · let U : Set (Fin k → ℝ) := (⋂ i : Fin k, {x | 0 < x i}) ∩ {x | ∑ i, x i < 1}
    have hU : IsOpen U := by
      apply IsOpen.inter
      · exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (continuous_apply i)
      · exact isOpen_lt (by fun_prop) continuous_const
    have hsub : U ⊆ reducedBarycentricSimplex k := by
      intro x hx
      exact ⟨fun i => le_of_lt ((mem_iInter.mp hx.1) i), le_of_lt hx.2⟩
    let c : ℝ := ((k : ℝ) + 1)⁻¹
    refine ⟨fun _ => c, (interior_maximal hsub hU) ?_⟩
    refine ⟨mem_iInter.mpr fun _ => by simp [c]; positivity, ?_⟩
    change ∑ _i : Fin k, c < 1
    have hpos : (0 : ℝ) < (k : ℝ) + 1 := by positivity
    simp [c, nsmul_eq_mul, ← div_eq_mul_inv, div_lt_one hpos]

/-- Recover the zeroth weight from the reduced weights so that the full weights sum to one. -/
def barycentricWeights {k : ℕ} (x : Fin k → ℝ) : Fin (k + 1) → ℝ :=
  Fin.cons (1 - ∑ i, x i) x

theorem contMDiff_barycentricWeights (k : ℕ) :
    ContMDiff 𝓘(ℝ, Fin k → ℝ) 𝓘(ℝ, Fin (k + 1) → ℝ) ∞ (barycentricWeights (k := k)) := by
  apply contMDiff_iff_contDiff.mpr
  rw [contDiff_pi]
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · change ContDiff ℝ ∞ fun x : Fin k → ℝ => 1 - ∑ j, x j
    fun_prop
  · change ContDiff ℝ ∞ fun x : Fin k → ℝ => x j
    fun_prop

/-- Regard a reduced barycentric point in the closed simplex as a point of the standard simplex. -/
def simplexPoint {k : ℕ} {x : Fin k → ℝ} (hx : x ∈ reducedBarycentricSimplex k) :
    StdSimplex ℝ (Fin (k + 1)) where
  weights := Finsupp.equivFunOnFinite.symm (barycentricWeights x)
  nonneg := by
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · simpa [barycentricWeights] using sub_nonneg.mpr hx.2
    · simpa [barycentricWeights] using hx.1 j
  total := by
    rw [Finsupp.sum_fintype _ _ (by simp), Fin.sum_univ_succ]
    simp [barycentricWeights]

/-- The parametrization of the simplex on the reduced closed simplex. Its derivative below
is taken within that simplex. -/
def smoothSingularSimplexParam {k : ℕ} (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌)
    (x : Fin k → ℝ) : M := by
  classical
  let f := (TopCat.of M).toSSetObjEquiv (Opposite.op ⦋k⦌) σ.1
  exact if hx : x ∈ reducedBarycentricSimplex k then f (simplexPoint hx) else f (StdSimplex.single 0)

theorem smoothSingularSimplexParam_smoothOn {k : ℕ}
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌) :
    ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ (smoothSingularSimplexParam σ) (reducedBarycentricSimplex k) := by
  obtain ⟨U, f, _, hmem, hf, heq⟩ := σ.2
  have hweights := contMDiff_barycentricWeights k
  have hparam : ContMDiffOn 𝓘(ℝ, Fin k → ℝ) I ∞ (f ∘ barycentricWeights) (reducedBarycentricSimplex k) :=
    hf.comp hweights.contMDiffOn (fun x hx => by
      simpa [simplexPoint] using hmem (simplexPoint hx))
  apply hparam.congr
  intro x hx
  unfold smoothSingularSimplexParam
  rw [dite_eq_left hx]
  simpa [simplexPoint, Function.comp_def] using (heq (simplexPoint hx)).symm

/-- Pull back the form in ordered barycentric coordinates and integrate with ordinary
Lebesgue measure on the reduced simplex. The derivatives use the same continuous
simplex on the whole closed domain. -/
def smoothSingularSimplexIntegral {k : ℕ} (a : DifferentialForm I M k)
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌) : ℝ :=
  ∫ x in reducedBarycentricSimplex k,
    a (smoothSingularSimplexParam σ x) (fun i =>
      mfderivWithin 𝓘(ℝ, Fin k → ℝ) I (smoothSingularSimplexParam σ)
        (reducedBarycentricSimplex k) x (Pi.single i 1))

private theorem continuousOn_smoothSingularSimplexIntegrand {k : ℕ} (a : DifferentialForm I M k)
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌) :
    ContinuousOn (fun x => a (smoothSingularSimplexParam σ x) (fun i =>
      mfderivWithin 𝓘(ℝ, Fin k → ℝ) I (smoothSingularSimplexParam σ)
        (reducedBarycentricSimplex k) x (Pi.single i 1))) (reducedBarycentricSimplex k) := by
  let V := Fin k → ℝ
  let J : ModelWithCorners ℝ V V := 𝓘(ℝ, V)
  let D := reducedBarycentricSimplex k
  let f := smoothSingularSimplexParam σ
  let A := E [⋀^Fin k]→L[ℝ] ℝ
  let ABundle := Bundle.continuousAlternatingMap ℝ (Fin k) E (TangentSpace I) ℝ (Bundle.Trivial M ℝ)
  have hf := smoothSingularSimplexParam_smoothOn σ
  have hD : UniqueMDiffOn J D := (uniqueDiffOn_reducedBarycentricSimplex k).uniqueMDiffOn
  let v (i : Fin k) (x : V) : TangentSpace J x := Pi.single i 1
  let d (i : Fin k) (x : V) : TangentBundle I M := tangentMapWithin J I f D ⟨x, v i x⟩
  have hd (i : Fin k) : ContinuousOn (d i) D := by
    have hv : Continuous (fun x : V => (⟨x, v i x⟩ : TangentBundle J V)) := by
      change Continuous ((tangentBundleModelSpaceHomeomorph J).symm ∘ fun x : V => (x, Pi.single i 1))
      exact (tangentBundleModelSpaceHomeomorph J).symm.continuous.comp (continuous_id.prodMk continuous_const)
    exact (hf.continuousOn_tangentMapWithin (by simp) hD).comp hv.continuousOn (fun x hx => hx)
  intro x hx
  let e := trivializationAt E (TangentSpace I) (f x)
  let eA := trivializationAt A ABundle (f x)
  let aLocal (y : M) : A := (eA ⟨y, a y⟩).2
  let vLocal (i : Fin k) (y : V) : E := (e (d i y)).2
  have hex : f x ∈ e.baseSet := mem_baseSet_trivializationAt _ _ _
  have heAx : f x ∈ eA.baseSet := mem_baseSet_trivializationAt _ _ _
  have hbase : ContinuousWithinAt f D x := hf.continuousOn x hx
  have ha : ContinuousWithinAt (fun y => aLocal (f y)) D x :=
    ((eA.contMDiffAt_section_iff heAx).mp (a.contMDiff_toFun (f x))).continuousAt.comp_continuousWithinAt hbase
  have hv (i : Fin k) : ContinuousWithinAt (vLocal i) D x := by
    have he : ContinuousAt e (d i x) := e.toOpenPartialHomeomorph.continuousAt (e.mem_source.mpr hex)
    exact (he.comp_continuousWithinAt (hd i x hx)).snd
  have hvec : ContinuousWithinAt (fun y i => vLocal i y) D x := continuousWithinAt_pi.mpr hv
  have hval : ContinuousWithinAt (fun y => aLocal (f y) (fun i => vLocal i y)) D x :=
    ha.eval hvec
  apply hval.congr_of_eventuallyEq_of_mem _ hx
  filter_upwards [hbase (e.open_baseSet.mem_nhds hex)] with y hy
  change a (f y) (fun i => mfderivWithin J I f D y (v i y)) = aLocal (f y) (fun i => vLocal i y)
  dsimp only [aLocal]
  rw [continuousAlternatingMap_trivializationAt_apply]
  apply congrArg (fun z => a (f y) z)
  funext i
  change mfderivWithin J I f D y (v i y) = e.symmL ℝ (f y) (vLocal i y)
  rw [show vLocal i y = e.continuousLinearMapAt ℝ (f y) (mfderivWithin J I f D y (v i y)) from
    (e.continuousLinearMapAt_apply_of_mem ℝ hy _).symm]
  exact (e.symmL_continuousLinearMapAt (R := ℝ) hy _).symm

theorem isCompact_reducedBarycentricSimplex (k : ℕ) :
    IsCompact (reducedBarycentricSimplex k) := by
  apply (isCompact_Icc (a := (0 : Fin k → ℝ)) (b := 1)).of_isClosed_subset
  · have hc : IsClosed (⋂ i : Fin k, Set.ofPred (fun x : Fin k → ℝ => 0 ≤ x i)) :=
      isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)
    convert hc.inter (isClosed_le (f := fun x : Fin k → ℝ => ∑ i, x i) (g := fun _ => 1)
      (by fun_prop) continuous_const) using 1
    ext x
    simp [reducedBarycentricSimplex]
  · intro x hx
    refine ⟨hx.1, ?_⟩
    intro i
    exact (Finset.single_le_sum (fun j _ => hx.1 j) (Finset.mem_univ i)).trans hx.2

/-- Every integral defining the simplex pairing has an integrable pullback density. -/
theorem smoothSingularSimplexIntegrand_integrableOn {k : ℕ} (a : DifferentialForm I M k)
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌) :
    IntegrableOn (fun x => a (smoothSingularSimplexParam σ x) (fun i =>
      mfderivWithin 𝓘(ℝ, Fin k → ℝ) I (smoothSingularSimplexParam σ)
        (reducedBarycentricSimplex k) x (Pi.single i 1))) (reducedBarycentricSimplex k) :=
  (continuousOn_smoothSingularSimplexIntegrand a σ).integrableOn_compact (isCompact_reducedBarycentricSimplex k)

/-- Extend pullback integration to chains by sending the real coefficient of each
simplex to its product with the simplex integral. -/
def integrateSmoothRealSingularChains {k : ℕ} (a : DifferentialForm I M k) :
    (smoothRealSingularChains I M).X k ⟶ compactPeriodRealCoefficients :=
  let S := (smoothSingularSubcomplex I M : SSet.{u})
  (S.isColimitChainComplexXCofan compactPeriodRealCoefficients k).desc
    (Cofan.mk _ fun σ => ModuleCat.ofHom (LinearMap.mulLeft ℤ (ULift.up (smoothSingularSimplexIntegral a σ))))

theorem simplex_comp_integrateSmoothRealSingularChains {k : ℕ} (a : DifferentialForm I M k)
    (σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k⦌) :
    (smoothSingularSubcomplex I M : SSet.{u}).ιChainComplex σ ≫ integrateSmoothRealSingularChains a =
      ModuleCat.ofHom (LinearMap.mulLeft ℤ (ULift.up (smoothSingularSimplexIntegral a σ))) := by
  unfold integrateSmoothRealSingularChains
  exact ((smoothSingularSubcomplex I M : SSet.{u}).isColimitChainComplexXCofan
    compactPeriodRealCoefficients k).fac _ (Discrete.mk σ)

@[simp] theorem integrateSmoothRealSingularChains_zero (k : ℕ) :
    integrateSmoothRealSingularChains (0 : DifferentialForm I M k) = 0 := by
  apply SSet.chainComplex_hom_ext
  intro σ
  rw [simplex_comp_integrateSmoothRealSingularChains, comp_zero]
  have h : smoothSingularSimplexIntegral (0 : DifferentialForm I M k) σ = 0 := by
    simp [smoothSingularSimplexIntegral]
  rw [h]
  apply ModuleCat.hom_ext
  ext x
  simp [LinearMap.mulLeft_apply]

variable [BoundarylessManifold I M]

private def periodCoefficient : ℝ →+ (compactPeriodRealCoefficients.{u} ⟶ compactPeriodRealCoefficients.{u}) where
  toFun r := ModuleCat.ofHom (LinearMap.mulLeft ℤ (ULift.up r))
  map_zero' := by
    apply ModuleCat.hom_ext
    ext c
    simp [LinearMap.mulLeft_apply]
  map_add' r s := by
    apply ModuleCat.hom_ext
    ext c
    simp [LinearMap.mulLeft_apply, add_mul]

/-- Alternating face Stokes on the individual simplices suffices for Stokes on chains. -/
theorem integrateSmoothRealSingularChains_stokes_of_simplex {k : ℕ} (a : DifferentialForm I M k)
    (h : ∀ σ : (smoothSingularSubcomplex I M : SSet.{u}) _⦋k + 1⦌,
      smoothSingularSimplexIntegral a.exteriorDerivative σ =
        ∑ i : Fin (k + 2), (-1 : ℝ) ^ i.val *
          smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ i σ)) :
    integrateSmoothRealSingularChains a.exteriorDerivative =
      (smoothRealSingularChains I M).d (k + 1) k ≫ integrateSmoothRealSingularChains a := by
  apply SSet.chainComplex_hom_ext
  intro σ
  rw [simplex_comp_integrateSmoothRealSingularChains, SSet.ιChainComplex_d_assoc, Preadditive.sum_comp]
  simp only [Preadditive.zsmul_comp, simplex_comp_integrateSmoothRealSingularChains]
  change periodCoefficient (smoothSingularSimplexIntegral a.exteriorDerivative σ) =
    ∑ i : Fin (k + 2), ((-1 : ℤ) ^ i.val) •
      periodCoefficient (smoothSingularSimplexIntegral a ((smoothSingularSubcomplex I M : SSet.{u}).δ i σ))
  simp only [← map_zsmul, ← map_sum]
  congr 1
  simpa using h σ

/-- Degree-two Stokes identities, relative smoothing on degree-two homology, and detection
of exactness by periods on smooth cycles. -/
structure CompactDegreeTwoPeriodData (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [BoundarylessManifold I M] where
  stokes_one (a : DifferentialForm I M 1) :
    integrateSmoothRealSingularChains a.exteriorDerivative =
      (smoothRealSingularChains I M).d 2 1 ≫ integrateSmoothRealSingularChains a
  stokes_two (b : DifferentialForm I M 2) :
    integrateSmoothRealSingularChains b.exteriorDerivative =
      (smoothRealSingularChains I M).d 3 2 ≫ integrateSmoothRealSingularChains b
  injective_homology_two : Mono (HomologicalComplex.homologyMap (smoothRealSingularInclusion I M) 2)
  detect (b : DifferentialForm I M 2) (hb : b.exteriorDerivative = 0)
    (hperiod : (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0) :
      ∃ a : DifferentialForm I M 1, a.exteriorDerivative = b

namespace CompactDegreeTwoPeriodData

variable (P : CompactDegreeTwoPeriodData I M)

/-- The actual degree-two periods of a closed form descend through smooth real homology. -/
def homologyPeriod (b : DifferentialForm I M 2) (hb : b.exteriorDerivative = 0) :
    (smoothRealSingularChains I M).homology 2 ⟶ compactPeriodRealCoefficients := by
  let K := smoothRealSingularChains I M
  have hbound : K.toCycles 3 2 ≫ K.iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 := by
    rw [← Category.assoc, K.toCycles_i, ← P.stokes_two, hb, integrateSmoothRealSingularChains_zero]
  exact (K.homologyIsCokernel (i := 3) (j := 2) (by simp)).desc (CokernelCofork.ofπ _ hbound)

theorem homologyπ_comp_homologyPeriod (b : DifferentialForm I M 2) (hb : b.exteriorDerivative = 0) :
    (smoothRealSingularChains I M).homologyπ 2 ≫ P.homologyPeriod b hb =
      (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains b := by
  unfold homologyPeriod
  exact IsColimit.fac (C := ModuleCat.{u} ℤ) _ _ WalkingParallelPair.one

include P in
/-- Exact forms evaluate to zero on every smooth real two-cycle. -/
theorem cycles_integrate_exteriorDerivative (a : DifferentialForm I M 1) :
    (smoothRealSingularChains I M).iCycles 2 ≫ integrateSmoothRealSingularChains a.exteriorDerivative = 0 := by
  rw [P.stokes_one, ← Category.assoc, HomologicalComplex.iCycles_d, zero_comp]

/-- A closed smooth two-form is exact if and only if its homology period vanishes. -/
theorem exact_iff_homologyPeriod_eq_zero (b : DifferentialForm I M 2) (hb : b.exteriorDerivative = 0) :
    (∃ a : DifferentialForm I M 1, a.exteriorDerivative = b) ↔ P.homologyPeriod b hb = 0 := by
  constructor
  · rintro ⟨a, rfl⟩
    apply (cancel_epi ((smoothRealSingularChains I M).homologyπ 2)).mp
    rw [P.homologyπ_comp_homologyPeriod, P.cycles_integrate_exteriorDerivative, comp_zero]
  · intro h
    apply P.detect b hb
    rw [← P.homologyπ_comp_homologyPeriod b hb, h, comp_zero]

/-- Relative smoothing allows a closed form's periods to factor through the real singular
homology of the carrier. The extension uses injectivity of the real additive group. -/
theorem exists_singularHomologyPeriod (b : DifferentialForm I M 2) (hb : b.exteriorDerivative = 0) :
    ∃ φ : DifferentialGeometry.Topology.SingularPair.singularHomology
      compactPeriodRealCoefficients (TopCat.of M) 2 ⟶ compactPeriodRealCoefficients,
      HomologicalComplex.homologyMap (smoothRealSingularInclusion I M) 2 ≫ φ =
        P.homologyPeriod b hb := by
  let := P.injective_homology_two
  have : CategoryTheory.Injective (compactPeriodRealCoefficients.{u}) :=
    Module.injective_object_of_injective_module ℤ (ULift ℝ)
      (inj := (Module.Baer.of_divisible (ULift ℝ)).injective)
  exact CategoryTheory.Injective.factors (P.homologyPeriod b hb)
    (HomologicalComplex.homologyMap (smoothRealSingularInclusion I M) 2)

include P in
/-- Period detection and relative smoothing transfer vanishing of genuine real singular
homology to the smooth degree-two de Rham object. -/
theorem isZero_deRham_two
    (htop : IsZero (DifferentialGeometry.Topology.SingularPair.singularHomology
      compactPeriodRealCoefficients (TopCat.of M) 2)) :
    IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2) := by
  let K := DifferentialForm.deRhamCochainComplex (IM := I) (M := M)
  apply (K.exactAt_iff_isZero_homology 2).mp
  apply (K.exactAt_iff' 1 2 3 (by simp) (by simp)).mpr
  apply (ShortComplex.moduleCat_exact_iff _).mpr
  change ∀ b : K.X 2, K.d 2 3 b = 0 → ∃ a : K.X 1, K.d 1 2 a = b
  dsimp only [K]
  rw [DifferentialForm.deRhamCochainComplex_d, DifferentialForm.deRhamCochainComplex_d]
  intro b hb
  apply (P.exact_iff_homologyPeriod_eq_zero b hb).mpr
  obtain ⟨φ, hφ⟩ := P.exists_singularHomologyPeriod b hb
  rw [← hφ, htop.eq_zero_of_src φ]
  exact comp_zero

end CompactDegreeTwoPeriodData
end SmoothPoincare.MasterTwo
