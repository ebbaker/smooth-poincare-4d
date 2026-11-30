import SmoothPoincare.MasterTwo.PositiveNormalPoleChart
import SmoothPoincare.MasterTwo.ConformalHodgeContract
import SmoothPoincare.MasterTwo.MarkedPoleSpace
import SmoothPoincare.MasterTwo.PolePrincipalPart

/-! # Comparing the same punctured form in its two marked normal charts

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The chart coefficients and the physical covariant tensor carry different powers.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Metric Filter Manifold Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} {p : M}

/-- The conformally normalized version of the given tangent frame at the same pole. -/
def conformalPoleFrame (F : PoleModel ≃L[ℝ] TangentSpace I p) (t : ℝ) :
    PoleModel ≃L[ℝ] TangentSpace I p :=
  ((LinearEquiv.smulOfNeZero ℝ PoleModel (Real.exp (-t))
    (Real.exp_ne_zero _)).toContinuousLinearEquiv).trans F

theorem conformalPoleFrame_apply (F : PoleModel ≃L[ℝ] TangentSpace I p) (t : ℝ)
    (u : PoleModel) : conformalPoleFrame F t u = Real.exp (-t) • F u :=
  F.map_smul _ _

theorem conformalPoleFrame_symm_apply (F : PoleModel ≃L[ℝ] TangentSpace I p) (t : ℝ)
    (v : TangentSpace I p) : (conformalPoleFrame F t).symm v = Real.exp t • F.symm v := by
  change (Real.exp (-t))⁻¹ • F.symm v = _
  rw [Real.exp_neg, inv_inv]

variable [IsManifold I ∞ M]

theorem conformalPoleFrame_orthonormal (g : SmoothRiemannianMetric I M)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hF : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) (u v : PoleModel) :
    (conformalMetricOfContDiff g f hf).inner p
      (conformalPoleFrame F (f p) u) (conformalPoleFrame F (f p) v) = inner ℝ u v := by
  rw [conformalMetricOfContDiff_inner, conformalPoleFrame_apply, conformalPoleFrame_apply,
    map_smul]
  change Real.exp (2 * f p) * (Real.exp (-f p) * (g.inner p (Real.exp (-f p) • F u) (F v))) = _
  rw [map_smul (g.inner p)]
  change Real.exp (2 * f p) * (Real.exp (-f p) * (Real.exp (-f p) * g.inner p (F u) (F v))) = _
  rw [hF]
  rw [← mul_assoc, ← Real.exp_add, ← mul_assoc, ← Real.exp_add]
  simp [show 2 * f p + -f p + -f p = 0 by ring]

omit [IsManifold I ∞ M] in
/-- The comparison frame is positive for exactly the same independently specified orientation. -/
theorem conformalPoleFrame_orientation (F : PoleModel ≃L[ℝ] TangentSpace I p) (t : ℝ) :
    (poleFrameBasis (conformalPoleFrame F t)).orientation = (poleFrameBasis F).orientation := by
  symm
  apply (Module.Basis.orientation_eq_iff_det_pos _ _).mpr
  have he : (poleFrameBasis (conformalPoleFrame F t) : Fin 4 → TangentSpace I p) =
      (fun i => Real.exp (-t) • poleFrameBasis F i) := by
    funext i
    exact conformalPoleFrame_apply F t _
  rw [he, (poleFrameBasis F).det.map_smul_univ (fun _ => Real.exp (-t)) (poleFrameBasis F)]
  simp only [Module.Basis.det_self, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul, mul_one]
  positivity

/-- The actual positive factor in the frame cancels the four-form rescaling, as an
equality of continuous top forms on the Euclidean model. -/
theorem conformalPoleFrame_volume
    (ν : DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    (conformalTopForm I ν f hf p).compContinuousLinearMap
      (conformalPoleFrame F (f p)).toContinuousLinearMap =
        (ν p).compContinuousLinearMap F.toContinuousLinearMap := by
  ext v
  change Real.exp (4 * f p) * ν p (fun i => conformalPoleFrame F (f p) (v i)) = _
  simp only [conformalPoleFrame_apply]
  rw [(ν p).map_smul_univ (fun _ => Real.exp (-f p)) (fun i => F (v i))]
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul,
    show Module.finrank ℝ PoleCovector = 4 by simp [PoleCovector, PoleModel]]
  rw [← mul_assoc, ← Real.exp_nat_mul, ← Real.exp_add,
    show 4 * f p + (4 : ℕ) * -f p = 0 by push_cast; ring, Real.exp_zero, one_mul]
  rfl

section Charts

variable [I.Boundaryless] [T2Space (TangentBundle I M)]

/-- The actual transition between the matched, smooth exponential coordinates. -/
def conformalNormalTransition (g : SmoothRiemannianMetric I M)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) : PoleModel → PoleModel :=
  (framedNormalPoleChart (conformalMetricOfContDiff g f hf) p
    (conformalPoleFrame F (f p))).chart ∘ (framedNormalPoleChart g p F).chart.symm

theorem fderiv_conformalNormalTransition (g : SmoothRiemannianMetric I M)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (p : M)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) :
    fderiv ℝ (conformalNormalTransition g f hf p F) 0 =
      Real.exp (f p) • ContinuousLinearMap.id ℝ PoleModel := by
  let C := framedNormalPoleChart g p F
  let D := framedNormalPoleChart (conformalMetricOfContDiff g f hf) p (conformalPoleFrame F (f p))
  have h0 : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hc : C.chart.symm 0 = p := framedNormalPoleChart_symm_zero g p F
  change fderiv ℝ (D.chart ∘ C.chart.symm) 0 = _
  have hm : mfderiv 𝓘(ℝ, PoleModel) 𝓘(ℝ, PoleModel) (D.chart ∘ C.chart.symm) 0 =
      fderiv ℝ (D.chart ∘ C.chart.symm) 0 := mfderiv_eq_fderiv
  rw [← hm, mfderiv_comp 0
    (D.chart.mdifferentiableAt (by simp) (by rw [hc]; exact D.pole_mem))
    (C.chart.symm.mdifferentiableAt (by simp) h0)]
  change (mfderiv I 𝓘(ℝ, PoleModel) D.chart (C.chart.symm 0)).comp
    (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm 0) = _
  rw [hc, mfderiv_framedNormalPoleChart_symm_zero, mfderiv_framedNormalPoleChart_self]
  ext x
  change (conformalPoleFrame F (f p)).symm (F x) = Real.exp (f p) • x
  exact (conformalPoleFrame_symm_apply F (f p) (F x)).trans
    (congrArg (Real.exp (f p) • ·) (F.symm_apply_apply x))

end Charts

variable [T1Space M]

/-- A total model representative for evaluating a form in a chart. The value assigned at the
pole drops out of every deleted-neighborhood limit. -/
private def punctureValue (α : DifferentialForm I (poleOpen p) 2) (q : M) : PoleTwoForm :=
  open Classical in if h : q ≠ p then α ⟨q, h⟩ else 0

/-- The pullback of the same punctured two-form into the marked coordinate. -/
def SmoothPoleChart.formCoordinates (C : SmoothPoleChart I M p)
    (α : DifferentialForm I (poleOpen p) 2) (y : PoleModel) : PoleTwoForm :=
  (punctureValue α (C.chart.symm y)).compContinuousLinearMap
    (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm y)

/-- Coordinate representation on the overlap, with the actual derivative in both slots. -/
theorem SmoothPoleChart.formCoordinates_transition (C D : SmoothPoleChart I M p)
    (α : DifferentialForm I (poleOpen p) 2) :
    ∀ᶠ y in 𝓝 (0 : PoleModel), C.formCoordinates α y =
      (D.formCoordinates α (D.chart (C.chart.symm y))).compContinuousLinearMap
        (fderiv ℝ (D.chart ∘ C.chart.symm) y) := by
  let T := D.chart ∘ C.chart.symm
  have h0 : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hc : C.chart.symm 0 = p := C.pole_eq_zero ▸ C.chart.left_inv C.pole_mem
  have hcont := C.chart.symm.contMDiffOn.continuousOn.continuousAt (C.chart.open_target.mem_nhds h0)
  have hp : Tendsto C.chart.symm (𝓝 (0 : PoleModel)) (𝓝 p) := by
    exact (congrArg (fun q : M => Tendsto C.chart.symm (𝓝 (0 : PoleModel)) (𝓝 q)) hc).mp hcont
  have hD := hp.eventually (D.chart.open_source.mem_nhds D.pole_mem)
  have he : D.chart.symm ∘ T =ᶠ[𝓝 (0 : PoleModel)] C.chart.symm :=
    hD.mono fun y hy => D.chart.left_inv hy
  filter_upwards [C.chart.open_target.mem_nhds h0, hD, he.eventuallyEq_nhds] with y hy hDy heq
  have hT : MDifferentiableAt 𝓘(ℝ, PoleModel) 𝓘(ℝ, PoleModel) T y :=
    (D.chart.mdifferentiableAt (by simp) hDy).comp y (C.chart.symm.mdifferentiableAt (by simp) hy)
  have hchain := mfderiv_comp y
    (D.chart.symm.mdifferentiableAt (by simp) (D.chart.map_source hDy)) hT
  have hd : mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm y =
      (mfderiv 𝓘(ℝ, PoleModel) I D.chart.symm (T y)).comp (fderiv ℝ T y) := by
    have hc' := heq.mfderiv_eq (I := 𝓘(ℝ, PoleModel)) (I' := I)
    rw [hchain] at hc'
    rw [mfderiv_eq_fderiv (𝕜 := ℝ) (f := T) (x := y)] at hc'
    exact hc'.symm
  change (punctureValue α (C.chart.symm y)).compContinuousLinearMap _ =
    ((punctureValue α (D.chart.symm (T y))).compContinuousLinearMap _).compContinuousLinearMap _
  rw [show D.chart.symm (T y) = C.chart.symm y from heq.eq_of_nhds, hd]
  rfl

/-- A covariant physical coefficient, evaluated in the original tangent frame and compared
with the actual coordinate form on the deleted neighborhood. -/
def SmoothPoleChart.HasMarkedPrincipalPart (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) (α : DifferentialForm I (poleOpen p) 2)
    (η : CovariantPoleTensor) : Prop :=
  HasPolePrincipalPart (C.formCoordinates α)
    ((covariantExteriorBridge PoleModel 2 η).compContinuousLinearMap F.toContinuousLinearMap)

/-- For a fixed member with both marked expansions, its covariant coefficient in the
new scale is exp(4 f(p)) times the original coefficient at that very pole. -/
theorem RiemannianHodgeContract.markedPrincipalPart_conformal
    [I.Boundaryless] [T2Space (TangentBundle I M)]
    {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (α : poleSpace I d) (η : s.negativeResidue) (η' : (s.conformal (f p)).negativeResidue)
    (hη : (framedNormalPoleChart g p F).HasMarkedPrincipalPart F α.val η.val)
    (hη' : (framedNormalPoleChart (conformalMetricOfContDiff g f hf) p
      (conformalPoleFrame F (f p))).HasMarkedPrincipalPart (conformalPoleFrame F (f p)) α.val η'.val) :
    η'.val = Real.exp (4 * f p) • η.val := by
  let C := framedNormalPoleChart g p F
  let D := framedNormalPoleChart (conformalMetricOfContDiff g f hf) p (conformalPoleFrame F (f p))
  let T := conformalNormalTransition g f hf p F
  have hc : C.chart.symm 0 = p := framedNormalPoleChart_symm_zero g p F
  have h0 : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hD : C.chart.symm 0 ∈ D.chart.source := by rw [hc]; exact D.pole_mem
  have ht : ContDiffAt ℝ 1 T 0 := by
    apply ContMDiffAt.contDiffAt
    exact ((D.chart.contMDiffOn.contMDiffAt (D.chart.open_source.mem_nhds hD)).comp 0
      (C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds h0))).of_le (by simp)
  have hcenter : T 0 = 0 := by change D.chart (C.chart.symm 0) = 0; rw [hc, D.pole_eq_zero]
  have he := polePrincipalPart_changeChart hη hη' T hcenter ht (Real.exp_ne_zero _)
    (fderiv_conformalNormalTransition g f hf p F)
    ((C.formCoordinates_transition D α.val).filter_mono nhdsWithin_le_nhds)
  apply (covariantExteriorBridge PoleModel 2).injective
  rw [map_smul]
  ext v
  have ev := DFunLike.congr_fun he (fun i => F.symm (v i))
  change (covariantExteriorBridge PoleModel 2 η'.val)
      (fun i => conformalPoleFrame F (f p) (F.symm (v i))) =
    Real.exp (f p) ^ 2 * (covariantExteriorBridge PoleModel 2 η.val)
      (fun i => F (F.symm (v i))) at ev
  have hcancel (i : Fin 2) : F (F.symm (v i)) = v i := F.apply_symm_apply (v i)
  simp only [conformalPoleFrame_apply, hcancel] at ev
  have hslots := (covariantExteriorBridge PoleModel 2 η'.val).map_smul_univ (fun _ => Real.exp (-f p)) v
  have ee := hslots.symm.trans ev
  rw [Fin.prod_univ_two, smul_eq_mul] at ee
  change (covariantExteriorBridge PoleModel 2 η'.val) v =
    Real.exp (4 * f p) * (covariantExteriorBridge PoleModel 2 η.val) v
  have hscale : Real.exp (4 * f p) = Real.exp (f p) ^ 4 := by
    simpa using Real.exp_nat_mul (f p) 4
  rw [hscale]
  rw [Real.exp_neg] at ee
  field_simp at ee
  linear_combination ee

/-- A separately supplied coordinate can be used when it agrees as a germ at the original pole. -/
theorem SmoothPoleChart.hasMarkedPrincipalPart_congr [I.Boundaryless] [T2Space (TangentBundle I M)]
    (C D : SmoothPoleChart I M p) (h : C.chart =ᶠ[𝓝 p] D.chart)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) (α : DifferentialForm I (poleOpen p) 2)
    (η : CovariantPoleTensor) :
    C.HasMarkedPrincipalPart F α η ↔ D.HasMarkedPrincipalPart F α η := by
  have he := C.inverse_germ_of_germ_eq D h
  apply tendsto_congr'
  filter_upwards [he.eventuallyEq_nhds.filter_mono nhdsWithin_le_nhds] with y hy
  have hd : @Eq (PoleModel →L[ℝ] PoleModel) (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm y)
      (mfderiv 𝓘(ℝ, PoleModel) I D.chart.symm y) := hy.mfderiv_eq
  have hv : C.formCoordinates α y = D.formCoordinates α y := by
    unfold SmoothPoleChart.formCoordinates
    rw [hd, hy.eq_of_nhds]
  simp only [hv]

/-- The covariant weight for the very same solution in two separately marked original
positive normal chart germs and their matched frames. -/
theorem RiemannianHodgeContract.markedPrincipalPart_conformal_of_germs
    [I.Boundaryless] [T2Space (TangentBundle I M)]
    {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (C D : SmoothPoleChart I M p)
    (hC : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (hD : D.chart =ᶠ[𝓝 p] (framedNormalPoleChart (conformalMetricOfContDiff g f hf) p
      (conformalPoleFrame F (f p))).chart)
    (α : poleSpace I d) (η : s.negativeResidue) (η' : (s.conformal (f p)).negativeResidue)
    (hη : C.HasMarkedPrincipalPart F α.val η.val)
    (hη' : D.HasMarkedPrincipalPart (conformalPoleFrame F (f p)) α.val η'.val) :
    η'.val = Real.exp (4 * f p) • η.val :=
  d.markedPrincipalPart_conformal f hf F α η η'
    ((C.hasMarkedPrincipalPart_congr _ hC _ _ _).mp hη)
    ((D.hasMarkedPrincipalPart_congr _ hD _ _ _).mp hη')

end SmoothPoincare.MasterTwo
