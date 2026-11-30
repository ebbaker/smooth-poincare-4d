import SmoothPoincare.MasterTwo.CompactHodgeChartTests

/-! # Smooth localization of the two compact Hodge chart equations -/

noncomputable section
open DifferentialGeometry MeasureTheory Filter Set Metric
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p z : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M z}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "Pairing" => (PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))

private def compactHodgeFluxLinear (A : M → Pairing) (F : M → PoleTwoForm)
    (x : PoleModel) (η : Cov) : Cov →L[ℝ] ℝ :=
  let q := C.chart.symm x
  let D := mfderiv I 𝓘(ℝ, PoleModel) C.chart q
  let one := ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  compactPoleJacobian g C x • (A q).toContinuousLinearMap.flip (F q) ∘L
    ((ContinuousAlternatingMap.wedgeProductL (m := 1) (n := 1)
      (ContinuousLinearMap.mul ℝ ℝ)).flip (one (η.comp D))) ∘L
      one.toContinuousLinearEquiv.toContinuousLinearMap ∘L
      (ContinuousLinearMap.compL ℝ PoleModel PoleModel ℝ).flip D

private theorem compactHodgeFlux_eq_linear (A : M → Pairing) (F : M → PoleTwoForm)
    (x : PoleModel) (ξ η : Cov) :
    compactHodgeFlux g C A F x ξ η = compactHodgeFluxLinear (g := g) (C := C) A F x η ξ := rfl

/-- Scaling the frequency slot scales the original measured flux by the same real factor. -/
theorem compactHodgeFlux_smul_left (A : M → Pairing) (F : M → PoleTwoForm)
    (x : PoleModel) (r : ℝ) (ξ η : Cov) :
    compactHodgeFlux g C A F x (r • ξ) η = r * compactHodgeFlux g C A F x ξ η := by
  simp only [compactHodgeFlux_eq_linear, map_smul, smul_eq_mul]

private theorem covector_expand (ξ : Cov) :
    ξ = ∑ i : Fin 4, ξ (EuclideanSpace.basisFun (Fin 4) ℝ i) • EuclideanSpace.proj i := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  ext v
  conv_lhs => rw [← b.sum_repr v]
  simp only [map_sum, map_smul, sum_apply, smul_apply, EuclideanSpace.proj, smul_eq_mul]
  exact Finset.sum_congr rfl (fun i _ => mul_comm _ _)

/-- Constant-column integrability controls a smooth varying test covector, even when its
test function has support meeting the center or extends outside the ball. -/
theorem CompactHodgeChartTests.integrableOn_mul_flux_fderiv
    {A : M → Pairing} {F : M → PoleTwoForm} {R : ℝ} (ht : CompactHodgeChartTests g C R A F)
    {u ψ : PoleModel → ℝ} (hu : Continuous u) (hψ : ContDiff ℝ ∞ ψ) (η : Cov) :
    IntegrableOn (fun x => u x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η) (ball 0 R) := by
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  let c (i : Fin 4) (x : PoleModel) := u x * fderiv ℝ ψ x (b i)
  let K (i : Fin 4) (x : PoleModel) := compactHodgeFlux g C A F x (EuclideanSpace.proj i) η
  have hsum (x : PoleModel) : u x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η =
      ∑ i : Fin 4, c i x * K i x := by
    simp only [compactHodgeFlux_eq_linear, c, K]
    conv_lhs => rw [covector_expand (fderiv ℝ ψ x)]
    simp only [b, map_sum, map_smul, smul_eq_mul, Finset.mul_sum, mul_assoc]
  simp_rw [hsum]
  apply integrable_finsetSum
  intro i _
  have hCont : Continuous (c i) := hu.mul ((hψ.continuous_fderiv (by simp)).clm_apply continuous_const)
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : PoleModel) R).bddAbove_image hCont.norm.continuousOn
  exact (ht.1 (EuclideanSpace.proj i) η).bdd_mul hCont.aestronglyMeasurable
    ((ae_restrict_mem measurableSet_ball).mono fun _ hx => hB (mem_image_of_mem _ (ball_subset_closedBall hx)))

private theorem compactHodgeFlux_fderiv_mul (A : M → Pairing) (F : M → PoleTwoForm)
    {χ ψ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hψ : ContDiff ℝ ∞ ψ) (x : PoleModel) (η : Cov) :
    compactHodgeFlux g C A F x (fderiv ℝ (χ * ψ) x) η =
      χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η +
        ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η := by
  simp only [compactHodgeFlux_eq_linear,
    fderiv_mul ((hχ.differentiable (by simp)) x) ((hψ.differentiable (by simp)) x),
    map_add, map_smul, smul_eq_mul]

/-- The smooth cutoff localizes the weak chart equation. Both products are integrable on
the whole model and their identity holds for every smooth test function. -/
theorem CompactHodgeChartTests.localizedFlux
    {A : M → Pairing} {F : M → PoleTwoForm} {R : ℝ} (ht : CompactHodgeChartTests g C R A F)
    {χ ψ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ ball 0 R)
    (hψ : ContDiff ℝ ∞ ψ) (η : Cov) :
    Integrable (fun x => χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η) ∧
    Integrable (fun x => ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η) ∧
    (∫ x, χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η) =
      -(∫ x, ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η) := by
  let B := ball (0 : PoleModel) R
  let P := fun x => χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η
  let Q := fun x => ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η
  have hp : IntegrableOn P B := ht.integrableOn_mul_flux_fderiv hχ.continuous hψ η
  have hq : IntegrableOn Q B := ht.integrableOn_mul_flux_fderiv hψ.continuous hχ η
  have hzP : ∀ x ∉ B, P x = 0 := fun x hx => by
    change χ x * _ = 0
    rw [image_eq_zero_of_notMem_tsupport (fun h => hx (hs h)), zero_mul]
  have hzQ : ∀ x ∉ B, Q x = 0 := fun x hx => by
    have he : χ =ᶠ[𝓝 x] Function.const PoleModel (0 : ℝ) :=
      notMem_tsupport_iff_eventuallyEq.mp (fun h => hx (hs h))
    change ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η = 0
    rw [he.fderiv_eq, fderiv_const, Pi.zero_apply, compactHodgeFlux_eq_linear, map_zero, mul_zero]
  have hzero := ht.2 (χ * ψ) (hχ.mul hψ) (tsupport_mul_subset_left.trans hs) η
  rw [setIntegral_congr_fun measurableSet_ball (fun x _ => compactHodgeFlux_fderiv_mul A F hχ hψ x η)] at hzero
  change (∫ x in B, P x + Q x) = 0 at hzero
  rw [integral_add hp hq, setIntegral_eq_integral_of_forall_compl_eq_zero hzP,
    setIntegral_eq_integral_of_forall_compl_eq_zero hzQ] at hzero
  exact ⟨(integrableOn_iff_integrable_of_support_subset (fun x hx =>
    not_not.mp (fun h => hx (hzP x h)))).mp hp,
    (integrableOn_iff_integrable_of_support_subset (fun x hx =>
    not_not.mp (fun h => hx (hzQ x h)))).mp hq,
    eq_neg_iff_add_eq_zero.mpr hzero⟩

variable [I.Boundaryless] [T2Space M] [SigmaCompactSpace M]

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩

/-- Both original compact weak Hodge equations admit the same localization, with the
unchanged field, physical volume coefficient and chart. -/
theorem CompactPoleL1WeakNegative.localizedFlux {d : RiemannianHodgeContract I g ν p s}
    {F : M → PoleTwoForm} (h : CompactPoleL1WeakNegative d F)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (A : M → Pairing) (hA : A = (fun q => (d.scale q).formWedge) ∨ A = (fun q => (d.scale q).formMetric))
    {χ ψ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ ball 0 R)
    (hψ : ContDiff ℝ ∞ ψ) (η : Cov) :
    Integrable (fun x => χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η) ∧
    Integrable (fun x => ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η) ∧
    (∫ x, χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η) =
      -(∫ x, ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η) := by
  obtain ⟨hw, hm⟩ := h.chartTests C hR
  rcases hA with rfl | rfl
  · exact hw.localizedFlux hχ hs hψ η
  · exact hm.localizedFlux hχ hs hψ η

omit [I.Boundaryless] [T2Space M] [SigmaCompactSpace M] in
/-- Where a cutoff is one on a smaller open ball, the localized flux agrees with the
original one and the commutator vanishes pointwise, including at its center. -/
theorem compactHodgeFlux_localized_eq_and_error_zero_on_ball
    (A : M → Pairing) (F : M → PoleTwoForm) {χ ψ : PoleModel → ℝ} {r : ℝ}
    (hχ : EqOn χ (fun _ => 1) (ball 0 r)) {x : PoleModel} (hx : x ∈ ball 0 r) (ξ η : Cov) :
    χ x * compactHodgeFlux g C A F x ξ η = compactHodgeFlux g C A F x ξ η ∧
      ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η = 0 := by
  have he : χ =ᶠ[𝓝 x] Function.const PoleModel (1 : ℝ) := by
    filter_upwards [isOpen_ball.mem_nhds hx] with y hy using hχ hy
  exact ⟨by rw [hχ hx, one_mul], by
    rw [he.fderiv_eq, fderiv_const, Pi.zero_apply, compactHodgeFlux_eq_linear, map_zero, mul_zero]⟩

end SmoothPoincare.MasterTwo
