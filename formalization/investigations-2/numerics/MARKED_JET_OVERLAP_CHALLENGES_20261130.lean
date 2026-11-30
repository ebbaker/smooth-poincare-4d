import SmoothPoincare

/-! # Independent challenges to the marked jet and overlap
For Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
Input checkout 4e46d2c plus the reviewed working modules. Actual serving
model and effort unavailable. The examples import the public library. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Metric
  DifferentialGeometry.Geometry.Connection Filter Set MeasureTheory
open scoped Manifold ContDiff Topology Matrix
open SmoothPoincare.MasterTwo
namespace MarkedJetOverlapReview

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
private abbrev v (i : Fin 4) : PoleModel := EuclideanSpace.single i 1
private def Φ := (Diffeomorph.refl 𝓘₄ PoleModel ∞).toPartialDiffeomorph
private def X : ContMDiffSection 𝓘₄ PoleModel ∞ (TangentSpace 𝓘₄ : PoleModel → Type _) where
  toFun _ := v 0
  contMDiff_toFun := contMDiff_vectorSpace_iff_contDiff.mpr contDiff_const
private def euclidean : SmoothRiemannianMetric 𝓘₄ PoleModel :=
  { riemannianMetricVectorSpace PoleModel with
    contMDiff := (riemannianMetricVectorSpace PoleModel).contMDiff.of_le le_top }
private def h : SmoothRiemannianMetric 𝓘₄ PoleModel :=
  conformalMetricOfContDiff euclidean (fun z : PoleModel => z 0)
    (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4) 0).contDiff.contMDiff
private def Q (z : PoleModel) : PoleCartesianGram := Real.exp (2 * z 0) • flatCartesianGram
private def z : PoleModel := EuclideanSpace.single 1 2

private theorem frame (y : PoleModel) (i : Fin 4) :
    parametricCartesianVector Φ y i = v i := by
  change mfderiv 𝓘₄ 𝓘₄ id y (v i) = _
  rw [mfderiv_id]
  rfl

private theorem gram : parametricCartesianGram h Φ = Q := by
  funext y i j
  rw [parametricCartesianGram, frame, frame]
  change Real.exp (2 * y 0) * inner ℝ (v i) (v j) = Real.exp (2 * y 0) * flatCartesianGram i j
  simp [v, EuclideanSpace.inner_single_left, flatCartesianGram]

private theorem component (y : PoleModel) (j : Fin 4) :
    parametricCartesianCovector h Φ X y j = Real.exp (2 * y 0) * (if j = 0 then 1 else 0) := by
  rw [parametricCartesianCovector, frame]
  change Real.exp (2 * y 0) * inner ℝ (v 0) (v j) = _
  simp [v, EuclideanSpace.inner_single_right]

private theorem scaledGamma : scaledCartesianChristoffel Q z 0 1 1 = -2 := by
  have hQ : Matrix.of (Q z) = (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    ext i j
    simp [Q, z, flatCartesianGram, Matrix.one_apply]
  let L := (2 : ℝ) • (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4) 0)
  have hder : fderiv ℝ Q z = (Real.exp (L z) • L).smulRight flatCartesianGram := by
    exact ((Real.hasDerivAt_exp (L z)).comp_hasFDerivAt z L.hasFDerivAt).smul_const
      flatCartesianGram |>.fderiv
  unfold scaledCartesianChristoffel
  change (‖z‖ / 2) * ∑ k : Fin 4, cartesianCometric (Q z) 0 k *
    (fderiv ℝ Q z (v 1) 1 k + fderiv ℝ Q z (v 1) 1 k - fderiv ℝ Q z (v k) 1 1) = _
  simp only [cartesianCometric, hQ, hder]
  simp [L, z, v, Matrix.one_apply,
    flatCartesianGram, ContinuousLinearMap.smulRight_apply]

-- For exp(2x₀) times the Euclidean metric and X=e₀, the lowered
-- 11 component of r∇X at 2e₁ is 2. The ordinary derivative term is zero.
example : ‖z‖ * h.inner z (leviCivitaConnectionOfMetric (I := 𝓘₄) h X z (v 1)) (v 1) = 2 := by
  have H := scaledParametricCovectorJet Φ h X (x := z) (by trivial) 1 1 Q
    (Filter.EventuallyEq.of_eq gram)
  simp_rw [frame, component] at H
  change ‖z‖ * h.inner z (leviCivitaConnectionOfMetric (I := 𝓘₄) h X z (v 1)) (v 1) = _ at H
  rw [H]
  have hz : z 0 = 0 := by simp [z]
  simp [hz, scaledGamma]

private theorem scaledGram (y : PoleModel) :
    Matrix.of (Q y) = Real.exp (2 * y 0) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
  ext i j
  rfl

private theorem density (y : PoleModel) :
    cartesianVolumeRatio (Q y) = Real.exp (2 * y 0) ^ 2 := by
  rw [cartesianVolumeRatio, scaledGram, Matrix.det_smul]
  simp only [Fintype.card_fin, Matrix.det_one, mul_one]
  rw [show Real.exp (2 * y 0) ^ 4 = (Real.exp (2 * y 0) ^ 2) ^ 2 by ring]
  exact Real.sqrt_sq (sq_nonneg _)

-- The coefficient of a constant dx₀ in r d* is -4 at the same point:
-- the flux is exp(2x₀)I while the scalar density is exp(4x₀).
example : cylindricalGaugeDrift Q 0 z = -4 := by
  have hflux (i : Fin 4) :
      ((fun G => cartesianGaugeFlux G i 0) ∘ Q) =
        fun y : PoleModel => if i = 0 then Real.exp (2 * y 0) else 0 := by
    funext y
    let _ :=  invertibleOfNonzero (Real.exp_pos (2 * y 0)).ne'
    rw [Function.comp_apply, cartesianGaugeFlux, density, cartesianCometric, scaledGram,
      Matrix.inv_smul _ _ (by simp), inv_one, invOf_eq_inv]
    simp only [Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]
    split <;> simp_all [sq, (Real.exp_pos (2 * y 0)).ne']
  let L := (2 : ℝ) • (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4) 0)
  have hD : fderiv ℝ (fun y : PoleModel => Real.exp (2 * y 0)) z = Real.exp (L z) • L :=
    ((Real.hasDerivAt_exp (L z)).comp_hasFDerivAt z L.hasFDerivAt).fderiv
  have hDz : fderiv ℝ (fun y : PoleModel => Real.exp (2 * y 0))
      (EuclideanSpace.single 1 2) (EuclideanSpace.single 0 1) = 2 := by
    change (fderiv ℝ _ z) _ = _
    rw [hD]
    norm_num [L, z]
  rw [cylindricalGaugeDrift, density]
  simp only [hflux, Fin.sum_univ_four]
  norm_num [z, hDz]

private def shear : PoleCartesianGram := !![1,1,0,0; 1,2,0,0; 0,0,1,0; 0,0,0,1]
private def invShear : Matrix (Fin 4) (Fin 4) ℝ := !![2,-1,0,0; -1,1,0,0; 0,0,1,0; 0,0,0,1]
private def beta : Fin 6 → ℝ := ![0,1,0,1,-1,0]

private theorem shear_inverse : (Matrix.of shear)⁻¹ = invShear := by
  apply Matrix.inv_eq_right_inv
  change (!![1,1,0,0; 1,2,0,0; 0,0,1,0; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ) * invShear = 1
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [invShear, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]

private theorem shear_density : cartesianVolumeRatio shear = 1 := by
  change Real.sqrt (Matrix.of shear).det = 1
  have hD : (Matrix.of shear).det = 1 := by
    change (!![1,1,0,0; 1,2,0,0; 0,0,1,0; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ).det = _
    norm_num [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.det_fin_two, Matrix.submatrix, Fin.succAbove]
  rw [hD, Real.sqrt_one]

private theorem raisedComponents (i : Fin 6) :
    ∑ j, cartesianExteriorCometric shear i j * beta j =
      (![0,1,1,0,-1,0] : Fin 6 → ℝ) i := by
  let l : Fin 6 → Fin 4 := ![0,0,0,1,1,2]
  let r : Fin 6 → Fin 4 := ![1,2,3,2,3,3]
  change ∑ j, (cartesianCometric shear (l i) (l j) * cartesianCometric shear (r i) (r j) -
    cartesianCometric shear (l i) (r j) * cartesianCometric shear (r i) (l j)) * beta j = _
  fin_cases i <;> norm_num [cartesianCometric, shear_inverse, invShear, l, r, beta, Fin.sum_univ_succ]

-- In the inverted orientation β=(dx⁰+dx¹)∧dx²−dx¹∧dx³ lies in
-- the physical negative fibre. Mixed exterior cometric entries contribute.
example : cartesianEndNegativePart shear beta = beta ∧
    cartesianContraction (cartesianExteriorCometric shear) beta = 2 := by
  constructor
  · funext i
    rw [cartesianEndNegativePart, shear_density]
    simp_rw [raisedComponents]
    fin_cases i <;> norm_num [flatCoordinateStar, beta]
  · unfold cartesianContraction
    have h (i : Fin 6) :
        ∑ j, cartesianExteriorCometric shear i j * beta i * beta j =
          beta i * (![0,1,1,0,-1,0] : Fin 6 → ℝ) i := by
      rw [← raisedComponents, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring
    simp_rw [h]
    norm_num [beta, Fin.sum_univ_succ]

private def P : IntegratedTestPairing (Fin 3) ℝ where
  pairing _ := LinearMap.mul ℝ ℝ
  symm _ a b := mul_comm a b
  nonneg _ a := mul_self_nonneg a
  separates _ ha := ⟨0, mul_ne_zero ha ha⟩
  continuous _ _ := continuous_const
  compact _ _ := isClosed_closure.isCompact

private def O : OverlapTestPairing P where
  cutoff x := (x.val : ℝ) / 2
  cutoff_continuous := continuous_of_discreteTopology
  cutoff_nonneg x := by positivity
  cutoff_le_one x := by fin_cases x <;> norm_num
  endPairing _ := (3 : ℝ) • LinearMap.mul ℝ ℝ
  end_symmetric _ _ a b := by change 3 * (a * b) = 3 * (b * a); rw [mul_comm a b]
  end_continuous _ _ := continuous_of_discreteTopology
  constant := 3
  one_le_constant := by norm_num
  compare _ _ a := by
    change 3 * (a * a) ≤ 3 * (a * a) ∧ a * a ≤ 3 * (3 * (a * a))
    constructor <;> nlinarith [sq_nonneg a]

-- One global test has energies 1, 2 and 3 at the core, transition and
-- end points. Its squared overlap norm includes all three.
example : ‖(show IntegratedTestSpace O.pairing Measure.count from (1 : ℝ))‖ ^ 2 = 6 := by
  rw [integratedOverlap_norm_sq, integral_count, integral_count]
  norm_num [Fin.sum_univ_three, O, P]
section MarkedWeight

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] {p : M}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

-- At δ=-1 the coordinate density of a scalar-only test on the original
-- marked tail is f²/ρ. Omitting its output radius gives r⁻²f²/ρ.
example (A : MarkedCartesianAtlas C e g) (d : RiemannianHodgeContract I g ν p s)
    (u : poleGaugeTargetTests I d) {x : PoleModel} (hx : A.R < ‖x‖)
    (hb : u.val.2 (A.param x) = 0) :
    markedTargetEndPairing d A (-1) x u u =
      (u.val.1 (A.param x)) ^ 2 / cartesianVolumeRatio (invertedCartesianGram g C x) := by
  rw [markedTargetEndPairing_apply]
  have hz : markedTargetForm A u.val.2 x = 0 := by
    rw [markedTargetForm, hb]
    rfl
  have hr := A.positive.trans hx
  simp only [hz, map_zero, Pi.zero_apply, mul_zero, Finset.sum_const_zero, add_zero, neg_neg,
    Real.rpow_one, Real.rpow_neg hr.le, Real.rpow_ofNat]
  field_simp [hr.ne']

end MarkedWeight

end MarkedJetOverlapReview
