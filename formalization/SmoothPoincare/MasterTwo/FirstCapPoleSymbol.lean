import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram
import Mathlib.Analysis.Normed.Module.Alternating.Curry
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-! # The signed angular factor at the compact pole

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 6945e9e, DifferentialGeometry 788efe9, mathlib c55e6e7.
Actual serving settings unavailable.
-/

noncomputable section

set_option backward.isDefEq.respectTransparency false

open DifferentialGeometry Matrix MeasureTheory Set
open scoped BigOperators ContDiff Manifold RealInnerProductSpace

namespace SmoothPoincare.MasterTwo

/-- Coefficients of contraction in the first variable, in the ordered
Cartesian wedge coordinates 01, 02, 03, 12, 13, 23. -/
def firstCapPoleContraction (u : Fin 6 → ℝ) (n : Fin 4 → ℝ) : Fin 4 → ℝ :=
  ![-(n 1 * u 0 + n 2 * u 1 + n 3 * u 2),
    n 0 * u 0 - n 2 * u 3 - n 3 * u 4,
    n 0 * u 1 + n 1 * u 3 - n 3 * u 5,
    n 0 * u 2 + n 1 * u 4 + n 2 * u 5]

private theorem firstCapPole_negative_entries (u : Fin 6 → ℝ)
    (h : flatCoordinateStar u = -u) : u 5 = -u 0 ∧ u 4 = u 1 ∧ u 3 = -u 2 := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  refine ⟨?_, ?_, ?_⟩
  · exact h0
  · exact neg_injective h1
  · exact h2

/-- For two anti-self-dual forms the radial contraction pairing is pointwise
one half of the original pairing times the radial squared norm. -/
theorem firstCapPoleContraction_dotProduct (u w : Fin 6 → ℝ) (n : Fin 4 → ℝ)
    (hu : flatCoordinateStar u = -u) (hw : flatCoordinateStar w = -w) :
    firstCapPoleContraction u n ⬝ᵥ firstCapPoleContraction w n =
      (n ⬝ᵥ n) * (u ⬝ᵥ w) / 2 := by
  obtain ⟨hu5, hu4, hu3⟩ := firstCapPole_negative_entries u hu
  obtain ⟨hw5, hw4, hw3⟩ := firstCapPole_negative_entries w hw
  simp [firstCapPoleContraction, dotProduct, Fin.sum_univ_succ, hu5, hu4, hu3, hw5, hw4, hw3]
  ring

/-- The trace of the wedge of the radial primitive and the second form in a
positive outward-first orthonormal frame. The inner boundary reverses it. -/
theorem firstCapPole_innerTrace (u w : Fin 6 → ℝ) (hw : flatCoordinateStar w = -w) :
    -(u 0 * w 5 - u 1 * w 4 + u 2 * w 3) =
      u 0 * w 0 + u 1 * w 1 + u 2 * w 2 := by
  obtain ⟨hw5, hw4, hw3⟩ := firstCapPole_negative_entries w hw
  rw [hw5, hw4, hw3]
  ring

/-- Reversing the chosen normal reverses the normal-first orientation test
for every compact four-volume form. -/
theorem firstCapPole_innerNormal_sign (vol : PoleModel [⋀^Fin 4]→L[ℝ] ℝ)
    (n : PoleModel) (tangents : Fin 3 → PoleModel) :
    vol (Matrix.vecCons (-n) tangents) = -vol (Matrix.vecCons n tangents) := by
  change (vol.curryLeft (-n)) tangents = -(vol.curryLeft n) tangents
  rw [map_neg]
  rfl

/-- The polar angular measure on the unit sphere of the fixed Euclidean four-model. -/
def firstCapPoleAngularMeasure : Measure (Metric.sphere (0 : PoleModel) 1) :=
  (volume : Measure PoleModel).toSphere

/-- The original unit angular mass is twice π squared. -/
theorem firstCapPoleAngularMeasure_univ :
    firstCapPoleAngularMeasure.real univ = 2 * Real.pi ^ 2 := by
  unfold firstCapPoleAngularMeasure
  rw [Measure.toSphere_real_apply_univ, Measure.real,
    InnerProductSpace.volume_ball_of_dim_even (k := 2) (by simp [PoleModel])]
  norm_num [PoleModel, ENNReal.toReal_ofReal, show 0 ≤ Real.pi ^ 2 / 2 by positivity]
  ring

/-- The positive inner-boundary trace has a factor one half from the leading
primitive and one half from the radial contraction. -/
theorem firstCapPoleAngularCoefficient (u w : Fin 6 → ℝ)
    (hu : flatCoordinateStar u = -u) (hw : flatCoordinateStar w = -w) :
    (∫ n : Metric.sphere (0 : PoleModel) 1,
      (firstCapPoleContraction u (fun i => (n : PoleModel) i) ⬝ᵥ
        firstCapPoleContraction w (fun i => (n : PoleModel) i)) / 2
      ∂firstCapPoleAngularMeasure) = Real.pi ^ 2 / 2 * (u ⬝ᵥ w) := by
  have hconst (n : Metric.sphere (0 : PoleModel) 1) :
      (firstCapPoleContraction u (fun i => (n : PoleModel) i) ⬝ᵥ
        firstCapPoleContraction w (fun i => (n : PoleModel) i)) / 2 =
      (u ⬝ᵥ w) / 4 := by
    rw [firstCapPoleContraction_dotProduct u w _ hu hw]
    have hn : ‖(n : PoleModel)‖ = 1 := by simp
    have hnorm : ((fun i => (n : PoleModel) i) ⬝ᵥ (fun i => (n : PoleModel) i)) = 1 := by
      calc
        _ = ‖(n : PoleModel)‖ ^ 2 := by
          simpa only [dotProduct, pow_two] using (EuclideanSpace.real_norm_sq_eq (n : PoleModel)).symm
        _ = 1 := by rw [hn, one_pow]
    rw [hnorm]
    ring
  simp_rw [hconst]
  rw [integral_const, firstCapPoleAngularMeasure_univ, smul_eq_mul]
  ring

private theorem firstCapPoleForm_coordinate (u : PoleTwoForm) (k : Fin 6) :
    flatCoordinateFormEquiv u k =
      u ![weightedCartesianTangentBasis (increasingPair k 0),
        weightedCartesianTangentBasis (increasingPair k 1)] := by
  rw [flatCoordinateFormEquiv_apply, flatCoordinateFormCoefficients]
  congr 1
  funext i
  fin_cases i <;> rfl

/-- The polynomial computes the actual first-slot contraction in the Cartesian frame. -/
theorem firstCapPoleContraction_apply (u : PoleTwoForm) (n : PoleModel) (j : Fin 4) :
    firstCapPoleContraction (flatCoordinateFormEquiv u) (fun i => n i) j =
      u ![n, weightedCartesianTangentBasis j] := by
  let b := weightedCartesianTangentBasis
  have hsum : ∑ i : Fin 4, n i • b i = n := b.sum_repr n
  have hEval : u ![n, b j] = ∑ i, n i * u ![b i, b j] := by
    let L := (ContinuousAlternatingMap.apply ℝ PoleModel ℝ ![b j]).comp u.curryLeft
    calc
      _ = L (∑ i : Fin 4, n i • b i) := by rw [hsum]; rfl
      _ = _ := by
        rw [map_sum]
        simp only [map_smul, smul_eq_mul]
        rfl
  have hdiag (i : Fin 4) : u ![b i, b i] = 0 :=
    u.toAlternatingMap.map_eq_zero_of_eq ![b i, b i] (i := 0) (j := 1) (by rfl) (by decide)
  have hflip (i j : Fin 4) : u ![b j, b i] = -u ![b i, b j] := by
    simpa using u.toAlternatingMap.map_swap (v := ![b i, b j]) (i := (0 : Fin 2))
      (j := 1) (by decide)
  simp only [b, OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply] at hdiag hflip
  have hterms : (∑ i : Fin 4, n i * u ![b i, b j]) =
      n 0 * u ![b 0, b j] + (n 1 * u ![b 1, b j] +
        (n 2 * u ![b 2, b j] + n 3 * u ![b 3, b j])) := by
    simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty, add_zero]
    rfl
  change _ = u ![n, b j]
  rw [hEval, hterms]
  fin_cases j <;>
    norm_num [firstCapPoleContraction, firstCapPoleForm_coordinate, increasingPair, b,
      hdiag, hflip 0 1, hflip 0 2, hflip 0 3, hflip 1 2, hflip 1 3, hflip 2 3] <;> ring

section MarkedFrame

open DifferentialGeometry.Geometry.Operator

private theorem firstCapPole_expand (u : PoleTwoForm) :
    ∑ a, flatCoordinateFormEquiv u a • flatCartesianWedgeForm a = u := by
  apply flatCoordinateFormEquiv.injective
  rw [map_sum]
  simp only [map_smul, flatCartesianWedgeForm_coordinates]
  funext j
  simp [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale}

/-- Increasing evaluations in the original compact pole frame. -/
def firstCapPoleFrameCoordinates (F : PoleModel ≃L[ℝ] PoleModel)
    (u : PoleTwoForm) : Fin 6 → ℝ :=
  flatCoordinateFormEquiv (F.symm.continuousAlternatingMapCongrLeft u)

private theorem firstCapPole_orthonormal_gram
    (F : PoleModel ≃L[ℝ] PoleModel)
    (hF : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (i j : Fin 4) :
    flatCartesianGram i j =
      metricFlatEquiv g p (F (weightedCartesianTangentBasis j)) (F (weightedCartesianTangentBasis i)) := by
  rw [metricFlatEquiv_apply, hF]
  change (if i = j then 1 else 0) = inner ℝ ((EuclideanSpace.basisFun (Fin 4) ℝ) j)
    ((EuclideanSpace.basisFun (Fin 4) ℝ) i)
  simpa only [eq_comm] using
    ((orthonormal_iff_ite.mp (EuclideanSpace.basisFun (Fin 4) ℝ).orthonormal) j i).symm

private theorem firstCapPole_dualMetric
    (d : RiemannianHodgeContract I g ν p s) (a b : PoleCovector) :
    (d.scale p).dualMetric a b = a ((metricFlatEquiv g p).symm b) := by
  unfold PoleCovector
  rw [d.dualMetric_eq]
  exact inner_metricSharp (I := I) g p a (metricSharp g p b)

/-- The actual compact-pole form metric becomes the ordinary coefficient
pairing in an orthonormal marked frame. -/
theorem firstCapPoleFrame_metric (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] PoleModel)
    (hF : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (u w : PoleTwoForm) :
    (d.scale p).formMetric u w =
      firstCapPoleFrameCoordinates F u ⬝ᵥ firstCapPoleFrameCoordinates F w := by
  let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  let W (j : Fin 6) := A.symm (flatCartesianWedgeForm j)
  have hExpand (v : PoleTwoForm) :
      (∑ j, firstCapPoleFrameCoordinates F v j • W j) = v := by
    have h := congrArg A.symm (firstCapPole_expand (A v))
    rw [map_sum, A.symm_apply_apply] at h
    simpa only [map_smul, firstCapPoleFrameCoordinates, W] using h
  have hInner (i j : Fin 6) :
      (d.scale p).formMetric (W i) (W j) = if i = j then 1 else 0 := by
    rw [← cartesianExteriorCometric_flat]
    exact formMetric_cartesian_minors (d.scale p) F (metricFlatEquiv g p)
      (firstCapPole_dualMetric d) flatCartesianGram (firstCapPole_orthonormal_gram F hF) i j
  let L := ((d.scale p).formMetric.toContinuousLinearMap).flip w
  change L u = _
  nth_rw 1 [← hExpand u]
  rw [map_sum]
  unfold dotProduct
  apply Finset.sum_congr rfl
  intro j _
  simp only [map_smul, smul_eq_mul]
  change firstCapPoleFrameCoordinates F u j * (d.scale p).formMetric (W j) w = _
  have hw : (d.scale p).formMetric (W j) w = firstCapPoleFrameCoordinates F w j := by
    nth_rw 1 [← hExpand w]
    rw [map_sum]
    simp [map_smul, smul_eq_mul, hInner, mul_ite]
  rw [hw]

/-- Positive orientation of the compact frame gives the usual coordinate
anti-self-duality equations for the actual negative two-form fibre. -/
theorem firstCapPoleFrame_negative (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] PoleModel)
    (hF : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν (p := p) F) (u : PoleTwoForm)
    (hu : (d.scale p).formStar u = -u) :
    flatCoordinateStar (firstCapPoleFrameCoordinates F u) = -firstCapPoleFrameCoordinates F u := by
  let A : PoleTwoForm ≃L[ℝ] PoleTwoForm := F.symm.continuousAlternatingMapCongrLeft
  have htop : covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)
      ((d.scale p).volume.symm 1) (fun i => F (cartesianTopBasis i)) = 1 := by
    have hs := volume_cartesian_top_sq (d.scale p) F (metricFlatEquiv g p)
      (firstCapPole_dualMetric d) flatCartesianGram (firstCapPole_orthonormal_gram F hF)
    have hG : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
    rw [d.unitVolume_eq, hG, Matrix.det_one] at hs
    change poleTopFrameValue ν (p := p) F ^ 2 = 1 at hs
    rw [d.unitVolume_eq]
    change poleTopFrameValue ν (p := p) F = 1
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (show poleTopFrameValue ν (p := p) F ^ 2 = (1 : ℝ)^2 by simpa using hs)
      with h | h
    · exact h
    · linarith
  funext j
  let v := A.symm (flatCartesianWedgeForm j)
  have hv : firstCapPoleFrameCoordinates F v = Pi.single j 1 := by
    change flatCoordinateFormEquiv (A (A.symm (flatCartesianWedgeForm j))) = _
    rw [A.apply_symm_apply, flatCartesianWedgeForm_coordinates]
  have hw := wedge_times_signed_top (d.scale p) F (A u) (A v)
  change (d.scale p).formWedge (A.symm (A u)) (A.symm (A v)) * _ =
    flatCoordinateTopWedge (firstCapPoleFrameCoordinates F u) (firstCapPoleFrameCoordinates F v) at hw
  rw [A.symm_apply_apply, A.symm_apply_apply, htop, mul_one,
    ← PoleFibreScale.formMetric_formStar, hu, firstCapPoleFrame_metric d F hF, hv,
    cartesianWedge_single] at hw
  change flatCoordinateFormEquiv (A (-u)) ⬝ᵥ Pi.single j 1 = _ at hw
  rw [map_neg, map_neg, dotProduct_single_one] at hw
  exact hw.symm

private theorem firstCapPoleFrame_contraction (F : PoleModel ≃L[ℝ] PoleModel)
    (u : PoleTwoForm) (n : PoleModel) (j : Fin 4) :
    firstCapPoleContraction (firstCapPoleFrameCoordinates F u) (fun i => n i) j =
      u ![F n, F (weightedCartesianTangentBasis j)] := by
  unfold firstCapPoleFrameCoordinates
  rw [firstCapPoleContraction_apply]
  change u (F.toContinuousLinearMap ∘ ![n, weightedCartesianTangentBasis j]) = _
  congr 1
  funext i
  fin_cases i <;> rfl

/-- The orthonormal coordinate sum of the contractions of two compact
anti-self-dual forms is half of their original metric pairing times the
squared norm of the radial vector. -/
theorem firstCapPoleContraction_on_marked_frame
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] PoleModel)
    (hF : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν (p := p) F) (u w : PoleTwoForm)
    (hu : (d.scale p).formStar u = -u) (hw : (d.scale p).formStar w = -w)
    (n : PoleModel) :
    (∑ j, u ![F n, F (weightedCartesianTangentBasis j)] *
      w ![F n, F (weightedCartesianTangentBasis j)]) =
      ‖n‖ ^ 2 * (d.scale p).formMetric u w / 2 := by
  calc
    _ = firstCapPoleContraction (firstCapPoleFrameCoordinates F u) (fun i => n i) ⬝ᵥ
        firstCapPoleContraction (firstCapPoleFrameCoordinates F w) (fun i => n i) := by
      simp only [dotProduct, firstCapPoleFrame_contraction]
    _ = _ := by
      rw [firstCapPoleContraction_dotProduct _ _ _ (firstCapPoleFrame_negative d F hF hpos u hu)
        (firstCapPoleFrame_negative d F hF hpos w hw), ← firstCapPoleFrame_metric d F hF]
      congr 2
      simpa only [dotProduct, pow_two] using (EuclideanSpace.real_norm_sq_eq n).symm

/-- In the original positively oriented compact frame, the angular integral
of the paired contractions carries precisely the marked-pole coefficient. -/
theorem firstCapPoleAngularCoefficient_on_marked_frame
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] PoleModel)
    (hF : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν (p := p) F) (u w : PoleTwoForm)
    (hu : (d.scale p).formStar u = -u) (hw : (d.scale p).formStar w = -w) :
    (∫ n : Metric.sphere (0 : PoleModel) 1,
      (∑ j, u ![F n, F (weightedCartesianTangentBasis j)] *
        w ![F n, F (weightedCartesianTangentBasis j)]) / 2 ∂firstCapPoleAngularMeasure) =
      Real.pi ^ 2 / 2 * (d.scale p).formMetric u w := by
  rw [firstCapPoleFrame_metric d F hF]
  calc
    _ = ∫ n : Metric.sphere (0 : PoleModel) 1,
        (firstCapPoleContraction (firstCapPoleFrameCoordinates F u) (fun i => (n : PoleModel) i) ⬝ᵥ
          firstCapPoleContraction (firstCapPoleFrameCoordinates F w) (fun i => (n : PoleModel) i)) / 2
        ∂firstCapPoleAngularMeasure := by
      apply integral_congr_ae
      apply Filter.Eventually.of_forall
      intro n
      simp only [dotProduct, firstCapPoleFrame_contraction]
    _ = _ := firstCapPoleAngularCoefficient _ _ (firstCapPoleFrame_negative d F hF hpos u hu)
      (firstCapPoleFrame_negative d F hF hpos w hw)

end MarkedFrame

end SmoothPoincare.MasterTwo
