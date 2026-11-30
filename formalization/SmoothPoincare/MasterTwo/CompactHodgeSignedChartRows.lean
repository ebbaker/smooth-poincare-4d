import SmoothPoincare.MasterTwo.CompactHodgeChartTests
import SmoothPoincare.MasterTwo.PrimalTransposeColumns
import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram

/-! # The signed complementary wedge rows in the original compact chart -/

noncomputable section

open Module DifferentialGeometry Filter
open scoped Manifold ContDiff Topology BigOperators

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "Pairing" => (PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

/-- Swapping the two test covectors reverses any physical wedge row before pairing
with the field, including its original chart Jacobian. -/
theorem compactHodgeFlux_swap (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M z)
    (A : M → Pairing) (F : M → PoleTwoForm) (x : PoleModel) (ξ η : Cov) :
    compactHodgeFlux g C A F x ξ η = -compactHodgeFlux g C A F x η ξ := by
  have h (a b : PoleCovector) : physicalPrincipalWedge a b = -(physicalPrincipalWedge b a) := by
    ext v
    simp only [physicalPrincipalWedge_apply, ContinuousAlternatingMap.neg_apply]
    ring
  unfold compactHodgeFlux
  simp only [wedge_oneForms_eq_physicalPrincipalWedge]
  rw [h (ξ.comp _).toLinearMap (η.comp _).toLinearMap, map_neg, neg_apply, mul_neg]

omit [IsManifold I ∞ M] in
private theorem inverseFrame_inverse_toCLM (C : SmoothPoleChart I M z) {x : PoleModel}
    (hx : x ∈ C.chart.target) :
    let E : PoleModel ≃L[ℝ] PoleModel :=
      (C.chart.symm.isLocalDiffeomorphAt _ _ _ hx).mfderivToContinuousLinearEquiv (by simp)
    E.symm.toContinuousLinearMap = mfderiv I 𝓘₄ C.chart (C.chart.symm x) := by
  intro E
  let D : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘₄ C.chart (C.chart.symm x)
  have hC := C.chart.contMDiffOn.contMDiffAt (C.chart.open_source.mem_nhds (C.chart.map_target hx))
  have hI := C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds hx)
  have he : C.chart ∘ C.chart.symm =ᶠ[𝓝 x] (id : PoleModel → PoleModel) := by
    filter_upwards [C.chart.open_target.mem_nhds hx] with y hy
    exact C.chart.right_inv hy
  have hc : D.comp E.toContinuousLinearMap = ContinuousLinearMap.id ℝ PoleModel := by
    have hchain : mfderiv 𝓘₄ 𝓘₄ (C.chart ∘ C.chart.symm) x = D.comp E.toContinuousLinearMap :=
      mfderiv_comp (I := 𝓘₄) (I' := I) (I'' := 𝓘₄) x
        (hC.mdifferentiableAt (by simp)) (hI.mdifferentiableAt (by simp))
    rw [mfderiv_eq_fderiv, he.fderiv_eq (𝕜 := ℝ), fderiv_id] at hchain
    exact hchain.symm
  apply ContinuousLinearMap.ext
  intro v
  change E.symm v = D v
  have h := DFunLike.congr_fun hc (E.symm v)
  change D (E (E.symm v)) = E.symm v at h
  rw [E.apply_symm_apply] at h
  exact h.symm

private theorem flatWedge_pullback (D : PoleModel →L[ℝ] PoleModel) (j : Fin 6) :
    (flatCartesianWedgeForm j).compContinuousLinearMap D =
      physicalPrincipalWedge
        ((cᵢ (increasingPair j 0)).comp D).toLinearMap
        ((cᵢ (increasingPair j 1)).comp D).toLinearMap := by
  have hc (i : Fin 4) (v : PoleModel) :
      weightedCartesianTangentBasis.dualBasis i v = cᵢ i v := by
    rw [Basis.dualBasis_apply]
    rfl
  ext v
  simp only [ContinuousAlternatingMap.compContinuousLinearMap_apply, flatCartesianWedgeForm,
    covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two, Matrix.of_apply, Function.comp_apply,
    hc, physicalPrincipalWedge_apply, ContinuousLinearMap.coe_coe, ContinuousLinearMap.comp_apply]
  ring

/-- The original six signed chart rows pick out the complementary Cartesian slots.
The common scalar is the ratio of the measured Jacobian to the signed top coefficient. -/
theorem compactHodgeSignedChartRows (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) {x : PoleModel} (hx : x ∈ C.chart.target) (ε : ℝ)
    (hsign : compactPoleJacobian g C x = ε * compactTopCoefficient C ν x)
    (F : M → PoleTwoForm) :
    (fun j : Fin 6 => compactHodgeFlux g C (fun q => (d.scale q).formWedge) F x
      (cᵢ (increasingPair j 0)) (cᵢ (increasingPair j 1))) =
        ε • flatCoordinateStar (flatCoordinateFormEquiv
          ((F (C.chart.symm x)).compContinuousLinearMap (mfderiv 𝓘₄ I C.chart.symm x))) := by
  let q := C.chart.symm x
  let t := d.scale q
  let D : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘₄ C.chart q
  let E : PoleModel ≃L[ℝ] PoleModel :=
    (C.chart.symm.isLocalDiffeomorphAt _ _ _ hx).mfderivToContinuousLinearEquiv (by simp)
  let V : PoleTwoForm := (F q).compContinuousLinearMap E.toContinuousLinearMap
  have hE : E.symm.toContinuousLinearMap = D := inverseFrame_inverse_toCLM C hx
  have hV : V.compContinuousLinearMap E.symm.toContinuousLinearMap = F q := by
    ext v
    change F q (fun k => E (E.symm (v k))) = F q v
    simp only [E.apply_symm_apply]
  have htop : covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (t.volume.symm 1)
      (fun i => E (cartesianTopBasis i)) = compactTopCoefficient C ν x := by
    rw [show covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (t.volume.symm 1) = ν q from d.unitVolume_eq q]
    rfl
  funext j
  have hw := wedge_times_signed_top t E (flatCartesianWedgeForm j) V
  rw [hV, hE, flatWedge_pullback, htop, flatCartesianWedgeForm_coordinates] at hw
  have hswap : flatCoordinateTopWedge (Pi.single j 1) (flatCoordinateFormEquiv V) =
      flatCoordinateTopWedge (flatCoordinateFormEquiv V) (Pi.single j 1) := by
    unfold flatCoordinateTopWedge
    ring
  rw [hswap, cartesianWedge_single] at hw
  simp only [compactHodgeFlux, wedge_oneForms_eq_physicalPrincipalWedge]
  change compactPoleJacobian g C x * t.formWedge
    (physicalPrincipalWedge ((cᵢ (increasingPair j 0)).comp D).toLinearMap
      ((cᵢ (increasingPair j 1)).comp D).toLinearMap) (F q) =
        ε * flatCoordinateStar (flatCoordinateFormEquiv V) j
  rw [hsign, ← hw]
  ring

end SmoothPoincare.MasterTwo
