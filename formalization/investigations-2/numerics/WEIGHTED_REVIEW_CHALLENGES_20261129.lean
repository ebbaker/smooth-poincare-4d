import SmoothPoincare

/-! # Independent challenges for the weighted pole operator and the straightened shell
Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
Run from the pinned formalization package with Lake. Each example uses the public barrel.
-/
noncomputable section
open Asymptotics Bundle DifferentialGeometry Filter Manifold Matrix MeasureTheory Set
open scoped BigOperators ContDiff ENNReal Manifold Topology
open SmoothPoincare.MasterTwo

namespace WeightedReview

private abbrev Coeff := Fin 4 → ℝ

-- With ξ=dx₁ and a=dx₃, the 02−13 slot reads −1.
example : (flatWeightedSymbol (Pi.single 1 1)).mulVec (Pi.single 3 1) =
    ![0, 0, -1, 0] := by
  rw [flatWeightedSymbol_mulVec]
  funext j
  fin_cases j <;> norm_num [Fin.sum_univ_four, Pi.single_apply]

-- The nondecomposable coefficient pair 02+13 tests annihilation of the full opposite eigenspace.
example : flatCoordinatePositiveComponents
    (Real.sqrt 2 • flatCoordinatePositiveProjection (![0, 1, 0, 0, 1, 0] : Fin 6 → ℝ)) = 0 := by
  rw [flatCoordinatePositiveComponents_project]
  funext j
  fin_cases j <;> norm_num

-- For β = 02+13, evaluation of the actual exterior β∧β on the positive frame gives −2.
example :
    let β := flatCoordinateExteriorTensor (![0, 1, 0, 0, 1, 0] : Fin 6 → ℝ)
    covariantExteriorBridge PoleModel 4 (exteriorPower.wedge ℝ PoleCovector 2 2 β β)
      (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis = -2 := by
  dsimp only
  rw [← flatCoordinateTopWedge_eq_exterior]
  norm_num [flatCoordinateTopWedge]

-- The two paired elementary wedges add for coordinate-positive and cancel for coordinate-negative.
private def wedgePotential (c : ℝ) : PoleModel →L[ℝ] Coeff :=
  ContinuousLinearMap.pi fun j => ![(0 : PoleModel →L[ℝ] ℝ),
    EuclideanSpace.proj 0, 0, c • EuclideanSpace.proj 2] j

example (c : ℝ) (x : PoleModel) :
    flatWeightedD0 (wedgePotential c) x = ![0, 1 + c, 0, 0] := by
  rw [flatWeightedD0_apply, (wedgePotential c).fderiv]
  funext j
  fin_cases j <;> simp [wedgePotential, Fin.sum_univ_four]

-- A pure scalar target with f=x₁ returns +dx₁ in the formal transpose operator.
private def linearScalar : PoleModel →L[ℝ] Coeff :=
  (EuclideanSpace.proj 1 : PoleModel →L[ℝ] ℝ).smulRight (Pi.single 0 1)

example (x : PoleModel) : flatWeightedD0Adjoint linearScalar x = Pi.single 1 1 := by
  rw [flatWeightedD0Adjoint, linearScalar.fderiv]
  funext j
  fin_cases j <;> norm_num [flatWeightedSymbol, linearScalar, Matrix.mulVec, dotProduct,
    Fin.sum_univ_four, PiLp.single_apply, Pi.single_apply]

-- One nonconstant quadratic has D₀a(0)=0 while its positive Laplacian at zero is nonzero.
private def quadratic (x : PoleModel) : Coeff := x 0 ^ 2 • Pi.single 0 1

private theorem quadratic_deriv (x : PoleModel) :
    fderiv ℝ quadratic x = ((2 * x 0) • EuclideanSpace.proj 0).smulRight (Pi.single 0 1) := by
  have h := (((EuclideanSpace.proj 0 : PoleModel →L[ℝ] ℝ).hasFDerivAt (x := x)).pow 2).smul_const
    ((Pi.single 0 1 : Coeff))
  change fderiv ℝ (fun y : PoleModel => (EuclideanSpace.proj 0 y) ^ 2 • (Pi.single 0 1 : Coeff)) x = _
  rw [h.fderiv]
  norm_num

private theorem quadratic_D (x : PoleModel) :
    flatWeightedD0 quadratic x = -(2 * x 0) • Pi.single 0 1 := by
  rw [flatWeightedD0_apply, quadratic_deriv]
  funext i
  fin_cases i <;> simp [Pi.single_apply, PiLp.single_apply]

example : flatWeightedD0 quadratic 0 = 0 ∧
    flatWeightedD0Adjoint (flatWeightedD0 quadratic) 0 = (-2 : ℝ) • Pi.single 0 1 := by
  constructor
  · simp [quadratic_D]
  · rw [funext quadratic_D, flatWeightedD0Adjoint]
    have hd := (((EuclideanSpace.proj 0 : PoleModel →L[ℝ] ℝ).hasFDerivAt (x := 0)).const_mul
      (2 : ℝ)).neg.smul_const ((Pi.single 0 1 : Coeff))
    have hder : fderiv ℝ (fun x : PoleModel => -(2 * x 0) • (Pi.single 0 1 : Coeff)) 0 = _ := hd.fderiv
    rw [hder]
    funext i
    fin_cases i <;> simp [flatWeightedSymbol, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      Pi.single_apply, PiLp.single_apply]

-- Separated scalar roots in the open strip cannot carry an oscillatory logarithmic phase.
example {q : ℂ} {l : ℕ} (h : q * (q + 2) = (l : ℂ) * (l + 2))
    (hlo : -3 < q.re) (hhi : q.re < 0) : q.im = 0 :=
  by rw [(flatScalarIndicial_openStrip h hlo hhi).1]; norm_num

-- The model forcing of degree −2 belongs to the target exactly for δ>−1, strictly.
example (δ T : ℝ) :
    MemLp (fun z : ℝ => Complex.exp (((-2 : ℂ) - ((δ - 1 : ℝ) : ℂ)) * (z : ℂ))) 2
      ((volume : Measure ℝ).restrict (Ioi T)) ↔ -1 < δ := by
  rw [cylindricalHomogeneous_memLp_iff]
  norm_num
  constructor <;> intro h <;> linarith

-- An oscillatory mode right at the target threshold fails the tail test for any cutoff.
example (δ T : ℝ) :
    ¬ MemLp (fun z : ℝ => Complex.exp ((((δ - 1 : ℝ) : ℂ) + Complex.I -
      ((δ - 1 : ℝ) : ℂ)) * (z : ℂ))) 2 ((volume : Measure ℝ).restrict (Ioi T)) := by
  rw [cylindricalHomogeneous_memLp_iff]
  simp

-- In the solving subinterval the dual weight lies on the other side of the midpoint.
example {δ : ℝ} (hδ : δ ∈ Ioo (-1 : ℝ) 0) :
    endAdjointWeight δ ∈ Ioo (-3 : ℝ) (-2) := by
  rcases hδ with ⟨hl,hu⟩
  constructor <;> dsimp [endAdjointWeight] <;> linarith

-- Even a map of index zero on a Hilbert space can be Fredholm and fail invertibility.
example : (0 : ℝ →L[ℝ] ℝ).IsFredholm ∧ ¬ (0 : ℝ →L[ℝ] ℝ).IsInvertible := by
  constructor
  · have h : IsIdempotentElem (0 : ℝ →L[ℝ] ℝ) := by simp [IsIdempotentElem]
    exact ContinuousLinearMap.IsIdempotentElem.isFredholm h
  · intro h
    have hn := h.bijective.1 (a₁ := (0 : ℝ)) (a₂ := 1) (by simp)
    norm_num at hn

-- Modifying representatives away from the STRICT physical end cannot change their functional.
example {X V : Type*} [MeasurableSpace X] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [FiniteDimensional ℝ V] {μ : Measure X} {r : X → ℝ} {R δ : ℝ}
    (hr : Measurable r) (hR : 0 ≤ R) {v w : X → V}
    (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v)
    (hw : WeightedEndL2 μ r R (endAdjointWeight δ) w)
    (h : ∀ x, R < r x → v x = w x) :
    weightedEndDualFunctional hv = weightedEndDualFunctional hw := by
  apply (weightedEndDualFunctional_eq_iff hr hR hv hw).mpr
  exact (ae_restrict_mem (hr measurableSet_Ioi)).mono h

-- A pure negative two-form gets the full √2 normalization; a positive one is killed.
example (t : PoleFibreScale) (β : PoleTwoForm) (h : t.formStar β = -β) :
    t.normalizedNegativePart β = Real.sqrt 2 • β := by
  rw [PoleFibreScale.normalizedNegativePart, h, sub_neg_eq_add, ← two_smul ℝ β, smul_smul]
  congr 1
  ring

-- The homogeneous relation allows arbitrary values at the excluded pole, even for complex q.
example (q c : ℂ) : FlatScalarHomogeneous q (fun x => if x = 0 then c else 0) := by
  intro x hx t ht
  simp [hx, smul_ne_zero ht.ne' hx]

-- At the compactified midpoint an error with growth −5/2 gains a half power in L¹.
example {u : PoleModel → ℝ} {χ e : ℝ → PoleModel → ℝ} {C K ρ : ℝ}
    (h : FlatCutoffErrorBounds u χ e C K (-5/2) ρ) :
    flatCutoffErrorMass e =O[𝓝[>] (0 : ℝ)] (fun ε => ε ^ (1/2 : ℝ)) := by
  convert flatCutoffErrorMass_isBigO h using 2
  norm_num

-- The annular bounds alone allow a nonzero error away from every transition annulus.
private def offAnnulus (ε : ℝ) (x : PoleModel) : ℝ :=
  open Classical in (flatCutoffAnnulus ε).piecewise (fun _ => 0) (fun _ => 1) x

example (a : ℝ) :
    FlatCutoffErrorBounds (fun _ => (0 : ℝ)) (fun _ _ => 0) offAnnulus 0 0 a 1 ∧
      ∀ ε : ℝ, 0 < ε → offAnnulus ε 0 = 1 := by
  classical
  refine ⟨⟨by norm_num, by norm_num, by norm_num, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intros
    simp
  · intro ε _ _
    apply (aestronglyMeasurable_const (b := (0 : ℝ))).congr
    exact (ae_restrict_mem (measurableSet_flatCutoffAnnulus ε)).mono fun x hx => by
      simp [offAnnulus, hx]
  · intros
    simp
  · intro ε _ _ x hx
    simp [offAnnulus, hx]
  · intro ε hε
    have hx : (0 : PoleModel) ∉ flatCutoffAnnulus ε := by
      intro h
      exact not_le_of_gt hε (by simpa using h.1)
    simp [offAnnulus, hx]

section Puncture
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
    {g : SmoothRiemannianMetric I M} {p : M} {s : PoleFibreScale}
    {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {C : SmoothPoleChart I M p}

-- The entire puncture participates at cutoff zero because this specific radius is positive everywhere.
example {e : MarkedEndRadius I C} :
    e.radius ⁻¹' Ioi 0 = (univ : Set (poleOpen p)) := by
  ext x
  simp [e.positive x]

-- This chosen metric recovers the original one at every point outside one compact chart subset.
example (C : SmoothPoleChart I M p) (g : SmoothRiemannianMetric I M) :
    ∃ (e : MarkedEndRadius I C) (K : Set M), IsCompact K ∧ K ⊆ C.chart.source ∧
      ∀ (x : poleOpen p), (x : M) ∉ K → ∀ v w : TangentSpace I x,
        (poleEndMetric I g p e.logFactor e.smooth_logFactor).inner x v w =
          (g.restrictOpen (poleOpen p)).inner x v w := by
  obtain ⟨e, K, hc, hs, h⟩ := C.exists_markedEndRadius
  refine ⟨e, K, hc, hs, fun x hx v w => ?_⟩
  rw [e.metric_inner, h x hx, one_pow, one_mul]

local instance : MeasurableSpace (poleOpen p) := borel _

variable [SigmaCompactSpace (poleOpen p)]

-- The zero representative satisfies all scalar, varying fibre, weight and weak test predicates.
example (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C) (δ : ℝ) :
    IsPoleGaugeWeakAdjointNull I d e δ 0 0 := by
  unfold IsPoleGaugeWeakAdjointNull
  refine ⟨.of_forall (fun x => by simp), aestronglyMeasurable_zero, fun b => ?_, ?_, ?_⟩
  · convert (aestronglyMeasurable_const (b := (0 : ℝ))) using 1
    funext x
    simp
    rfl
  · unfold WeightedEndL2
    convert (MemLp.zero (ε := ℝ) (p := 2) (μ := cylindricalEndMeasure
      (DifferentialGeometry.Integral.Measure.riemannianVolumeMeasure I (poleOpen p)
        (poleEndMetric I g p e.logFactor e.smooth_logFactor)) e.radius 0)) using 1
    funext x
    simp [weightedEndCoefficient]
  · intro a _
    simp
end Puncture

section Shell
open DifferentialGeometry.Topology DifferentialGeometry.Topology.Manifold
local notation "V" => EuclideanSpace ℝ (Fin 4)
local notation "B⁴" => ClosedCell 4
local notation "S³" => Metric.sphere (0 : V) 1
local instance : ChartedSpace (EuclideanHalfSpace 4) B⁴ := Handle.closedCellChartedSpaceSucc 3

-- A collar wider than a half unit gives the original signed parametrization at depth 1/4.
example {E H Surface M K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace H] [TopologicalSpace Surface] [ChartedSpace H Surface] [CompactSpace Surface]
    {J : ModelWithCorners ℝ E H} [IsManifold J ∞ Surface]
    [TopologicalSpace M] [ChartedSpace V M] [T2Space M] [IsManifold (𝓡 4) ∞ M]
    (c : BallChart 4 (𝓡 4) M) (f : Surface → B⁴) (hf : IsSmoothEmbedding J (𝓡∂ 4) ∞ f)
    (hDim : Module.finrank ℝ E = 2) (hb : f ⁻¹' (𝓡∂ 4).boundary B⁴ = J.boundary Surface)
    {δ₀ : Ioi (0 : ℝ)} (h₀ : (1 : ℝ)/2 ≤ δ₀)
    (k : K → S³) (C : K → Ico 0 (δ₀ : ℝ) → Surface)
    (hC : ∀ s t, (f (C s t)).val = (1 - t.val) • (k s).val) :
    ∃ F : Surface → c.Punctured, IsProperMap F ∧
      ∀ s, (F (C s ⟨1/4, by constructor <;> linarith⟩) : M) =
        c.chart ((5/4 : ℝ) • punctureReflection (k s).val) := by
  let δ : Ioi (0 : ℝ) := ⟨1/2, by norm_num⟩
  have hlt : Module.finrank ℝ E < 4 := by omega
  obtain ⟨F, _, _, hcollar, _, hp⟩ := standardBallSurface_transport_of_collarRestriction c f hf hlt hb
    (δ := δ) h₀ (by norm_num [δ]) k C hC
  refine ⟨F, hp, fun s => ?_⟩
  have h := congrArg (fun u : c.Punctured => (u : M)) (hcollar s (⟨1/4, by norm_num [δ]⟩))
  convert h using 2
  norm_num [reflectedPunctureRadialMap, reflectedPunctureDirection]
end Shell
end WeightedReview
