import SmoothPoincare

/-! Independent applications for Edward B. Baker III, 1 December 2026,
with OpenAI Codex assistance. The bounded E replay starts at 726be8d23549.
Configured GPT-6.2 Sol/ultra. Independent serving telemetry is unavailable. -/

noncomputable section

open DifferentialGeometry Matrix MeasureTheory Set
open scoped ContDiff ENNReal InnerProductSpace Manifold

namespace SmoothPoincare.CylinderCoreCornerReplay

open MasterTwo

section FrozenCylinder

local notation "S³" => Metric.sphere (0 : PoleModel) 1

/-- The actual middle kernel has one finite constant at weights `-2` and
`-1` for all choices of the fixed link point. -/
theorem column_middle_at_neg_two_and_neg_one :
    let middleMass (δ : ℝ) (rightLink : S³) :=
      ∫⁻ leftLink : S³, ∫⁻ t in Icc (-Real.log 2) (Real.log 2),
        frozenCylinderSchurKernel δ leftLink rightLink t ∂volume
        ∂(volume : Measure PoleModel).toSphere
    ∃ C : ℝ≥0∞, C < ⊤ ∧ ∀ rightLink : S³,
      middleMass (-2) rightLink ≤ C ∧ middleMass (-1) rightLink ≤ C := by
  obtain ⟨C, hC, h⟩ := frozenCylinderSchur_middle
  exact ⟨C, hC, fun rightLink =>
    ⟨h (-2) (by norm_num) (by norm_num) rightLink,
     h (-1) (by norm_num) (by norm_num) rightLink⟩⟩

/-- Rows and columns of the full kernel share one finite bound, with the
translated logarithmic difference in the order used by the convolution. -/
theorem full_schur_at_neg_one :
    ∃ C : ℝ≥0∞, C < ⊤ ∧
      (∀ (u : ℝ) (leftLink : S³),
        (∫⁻ rightLink : S³, ∫⁻ v, frozenCylinderSchurKernel (-1) leftLink rightLink (u - v)
          ∂volume ∂(volume : Measure PoleModel).toSphere) ≤ C) ∧
      (∀ (v : ℝ) (rightLink : S³),
        (∫⁻ leftLink : S³, ∫⁻ u, frozenCylinderSchurKernel (-1) leftLink rightLink (u - v)
          ∂volume ∂(volume : Measure PoleModel).toSphere) ≤ C) :=
  frozenCylinderSchur_rows_cols (-1) (by norm_num) (by norm_num)

local notation "M₄" => Matrix (Fin 4) (Fin 4) ℝ
local notation "e₄" => fun j : Fin 4 => (EuclideanSpace.single j (1 : ℝ) : PoleModel)
local notation "A₄" => fun j : Fin 4 => flatWeightedSymbol (Pi.single j 1)

/-- The singular symbol has the stated operator-norm factor on a unit link. -/
theorem singular_product_at_unit (x : PoleModel) (hx : ‖x‖ = 1) :
    (signedFrozenKernel 0 x)ᵀ * signedFrozenKernel 0 x =
      ((2 * Real.pi ^ 2)⁻¹ ^ 2) • (1 : M₄) := by
  have hne : x ≠ 0 := by
    intro h
    simp [h] at hx
  simpa only [hx, one_pow, mul_one] using signedFrozenKernel_zero_transpose_mul x hne

/-- Both signed products have the same positive value at the origin of
the regularized kernel, including the noncommuting matrix order. -/
theorem regularized_products_at_origin :
    (∑ j, A₄ j * fderiv ℝ (signedFrozenKernel 1) 0 (e₄ j)) = (2 / Real.pi ^ 2) • (1 : M₄) ∧
    (∑ j, fderiv ℝ (signedFrozenKernel 1) 0 (e₄ j) * A₄ j) = (2 / Real.pi ^ 2) • (1 : M₄) := by
  simpa using signedFrozenKernel_differential_products 1 0 (by norm_num)

/-- A solution of the actual radius-scaled signed rows has a controlled
first jet through the designated compact annular cutoff. -/
theorem local_first_jet_of_signed_rows (u f : AnnularColumn) (D : ℝ)
    (hu : ContDiff ℝ ∞ u) (hf : ∀ x ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ f x)
    (heq : ∀ x ∈ rescaledAnnulus, ‖x‖ • flatWeightedD0 u x = f x)
    (hD : 0 ≤ D) (hχ : ∀ x, |markedAnnularCutoffs 2 x| ≤ 1)
    (hder : ∀ x, cartesianEnergy (fun j => fderiv ℝ (markedAnnularCutoffs 2) x (e₄ j)) ≤ D ^ 2) :
    annularSobolevNorm 1 univ (annularCut (markedAnnularCutoffs 2) u) ≤
      4 * annularSobolevNorm 0 rescaledAnnulus f +
        (2 * D + 2) * annularSobolevNorm 0 rescaledAnnulus u := by
  simpa only [mul_one] using frozenCylinderFirstJet u f hu hf heq 1 D zero_le_one hD hχ hder

/-- The normalized scalar density has total mass one and leaves mass
three quarters beyond the normalized radius one. -/
theorem normalized_radial_mass_and_tail :
    (2 * (∫ v : ℝ in Ioi 0, v / (1 + v) ^ 3)) = 1 ∧
    (2 * (∫ v : ℝ in Ioi 1, v / (1 + v) ^ 3)) = 3 / 4 := by
  refine ⟨frozenKernel_radialMass, ?_⟩
  have h := frozenKernel_radialTailMass 1 (by norm_num)
  norm_num at h ⊢
  exact h

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- At regularization one, both laws on a compact test act by convolution
with the same scalar Cartesian density. -/
theorem both_regularized_test_laws_at_one (u : AnnularColumn)
    (hu : ContDiff ℝ ∞ u) (hc : HasCompactSupport u) (x : PoleModel) :
    let pulse := ∫ y, (2 / (Real.pi ^ 2 * (‖x - y‖ ^ 2 + 1) ^ 3)) • u y
      ∂(volume : Measure PoleModel)
    (∫ y, (signedFrozenKernel 1 (x - y)).mulVec (flatWeightedD0 u y)
      ∂(volume : Measure PoleModel)) = pulse ∧
      flatWeightedD0 (signedFrozenConvolution 1 u) x = pulse := by
  dsimp only
  constructor
  · simpa only [one_pow, mul_one] using
      signedFrozenKernel_test_left 1 (by norm_num) u hu hc x
  · simpa only [one_pow, mul_one] using
      signedFrozenKernel_test_right 1 (by norm_num) u hu hc x

end FrozenCylinder

section CompactFourier

variable {ι : Type*}

local notation "C₂" => lp (fun _ : ι => ℂ) (2 : ℝ≥0∞)

/-- On the normalized order-one and order-zero coefficient spaces, the
direct and inverse maps act by the intended symbol at each frequency. -/
theorem normalized_coefficient_maps (m : ι → ℂ ≃L[ℂ] ℂ) (C K : ℝ)
    (hC : 0 ≤ C) (hK : 0 ≤ K)
    (hm : ∀ i, ‖(m i).toContinuousLinearMap‖ ≤ C)
    (hn : ∀ i, ‖(m i).symm.toContinuousLinearMap‖ ≤ K) :
    let E := compactCoreFrozenFourierEquiv m C K hC hK hm hn
    ∀ x y : C₂, ∀ i : ι,
      E x i = m i (x i) ∧ E.symm y i = (m i).symm (y i) := by
  intro E x y i
  exact ⟨rfl, rfl⟩

/-- The analytic compactness input is a finite-frequency tail condition on
the coefficient map. Its domain and target keep the same frequency set. -/
theorem compact_coefficient_load (m : ι → ℂ →L[ℂ] ℂ) (C : ℝ) (hC : 0 ≤ C)
    (hm : ∀ i, ‖m i‖ ≤ C)
    (hdecay : ∀ ε > 0, ∃ s : Finset ι, ∀ i ∉ s, ‖m i‖ ≤ ε) :
    IsCompactOperator (compactCoreFourierMultiplier m C hC hm : C₂ →L[ℂ] C₂) :=
  isCompactOperator_compactCoreFourierMultiplier m C hC hm hdecay

local notation "F₄" => lp (fun _ : Fin 4 → ℤ => EuclideanSpace ℂ (Fin 4)) (2 : ℝ≥0∞)

/-- The normalized torus inclusion acts by the reciprocal first-jet weight,
and the rank-four correction retains the original mean coefficient. -/
theorem compact_torus_data (x : F₄) (k : Fin 4 → ℤ) :
    IsCompactOperator compactCoreTorusInclusion ∧ IsCompactOperator compactCoreTorusMean ∧
      compactCoreTorusInclusion x k = (compactCoreTorusWeight k)⁻¹ • x k ∧
      compactCoreTorusMean x 0 = x 0 := by
  refine ⟨isCompactOperator_compactCoreTorusInclusion, isCompactOperator_compactCoreTorusMean,
    compactCoreTorusInclusion_apply x k, ?_⟩
  simp [compactCoreTorusMean]
  rfl

end CompactFourier

section MarkedPartitions

universe u

local notation "I₄" => (𝓡 4)

variable (M : OrientedHomotopyFourSphere.{u}) {p : M.Carrier}
    [SigmaCompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I₄ M.Carrier}
    {C : SmoothPoleChart I₄ M.Carrier p}
    {ν : DifferentialForm I₄ M.Carrier (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
    {d : RiemannianHodgeContract I₄ g ν p s} {e : MarkedEndRadius I₄ C}
    {A : MarkedCartesianAtlas C e g}

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "μ" => poleGaugeVolume I₄ e g

/-- Separate reconstruction identities on compact source and target tests
extend to both completions of the original marked operator. -/
theorem both_original_partitions_from_tests (N : MarkedFiniteAtlasNorms d A)
    (S : Fin 2 → (IntegratedTestCompletion (N.source (-1)).pairing μ →L[ℝ] ℂ) →L[ℂ]
      (IntegratedTestCompletion (N.source (-1)).pairing μ →L[ℝ] ℂ))
    (T : Fin 2 → (IntegratedTestCompletion (N.target (-1 + 1)).pairing μ →L[ℝ] ℂ) →L[ℂ]
      (IntegratedTestCompletion (N.target (-1 + 1)).pairing μ →L[ℝ] ℂ))
    (hS : ∀ ab, let x := complexSobolevTest (N.source (-1)).pairing μ ab
      S 0 x + S 1 x = x)
    (hT : ∀ ab, let y := complexSobolevTest (N.target (-1 + 1)).pairing μ ab
      T 0 y + T 1 y = y) :
    S 0 + S 1 = 1 ∧ T 0 + T 1 = 1 := by
  have h := N.complexPartitions_of_tests (-1) S T
    (fun ab => by simpa only [Fin.sum_univ_two] using hS ab)
    (fun ab => by simpa only [Fin.sum_univ_two] using hT ab)
  simpa only [Fin.sum_univ_two] using h

end MarkedPartitions

section ExteriorCorner

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- The new exterior direction contracts the error while preserving the old
signed Gram centre. The lower removal bound uses this same direction. -/
theorem same_corner_centre_and_strict_removal (u v t k r : H) (q I : ℝ)
    (hDet : cornerGramDet u v ≠ 0)
    (hut : ⟪u, t⟫_ℝ = 0) (hvt : ⟪v, t⟫_ℝ = 0) (hkt : ⟪k, t⟫_ℝ = 0)
    (hku : ⟪k, u⟫_ℝ = q) (hkv : ⟪k, v⟫_ℝ = 0)
    (hru : ⟪r, u⟫_ℝ = 0) (hrv : ⟪r, v⟫_ℝ = I)
    (ht : t ≠ 0) (hI : 5 / 32 < ⟪r, t⟫_ℝ) (hc : ‖t‖ ^ 2 < 12000) :
    |-⟪k, r⟫_ℝ - q * I * ⟪u, v⟫_ℝ / cornerGramDet u v| ≤
      ‖k - cornerGramProjection u v k‖ * ‖cornerExteriorResidual u v t r‖ ∧
    ‖cornerExteriorResidual u v t r‖ ^ 2 <
      ‖r - cornerGramProjection u v r‖ ^ 2 - 1 / 500000 := by
  have centre := cornerGramProjection_signed_center u v k r q I hDet hku hkv hru hrv
  refine ⟨?_, firstCapExteriorComplement_lt u v t r hut hvt ht hI hc⟩
  simpa only [centre] using cornerExteriorObservation u v t k r hDet hut hvt hkt

/-- The corner radius strictly improves and still crosses zero when the
untouched rectangle gives the original residual lower bound. -/
theorem corner_radius_reduces_and_remains_indefinite (u v t r : H) (m K : ℝ)
    (hut : ⟪u, t⟫_ℝ = 0) (hvt : ⟪v, t⟫_ℝ = 0) (ht : t ≠ 0)
    (hI : 5 / 32 < ⟪r, t⟫_ℝ) (hc : ‖t‖ ^ 2 < 12000)
    (hK : 4 < K) (hm : |m| < 1 / 4000)
    (hRest : 1 / 100 < ‖cornerExteriorResidual u v t r‖) :
    let oldRadius := K * ‖r - cornerGramProjection u v r‖
    let newRadius := K * ‖cornerExteriorResidual u v t r‖
    1 / 31250 < oldRadius ^ 2 - newRadius ^ 2 ∧
      1 / 25 < newRadius ∧ m - newRadius < 0 ∧ 0 < m + newRadius := by
  dsimp only
  have hKsq : (16 : ℝ) < K ^ 2 := by
    nlinarith [mul_pos (show 0 < K - 4 by linarith) (show 0 < K + 4 by linarith)]
  have htpos : 0 < ‖t‖ := norm_pos_iff.mpr ht
  have hRemoval := firstCapExteriorRemoved_gt _ _ hI (sq_pos_of_pos htpos) hc
  have he : (1 / 25 : ℝ) < K * ‖cornerExteriorResidual u v t r‖ := by
    have h := mul_lt_mul hK hRest.le (show (0 : ℝ) < 1 / 100 by norm_num) (by positivity)
    norm_num at h ⊢
    exact h
  refine ⟨?_, he, by linarith [(abs_lt.mp hm).2], by linarith [(abs_lt.mp hm).1]⟩
  calc
    (1 / 31250 : ℝ) = 16 * (1 / 500000) := by norm_num
    _ < K ^ 2 * (⟪r, t⟫_ℝ ^ 2 / ‖t‖ ^ 2) :=
      mul_lt_mul hKsq hRemoval.le (by norm_num) (by positivity)
    _ = _ := by
      simp only [mul_pow, cornerExteriorResidual_sq u v t r hut hvt ht]
      ring

end ExteriorCorner

end SmoothPoincare.CylinderCoreCornerReplay

#print axioms SmoothPoincare.CylinderCoreCornerReplay.normalized_coefficient_maps
#print axioms SmoothPoincare.CylinderCoreCornerReplay.compact_coefficient_load
#print axioms SmoothPoincare.CylinderCoreCornerReplay.compact_torus_data
#print axioms SmoothPoincare.CylinderCoreCornerReplay.both_original_partitions_from_tests
#print axioms SmoothPoincare.CylinderCoreCornerReplay.column_middle_at_neg_two_and_neg_one
#print axioms SmoothPoincare.CylinderCoreCornerReplay.full_schur_at_neg_one
#print axioms SmoothPoincare.CylinderCoreCornerReplay.singular_product_at_unit
#print axioms SmoothPoincare.CylinderCoreCornerReplay.regularized_products_at_origin
#print axioms SmoothPoincare.CylinderCoreCornerReplay.local_first_jet_of_signed_rows
#print axioms SmoothPoincare.CylinderCoreCornerReplay.same_corner_centre_and_strict_removal
#print axioms SmoothPoincare.CylinderCoreCornerReplay.corner_radius_reduces_and_remains_indefinite
#print axioms SmoothPoincare.CylinderCoreCornerReplay.normalized_radial_mass_and_tail
#print axioms SmoothPoincare.CylinderCoreCornerReplay.both_regularized_test_laws_at_one
