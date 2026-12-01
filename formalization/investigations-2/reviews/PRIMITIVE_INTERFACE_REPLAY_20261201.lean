import SmoothPoincare

/-! Independent applications for Edward B. Baker III with OpenAI Codex,
1 December 2026 (America/New_York). Baseline 6945e9e9 and the prior
relative-boundary working tree. Exact serving settings unavailable. -/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits DifferentialGeometry
open Filter InnerProductSpace MeasureTheory Metric Set
open scoped BigOperators ContDiff ContinuousMap InnerProductSpace Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo.PrimitiveInterfaceReplay

universe u

local notation "I₄" => (𝓡 4)

/-- Zero periods on the actual first-edition carrier yield a global smooth
primitive for the supplied two-form. -/
theorem first_edition_exact_of_zero_periods (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (b : DifferentialForm I₄ M.Carrier 2) (hb : b.exteriorDerivative = 0)
    (hperiod : (smoothRealSingularChains I₄ M.Carrier).iCycles 2 ≫
      integrateSmoothRealSingularChains b = 0) :
    ∃ a : DifferentialForm I₄ M.Carrier 1, a.exteriorDerivative = b :=
  exists_smoothPrimitive_of_zero_periods b hb hperiod

/-- Use the given compact carrier's topological homotopy equivalence to
discharge its degree-two smooth de Rham obstruction. -/
theorem first_edition_compact_deRham_two_vanishes
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u}) :
    IsZero (DifferentialForm.deRhamCohomology (IM := I₄) (M := M.Carrier) 2) := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  exact isZero_compact_deRham_two_of_sphereType I₄ M.Carrier sphereType

/-- The additive primitive has the same action on arbitrary real coefficients
of an actual smooth edge, including a negative nonintegral coefficient. -/
theorem first_edition_cochain_on_negative_fraction
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (b : DifferentialForm I₄ M.Carrier 2)
    (hperiod : (smoothRealSingularChains I₄ M.Carrier).iCycles 2 ≫
      integrateSmoothRealSingularChains b = 0) :
    let K := smoothRealSingularChains I₄ M.Carrier
    let S : SSet := smoothSingularSubcomplex I₄ M.Carrier
    ∃ c : K.X 1 ⟶ compactPeriodRealCoefficients.{u},
      K.d 2 1 ≫ c = integrateSmoothRealSingularChains b ∧
      ∀ σ : S _⦋1⦌,
        (c (S.ιChainComplex (R := compactPeriodRealCoefficients.{u}) σ
          (ULift.up ((-3 : ℝ) / 2)))).down =
          ((-3 : ℝ) / 2) * (c (S.ιChainComplex (R := compactPeriodRealCoefficients.{u}) σ 1)).down := by
  obtain ⟨c, hc, hlin⟩ := exists_smoothPeriodCochainPrimitive_linear_coefficients b hperiod
  refine ⟨c, hc, fun σ => ?_⟩
  rw [hlin σ (ULift.up ((-3 : ℝ) / 2))]
  change _ * ((-3 : ℝ) / 2) = _
  exact mul_comm _ _

/-- Equality on actual smooth singular triangles recovers every tangent
evaluation of a two-form on the same marked manifold. -/
theorem first_edition_triangle_integrals_determine_tangent_values
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (b₁ b₂ : DifferentialForm I₄ M.Carrier 2)
    (htri : ∀ σ : (smoothSingularSubcomplex I₄ M.Carrier : SSet) _⦋2⦌,
      smoothSingularSimplexIntegral b₁ σ = smoothSingularSimplexIntegral b₂ σ)
    (x : M.Carrier) (v : Fin 2 → TangentSpace I₄ x) : b₁ x v = b₂ x v := by
  rw [differentialForm_two_eq_of_triangle_integrals b₁ b₂ htri]

section RoundSphere

open FirstOrderTwistor DifferentialGeometry.Topology.Manifold

local instance : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 5)) = 4 + 1) := ⟨by simp⟩

/-- Test the first-edition unit sphere itself, with its actual sphere
manifold structure and the original smooth period pairing. -/
theorem roundSphere_exact_of_zero_periods
    (b : DifferentialForm I₄ StandardFourSphere 2) (hb : b.exteriorDerivative = 0) :
    (∃ a : DifferentialForm I₄ StandardFourSphere 1, a.exteriorDerivative = b) ↔
      (smoothRealSingularChains I₄ StandardFourSphere).iCycles 2 ≫
        integrateSmoothRealSingularChains b = 0 :=
  smooth_exact_iff_zero_periods b hb

end RoundSphere

section OriginalMarkedInverse

variable (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
  {p : M.Carrier} [T2Space (TangentBundle I₄ M.Carrier)] [SigmaCompactSpace (poleOpen p)]
  [NoncompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I₄ M.Carrier}
  {C : SmoothPoleChart I₄ M.Carrier p}
  {ν : DifferentialForm I₄ M.Carrier (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I₄ g ν p s} {e : MarkedEndRadius I₄ C}
  {A : MarkedCartesianAtlas C e g}

/-- At weight minus one the original completed operator is uniquely
solvable with analytic inputs on the chosen weight and closed segment. -/
theorem first_edition_inverse_at_neg_one_from_analytic_inputs (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (primal : (∀ σ ∈ uIcc (3/2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3/2) : ℝ))
    (adjoint : (∀ σ ∈ uIcc (3/2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3/2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hFrame : (poleFrameBasis F).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p)
    (target : PoleGaugeL2Completion I₄ d e (-1)) :
    ∃! a : PoleGaugeSobolevCompletion I₄ e g (-1), markedGaugeRealization d e (-1) a = target := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hpos := (d.poleTopOrientation_eq_iff M.orientation F hFrame).mp hVolume
  obtain ⟨E, hE⟩ := N.inverse_of_fredholm_persistence_on_normal_end (-1)
    (by norm_num) (by norm_num) fredholm (by simpa only [neg_neg] using primal)
    (by simpa only [neg_neg] using adjoint) F hn ho hpos sphereType
  have hRealization (a : PoleGaugeSobolevCompletion I₄ e g (-1)) :
      markedGaugeRealization d e (-1) a = E a := by
    exact congrArg (fun T : PoleGaugeSobolevCompletion I₄ e g (-1) →L[ℝ]
      PoleGaugeL2Completion I₄ d e (-1) => T a) hE.symm
  refine ⟨E.symm target, (hRealization _).trans (E.apply_symm_apply target), ?_⟩
  intro a ha
  exact E.injective ((hRealization a).symm.trans (ha.trans (E.apply_symm_apply target).symm))

end OriginalMarkedInverse

/-- The angular formula uses the original compact Hodge scale and the
first-edition carrier's orientation at the marked pole. -/
theorem first_edition_pole_angular_coefficient
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u}) {p : M.Carrier}
    {g : SmoothRiemannianMetric I₄ M.Carrier}
    {ν : DifferentialForm I₄ M.Carrier (Module.finrank ℝ PoleCovector)}
    {s : PoleFibreScale} (d : RiemannianHodgeContract I₄ g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hFrame : (poleFrameBasis F).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p)
    (u w : PoleTwoForm) (hu : (d.scale p).formStar u = -u) (hw : (d.scale p).formStar w = -w) :
    (∫ n : Metric.sphere (0 : PoleModel) 1,
      (∑ j, u ![F n, F (weightedCartesianTangentBasis j)] *
        w ![F n, F (weightedCartesianTangentBasis j)]) / 2 ∂firstCapPoleAngularMeasure) =
      Real.pi ^ 2 / 2 * (d.scale p).formMetric u w :=
  firstCapPoleAngularCoefficient_on_marked_frame d F ho
    ((d.poleTopOrientation_eq_iff M.orientation F hFrame).mp hVolume) u w hu hw

section SignedInterface

variable {HPlus HMinus : Type*} [NormedAddCommGroup HPlus] [InnerProductSpace ℝ HPlus]
  [NormedAddCommGroup HMinus] [InnerProductSpace ℝ HMinus]

/-- The same retained kernel on both B08 faces reads a signed pairing of
the original source. The radius for one compact trial vanishes when its
positive derivative agrees with that kernel. -/
theorem interface_source_pairing_and_exact_trial (T : HPlus ≃ₗᵢ[ℝ] HMinus)
    (R : HPlus) (r : HMinus) (hResidual : T R = -r)
    (kernel : PilotProductChart → HPlus) (positiveTrial : PilotProductChart → HPlus)
    (hTrial : ∀ z ∈ pilotProperPatchCorner, positiveTrial z = kernel z) :
    (∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      ⟪kernel z, R⟫_ℝ = -⟪T (kernel z), r⟫_ℝ) ∧
    (∀ z ∈ pilotProperPatchCorner,
      ⟪kernel z, R⟫_ℝ = -⟪T (positiveTrial z), r⟫_ℝ) := by
  constructor
  · intro z _
    exact (firstCapChiralTransfer_observation T hResidual (kernel z) (positiveTrial z)).1
  · intro z hz
    obtain ⟨_, h⟩ := firstCapChiralTransfer_observation T hResidual (kernel z) (positiveTrial z)
    rw [hTrial z hz]
    rw [hTrial z hz, sub_self, norm_zero, mul_zero, abs_nonpos_iff] at h
    exact sub_eq_zero.mp h

/-- Each face and their common corner retains a positive complementary
radius after the two physical support orthogonalities have been applied. -/
theorem interface_separated_intervals_at_both_faces
    (w : PilotProductChart → HMinus) (r cap exterior : HMinus)
    (hSeparated : ⟪cap, exterior⟫_ℝ = 0)
    (hKernel : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, ⟪w z, exterior⟫_ℝ = 0)
    (hResidual : ⟪cap, r⟫_ℝ = 0)
    (hW : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      w z - ⟪w z, cap⟫_ℝ • cap ≠ 0)
    (hR : r - ⟪exterior, r⟫_ℝ • exterior ≠ 0) :
    ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      let radius := ‖w z - ⟪w z, cap⟫_ℝ • cap‖ * ‖r - ⟪exterior, r⟫_ℝ • exterior‖
      |(-⟪w z, r⟫_ℝ)| ≤ radius ∧ 0 < radius := by
  intro z hz
  exact firstCapChiralTransfer_separatedRadius (w z) r cap exterior hSeparated
    (hKernel z hz) hResidual (hW z hz) hR

/-- Unequal face margins and mesh sizes give a single strict corner
bound after one discarded-mode charge in this supplied net control. -/
theorem interface_two_face_budget_at_corner
    {f retained : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure pilotProperPatch))
    (hd : ∀ z ∈ pilotProperPatch, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ pilotProperPatch, pilotProductLaplacian f z = 0)
    {E : ℝ} (hE : E ≤ 1500000000)
    (hTail : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |f z - retained z| ≤ pilotAngularTailBudget E)
    {disk : Finset pilotProperPatchDiskFace} {angular : Finset pilotProperPatchAngularFace}
    {diskSample : pilotProperPatchDiskFace → ℝ} {angularSample : pilotProperPatchAngularFace → ℝ}
    (diskCover : ∀ x ∈ pilotProperPatchDiskFace, ∃ y ∈ disk, dist x y ≤ 1/32)
    (angularCover : ∀ x ∈ pilotProperPatchAngularFace, ∃ y ∈ angular, dist x y ≤ 1/16)
    (diskFloor : ∀ y ∈ disk, 1/2 ≤ diskSample y)
    (angularFloor : ∀ y ∈ angular, 3/4 ≤ angularSample y)
    (diskError : ∀ y ∈ disk, diskSample y - 1/8 ≤ retained y)
    (angularError : ∀ y ∈ angular, angularSample y - 1/8 ≤ retained y)
    (diskModulus : ∀ x ∈ pilotProperPatchDiskFace, ∀ y ∈ disk, retained y - retained x ≤ dist x y)
    (angularModulus : ∀ x ∈ pilotProperPatchAngularFace, ∀ y ∈ angular,
      retained y - retained x ≤ dist x y)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchCorner) : 87/256 < f z := by
  have hfrontier : z ∈ frontier pilotProperPatch := pilotProperPatch_frontier ▸ Or.inl hz.1
  have h := firstCapChiralTransfer_faceNetLowerBound hc hd hL hE hTail
    (LDisk := 1) (LAngular := 1) (by norm_num) (by norm_num)
    diskCover angularCover diskFloor angularFloor diskError angularError
    (by simpa only [one_mul] using diskModulus) (by simpa only [one_mul] using angularModulus)
    z (frontier_subset_closure hfrontier)
  norm_num at h ⊢
  exact h

/-- The source tail estimate is uniform for every radius at least 64 and
every one of the original kernels of norm below 40. -/
theorem interface_source_tail_rational_control {T K π rootTwo : ℝ}
    (hT : 64 ≤ T) (hK : K < 40) (hK0 : 0 ≤ K)
    (hπ : π < 22 / 7) (hrootTwo : 7 / 5 < rootTwo) :
    7 * π * K / (100 * rootTwo * T ^ 2) < 1 / 640 := by
  have hT2 : (4096 : ℝ) ≤ T ^ 2 := by nlinarith
  have hDenom : 0 < 100 * rootTwo * T ^ 2 := by positivity
  apply (div_lt_iff₀ hDenom).2
  have hNum : 7 * π * K < 880 := by
    calc
      7 * π * K ≤ (22 : ℝ) * K := by
        apply mul_le_mul_of_nonneg_right _ hK0
        linarith
      _ < 880 := by linarith
  have hMin : (100 : ℝ) * (7/5) * 4096 ≤ 100 * rootTwo * T ^ 2 := by
    apply mul_le_mul
    · linarith
    · exact hT2
    · norm_num
    · linarith
  linarith

end SignedInterface

/-- Opposite unnormalized negative-chiral pole coefficients give the
negative signed angular coefficient in the original four-model. -/
theorem inner_boundary_angular_coefficient_for_opposite_chirals :
    let u : Fin 6 → ℝ := ![1, 0, 0, 0, 0, -1]
    let w : Fin 6 → ℝ := ![-1, 0, 0, 0, 0, 1]
    (∫ n : Metric.sphere (0 : PoleModel) 1,
      (firstCapPoleContraction u (fun i => (n : PoleModel) i) ⬝ᵥ
        firstCapPoleContraction w (fun i => (n : PoleModel) i)) / 2
      ∂firstCapPoleAngularMeasure) = -(Real.pi ^ 2) := by
  dsimp only
  rw [firstCapPoleAngularCoefficient]
  · norm_num [dotProduct, Fin.sum_univ_succ]
  · funext j
    fin_cases j <;> simp [flatCoordinateStar]
  · funext j
    fin_cases j <;> simp [flatCoordinateStar]

#print axioms first_edition_exact_of_zero_periods
#print axioms first_edition_compact_deRham_two_vanishes
#print axioms first_edition_cochain_on_negative_fraction
#print axioms first_edition_triangle_integrals_determine_tangent_values
#print axioms roundSphere_exact_of_zero_periods
#print axioms first_edition_inverse_at_neg_one_from_analytic_inputs
#print axioms first_edition_pole_angular_coefficient
#print axioms interface_source_pairing_and_exact_trial
#print axioms interface_separated_intervals_at_both_faces
#print axioms interface_two_face_budget_at_corner
#print axioms interface_source_tail_rational_control
#print axioms inner_boundary_angular_coefficient_for_opposite_chirals

end SmoothPoincare.MasterTwo.PrimitiveInterfaceReplay
