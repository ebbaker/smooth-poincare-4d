import SmoothPoincare.MasterTwo.PrimalChartPairing
import SmoothPoincare.MasterTwo.PrimalDistributionalSystem
import SmoothPoincare.MasterTwo.WeightedScalarNestedEntry

/-! # The local square tests and the represented primal chart germ

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2fe7e3148bd4. Actual serving settings unavailable.
-/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Set Filter DeGiorgi
open DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
  DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open scoped Manifold ContDiff Topology ENNReal
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
local notation "X" => poleOpen p
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "N" => Module.finrank ℝ PoleModel
local notation "Idx" => Fin N
local notation "E₄" => EuclideanSpace ℝ Idx
local notation "κ" => toEuclidean (E := PoleModel)
private local instance : NeZero N := ⟨by simp [PoleModel]⟩

/-- A coefficient identity solely on smooth tests. Four original compact
target columns realize an isolated scalar principal part up to first-order
test terms. The identity is independent of the unknown field. -/
def PrimalChartSquareTests (q : X) (Ω : Set E₄) (B : SmoothEllipticBilinearForm N univ)
    (b : Idx → Idx → Idx → E₄ → ℝ) : Prop :=
  ∀ i ψ, IsSmoothTestOn Ω ψ → ∃ v : Idx → poleGaugeTargetTests I d,
    (∀ k, tsupport (fun x : X => (((v k).val.1 x, (v k).val.2 x) : ℝ × PoleTwoForm)) ⊆
      (chartAt H q).source) ∧ ∀ y ∈ chartTargetEuclid (I := I) q, ∀ j : Idx,
      (∑ k, chartDensityOnE hₑ q ((κ).symm y) *
        markedPrimalChartTranspose d e q (v k) ((κ).symm y) j) =
      (if j = i then -scalarDivergence B.a ψ y else 0) +
        ∑ l, b i j l y * smoothGradField ψ y l

/-- Integrating the square tests against the actual four columns gives the
Euclidean distributional equation, with the same positive scale on both sides. -/
theorem MarkedPrimalChartEquation.transposedSystem {V : (x : X) → TangentSpace I x}
    {q : X} (weak : MarkedPrimalChartEquation d e V q)
    {Ω : Set E₄} (ho : IsOpen Ω) (hc : IsCompact (closure Ω))
    (hsub : Ω ⊆ chartTargetEuclid (I := I) q)
    (B : SmoothEllipticBilinearForm N univ) (b : Idx → Idx → Idx → E₄ → ℝ)
    (hb : ∀ i j l, ContDiff ℝ ∞ (b i j l))
    (hsq : PrimalChartSquareTests d e q Ω B b) (ρ : ℝ)
    (hu : ∀ j, MemLp (fun y => markedPrimalChartComponent (g := g) e V q ((κ).symm y) j)
      2 (volume.restrict Ω)) :
    TransposedScalarPrincipalSystem Ω B ρ (fun i j l y => ρ * b i j l y)
      (fun _ _ _ => 0) (fun j y => markedPrimalChartComponent (g := g) e V q ((κ).symm y) j) := by
  classical
  intro i ψ hψ
  obtain ⟨v, hvs, cols⟩ := hsq i ψ hψ
  let T := chartTargetEuclid (I := I) q
  let u (j : Idx) (y : E₄) := markedPrimalChartComponent (g := g) e V q ((κ).symm y) j
  let D := scalarDivergence B.a ψ
  let F k (y : E₄) := markedPrimalChartGreen d e V q (v k) ((κ).symm y)
  let L (y : E₄) := ∑ l, (∑ j, b i j l y * u j y) * smoothGradField ψ y l
  have combine y (hy : y ∈ T) : ∑ k, F k y = -(u i y * D y) + L y := by
    let C (k j : Idx) := chartDensityOnE hₑ q ((κ).symm y) *
      markedPrimalChartTranspose d e q (v k) ((κ).symm y) j
    have hk k : F k y = ∑ j, u j y * C k j := by
      dsimp only [F, markedPrimalChartGreen, C, u]
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    have hcj j : (∑ k, C k j) = (if j = i then -D y else 0) +
        ∑ l, b i j l y * smoothGradField ψ y l := cols y hy j
    simp_rw [hk]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum, hcj, mul_add]
    rw [Finset.sum_add_distrib]
    have delta : (∑ j, u j y * (if j = i then -D y else 0)) = -(u i y * D y) := by
      simp [mul_ite]
    change (∑ j, u j y * (if j = i then -D y else 0)) +
      (∑ j, u j y * ∑ l, b i j l y * smoothGradField ψ y l) = _
    rw [delta]
    congr 1
    dsimp [L]
    simp_rw [Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun j _ => by ring
  have weakTest k := weak.euclideanCoefficientEquation d e (v k) (hvs k)
  have fi k : IntegrableOn (F k) T := (weakTest k).1
  have hTf : (∫ y in T, ∑ k, F k y) = 0 := by
    rw [integral_finsetSum _ (fun k _ => fi k)]
    exact Finset.sum_eq_zero (fun k _ => (weakTest k).2)
  rw [setIntegral_congr_fun (chartTargetEuclid_isOpen (I := I) q).measurableSet combine,
    setIntegral_eq_of_subset_of_forall_sdiff_eq_zero (chartTargetEuclid_isOpen (I := I) q).measurableSet
      hsub (fun x hx => by
        have hn : x ∉ tsupport ψ := fun h => hx.2 (hψ.2.2 h)
        simp [D, L, scalarDivergence_eq_zero_of_notMem_tsupport _ hn, smoothGradField,
          fderiv_of_notMem_tsupport ℝ hn])] at hTf
  have hco (j l : Idx) : MemLp (fun y => b i j l y * u j y) 2 (volume.restrict Ω) := by
    obtain ⟨C, hC⟩ := hc.exists_bound_of_continuousOn (hb i j l).continuous.continuousOn
    exact (memLp_top_of_bound (hb i j l).continuous.aestronglyMeasurable C
      ((ae_restrict_mem ho.measurableSet).mono fun y hy => hC y (subset_closure hy))).fun_mul (hu j)
  have hL : Integrable L (volume.restrict Ω) :=
    integrable_finsetSum _ (fun l _ => (memLp_finsetSum _ (fun j _ => hco j l)).integrable_mul
      ((smoothTestWitness ho hψ).weakGrad_component_memLp l))
  have hDc : HasCompactSupport D := HasCompactSupport.of_support_subset_isCompact hψ.2.1
    (fun x hx => by by_contra hn; exact hx (scalarDivergence_eq_zero_of_notMem_tsupport _ hn))
  have hi : Integrable (fun x => u i x * D x) (volume.restrict Ω) :=
    (hu i).integrable_mul (q := 2) ((scalarDivergence_continuous B hψ.1).memLp_of_hasCompactSupport hDc)
  have hin : Integrable (fun x => -(u i x * D x)) (volume.restrict Ω) := hi.neg
  rw [integral_add hin hL, integral_neg] at hTf
  have sc (x : E₄) : (∑ l, (∑ j, ρ * b i j l x * u j x) * smoothGradField ψ x l) = ρ * L x := by
    have hinner (l : Idx) : (∑ j, ρ * b i j l x * u j x) = ρ * ∑ j, b i j l x * u j x := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    dsimp only [L]
    simp_rw [hinner]
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun l _ => by ring
  change -(ρ * ∫ x in Ω, u i x * D x) =
    (∫ x in Ω, (∑ j, 0 * u j x) * ψ x) -
      ∫ x in Ω, ∑ l, (∑ j, ρ * b i j l x * u j x) * smoothGradField ψ x l
  simp only [zero_mul, Finset.sum_const_zero, integral_zero, zero_sub, sc, integral_const_mul]
  linarith [congrArg (fun x : ℝ => ρ * x) (show (∫ x in Ω, u i x * D x) = ∫ x in Ω, L x by linarith)]

/-- Finite weighted mass of the represented jet supplies the outer-ball
integrability. The conclusion recovers its lowered value, in chart Haar measure. -/
theorem represented_primal_germ_of_square_tests [SigmaCompactSpace X] {δ : ℝ}
    {z : PoleGaugeSobolevCompletion I e g δ} {V : (x : X) → TangentSpace I x}
    {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (q : X) (h : MarkedPrimalChartEquation d e V q)
    {R : ℝ} (hR : 0 < R) (hsub : closure (Metric.ball (κ (extChartAt I q q)) R) ⊆ chartTargetEuclid (I := I) q)
    (B : SmoothEllipticBilinearForm N univ)
    (hB : ∀ y ∈ Metric.ball (κ (extChartAt I q q)) R, ∀ i j,
      B.a y i j = weightedInvGramOnEuclid (I := I) hₑ q i j y)
    (b : Idx → Idx → Idx → E₄ → ℝ) (hb : ∀ i j l, ContDiff ℝ ∞ (b i j l))
    (hsq : PrimalChartSquareTests d e q (Metric.ball (κ (extChartAt I q q)) R) B b) :
    HasSmoothPrimalChartGerm (g := g) e V q := by
  let z₀ := κ (extChartAt I q q)
  let Ω := Metric.ball z₀ R
  have hK : IsCompact (closure Ω) := (isCompact_closedBall z₀ R).of_isClosed_subset
    isClosed_closure Metric.closure_ball_subset_closedBall
  obtain ⟨A, ρ, hρ, hA⟩ :=
    exists_normalizedEllipticCoeff_eq_smul_weightedInvGramOnEuclid (I := I) hₑ q hR hsub
  have hnorm y (hy : y ∈ Ω) i j := (hA y hy i j).trans (congrArg (fun t => ρ*t) (hB y hy i j).symm)
  have hu j := rep.chartComponent_memLp (e := e) q j Metric.isOpen_ball.measurableSet hK hsub
  have eqn := h.transposedSystem d e Metric.isOpen_ball hK (subset_closure.trans hsub) B b hb hsq ρ hu
  obtain ⟨G, hG, he⟩ := transposed_system_smooth_on_nested_balls (d := N) (by norm_num [PoleModel])
    (half_pos hR) (half_lt_self hR) A B hρ hnorm (fun i j l => (hb i j l).const_smul ρ)
    (fun _ _ => contDiff_const) hu eqn
  apply HasSmoothPrimalChartGerm.of_euclidean_components e V q Metric.isOpen_ball
    (Metric.mem_ball_self (half_pos hR))
    ((Metric.ball_subset_ball (half_lt_self hR).le).trans (subset_closure.trans hsub)) G
    (contDiffOn_pi.mp hG)
  exact fun i => he.mono fun x hx => congrFun hx i

end SmoothPoincare.MasterTwo
