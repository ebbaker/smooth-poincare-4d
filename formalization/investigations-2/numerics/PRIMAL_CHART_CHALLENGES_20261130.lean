import SmoothPoincare

/-! Independent examples for Edward B. Baker III, 30 November 2026, with OpenAI
Codex assistance. Input 2fe7e3148bd4 and the working chart declarations. Actual
serving model and effort unavailable. -/

noncomputable section

open DifferentialGeometry MeasureTheory Set Filter
open DifferentialGeometry.Integral.Measure
open DifferentialGeometry.Tensor.Coordinates
open scoped Manifold ContDiff Topology Matrix
open SmoothPoincare.MasterTwo

namespace PrimalChartReview

-- In the orientation-reversing Cartesian chart, the linear form with components
-- (0,x₀,0,−x₂) has vanishing scalar and all three signed chiral rows. Its 01
-- exterior coefficient is nevertheless one at every point.
private def linearExample : PoleModel →L[ℝ] (Fin 4 → ℝ) :=
  ContinuousLinearMap.pi ![0, EuclideanSpace.proj 0, 0, -(EuclideanSpace.proj 2)]

example (x : PoleModel) :
    flatWeightedD0 linearExample x = 0 ∧
      (fderiv ℝ linearExample x (EuclideanSpace.single 0 1) 1 -
       fderiv ℝ linearExample x (EuclideanSpace.single 1 1) 0) = 1 := by
  rw [flatWeightedD0_apply]
  simp only [ContinuousLinearMap.fderiv]
  constructor
  · funext i
    fin_cases i <;> norm_num [linearExample, Fin.sum_univ_four, EuclideanSpace.proj,
      EuclideanSpace.single, PiLp.single_apply, Pi.single_apply]
  · norm_num [linearExample, EuclideanSpace.proj, EuclideanSpace.single, PiLp.single_apply, Pi.single_apply]

-- Already in one varying frame direction the transpose differentiates the test
-- multiplier. Deleting it changes a constant column's first-order pairing.
example (x : ℝ) : deriv (fun y : ℝ => Real.exp y * (1 : ℝ)) x = Real.exp x ∧
    deriv (fun _ : ℝ => (1 : ℝ)) x = 0 := by simp

-- On h = exp(2t)·Id in real dimension four, lower ψ∂₁. Its density-weighted
-- Hodge Laplacian component is −(exp(2t)ψ)″. This check uses ψ(t)=t.
example :
    -(deriv (fun t : ℝ => deriv (fun x : ℝ => Real.exp (2*x) * x) t) 0) = -4 ∧
    -(deriv (fun x : ℝ => Real.exp (2*x) * deriv (fun t : ℝ => t) x) 0) = -2 := by
  have h (t : ℝ) : HasDerivAt (fun x : ℝ => Real.exp (2*x)) (Real.exp (2*t)*2) t := by
    simpa using ((hasDerivAt_id t).const_mul (2:ℝ)).exp
  have he (t : ℝ) : deriv (fun x : ℝ => Real.exp (2*x)*x) t =
      Real.exp (2*t)*2*t+Real.exp (2*t) := by
    simpa only [Pi.mul_def, id_eq, mul_one] using ((h t).mul (hasDerivAt_id t)).deriv
  simp_rw [he]
  constructor
  · have hh := ((((h 0).mul_const 2).mul (hasDerivAt_id 0)).add (h 0)).deriv
    simp only [Pi.add_def, Pi.mul_def, id_eq] at hh
    norm_num at hh ⊢
    exact hh
  · simpa using congrArg Neg.neg (h 0).deriv

open DeGiorgi
open DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean

section Coupling
variable {n : ℕ} [NeZero n]
local notation "E" => EuclideanSpace ℝ (Fin n)

-- Two different unknowns are coupled to each other's first derivatives. The
-- pair has a common smooth representative on a single prescribed inner set.
example {Ω U : Set E} (hΩ : IsOpen Ω) (hU : IsOpen U)
    (hKU : IsCompact (closure U)) (hsub : closure U ⊆ Ω)
    (A : EllipticCoeff n Ω) (B : SmoothEllipticBilinearForm n univ)
    (hA : ∀ x ∈ Ω, ∀ i j, A.a x i j = B.a x i j)
    {u : Bool → E → ℝ} (w : ∀ i, MemW1pWitness 2 (u i) Ω)
    (weak : ∀ i v, MemH01 v Ω → ∀ hv : MemW1pWitness 2 v Ω,
      bilinFormOfCoeff A (w i) hv = ∫ x in Ω,
        systemLowerOrder (fun i j _ _ => if i = j then 0 else 1)
          (fun _ _ _ => 0) w i x * v x) :
    ∃ F : E → Bool → ℝ, ContDiffOn ℝ ∞ F U ∧
      (∀ᵐ x ∂volume.restrict U, u false x = F x false ∧ u true x = F x true) := by
  obtain ⟨F, hs, he⟩ := coupled_system_smooth hΩ A B one_ne_zero
    (by simpa only [one_mul] using hA) w
    (b := fun i j _ _ => if i = j then 0 else 1) (c := fun _ _ _ => 0)
    (fun _ _ _ => contDiffOn_const) (fun _ _ => contDiffOn_const) weak hU hKU hsub
  refine ⟨F, hs, ?_⟩
  filter_upwards [he] with x hx
  exact ⟨congrFun hx false, congrFun hx true⟩

-- Both independently supplied L² terms enter with their signed test actions.
-- Recover the Sobolev witness of u on the smaller ball, without a trace on u.
example (hn : 2 ≤ n) {p : E} {r R : ℝ} (hr : 0 < r) (hg : r < R)
    (A : EllipticCoeff n (Metric.ball p R)) (B : SmoothEllipticBilinearForm n univ)
    (hA : ∀ x ∈ Metric.ball p R, ∀ i j, A.a x i j = B.a x i j)
    {u f : E → ℝ} {F : E → E} (hu : MemLp u 2 (volume.restrict (Metric.ball p R)))
    (hf : MemLp f 2 (volume.restrict (Metric.ball p R)))
    (hF : MemLp F 2 (volume.restrict (Metric.ball p R)))
    (ht : ∀ ψ : E → ℝ, IsSmoothTestOn (Metric.ball p R) ψ →
      (∫ x in Metric.ball p R, u x * scalarDivergence B.a ψ x) =
        (∫ x in Metric.ball p R, inner ℝ (F x) (smoothGradField ψ x)) -
        ∫ x in Metric.ball p R, f x * ψ x) :
    Nonempty (MemW1pWitness 2 u (Metric.ball p r)) := by
  have h := scalar_memW1p_of_divergence_and_scalar_data hn hr hg A B
    (ρ := 1) zero_lt_one (by simpa only [one_mul] using hA) hu hf hF
    (fun ψ hp => by rw [one_mul, ht ψ hp]; ring)
  exact ⟨h.someWitness⟩

end Coupling

-- Mixed symbol terms for orthogonal derivative covectors may be skew. Only
-- their symmetrization is forced to vanish in the Hessian contraction.
example (t : PoleFibreScale) (ξ η a b : PoleCovector) (hξη : t.dualMetric ξ η = 0) :
    t.physicalGaugeSymbolPair ξ η a b = -t.physicalGaugeSymbolPair η ξ a b := by
  have h := t.physicalGaugeSymbolPair_polarized ξ η a b
  rw [hξη, mul_zero, zero_mul] at h
  linarith

section Physical
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [SigmaCompactSpace (poleOpen p)]
local notation "X" => poleOpen p
local notation "h" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "Idx" => Fin (Module.finrank ℝ PoleModel)
local notation "E" => EuclideanSpace ℝ Idx
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

-- A zero of a test function still measures its gradient. At a stationary
-- point of that same test only the derivative of its physical column remains.
example (φ : C^∞⟮I, X; ℝ⟯) (k : ℝ) (b : DifferentialForm I X 2)
    (v : poleGaugeTargetTests I d) (col : ∀ x : X,
      (v.val.1 x, v.val.2 x) = (φ x * k, φ x • (b x : PoleTwoForm))) (x : X) :
    (φ x = 0 → poleFormValue (markedFullTranspose d e v).val x =
      markedTransposePrincipal d e x k (b x) (mfderiv I 𝓘(ℝ) φ x)) ∧
    (mfderiv I 𝓘(ℝ) φ x = 0 → poleFormValue (markedFullTranspose d e v).val x =
      φ x • (Real.sqrt 2 • poleFormValue (markedNegativeCodifferential d e b) x)) := by
  rw [markedFullTranspose_testColumn_apply d e φ k b v col x]
  constructor <;> intro hz <;> simp [hz]
  exact (markedTransposePrincipal d e x k (b x)).map_zero

-- The inverse source Gram acts on the *whole* physical transpose. Reading
-- an arbitrary represented vector on a compact chart patch uses the original
-- lowered coefficients at every weight, with ordinary Euclidean volume.
example {δ : ℝ} {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J) (q : X) {Ω : Set E}
    (hm : MeasurableSet Ω) (hk : IsCompact (closure Ω))
    (ht : closure Ω ⊆ DifferentialGeometry.Analysis.Laplacian.MetricExtension.chartTargetEuclid (I := I) q)
    (v : poleGaugeTargetTests I d) {y : PoleModel} (hy : y ∈ (extChartAt I q).target) :
    (∀ i : Idx, MemLp (fun w => markedPrimalChartComponent (g := g) e V q (toEuclidean.symm w) i)
      2 (volume.restrict Ω)) ∧
    markedPrimalChartGreen d e V q v y = chartDensityOnE h q y *
      ∑ i, markedPrimalChartComponent (g := g) e V q y i *
        (((chartGramMatrix h q ((extChartAt I q).symm y))⁻¹ *ᵥ
          markedPrimalFormComponent (markedFullTranspose d e v).val q y) i) := by
  constructor
  · exact fun i => rep.chartComponent_memLp e q i hm hk ht
  · unfold markedPrimalChartGreen
    rw [markedPrimalChartTranspose_eq_inv_gram d e q v hy]

private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g

-- A weight outside the global Fredholm strip still has interior regularity.
-- A single chart equation gives a physical smooth representative near its center.
example {z : PoleGaugeSobolevCompletion I e g (7 : ℝ)}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e 7 z V J) (q : X)
    (eqn : MarkedPrimalChartEquation d e V q) :
    ∃ (U : Set X) (a : DifferentialForm I X 1), IsOpen U ∧ q ∈ U ∧
      ∀ᵐ x ∂μ, x ∈ U → V x = polePotentialSharp I h a x :=
  (represented_primal_chart_smooth_germ d e rep q eqn).physical e

-- The global kernel at an arbitrary weight has a smooth representative of
-- its original value. Only this assertion uses the equations in all charts.
example {δ : ℝ} {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} {J : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z V J)
    (ker : z ∈ (markedGaugeRealization d e δ).ker) :
    ∃ a : DifferentialForm I X 1, ∀ᵐ x ∂μ, V x = polePotentialSharp I h a x := by
  have weak := ((rep.representsMarkedValue δ).ker_iff_fullTranspose d e δ).mp ker
  exact smooth_represented_primal_null d e rep weak

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
local notation "mid" => (-(3/2) : ℝ)

-- At the midpoint the same null distributions need no change of weight.
-- Check surjectivity and uniqueness for the original operator after removing
-- the puncture regularity suppliers, with compact regularity still explicit.
example [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace X] [NoncompactSpace X]
    (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (N.complexOperator mid).IsFredholm)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularEuclideanInputs g C)
    (compactReg : ∀ W : M → PoleTwoForm, CompactPoleL1WeakNegative d W →
      ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] W ∧
        B.exteriorDerivative = 0)
    (h₁ : CategoryTheory.Limits.IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := X) 1))
    (h₂ : CategoryTheory.Limits.IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2))
    (y : PoleGaugeL2Completion I d e mid) : ∃! z, markedGaugeRealization d e mid z = y := by
  obtain ⟨L, hL⟩ := N.inverse_of_compact_and_annular_inputs mid (by norm_num) (by norm_num)
    (fun _ => fredholm) (fun _ => ⟨Subset.rfl, Subset.rfl⟩) F₀ hn ho hpos annular compactReg h₁ h₂
  rw [← hL]
  exact ⟨L.symm y, L.apply_symm_apply y,
    fun z hz => L.injective (hz.trans (L.apply_symm_apply y).symm)⟩

end Physical

end PrimalChartReview
