import SmoothPoincare

/-! Independent bounded E replay for Edward B. Baker III with OpenAI Codex
assistance, 30 November 2026. Starting checkout 9e102441525e. Selected lead
GPT-6.2 Astra/ultra, reviewer configured GPT-6.2 Sol/ultra. Actual serving
settings unavailable. -/

noncomputable section

open DifferentialGeometry Filter InnerProductSpace MeasureTheory Set CategoryTheory.Limits
open scoped ContDiff Manifold RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo.FixedCutoffPilotReplay

/-- The original three cutoffs all act as the identity on the observed column. -/
theorem inner_allCutoffs (u : AnnularColumn) {y : PoleModel} (hy : y ∈ rescaledInnerAnnulus) :
    ∀ n : Fin 3, annularCut (markedAnnularCutoffs n) u y = u y := by
  have ht : markedAnnularCutoffs 2 y = 1 := markedAnnularCutoffs_spec.2.2.2.2 y hy
  have hl : markedAnnularCutoffs 1 y = 1 := by
    change y ∈ {z | markedAnnularCutoffs 1 z = 1}
    exact interior_subset
      (markedAnnularCutoffs_spec.2.2.2.1.2 (subset_tsupport _ (ht.trans_ne one_ne_zero)))
  have hf : markedAnnularCutoffs 0 y = 1 := by
    change y ∈ {z | markedAnnularCutoffs 0 z = 1}
    exact interior_subset
      (markedAnnularCutoffs_spec.2.2.2.1.1 (subset_tsupport _ (hl.trans_ne one_ne_zero)))
  have hn (n : Fin 3) : markedAnnularCutoffs n y = 1 := by
    fin_cases n
    · exact hf
    · exact hl
    · exact ht
  intro n
  funext i
  simp [annularCut, hn n]

/-- The physical target and adjoint weights cancel the cylindrical density
at an interior weight distinct from the midpoint. -/
theorem offMidpoint_weights {r : ℝ} (hr : 0 < r) :
    endAdjointWeight (-1) = -2 ∧
      r ^ (-4 : ℝ) * (r ^ (2 : ℝ) * r ^ (2 : ℝ)) = 1 := by
  refine ⟨by norm_num [endAdjointWeight], ?_⟩
  simpa only [show -((-1 : ℝ) - 1) = 2 by norm_num,
    show -endAdjointWeight (-1) = 2 by norm_num [endAdjointWeight]] using
      endAdjointWeight_density_product hr (-1)

section Annular

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}

private def cutCost (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (R : ℝ) (u : AnnularColumn) (n : Fin 3) : ℝ :=
  annularSobolevNorm n.val univ
      (annularCutoffCommutator g C R (markedAnnularCutoffs n) u) +
    annularSobolevNorm n.val univ (annularCut (markedAnnularCutoffs n) u)

/-- The three norm tests use one constant, changing the right-hand input
from the uncut mass to the immediately preceding cutoff column. -/
theorem fixedCutoff_stageShapes (a : MarkedAnnularCutoffEmbeddingInputs g C)
    {R : ℝ} (hR : a.cutoffFloor ≤ R) (hclose : MarkedAnnularCoefficientClose g C R (1 / 1600))
    (u : AnnularColumn) (hu : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) :
    cutCost g C R u 0 ≤ a.cutoffConstant * annularSobolevNorm 0 rescaledAnnulus u ∧
    cutCost g C R u 1 ≤ a.cutoffConstant *
      annularSobolevNorm 1 univ (annularCut (markedAnnularCutoffs 0) u) ∧
    cutCost g C R u 2 ≤ a.cutoffConstant *
      annularSobolevNorm 2 univ (annularCut (markedAnnularCutoffs 1) u) := by
  refine ⟨?_, ?_, ?_⟩
  · have h := a.commutator R hR hclose 0 u hu
    norm_num at h
    simpa [cutCost, annularCutoffCommutator] using h
  · have h := a.commutator R hR hclose 1 u hu
    norm_num at h
    exact h
  · have h := a.commutator R hR hclose 2 u hu
    norm_num at h
    exact h

/-- The cutoff commutator has the exact original scalar sign and only uses
the two-jet table's inverse metric principal entries in this row. -/
theorem cutoff_scalarRow (R : ℝ) (n : Fin 3) (u : AnnularColumn)
    (hu : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) (y : PoleModel) :
    annularCutoffCommutator g C R (markedAnnularCutoffs n) u y 0 =
      -(∑ i : Fin 4, ∑ j : Fin 4,
        rescaledAnnularRow g C R (.inverseMetric i j) y *
          annularCutoffJet (markedAnnularCutoffs n) u y (i,j)) := by
  rw [annularCutoffCommutator_eq_fromRows g C R _ u
    ((markedAnnularCutoffs_spec.1 n).differentiable (by simp))]
  · rfl
  · intro x hx
    have h := markedAnnularCutoffs_spec.2.2.1 n hx
    exact (hu x ⟨h.1.le, h.2.le⟩).differentiableAt (by simp)

variable [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]
  (F : PoleModel ≃L[ℝ] TangentSpace I p)
  (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
  (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)

include hn ho in
/-- The actual supplier yields one bound for all three stages and a separate
lower-column consequence, without a coefficient premise in the application. -/
theorem fixedCutoff_actual :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ R : ℝ in atTop, ∀ u : AnnularColumn,
      (∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) →
        cutCost g C R u 0 ≤ K * annularSobolevNorm 0 rescaledAnnulus u ∧
        cutCost g C R u 1 ≤ K *
          annularSobolevNorm 1 univ (annularCut (markedAnnularCutoffs 0) u) ∧
        cutCost g C R u 2 ≤ K *
          annularSobolevNorm 2 univ (annularCut (markedAnnularCutoffs 1) u) ∧
        annularSobolevNorm 2 univ (annularCut (markedAnnularCutoffs 2) u) ≤ K *
          annularSobolevNorm 2 univ (annularCut (markedAnnularCutoffs 1) u) := by
  obtain ⟨K, hK, happly⟩ := exists_markedAnnularCutoffEstimate g C F hn ho
  refine ⟨K, hK, ?_⟩
  filter_upwards [happly] with R hR
  intro u hu
  have h₀ := hR 0 u hu
  have h₁ := hR 1 u hu
  have h₂ := hR 2 u hu
  norm_num at h₀ h₁ h₂
  refine ⟨by simpa [cutCost, annularCutoffCommutator] using h₀, h₁, h₂, ?_⟩
  apply le_trans (le_add_of_nonneg_left _) h₂
  exact Real.sqrt_nonneg _

variable [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

include hn ho in
/-- The reduced inverse at a non-midpoint weight uses the closed-segment
primal and adjoint tests and the supplied pointwise embedding. -/
theorem inverse_offMidpoint (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3 / 2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ))
    (hpos : 0 < poleTopFrameValue ν F) (embedding : MarkedAnnularEmbeddingInput)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g (-1) ≃L[ℝ] PoleGaugeL2Completion I d e (-1),
      E.toContinuousLinearMap = markedGaugeRealization d e (-1) := by
  apply N.inverse_of_embedding_and_global_inputs (-1) (by norm_num) (by norm_num) fredholm
    _ F hn ho hpos embedding h₁ h₂
  simpa only [neg_neg] using stability

end Annular

section ProductFibre

variable {D S : Type*} [TopologicalSpace S] [MeasurableSpace S] [ConnectedSpace S]
  {μ : Measure S} [Measure.IsOpenPosMeasure μ]

/-- A physical zero period on every oriented fibre prevents a strict lower
bound for this scalar throughout any domain containing one complete fibre. -/
theorem productFibre_obstruction (f : D → S → ℝ) (x : D)
    (hcontinuity : Continuous (f x)) (hintegrable : Integrable (f x) μ)
    (hflux : (∫ n, f x n / Real.sqrt 2 ∂μ) = 0) :
    (∃ n, f x n = 0) ∧ ∀ m > 0, ¬ ∀ n, m ≤ f x n := by
  obtain ⟨n, hn⟩ := signedProductProjection_exists_zero_of_zeroPeriod
    hcontinuity hintegrable hflux
  refine ⟨⟨n, hn⟩, ?_⟩
  intro m hm hb
  exact hm.not_ge (hn ▸ hb n)

/-- If just one sampled projection is strictly positive, the same fibre
has both a negative projection and a zero, with no change of measure. -/
theorem productFibre_changingSign (f : D → S → ℝ) (x : D) (q : S)
    (hcontinuity : Continuous (f x)) (hintegrable : Integrable (f x) μ)
    (hflux : (∫ n, f x n / Real.sqrt 2 ∂μ) = 0) (hq : 0 < f x q) :
    (∃ n, f x n < 0) ∧ ∃ n, f x n = 0 := by
  exact ⟨(signedProductProjection_signs_of_zeroPeriod hcontinuity hintegrable
    hflux ⟨q, hq.ne'⟩).1,
    (productFibre_obstruction f x hcontinuity hintegrable hflux).1⟩

end ProductFibre

/-- A nonconstant trial with exact product Laplacian `-4` charges one
square unit at the origin with the base radius set to one. -/
theorem productPatch_quadraticTrial {U : Set PilotProductChart}
    (hU : IsOpen U) (hK : IsCompact (closure U)) {f : PilotProductChart → ℝ}
    (hf : ContinuousOn f (closure U)) (hdf : ∀ z ∈ U, ContDiffAt ℝ 2 f z)
    (hsize : ∀ z ∈ frontier U, ‖z.1‖ ^ 2 ≤ 1)
    (hL : ∀ z ∈ U, pilotProductLaplacian f z = 0)
    (htrace : ∀ z ∈ frontier U, 2 - ‖z.1‖ ^ 2 ≤ f z)
    (z : PilotProductChart) (hz : z ∈ closure U) : 1 ≤ f z := by
  let q : PilotProductChart → ℝ := fun w => 3 - ‖w.1‖ ^ 2
  have hq : ContDiff ℝ 2 q := contDiff_const.sub (contDiff_fst.norm_sq ℝ)
  have hqL (p : PilotProductChart) : pilotProductLaplacian q p = -4 := by
    have hs : ContDiffAt ℝ 2 (fun x : PilotPlane => ‖x‖ ^ 2) p.1 := contDiffAt_id.norm_sq ℝ
    have hc : ContDiffAt ℝ 2 (fun _ : PilotPlane => (3 : ℝ)) p.1 := contDiffAt_const
    have hbase :
        (Laplacian.laplacian (fun x : PilotPlane => (3 : ℝ) - ‖x‖ ^ 2) : PilotPlane → ℝ) p.1 = -4 := by
      change (Laplacian.laplacian ((fun _ : PilotPlane => (3 : ℝ)) -
        fun x => ‖x‖ ^ 2) : PilotPlane → ℝ) p.1 = -4
      rw [hc.laplacian_sub hs]
      norm_num [laplacian_norm_sq]
    unfold pilotProductLaplacian
    simp [q, hbase]
  have h := pilotProduct_trial_lowerBound (q := q) hU hK hf hq.continuous.continuousOn
    hdf (fun _ _ => hq.contDiffAt) (a := 1) (B := 4) (e := 1) (by norm_num)
    (fun _ hz => by simpa using hsize _ hz) hL (fun w _ => (hqL w).ge)
    (fun w hw => by dsimp [q]; linarith only [htrace w hw]) z hz
  dsimp [q] at h
  linarith only [h]

/-- Both nonzero error terms are charged against the same original
frontier observation, yielding a strict lower bound on its closure. -/
theorem productPatch_chargedNet {U : Set PilotProductChart}
    (hU : IsOpen U) (hK : IsCompact (closure U)) {f : PilotProductChart → ℝ}
    (hf : ContinuousOn f (closure U)) (hdf : ∀ z ∈ U, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ U, pilotProductLaplacian f z = 0)
    (net : Finset (frontier U)) (sample : frontier U → ℝ)
    (hnet : ∀ x ∈ frontier U, ∃ y ∈ net, dist x (y : PilotProductChart) ≤ 1 / 8)
    (hlow : ∀ y ∈ net, 1 ≤ sample y) (herr : ∀ y ∈ net, sample y - 1 / 8 ≤ f y)
    (hmod : ∀ x ∈ frontier U, ∀ y ∈ net,
      f y - f x ≤ 2 * dist x (y : PilotProductChart))
    (z : PilotProductChart) (hz : z ∈ closure U) : 5 / 8 ≤ f z := by
  have h := pilotProduct_net_lowerBound hU hK hf hdf hL net sample
    (L := 2) (by norm_num) hnet hlow herr hmod z hz
  norm_num at h
  exact h

#print axioms inner_allCutoffs
#print axioms offMidpoint_weights
#check @annularCutoffCommutator_eq_fromRows
#print axioms annularCutoffCommutator_eq_fromRows
#check @annularSobolevNorm_zero_cutoff_le
#print axioms annularSobolevNorm_zero_cutoff_le
#print axioms cutoff_scalarRow
#print axioms fixedCutoff_stageShapes
#check @exists_markedAnnularCutoffEstimate
#print axioms exists_markedAnnularCutoffEstimate
#check @MarkedFiniteAtlasNorms.inverse_of_embedding_and_global_inputs
#print axioms MarkedFiniteAtlasNorms.inverse_of_embedding_and_global_inputs
#print axioms fixedCutoff_actual
#print axioms inverse_offMidpoint
#check @signedProductProjection_signs_of_zeroPeriod
#print axioms signedProductProjection_signs_of_zeroPeriod
#check @signedProductProjection_exists_zero_of_zeroPeriod
#print axioms signedProductProjection_exists_zero_of_zeroPeriod
#print axioms productFibre_obstruction
#print axioms productFibre_changingSign
#check @pilotProduct_trial_lowerBound
#print axioms pilotProduct_trial_lowerBound
#check @pilotProduct_net_lowerBound
#print axioms pilotProduct_net_lowerBound
#print axioms productPatch_quadraticTrial
#print axioms productPatch_chargedNet

end SmoothPoincare.MasterTwo.FixedCutoffPilotReplay
