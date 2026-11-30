import SmoothPoincare.MasterTwo.WeightedCompactPoleTests
import Mathlib.Geometry.Manifold.PartitionOfUnity
import DifferentialGeometry.Tensor.Exterior.Leibniz
import DifferentialGeometry.Tensor.Exterior.ZeroForm

/-! # The tested wedge in the original compact pole chart
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602547e459b0f671792466ac364995da1868. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set Metric
open scoped Bundle Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

private abbrev ChartCovector := PoleModel →L[ℝ] ℝ
private local instance : NormedAddCommGroup (ChartCovector →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private abbrev OneForm := PoleModel [⋀^Fin 1]→L[ℝ] ℝ
private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

private def oneFormFromCovector : ChartCovector ≃ₗᵢ[ℝ] OneForm :=
  ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1)

private def cutoffWedgeTensor (C : SmoothPoleChart I M p) (a : DifferentialForm I M 1)
    (x : PoleModel) : ChartCovector →L[ℝ] PoleTwoForm :=
  let q := C.chart.symm x
  let D : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘(ℝ, PoleModel) C.chart q
  ((ContinuousAlternatingMap.wedgeProductL (m := 1) (n := 1)
    (ContinuousLinearMap.mul ℝ ℝ)).flip (a q)).comp
    (oneFormFromCovector.toContinuousLinearEquiv.toContinuousLinearMap.comp
      ((ContinuousLinearMap.compL ℝ PoleModel PoleModel ℝ).flip D))

/-- The physical norm in the given compact metric, evaluated at the point of
the original pole chart. The two-form can have an arbitrary value at the pole. -/
def compactPoleTestFormNorm (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (β : M → PoleTwoForm) (x : PoleModel) : ℝ :=
  let q := C.chart.symm x
  Real.sqrt ((d.scale q).formMetric (β q) (β q))

/-- The coefficient of the uncut exterior derivative of the actual smooth test one-form. -/
def compactPoleTestBulk (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (a : DifferentialForm I M 1) (β : M → PoleTwoForm)
    (x : PoleModel) : ℝ :=
  let q := C.chart.symm x
  (d.scale q).formWedge (a.exteriorDerivative q) (β q)

open Classical in
/-- The signed coefficient of the cutoff derivative. Off the closed chart ball
it is extended by zero, since the physical chart measure is restricted to the ball. -/
def compactPoleTestCoefficient (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) (R : ℝ) (a : DifferentialForm I M 1)
    (β : M → PoleTwoForm) (x : PoleModel) : (PoleModel →L[ℝ] ℝ) →L[ℝ] ℝ :=
  if x ∈ closedBall 0 R then
    let q := C.chart.symm x
    ((d.scale q).formWedge.toContinuousLinearMap.flip (β q)).comp (cutoffWedgeTensor C a x)
  else 0

omit [I.Boundaryless] [T2Space M] in
/-- On the ball the coefficient is the positively signed top coefficient of
the chart covector wedged on the left of the test one-form, then with β. -/
theorem compactPoleTestCoefficient_apply (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M p) {R : ℝ} (a : DifferentialForm I M 1)
    (β : M → PoleTwoForm) {x : PoleModel} (hx : x ∈ closedBall 0 R) (ξ : PoleModel →L[ℝ] ℝ) :
    let q := C.chart.symm x
    let D : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘(ℝ, PoleModel) C.chart q
    compactPoleTestCoefficient d C R a β x ξ =
      (d.scale q).formWedge
        (ContinuousAlternatingMap.wedgeProduct
          (ContinuousAlternatingMap.ofSubsingletonLIE (0 : Fin 1) (ξ.comp D))
          (a q) (ContinuousLinearMap.mul ℝ ℝ)) (β q) := by
  dsimp only
  rw [compactPoleTestCoefficient, ite_eq_left hx]
  rfl

private theorem abs_formWedge_le (t : PoleFibreScale) (α β : PoleTwoForm) :
    |t.formWedge α β| ≤
      Real.sqrt (t.formMetric α α) * Real.sqrt (t.formMetric β β) := by
  have cs (a b : PoleTwoForm) : |t.formMetric a b| ≤
      Real.sqrt (t.formMetric a a) * Real.sqrt (t.formMetric b b) := by
    by_cases hb : b = 0
    · simp [hb]
    have hbb := t.formMetric_pos b hb
    let c := t.formMetric a b / t.formMetric b b
    have hp := t.formMetric_nonneg (a - c • b)
    simp only [map_sub, map_smul, sub_apply,
      smul_apply, smul_eq_mul,
      t.formMetric_symm b a] at hp
    have hc : c * t.formMetric b b = t.formMetric a b :=
      div_mul_cancel₀ _ hbb.ne'
    have hsq : (t.formMetric a b)^2 ≤ t.formMetric a a * t.formMetric b b := by
      have hd : 0 ≤ (t.formMetric a a - c * t.formMetric a b) * t.formMetric b b := by
        apply mul_nonneg _ hbb.le
        nlinarith only [hp, congrArg (c * ·) hc]
      calc
        _ = c * t.formMetric a b * t.formMetric b b := by
          rw [mul_right_comm c _ _, hc, pow_two]
        _ ≤ _ := by linarith only [hd]
    apply le_of_sq_le_sq _ (mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))
    simpa only [sq_abs, mul_pow, Real.sq_sqrt (t.formMetric_nonneg a),
      Real.sq_sqrt hbb.le] using hsq
  have hw : t.formWedge α β = t.formMetric (t.formStar α) β :=
    DFunLike.congr_fun (t.formMetric_formStar α).symm β
  rw [hw]
  simpa only [t.formStar_symmetric α (t.formStar α), t.formStar_formStar] using
    cs (t.formStar α) β

omit [I.Boundaryless] [T2Space M] in
private theorem continuous_test_energy (d : RiemannianHodgeContract I g ν p s)
    (b : DifferentialForm I M 2) :
    Continuous (fun q => Real.sqrt ((d.scale q).formMetric (b q) (b q))) :=
  Real.continuous_sqrt.comp <| ContMDiff.continuous (I := I) (I' := 𝓘(ℝ)) (n := ∞) <| by
    intro q₀
    let E := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) q₀
    have hq₀ : q₀ ∈ E.baseSet := mem_baseSet_trivializationAt _ _ _
    have hb := (Bundle.Trivialization.contMDiffAt_section_iff E hq₀).mp (b.contMDiff_toFun q₀)
    apply (((d.smoothPairings.metric q₀).clm_apply hb).clm_apply hb).congr_of_eventuallyEq
    filter_upwards [E.open_baseSet.mem_nhds hq₀] with q hq
    symm
    change localFormMetric I d.scale q₀ q (E ⟨q, b q⟩).2 (E ⟨q, b q⟩).2 =
      (d.scale q).formMetric (b q) (b q)
    have he : E.symmL ℝ q (E ⟨q, b q⟩).2 = b q := by
      rw [E.symmL_apply hq]
      exact E.symm_apply_apply_mk hq (b q)
    rw [localFormMetric, pullPairing_apply]
    change (d.scale q).formMetric (E.symmL ℝ q (E ⟨q, b q⟩).2)
      (E.symmL ℝ q (E ⟨q, b q⟩).2) = _
    rw [he]

omit [I.Boundaryless] in
/-- The original chart has a smooth continuation agreeing with it near the closed ball. -/
theorem exists_compactPoleChartContinuation [SigmaCompactSpace M]
    (C : SmoothPoleChart I M p) {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) :
    ∃ κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯,
      ∀ x ∈ closedBall (0 : PoleModel) R, κ =ᶠ[𝓝 (C.chart.symm x)] C.chart := by
  let U := C.chart.source
  let K := C.chart.symm '' closedBall (0 : PoleModel) R
  have hUo : IsOpen U := C.chart.open_source
  have hK : IsCompact K := (isCompact_closedBall (0 : PoleModel) R).image_of_continuousOn
    (C.chart.symm.contMDiffOn.continuousOn.mono hR)
  have hKU : K ⊆ U := by
    rintro _ ⟨x, hx, rfl⟩
    exact C.chart.map_target (hR hx)
  let : LocallyCompactSpace M := Manifold.locallyCompact_of_finiteDimensional I
  obtain ⟨ψ, h₀, h₁, _⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed I hUo.isClosed_compl hK.isClosed
    (disjoint_left.mpr (fun _ hx h' => hx (hKU h'))) (n := (⊤ : ℕ∞))
  let κ : M → PoleModel := fun q => ψ q • C.chart q
  have hκ : ContMDiff I 𝓘(ℝ, PoleModel) ∞ κ := by
    intro q
    by_cases hq : q ∈ U
    · exact (ψ.contMDiff q).smul (C.chart.contMDiffOn.contMDiffAt (hUo.mem_nhds hq))
    · apply (contMDiffAt_const (c := (0 : PoleModel))).congr_of_eventuallyEq
      filter_upwards [(nhds_le_nhdsSet (show q ∈ Uᶜ from hq)) h₀] with y hy
      simp [κ, hy]
  refine ⟨⟨κ, hκ⟩, fun x hx => ?_⟩
  filter_upwards [(nhds_le_nhdsSet (mem_image_of_mem C.chart.symm hx)) h₁] with y hy
  exact (show ψ y • C.chart y = C.chart y by rw [hy, one_smul])

omit [T2Space M] in
private theorem cutoffWedgeTensor_eq (C : SmoothPoleChart I M p) (a : DifferentialForm I M 1)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯) (ξ : ChartCovector) (x : PoleModel)
    (hκ : κ =ᶠ[𝓝 (C.chart.symm x)] C.chart) :
    cutoffWedgeTensor C a x ξ =
      DifferentialForm.wedge
        (DifferentialForm.exteriorDerivative (DifferentialForm.ofFunction
          (fun q => ξ (κ q)) (ξ.contMDiff.comp κ.contMDiff))) a (C.chart.symm x) := by
  let q := C.chart.symm x
  let D : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘(ℝ, PoleModel) C.chart q
  let h := ξ.contMDiff.comp κ.contMDiff
  change ContinuousAlternatingMap.wedgeProduct (oneFormFromCovector (ξ.comp D)) (a q)
    (ContinuousLinearMap.mul ℝ ℝ) = ContinuousAlternatingMap.wedgeProduct
      (DifferentialForm.exteriorDerivative (DifferentialForm.ofFunction (fun q => ξ (κ q)) h) q)
      (a q) (ContinuousLinearMap.mul ℝ ℝ)
  congr 1
  change oneFormFromCovector (ξ.comp D) =
    DifferentialForm.exteriorDerivative (DifferentialForm.ofFunction (fun q => ξ (κ q)) h) q
  apply ContinuousAlternatingMap.ext
  intro v
  change ξ (D (v 0)) = _
  have he : v = fun _ => v 0 := funext fun i => congrArg v (Subsingleton.elim i 0)
  rw [he]
  change ξ (D (v 0)) = ((DifferentialForm.ofFunction
    (fun q => ξ (κ q)) h).exteriorDerivative q).toFun (fun _ : Fin 1 => v 0)
  refine (Eq.trans (DifferentialForm.exteriorDerivative_ofFunction_apply
    (fun q => ξ (κ q)) h q (v 0)) ?_).symm
  have hd := mfderiv_comp (I := I) (I' := 𝓘(ℝ, PoleModel)) (I'' := 𝓘(ℝ)) q
    ((ξ.contMDiff (n := ∞)).mdifferentiableAt (by simp))
    (κ.contMDiff.mdifferentiableAt (by simp))
  rw [show mvfderiv I (fun q => ξ (κ q)) q = _ from hd,
    mfderiv_eq_fderiv, ContinuousLinearMap.fderiv, hκ.mfderiv_eq]
  rfl

private theorem chartCovector_expansion (ξ : ChartCovector) :
    ξ = ∑ j : Fin 4, ξ (EuclideanSpace.basisFun (Fin 4) ℝ j) • EuclideanSpace.proj j := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  ext x
  have hx : x = ∑ j, x j • b j := (b.sum_repr x).symm
  conv_lhs => rw [hx]
  simp only [map_sum, map_smul, sum_apply, smul_apply,
    EuclideanSpace.proj, smul_eq_mul]
  exact Finset.sum_congr rfl (fun j _ => mul_comm _ _)

/-- Uniform bounds on the signed bulk and cutoff coefficients in the same
physical two-form norm. The constants depend on the chart and test, and
apply to every tested two-form. -/
theorem compactPoleTestCoefficients_bound [SigmaCompactSpace M]
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target) (a : DifferentialForm I M 1) :
    ∃ A ≥ (0 : ℝ), ∃ L ≥ (0 : ℝ), ∀ (β : M → PoleTwoForm),
      (∀ x, ‖compactPoleTestCoefficient d C R a β x‖ ≤ A * compactPoleTestFormNorm d C β x) ∧
      ∀ x ∈ closedBall (0 : PoleModel) R,
        ‖compactPoleTestBulk d C a β x‖ ≤ L * compactPoleTestFormNorm d C β x := by
  obtain ⟨κ, hκ⟩ := exists_compactPoleChartContinuation C hR
  let b (j : Fin 4) : DifferentialForm I M 2 :=
    DifferentialForm.wedge (DifferentialForm.exteriorDerivative
      (DifferentialForm.ofFunction (fun q => EuclideanSpace.proj j (κ q))
        ((EuclideanSpace.proj j).contMDiff.comp κ.contMDiff))) a
  let E (b' : DifferentialForm I M 2) (x : PoleModel) : ℝ :=
    let q := C.chart.symm x
    Real.sqrt ((d.scale q).formMetric (b' q) (b' q))
  have hE (b' : DifferentialForm I M 2) : ∃ K ≥ (0 : ℝ),
      ∀ x ∈ closedBall (0 : PoleModel) R, E b' x ≤ K := by
    have hc : ContinuousOn (E b') (closedBall (0 : PoleModel) R) :=
      (continuous_test_energy d b').comp_continuousOn
        (C.chart.symm.contMDiffOn.continuousOn.mono hR)
    obtain ⟨K, hK⟩ := (isCompact_closedBall (0 : PoleModel) R).bddAbove_image hc
    exact ⟨max 0 K, le_max_left .., fun x hx =>
      (hK (mem_image_of_mem _ hx)).trans (le_max_right ..)⟩
  choose B hB hBb using fun j => hE (b j)
  obtain ⟨L, hL, hLb⟩ := hE a.exteriorDerivative
  let A := ∑ j, B j
  have hA : 0 ≤ A := Finset.sum_nonneg fun j _ => hB j
  refine ⟨A, hA, L, hL, fun β => ⟨?_, ?_⟩⟩
  · intro x
    have hv : 0 ≤ compactPoleTestFormNorm d C β x := Real.sqrt_nonneg _
    by_cases hx : x ∈ closedBall (0 : PoleModel) R
    · let T := compactPoleTestCoefficient d C R a β x
      have hcol (j : Fin 4) : ‖T (EuclideanSpace.proj j)‖ ≤ B j * compactPoleTestFormNorm d C β x := by
        have hq : T (EuclideanSpace.proj j) =
            (d.scale (C.chart.symm x)).formWedge (cutoffWedgeTensor C a x (EuclideanSpace.proj j))
              (β (C.chart.symm x)) := compactPoleTestCoefficient_apply d C a β hx _
        rw [hq, cutoffWedgeTensor_eq C a κ _ x (hκ x hx), Real.norm_eq_abs]
        exact (abs_formWedge_le _ _ _).trans (mul_le_mul_of_nonneg_right (hBb j x hx) hv)
      apply T.opNorm_le_bound (mul_nonneg hA hv)
      intro ξ
      conv_lhs => rw [chartCovector_expansion ξ]
      simp only [map_sum, map_smul]
      calc
        _ ≤ ∑ j : Fin 4, ‖ξ (EuclideanSpace.basisFun (Fin 4) ℝ j) • T (EuclideanSpace.proj j)‖ :=
          norm_sum_le _ _
        _ ≤ ∑ j : Fin 4, (‖ξ‖ * (B j * compactPoleTestFormNorm d C β x)) := by
          apply Finset.sum_le_sum
          intro j _
          rw [norm_smul]
          apply mul_le_mul _ (hcol j) (norm_nonneg _) (norm_nonneg _)
          simpa only [(EuclideanSpace.basisFun (Fin 4) ℝ).orthonormal.norm_eq_one j, mul_one] using
            ξ.le_opNorm (EuclideanSpace.basisFun (Fin 4) ℝ j)
        _ = _ := by
          dsimp only [A]
          rw [Finset.sum_mul, ← Finset.mul_sum, mul_comm]
    · have heq : compactPoleTestCoefficient d C R a β x = 0 := by
        rw [compactPoleTestCoefficient, ite_eq_right hx]
      rw [heq, norm_zero]
      exact mul_nonneg hA hv
  · intro x hx
    rw [compactPoleTestBulk, Real.norm_eq_abs]
    exact (abs_formWedge_le _ _ _).trans
      (mul_le_mul_of_nonneg_right (hLb x hx) (Real.sqrt_nonneg _))

/-- The compact-chart weighted removal argument specialized to the wedge of
the given two-form with the derivative of a genuine smooth one-form test.
The cut equation concerns the punctured distribution on this chart. -/
theorem compactPoleBallVolume_wedge_test [SigmaCompactSpace M]
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) {R K : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (hK : ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K)
    (a : DifferentialForm I M 1) (β : M → PoleTwoForm)
    (hv : Integrable (fun x => ‖x‖ * (compactPoleTestFormNorm d C β x)^2)
      (compactPoleBallVolume g C R))
    (hf : AEStronglyMeasurable (compactPoleTestBulk d C a β) (compactPoleBallVolume g C R))
    (hmeas : ∀ ε > 0, AEStronglyMeasurable
      (fun x => compactPoleTestCoefficient d C R a β x (fderiv ℝ (compactPoleCutoff ε) x))
      ((compactPoleBallVolume g C R).restrict (flatCutoffAnnulus ε)))
    (hcut : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      (∫ x, compactPoleCutoff ε x • compactPoleTestBulk d C a β x ∂compactPoleBallVolume g C R) +
      (∫ x in flatCutoffAnnulus ε, compactPoleTestCoefficient d C R a β x
        (fderiv ℝ (compactPoleCutoff ε) x) ∂compactPoleBallVolume g C R) = 0) :
    Integrable (compactPoleTestBulk d C a β) (compactPoleBallVolume g C R) ∧
      (∫ x, compactPoleTestBulk d C a β x ∂compactPoleBallVolume g C R) = 0 := by
  obtain ⟨A, hA, L, hL, hBounds⟩ := compactPoleTestCoefficients_bound d C hR a
  have hball : ∀ᵐ x ∂compactPoleBallVolume g C R, x ∈ ball (0 : PoleModel) R :=
    (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem measurableSet_ball)
  exact compactPoleBallVolume_weak_test g C hK hA hL (compactPoleTestFormNorm d C β)
    (compactPoleTestBulk d C a β) (compactPoleTestCoefficient d C R a β) hv hf
    (hball.mono fun x hx => (hBounds β).2 x (ball_subset_closedBall hx))
    (hBounds β).1 hmeas hcut

omit [I.Boundaryless] [T2Space M] in
private theorem zeroForm_wedge_apply {k : ℕ} (φ : C^∞⟮I, M; ℝ⟯)
    (a : DifferentialForm I M k) (q : M) :
    DifferentialForm.reindex (finCongr (Nat.zero_add k))
      (DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a) q = φ q • a q := by
  classical
  let σ₀ : Equiv.Perm (Fin 0 ⊕ Fin k) := 1
  let e₀ : Equiv.Perm.ModSumCongr (Fin 0) (Fin k) := Quotient.mk'' σ₀
  have he₀ : ∀ e : Equiv.Perm.ModSumCongr (Fin 0) (Fin k), e = e₀ := by
    intro e
    refine Quotient.inductionOn' e fun σ => ?_
    apply Quotient.sound'
    rw [QuotientGroup.leftRel_apply]
    exact Equiv.Perm.mem_sumCongrHom_range_of_perm_mapsTo_inl
      (fun _ ⟨i, _⟩ => Fin.elim0 i)
  apply ContinuousAlternatingMap.ext
  intro v
  change ContinuousAlternatingMap.wedgeProduct (DifferentialForm.ofFunctionMap φ q) (a q)
    (ContinuousLinearMap.mul ℝ ℝ) (v ∘ finCongr (Nat.zero_add k)) = (φ q • a q).toFun v
  rw [ContinuousAlternatingMap.wedge_product_mul, ContinuousAlternatingMap.uncurryFinAdd,
    ContinuousAlternatingMap.domDomCongr_apply, ContinuousAlternatingMap.uncurrySum_apply,
    sum_apply, Finset.sum_eq_single e₀ (fun e _ h => (h (he₀ e)).elim) (by simp)]
  change ContinuousAlternatingMap.uncurrySum.summand _ (Quotient.mk'' σ₀)
    ((v ∘ finCongr (Nat.zero_add k)) ∘ finSumFinEquiv) = _
  rw [ContinuousAlternatingMap.uncurrySum_summand_eval]
  have hv : (fun i : Fin k => ((v ∘ finCongr (Nat.zero_add k)) ∘ finSumFinEquiv) (σ₀ (Sum.inr i))) = v := by
    funext i
    change v (finCongr (Nat.zero_add k) (finSumFinEquiv (σ₀ (Sum.inr i)))) = v i
    apply congrArg v
    apply Fin.ext
    change 0 + (i : ℕ) = i
    exact Nat.zero_add _
  rw [hv]
  simp only [σ₀, map_one, one_smul]
  rfl

omit [T2Space M] in
private theorem exteriorDerivative_cutoffWedge (φ : C^∞⟮I, M; ℝ⟯) (a : DifferentialForm I M 1) :
    (DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a).exteriorDerivative =
      DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ).exteriorDerivative a +
        DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a.exteriorDerivative := by
  have h := DifferentialForm.exteriorDerivative_wedge (DifferentialForm.ofFunctionMap φ) a
  have hre : Fin.finAddFlipAssoc (m := 0) (p := 1) (n := 1) = Equiv.refl (Fin 2) := by
    ext i
    rfl
  rw [hre, DifferentialForm.reindex_refl] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 2)) _ = _ at h
  simpa only [DifferentialForm.reindex_refl, pow_zero, one_smul] using h

private theorem cutoffFunction_smooth (ε : ℝ) : ContDiff ℝ ∞ (compactPoleCutoff ε) :=
  compactPoleUnitCutoff_smooth.comp (contDiff_const_smul _)

private theorem cutoff_fderiv_zero_off_annulus {ε : ℝ} (hε : 0 < ε) {x : PoleModel}
    (hx : x ∉ flatCutoffAnnulus ε) : fderiv ℝ (compactPoleCutoff ε) x = 0 := by
  have hside : ‖x‖ < ε ∨ 2 * ε < ‖x‖ := by
    simpa only [flatCutoffAnnulus, mem_ofPred_eq, not_and_or, not_le] using hx
  rcases hside with hinner | houter
  · have hlocal : compactPoleCutoff ε =ᶠ[𝓝 x] fun _ => 0 := by
      filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hinner] with y hy
      apply compactPoleUnitCutoff_inner
      rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hε.le), ← div_eq_inv_mul]
      exact (div_le_iff₀ hε).mpr (by simpa only [one_mul] using hy.le)
    rw [hlocal.fderiv_eq, fderiv_const_apply]
  · have hlocal : compactPoleCutoff ε =ᶠ[𝓝 x] fun _ => 1 := by
      filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds houter] with y hy
      apply compactPoleUnitCutoff_outer
      rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hε.le), ← div_eq_inv_mul]
      exact (le_div_iff₀ hε).mpr hy.le
    rw [hlocal.fderiv_eq, fderiv_const_apply]

omit [T2Space M] in
/-- A smooth continuation of the chart gives the original radial cutoff on
the ball. In the tested exterior derivative the cutoff covector occurs on
the left, with a plus sign. -/
theorem compactPoleTestCutoff_apply
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) {R : ℝ}
    (a : DifferentialForm I M 1) (β : M → PoleTwoForm)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯)
    {x : PoleModel} (hx : x ∈ closedBall 0 R) (ht : x ∈ C.chart.target)
    (hκ : κ =ᶠ[𝓝 (C.chart.symm x)] C.chart) (ε : ℝ) :
    let q := C.chart.symm x
    let φ : C^∞⟮I, M; ℝ⟯ := ⟨fun q => compactPoleCutoff ε (κ q),
      (cutoffFunction_smooth ε).contMDiff.comp κ.contMDiff⟩
    (d.scale q).formWedge
      ((DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a).exteriorDerivative q) (β q) =
      compactPoleCutoff ε x * compactPoleTestBulk d C a β x +
      compactPoleTestCoefficient d C R a β x (fderiv ℝ (compactPoleCutoff ε) x) := by
  dsimp only
  let q := C.chart.symm x
  let F := compactPoleCutoff ε
  let φ : C^∞⟮I, M; ℝ⟯ := ⟨fun q => F (κ q), (cutoffFunction_smooth ε).contMDiff.comp κ.contMDiff⟩
  have hκq : κ q = x := hκ.eq_of_nhds.trans (C.chart.right_inv ht)
  have hφq : φ q = F x := congrArg F hκq
  have he : (DifferentialForm.ofFunctionMap φ).exteriorDerivative q =
      oneFormFromCovector ((fderiv ℝ F x).comp (mfderiv I 𝓘(ℝ, PoleModel) C.chart q)) := by
    apply ContinuousAlternatingMap.ext
    intro v
    have he : v = fun _ => v 0 := funext fun i => congrArg v
      (show (i : Fin 1) = 0 from Subsingleton.elim (α := Fin 1) i 0)
    rw [he]
    refine (DifferentialForm.exteriorDerivative_ofFunction_apply φ φ.contMDiff q (v 0)).trans ?_
    have hd := mfderiv_comp (I := I) (I' := 𝓘(ℝ, PoleModel)) (I'' := 𝓘(ℝ)) q
      ((cutoffFunction_smooth ε).contMDiff.mdifferentiableAt (by simp))
      (κ.contMDiff.mdifferentiableAt (by simp))
    rw [show mvfderiv I φ q = _ from hd, mfderiv_eq_fderiv, hκq, hκ.mfderiv_eq]
    rfl
  change (d.scale q).formWedge
    ((DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a).exteriorDerivative q) (β q) = _
  have hscalar := zeroForm_wedge_apply φ a.exteriorDerivative q
  have hre : finCongr (Nat.zero_add 2) = Equiv.refl (Fin 2) := by
    ext i
    rfl
  rw [hre, DifferentialForm.reindex_refl] at hscalar
  rw [exteriorDerivative_cutoffWedge, DifferentialForm.add_apply, hscalar, hφq,
    compactPoleTestCoefficient_apply d C a β hx]
  change (d.scale q).formWedge
    (ContinuousAlternatingMap.wedgeProduct ((DifferentialForm.ofFunctionMap φ).exteriorDerivative q)
      (a q) (ContinuousLinearMap.mul ℝ ℝ) + F x • a.exteriorDerivative q) (β q) = _
  rw [he]
  simp only [map_add, map_smul, add_apply, smul_apply, smul_eq_mul, compactPoleTestBulk]
  exact add_comm _ _

/-- The compact-chart limit from the integral of the actual cutoff test.
The cutoff weak identity remains a premise on the puncture. -/
theorem compactPoleBallVolume_wedge_test_of_cutoff [SigmaCompactSpace M]
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) {R K : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (hK : ∀ x ∈ closedBall (0 : PoleModel) R, compactPoleJacobian g C x ≤ K)
    (a : DifferentialForm I M 1) (β : M → PoleTwoForm)
    (κ : C^∞⟮I, M; 𝓘(ℝ, PoleModel), PoleModel⟯)
    (hκ : ∀ x ∈ closedBall (0 : PoleModel) R, κ =ᶠ[𝓝 (C.chart.symm x)] C.chart)
    (hv : Integrable (fun x => ‖x‖ * (compactPoleTestFormNorm d C β x)^2)
      (compactPoleBallVolume g C R))
    (hf : AEStronglyMeasurable (compactPoleTestBulk d C a β) (compactPoleBallVolume g C R))
    (hmeas : ∀ ε > 0, AEStronglyMeasurable
      (fun x => compactPoleTestCoefficient d C R a β x (fderiv ℝ (compactPoleCutoff ε) x))
      ((compactPoleBallVolume g C R).restrict (flatCutoffAnnulus ε)))
    (hcut : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      let φ : C^∞⟮I, M; ℝ⟯ := ⟨fun q => compactPoleCutoff ε (κ q),
        (cutoffFunction_smooth ε).contMDiff.comp κ.contMDiff⟩
      (∫ x, let q := C.chart.symm x
        (d.scale q).formWedge
          ((DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a).exteriorDerivative q) (β q)
        ∂compactPoleBallVolume g C R) = 0) :
    Integrable (compactPoleTestBulk d C a β) (compactPoleBallVolume g C R) ∧
      (∫ x, compactPoleTestBulk d C a β x ∂compactPoleBallVolume g C R) = 0 := by
  let μ := compactPoleBallVolume g C R
  let v := compactPoleTestFormNorm d C β
  let f := compactPoleTestBulk d C a β
  let T := compactPoleTestCoefficient d C R a β
  obtain ⟨A, hA, L, hL, hBounds⟩ := compactPoleTestCoefficients_bound d C hR a
  obtain ⟨hp, hinv, _⟩ := compactPoleBallVolume_cutoff_estimates g C hK
  obtain ⟨B, hB, hderiv⟩ := compactPoleCutoff_derivative_bound
  have hball : ∀ᵐ x ∂μ, x ∈ closedBall (0 : PoleModel) R :=
    (withDensity_absolutelyContinuous _ _).ae_le
      ((ae_restrict_mem measurableSet_ball).mono fun _ hx => ball_subset_closedBall hx)
  have hfi : Integrable f μ :=
    midpoint_integrable_of_compact_mass μ hL hp hv hinv hf
      (hball.mono fun x hx => (hBounds β).2 x hx)
  refine compactPoleBallVolume_wedge_test d C hR hK a β hv hf hmeas ?_
  filter_upwards [self_mem_nhdsWithin, hcut] with ε hε hc
  have hpos : 0 < ε := hε
  let S := flatCutoffAnnulus ε
  let err : PoleModel → ℝ := fun x => T x (fderiv ℝ (compactPoleCutoff ε) x)
  have hfiχ : Integrable (fun x => compactPoleCutoff ε x • f x) μ := by
    refine hfi.norm.mono' ((cutoffFunction_smooth ε).continuous.measurable.aestronglyMeasurable.smul
      hfi.aestronglyMeasurable) (Eventually.of_forall fun x => ?_)
    have hn : 0 ≤ compactPoleCutoff ε x := Real.smoothTransition.nonneg _
    rw [norm_smul, Real.norm_of_nonneg hn]
    exact mul_le_of_le_one_left (norm_nonneg _) (Real.smoothTransition.le_one _)
  have herr : Integrable err (μ.restrict S) := by
    refine midpoint_integrable_of_compact_mass _ (K := A * (B / ε)) (by positivity)
      (Measure.restrict_le_self.absolutelyContinuous.ae_le hp) hv.restrict hinv.restrict
      (hmeas ε hpos) (Eventually.of_forall fun x => ?_)
    calc
      ‖err x‖ ≤ ‖T x‖ * ‖fderiv ℝ (compactPoleCutoff ε) x‖ := (T x).le_opNorm _
      _ ≤ (A * v x) * (B / ε) := mul_le_mul ((hBounds β).1 x) (hderiv ε hpos x)
        (norm_nonneg _) (mul_nonneg hA (Real.sqrt_nonneg _))
      _ = _ := by ring
  have herr' : Integrable (S.indicator err) μ :=
    (integrable_indicator_iff (measurableSet_flatCutoffAnnulus ε)).2 herr
  have heq : ∀ᵐ x ∂μ,
      (let q := C.chart.symm x
       let φ : C^∞⟮I, M; ℝ⟯ := ⟨fun q => compactPoleCutoff ε (κ q),
         (cutoffFunction_smooth ε).contMDiff.comp κ.contMDiff⟩
       (d.scale q).formWedge
         ((DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a).exteriorDerivative q) (β q)) =
        compactPoleCutoff ε x • f x + S.indicator err x := by
    filter_upwards [hball] with x hx
    rw [compactPoleTestCutoff_apply d C a β κ hx (hR hx) (hκ x hx) ε]
    change _ = compactPoleCutoff ε x * f x + S.indicator err x
    congr 1
    by_cases hs : x ∈ S
    · rw [indicator_of_mem hs]
    · rw [indicator_of_notMem hs, cutoff_fderiv_zero_off_annulus hpos hs, map_zero]
  change (∫ x, compactPoleCutoff ε x • f x ∂μ) + (∫ x in S, err x ∂μ) = 0
  rw [← integral_indicator (measurableSet_flatCutoffAnnulus ε), ← integral_add hfiχ herr',
    ← integral_congr_ae heq]
  exact hc

end SmoothPoincare.MasterTwo
