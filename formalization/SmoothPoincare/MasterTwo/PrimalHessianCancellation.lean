import SmoothPoincare.MasterTwo.PrimalSymbolSquare
import SmoothPoincare.MasterTwo.PrimalSquareFrame
import SmoothPoincare.MasterTwo.PrimalTransposeCoefficients

/-! # Principal Hessian cancellation for the physical test-side square

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `2fe7e31`. Actual serving model and effort unavailable. The two symbols
use the actual marked test-side transpose and the ordinary chart coframe.
-/

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Tensor.Coordinates
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
open scoped ContDiff Manifold Matrix

namespace SmoothPoincare.MasterTwo

private theorem physicalGaugeSymbolPair_contract (t : PoleFibreScale) {ι : Type*} [Fintype ι]
    (ξ : ι → PoleCovector) (a b : PoleCovector) (H : ι → ι → ℝ)
    (hs : ∀ k l, H k l = H l k) :
    (∑ k, ∑ l, t.physicalGaugeSymbolPair (ξ k) (ξ l) a b * H k l) =
      (∑ k, ∑ l, t.dualMetric (ξ k) (ξ l) * H k l) * t.dualMetric a b := by
  let F k l := t.physicalGaugeSymbolPair (ξ k) (ξ l) a b
  have hswap : (∑ k, ∑ l, F l k * H k l) = ∑ k, ∑ l, F k l * H k l := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by rw [hs l k]
  have hpoint : (∑ k, ∑ l, (F k l * H k l + F l k * H k l)) =
      ∑ k, ∑ l, (2 * (t.dualMetric (ξ k) (ξ l) * H k l)) * t.dualMetric a b := by
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
    rw [← add_mul, t.physicalGaugeSymbolPair_polarized (ξ k) (ξ l) a b]
    ring
  simp only [Finset.sum_add_distrib, hswap, ← Finset.sum_mul, ← Finset.mul_sum] at hpoint
  change (∑ k, ∑ l, F k l * H k l) = _
  linarith only [hpoint]

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

local notation "X" => poleOpen p
local notation "Idx" => Fin (Module.finrank ℝ PoleModel)
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "One" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ

private local instance : NeZero (Module.finrank ℝ PoleModel) := ⟨by simp [PoleModel]⟩

private abbrev asCovector (A : One) : PoleCovector :=
  ((ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)).symm A).toLinearMap

/-- The output coefficient in the chart coframe after applying the physical
transpose symbol to one physical primal test symbol. The chart density is the
original volume factor. -/
def markedPrimalHessianCoefficient (q x : X) (j i k l : Idx) : ℝ :=
  let σ := markedGaugePrincipalSymbol d e x (markedPrimalChartCovector (I := I) q x l)
    (markedPrimalChartLowered (g := g) e q x i)
  let A := markedTransposeChartCoefficient d e q x σ.1 (σ.2 : PoleTwoForm) k
  chartDensity hₑ q x * markedPrimalChartCovector (I := I) q x j (metricSharp hₑ x (asCovector A))

omit [I.Boundaryless] in
private theorem markedPrimalChartCovector_eq_coord (q x : X) (j : Idx)
    (u : TangentSpace I x) :
    markedPrimalChartCovector (I := I) q x j u =
      (chartModelBasis PoleModel).coord j
        ((trivializationAt PoleModel (TangentSpace I) q).continuousLinearMapAt ℝ x u) := by
  let E := toEuclidean (E := PoleModel)
  let b := (EuclideanSpace.basisFun Idx ℝ).toBasis
  let w := (trivializationAt PoleModel (TangentSpace I) q).continuousLinearMapAt ℝ x u
  have hb : chartModelBasis PoleModel = b.map E.symm.toLinearEquiv := by
    apply Module.Basis.eq_of_apply_eq
    intro k
    simp only [chartModelBasis_apply, Module.Basis.map_apply, b, OrthonormalBasis.coe_toBasis,
      EuclideanSpace.basisFun_apply, ContinuousLinearEquiv.coe_toLinearEquiv, E]
  change b.coord j (E w) = (chartModelBasis PoleModel).coord j w
  rw [hb, Module.Basis.coord_apply, Module.Basis.coord_apply, Module.Basis.map_repr]
  rfl

omit [I.Boundaryless] in
set_option maxRecDepth 1500 in
set_option maxHeartbeats 600000 in
/-- The contracted coefficient uses the same density-weighted coordinate
readout as the exact Euclidean compact-test rule. -/
theorem markedPrimalHessianCoefficient_eq_read (q x : X) (hx : x ∈ (extChartAt I q).source)
    (j i k l : Idx) :
    let σ := markedGaugePrincipalSymbol d e x (markedPrimalChartCovector (I := I) q x l)
      (markedPrimalChartLowered (g := g) e q x i)
    markedPrimalHessianCoefficient d e q x j i k l =
      markedTransposeChartRead (g := g) e q (extChartAt I q x) j
        (markedTransposeChartCoefficient d e q x σ.1 (σ.2 : PoleTwoForm) k) := by
  dsimp only [markedPrimalHessianCoefficient, markedTransposeChartRead, chartDensityOnE]
  rw [(extChartAt I q).left_inv hx]
  exact congrArg (chartDensity hₑ q x * ·) (markedPrimalChartCovector_eq_coord q x j _)

omit [I.Boundaryless] in
set_option maxRecDepth 1500 in
set_option maxHeartbeats 600000 in
/-- Taking the chart coframe coefficient after raising agrees with the
negative symbol pairing. This includes the original volume density. -/
theorem markedPrimalHessianCoefficient_eq_pair (q x : X) (j i k l : Idx) :
    let t := (d.scale x.val).conformal (e.logFactor x)
    markedPrimalHessianCoefficient d e q x j i k l =
      (-chartDensity hₑ q x) * t.physicalGaugeSymbolPair
        (markedPrimalChartCovector (I := I) q x k) (markedPrimalChartCovector (I := I) q x l)
        (markedPrimalChartCovector (I := I) q x j) (markedPrimalChartLowered (g := g) e q x i) := by
  let ξ := markedPrimalChartCovector (I := I) q x
  let α := markedPrimalChartLowered (g := g) e q x i
  let t := (d.scale x.val).conformal (e.logFactor x)
  let σ := markedGaugePrincipalSymbol d e x (ξ l) α
  let A := markedTransposeChartCoefficient d e q x σ.1 (σ.2 : PoleTwoForm) k
  let V := metricSharp hₑ x (ξ j)
  have hn : (d.scale x.val).formStar (σ.2 : PoleTwoForm) = -(σ.2 : PoleTwoForm) := by
    have h := (t.mem_negativeForms (σ.2 : PoleTwoForm)).mp σ.2.property
    rw [show t = (d.scale x.val).conformal (e.logFactor x) from rfl,
      PoleFibreScale.conformal_formStar] at h
    exact h
  have hV : ((hₑ).inner x V).toLinearMap = ξ j :=
    (metricFlatMap hₑ x).apply_symm_apply (ξ j)
  have ha : ξ j (metricSharp hₑ x (asCovector A)) = A (fun _ => V) := by
    calc
      _ = (hₑ).inner x V (metricSharp hₑ x (asCovector A)) :=
        (inner_metricSharp hₑ x (ξ j) _).symm
      _ = (hₑ).inner x (metricSharp hₑ x (asCovector A)) V := (hₑ).symm x _ _
      _ = asCovector A V := inner_metricSharp hₑ x _ _
      _ = _ := rfl
  have hp := markedTransposePrincipal_pair d e x σ.1 (σ.2 : PoleTwoForm) hn
    (markedChartCoordinateCovector (I := I) q x k) V
  change A (fun _ => V) =
    -(σ.1 * (markedGaugePrincipalSymbol d e x (ξ k) ((hₑ).inner x V).toLinearMap).1 +
      t.formMetric ((markedGaugePrincipalSymbol d e x (ξ k) ((hₑ).inner x V).toLinearMap).2 : PoleTwoForm)
        (σ.2 : PoleTwoForm)) at hp
  rw [hV] at hp
  change chartDensity hₑ q x * ξ j (metricSharp hₑ x (asCovector A)) =
    (-chartDensity hₑ q x) * t.physicalGaugeSymbolPair (ξ k) (ξ l) (ξ j) α
  rw [ha, hp]
  unfold PoleFibreScale.physicalGaugeSymbolPair
  change _ = (-chartDensity hₑ q x) * ((markedGaugePrincipalSymbol d e x (ξ k) (ξ j)).1 * σ.1 +
    t.formMetric ((markedGaugePrincipalSymbol d e x (ξ k) (ξ j)).2 : PoleTwoForm) (σ.2 : PoleTwoForm))
  rw [mul_comm ((markedGaugePrincipalSymbol d e x (ξ k) (ξ j)).1) σ.1, mul_neg, neg_mul]

omit [I.Boundaryless] in
set_option maxRecDepth 1500 in
set_option maxHeartbeats 600000 in
/-- The density-weighted principal coefficients contract a symmetric Euclidean
Hessian into the scalar inverse-Gram principal part on the same source
component. The minus sign is the sign of the actual formal transpose. -/
theorem markedPrimalHessianCoefficient_contract (q x : X) (hx : x ∈ (extChartAt I q).source)
    (j i : Idx) (K : Idx → Idx → ℝ) (hK : ∀ k l, K k l = K l k) :
    (∑ k, ∑ l, markedPrimalHessianCoefficient d e q x j i k l * K k l) =
      -(if j = i then ∑ k, ∑ l, weightedInvGramOnEuclid hₑ q k l
          (toEuclidean (E := PoleModel) (extChartAt I q x)) * K k l else 0) := by
  let t := (d.scale x.val).conformal (e.logFactor x)
  let ξ := markedPrimalChartCovector (I := I) q x
  let α := markedPrimalChartLowered (g := g) e q x i
  have hmetric k l : t.dualMetric (ξ k) (ξ l) = (chartGramMatrix hₑ q x)⁻¹ k l :=
    markedPrimalChartCovector_pair d e (q := q) (x := x) hx k l
  have hδ : t.dualMetric (ξ j) α = if j = i then 1 else 0 := by
    rw [t.symmetric]
    exact markedPrimalChartLowered_covector_pair d e (q := q) (x := x) hx i j
  have hΓ k l : weightedInvGramOnEuclid hₑ q k l (toEuclidean (E := PoleModel) (extChartAt I q x)) =
      chartDensity hₑ q x * (chartGramMatrix hₑ q x)⁻¹ k l := by
    unfold weightedInvGramOnEuclid densityOnEuclid invGramOnEuclid
    rw [ContinuousLinearEquiv.symm_apply_apply, (extChartAt I q).left_inv hx]
    rfl
  simp_rw [markedPrimalHessianCoefficient_eq_pair (d := d) (e := e) q x j i,
    mul_assoc, ← Finset.mul_sum]
  change (-chartDensity hₑ q x) *
    (∑ k, ∑ l, t.physicalGaugeSymbolPair (ξ k) (ξ l) (ξ j) α * K k l) = _
  rw [physicalGaugeSymbolPair_contract t ξ (ξ j) α K hK, hδ]
  simp_rw [hmetric, hΓ, mul_assoc, ← Finset.mul_sum]
  split_ifs <;> simp

omit [I.Boundaryless] in
set_option maxRecDepth 1500 in
set_option maxHeartbeats 600000 in
/-- On a chart patch where the smooth test columns have the physical principal
values, their exact Euclidean coefficients have the scalar Hessian contraction. -/
theorem markedTransposeEuclideanPrincipalCoeff_contract (q : X)
    {y : EuclideanSpace ℝ Idx} (hy : y ∈ chartTargetEuclid (I := I) q)
    (a : Idx → Idx → ℝ) (b : Idx → Idx → DifferentialForm I X 2)
    (i j : Idx) (K : Idx → Idx → ℝ) (hK : ∀ k l, K k l = K l k)
    (ha : let x := (extChartAt I q).symm ((toEuclidean (E := PoleModel)).symm y)
      ∀ k, a i k = (markedGaugePrincipalSymbol d e x (markedPrimalChartCovector (I := I) q x k)
        (markedPrimalChartLowered (g := g) e q x i)).1)
    (hb : let x := (extChartAt I q).symm ((toEuclidean (E := PoleModel)).symm y)
      ∀ k, b i k x = ((markedGaugePrincipalSymbol d e x (markedPrimalChartCovector (I := I) q x k)
        (markedPrimalChartLowered (g := g) e q x i)).2 : PoleTwoForm)) :
    (∑ k, ∑ l, K k l * markedTransposeEuclideanPrincipalCoeff d e q (a i k) (b i k) j l y) =
      if j = i then -(∑ l, ∑ k, weightedInvGramOnEuclid hₑ q l k y * K k l) else 0 := by
  let T := toEuclidean (E := PoleModel)
  let c := extChartAt I q
  let x := c.symm (T.symm y)
  have hyc : T.symm y ∈ c.target := toEuclidean_symm_mem_target hy
  have hx : x ∈ c.source := c.map_target hyc
  have hc : c x = T.symm y := c.right_inv hyc
  have hxy : T (c x) = y := (congrArg T hc).trans (T.apply_symm_apply _)
  have hcoeff k l : markedTransposeEuclideanPrincipalCoeff d e q (a i k) (b i k) j l y =
      markedPrimalHessianCoefficient d e q x j i l k := by
    have h := markedPrimalHessianCoefficient_eq_read d e q x hx j i l k
    dsimp only at h
    change _ = markedTransposeChartRead (g := g) e q (c x) j _ at h
    rw [hc] at h
    change markedTransposeChartRead (g := g) e q (T.symm y) j
      (markedTransposeChartCoefficient d e q x (a i k) (b i k x) l) = _
    rw [ha k, hb k]
    exact h.symm
  simp_rw [hcoeff, mul_comm (K _ _)]
  rw [Finset.sum_comm]
  have hd := markedPrimalHessianCoefficient_contract d e q x hx j i (fun l k => K k l)
    (fun l k => hK k l)
  change _ = -(if j = i then ∑ l, ∑ k, weightedInvGramOnEuclid hₑ q l k (T (c x)) * K k l else 0) at hd
  rw [hxy] at hd
  rw [hd]
  split_ifs <;> simp

end SmoothPoincare.MasterTwo
