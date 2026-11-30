import SmoothPoincare.MasterTwo.CompactHodgeChartGram
import SmoothPoincare.MasterTwo.CompactHodgeCoframe
import SmoothPoincare.MasterTwo.CompactHodgeSymbolAmplitude

/-! # Physical inverse test amplitudes on the original compact chart -/

noncomputable section

open DifferentialGeometry Metric
open scoped ContDiff Manifold RealInnerProductSpace BigOperators

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))

/-- The test coefficient for input row `m` and target coordinate wedge `i,j`.
Its matrix and numerator use the original physical cotangent and negative form metrics. -/
def compactHodgePhysicalAmplitude (d : RiemannianHodgeContract I g ν p s)
    (C : SmoothPoleChart I M z) (i j m : Fin 4) : PoleModel × PoleModel → ℝ :=
  compactHodgeSymbolAmplitude (compactHodgeChartCometric d C)
    (fun x n k => compactHodgeChartNegativeGram d C x n k i j) m

private theorem direction_ne_zero {θ : PoleModel} (hθ : ‖θ‖ = 1) : θ ≠ 0 := by
  intro hz
  simp [hz] at hθ

omit [IsManifold I ∞ M] in
private theorem coframe_direction (C : SmoothPoleChart I M z) (x θ : PoleModel)
    (e : Module.Basis (Fin 4) ℝ PoleCovector)
    (he : ∀ i, e i = (compactHodgeChartCovector C x i).toLinearMap) :
    (∑ n : Fin 4, θ n • e n) = ((innerSL ℝ θ).comp
      (mfderiv I 𝓘(ℝ, PoleModel) C.chart (C.chart.symm x))).toLinearMap := by
  let D : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘(ℝ, PoleModel) C.chart (C.chart.symm x)
  ext v
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, he, compactHodgeChartCovector,
    ContinuousLinearMap.coe_coe, ContinuousLinearMap.comp_apply, innerSL_apply_apply, PiLp.inner_apply]
  exact Finset.sum_congr rfl (fun i _ => by
    change θ i * D v i = D v i * θ i
    exact mul_comm _ _)

/-- The physical amplitude is jointly smooth in the spatial and directional variables
at every point of the open chart ball and every unit direction. -/
theorem compactHodgePhysicalAmplitude_contDiffAt [T2Space M] [SigmaCompactSpace M] [I.Boundaryless]
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    {x θ : PoleModel} (hx : x ∈ ball 0 R) (hθ : ‖θ‖ = 1) (i j m : Fin 4) :
    ContDiffAt ℝ ∞ (compactHodgePhysicalAmplitude d C i j m) (x, θ) := by
  obtain ⟨e, he⟩ := compactHodge_chartCoframe C (hR (ball_subset_closedBall hx))
  let t := d.scale (C.chart.symm x)
  have hσ (k : Fin 4) : e k = (compactHodgeChartCovector C x k).toLinearMap := he k
  have hG : (fun k l => t.dualMetric (e k) (e l)) = compactHodgeChartCometric d C x := by
    funext k l
    simp only [hσ, t, compactHodgeChartCometric]
  have hθ0 := direction_ne_zero hθ
  have hDet := (t.compactHodge_coframe_formula e θ hθ0 i j 0).1
  have hDenom := t.compactHodge_directionNorm_pos e θ hθ0
  change IsUnit (Matrix.det (fun k l => t.dualMetric (e k) (e l))) at hDet
  rw [hG] at hDet
  change 0 < ∑ k : Fin 4, ∑ n : Fin 4, θ k * θ n *
    (fun k l => t.dualMetric (e k) (e l)) k n at hDenom
  rw [hG] at hDenom
  exact compactHodgeSymbolAmplitude_contDiffAt
    (contDiffAt_compactHodgeChartCometric d C hR hx)
    (fun n k => contDiffAt_compactHodgeChartNegativeGram d C hR hx n k i j)
    hDet.ne_zero hDenom.ne' m

/-- The original Jacobian-weighted wedge flux for any coordinate wedge is recovered
from the four fluxes with first covector `innerSL ℝ θ` and the same field. -/
theorem compactHodgePhysicalAmplitude_flux
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M z)
    {x θ : PoleModel} (hx : x ∈ C.chart.target) (hθ : ‖θ‖ = 1) (i j : Fin 4)
    {F : M → PoleTwoForm}
    (hF : (d.scale (C.chart.symm x)).formStar (F (C.chart.symm x)) = -F (C.chart.symm x)) :
    compactHodgeFlux g C (fun q => (d.scale q).formWedge) F x (cᵢ i) (cᵢ j) =
      ∑ m : Fin 4, compactHodgePhysicalAmplitude d C i j m (x, θ) *
        compactHodgeFlux g C (fun q => (d.scale q).formWedge) F x (innerSL ℝ θ) (cᵢ m) := by
  obtain ⟨e, he⟩ := compactHodge_chartCoframe C hx
  let t := d.scale (C.chart.symm x)
  let B : t.negativeForms := ⟨F (C.chart.symm x), (t.mem_negativeForms _).2 hF⟩
  have hσ (k : Fin 4) : e k = (compactHodgeChartCovector C x k).toLinearMap := he k
  let D : PoleModel →L[ℝ] PoleModel := mfderiv I 𝓘(ℝ, PoleModel) C.chart (C.chart.symm x)
  let σ (k : Fin 4) := (compactHodgeChartCovector C x k).toLinearMap
  let ξ := ((innerSL ℝ θ).comp D).toLinearMap
  let J := compactPoleJacobian g C x
  have hDir : (∑ n : Fin 4, θ n • e n) = ξ := coframe_direction C x θ e hσ
  have h := (t.compactHodge_coframe_formula e θ (direction_ne_zero hθ) i j B).2
  dsimp only at h
  rw [hDir] at h
  simp only [hσ] at h
  let G : Matrix (Fin 4) (Fin 4) ℝ := fun k n => t.dualMetric (σ k) (σ n)
  let N (n m : Fin 4) := t.formMetric (t.normalizedNegativePart (physicalPrincipalWedge (σ n) (σ m)))
    (t.normalizedNegativePart (physicalPrincipalWedge (σ i) (σ j)))
  let a (m : Fin 4) := (G⁻¹).mulVec (fun k => (∑ n, θ n * N n k) /
    (∑ k : Fin 4, ∑ n : Fin 4, θ k * θ n * G k n)) m
  change t.formWedge (physicalPrincipalWedge (σ i) (σ j)) (B : PoleTwoForm) =
    ∑ m : Fin 4, a m * t.formWedge (physicalPrincipalWedge ξ (σ m)) (B : PoleTwoForm) at h
  have hG : G = compactHodgeChartCometric d C x := rfl
  have hN (n m : Fin 4) : N n m = compactHodgeChartNegativeGram d C x n m i j := rfl
  have ha (m : Fin 4) : a m = compactHodgePhysicalAmplitude d C i j m (x, θ) := by
    simp only [a, hG, hN, compactHodgePhysicalAmplitude, compactHodgeSymbolAmplitude]
  simp_rw [ha] at h
  simp only [compactHodgeFlux, wedge_oneForms_eq_physicalPrincipalWedge]
  change J * t.formWedge (physicalPrincipalWedge (σ i) (σ j)) (B : PoleTwoForm) =
    ∑ m : Fin 4, compactHodgePhysicalAmplitude d C i j m (x, θ) *
      (J * t.formWedge (physicalPrincipalWedge ξ (σ m)) (B : PoleTwoForm))
  rw [h, Finset.mul_sum]
  exact Finset.sum_congr rfl (fun _ _ => mul_left_comm _ _ _)

end SmoothPoincare.MasterTwo
