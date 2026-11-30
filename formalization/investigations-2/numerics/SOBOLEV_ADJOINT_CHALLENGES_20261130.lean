import SmoothPoincare

/-! Independent challenges for Edward B. Baker III, 30 November 2026.
OpenAI Codex non-author review of the complex Sobolev and midpoint milestone.
Input atlas 2369602547e459b0f671792466ac364995da1868 and its new working modules.
Actual serving model and effort unavailable. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Filter Set Metric
open scoped Bundle ContDiff ENNReal Manifold RealInnerProductSpace Topology
open SmoothPoincare.MasterTwo

namespace SobolevAdjointReview

-- A unit imaginary dual applied to real and imaginary unit vectors.
example :
    hilbertComplexHermitianDual (0 : ℝ) 1 (hilbertComplexPair 1 0) = -Complex.I ∧
    hilbertComplexHermitianDual (0 : ℝ) 1 (hilbertComplexPair 0 1) = 1 := by
  change hilbertComplexPair (1:ℝ) 0 0 - Complex.I * hilbertComplexPair 1 0 1 = _ ∧
    hilbertComplexPair (0:ℝ) 1 0 - Complex.I * hilbertComplexPair 0 1 1 = _
  simp [hilbertComplexPair_apply]

-- The Riesz operator norm and the Hermitian energy need only be equivalent.
-- On the underlying real plane the pair (1,i) is the identity functional,
-- with squared norm one and sum of squared real-vector lengths two.
example : ‖hilbertComplexPair (1 : ℂ) Complex.I‖^2 = 1 ∧ ‖(1:ℂ)‖^2 + ‖Complex.I‖^2 = 2 := by
  have h : hilbertComplexPair (1 : ℂ) Complex.I = ContinuousLinearMap.id ℝ ℂ := by
    ext z
    rw [hilbertComplexPair_apply]
    simp only [real_inner_eq_re_inner ℂ, RCLike.inner_apply]
    change (((z * (starRingEnd ℂ) (1:ℂ)).re : ℝ) : ℂ) +
      Complex.I * (((z * (starRingEnd ℂ) Complex.I).re : ℝ) : ℂ) = z
    simp [Complex.mul_re, mul_comm Complex.I]
  rw [h,ContinuousLinearMap.norm_id]
  norm_num

-- Both global tests vary freely as inputs to a single complex test.
example {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (a b c d : E) (h : hilbertComplexPair a b = hilbertComplexPair c d) : a = c ∧ b = d :=
  hilbertComplexPair_inj.mp h

-- A test with one purely chiral basis entry detects a possibly off-diagonal
-- Gram coefficient in the adjoint density. The scalar row vanishes here.
example (Q : PoleCartesianGram) (r : ℝ) (i j : Fin 3) :
    let w := markedProductAdjointField Q r 0 (fun k => if k = j then 1 else 0)
    w.1 = 0 ∧ w.2 i = cartesianVolumeRatio Q * r^3 * cartesianNegativeTargetGram Q i j := by
  simp [markedProductAdjointField]

-- The scalar coefficient on the cylinder gains exactly three radial powers.
example (Q : PoleCartesianGram) :
    (markedProductAdjointField Q 2 1 0).1 = 8 * cartesianVolumeRatio Q := by
  change cartesianVolumeRatio Q * (2:ℝ)^3 * 1 = _
  ring

-- In paper weights the segment crosses neither endpoint for every interior δ.
example (δ : ℝ) (hleft : -3 < δ) (hright : δ < 0) (σ : ℝ)
    (hσ : σ ∈ uIcc (3/2:ℝ) (-δ)) :
    -σ ∉ flatAngularExceptionalWeights := by
  apply not_mem_flatAngularExceptionalWeights
  · have h := hσ.2.trans_lt (max_lt (by norm_num : (3/2:ℝ)<3) (by linarith : -δ<3))
    linarith
  · have h := (lt_min (by norm_num : (0:ℝ)<3/2) (by linarith : 0 < -δ)).trans_le hσ.1
    linarith

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "mid" => (-(3/2):ℝ)

-- The finite-cover comparison uses one constant for both components of
-- every complex test at the chosen weight.
example (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A) (δ : ℝ) :
    let P := fun a : poleGaugeTests I (p := p) =>
      ∫⁻ q, ENNReal.ofReal ((N.source δ).pairing.pairing q a a) ∂μ
    let Q := fun a : poleGaugeTests I (p := p) =>
      ∫⁻ q, ENNReal.ofReal (N.ordinarySourceDensity δ q a) ∂μ
    ∃ K ≥ (1:ℝ), ∀ a b, P a + P b ≤ ENNReal.ofReal K * (Q a + Q b) ∧
      Q a + Q b ≤ ENNReal.ofReal K * (P a + P b) := by
  obtain ⟨K,hK,h⟩ := N.ordinarySourceLIntegral_compare δ
  refine ⟨K,hK,fun a b => ?_⟩
  simp only [mul_add]
  exact ⟨add_le_add (h a).1 (h b).1, add_le_add (h a).2 (h b).2⟩

-- A Cauchy sequence of pairs remains Cauchy after exchanging both entire
-- global test sections, by the ordinary difference energies at the same weight.
example (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A) (δ : ℝ)
    (t : ℕ → poleGaugeTests I (p := p) × poleGaugeTests I (p := p)) :
    CauchySeq (fun n => complexSobolevTest (N.source δ).pairing μ (t n)) ↔
      CauchySeq (fun n => complexSobolevTest (N.source δ).pairing μ ((t n).2,(t n).1)) := by
  have h := N.ordinarySourceCauchy_iff δ t
  have hs := N.ordinarySourceCauchy_iff δ (fun n => ((t n).2,(t n).1))
  dsimp only at h hs
  rw [h,hs]
  conv_rhs => enter [1,n]; rw [add_comm]

-- In the order-zero target the smooth core frames and constant may even
-- be fixed before the weight, for both integrals on all global tests.
example (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A) :
    ∃ (b : N.core.centers → Fin 3 → DifferentialForm I X 2), ∃ K ≥ (1:ℝ),
      ∀ (η : ℝ) (u : poleGaugeTargetTests I d),
        let P := ∫⁻ q, ENNReal.ofReal ((N.target η).pairing.pairing q u u) ∂μ
        let Q := ∫⁻ q, ENNReal.ofReal (N.ordinaryTargetDensity b η q u) ∂μ
        P ≤ ENNReal.ofReal K * Q ∧ Q ≤ ENNReal.ofReal K * P := by
  obtain ⟨b,_,K,hK,h⟩ := N.ordinaryTargetDensity_compare
  refine ⟨b,K,hK,fun η u => ?_⟩
  dsimp only
  constructor
  · rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono
    intro q
    dsimp only
    rw [← ENNReal.ofReal_mul (zero_le_one.trans hK)]
    exact ENNReal.ofReal_le_ofReal (h η q u).1
  · rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono
    intro q
    dsimp only
    rw [← ENNReal.ofReal_mul (zero_le_one.trans hK)]
    exact ENNReal.ofReal_le_ofReal (h η q u).2

-- In a core chart the lowered chiral coordinate tests the actual smooth
-- column. Multiplying the current by r recovers exactly its chart Jacobian.
example (c x : X) (b : Fin 3 → DifferentialForm I X 2) (i : Fin 3) (f : ℝ)
    (β : PoleTwoForm) :
    let w := markedCoreAdjointDensity d e c b x f β
    e.radius x * w.1 = chartDensity hₑ c x * f ∧ e.radius x * w.2 i =
      chartDensity hₑ c x * ((d.scale x.val).conformal (e.logFactor x)).formMetric (b i x) β := by
  dsimp [markedCoreAdjointDensity]
  constructor <;> field_simp [ne_of_gt (e.positive x)]

-- The algebraic frame transport is bijective on a common exterior.
-- Its inverse recovers the preimage of every test coefficient simultaneously.
example [T2Space (TangentBundle I M)] (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∀ᶠ x in poleCoordinateInfinity, Function.Bijective
      (fun u : ℝ × (Fin 3 → ℝ) => markedProductAdjointField (invertedCartesianGram g C x) ‖x‖ u.1 u.2) := by
  filter_upwards [eventually_productAdjoint_inverse g C F hn ho] with x hx
  exact ⟨hx.1.injective,hx.2.surjective⟩

-- The imaginary part on an actual pair of global tests interchanges their
-- two components, with a minus sign on the real test against the imaginary dual.
example (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A)
    (δ : ℝ) (L : (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ) →L[ℂ] ℂ)
    {y w : PoleGaugeL2Completion I d e δ} {f k : X → ℝ} {β γ : X → PoleTwoForm}
    (hy : PoleGaugeWeakRepresentative d e δ y f β) (hw : PoleGaugeWeakRepresentative d e δ w k γ)
    (hL : ∀ z, L (hilbertComplexEquiv (N.radiusTargetEquiv δ) z) = z y - Complex.I * z w)
    (u v : poleGaugeTargetTests I d) :
    (L (complexSobolevTest (N.target (δ+1)).pairing μ (u,v))).im =
      (∫ x, markedAdjointCurrent d e v f β x ∂μ) - (∫ x, markedAdjointCurrent d e u k γ x ∂μ) := by
  rw [N.hermitian_test_formula δ hy hw hL u v]
  simp

-- Only equality of physical values on a common full-measure set is needed.
-- The jets and the completion vectors can live at different weights.
example (δ η : ℝ) (u : PoleGaugeSobolevCompletion I e g δ) (v : PoleGaugeSobolevCompletion I e g η)
    {V W : (x : X) → TangentSpace I x} {J K : (x : X) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (hu : RepresentsMarkedCovariantJet g e δ u V J) (hv : RepresentsMarkedCovariantJet g e η v W K)
    (hVW : ∀ᵐ x ∂μ, V x = W x) : u = 0 ↔ v = 0 := by
  rw [hu.eq_zero_iff_value_ae_zero δ, hv.eq_zero_iff_value_ae_zero η]
  exact eventually_congr (hVW.mono fun _ hx => by rw [hx])

-- The primal cutoff on the puncture has a positive self-dual bulk and a
-- signed error whose sum with the bulk is zero.
example (χ : C^∞⟮I, X; ℝ⟯) (hχ : HasCompactSupport (⇑χ)) (a : DifferentialForm I X 1)
    (hplus : ∀ x, ((d.scale x.val).conformal (e.logFactor x)).formStar (a.exteriorDerivative x) =
      a.exteriorDerivative x) :
    (∫ x, midpointPrimalCutoffError d e χ a x ∂μ) + (∫ x, χ x * midpointPrimalBulk d e a x ∂μ) = 0 := by
  rw [midpoint_primal_cutoff_stokes d e χ hχ a hplus]
  exact add_neg_cancel _

-- A paper distribution may be represented by two raw sections differing on
-- a null set. The cross-weight inclusion of raw values respects this choice.
example (δ : ℝ) {V W : (x : X) → TangentSpace I x}
    (hVW : ∀ᵐ x ∂μ, V x = W x) (hV : V ∈ markedPrimalNullValues d e δ) :
    W ∈ markedPrimalNullValues d e δ := by
  obtain ⟨z,hz,J,⟨a,ha,hlim⟩,herr⟩ := hV
  refine ⟨z,hz,J,⟨a,ha,?_⟩,?_⟩
  · filter_upwards [hlim,hVW] with x hx hVW
    simpa only [← hVW] using hx
  · intro b
    have he : (fun x => markedJetDistance g e δ x (markedSmoothPotentialValue g e b x) (V x)
      (markedSmoothCovariantJet g e b x) (J x)) =ᵐ[μ]
      fun x => markedJetDistance g e δ x (markedSmoothPotentialValue g e b x) (W x)
        (markedSmoothCovariantJet g e b x) (J x) :=
      hVW.mono fun x hx => by simp only [hx]
    exact ⟨(herr b).1.ae_eq he, (integral_congr_ae (he.mono fun x hx => congrArg (· ^ 2) hx)).symm.trans (herr b).2⟩

-- At the common midpoint both distributional inclusions are identities.
-- The remaining inputs here are single-weight
-- Fredholmness and the two physical midpoint vanishings.
example (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A)
    (hF : (N.complexOperator mid).IsFredholm)
    (hP : (markedGaugeRealization d e mid).ker = ⊥)
    (hA : (markedGaugeRealization d e mid).rangeᗮ = ⊥) :
    Function.Bijective (markedGaugeRealization d e mid) := by
  obtain ⟨E,hE⟩ := N.inverse_of_null_distributions mid (by norm_num) (by norm_num)
    (fun _ => hF) (fun _ => ⟨Subset.rfl,Subset.rfl⟩) hP hA
  rw [← hE]
  exact E.bijective

-- In the weak predicate all scalar entries pass to an a.e.-equal representative,
-- including the cylindrical mass against a measure absolutely continuous to μ.
private theorem weakAdjoint_scalar_congr (δ : ℝ) {f k : X → ℝ} (β : X → PoleTwoForm)
    (hfk : f =ᵐ[μ] k) (hnull : IsPoleGaugeWeakAdjointNull I d e δ f β) :
    IsPoleGaugeWeakAdjointNull I d e δ k β := by
  obtain ⟨hneg,hf,hβ,hmass,htest⟩ := hnull
  refine ⟨hneg,hf.congr hfk,hβ,?_,?_⟩
  · have hac : cylindricalEndMeasure μ e.radius 0 ≪ μ :=
      (withDensity_absolutelyContinuous _ _).trans Measure.restrict_le_self.absolutelyContinuous
    apply hmass.ae_eq
    filter_upwards [hac.ae_le hfk] with x hx
    simp only [weightedEndCoefficient,hx]
  · intro a ha
    have h := htest a ha
    let t := fun x : X => (d.scale x.val).conformal (e.logFactor x)
    let u := poleGaugeOperator I d e.logFactor e.smooth_logFactor a
    have hpair : (fun x => (u x).1 * f x + (t x).formMetric (u x).2 (β x)) =ᵐ[μ]
        (fun x => (u x).1 * k x + (t x).formMetric (u x).2 (β x)) :=
      hfk.mono fun x hx => by simp only [hx]
    exact ⟨h.1.congr hpair, (integral_congr_ae hpair).symm.trans h.2⟩

-- With a smooth scalar and the given connected puncture and end, the
-- cutoff energy eliminates that scalar inside the actual weak predicate.
example [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace X]
    (A : MarkedCartesianAtlas C e g) (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (f : X → ℝ) (F : C^∞⟮I, X; ℝ⟯) (β : X → PoleTwoForm)
    (hf : f =ᵐ[μ] F) (hweak : IsPoleGaugeWeakAdjointNull I d e mid f β) :
    IsPoleGaugeWeakAdjointNull I d e mid 0 β := by
  have hnull := weakAdjoint_scalar_congr d e mid β hf hweak
  have hzero : (⇑F : X → ℝ) = 0 :=
    funext (midpoint_adjoint_scalar_zero_of_weighted_energy d e A F₀ hn ho F β hnull)
  rwa [← hzero]

-- One radius suffices simultaneously for every scalar-free weak adjoint and
-- every smooth compact-manifold test supported strictly in its chart ball.
-- Compact support follows from the closed chart ball and the support inclusion.
example [SigmaCompactSpace M] : ∃ R > 0, ∀ (β : X → PoleTwoForm),
    IsPoleGaugeWeakAdjointNull I d e mid 0 β → ∀ (a : DifferentialForm I M 1),
    closure {q | a q ≠ 0} ⊆ C.chart.symm '' ball (0 : PoleModel) R →
      Integrable (compactPoleTestBulk d C a (compactPoleExtendTwoForm β)) (compactPoleBallVolume g C R) ∧
      (∫ x, compactPoleTestBulk d C a (compactPoleExtendTwoForm β) x ∂compactPoleBallVolume g C R) = 0 := by
  obtain ⟨R,hpos,hR,⟨K,_,hK⟩,hr⟩ := e.exists_compactPoleTestBall (g := g)
  refine ⟨R,hpos,?_⟩
  intro β hβ a ha
  have hcomp := (isCompact_closedBall (0 : PoleModel) R).image_of_continuousOn
    (C.chart.symm.contMDiffOn.continuousOn.mono hR)
  have hsupport := hcomp.of_isClosed_subset isClosed_closure (ha.trans (image_mono ball_subset_closedBall))
  exact compactPoleBallVolume_weak_adjoint_wedge d e β hβ hpos hR hK hr a hsupport ha

-- Vanishing of the extended coefficients in compact volume transports
-- back to the original punctured physical h-volume.
example [SigmaCompactSpace M] (β : X → PoleTwoForm)
    (hβ : ∀ᵐ q ∂riemannianVolumeMeasure I M g, compactPoleExtendTwoForm β q = 0) :
    ∀ᵐ x ∂μ, β x = 0 := by
  let μg := riemannianVolumeMeasure I X (g.restrictOpen X)
  have hmap : ∀ᵐ q ∂Measure.map (Subtype.val : X → M) μg, compactPoleExtendTwoForm β q = 0 := by
    rw [show Measure.map (Subtype.val : X → M) μg = (riemannianVolumeMeasure I M g).restrict X from
      map_riemannianVolumeMeasure_restrictOpen g X]
    exact ae_restrict_of_ae hβ
  have hraw : ∀ᵐ x ∂μg, β x = 0 :=
    (ae_of_ae_map continuous_subtype_val.aemeasurable hmap).mono fun x hx => by
      simpa only [compactPoleExtendTwoForm_subtype] using hx
  let u : C^∞⟮I, X; ℝ⟯ := ⟨e.logFactor,e.smooth_logFactor⟩
  have hAc : μ ≪ μg := by
    change riemannianVolumeMeasure I X (conformalMetric (g.restrictOpen X) u) ≪ μg
    rw [riemannianVolumeMeasure_conformalMetric]
    exact withDensity_absolutelyContinuous _ _
  exact hAc.ae_le hraw

-- A global compact test may meet both the marked ball and its complement.
-- The conclusion also survives a.e. replacement of the compact representative.
example [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace X]
    (A : MarkedCartesianAtlas C e g) (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (f : X → ℝ) (F : C^∞⟮I, X; ℝ⟯) (β : X → PoleTwoForm)
    (hF : f =ᵐ[μ] F) (hnull : IsPoleGaugeWeakAdjointNull I d e mid f β)
    (γ : M → PoleTwoForm) (hγ : compactPoleExtendTwoForm β =ᵐ[riemannianVolumeMeasure I M g] γ)
    (a : DifferentialForm I M 1) :
    let u := fun q => (d.scale q).formWedge (a.exteriorDerivative q) (γ q)
    Integrable u (riemannianVolumeMeasure I M g) ∧ (∫ q, u q ∂riemannianVolumeMeasure I M g) = 0 := by
  have hz := midpoint_adjoint_scalar_zero_of_weighted_energy d e A F₀ hn ho F β
    (weakAdjoint_scalar_congr d e mid β hF hnull)
  have h₀ : f =ᵐ[μ] 0 := hF.trans (Eventually.of_forall hz)
  obtain ⟨hi,he⟩ := compactPole_weak_adjoint_wedge_global d e β (hnull.congr_scalar h₀) a
  have hpair := hγ.mono fun q hq =>
    congrArg (fun t => (d.scale q).formWedge (a.exteriorDerivative q) t) hq
  exact ⟨hi.congr hpair,(integral_congr_ae hpair).symm.trans he⟩

end SobolevAdjointReview
