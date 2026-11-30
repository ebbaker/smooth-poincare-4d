import SmoothPoincare.MasterTwo.WeightedNegativeFrameRepresentation
import SmoothPoincare.MasterTwo.WeightedCylinderEnergy

/-! # The physical target energy in the normalized projected negative frame
Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
Actual serving model and effort are unavailable. Input checkout `75adc0e`.
The comparison uses the pullback of the original weighted physical metric,
and is uniform in the three real coefficients on the whole Cartesian tail. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Analysis Filter Matrix
open scoped Manifold ContDiff Topology BigOperators Matrix.Norms.Elementwise

namespace SmoothPoincare.MasterTwo

/-- The actual two-form Gram matrix expressed in the projections of the three
normalized frozen basis vectors. Every exterior-minor coefficient is retained. -/
def cartesianNegativeTargetGram (Q : PoleCartesianGram) (i j : Fin 3) : ℝ :=
  let u := cartesianEndNegativePart Q (flatCoordinatePositiveBasis i)
  let v := cartesianEndNegativePart Q (flatCoordinatePositiveBasis j)
  ∑ a, ∑ b, cartesianExteriorCometric Q a b * u a * v b

private theorem projectedBasis_flat (i : Fin 3) :
    cartesianEndNegativePart flatCartesianGram (flatCoordinatePositiveBasis i) =
      flatCoordinatePositiveBasis i := by
  rw [cartesianEndNegativePart_flat, flatCoordinatePositiveProjection,
    flatCoordinatePositiveBasis_positive, ← two_smul ℝ, smul_smul]
  norm_num

/-- The frozen Gram is the identity with the stated normalization. -/
theorem cartesianNegativeTargetGram_flat (i j : Fin 3) :
    cartesianNegativeTargetGram flatCartesianGram i j = if i = j then 1 else 0 := by
  have h := orthonormal_iff_ite.mp flatCoordinatePositiveBasis_orthonormal i j
  rw [EuclideanSpace.inner_toLp_toLp] at h
  simpa only [cartesianNegativeTargetGram, projectedBasis_flat, cartesianExteriorCometric_flat,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true,
    dotProduct, star_trivial, mul_comm] using h

private theorem contDiffAt_cartesianNegativeTargetGram (i j : Fin 3) :
    ContDiffAt ℝ ∞ (fun Q => cartesianNegativeTargetGram Q i j) flatCartesianGram := by
  have h : Matrix.of flatCartesianGram = 1 := by ext k l; rfl
  have hentry (a b : Fin 4) : ContDiffAt ℝ ∞ (fun Q => cartesianCometric Q a b) flatCartesianGram :=
    contDiffAt_inv_of_entries _ (by intro k l; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G k l; fun_prop)
      (by simp [h]) a b
  have he (a b : Fin 6) : ContDiffAt ℝ ∞ (fun Q => cartesianExteriorCometric Q a b) flatCartesianGram :=
    ((hentry _ _).mul (hentry _ _)).sub ((hentry _ _).mul (hentry _ _))
  exact ContDiffAt.sum (fun a _ => ContDiffAt.sum (fun b _ =>
    ((he a b).mul (contDiffAt_cartesianEndNegativePart (flatCoordinatePositiveBasis i) a)).mul
      (contDiffAt_cartesianEndNegativePart (flatCoordinatePositiveBasis j) b)))

private theorem expand_cartesianWedge (u : PoleTwoForm) :
    (∑ a, flatCoordinateFormEquiv u a • flatCartesianWedgeForm a) = u := by
  apply flatCoordinateFormEquiv.injective
  rw [map_sum]
  simp only [map_smul, flatCartesianWedgeForm_coordinates]
  funext j
  simp [Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite]

/-- Exterior Gram entries recover the bilinear pairing on all two-form components. -/
theorem formPairing_eq_exteriorContraction
    (B : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) (Q : PoleCartesianGram)
    (hB : ∀ i j, B (flatCartesianWedgeForm i) (flatCartesianWedgeForm j) = cartesianExteriorCometric Q i j)
    (u v : PoleTwoForm) :
    B u v = ∑ i, ∑ j, cartesianExteriorCometric Q i j * flatCoordinateFormEquiv u i * flatCoordinateFormEquiv v j := by
  conv_lhs => rw [← expand_cartesianWedge u, ← expand_cartesianWedge v]
  simp only [map_sum, map_smul, _root_.sum_apply, _root_.smul_apply, smul_eq_mul, Finset.mul_sum, hB]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

private theorem framePairing_eq_contraction
    (B : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) (b : Fin 3 → PoleTwoForm)
    (c : Fin 3 → ℝ) :
    B (∑ i, c i • b i) (∑ i, c i • b i) = cartesianContraction (fun i j => B (b i) (b j)) c := by
  simp only [cartesianContraction, map_sum, map_smul, _root_.sum_apply, _root_.smul_apply, smul_eq_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

section Marked

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]
  {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

/-- Entrywise convergence of the original signed frame Gram, used also for
the norm of the product-density adjoint and its inverse. -/
theorem markedNegativeTargetGram_tendsto (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) (i j : Fin 3) :
    Tendsto (fun x => cartesianNegativeTargetGram (invertedCartesianGram g C x) i j)
      poleCoordinateInfinity (𝓝 (if i = j then 1 else 0)) := by
  obtain ⟨K, _, hB⟩ := smooth_invertedGram_bounds g C F hn ho _
    ((contDiffAt_cartesianNegativeTargetGram i j).of_le (by simp))
  have ht : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_comap
  have hsmall : Tendsto (fun x : PoleModel => K * ‖x‖⁻¹ ^ 2) poleCoordinateInfinity (𝓝 0) := by
    simpa using (ht.pow 2).const_mul K
  rw [← cartesianNegativeTargetGram_flat i j, ← tendsto_sub_nhds_zero_iff, tendsto_zero_iff_norm_tendsto_zero]
  exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) (hB.mono fun _ h => h.1) hsmall

/-- The uniform coordinate estimate for the projected frame Gram. -/
theorem markedNegativeTargetContraction_bounds (g : SmoothRiemannianMetric I M)
    (C : SmoothPoleChart I M p) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ c : Fin 3 → ℝ,
      cartesianEnergy c / 2 ≤ cartesianContraction (cartesianNegativeTargetGram (invertedCartesianGram g C x)) c ∧
      cartesianContraction (cartesianNegativeTargetGram (invertedCartesianGram g C x)) c ≤ 2 * cartesianEnergy c := by
  exact cartesianNearIdentityContraction _ (markedNegativeTargetGram_tendsto g C F hn ho)

/-- The normalized projected three-frame transported back to the original fibre. -/
def RiemannianHodgeContract.physicalProjectedNegativeFrame
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (x : PoleModel)
    (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (j : Fin 3) : PoleTwoForm :=
  (C.invertedFormPullback x hx hC).symm (negativeHodgeProjection (d.invertedFormStar C x hx hC)
    (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis j)))

/-- The physical, conformally rescaled pairing at the original point has the
projected Gram entries. On the entire tail its squared norm is between one half
and twice the squared Euclidean coefficient norm, uniformly for all coefficients. -/
theorem RiemannianHodgeContract.eventually_atInfinity_physicalProjectedNegativeEnergy
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity,
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (q : poleOpen p),
        q.val = C.chart.symm (poleInversion x) ∧
        let t := (d.scale q.val).conformal (e.logFactor q)
        let Q := invertedCartesianGram g C x
        let b := d.physicalProjectedNegativeFrame C x hx hC
        (∀ i j, t.formMetric (b i) (b j) = cartesianNegativeTargetGram Q i j) ∧
        ∀ c : Fin 3 → ℝ, let β := ∑ i, c i • b i
          cartesianEnergy c / 2 ≤ t.formMetric β β ∧ t.formMetric β β ≤ 2 * cartesianEnergy c := by
  have hz : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hc : C.chart.symm 0 = p := C.pole_eq_zero ▸ C.chart.left_inv C.pole_mem
  have hlim : Tendsto (fun x : PoleModel => C.chart.symm (poleInversion x)) poleCoordinateInfinity (𝓝 p) := by
    have hh := (C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds hz)).continuousAt.tendsto
    rw [hc] at hh
    exact hh.comp poleInversion_tendsto_zero_at_infinity
  filter_upwards [d.eventually_atInfinity_invertedProjection_eq_cartesian C e F hn hpos,
    hlim.eventually (eventually_comap.mp (d.eventually_invertedFormMetric_eq_minors C e)),
    markedNegativeTargetContraction_bounds g C F hn ho] with x hp hm hb
  obtain ⟨hx, hC, hp⟩ := hp
  have hne : C.chart.symm (poleInversion x) ≠ p := by
    intro h
    have hy := (C.chart.right_inv hC).symm.trans ((congrArg C.chart h).trans C.pole_eq_zero)
    have hnorm := norm_poleInversion x
    rw [hy, norm_zero] at hnorm
    exact (inv_ne_zero (norm_ne_zero_iff.mpr hx)) hnorm.symm
  let q : poleOpen p := ⟨C.chart.symm (poleInversion x), hne⟩
  let Q := invertedCartesianGram g C x
  let S := d.invertedFormStar C x hx hC
  let t := (d.scale q.val).conformal (e.logFactor q)
  let v := fun i => negativeHodgeProjection S (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis i))
  let B := d.invertedFormMetric C x hx hC (e.logFactor q)
  have hcoord : poleInversion (C.chart q.val) = x :=
    (congrArg poleInversion (C.chart.right_inv hC)).trans (poleInversion_involutive x)
  have hm' := hm q rfl
  dsimp only at hm'
  rw [hcoord] at hm'
  obtain ⟨hx', hC', hmc⟩ := hm'
  have hB (i j : Fin 6) : B (flatCartesianWedgeForm i) (flatCartesianWedgeForm j) =
      cartesianExteriorCometric Q i j := hmc i j
  have hproj (i : Fin 3) : flatCoordinateFormEquiv (v i) =
      cartesianEndNegativePart Q (flatCoordinatePositiveBasis i) := by
    rw [show v i = negativeHodgeProjection S (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis i)) from rfl,
      hp, flatCoordinateFormEquiv.apply_symm_apply]
  let b := d.physicalProjectedNegativeFrame C x hx hC
  have hgram (i j : Fin 3) : t.formMetric (b i) (b j) = cartesianNegativeTargetGram Q i j := by
    change B (v i) (v j) = _
    rw [formPairing_eq_exteriorContraction B Q hB, hproj i, hproj j]
    rfl
  refine ⟨hx, hC, q, rfl, hgram, fun c => ?_⟩
  have heq : t.formMetric (∑ i, c i • b i) (∑ i, c i • b i) =
      cartesianContraction (cartesianNegativeTargetGram Q) c := by
    change t.formMetric.toContinuousLinearMap (∑ i, c i • b i) (∑ i, c i • b i) = _
    rw [framePairing_eq_contraction]
    congr 1
    funext i j
    exact hgram i j
  change cartesianEnergy c / 2 ≤ t.formMetric (∑ i, c i • b i) (∑ i, c i • b i) ∧
    t.formMetric (∑ i, c i • b i) (∑ i, c i • b i) ≤ 2 * cartesianEnergy c
  rw [heq]
  exact hb c

/-- The reconstructed three coefficients of the actual gauge expression give
uniform two-sided control of the original physical two-form norm. -/
theorem RiemannianHodgeContract.eventually_atInfinity_negativeGaugeEnergy
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity,
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (q : poleOpen p),
        q.val = C.chart.symm (poleInversion x) ∧
        ∀ a : DifferentialForm I (poleOpen p) 1,
          let t := (d.scale q.val).conformal (e.logFactor q)
          let Q := invertedCartesianGram g C x
          let u := C.invertedFormPullback x hx hC (DifferentialForm.exteriorDerivative a q)
          let c := cartesianChiralOutput Q (flatCoordinateFormEquiv u)
          let β := (poleGaugeOperator I d e.logFactor e.smooth_logFactor a q).2
          cartesianEnergy c / 2 ≤ t.formMetric β β ∧ t.formMetric β β ≤ 2 * cartesianEnergy c := by
  filter_upwards [d.eventually_atInfinity_physicalProjectedNegativeEnergy C e F hn ho hpos,
    d.eventually_atInfinity_chiralOutput_reconstructs C e F hn ho hpos] with x hB hR
  obtain ⟨hx, hC, q, hq, _, henergy⟩ := hB
  obtain ⟨hx', hC', _, hreconstruct⟩ := hR
  refine ⟨hx, hC, q, hq, fun a => ?_⟩
  let A := C.invertedFormPullback x hx hC
  let u := A (DifferentialForm.exteriorDerivative a q)
  let c := cartesianChiralOutput (invertedCartesianGram g C x) (flatCoordinateFormEquiv u)
  let β := (poleGaugeOperator I d e.logFactor e.smooth_logFactor a q).2
  have hβ : A β = Real.sqrt 2 • negativeHodgeProjection (d.invertedFormStar C x hx hC) u := by
    change A ((d.scale q.val).normalizedNegativePart (DifferentialForm.exteriorDerivative a q)) = _
    rw [hq]
    exact d.invertedFormProjection_normalized C x hx hC (DifferentialForm.exteriorDerivative a q)
  have heq : β = ∑ i, c i • d.physicalProjectedNegativeFrame C x hx hC i := by
    apply A.injective
    rw [hβ, hreconstruct u, map_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [map_smul]
    change c i • _ = c i • A (A.symm (negativeHodgeProjection (d.invertedFormStar C x hx hC)
      (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis i))))
    rw [A.apply_symm_apply]
  let t := (d.scale q.val).conformal (e.logFactor q)
  change cartesianEnergy c / 2 ≤ t.formMetric β β ∧ t.formMetric β β ≤ 2 * cartesianEnergy c
  rw [heq]
  exact henergy c

end Marked

end SmoothPoincare.MasterTwo
