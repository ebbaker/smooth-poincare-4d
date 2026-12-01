import SmoothPoincare

/-! Independent bounded E applications for Edward B. Baker III with OpenAI Codex
assistance, 1 December 2026, America/New_York. Starting checkout `6945e9e9`.
Lead selection GPT-6.2 Astra/ultra, requested E routing GPT-6.2 Sol/ultra.
Actual serving variant and effort unavailable. -/

noncomputable section

open AlgebraicTopology Bundle CategoryTheory DifferentialGeometry
open CategoryTheory.Limits DifferentialGeometry.Topology.SingularPair
open Filter InnerProductSpace MeasureTheory Metric Set
open scoped ContDiff ContinuousMap InnerProductSpace Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo.SimplexLocalizedReplay

universe u

/-- The actual singular faces of a smooth triangle in the first edition's
carrier omit its vertices in their prescribed order. -/
theorem first_edition_triangle_faces (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (σ : (smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}) _⦋2⦌)
    {t : Fin 1 → ℝ} (ht : t ∈ reducedBarycentricSimplex 1) :
    smoothSingularSimplexParam ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ 0 σ) t =
        smoothSingularSimplexParam σ ![1 - t 0, t 0] ∧
    smoothSingularSimplexParam ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ 1 σ) t =
        smoothSingularSimplexParam σ ![0, t 0] ∧
    smoothSingularSimplexParam ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ 2 σ) t =
        smoothSingularSimplexParam σ ![t 0, 0] := by
  exact ⟨(smoothSingularSimplexParam_face (0 : Fin 3) σ ht).trans
      (congrArg _ (reducedSimplexFace_triangle_zero t)),
    (smoothSingularSimplexParam_face (1 : Fin 3) σ ht).trans
      (congrArg _ (reducedSimplexFace_triangle_one t)),
    (smoothSingularSimplexParam_face (2 : Fin 3) σ ht).trans
      (congrArg _ (reducedSimplexFace_triangle_two t))⟩

/-- The face opposite the origin in an actual smooth tetrahedron takes the
omitted barycentric weight as its first coordinate. The other faces insert
zero at their corresponding coordinate, preserving the input order. -/
theorem first_edition_tetrahedron_faces (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (σ : (smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}) _⦋3⦌)
    {t : Fin 2 → ℝ} (ht : t ∈ reducedBarycentricSimplex 2) :
    smoothSingularSimplexParam ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ 0 σ) t =
        smoothSingularSimplexParam σ ![1 - t 0 - t 1, t 0, t 1] ∧
    smoothSingularSimplexParam ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ 1 σ) t =
        smoothSingularSimplexParam σ ![0, t 0, t 1] ∧
    smoothSingularSimplexParam ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ 2 σ) t =
        smoothSingularSimplexParam σ ![t 0, 0, t 1] ∧
    smoothSingularSimplexParam ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ 3 σ) t =
        smoothSingularSimplexParam σ ![t 0, t 1, 0] := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [smoothSingularSimplexParam_face (0 : Fin 4) σ ht, reducedSimplexFace_tetrahedron_zero]
    congr 1
    ext j
    fin_cases j <;> simp [sub_sub]
  · rw [smoothSingularSimplexParam_face (1 : Fin 4) σ ht, reducedSimplexFace_tetrahedron_one]
  · rw [smoothSingularSimplexParam_face (2 : Fin 4) σ ht, reducedSimplexFace_tetrahedron_two]
  · rw [smoothSingularSimplexParam_face (3 : Fin 4) σ ht, reducedSimplexFace_tetrahedron_three]

/-- Read the two signed simplicial Stokes identities on the same original
closed smooth carrier, with every face term explicit. -/
theorem first_edition_signed_simplex_boundaries (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (a : DifferentialForm (𝓡 4) M.Carrier 1) (b : DifferentialForm (𝓡 4) M.Carrier 2)
    (σ : (smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}) _⦋2⦌)
    (τ : (smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}) _⦋3⦌) :
    let triangleFace (i : Fin 3) := smoothSingularSimplexIntegral a
      ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ i σ)
    let tetrahedronFace (i : Fin 4) := smoothSingularSimplexIntegral b
      ((smoothSingularSubcomplex (𝓡 4) M.Carrier : SSet.{u}).δ i τ)
    smoothSingularSimplexIntegral a.exteriorDerivative σ =
      triangleFace 0 - triangleFace 1 + triangleFace 2 ∧
    smoothSingularSimplexIntegral b.exteriorDerivative τ =
      tetrahedronFace 0 - tetrahedronFace 1 + tetrahedronFace 2 - tetrahedronFace 3 := by
  dsimp only
  constructor
  · have h := smoothSingularSimplexIntegral_stokes_one a σ
    norm_num [Fin.sum_univ_three] at h
    linarith only [h]
  · have h := smoothSingularSimplexIntegral_stokes_two b τ
    norm_num [Fin.sum_univ_four] at h
    linarith only [h]

section OriginalCarrier

variable (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})

local notation "I" => (𝓡 4)

/-- Supply precisely the smooth-singular comparison inputs on the first
edition carrier. Stokes for these actual simplices enters through the new
period constructor. -/
theorem first_edition_closed_form_primitive
    (hinj : Mono (HomologicalComplex.homologyMap (smoothRealSingularInclusion I M.Carrier) 2))
    (hdetect : ∀ (b : DifferentialForm I M.Carrier 2), b.exteriorDerivative = 0 →
      (smoothRealSingularChains I M.Carrier).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I M.Carrier 1, a.exteriorDerivative = b)
    (b : DifferentialForm I M.Carrier 2) (hb : b.exteriorDerivative = 0) :
    ∃ a : DifferentialForm I M.Carrier 1, a.exteriorDerivative = b := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  let P : CompactDegreeTwoPeriodData I M.Carrier := compactDegreeTwoPeriodData_of_smoothComparison hinj hdetect
  obtain ⟨φ, hφ⟩ := P.exists_singularHomologyPeriod b hb
  have hzero := (isZero_compact_singularHomology_two sphereType compactPeriodRealCoefficients).eq_zero_of_src φ
  apply (P.exact_iff_homologyPeriod_eq_zero b hb).mpr
  rw [← hφ, hzero]
  exact comp_zero

variable {p : M.Carrier} [T2Space (TangentBundle I M.Carrier)] [SigmaCompactSpace (poleOpen p)]
  [NoncompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I M.Carrier} {C : SmoothPoleChart I M.Carrier p}
  {ν : DifferentialForm I M.Carrier (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

set_option maxHeartbeats 800000 in
/-- At weight −1 use the very same first-edition carrier, positive normal
frame and original marked realization. The two analytic premises remain
independent of the two compact smooth period comparisons. -/
theorem first_edition_original_inverse_at_neg_one (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3 / 2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hFrame : (poleFrameBasis F).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p)
    (hinj : Mono (HomologicalComplex.homologyMap (smoothRealSingularInclusion I M.Carrier) 2))
    (hdetect : ∀ (b : DifferentialForm I M.Carrier 2), b.exteriorDerivative = 0 →
      (smoothRealSingularChains I M.Carrier).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I M.Carrier 1, a.exteriorDerivative = b)
    (target : PoleGaugeL2Completion I d e (-1)) :
    ∃! a : PoleGaugeSobolevCompletion I e g (-1), markedGaugeRealization d e (-1) a = target := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hpos := (d.poleTopOrientation_eq_iff M.orientation F hFrame).mp hVolume
  have hseg : (∀ σ ∈ uIcc (3 / 2 : ℝ) (-(-1)), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3 / 2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3 / 2) : ℝ) := by
    simpa only [neg_neg] using stability
  obtain ⟨E, hE⟩ := N.inverse_of_smooth_period_detection_on_normal_end (-1)
    (by norm_num) (by norm_num) fredholm hseg F hn ho hpos sphereType hinj hdetect
  have hRealization (a : PoleGaugeSobolevCompletion I e g (-1)) :
      markedGaugeRealization d e (-1) a = E a := by
    exact congrArg (fun T : PoleGaugeSobolevCompletion I e g (-1) →L[ℝ]
      PoleGaugeL2Completion I d e (-1) => T a) hE.symm
  refine ⟨E.symm target, (hRealization _).trans (E.apply_symm_apply target), ?_⟩
  intro a ha
  exact E.injective ((hRealization a).symm.trans (ha.trans (E.apply_symm_apply target).symm))

end OriginalCarrier

section PhysicalObservation

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {chart : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s)
  (e : MarkedEndRadius I chart) [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

set_option backward.isDefEq.respectTransparency false in
/-- For the original whole-puncture correction `b₀`, the B08 cap test
direction pairs to zero by supported physical Stokes. The measured support
is where the original trial derivative vanishes. -/
theorem b08_original_correction_orthogonal_cap (A b₀ C : DifferentialForm I (poleOpen p) 1)
    (hC : HasCompactSupport (fun x : poleOpen p =>
      (show PoleModel [⋀^Fin 1]→L[ℝ] ℝ from C x)))
    (hCd : HasCompactSupport (fun x : poleOpen p =>
      (show PoleModel [⋀^Fin 2]→L[ℝ] ℝ from C.exteriorDerivative x)))
    (hNegative : ∀ x, poleResidualNegativePart d e b₀.exteriorDerivative x =
      -poleResidualNegativePart d e A.exteriorDerivative x)
    (hCap : ∀ x, C.exteriorDerivative x = 0 ∨ A.exteriorDerivative x = 0) :
    (∫ x, ((d.scale x.val).conformal (e.logFactor x)).formMetric
      (poleResidualPositivePart d e C.exteriorDerivative x)
      (poleResidualPositivePart d e b₀.exteriorDerivative x) ∂poleGaugeVolume I e g) = 0 := by
  rw [firstCapCompactChiralPairings_eq d e C b₀ hC hCd]
  have hproj (B : DifferentialForm I (poleOpen p) 1) (x : poleOpen p)
      (hB : B.exteriorDerivative x = 0) : poleResidualNegativePart d e B.exteriorDerivative x = 0 := by
    let b : PoleModel [⋀^Fin 2]→L[ℝ] ℝ := B.exteriorDerivative x
    have hz : b = 0 := hB
    change (2 : ℝ)⁻¹ • (b + (-1 : ℝ) •
      ((d.scale x.val).conformal (e.logFactor x)).formStar b) = 0
    simp [hz]
  have hzero (x : poleOpen p) : ((d.scale x.val).conformal (e.logFactor x)).formMetric
      (poleResidualNegativePart d e C.exteriorDerivative x)
      (poleResidualNegativePart d e b₀.exteriorDerivative x) = 0 := by
    rcases hCap x with h | h
    · simp [hproj C x h]
    · simp [hNegative x, hproj A x h]
  simp_rw [hzero, integral_zero]

end PhysicalObservation

section Localized

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Use the same original residual and its cap-only dual trial for all
points of the two B08 faces. The new radius is strictly smaller and remains
positive under the original energy floor. -/
theorem b08_localized_retained_on_two_faces (v R : V) (K : PilotProductChart → V)
    (F : PilotProductChart → ℝ) (hv : ‖v‖ = 1) (hOrth : ⟪v, R⟫_ℝ = 0)
    {N : ℝ} (hN : 0 < N) (hNorm : N < 5000) (hResidual : 191 < ‖R‖ ^ 2)
    (hKernel : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, ‖K z‖ ≤ 40)
    (hMode : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, F z = ⟪K z, R⟫_ℝ)
    (hTrial : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      ⟪v, K z⟫_ℝ = pilotProperPatchTrial z / N) :
    let radius := (40 - 1/10000000000) * ‖R‖
    0 < radius ∧ radius < 40 * ‖R‖ ∧
    (∀ z ∈ pilotProperPatchDiskFace, -radius ≤ F z ∧ F z ≤ radius) ∧
    (∀ z ∈ pilotProperPatchAngularFace, -radius ≤ F z ∧ F z ≤ radius) ∧
    (∀ z ∈ pilotProperPatchCorner, -radius ≤ F z ∧ F z ≤ radius) := by
  dsimp only
  have hPositive : 0 < ‖R‖ := by
    by_contra! h
    have hn : ‖R‖ = 0 := le_antisymm h (norm_nonneg _)
    norm_num [hn] at hResidual
  have hpoint : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      -((40 - 1/10000000000) * ‖R‖) ≤ F z ∧ F z ≤ (40 - 1/10000000000) * ‖R‖ :=
    fun _ hz => abs_le.mp (firstCapB08_localized_retainedBound v R K F hv hOrth hN hNorm
      hKernel hMode hTrial hz)
  exact ⟨mul_pos (by norm_num) hPositive,
    mul_lt_mul_of_pos_right (by norm_num) hPositive,
    fun z hz => hpoint z (Or.inl hz), fun z hz => hpoint z (Or.inr hz),
    fun z hz => hpoint z (Or.inl hz.1)⟩

/-- The signed centre cancels on both B08 faces for either sign and every
size of the added multiple of the same compact test potential. -/
theorem b08_cap_trial_centres_cancel (centre : PilotProductChart → ℝ)
    {t N E Etrial p : ℝ} (hN : 0 < N) (hPair : p = -t * N ^ 2)
    (hEnergy : Etrial ^ 2 = E ^ 2 + t ^ 2 * N ^ 2)
    (hCentre : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      centre z = t * pilotProperPatchTrial z)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace) :
    centre z + p * pilotProperPatchTrial z / N ^ 2 = 0 ∧
      Etrial ^ 2 - p ^ 2 / N ^ 2 = E ^ 2 :=
  firstCapCompactTrial_projectedCancellation hN hPair (hCentre z hz) hEnergy

/-- Two independent sample nets with different scales still give one strict
floor on the closed B08 patch. This fixture supplies the trial observations. -/
theorem asymmetric_face_nets {f low centre : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - low z| ≤ pilotAngularTailBudget 1500000000)
    (hError : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |low z - centre z| ≤ 1/128)
    (diskNet : Finset pilotProperPatchDiskFace) (angularNet : Finset pilotProperPatchAngularFace)
    (disk : pilotProperPatchDiskFace → ℝ) (angular : pilotProperPatchAngularFace → ℝ)
    (hDiskCover : ∀ x ∈ pilotProperPatchDiskFace, ∃ y ∈ diskNet, dist x (y : PilotProductChart) ≤ 1/128)
    (hAngularCover : ∀ x ∈ pilotProperPatchAngularFace, ∃ y ∈ angularNet,
      dist x (y : PilotProductChart) ≤ 1/256)
    (hDisk : ∀ y ∈ diskNet, 5/64 ≤ disk y) (hAngular : ∀ y ∈ angularNet, 1/16 ≤ angular y)
    (hDiskQuad : ∀ y ∈ diskNet, disk y - 1/128 ≤ centre y)
    (hAngularQuad : ∀ y ∈ angularNet, angular y - 1/256 ≤ centre y)
    (hDiskMod : ∀ x ∈ pilotProperPatchDiskFace, ∀ y ∈ diskNet,
      centre y - centre x ≤ 2 * dist x (y : PilotProductChart))
    (hAngularMod : ∀ x ∈ pilotProperPatchAngularFace, ∀ y ∈ angularNet,
      centre y - centre x ≤ 3 * dist x (y : PilotProductChart))
    (z : PilotProductChart) (hz : z ∈ closure pilotProperPatch) : 9/256 < f z := by
  have h := firstCapLocalizedObservation_faceNetLowerBound hc hd hL (le_refl _) hTail hError
    (by norm_num : 0 ≤ (2 : ℝ)) (by norm_num : 0 ≤ (3 : ℝ)) hDiskCover hAngularCover
    hDisk hAngular hDiskQuad hAngularQuad hDiskMod hAngularMod z hz
  norm_num [min_def] at h ⊢
  linarith only [h]

end Localized

#check @smoothSingularSimplexParam_exists_extension
#check @smoothSingularSimplexParam_face
#check @reducedSimplexFace_triangle_zero
#check @reducedSimplexFace_triangle_one
#check @reducedSimplexFace_triangle_two
#check @reducedSimplexFace_tetrahedron_zero
#check @reducedSimplexFace_tetrahedron_one
#check @reducedSimplexFace_tetrahedron_two
#check @reducedSimplexFace_tetrahedron_three
#check @smoothSingularSimplexIntegral_stokes_one
#check @smoothSingularSimplexIntegral_stokes_two
#check @integrateSmoothRealSingularChains_stokes_one
#check @integrateSmoothRealSingularChains_stokes_two
#check @compactDegreeTwoPeriodData_of_smoothComparison
#check @MarkedFiniteAtlasNorms.inverse_of_smooth_period_detection_on_normal_end
#check @firstCapCompactChiralPairings_eq
#check @firstCapProjectedObservation_absBound
#check @firstCapOrthogonalObservation_uniformBound
#check @firstCapCompactTrial_projectedCancellation
#check @firstCapB08_localized_retainedBound
#check @firstCapLocalizedObservation_faceNetLowerBound
#print axioms smoothSingularSimplexParam_exists_extension
#print axioms smoothSingularSimplexParam_face
#print axioms reducedSimplexFace_triangle_zero
#print axioms reducedSimplexFace_triangle_one
#print axioms reducedSimplexFace_triangle_two
#print axioms reducedSimplexFace_tetrahedron_zero
#print axioms reducedSimplexFace_tetrahedron_one
#print axioms reducedSimplexFace_tetrahedron_two
#print axioms reducedSimplexFace_tetrahedron_three
#print axioms smoothSingularSimplexIntegral_stokes_one
#print axioms smoothSingularSimplexIntegral_stokes_two
#print axioms integrateSmoothRealSingularChains_stokes_one
#print axioms integrateSmoothRealSingularChains_stokes_two
#print axioms compactDegreeTwoPeriodData_of_smoothComparison
#print axioms MarkedFiniteAtlasNorms.inverse_of_smooth_period_detection_on_normal_end
#print axioms firstCapCompactChiralPairings_eq
#print axioms firstCapProjectedObservation_absBound
#print axioms firstCapOrthogonalObservation_uniformBound
#print axioms firstCapCompactTrial_projectedCancellation
#print axioms firstCapB08_localized_retainedBound
#print axioms firstCapLocalizedObservation_faceNetLowerBound
#print axioms first_edition_triangle_faces
#print axioms first_edition_tetrahedron_faces
#print axioms first_edition_signed_simplex_boundaries
#print axioms first_edition_closed_form_primitive
#print axioms first_edition_original_inverse_at_neg_one
#print axioms b08_original_correction_orthogonal_cap
#print axioms b08_localized_retained_on_two_faces
#print axioms b08_cap_trial_centres_cancel
#print axioms asymmetric_face_nets

end SmoothPoincare.MasterTwo.SimplexLocalizedReplay
