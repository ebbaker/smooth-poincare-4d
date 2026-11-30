import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram

/-! # Full coefficient representation in the projected negative frame
Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
Actual execution model and effort unavailable. Input checkout `75adc0e`.
The leading minor detects independence. The dimension of the actual negative
fibre then proves spanning, including the three remaining wedge coefficients.
-/

noncomputable section
open Bundle DifferentialGeometry Filter Matrix Module
open scoped Manifold ContDiff Topology BigOperators

namespace SmoothPoincare.MasterTwo

/-- The three unnormalized coordinate-positive vectors in increasing wedge pairs. -/
def rawPositiveCoordinates (j : Fin 3) : Fin 6 → ℝ :=
  ![![1, 0, 0, 0, 0, 1], ![0, 1, 0, 0, -1, 0], ![0, 0, 1, 1, 0, 0]] j

private def leadingCoordinate (i : Fin 3) : Fin 6 := i.castLE (by decide)

private def rawProjectedVector (S : PoleTwoForm →L[ℝ] PoleTwoForm) (hs : Function.Involutive S)
    (i : Fin 3) : negativeHodgeSpace S :=
  ⟨negativeHodgeProjection S (flatCoordinateFormEquiv.symm (rawPositiveCoordinates i)),
    negativeHodgeProjection_mem S hs _⟩

private def rawProjectionSynthesis (S : PoleTwoForm →L[ℝ] PoleTwoForm) (hs : Function.Involutive S) :
    (Fin 3 → ℝ) →ₗ[ℝ] negativeHodgeSpace S where
  toFun c := ∑ i, c i • rawProjectedVector S hs i
  map_add' c d := by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' a c := by simp only [Pi.smul_apply, Finset.smul_sum, smul_smul, smul_eq_mul, RingHom.id_apply]

private theorem rawProjectionSynthesis_coordinates (S : PoleTwoForm →L[ℝ] PoleTwoForm)
    (hs : Function.Involutive S) (Q : PoleCartesianGram)
    (hQ : ∀ u : PoleTwoForm, flatCoordinateFormEquiv (negativeHodgeProjection S u) =
      cartesianEndNegativePart Q (flatCoordinateFormEquiv u)) (c : Fin 3 → ℝ) :
    flatCoordinateFormEquiv (rawProjectionSynthesis S hs c : PoleTwoForm) =
      fun a => ∑ i, c i * cartesianEndNegativePart Q (rawPositiveCoordinates i) a := by
  change flatCoordinateFormEquiv ((∑ i, c i • rawProjectedVector S hs i : negativeHodgeSpace S) : PoleTwoForm) = _
  simp only [Submodule.coe_sum, SetLike.val_smul, map_sum, map_smul]
  funext a
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  apply Finset.sum_congr rfl
  intro i _
  change c i * flatCoordinateFormEquiv (negativeHodgeProjection S
    (flatCoordinateFormEquiv.symm (rawPositiveCoordinates i))) a = _
  rw [hQ, flatCoordinateFormEquiv.apply_symm_apply]

private theorem rawProjectionSynthesis_bijective (S : PoleTwoForm →L[ℝ] PoleTwoForm)
    (hs : Function.Involutive S) (hrank : finrank ℝ (negativeHodgeSpace S) = 3) (Q : PoleCartesianGram)
    (hQ : ∀ u : PoleTwoForm, flatCoordinateFormEquiv (negativeHodgeProjection S u) =
      cartesianEndNegativePart Q (flatCoordinateFormEquiv u)) (hminor : IsUnit (cartesianProjectedFrame Q).det) :
    Function.Bijective (rawProjectionSynthesis S hs) := by
  let J := rawProjectionSynthesis S hs
  have hread (c : Fin 3 → ℝ) :
      (cartesianProjectedFrame Q).mulVec c = fun i => flatCoordinateFormEquiv (J c : PoleTwoForm)
        (leadingCoordinate i) := by
    funext i
    rw [rawProjectionSynthesis_coordinates S hs Q hQ c]
    simp only [Matrix.mulVec, dotProduct, cartesianProjectedFrame, Matrix.of_apply, mul_comm]
    rfl
  have hinj : Function.Injective J := by
    apply LinearMap.ker_eq_bot.mp
    rw [LinearMap.ker_eq_bot']
    intro a ha
    have hzero : (cartesianProjectedFrame Q).mulVec a = 0 := by
      rw [hread, ha]
      change (fun i => flatCoordinateFormEquiv (0 : PoleTwoForm) (leadingCoordinate i)) = 0
      rw [map_zero]
      rfl
    have h := congrArg (fun w => (cartesianProjectedFrame Q)⁻¹.mulVec w) hzero
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hminor, Matrix.one_mulVec, Matrix.mulVec_zero] at h
    exact h
  have hdim : finrank ℝ (Fin 3 → ℝ) = finrank ℝ (negativeHodgeSpace S) := by simp [hrank]
  exact ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp hinj⟩

/-- The invertible leading minor gives the unique full six-slot representation
in the projections of the three frozen raw coordinate vectors. -/
theorem cartesianNegativePart_existsUnique_fullRepresentation (S : PoleTwoForm →L[ℝ] PoleTwoForm)
    (hs : Function.Involutive S) (hrank : finrank ℝ (negativeHodgeSpace S) = 3) (Q : PoleCartesianGram)
    (hQ : ∀ u : PoleTwoForm, flatCoordinateFormEquiv (negativeHodgeProjection S u) =
      cartesianEndNegativePart Q (flatCoordinateFormEquiv u)) (hminor : IsUnit (cartesianProjectedFrame Q).det)
    (u : PoleTwoForm) :
    ∃! c : Fin 3 → ℝ, ∀ a, cartesianEndNegativePart Q (flatCoordinateFormEquiv u) a =
      ∑ i, c i * cartesianEndNegativePart Q (rawPositiveCoordinates i) a := by
  let J := rawProjectionSynthesis S hs
  let v : negativeHodgeSpace S := ⟨negativeHodgeProjection S u, negativeHodgeProjection_mem S hs u⟩
  have h (c : Fin 3 → ℝ) : (∀ a, cartesianEndNegativePart Q (flatCoordinateFormEquiv u) a =
      ∑ i, c i * cartesianEndNegativePart Q (rawPositiveCoordinates i) a) ↔ J c = v := by
    constructor
    · intro hc
      apply Subtype.ext
      apply flatCoordinateFormEquiv.injective
      change flatCoordinateFormEquiv (rawProjectionSynthesis S hs c : PoleTwoForm) =
        flatCoordinateFormEquiv (negativeHodgeProjection S u)
      rw [rawProjectionSynthesis_coordinates S hs Q hQ c, hQ]
      exact (funext hc).symm
    · intro hc a
      have he := congrArg (fun z : negativeHodgeSpace S => flatCoordinateFormEquiv (z : PoleTwoForm)) hc
      change flatCoordinateFormEquiv (rawProjectionSynthesis S hs c : PoleTwoForm) =
        flatCoordinateFormEquiv (negativeHodgeProjection S u) at he
      rw [rawProjectionSynthesis_coordinates S hs Q hQ c, hQ] at he
      exact congrFun he.symm a
  have hbij := rawProjectionSynthesis_bijective S hs hrank Q hQ hminor
  obtain ⟨c, hc⟩ := hbij.surjective v
  exact ⟨c, (h c).mpr hc, fun b hb => hbij.injective ((h b).mp hb |>.trans hc.symm)⟩

private theorem raw_positive_normalization (i : Fin 3) :
    flatCoordinatePositiveBasis i = (Real.sqrt 2)⁻¹ • rawPositiveCoordinates i := rfl

/-- The Cartesian row supplies exactly the coefficients of the normalized physical
projection in the projections of the three normalized frozen basis vectors. -/
theorem cartesianChiralOutput_reconstructs_physical_projection
    (S : PoleTwoForm →L[ℝ] PoleTwoForm) (hs : Function.Involutive S)
    (hrank : finrank ℝ (negativeHodgeSpace S) = 3) (Q : PoleCartesianGram)
    (hQ : ∀ u : PoleTwoForm, flatCoordinateFormEquiv (negativeHodgeProjection S u) =
      cartesianEndNegativePart Q (flatCoordinateFormEquiv u)) (hminor : IsUnit (cartesianProjectedFrame Q).det)
    (u : PoleTwoForm) :
    Real.sqrt 2 • negativeHodgeProjection S u =
      ∑ i, cartesianChiralOutput Q (flatCoordinateFormEquiv u) i •
        negativeHodgeProjection S (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis i)) := by
  obtain ⟨c, hc, -⟩ := cartesianNegativePart_existsUnique_fullRepresentation S hs hrank Q hQ hminor u
  have houtput := cartesianChiralOutput_of_representation Q (flatCoordinateFormEquiv u) c hminor hc
  have hraw : negativeHodgeProjection S u = ∑ i, c i • negativeHodgeProjection S
      (flatCoordinateFormEquiv.symm (rawPositiveCoordinates i)) := by
    apply flatCoordinateFormEquiv.injective
    rw [hQ, map_sum]
    simp only [map_smul]
    funext a
    rw [Finset.sum_apply]
    refine (hc a).trans (Finset.sum_congr rfl (fun i _ => ?_))
    change c i * _ = c i * flatCoordinateFormEquiv
      (negativeHodgeProjection S (flatCoordinateFormEquiv.symm (rawPositiveCoordinates i))) a
    rw [hQ, flatCoordinateFormEquiv.apply_symm_apply]
  rw [houtput, hraw, Finset.smul_sum]
  have hconst : (Real.sqrt 2)⁻¹ * 2 = Real.sqrt 2 := by
    have h2 : 0 ≤ (2 : ℝ) := by norm_num
    have hsqrt := Real.sq_sqrt h2
    field_simp [Real.sqrt_ne_zero'.mpr (by norm_num : (0 : ℝ) < 2)]
    nlinarith
  apply Finset.sum_congr rfl
  intro i _
  rw [raw_positive_normalization, map_smul, map_smul, smul_smul, smul_smul, Pi.smul_apply, smul_eq_mul]
  congr 1
  rw [mul_right_comm, mul_comm 2, hconst]

section Marked

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (finrank ℝ PoleCovector)} {s : PoleFibreScale}

/-- Far out on the actual marked end the normalized chiral row reconstructs the
normalized physical negative projection on every two-form input. -/
theorem RiemannianHodgeContract.eventually_atInfinity_chiralOutput_reconstructs
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity,
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target),
        let S := d.invertedFormStar C x hx hC
        let Q := invertedCartesianGram g C x
        IsUnit (cartesianProjectedFrame Q).det ∧ ∀ u : PoleTwoForm,
          Real.sqrt 2 • negativeHodgeProjection S u =
            ∑ i, cartesianChiralOutput Q (flatCoordinateFormEquiv u) i •
              negativeHodgeProjection S (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis i)) := by
  obtain ⟨K, hK, hminor⟩ := markedChiralCoefficient_bounds g C F hn ho (0 : Fin 6 → ℝ) 0
  filter_upwards [d.eventually_atInfinity_invertedProjection_eq_cartesian C e F hn hpos, hminor] with x hh hdet
  obtain ⟨hx, hC, hQ⟩ := hh
  refine ⟨hx, hC, hdet.1, fun u => ?_⟩
  exact cartesianChiralOutput_reconstructs_physical_projection _ (d.invertedFormStar_involutive C x hx hC)
    (d.finrank_invertedNegativeSpace C x hx hC) _ hQ hdet.1 u

end Marked

end SmoothPoincare.MasterTwo
