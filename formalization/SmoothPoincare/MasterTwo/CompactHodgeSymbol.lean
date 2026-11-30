import SmoothPoincare.MasterTwo.CompactHodgeChartTests
import SmoothPoincare.MasterTwo.PrimalTransposeColumns

/-! # The real symbol of the compact negative-form chart equation
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 6f2dc19b and the original compact chart flux tests. -/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set Metric
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false

/-- Testing a negative two-form against all wedges with a single nonzero
real covector separates it from zero. The sign uses the original fibre Hodge star. -/
theorem PoleFibreScale.negative_eq_zero_of_wedge_symbol (t : PoleFibreScale)
    {ξ : PoleCovector} (hξ : ξ ≠ 0) {B : PoleTwoForm} (hB : t.formStar B = -B)
    (hw : ∀ η, t.formWedge (physicalPrincipalWedge ξ η) B = 0) : B = 0 := by
  obtain ⟨η,hη⟩ := (t.physicalGaugePrincipalSymbol_bijective hξ).surjective
    (0, ⟨B,(t.mem_negativeForms B).mpr hB⟩)
  have h := (t.physicalGaugePrincipalSymbol_rows ξ η).2
  rw [hη] at h
  have hn := midpoint_normalized_pairing_eq_wedge t (physicalPrincipalWedge ξ η) B hB
  change B = t.normalizedNegativePart _ at h
  rw [← h, hw, mul_zero] at hn
  by_contra ne
  exact (t.formMetric_pos B ne).ne' hn

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "Cov" => (PoleModel →L[ℝ] ℝ)

omit [T2Space M] in
/-- Nonzero coordinate frequencies give an injective symbol on the actual
negative fibre at every point of the chart target, including its center. -/
theorem compactHodgeFlux_symbol_injective (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) {x : PoleModel} (hx : x ∈ C.chart.target)
    {ξ : Cov} (hξ : ξ ≠ 0) {F G : M → PoleTwoForm}
    (hF : (d.scale (C.chart.symm x)).formStar (F (C.chart.symm x)) = -F (C.chart.symm x))
    (hG : (d.scale (C.chart.symm x)).formStar (G (C.chart.symm x)) = -G (C.chart.symm x))
    (hflux : ∀ η : Cov, compactHodgeFlux g C (fun q => (d.scale q).formWedge) F x ξ η =
      compactHodgeFlux g C (fun q => (d.scale q).formWedge) G x ξ η) : F (C.chart.symm x) = G (C.chart.symm x) := by
  let q := C.chart.symm x
  let t := d.scale q
  let D : PoleModel ≃L[ℝ] PoleModel :=
    (C.chart.isLocalDiffeomorphAt _ _ _ (C.chart.map_target hx)).mfderivToContinuousLinearEquiv (by simp)
  let a := ξ.comp D.toContinuousLinearMap
  have ha : a.toLinearMap ≠ 0 := by
    intro hz
    apply hξ
    ext y
    have h := LinearMap.congr_fun hz (D.symm y)
    simpa [a] using h
  have hj : 0 < compactPoleJacobian g C x := by
    apply mul_pos _ (paramDensity_pos g (C.chart.symm.ofLE (m := 1) (by simp)) hx)
    let : MeasurableSpace PoleModel := borel _
    let : BorelSpace PoleModel := ⟨rfl⟩
    exact_mod_cast Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure (modelHaar (E := PoleModel)) volume
  apply sub_eq_zero.mp
  apply t.negative_eq_zero_of_wedge_symbol ha
  · rw [map_sub, hF, hG]
    abel
  · intro b
    let b' := b.toContinuousLinearMap
    let η := b'.comp D.symm.toContinuousLinearMap
    have he : η.comp D.toContinuousLinearMap = b' := by ext v; simp [η]
    have h := hflux η
    unfold compactHodgeFlux at h
    simp only [wedge_oneForms_eq_physicalPrincipalWedge] at h
    have h' := mul_left_cancel₀ hj.ne' h
    change t.formWedge (physicalPrincipalWedge a.toLinearMap
      (η.comp D.toContinuousLinearMap).toLinearMap) (F q) =
      t.formWedge (physicalPrincipalWedge a.toLinearMap
        (η.comp D.toContinuousLinearMap).toLinearMap) (G q) at h'
    rw [he] at h'
    change t.formWedge (physicalPrincipalWedge a.toLinearMap b) (F q) =
      t.formWedge (physicalPrincipalWedge a.toLinearMap b) (G q) at h'
    exact (map_sub _ _ _).trans (sub_eq_zero.mpr h')

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩

/-- Four measured entries at any one nonzero frequency determine a negative
field a.e. for the original physical volume on the image of the ball. -/
theorem compactHodgeFlux_ae_eq_of_columns [SigmaCompactSpace M]
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z) {R : ℝ}
    (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {ξ : Cov} (hξ : ξ ≠ 0) {F G : M → PoleTwoForm}
    (hF : ∀ᵐ q ∂riemannianVolumeMeasure I M g, (d.scale q).formStar (F q) = -F q)
    (hG : ∀ᵐ q ∂riemannianVolumeMeasure I M g, (d.scale q).formStar (G q) = -G q)
    (hcols : ∀ j : Fin 4, (fun x => compactHodgeFlux g C (fun q => (d.scale q).formWedge)
      F x ξ (EuclideanSpace.proj j)) =ᵐ[volume.restrict (ball 0 R)]
      fun x => compactHodgeFlux g C (fun q => (d.scale q).formWedge) G x ξ (EuclideanSpace.proj j)) :
    F =ᵐ[(riemannianVolumeMeasure I M g).restrict (C.chart.symm '' ball (0 : PoleModel) R)] G := by
  let B := ball (0 : PoleModel) R
  let U := C.chart.symm '' B
  let μ := (riemannianVolumeMeasure I M g).restrict U
  let μB := compactPoleBallVolume g C R
  have hsub := ball_subset_closedBall.trans hR
  have hU : IsOpen U := image_opens_isOpen C.chart.symm (U := ⟨_, isOpen_ball⟩) hsub
  have hsource : U ⊆ C.chart.source := by
    rintro _ ⟨y, hy, rfl⟩
    exact C.chart.map_target (hsub hy)
  have hm : AEMeasurable C.chart μ :=
    (C.chart.contMDiffOn.continuousOn.mono hsource).aemeasurable hU.measurableSet
  have hi : AEMeasurable C.chart.symm μB :=
    ((C.chart.symm.contMDiffOn.continuousOn.mono hsub).aemeasurable (μ := volume) measurableSet_ball)
      |>.mono_ac (withDensity_absolutelyContinuous _ _)
  have hmem : ∀ᵐ x ∂μB, x ∈ B :=
    (withDensity_absolutelyContinuous _ _).ae_le (ae_restrict_mem measurableSet_ball)
  have hmap : Measure.map C.chart μ = μB := by
    rw [show μ = Measure.map C.chart.symm μB from (compactPoleBallVolume_map g C hR).symm] at hm ⊢
    rw [AEMeasurable.map_map_of_aemeasurable hm hi]
    exact (Measure.map_congr (hmem.mono fun x hx => C.chart.right_inv (hsub hx))).trans Measure.map_id
  let φ (A : M → PoleTwoForm) (x : PoleModel) := compactHodgeFlux g C (fun q => (d.scale q).formWedge) A x ξ
  have hc : ∀ᵐ q ∂μ, ∀ j : Fin 4, φ F (C.chart q) (EuclideanSpace.proj j) =
      φ G (C.chart q) (EuclideanSpace.proj j) := by
    apply ae_of_ae_map (p := fun y => ∀ j : Fin 4, φ F y (EuclideanSpace.proj j) =
      φ G y (EuclideanSpace.proj j)) hm
    rw [hmap, ae_all_iff]
    exact fun j => (withDensity_absolutelyContinuous _ _).ae_le (hcols j)
  filter_upwards [hc, ae_restrict_of_ae hF, ae_restrict_of_ae hG, ae_restrict_mem (μ := riemannianVolumeMeasure I M g)
    hU.measurableSet] with q hq hf hg hqU
  let x := C.chart q
  have he : C.chart.symm x = q := C.chart.left_inv (hsource hqU)
  rw [← he] at hf hg ⊢
  apply compactHodgeFlux_symbol_injective d C (C.chart.map_source (hsource hqU)) hξ hf hg
  intro η
  have expand : η = ∑ j : Fin 4, η (EuclideanSpace.basisFun (Fin 4) ℝ j) • EuclideanSpace.proj j := by
    let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
    ext v
    conv_lhs => rw [← b.sum_repr v]
    simp only [map_sum, map_smul, sum_apply, smul_apply, EuclideanSpace.proj, smul_eq_mul]
    exact Finset.sum_congr rfl (fun j _ => mul_comm _ _)
  have linear (A : M → PoleTwoForm) :
      φ A x η = ∑ j : Fin 4, η (EuclideanSpace.basisFun (Fin 4) ℝ j) * φ A x (EuclideanSpace.proj j) := by
    let T := mfderiv I 𝓘(ℝ, PoleModel) C.chart (C.chart.symm x)
    let one := ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
    let t := d.scale (C.chart.symm x)
    let L : Cov →L[ℝ] ℝ := (compactPoleJacobian g C x) •
      (t.formWedge.toContinuousLinearMap.flip (A (C.chart.symm x))).comp
        (((ContinuousAlternatingMap.wedgeProductL (m := 1) (n := 1) (ContinuousLinearMap.mul ℝ ℝ))
          (one (ξ.comp T))).comp (one.toContinuousLinearEquiv.toContinuousLinearMap.comp
            ((ContinuousLinearMap.compL ℝ PoleModel PoleModel ℝ).flip T)))
    change L η = ∑ j : Fin 4, η (EuclideanSpace.basisFun (Fin 4) ℝ j) * L (EuclideanSpace.proj j)
    calc
      _ = L (∑ j : Fin 4, η (EuclideanSpace.basisFun (Fin 4) ℝ j) • EuclideanSpace.proj j) :=
        congrArg L expand
      _ = _ := by simp
  exact (linear F).trans ((Finset.sum_congr rfl (fun j _ => congrArg (_ * ·) (hq j))).trans (linear G).symm)

end SmoothPoincare.MasterTwo
