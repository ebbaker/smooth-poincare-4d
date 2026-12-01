import SmoothPoincare

/-! Independent bounded E applications for Edward B. Baker III with OpenAI Codex
assistance, 30 November 2026, America/New_York. Starting checkout `31ec30b9`.
Lead selected GPT-6.2 Astra/ultra. Review routing was GPT-6.2 Sol/ultra.
Actual serving settings unavailable. -/

noncomputable section

open CategoryTheory.Limits DifferentialGeometry Filter InnerProductSpace Metric Set
open scoped ContDiff ContinuousMap Manifold RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo.PunctureRetainedAngularReplay

section MarkedPuncture

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless]
  [T2Space M] {p : M}

/-- Recover a primitive on the original puncture through the cohomology object. -/
theorem scalar_primitive_on_original_puncture
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    (a : DifferentialForm I (poleOpen p) 1) (ha : a.exteriorDerivative = 0) :
    ∃ F : C^∞⟮I, poleOpen p; ℝ⟯, (DifferentialForm.ofFunctionMap F).exteriorDerivative = a :=
  exists_function_primitive_of_isZero_deRham_one
    (isZero_punctured_deRham_one_of_homotopySphere I p sphereType) a ha

variable [T2Space (TangentBundle I M)] [CompactSpace M]
  [SigmaCompactSpace (poleOpen p)] [NoncompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

/-- A continuous inverse acting in both directions on the original completed
map at −1. Simple connectivity of the puncture is derived from the closed type. -/
theorem original_inverse_at_neg_one (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3 / 2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F)
    (sphereType : M ≃ₕ sphere (0 : EuclideanSpace ℝ (Fin 5)) 1)
    (h₂ : IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2)) :
    ∃ S : PoleGaugeL2Completion I d e (-1) →L[ℝ] PoleGaugeSobolevCompletion I e g (-1),
      Function.LeftInverse S (markedGaugeRealization d e (-1)) ∧
      Function.RightInverse S (markedGaugeRealization d e (-1)) := by
  have hseg : (∀ σ ∈ uIcc (3 / 2 : ℝ) (-(-1)), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ) := by
    simpa only [neg_neg] using stability
  obtain ⟨E, hE⟩ := N.inverse_of_homotopySphere_on_normal_end (-1)
    (by norm_num) (by norm_num) fredholm hseg F hn ho hpos sphereType h₂
  refine ⟨E.symm.toContinuousLinearMap, ?_, ?_⟩
  · intro a
    rw [← hE]
    exact E.symm_apply_apply a
  · intro b
    rw [← hE]
    exact E.apply_symm_apply b

end MarkedPuncture

/-- The first edition's oriented homotopy-sphere input supplies this same
degree-one conclusion at any chosen point of its original smooth carrier. -/
theorem first_edition_puncture_deRham_one (M : SmoothPoincare.OrientedHomotopyFourSphere)
    (p : M.Carrier) :
    IsZero (DifferentialForm.deRhamCohomology (IM := 𝓡 4) (M := poleOpen p) 1) := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  exact isZero_punctured_deRham_one_of_homotopySphere (𝓡 4) p sphereType

/-- The physical target and complementary adjoint weights agree at this weight,
and their product cancels the original cylindrical density. -/
theorem target_and_adjoint_at_neg_one {r : ℝ} (hr : 0 < r) :
    ((-1 : ℝ) - 1 = -2) ∧ endAdjointWeight (-1) = -2 ∧
      r ^ (-4 : ℝ) * (r ^ (2 : ℝ) * r ^ (2 : ℝ)) = 1 := by
  refine ⟨by norm_num, by norm_num [endAdjointWeight], ?_⟩
  simpa only [show -((-1 : ℝ) - 1) = 2 by norm_num,
    show -endAdjointWeight (-1) = 2 by norm_num [endAdjointWeight]] using
    endAdjointWeight_density_product hr (-1)

/-- The retained degree-one coefficient has the sharpened gain at the base center. -/
theorem degree_one_center_error {g q : PilotPlane → ℝ} {ε : ℝ} (hε : 0 ≤ ε)
    (hg : ContinuousOn g (closedBall 0 (1/8))) (hq : ContinuousOn q (closedBall 0 (1/8)))
    (hdg : ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 g x)
    (hdq : ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 q x)
    (hLg : ∀ x ∈ ball 0 (1/8), Laplacian.laplacian g x = 2 * g x)
    (hLq : ∀ x ∈ ball 0 (1/8), Laplacian.laplacian q x = 2 * q x)
    (hb : ∀ x ∈ sphere 0 (1/8), |g x - q x| ≤ ε) :
    |g 0 - q 0| ≤ ε * (128 / 129) := by
  have h := pilotHelmholtz_rimError (by norm_num) hε hg hq hdg hdq hLg hLq hb
    (mem_closedBall_self (by norm_num : (0 : ℝ) ≤ 1/8))
  convert h using 1
  norm_num [pilotHelmholtzRimFactor]

/-- Measurement, fitting and interpolation each contribute to the same
coefficient error on the whole rim. -/
theorem rim_error_from_measured_net {g q sample : PilotPlane → ℝ}
    (net : Finset PilotPlane)
    (hcover : ∀ x ∈ sphere (0 : PilotPlane) (1/8), ∃ y ∈ net, dist x y ≤ 1/4096)
    (hmeasure : ∀ y ∈ net, |g y - sample y| ≤ 1/1024)
    (hfit : ∀ y ∈ net, |sample y - q y| ≤ 1/2048)
    (hmod : ∀ x ∈ sphere (0 : PilotPlane) (1/8), ∀ y ∈ net,
      |(g x - q x) - (g y - q y)| ≤ 2 * dist x y)
    {x : PilotPlane} (hx : x ∈ sphere 0 (1/8)) : |g x - q x| ≤ 1/512 := by
  convert pilotRimError_of_net net (by norm_num) hcover hmeasure hfit hmod hx using 1
  norm_num

/-- Test the retained energy estimate on a nonzero array concentrated in
degree one. The same unit array also records its energy. -/
theorem degree_one_array_energy :
    let a : ℕ → ℝ := fun j => if j = 0 then 1 else 0
    0 < |∑ j ∈ Finset.range 319, a j| ∧ |∑ j ∈ Finset.range 319, a j| < 60000000000 := by
  let a : ℕ → ℝ := fun j => if j = 0 then 1 else 0
  change 0 < |∑ j ∈ Finset.range 319, a j| ∧ |∑ j ∈ Finset.range 319, a j| < 60000000000
  have hsum : ∑ j ∈ Finset.range 319, a j = 1 := by simp [a]
  constructor
  · rw [hsum, abs_one]
    norm_num
  · apply pilotRetainedAngularDegreeSum_abs_lt a a (E := 1) (by norm_num) (by norm_num)
    · intro j
      dsimp [a]
      split <;> norm_num
    · intro j _
      by_cases hzero : j = 0
      · subst j
        have hroot : (4 : ℝ) ≤ Real.sqrt 48 :=
          (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
        have hdiv : 1 ≤ Real.sqrt 48 / Real.pi :=
          (le_div_iff₀ Real.pi_pos).2 (by simpa using Real.pi_lt_four.le.trans hroot)
        have hw : pilotRetainedAngularNormWeight 0 = 48 := by
          norm_num [pilotRetainedAngularNormWeight]
        have ha : a 0 = 1 := by simp [a]
        rwa [hw, ha, abs_one, Real.sqrt_one, mul_one]
      · simp [a, hzero]
    · rw [hsum]
      norm_num

/-- At the shared corner each coefficient carries its full rim error.
Both face traces use the same angular weights. -/
theorem corner_budget {e : PilotRetainedAngularMode → ℝ}
    {Y : PilotRetainedAngularMode → PilotPlane → ℝ} {z : PilotProductChart}
    (hz : z ∈ pilotProperPatchCorner) :
    pilotRetainedAngularError e Y z = ∑ i, e i * |Y i z.2| := by
  have hr : ‖z.1‖ = 1 / 8 := by
    have hs : z.1 ∈ sphere 0 (1/8) := hz.1.1
    simpa [mem_sphere] using hs
  unfold pilotRetainedAngularError
  apply Finset.sum_congr rfl
  intro i _
  have heigen : 0 < pilotRetainedAngularEigenvalue i := by
    unfold pilotRetainedAngularEigenvalue
    positivity
  have hden : 4 + pilotRetainedAngularEigenvalue i * (1/8 : ℝ)^2 ≠ 0 := by positivity
  rw [pilotHelmholtzRimFactor, hr, div_self hden, mul_one]

/-- Apply the retained-mode comparison to two different face floors after the
pointwise coefficient errors. It bounds the same trace at every closure point. -/
theorem same_trace_on_closure_and_corner {f : PilotProductChart → ℝ}
    {g q Y : PilotRetainedAngularMode → PilotPlane → ℝ} {e : PilotRetainedAngularMode → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    (he : ∀ i, 0 ≤ e i)
    (hg : ∀ i, ContinuousOn (g i) (closedBall 0 (1/8)))
    (hq : ∀ i, ContinuousOn (q i) (closedBall 0 (1/8)))
    (hdg : ∀ i, ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 (g i) x)
    (hdq : ∀ i, ∀ x ∈ ball 0 (1/8), ContDiffAt ℝ 2 (q i) x)
    (hLg : ∀ i, ∀ x ∈ ball 0 (1/8), Laplacian.laplacian (g i) x =
      pilotRetainedAngularEigenvalue i * g i x)
    (hLq : ∀ i, ∀ x ∈ ball 0 (1/8), Laplacian.laplacian (q i) x =
      pilotRetainedAngularEigenvalue i * q i x)
    (hb : ∀ i, ∀ x ∈ sphere 0 (1/8), |g i x - q i x| ≤ e i)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - pilotRetainedAngularSum g Y z| ≤ pilotAngularTailBudget 1500000000)
    (hDisk : ∀ z ∈ pilotProperPatchDiskFace,
      1 / 64 ≤ pilotRetainedAngularSum q Y z - pilotRetainedAngularError e Y z)
    (hAngular : ∀ z ∈ pilotProperPatchAngularFace,
      1 / 128 ≤ pilotRetainedAngularSum q Y z - pilotRetainedAngularError e Y z) :
    (∀ z ∈ closure pilotProperPatch, 1 / 256 < f z) ∧
      ∀ z ∈ pilotProperPatchCorner, 1 / 256 < f z := by
  have hClosure (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) : 1 / 256 < f z := by
    have h := pilotProperPatch_lowerBound_of_rim_modes hc hd hL he hg hq hdg hdq hLg hLq hb
      (le_refl (1500000000 : ℝ)) hTail hDisk hAngular z hz
    have hmargin : min (1/64 : ℝ) (1/128) - 1/256 = 1/256 := by norm_num [min_def]
    simpa only [hmargin] using h
  refine ⟨hClosure, fun z hz => hClosure z (frontier_subset_closure ?_)⟩
  rw [pilotProperPatch_frontier]
  exact Or.inl hz.1

#check @poleOpen_simplyConnected_of_homotopySphere
#check @isZero_punctured_deRham_one_of_homotopySphere
#check @isZero_deRham_one_iff_function_primitives
#check @MarkedFiniteAtlasNorms.inverse_of_homotopySphere_on_normal_end
#check @pilotHelmholtz_rimError
#check @pilotRimError_of_net
#check @pilotRetainedAngularSum_rimError
#check @pilotRetainedAngularDegreeSum_abs_lt
#check @pilotProperPatch_lowerBound_of_rim_modes
#check @pilotAngularTailBudget_lt
#check @SmoothPoincare.OrientedHomotopyFourSphere.homotopySphere
#print axioms poleOpen_simplyConnected_of_homotopySphere
#print axioms isZero_punctured_deRham_one_of_homotopySphere
#print axioms isZero_deRham_one_iff_function_primitives
#print axioms MarkedFiniteAtlasNorms.inverse_of_homotopySphere_on_normal_end
#print axioms pilotHelmholtz_rimError
#print axioms pilotRimError_of_net
#print axioms pilotRetainedAngularSum_rimError
#print axioms pilotRetainedAngularDegreeSum_abs_lt
#print axioms pilotProperPatch_lowerBound_of_rim_modes
#print axioms pilotAngularTailBudget_lt
#print axioms scalar_primitive_on_original_puncture
#print axioms original_inverse_at_neg_one
#print axioms first_edition_puncture_deRham_one
#print axioms target_and_adjoint_at_neg_one
#print axioms degree_one_center_error
#print axioms rim_error_from_measured_net
#print axioms degree_one_array_energy
#print axioms corner_budget
#print axioms same_trace_on_closure_and_corner

end SmoothPoincare.MasterTwo.PunctureRetainedAngularReplay
