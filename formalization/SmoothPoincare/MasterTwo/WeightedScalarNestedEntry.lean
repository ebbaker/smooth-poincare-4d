import SmoothPoincare.MasterTwo.WeightedScalarWeakEquation
import SmoothPoincare.MasterTwo.ScalarInteriorTransposition

/-! # Weak scalar entry on nested balls in the original marked chart

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 01ac1ed919b0. Actual serving model and effort are unavailable.
-/

noncomputable section

open DifferentialGeometry MeasureTheory Filter Set Manifold
open DifferentialGeometry.Analysis.Laplacian.DistributionalSupersolution
  DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
  DifferentialGeometry.Analysis.Laplacian.TensorRegularity
open scoped Manifold ContDiff Topology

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

omit [I.Boundaryless] in
private theorem scalarDivergence_eq_chart_divergence (q : X) {Ω : Set E₄}
    (hΩ : IsOpen Ω) (a : E₄ → Matrix (Fin D) (Fin D) ℝ)
    (ha : ∀ y ∈ Ω, ∀ i j, a y i j = weightedInvGramOnEuclid (I := I) gₑ q i j y)
    (ψ : E₄ → ℝ) {x : E₄} (hx : x ∈ Ω) :
    scalarDivergence a ψ x =
      ∑ i, euclidPartial (E := PoleModel) i (laplacianChartTestFlux (I := I) gₑ q ψ i) x := by
  apply Finset.sum_congr rfl
  intro i _
  have hflux : (fun y => DeGiorgi.matMulE (a y) (DeGiorgi.smoothGradField ψ y) i) =ᶠ[𝓝 x]
      laplacianChartTestFlux (I := I) gₑ q ψ i := by
    filter_upwards [hΩ.mem_nhds hx] with y hy
    change (∑ j, a y i j * euclidPartial (E := PoleModel) j ψ y) = _
    simp only [laplacianChartTestFlux, ha y hy]
  rw [euclidPartial_def, hflux.fderiv_eq]

/-- The scalar distributional equation on the marked chart yields the
first-order weak equation on the inner ball. Integrability is supplied on
the larger ball whose closure stays in the same chart. -/
theorem scalar_chart_isSolution_on_nested_balls (q : X) {u : E₄ → ℝ} {z : E₄} {r R : ℝ}
    (hr : 0 < r) (hgap : r < R)
    (ht : closure (Metric.ball z R) ⊆ chartTargetEuclid (I := I) q)
    (hu : MemLp u 2 (volume.restrict (Metric.ball z R)))
    (htests : MarkedScalarChartTests (g := g) e q u)
    (Ainner : DeGiorgi.EllipticCoeff D (Metric.ball z r)) {k : ℝ} (hk : 0 < k)
    (hAinner : ∀ y ∈ Metric.ball z r, ∀ i j,
      Ainner.a y i j = k * weightedInvGramOnEuclid (I := I) gₑ q i j y) :
    DeGiorgi.IsSolution Ainner u := by
  have hR : 0 < R := hr.trans hgap
  have hcompact : IsCompact (closure (Metric.ball z R)) :=
    (isCompact_closedBall z R).of_isClosed_subset isClosed_closure
      Metric.closure_ball_subset_closedBall
  obtain ⟨_, _, _, _, _, B, hB, _⟩ :=
    exists_chart_metric_bilinearForm (I := I) gₑ q hcompact ht
  obtain ⟨Aouter, ρ, hρ, hAouter⟩ :=
    exists_normalizedEllipticCoeff_eq_smul_weightedInvGramOnEuclid (I := I) gₑ q hR ht
  have hmatch y (hy : y ∈ Metric.ball z R) i j := hB y (subset_closure hy) i j
  have hcoeff y (hy : y ∈ Metric.ball z R) i j :=
    (hAouter y hy i j).trans (congrArg (fun t => ρ * t) (hmatch y hy i j).symm)
  have hd : 2 ≤ D := by norm_num [PoleModel]
  have hSobolev : DeGiorgi.MemW1p 2 u (Metric.ball z r) := by
    apply scalar_memW1p_on_nested_balls hd B hr hgap Aouter.1 hρ hcoeff hu
    intro ψ hψ
    refine (integral_congr_ae ?_).trans
      (scalar_chart_test_integral_eq_zero_on e q (subset_closure.trans ht) htests hψ)
    filter_upwards [ae_restrict_mem Metric.isOpen_ball.measurableSet] with y hy
    rw [scalarDivergence_eq_chart_divergence e q Metric.isOpen_ball B.a hmatch ψ hy]
  have hinner : closure (Metric.ball z r) ⊆ chartTargetEuclid (I := I) q :=
    (closure_mono (Metric.ball_subset_ball hgap.le)).trans ht
  exact scalar_chart_isSolution_of_memW1p e q hinner hSobolev htests Ainner hk hAinner

/-- The weighted midpoint null pair supplies both the larger-ball `L²`
bound and the distributional tests for its own scalar slot. -/
theorem midpoint_adjoint_scalar_weak_on_nested_balls [SigmaCompactSpace X]
    {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
    (d : RiemannianHodgeContract I g ν p s) (f : X → ℝ) (β : X → PoleTwoForm)
    (hnull : IsPoleGaugeWeakAdjointNull I d e (-(3/2)) f β) (q : X) {z : E₄} {r R : ℝ}
    (hr : 0 < r) (hgap : r < R)
    (ht : closure (Metric.ball z R) ⊆ chartTargetEuclid (I := I) q)
    (Ainner : DeGiorgi.EllipticCoeff D (Metric.ball z r)) {k : ℝ} (hk : 0 < k)
    (hAinner : ∀ y ∈ Metric.ball z r, ∀ i j,
      Ainner.a y i j = k * weightedInvGramOnEuclid (I := I) gₑ q i j y) :
    DeGiorgi.IsSolution Ainner
      (fun y => f ((extChartAt I q).symm ((toEuclidean (E := PoleModel)).symm y))) := by
  have hcompact : IsCompact (closure (Metric.ball z R)) :=
    (isCompact_closedBall z R).of_isClosed_subset isClosed_closure
      Metric.closure_ball_subset_closedBall
  exact scalar_chart_isSolution_on_nested_balls e q hr hgap ht
    (scalar_midpoint_chart_memLp d e f β hnull q Metric.isOpen_ball.measurableSet hcompact ht)
    (midpoint_weak_adjoint_scalar_chart_test d e f β hnull q) Ainner hk hAinner

end SmoothPoincare.MasterTwo
