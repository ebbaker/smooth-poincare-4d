import SmoothPoincare.MasterTwo.GeometricHodgeContract
import DifferentialGeometry.Geometry.Exponential.NormalBall.Chart
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.Smoothness
import DifferentialGeometry.Topology.Manifold.Orientation

/-! # Orthonormal exponential coordinates and the sign of the marked top form

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The pinned normal chart is a C¹ partial diffeomorphism. Restricting its inverse
to the pinned exponential ball gives a smooth chart in the same germ.
-/

noncomputable section

open Bundle Filter Manifold Module Set exteriorPower
open DifferentialGeometry
open DifferentialGeometry.Geometry.Riemannian
open DifferentialGeometry.Geometry.Riemannian.Exponential
open DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
open DifferentialGeometry.Geometry.Operator
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

section Exponential

variable [I.Boundaryless] [T2Space (TangentBundle I M)]

private def normalPoleBall (g : SmoothRiemannianMetric I M) (p : M) :
    NormalBallChart (I := I) p where
  radius := expMapC2Radius g p
  radius_pos := expMapC2Radius_pos g p
  hom := expMapDiffeo g p
  ball_subset := fun _ hv => mem_expMapDiffeo_source_of_norm_lt_radius g p (by simpa using hv)
  map_zero := expMapDiffeo_zero g p
  smooth_to := by
    intro v hv
    have hv' : ‖v‖ < expMapC2Radius g p := by simpa using hv
    apply ContMDiffAt.contMDiffWithinAt
    apply (expMap_contMDiffAt_infty_of_norm_lt_radius g p hv').congr_of_eventuallyEq
    filter_upwards [(expMapDiffeo g p).open_source.mem_nhds
      (mem_expMapDiffeo_source_of_norm_lt_radius g p hv')] with w hw
    exact expMapDiffeo_apply_eq g p hw
  smooth_inv := by
    rintro _ ⟨v, hv, rfl⟩
    have hv' : ‖v‖ < expMapC2Radius g p := by simpa using hv
    rw [expMapDiffeo_apply_eq g p (mem_expMapDiffeo_source_of_norm_lt_radius g p hv')]
    exact (normal_chart_at_cont_mdiff_at_infty g p hv').contMDiffWithinAt

private def framedPoleExp (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    PartialDiffeomorph 𝓘(ℝ, PoleModel) I PoleModel M ∞ :=
  (show PoleModel ≃L[ℝ] PoleModel from F).toDiffeomorph.toPartialDiffeomorph.trans
    (normalPoleBall g p).restrictBall

private theorem framedPoleExp_zero (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) : framedPoleExp g p F 0 = p := by
  change expMapDiffeo g p (F 0) = p
  rw [map_zero]
  exact expMapDiffeo_zero g p

private theorem zero_mem_framedPoleExp_source (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) : 0 ∈ (framedPoleExp g p F).source := by
  change 0 ∈ (univ : Set PoleModel) ∩ F ⁻¹' Metric.ball 0 (expMapC2Radius g p)
  simp [Metric.mem_ball, expMapC2Radius_pos]

/-- Smooth coordinates from the actual g-exponential at the original p, in the chosen frame. -/
def framedNormalPoleChart (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) : SmoothPoleChart I M p where
  chart := (framedPoleExp g p F).symm
  pole_mem := by
    have h := (framedPoleExp g p F).map_source (zero_mem_framedPoleExp_source g p F)
    rwa [framedPoleExp_zero g p F] at h
  pole_eq_zero := by
    have h := (framedPoleExp g p F).left_inv (zero_mem_framedPoleExp_source g p F)
    rwa [framedPoleExp_zero g p F] at h

/-- The smooth chart uses the inverse of the pinned C¹ exponential branch in the frame F. -/
theorem framedNormalPoleChart_apply (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) (q : M) :
    (framedNormalPoleChart g p F).chart q = F.symm (normalChartAt g p q) := rfl

theorem framedNormalPoleChart_symm_zero (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    (framedNormalPoleChart g p F).chart.symm 0 = p :=
  framedPoleExp_zero g p F

/-- On its coordinate domain the inverse chart is the true framed exponential. -/
theorem framedNormalPoleChart_symm_apply (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) {z : PoleModel}
    (hz : z ∈ (framedNormalPoleChart g p F).chart.target) :
    (framedNormalPoleChart g p F).chart.symm z = expMap g p (F z) := by
  change z ∈ (univ : Set PoleModel) ∩ F ⁻¹' Metric.ball 0 (expMapC2Radius g p) at hz
  have hv : ‖F z‖ < expMapC2Radius g p := by simpa using hz.2
  change expMapDiffeo g p (F z) = expMap g p (F z)
  exact expMapDiffeo_apply_eq g p (mem_expMapDiffeo_source_of_norm_lt_radius g p hv)

theorem mfderiv_framedNormalPoleChart_symm_zero
    (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    mfderiv 𝓘(ℝ, PoleModel) I (framedNormalPoleChart g p F).chart.symm 0 =
      F.toContinuousLinearMap := by
  let L : PoleModel →L[ℝ] PoleModel := F.toContinuousLinearMap
  let e := expMapDiffeo g p
  have he : MDifferentiableAt 𝓘(ℝ, PoleModel) I e (L 0) := by
    rw [map_zero]
    exact e.mdifferentiableAt one_ne_zero (zero_mem_expMapDiffeo_source g p)
  change mfderiv 𝓘(ℝ, PoleModel) I (e ∘ L) 0 = L
  rw [mfderiv_comp 0 he (L.contMDiff.mdifferentiableAt one_ne_zero), map_zero, L.mfderiv_eq]
  change (mfderiv 𝓘(ℝ, PoleModel) I (normalChartAt g p).symm 0).comp L = L
  rw [mfderiv_normalChartAt_symm_zero]
  rfl

theorem mfderiv_framedNormalPoleChart_self
    (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    mfderiv I 𝓘(ℝ, PoleModel) (framedNormalPoleChart g p F).chart p =
      F.symm.toContinuousLinearMap := by
  let L : PoleModel →L[ℝ] PoleModel := F.symm.toContinuousLinearMap
  let c := normalChartAt g p
  have hL : MDifferentiableAt 𝓘(ℝ, PoleModel) 𝓘(ℝ, PoleModel) L (c p) :=
    L.contMDiff.mdifferentiableAt one_ne_zero
  have hc := c.mdifferentiableAt one_ne_zero (normalChartAt_source g p)
  change mfderiv I 𝓘(ℝ, PoleModel) (L ∘ c) p = L
  rw [mfderiv_comp p hL hc, L.mfderiv_eq]
  change L.comp (mfderiv I 𝓘(ℝ, PoleModel) (normalChartAt g p) p) = L
  rw [mfderiv_normalChartAt_self]
  rfl

omit [IsManifold I ∞ M] [I.Boundaryless] [T2Space (TangentBundle I M)] in
/-- A separately marked smooth coordinate agreeing near p has the same inverse germ. -/
theorem SmoothPoleChart.inverse_germ_of_germ_eq {p : M} (c c' : SmoothPoleChart I M p)
    (h : c.chart =ᶠ[𝓝 p] c'.chart) :
    c.chart.symm =ᶠ[𝓝 (0 : PoleModel)] c'.chart.symm := by
  have h0 : (0 : PoleModel) ∈ c.chart.target := by
    rw [← c.pole_eq_zero]
    exact c.chart.map_source c.pole_mem
  have hc0 : c.chart.symm 0 = p := by
    rw [← c.pole_eq_zero]
    exact c.chart.left_inv c.pole_mem
  have hc : ContinuousAt c.chart.symm (0 : PoleModel) :=
    c.chart.symm.contMDiffOn.continuousOn.continuousAt (c.chart.open_target.mem_nhds h0)
  have hp : Tendsto c.chart.symm (𝓝 (0 : PoleModel)) (𝓝 p) := by
    change Tendsto c.chart.symm (𝓝 (0 : PoleModel)) (𝓝 (c.chart.symm 0)) at hc
    rwa [hc0] at hc
  filter_upwards [c.chart.open_target.mem_nhds h0,
    hp.eventually (c'.chart.open_source.mem_nhds c'.pole_mem), hp.eventually h]
    with y hy hy' hEq
  calc
    c.chart.symm y = c'.chart.symm (c'.chart (c.chart.symm y)) :=
      (c'.chart.left_inv hy').symm
    _ = c'.chart.symm (c.chart (c.chart.symm y)) := congrArg c'.chart.symm hEq.symm
    _ = c'.chart.symm y := congrArg c'.chart.symm (c.chart.right_inv hy)

/-- Inverse derivative of a separately supplied smooth chart, using full germ agreement. -/
theorem mfderiv_smoothPoleChart_symm_zero_of_normal_germ
    (g : SmoothRiemannianMetric I M) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) (c : SmoothPoleChart I M p)
    (h : c.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart) :
    mfderiv 𝓘(ℝ, PoleModel) I c.chart.symm 0 = F.toContinuousLinearMap := by
  have he := c.inverse_germ_of_germ_eq (framedNormalPoleChart g p F) h
  rw [he.mfderiv_eq (I := 𝓘(ℝ, PoleModel)) (I' := I),
    mfderiv_framedNormalPoleChart_symm_zero]
  rfl

end Exponential

section Orientation

private theorem poleCovectorDimension : finrank ℝ PoleCovector = 4 := by
  simp [PoleCovector, PoleModel]

/-- The standard coordinate basis transported into the actual tangent fibre. -/
def poleFrameBasis {p : M} (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    Basis (Fin 4) ℝ (TangentSpace I p) :=
  (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.map F.toLinearEquiv

private def poleTopFrame {p : M} (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    Basis (Fin (finrank ℝ PoleCovector)) ℝ (TangentSpace I p) :=
  (poleFrameBasis F).reindex (finCongr poleCovectorDimension).symm

variable {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale}

private theorem poleTop_nonzero (d : RiemannianHodgeContract I g ν p s) :
    (ν p).toAlternatingMap ≠ 0 := by
  intro h
  apply d.volume_ne_zero I p
  ext v
  exact congrFun (congrArg DFunLike.coe h) v

/-- The actual orientation defined by the original nonzero top form at the pole. -/
def RiemannianHodgeContract.poleTopOrientation (d : RiemannianHodgeContract I g ν p s) :
    Orientation ℝ (TangentSpace I p) (Fin 4) :=
  (Orientation.reindex ℝ _ (finCongr poleCovectorDimension))
    (rayOfNeZero ℝ (ν p).toAlternatingMap (poleTop_nonzero d))

/-- The signed volume coefficient on the standard basis transported by the frame. -/
def poleTopFrameValue (ν : DifferentialForm I M (finrank ℝ PoleCovector))
    {p : M} (F : PoleModel ≃L[ℝ] TangentSpace I p) : ℝ :=
  ν p (poleTopFrame F)

/-- For an independently positive frame, the signed coefficient detects the actual orientation
of the specified top form. The top form can induce either orientation. -/
theorem RiemannianHodgeContract.poleTopOrientation_eq_iff
    (d : RiemannianHodgeContract I g ν p s)
    (O : ManifoldOrientation I M 4) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hF : (poleFrameBasis F).orientation = O.orientation p) :
    d.poleTopOrientation = O.orientation p ↔ 0 < poleTopFrameValue ν F := by
  rw [← hF]
  let e := Orientation.reindex ℝ (TangentSpace I p) (finCongr poleCovectorDimension)
  have hframe : e.symm (poleFrameBasis F).orientation = (poleTopFrame F).orientation := by
    rw [poleTopFrame, Basis.orientation_reindex]
    change (Orientation.reindex ℝ (TangentSpace I p) (finCongr poleCovectorDimension)).symm
      (poleFrameBasis F).orientation = _
    rw [Orientation.reindex_symm]
  change e (rayOfNeZero ℝ (ν p).toAlternatingMap (poleTop_nonzero d)) =
    (poleFrameBasis F).orientation ↔ 0 < poleTopFrameValue ν F
  rw [← Equiv.eq_symm_apply, hframe, Basis.orientation, ray_eq_iff]
  let b := poleTopFrame F
  have hne : (ν p).toAlternatingMap b ≠ 0 :=
    ((ν p).toAlternatingMap.map_basis_ne_zero_iff b).2 (poleTop_nonzero d)
  change SameRay ℝ (ν p).toAlternatingMap b.det ↔ 0 < (ν p).toAlternatingMap b
  rw [(ν p).toAlternatingMap.eq_smul_basis_det b,
    sameRay_smul_left_iff_of_ne b.det_ne_zero hne]
  simp [Basis.det_self]

/-- The original fibre tensor pulls back to the actual specified top form in the frame. -/
theorem RiemannianHodgeContract.poleVolume_pullback
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    (covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
      ).compContinuousLinearMap F.toContinuousLinearMap =
      (ν p).compContinuousLinearMap F.toContinuousLinearMap := by
  rw [← d.at_pole, d.unitVolume_eq]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- On a g-orthonormal frame the signed coefficient is ±1 by the original scale's unit law. -/
theorem RiemannianHodgeContract.poleTopFrameValue_sq
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hF : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    poleTopFrameValue ν F ^ 2 = 1 := by
  classical
  let b : Basis (Fin (finrank ℝ PoleCovector)) ℝ PoleModel := poleTopFrame F
  let o := EuclideanSpace.basisFun (Fin 4) ℝ
  let e := finCongr poleCovectorDimension
  have hb (i : Fin (finrank ℝ PoleCovector)) : b i = F (o (e i)) := by
    change ((poleFrameBasis F).reindex e.symm) i = F (o (e i))
    rw [Basis.reindex_apply, Equiv.symm_symm, poleFrameBasis, Basis.map_apply]
    rfl
  have hgram (i j : Fin (finrank ℝ PoleCovector)) :
      g.inner p (b i) (b j) = if i = j then 1 else 0 := by
    rw [hb, hb, hF, orthonormal_iff_ite.mp o.orthonormal]
    simp only [e.injective.eq_iff]
  have hflat (i : Fin (finrank ℝ PoleCovector)) :
      metricFlatMap g p (b i) = b.dualBasis i := by
    apply b.ext
    intro j
    calc
      metricFlatMap g p (b i) (b j) = g.inner p (b i) (b j) :=
        metricFlatMap_apply g p (b i) (b j)
      _ = (b.dualBasis i) (b j) := by
        simp only [hgram, Basis.dualBasis_apply_self, eq_comm (a := i)]
  have hsharp (i : Fin (finrank ℝ PoleCovector)) :
      metricSharp g p (b.dualBasis i) = b i := by
    change (metricFlatMap g p).symm (b.dualBasis i) = b i
    rw [← hflat i]
    exact (metricFlatMap g p).symm_apply_apply (b i)
  let t : ⋀[ℝ]^(finrank ℝ PoleCovector) PoleCovector :=
    ιMulti ℝ (finrank ℝ PoleCovector) b.dualBasis
  let B := s.dualMetric.exteriorPower (finrank ℝ PoleCovector)
  have hBt : B t t = 1 := by
    change s.dualMetric.exteriorPower _ (ιMulti ℝ _ _) (ιMulti ℝ _ _) = 1
    simp only [LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply,
      exteriorPower.map_apply_ιMulti, exteriorPower.pairingDual_ιMulti_ιMulti,
      Function.comp_apply]
    have hmat : Matrix.of (fun i j => s.dualMetric (b.dualBasis j) (b.dualBasis i)) = 1 := by
      ext i j
      rw [Matrix.of_apply, Matrix.one_apply, ← d.at_pole, d.dualMetric_eq,
        hsharp, hsharp, hgram]
      simp only [eq_comm (a := j)]
    rw [hmat, Matrix.det_one]
  have ht : covariantExteriorBridge PoleModel _ t b = 1 := by
    change covariantExteriorBridge PoleModel _ (ιMulti ℝ _ _) b = 1
    rw [covariantExteriorBridge_apply_ιMulti]
    have hmat : Matrix.of (fun i j => b.dualBasis j (b i)) = 1 := by
      ext i j
      rw [Matrix.of_apply, Matrix.one_apply, Basis.dualBasis_apply_self]
    rw [hmat, Matrix.det_one]
  have htop : t = (s.volume t) • s.volume.symm 1 := by
    apply s.volume.injective
    simp
  have hnorm := hBt
  rw [htop, LinearMap.BilinForm.smul_left, LinearMap.BilinForm.smul_right,
    show B (s.volume.symm 1) (s.volume.symm 1) = 1 from s.volume_unit, mul_one] at hnorm
  have hvolume :
      covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1) = ν p := by
    rw [← d.at_pole]
    exact d.unitVolume_eq p
  have hpair := ht
  rw [htop, map_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul, hvolume] at hpair
  let a := ν p (poleTopFrame F)
  change s.volume t * a = 1 at hpair
  change a ^ 2 = 1
  calc
    a ^ 2 = ((s.volume t) * (s.volume t)) * a ^ 2 := by rw [hnorm, one_mul]
    _ = ((s.volume t) * a) ^ 2 := by ring
    _ = 1 := by rw [hpair, one_pow]

/-- Among the two unit signs, +1 is exactly agreement with the independently given
orientation on a positive g-orthonormal frame. -/
theorem RiemannianHodgeContract.poleTopFrameValue_eq_one_iff
    (d : RiemannianHodgeContract I g ν p s)
    (O : ManifoldOrientation I M 4) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (horth : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hF : (poleFrameBasis F).orientation = O.orientation p) :
    poleTopFrameValue ν F = 1 ↔ d.poleTopOrientation = O.orientation p := by
  rw [d.poleTopOrientation_eq_iff O F hF]
  have hs := d.poleTopFrameValue_sq F horth
  constructor
  · intro h
    rw [h]
    exact zero_lt_one
  · intro h
    nlinarith

variable [I.Boundaryless] [T2Space (TangentBundle I M)]

/-- In the actual normal chart, the pullback of the original scale uses the exact inverse
differential at zero and coincides with the pullback of the supplied top form. -/
theorem RiemannianHodgeContract.framedNormalPoleChart_volume_pullback
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    (covariantExteriorBridge PoleModel (finrank ℝ PoleCovector) (s.volume.symm 1)
      ).compContinuousLinearMap
        (mfderiv 𝓘(ℝ, PoleModel) I (framedNormalPoleChart g p F).chart.symm 0) =
      (ν p).compContinuousLinearMap F.toContinuousLinearMap := by
  rw [mfderiv_framedNormalPoleChart_symm_zero]
  exact d.poleVolume_pullback F

end Orientation

end SmoothPoincare.MasterTwo
