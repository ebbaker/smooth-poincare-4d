import SmoothPoincare.MasterTwo.WeightedLocalScalarRegularity
import DifferentialGeometry.External.DeGiorgi.WeakFormulation.ExistenceTheory

/-! # Weak equation for the weighted scalar chart

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Frozen input 01ac1ed919b0488496fafc68fc53fa846051aaf8. Actual serving model and
effort are unavailable. The theorem starts with a first-order Sobolev witness.
-/

noncomputable section

open Bundle DifferentialGeometry MeasureTheory Filter Set Manifold
open DifferentialGeometry.Analysis.Laplacian.DistributionalSupersolution
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
  DifferentialGeometry.Analysis.Laplacian.TensorRegularity
open scoped Manifold ContDiff Topology BigOperators InnerProductSpace

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  (e : MarkedEndRadius I C)

local notation "X" => poleOpen p
local notation "D" => Module.finrank ℝ PoleModel
local notation "E₄" => EuclideanSpace ℝ (Fin D)
local notation "gₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

private local instance : NeZero D := ⟨by simp [PoleModel]⟩

/-- The scalar distributional equation for the physical chart coefficient
`J h⁻¹` and every compact smooth test in the chart target. -/
def MarkedScalarChartTests (q : X) (u : E₄ → ℝ) : Prop :=
  ∀ ψ : E₄ → ℝ, ContDiff ℝ ∞ ψ → HasCompactSupport ψ →
    tsupport ψ ⊆ chartTargetEuclid (I := I) q →
    let L := fun y => u y *
      ∑ i, euclidPartial (E := PoleModel) i (laplacianChartTestFlux (I := I) gₑ q ψ i) y
    IntegrableOn L (chartTargetEuclid (I := I) q) ∧
      (∫ y in chartTargetEuclid (I := I) q, L y) = 0

omit [I.Boundaryless] in
private theorem chart_flux_tsupport (q : X) (ψ : E₄ → ℝ) (i : Fin D) :
    tsupport (laplacianChartTestFlux (I := I) gₑ q ψ i) ⊆ tsupport ψ := by
  refine closure_minimal ?_ (isClosed_tsupport ψ)
  intro y hy
  by_contra hyψ
  have hpartial (j : Fin D) : euclidPartial (E := PoleModel) j ψ y = 0 :=
    image_eq_zero_of_notMem_tsupport fun hj =>
      hyψ (euclidPartial_tsupport_subset (E := PoleModel) j hj)
  exact hy (by simp only [laplacianChartTestFlux, hpartial, mul_zero, Finset.sum_const_zero])

private theorem chart_flux_contDiff (q : X) {ψ : E₄ → ℝ} (hψ : ContDiff ℝ ∞ ψ)
    (hchart : tsupport ψ ⊆ chartTargetEuclid (I := I) q) (i : Fin D) :
    ContDiff ℝ ∞ (laplacianChartTestFlux (I := I) gₑ q ψ i) := by
  rw [contDiff_iff_contDiffAt]
  intro y
  by_cases hy : y ∈ chartTargetEuclid (I := I) q
  · refine (ContDiffOn.contDiffAt ?_ ((chartTargetEuclid_isOpen (I := I) q).mem_nhds hy))
    unfold laplacianChartTestFlux
    exact ContDiffOn.sum fun j _ =>
      (weightedInvGramOnEuclid_contDiffOn (I := I) gₑ q i j).mul
        (euclidPartial_contDiff (E := PoleModel) hψ j).contDiffOn
  · exact (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
      (notMem_tsupport_iff_eventuallyEq.mp fun h => hy (hchart (chart_flux_tsupport e q ψ i h)))

/-- A compactly supported smooth test on a subset of the chart has the same
distributional integral there as on the entire chart target. -/
theorem scalar_chart_test_integral_eq_zero_on (q : X) {u : E₄ → ℝ} {Ω : Set E₄}
    (hΩchart : Ω ⊆ chartTargetEuclid (I := I) q)
    (htests : MarkedScalarChartTests (g := g) e q u)
    {ψ : E₄ → ℝ} (hψ : DeGiorgi.IsSmoothTestOn Ω ψ) :
    (∫ y in Ω, u y *
      ∑ i, euclidPartial (E := PoleModel) i (laplacianChartTestFlux (I := I) gₑ q ψ i) y) = 0 := by
  let Q := laplacianChartTestFlux (I := I) gₑ q ψ
  let deriv (i : Fin D) := euclidPartial (E := PoleModel) i
  change (∫ y in Ω, u y * ∑ i, deriv i (Q i) y) = 0
  rw [← setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
    (chartTargetEuclid_isOpen (I := I) q).measurableSet hΩchart
    (f := fun y => u y * ∑ i, deriv i (Q i) y) (fun y hy => by
      have hderiv (i : Fin D) : deriv i (Q i) y = 0 :=
        image_eq_zero_of_notMem_tsupport fun h =>
          hy.2 (hψ.2.2 (chart_flux_tsupport e q ψ i
            (euclidPartial_tsupport_subset (E := PoleModel) i h)))
      simp only [hderiv, Finset.sum_const_zero, mul_zero])]
  exact (htests ψ hψ.1 hψ.2.1 (hψ.2.2.trans hΩchart)).2

private theorem scalar_chart_bilinForm_smooth_test (q : X) {u : E₄ → ℝ} {Ω : Set E₄}
    (hΩ : IsOpen Ω) (hΩchart : Ω ⊆ chartTargetEuclid (I := I) q)
    (htests : MarkedScalarChartTests (g := g) e q u)
    (A : DeGiorgi.EllipticCoeff D Ω) {k : ℝ}
    (hA : ∀ y ∈ Ω, ∀ i j, A.a y i j = k * weightedInvGramOnEuclid (I := I) gₑ q i j y)
    (hu : DeGiorgi.MemW1pWitness 2 u Ω) {ψ : E₄ → ℝ} (hψ : DeGiorgi.IsSmoothTestOn Ω ψ) :
    DeGiorgi.bilinFormOfCoeff A hu (DeGiorgi.smoothTestWitness hΩ hψ) = 0 := by
  classical
  let Q := laplacianChartTestFlux (I := I) gₑ q ψ
  let deriv (i : Fin D) := euclidPartial (E := PoleModel) i
  have hQ_sub (i : Fin D) : tsupport (Q i) ⊆ Ω :=
    (chart_flux_tsupport e q ψ i).trans hψ.2.2
  have hQ_smooth (i : Fin D) : ContDiff ℝ ∞ (Q i) :=
    chart_flux_contDiff e q hψ.1 (hψ.2.2.trans hΩchart) i
  have hQ_compact (i : Fin D) : HasCompactSupport (Q i) :=
    hψ.2.1.of_isClosed_subset (isClosed_tsupport _) (chart_flux_tsupport e q ψ i)
  have hzero : (∫ y in Ω, u y * ∑ i, deriv i (Q i) y) = 0 :=
    scalar_chart_test_integral_eq_zero_on e q hΩchart htests hψ
  have hleft (i : Fin D) :
      Integrable (fun y => u y * deriv i (Q i) y) (volume.restrict Ω) := by
    have hderiv_compact : HasCompactSupport (deriv i (Q i)) :=
      (hQ_compact i).of_isClosed_subset (isClosed_tsupport _)
        (euclidPartial_tsupport_subset (E := PoleModel) i)
    simpa only [smul_eq_mul, deriv, euclidPartial_def] using
      (hu.memLp.locallyIntegrable (by norm_num)).integrable_smul_right_of_hasCompactSupport
         (euclidPartial_contDiff (E := PoleModel) (hQ_smooth i) i).continuous hderiv_compact
  have hright (i : Fin D) :
      Integrable (fun y => hu.weakGrad y i * Q i y) (volume.restrict Ω) := by
    have hloc : LocallyIntegrable (fun y => hu.weakGrad y i) (volume.restrict Ω) :=
      (hu.weakGrad_component_memLp i).locallyIntegrable (by norm_num)
    simpa only [smul_eq_mul] using
      hloc.integrable_smul_right_of_hasCompactSupport (hQ_smooth i).continuous (hQ_compact i)
  have hibp (i : Fin D) :
      (∫ y in Ω, u y * deriv i (Q i) y) = -∫ y in Ω, hu.weakGrad y i * Q i y :=
    hu.isWeakGrad i (Q i) (hQ_smooth i) (hQ_compact i) (hQ_sub i)
  simp_rw [Finset.mul_sum] at hzero
  rw [integral_finsetSum _ (fun i _ => hleft i)] at hzero
  simp_rw [hibp] at hzero
  rw [Finset.sum_neg_distrib, ← integral_finsetSum _ (fun i _ => hright i), neg_eq_zero] at hzero
  have hexpand :
      DeGiorgi.bilinFormOfCoeff A hu (DeGiorgi.smoothTestWitness hΩ hψ) =
        k * ∫ y in Ω, ∑ i, hu.weakGrad y i * Q i y := by
    unfold DeGiorgi.bilinFormOfCoeff
    rw [← integral_const_mul]
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_mem hΩ.measurableSet] with y hy
    have hscalar (a b : ℝ) : ⟪a, b⟫_ℝ = a * b := by
      simpa using (RCLike.inner_apply' a b)
    simp only [DeGiorgi.bilinFormIntegrandOfCoeff, PiLp.inner_apply,
      DeGiorgi.matMulE_apply, Matrix.mulVec, dotProduct, hscalar,
      DeGiorgi.smoothTestWitness, DeGiorgi.smoothGradField]
    simp_rw [hA y hy]
    change (∑ i, (∑ j, k * weightedInvGramOnEuclid (I := I) gₑ q i j y *
      hu.weakGrad y j) * deriv i ψ y) = k * ∑ i, hu.weakGrad y i * Q i y
    calc
      _ = ∑ i, ∑ j, k * weightedInvGramOnEuclid (I := I) gₑ q i j y *
          hu.weakGrad y j * deriv i ψ y := by simp_rw [Finset.sum_mul]
      _ = ∑ j, ∑ i, k * weightedInvGramOnEuclid (I := I) gₑ q i j y *
          hu.weakGrad y j * deriv i ψ y := Finset.sum_comm
      _ = _ := by
        simp only [Q, laplacianChartTestFlux, Finset.mul_sum]
        refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
        rw [weightedInvGramOnEuclid_symm_of_mem (I := I) gₑ q i j (hΩchart hy)]
        ring
  rw [hexpand, hzero, mul_zero]

/-- Once the given chart scalar belongs to `W^{1,2}` on the interior ball,
its distributional equation gives the homogeneous weak equation for every
elliptic coefficient that agrees there with the positively scaled `J h⁻¹`. -/
theorem scalar_chart_isSolution_of_memW1p (q : X) {u : E₄ → ℝ} {z : E₄} {r : ℝ}
    (hball : closure (Metric.ball z r) ⊆ chartTargetEuclid (I := I) q)
    (hu : DeGiorgi.MemW1p 2 u (Metric.ball z r))
    (htests : MarkedScalarChartTests (g := g) e q u)
    (A : DeGiorgi.EllipticCoeff D (Metric.ball z r)) {k : ℝ} (_hk : 0 < k)
    (hA : ∀ y ∈ Metric.ball z r, ∀ i j,
      A.a y i j = k * weightedInvGramOnEuclid (I := I) gₑ q i j y) :
    DeGiorgi.IsSolution A u := by
  apply DeGiorgi.isHomogeneousWeakSolution_isSolution
  refine ⟨hu, ?_⟩
  intro hw
  exact DeGiorgi.bilinFormOfCoeff_eq_of_isSmoothTestOn Metric.isOpen_ball A (fun _ => 0)
    (by simp) (by simp) 0 (by simp) hw
    (scalar_chart_bilinForm_smooth_test e q Metric.isOpen_ball
      (subset_closure.trans hball) htests A hA hw) hw

end SmoothPoincare.MasterTwo
