import SmoothPoincare

/-! Independent bounded E replay for Edward B. Baker III with OpenAI Codex
assistance, 30 November 2026. Starting checkout 8b71c689c1c9. Lead selected
GPT-6.2 Astra/ultra. Reviewer configured GPT-6.2 Sol/ultra. Actual serving
settings unavailable. -/

noncomputable section

open CategoryTheory.Limits DifferentialGeometry Filter InnerProductSpace Metric Set
open scoped ContDiff Manifold RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo.AnnularH3TraceReplay

/-- Apply the supplied order-three estimate to the actual last cutoff of a
column known smooth only on the closed annulus. -/
theorem actual_cutoff_pointwise (u : AnnularColumn)
    (hu : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) {y : PoleModel}
    (hy : y ∈ rescaledInnerAnnulus) :
    Real.sqrt (cartesianEnergy (u y)) ≤ markedAnnularEmbeddingInput.embedConstant *
      annularSobolevNorm 3 univ (annularCut (markedAnnularCutoffs 2) u) := by
  obtain ⟨hsmooth, hcompact⟩ := fixedAnnularCut_smooth_compact 2 u hu
  have hsupport : tsupport (annularCut (markedAnnularCutoffs 2) u) ⊆ rescaledAnnulus :=
    (tsupport_smul_subset_left (markedAnnularCutoffs 2) u).trans
      (markedAnnularCutoffs_spec.2.2.1 2)
  have hpointwise := markedAnnularEmbeddingInput.innerEmbedding _
    hsmooth hcompact hsupport y hy
  have hcut : annularCut (markedAnnularCutoffs 2) u y = u y := by
    funext i
    simp [annularCut, markedAnnularCutoffs_spec.2.2.2.2 y hy]
  rwa [hcut] at hpointwise

/-- A nonzero fourth Cartesian component at the closed observation rim. -/
theorem actual_cutoff_unit_column :
    1 ≤ markedAnnularEmbeddingInput.embedConstant *
      annularSobolevNorm 3 univ
        (annularCut (markedAnnularCutoffs 2) (fun _ => Pi.single (3 : Fin 4) 1)) := by
  let y : PoleModel := EuclideanSpace.single (0 : Fin 4) 1
  have hy : y ∈ rescaledInnerAnnulus := by
    change 1 ≤ ‖y‖ ∧ ‖y‖ ≤ 2
    simp [y, PiLp.norm_single]
  have h := actual_cutoff_pointwise
    (fun _ => Pi.single (3 : Fin 4) (1 : ℝ)) (fun _ _ => contDiffAt_const) hy
  simpa [cartesianEnergy, Fin.sum_univ_four, Pi.single_apply] using h

section NormalEnd

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless]
  [T2Space M] [T2Space (TangentBundle I M)] [CompactSpace M]
  {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- Reapply the physical annular estimate with its real marked input and
rescaled physical mass, supplying no Euclidean estimate in the statement. -/
theorem physical_mass_with_supplied_embedding (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∃ L K : ℝ, 2 * A.R < L ∧ 0 ≤ K ∧
      ∀ R ≥ L, ∀ a : DifferentialForm I (poleOpen p) 1,
        (∀ q ∈ A.midpointOuterAnnulus R,
          poleGaugeOperator I d e.logFactor e.smooth_logFactor a q = 0) →
        ∀ x : PoleModel, R < ‖x‖ → ‖x‖ < 2 * R →
          Real.sqrt (midpointOneFormSquare (e := e) (g := g) a (A.param x)) ≤
            K * Real.sqrt (A.midpointRescaledMass a R) :=
  A.uniform_midpoint_annularEstimate_on_normal_end d F hn ho hpos

variable [PreconnectedSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]

/-- At weight −1 the result is the original continuous realization. The
midpoint comparison still uses the entire closed segment and both null spaces. -/
theorem original_inverse_at_neg_one (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3 / 2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F)
    (h₁ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := poleOpen p) 1))
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ E : PoleGaugeSobolevCompletion I e g (-1) ≃L[ℝ] PoleGaugeL2Completion I d e (-1),
      E.toContinuousLinearMap = markedGaugeRealization d e (-1) := by
  apply N.inverse_of_global_inputs_on_normal_end (-1) (by norm_num) (by norm_num) fredholm
    _ F hn ho hpos h₁ h₂
  simpa only [neg_neg] using stability

end NormalEnd

/-- Check the numerical comparison after the written spherical estimate.
The hypotheses use the physical residual and the Bessel-series coefficient. -/
theorem physical_enclosure_budget (f E : ℝ)
    (hE : E ^ 2 < 201 * 10 ^ 16)
    (h : |f| ≤ Real.sqrt 12 / (Real.pi * (1 / 8 : ℝ) ^ 3) * E) :
    |f| < 9 * 10 ^ 11 := by
  have hπ := Real.pi_gt_three
  have hden : 0 < Real.pi * (1 / 8 : ℝ) ^ 3 := by positivity
  have hs := (Real.mul_self_sqrt (show (0 : ℝ) ≤ 12 by norm_num))
  have hE' : E < (142 * 10 ^ 7 : ℝ) := by
    by_contra! hlarge
    nlinarith [mul_nonneg (sub_nonneg.mpr hlarge)
      (show 0 ≤ E + 142 * 10 ^ 7 by linarith)]
  have hS : Real.sqrt 12 < 7 / 2 := by
    by_contra! hlarge
    nlinarith [mul_nonneg (sub_nonneg.mpr hlarge)
      (show 0 ≤ Real.sqrt 12 + 7 / 2 by positivity)]
  have hdiv : Real.sqrt 12 / (Real.pi * (1 / 8 : ℝ) ^ 3) ≤ 1792 / 3 := by
    apply (div_le_iff₀ hden).2
    nlinarith
  calc
    |f| ≤ Real.sqrt 12 / (Real.pi * (1 / 8 : ℝ) ^ 3) * E := h
    _ ≤ Real.sqrt 12 / (Real.pi * (1 / 8 : ℝ) ^ 3) * (142 * 10 ^ 7) :=
      mul_le_mul_of_nonneg_left hE'.le (by positivity)
    _ ≤ (1792 / 3 : ℝ) * (142 * 10 ^ 7) :=
      mul_le_mul_of_nonneg_right hdiv (by positivity)
    _ < 9 * 10 ^ 11 := by norm_num

/-- Test the exact frontier with distinct signed margins, both of which
apply at their common corner. -/
theorem actual_patch_two_face_data {f : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    (hdisk : ∀ z ∈ pilotProperPatchDiskFace, 3 / 4 ≤ f z)
    (hangular : ∀ z ∈ pilotProperPatchAngularFace, 5 / 8 ≤ f z)
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    5 / 8 ≤ f z := by
  have h := pilotProperPatch_lowerBound hc hd hL hdisk hangular z hz
  rwa [min_eq_right (by norm_num : (5 / 8 : ℝ) ≤ 3 / 4)] at h

/-- One explicit point belongs to both measured sets. Its trial value uses
latitude one half. -/
theorem actual_patch_common_corner :
    ∃ z : PilotProductChart, z ∈ pilotProperPatchCorner ∧
      z ∈ frontier pilotProperPatch ∧
      pilotProperPatchTrial z = Real.exp (Real.sqrt 2 / 8) / Real.sqrt 2 := by
  let z : PilotProductChart :=
    (EuclideanSpace.single 0 (1/8), EuclideanSpace.single 0 (Real.sqrt (1/3)))
  have hbase : z.1 ∈ sphere (0 : PilotPlane) (1/8) := by simp [z]
  have hfibre : z.2 ∈ sphere (0 : PilotPlane) (Real.sqrt (1/3)) := by
    simp [z, Real.sqrt_nonneg]
  have hcorner : z ∈ pilotProperPatchCorner :=
    ⟨⟨hbase, sphere_subset_closedBall hfibre⟩, ⟨sphere_subset_closedBall hbase, hfibre⟩⟩
  refine ⟨z, hcorner, ?_, ?_⟩
  · rw [pilotProperPatch_frontier]
    exact Or.inr hcorner.2
  · unfold pilotProperPatchTrial
    have hr : ‖z.2‖ ^ 2 = 1 / 3 := by
      rw [show ‖z.2‖ = Real.sqrt (1/3) by simpa [mem_sphere] using hfibre,
        Real.sq_sqrt (by norm_num)]
    have hx : Real.sqrt 2 * z.1 0 = Real.sqrt 2 / 8 := by
      simp [z, div_eq_mul_inv]
    rw [hr, hx]
    apply (eq_div_iff (by positivity : Real.sqrt (2 : ℝ) ≠ 0)).2
    calc
      _ = (Real.sqrt 2) ^ 2 * (Real.exp (Real.sqrt 2 / 8) / 2) := by ring
      _ = _ := by rw [Real.sq_sqrt (by norm_num)]; ring

/-- The zero reconstruction fails to retain the positive trial margin on
each face and also at their shared corner. -/
theorem actual_patch_zero_losses {ed ea ec : ℝ}
    (hdisk : ∀ z ∈ pilotProperPatchDiskFace, pilotProperPatchTrial z - 0 ≤ ed)
    (hangular : ∀ z ∈ pilotProperPatchAngularFace, pilotProperPatchTrial z - 0 ≤ ea)
    (hcorner : ∀ z ∈ pilotProperPatchCorner, pilotProperPatchTrial z - 0 ≤ ec) :
    max (pilotProperPatchTrialMin - ed)
      (max (pilotProperPatchTrialMin - ea) (pilotProperPatchTrialMin - ec)) < 0 := by
  simp only [sub_zero] at hdisk hangular hcorner
  obtain ⟨hd, ha, hc⟩ := pilotProperPatch_zeroReconstructionFails hdisk hangular hcorner
  exact max_lt (sub_neg.mpr hd) (max_lt (sub_neg.mpr ha) (sub_neg.mpr hc))

private def degree319Factor : ℝ :=
  Real.sqrt 33 * 2 ^ 31 * (Nat.factorial 16 : ℝ) ^ 2 * 8 ^ 33 /
    (Real.pi * (320 * 321) ^ 15)

/-- Instantiate the degree-wise estimate at the first discarded degree 320.
The actual spherical identification supplies these modal data. -/
theorem degree319_tail_from_weighted_modes (mode energy : ℕ → ℝ) {E tail : ℝ}
    (hE : 0 ≤ E) (hEupper : E ≤ 1500000000) (he : ∀ j, 0 ≤ energy j)
    (hmode : ∀ j : ℕ, let l : ℝ := 320 + (j : ℝ)
      |mode j| ≤ degree319Factor * Real.sqrt ((2 * l + 1) / (l * (l + 1)) ^ 2) *
        Real.sqrt (energy j))
    (henergy : ∀ n, ∑ j ∈ Finset.range n, energy j ≤ E ^ 2)
    (hlimit : Tendsto (fun n => ∑ j ∈ Finset.range n, mode j) atTop (𝓝 tail)) :
    |tail| < 1 / 256 := by
  have h :=
    pilotAngularTail_le_of_modes 319 mode energy (C := degree319Factor)
      (by unfold degree319Factor; positivity) hE he (by norm_num; exact hmode) henergy hlimit
  have hbudget : degree319Factor / (((319 : ℕ) : ℝ) + 1) * E = pilotAngularTailBudget E := by
    unfold degree319Factor pilotAngularTailBudget
    norm_num
    ring
  rw [hbudget] at h
  exact h.trans_lt (pilotAngularTailBudget_lt hEupper)

/-- Charge the angular tail on both actual faces. The two signed low-mode
inputs leave an explicit positive margin throughout the closure. -/
theorem actual_patch_retained_modes {f low : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    {E : ℝ} (hE : E ≤ 1500000000)
    (hTail : ∀ z ∈ closure pilotProperPatch, |f z - low z| ≤ pilotAngularTailBudget E)
    (hdisk : ∀ z ∈ pilotProperPatchDiskFace, 1 / 128 ≤ low z)
    (hangular : ∀ z ∈ pilotProperPatchAngularFace, 1 / 64 ≤ low z)
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) :
    1 / 256 ≤ f z := by
  have hU : IsOpen pilotProperPatch := isOpen_ball.prod isOpen_ball
  have hcompact : IsCompact (closure pilotProperPatch) := by
    unfold pilotProperPatch
    rw [closure_prod_eq, closure_ball _ (by norm_num), closure_ball _ (by positivity)]
    exact (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)
  have hbase (w : PilotProductChart) (hw : w ∈ frontier pilotProperPatch) :
      ‖w.1‖ ^ 2 ≤ (1 / 8 : ℝ) ^ 2 := by
    rw [pilotProperPatch_frontier] at hw
    have hb : w.1 ∈ closedBall (0 : PilotPlane) (1 / 8) :=
      hw.elim (fun ht => sphere_subset_closedBall ht.1) (fun ht => ht.1)
    exact pow_le_pow_left₀ (norm_nonneg _) (by simpa using hb) 2
  have hLow (w : PilotProductChart) (hw : w ∈ frontier pilotProperPatch) :
      1 / 128 ≤ low w := by
    rw [pilotProperPatch_frontier] at hw
    exact hw.elim (hdisk w) (fun ht => (by norm_num : (1 / 128 : ℝ) ≤ 1 / 64).trans
      (hangular w ht))
  have h := pilotProduct_lowerBound_of_low_modes hU hcompact hc hd hL hbase hE
    (fun w hw => hTail w (frontier_subset_closure hw)) hLow z hz
  norm_num at h
  exact h

#check @markedAnnularEmbeddingInput
#print axioms markedAnnularEmbeddingInput
#check @MarkedFiniteAtlasNorms.inverse_of_global_inputs_on_normal_end
#print axioms MarkedFiniteAtlasNorms.inverse_of_global_inputs_on_normal_end
#check @MarkedCartesianAtlas.uniform_midpoint_annularEstimate_on_normal_end
#print axioms MarkedCartesianAtlas.uniform_midpoint_annularEstimate_on_normal_end
#print axioms actual_cutoff_pointwise
#print axioms actual_cutoff_unit_column
#print axioms physical_mass_with_supplied_embedding
#print axioms original_inverse_at_neg_one
#print axioms physical_enclosure_budget
#check @pilotProperPatch_frontier
#check @pilotProperPatch_lowerBound
#check @pilotProperPatch_disk_max
#check @pilotProperPatch_angular_max
#check @pilotProperPatch_corner_max
#check @pilotProperPatch_zeroReconstructionFails
#print axioms pilotProperPatch_frontier
#print axioms pilotProperPatch_lowerBound
#print axioms pilotProperPatch_disk_max
#print axioms pilotProperPatch_angular_max
#print axioms pilotProperPatch_corner_max
#print axioms pilotProperPatch_zeroReconstructionFails
#print axioms actual_patch_two_face_data
#print axioms actual_patch_common_corner
#print axioms actual_patch_zero_losses
#check @pilotAngularTail_le_of_modes
#check @pilotAngularTailBudget_lt
#check @pilotProduct_lowerBound_of_low_modes
#print axioms pilotAngularTail_le_of_modes
#print axioms pilotAngularTailBudget_lt
#print axioms pilotProduct_lowerBound_of_low_modes
#print axioms degree319_tail_from_weighted_modes
#print axioms actual_patch_retained_modes

end SmoothPoincare.MasterTwo.AnnularH3TraceReplay
