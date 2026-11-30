import SmoothPoincare

/-! # Non-author tests for the weighted realization
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Source baseline 75adc0e. These examples test the conventions and limits of the
public results at fixed inputs. Actual serving model and effort unavailable. -/

noncomputable section
open Bundle DifferentialGeometry Filter InnerProductSpace Laplacian Matrix Set
open scoped BigOperators ContDiff Manifold Topology
open MeasureTheory
open scoped ENNReal
open SmoothPoincare.MasterTwo

namespace WeightedRealizationReview

private abbrev e (i : Fin 4) : PoleModel := EuclideanSpace.single i 1

-- At e₀ the derivative of the endpoint profile x/r⁴ has diagonal (−3,1,1,1).
-- This jet solves the symbol constraint and attains equality in the radial estimate.
private def endpointJet : PoleModel →L[ℝ] (Fin 4 → ℝ) :=
  ContinuousLinearMap.pi fun i => (![-3, 1, 1, 1] i : ℝ) • EuclideanSpace.proj i

example : (∑ i : Fin 4, (flatWeightedSymbol (Pi.single i 1)).mulVec (endpointJet (e i))) = 0 ∧
    4 * ‖(WithLp.toLp 2 (endpointJet (e 0)) : PoleModel)‖ ^ 2 =
      3 * ∑ i : Fin 4, ‖(WithLp.toLp 2 (endpointJet (e i)) : PoleModel)‖ ^ 2 := by
  constructor
  · funext j
    fin_cases j <;> norm_num [Fin.sum_univ_four, flatWeightedSymbol, Matrix.mulVec,
      dotProduct, endpointJet, e, Pi.single_apply, PiLp.single_apply]
  · simp_rw [EuclideanSpace.real_norm_sq_eq]
    norm_num [Fin.sum_univ_four, endpointJet, e, PiLp.single_apply]

-- r⁻² is a genuine harmonic scalar off the origin. The vector system excludes
-- the same exponent even with an arbitrary complex logarithmic oscillation.
example {x : PoleModel} (hx : x ≠ 0) :
    (Δ (fun y : PoleModel => (‖y‖ ^ (2 : ℕ)) ^ (-1 : ℝ))) x = 0 := by
  rw [flatScalar_laplacian_radiusSq_rpow _ hx]
  ring

example (b : ℝ) (a : PoleModel → Fin 4 → ℂ)
    (hom : ∀ j, FlatScalarHomogeneous (-2 + (b : ℂ) * Complex.I) (fun x => a x j))
    (hr : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).re) x)
    (hi : ∀ x, x ≠ 0 → ContDiffAt ℝ 2 (fun z j => (a z j).im) x)
    (dr : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).re) x = 0)
    (di : ∀ x, x ≠ 0 → flatWeightedD0 (fun z j => (a z j).im) x = 0) :
    ∀ x, x ≠ 0 → a x = 0 :=
  flatIndicial_openStrip (by norm_num) (by norm_num) a hom hr hi dr di

-- The interleaved pair 02,13 has negative wedge in the positive Cartesian
-- orientation and positive wedge in the physical orientation of the inverted chart.
example : invertedFlatFormWedge (flatCoordinateFormEquiv.symm ![0,1,0,0,0,0])
    (flatCoordinateFormEquiv.symm ![0,0,0,0,1,0]) = 1 := by
  rw [invertedFlatFormWedge_apply]
  simp [flatCoordinateTopWedge]

-- On its negative fibre the squared norm of the normalized projection doubles.
example (s : PoleFibreScale) (b : PoleTwoForm) (hb : s.formStar b = -b) :
    s.formMetric (s.normalizedNegativePart b) (s.normalizedNegativePart b) =
      2 * s.formMetric b b := by
  have he : s.normalizedNegativePart b = Real.sqrt 2 • b := by
    rw [PoleFibreScale.normalizedNegativePart, hb, sub_neg_eq_add, ← two_smul ℝ b, smul_smul]
    congr 1
    ring
  simp only [he, map_smul, _root_.smul_apply]
  simp only [smul_eq_mul, ← mul_assoc, Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)]

-- The unequal length of dx⁰ tests the determinant density as well as the
-- inverse Gram in both exterior-power slots. At flat scale the 23 slot would be 1/2.
private def stretchedGram : PoleCartesianGram := Matrix.diagonal ![4,1,1,1]

private theorem stretchedGram_inverse :
    (Matrix.of stretchedGram)⁻¹ = Matrix.diagonal ![1/4,1,1,1] := by
  apply Matrix.inv_eq_right_inv
  change Matrix.diagonal _ * Matrix.diagonal _ = 1
  rw [Matrix.diagonal_mul_diagonal]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [Matrix.diagonal_apply, Matrix.one_apply]

private theorem stretchedGram_density : cartesianVolumeRatio stretchedGram = 2 := by
  change Real.sqrt (Matrix.diagonal (![4,1,1,1] : Fin 4 → ℝ)).det = 2
  norm_num [Matrix.det_diagonal, Fin.prod_univ_four]

example : cartesianEndNegativePart stretchedGram (Pi.single 0 1) 5 = 1/4 := by
  rw [cartesianEndNegativePart, stretchedGram_density]
  simp only [flatCoordinateStar, LinearMap.coe_mk, AddHom.coe_mk]
  change (_ + 2 * ∑ b, cartesianExteriorCometric stretchedGram 0 b *
    (Pi.single 0 (1 : ℝ) : Fin 6 → ℝ) b) / 2 = _
  simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true]
  change ((0 : ℝ) + 2 *
    (cartesianCometric stretchedGram 0 0 * cartesianCometric stretchedGram 1 1 -
     cartesianCometric stretchedGram 0 1 * cartesianCometric stretchedGram 1 0)) / 2 = _
  norm_num [cartesianCometric, stretchedGram_inverse, Matrix.diagonal_apply]

-- At e₀ the log-radial and tangential velocities are in different factors,
-- independently of the radial origin chosen when taking logarithms.
example (R : ℝ) :
    fderiv ℝ (endCylinderChart R) (e 0) (e 0) = (1, 0) ∧
      fderiv ℝ (endCylinderChart R) (e 0) (e 1) = (0, e 1) := by
  have h (v : PoleModel) := endCylinderChart_scaledDerivative R (e 0) v (by simp [e])
  simp [e] at h
  constructor <;> rw [h] <;> simp [endCylinderDirection, e, EuclideanSpace.inner_single_right]

-- A shell of log-width one retains every angular profile with coefficient one.
example (w : Metric.sphere (0 : PoleModel) 1 → ℝ≥0∞) (hw : Measurable w) :
    (∫⁻ x : ({0}ᶜ : Set PoleModel), ENNReal.ofReal ((‖(x : PoleModel)‖ ^ 4)⁻¹) *
      (Ioc (0 : ℝ) 1).indicator
        (fun _ => w ((homeomorphUnitSphereProd PoleModel x).1)) (Real.log ‖(x : PoleModel)‖)
      ∂(volume : Measure PoleModel).comap Subtype.val) =
      ∫⁻ θ, w θ ∂(volume : Measure PoleModel).toSphere := by
  let f (y : Metric.sphere (0 : PoleModel) 1 × ℝ) : ℝ≥0∞ :=
    (Ioc (0 : ℝ) 1).indicator (fun _ => w y.1) y.2
  have hf : Measurable f :=
    (hw.comp measurable_fst).ite (measurableSet_Ioc.preimage measurable_snd) measurable_const
  rw [cylinderPolarEnergy f hf]
  simp [f, lintegral_indicator measurableSet_Ioc, Real.volume_Ioc]

-- For a varying diagonal Gram the scaled Christoffel symbol has a sign that
-- a constant metric cannot test. Set H₁₁=H₀₀=H₂₂=H₃₃=1+x₀.
private def localGram (x : PoleModel) : PoleCartesianGram := (1 + x 0) • flatCartesianGram

example : scaledCartesianChristoffel localGram (e 0) 0 1 1 = -1/4 := by
  have hG : Matrix.of (localGram (e 0)) = (2 : ℝ) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    ext i j
    norm_num [localGram, flatCartesianGram, e, Matrix.one_apply]
  have hD : fderiv ℝ localGram (e 0) = (EuclideanSpace.proj 0 : PoleModel →L[ℝ] ℝ).smulRight
      flatCartesianGram :=
    ((EuclideanSpace.proj 0 : PoleModel →L[ℝ] ℝ).hasFDerivAt.const_add 1).smul_const
      flatCartesianGram |>.fderiv
  unfold scaledCartesianChristoffel
  change (‖e 0‖ / 2) * ∑ k : Fin 4, cartesianCometric (localGram (e 0)) 0 k *
    (fderiv ℝ localGram (e 0) (e 1) 1 k + fderiv ℝ localGram (e 0) (e 1) 1 k -
     fderiv ℝ localGram (e 0) (e k) 1 1) = _
  norm_num [hD, cartesianCometric, hG, Matrix.inv_smul, Matrix.one_apply, e,
    ContinuousLinearMap.smulRight_apply, flatCartesianGram, Fin.sum_univ_four]

section Marked
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
    {p : M} {g : SmoothRiemannianMetric I M} {s : PoleFibreScale}
    {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {C : SmoothPoleChart I M p}

-- A signed volume test at the original point suffices for the exact projected
-- coefficient of an arbitrary input on a single marked deleted neighborhood.
example [T2Space (TangentBundle I M)] (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (hs : 0 < poleTopFrameValue ν F) (u : PoleTwoForm) :
    ∀ᶠ q in comap (fun z : poleOpen p => (z : M)) (𝓝 p),
      let x := poleInversion (C.chart q.val)
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target),
        flatCoordinateFormEquiv (negativeHodgeProjection (d.invertedFormStar C x hx hC) u) =
          cartesianEndNegativePart (invertedCartesianGram g C x) (flatCoordinateFormEquiv u) := by
  filter_upwards [d.eventually_invertedProjection_eq_cartesian C e
    (C.eventually_compactTopCoefficient_pos_of_normal_germ F hn hs)] with q hq
  obtain ⟨hx, hC, h⟩ := hq
  exact ⟨hx, hC, h u⟩

-- At the symmetric domain weight −3/2 the target scalar has pointwise density
-- r f² against dV_h. Testing this on the whole puncture distinguishes the
-- shifted target from the potential's value term r⁻¹ f².
example (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C) (x : poleOpen p)
    (f : ℝ) :
    poleGaugeTargetIntegrand I d e (-3/2) (f,0) (f,0) x = e.radius x * f ^ 2 := by
  simp only [poleGaugeTargetIntegrand, map_zero, add_zero]
  rw [← Real.rpow_mul_natCast (e.positive x).le, ← Real.rpow_add (e.positive x)]
  norm_num [sq]

end Marked

end WeightedRealizationReview
