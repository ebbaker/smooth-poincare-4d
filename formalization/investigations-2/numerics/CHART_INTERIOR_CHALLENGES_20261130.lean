import SmoothPoincare

/-! Non-author checks for Edward B. Baker III, 30 November 2026.
OpenAI Codex assistance. Input c74de3a and the E03 interior working modules.
Configured review GPT-6.2 Astra/ultra. Actual serving settings unavailable. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set
open DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
open scoped Manifold ContDiff Topology Distributions
open SmoothPoincare.MasterTwo

namespace ChartInteriorReview

-- Two equal rows on the input (1,1): entrywise closeness is weaker than an
-- operator bound of the very same size, even for constant coefficient slots.
example {ε : ℝ} (hε : 0 < ε) :
    let a := 3 * ε / 4
    |a| < ε ∧ ε^2 * (1+1) < (a+a)^2 + (a+a)^2 := by
  intro a
  dsimp [a]
  rw [abs_of_pos (by positivity)]
  constructor
  · linarith
  · nlinarith [sq_pos_of_pos hε]

-- At the absorption threshold the factor two can be attained.
example (x : ℝ) :
    let P := ContinuousLinearMap.id ℝ ℝ
    let Q := (1/2 : ℝ) • P
    ‖P - Q‖ = 1/2 ∧ ‖x‖ = 2 * ‖Q x‖ := by
  intro P Q
  have hdiff : P - Q = Q := by
    apply ContinuousLinearMap.ext
    intro y
    change y - (1/2 : ℝ) * y = (1/2 : ℝ) * y
    ring
  have hn : ‖Q‖ = 1/2 := by
    simp [Q, P, norm_smul, ContinuousLinearMap.norm_id]
  refine ⟨by rwa [hdiff], ?_⟩
  change ‖x‖ = 2 * ‖(1/2 : ℝ) * x‖
  rw [norm_mul]
  norm_num
  ring

-- A variable density and target Gram create independent transpose terms.
-- Here the one-dimensional principal coefficient is one, source Gram is two,
-- J = exp and the target Gram is 1+x². Evaluate a constant coordinate test.
example (x : ℝ) :
    -(deriv (fun y : ℝ => Real.exp y * (1 + y ^ 2)) x) / (2 * Real.exp x) =
      -(1 + x ^ 2 + 2 * x) / 2 := by
  have hd := (Real.hasDerivAt_exp x).mul
    ((hasDerivAt_const x (1 : ℝ)).add ((hasDerivAt_id x).pow 2))
  rw [show deriv (fun y : ℝ => Real.exp y * (1 + y ^ 2)) x = _ from hd.deriv]
  simp only [Pi.add_apply,Pi.pow_apply,id_eq]
  field_simp [Real.exp_ne_zero]
  ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
local notation "X" => poleOpen p
private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "μM" => riemannianVolumeMeasure I M g
local notation "μ" => poleGaugeVolume I e g
local notation "mid" => (-(3/2) : ℝ)

-- Closed-annulus regularity makes the uncut real integral a genuine finite
-- energy. This works also on any smaller observation or support region.
example {U K : Set PoleModel} (hc : IsCompact K) (hs : U ⊆ K)
    (u : PoleModel → Fin 4 → ℝ) (hu : ∀ y ∈ K, ContDiffAt ℝ ∞ u y) :
    IntegrableOn (fun y => cartesianEnergy (u y)) U volume := by
  have hcont : ContinuousOn u K := fun y hy => (hu y hy).continuousAt.continuousWithinAt
  have he : ContinuousOn (fun y => cartesianEnergy (u y)) K := by
    unfold cartesianEnergy
    fun_prop
  exact (he.integrableOn_compact hc).mono_set hs

-- Integrability and the zero value agree for the actual chart integrand.
-- Using the same localized target test is essential because an undefined
-- Bochner integral by itself would also have the value zero.
example {δ : ℝ} {z : PoleGaugeSobolevCompletion I e g δ}
    {V : (x : X) → TangentSpace I x} (rep : RepresentsMarkedValue e δ z V)
    (q : X) (weak : MarkedPrimalChartEquation d e V q) (v : poleGaugeTargetTests I d)
    (hs : tsupport (fun x : X => ((v.val.1 x, v.val.2 x) : ℝ × PoleTwoForm))
      ⊆ (chartAt H q).source) :
    let f := markedPrimalColumnDensity (g := g) e q (markedFullTranspose d e v) V
    IntegrableOn f (extChartAt I q).target modelHaar ∧
      (∫ y in (extChartAt I q).target, f y ∂modelHaar) = 0 := by
  have hsupport := (markedFullTranspose_tsupport_subset d e v).trans hs
  have he := rep.chartColumn_distribution e q (markedFullTranspose d e v)
    (by simpa only [extChartAt_source] using hsupport)
  exact ⟨he.1,(weak v hs).2⟩

-- Local distributional entry eliminates the original scalar up to physical
-- volume zero. There is no imposed regularity assumption on the two-form.
example [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace X]
    (A : MarkedCartesianAtlas C e g) (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (entry : MarkedScalarChartWeakEntry (g := g) e)
    (f : X → ℝ) (β : X → PoleTwoForm) (hw : IsPoleGaugeWeakAdjointNull I d e mid f β) :
    f =ᵐ[μ] (0 : X → ℝ) := by
  obtain ⟨F,hF⟩ := midpoint_adjoint_scalar_regular_of_chart_weak_entry d e entry f β hw
  have hzero := midpoint_adjoint_scalar_zero_of_weighted_energy d e A F₀ hn ho F β
    (hw.congr_scalar hF)
  exact hF.trans (Eventually.of_forall hzero)

-- Substituting the same weak two-form after scalar elimination gives a signed
-- coclosedness test against any compact one-form, even across the pole.
example [CompactSpace M] (β : X → PoleTwoForm)
    (h : IsPoleGaugeWeakAdjointNull I d e mid 0 β)
    (G : M → PoleTwoForm) (hG : compactPoleExtendTwoForm β =ᵐ[μM] G)
    (a : DifferentialForm I M 1) :
    let T := fun q => (d.scale q).formMetric (a.exteriorDerivative q) (G q)
    Integrable T μM ∧ (∫ q, T q ∂μM) = 0 := by
  obtain ⟨hi,hz⟩ := (compactPoleWeakNegative_of_midpoint_adjoint d e β h).coclosed a
  have he := hG.mono (fun q hq => congrArg
    (fun t : PoleTwoForm => (d.scale q).formMetric (a.exteriorDerivative q) t) hq)
  exact ⟨hi.congr he,(integral_congr_ae he).symm.trans hz⟩

-- The field value assigned at the removed pole does not prescribe the smooth
-- trace. The smooth star equation still holds at that particular point.
example [CompactSpace M] (β : X → PoleTwoForm)
    (h : IsPoleGaugeWeakAdjointNull I d e mid 0 β)
    (B : DifferentialForm I M 2) (hB : (fun q => (B q : PoleTwoForm)) =ᵐ[μM]
      compactPoleExtendTwoForm β) : (d.scale p).formStar (B p) = -(B p) :=
  compactPole_smooth_negative_of_ae_eq d
    (compactPoleWeakNegative_of_midpoint_adjoint d e β h).1 B hB p

-- The returned angular estimate controls any two directions, including an
-- antipodal pair, even though the theorem chooses its own base direction.
example [T2Space (TangentBundle I M)] (A : MarkedCartesianAtlas C e g)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (a : DifferentialForm I X 1) (F : C^∞⟮I, X; ℝ⟯)
    (he : HasFinitePoleGaugeSobolevNorm I e g mid a)
    (hd : (DifferentialForm.ofFunctionMap F).exteriorDerivative = a)
    (ha : A.HasMidpointAnnularEstimate a) :
    ∃ R K : ℝ, ∀ r ≥ R, ∀ θ η : MarkedCrossSection,
      dist (F (A.param (r • (θ : PoleModel)))) (F (A.param (r • (η : PoleModel))))
        ≤ K * r ^ (-(1/2) : ℝ) := by
  obtain ⟨θ₀,R,_,D,_,hdir⟩ :=
    A.midpoint_primitive_oscillation_of_annularEstimate F₀ hn ho a F he hd ha
  refine ⟨R,2*D,fun r hr θ η => ?_⟩
  apply (dist_triangle _ (F (A.param (r • (θ₀ : PoleModel)))) _).trans
  rw [dist_comm (F (A.param (r • (θ₀ : PoleModel)))) (F (A.param (r • (η : PoleModel))))]
  linarith [hdir r hr θ, hdir r hr η]

-- At the midpoint the two distribution carriers compare to themselves. Supply
-- only the single-weight Fredholm theorem and the original midpoint suppliers.
example [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace X] [NoncompactSpace X]
    (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (N.complexOperator mid).IsFredholm)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (primal : MarkedPrimalInteriorEntry d e)
    (scalar : MarkedScalarChartWeakEntry (g := g) e)
    (hpos : 0 < poleTopFrameValue ν F₀) (annular : MarkedAnnularEuclideanInputs g C)
    (compactReg : ∀ W : M → PoleTwoForm, CompactPoleL1WeakNegative d W →
      ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[μM] W ∧
        B.exteriorDerivative = 0)
    (h₁ : CategoryTheory.Limits.IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := X) 1))
    (h₂ : CategoryTheory.Limits.IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2))
    (y : PoleGaugeL2Completion I d e mid) :
    ∃! z, (markedGaugeRealization d e mid) z = y := by
  obtain ⟨E,hE⟩ := N.inverse_of_interior_inputs mid (by norm_num) (by norm_num)
    (fun _ => fredholm) (fun _ => ⟨Subset.rfl,Subset.rfl⟩)
    F₀ hn ho primal scalar hpos annular compactReg h₁ h₂
  rw [← hE]
  exact ⟨E.symm y,E.apply_symm_apply y,fun z hz => E.injective (hz.trans (E.apply_symm_apply y).symm)⟩

end ChartInteriorReview
