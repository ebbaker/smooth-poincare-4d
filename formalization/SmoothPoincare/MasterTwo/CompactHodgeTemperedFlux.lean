import SmoothPoincare.MasterTwo.CompactHodgeLocalizedFlux
import SmoothPoincare.MasterTwo.CompactHodgeFourierEntry

/-! # The compact Hodge cutoff equation in complex tempered distributions -/

noncomputable section
open DifferentialGeometry MeasureTheory Metric Set
open scoped ContDiff Manifold SchwartzMap LineDeriv

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p z : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M z}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

local notation "Cov" => (PoleModel →L[ℝ] ℝ)
local notation "Pairing" => (PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))

/-- The complexification of one actual localized column, including the physical density. -/
def compactHodgeLocalizedColumn (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M z)
    (A : M → Pairing) (F : M → PoleTwoForm) (χ : PoleModel → ℝ) (η : Cov)
    (i : Fin 4) (x : PoleModel) : ℂ :=
  (χ x * compactHodgeFlux g C A F x (EuclideanSpace.proj i) η : ℝ)

/-- The complexified flux against the actual differential of the cutoff. -/
def compactHodgeCutoffFlux (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M z)
    (A : M → Pairing) (F : M → PoleTwoForm) (χ : PoleModel → ℝ) (η : Cov) (x : PoleModel) : ℂ :=
  compactHodgeFlux g C A F x (fderiv ℝ χ x) η

/-- Expansion in the four constant chart covectors, including the smooth cutoff. -/
theorem compactHodgeFlux_sum_columns (A : M → Pairing) (F : M → PoleTwoForm) (χ : PoleModel → ℝ)
    (x : PoleModel) (ξ η : Cov) :
    χ x * compactHodgeFlux g C A F x ξ η = ∑ i : Fin 4,
      ξ (EuclideanSpace.basisFun (Fin 4) ℝ i) * (compactHodgeLocalizedColumn g C A F χ η i x).re := by
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  have he : ξ = ∑ i : Fin 4, ξ (b i) • EuclideanSpace.proj i := by
    ext v
    conv_lhs => rw [← b.toBasis.sum_repr v]
    simp only [map_sum, map_smul, sum_apply, smul_apply, EuclideanSpace.proj, smul_eq_mul]
    exact Finset.sum_congr rfl (fun i _ => mul_comm _ _)
  let q := C.chart.symm x
  let D := mfderiv I 𝓘(ℝ, PoleModel) C.chart q
  let one := ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  let L : Cov →L[ℝ] ℝ := compactPoleJacobian g C x • (A q).toContinuousLinearMap.flip (F q) ∘L
    ((ContinuousAlternatingMap.wedgeProductL (m := 1) (n := 1)
      (ContinuousLinearMap.mul ℝ ℝ)).flip (one (η.comp D))) ∘L
      one.toContinuousLinearEquiv.toContinuousLinearMap ∘L
      (ContinuousLinearMap.compL ℝ PoleModel PoleModel ℝ).flip D
  change χ x * L ξ = ∑ i : Fin 4, ξ (b i) * (χ x * L (EuclideanSpace.proj i))
  conv_lhs => rw [he]
  simp only [map_sum, map_smul, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

private theorem integrable_schwartz_mul (φ : 𝓢(PoleModel, ℂ)) {f : PoleModel → ℂ}
    (hf : Integrable f) : Integrable (fun x => φ x * f x) :=
  hf.bdd_mul φ.continuous.aestronglyMeasurable
    (Filter.Eventually.of_forall (SchwartzMap.norm_le_seminorm ℂ φ))

private theorem l1_tempered_apply {f : PoleModel → ℂ} (hf : Integrable f) (φ : 𝓢(PoleModel, ℂ)) :
    (hf.toL1 f : 𝓢'(PoleModel, ℂ)) φ = ∫ x, φ x * f x := by
  rw [Lp.toTemperedDistribution_apply]
  apply integral_congr_ae
  filter_upwards [hf.coeFn_toL1] with x hx
  rw [smul_eq_mul, hx]

/-- The complexified localized columns and cutoff flux are in `H^{-3,2}`. The sum
of the four distributional derivatives of the columns equals the cutoff flux. -/
theorem CompactHodgeChartTests.temperedFlux
    {A : M → Pairing} {F : M → PoleTwoForm} {R : ℝ} (ht : CompactHodgeChartTests g C R A F)
    {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ ball 0 R) (η : Cov) :
    let a := compactHodgeLocalizedColumn g C A F χ η
    let k := compactHodgeCutoffFlux g C A F χ η
    ∃ (ha : ∀ i, Integrable (a i)) (hk : Integrable k),
      (∀ i, TemperedDistribution.MemSobolev (-3) 2 ((ha i).toL1 (a i) : 𝓢'(PoleModel, ℂ))) ∧
      TemperedDistribution.MemSobolev (-3) 2 (hk.toL1 k : 𝓢'(PoleModel, ℂ)) ∧
      (∑ i : Fin 4, ∂_{EuclideanSpace.basisFun (Fin 4) ℝ i}
        ((ha i).toL1 (a i) : 𝓢'(PoleModel, ℂ))) = (hk.toL1 k : 𝓢'(PoleModel, ℂ)) := by
  intro a k
  have ha (i : Fin 4) : Integrable (a i) := by
    let c : Cov := EuclideanSpace.proj i
    have hp := (ht.localizedFlux hχ hs c.contDiff η).1
    change Integrable (fun x => ((χ x * compactHodgeFlux g C A F x c η : ℝ) : ℂ))
    simpa only [c.fderiv, Complex.ofRealCLM_apply] using Complex.ofRealCLM.integrable_comp hp
  have hk : Integrable k := by
    have hp := (ht.localizedFlux hχ hs (contDiff_const (c := (1 : ℝ))) η).2.1
    change Integrable (fun x => (compactHodgeFlux g C A F x (fderiv ℝ χ x) η : ℂ))
    simpa only [one_mul, Complex.ofRealCLM_apply] using Complex.ofRealCLM.integrable_comp hp
  refine ⟨ha, hk, fun i => compactHodgeFourierEntry_memSobolev (ha i),
    compactHodgeFourierEntry_memSobolev hk, ?_⟩
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  ext φ
  have hInt (i : Fin 4) : Integrable (fun x => (∂_{b i} φ) x * a i x) :=
    integrable_schwartz_mul _ (ha i)
  have hSum : Integrable (fun x => ∑ i : Fin 4, (∂_{b i} φ) x * a i x) :=
    integrable_finsetSum _ (fun i _ => hInt i)
  have hRight : Integrable (fun x => φ x * k x) := integrable_schwartz_mul φ hk
  have hRe (x v : PoleModel) :
      fderiv ℝ (fun y => (φ y).re) x v = (fderiv ℝ (⇑φ) x v).re :=
    DFunLike.congr_fun ((Complex.reCLM.hasFDerivAt).comp x φ.differentiableAt.hasFDerivAt).fderiv v
  have hIm (x v : PoleModel) :
      fderiv ℝ (fun y => (φ y).im) x v = (fderiv ℝ (⇑φ) x v).im :=
    DFunLike.congr_fun ((Complex.imCLM.hasFDerivAt).comp x φ.differentiableAt.hasFDerivAt).fderiv v
  have hreSmooth : ContDiff ℝ ∞ (fun y => (φ y).re) := Complex.reCLM.contDiff.comp (φ.smooth _)
  have himSmooth : ContDiff ℝ ∞ (fun y => (φ y).im) := Complex.imCLM.contDiff.comp (φ.smooth _)
  have hcomplex : (∫ x, ∑ i : Fin 4, (∂_{b i} φ) x * a i x) = -(∫ x, φ x * k x) := by
    apply Complex.ext
    · have hSumRe := integral_re hSum
      have hRightRe := integral_re hRight
      simp only [RCLike.re_eq_complex_re] at hSumRe hRightRe
      rw [Complex.neg_re, ← hSumRe, ← hRightRe]
      have h := (ht.localizedFlux hχ hs hreSmooth η).2.2
      simp_rw [compactHodgeFlux_sum_columns A F χ] at h
      simpa only [b, a, k, compactHodgeLocalizedColumn, compactHodgeCutoffFlux,
        Complex.re_sum, Complex.re_mul_ofReal, Complex.ofReal_re,
        SchwartzMap.lineDerivOp_apply_eq_fderiv, hRe] using h
    · have hSumIm := integral_im hSum
      have hRightIm := integral_im hRight
      simp only [RCLike.im_eq_complex_im] at hSumIm hRightIm
      rw [Complex.neg_im, ← hSumIm, ← hRightIm]
      have h := (ht.localizedFlux hχ hs himSmooth η).2.2
      simp_rw [compactHodgeFlux_sum_columns A F χ] at h
      simpa only [b, a, k, compactHodgeLocalizedColumn, compactHodgeCutoffFlux,
        Complex.im_sum, Complex.im_mul_ofReal, Complex.ofReal_re,
        SchwartzMap.lineDerivOp_apply_eq_fderiv, hIm] using h
  let ev := PointwiseConvergenceCLM.evalCLM (RingHom.id ℂ) ℂ (𝕜₂ := ℂ) φ
  change ev (∑ i : Fin 4, ∂_{b i} ((ha i).toL1 (a i) : 𝓢'(PoleModel, ℂ))) = ev (hk.toL1 k)
  rw [map_sum]
  change (∑ i : Fin 4, (∂_{b i} ((ha i).toL1 (a i) : 𝓢'(PoleModel, ℂ))) φ) =
    (hk.toL1 k : 𝓢'(PoleModel, ℂ)) φ
  simp_rw [TemperedDistribution.lineDerivOp_apply_apply, map_neg, l1_tempered_apply]
  change (∑ i : Fin 4, -(∫ x, (∂_{b i} φ) x * a i x)) = ∫ x, φ x * k x
  rw [Finset.sum_neg_distrib, ← integral_finsetSum Finset.univ (fun i _ => hInt i), hcomplex, neg_neg]

/-- In a smaller ball where the cutoff is one, each localized column equals its original
coefficient and the source of the tempered equation vanishes pointwise. -/
theorem compactHodgeTemperedFlux_eq_and_zero_on_ball
    (A : M → Pairing) (F : M → PoleTwoForm) {χ : PoleModel → ℝ} {r : ℝ}
    (hχ : EqOn χ (fun _ => 1) (ball 0 r)) {x : PoleModel} (hx : x ∈ ball 0 r) (η : Cov) :
    (∀ i, compactHodgeLocalizedColumn g C A F χ η i x =
      (compactHodgeFlux g C A F x (EuclideanSpace.proj i) η : ℂ)) ∧
      compactHodgeCutoffFlux g C A F χ η x = 0 := by
  constructor
  · intro i
    simp [compactHodgeLocalizedColumn, hχ hx]
  · have h := (compactHodgeFlux_localized_eq_and_error_zero_on_ball (g := g) (C := C)
      A F (ψ := fun _ => 1) hχ hx 0 η).2
    simpa [compactHodgeCutoffFlux] using congrArg Complex.ofReal h

variable [I.Boundaryless] [T2Space M] [SigmaCompactSpace M]

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩

/-- The original compact weak negative field supplies the tempered equation for either
of its actual wedge and metric flux pairings, on the same chart and cutoff. -/
theorem CompactPoleL1WeakNegative.temperedFlux {d : RiemannianHodgeContract I g ν p s}
    {F : M → PoleTwoForm} (h : CompactPoleL1WeakNegative d F)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (A : M → Pairing) (hA : A = (fun q => (d.scale q).formWedge) ∨ A = (fun q => (d.scale q).formMetric))
    {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ) (hs : tsupport χ ⊆ ball 0 R) (η : Cov) :
    let a := compactHodgeLocalizedColumn g C A F χ η
    let k := compactHodgeCutoffFlux g C A F χ η
    ∃ (ha : ∀ i, Integrable (a i)) (hk : Integrable k),
      (∀ i, TemperedDistribution.MemSobolev (-3) 2 ((ha i).toL1 (a i) : 𝓢'(PoleModel, ℂ))) ∧
      TemperedDistribution.MemSobolev (-3) 2 (hk.toL1 k : 𝓢'(PoleModel, ℂ)) ∧
      (∑ i : Fin 4, ∂_{EuclideanSpace.basisFun (Fin 4) ℝ i}
        ((ha i).toL1 (a i) : 𝓢'(PoleModel, ℂ))) = (hk.toL1 k : 𝓢'(PoleModel, ℂ)) := by
  obtain ⟨hw, hm⟩ := h.chartTests C hR
  rcases hA with rfl | rfl
  · exact hw.temperedFlux hχ hs η
  · exact hm.temperedFlux hχ hs η

end SmoothPoincare.MasterTwo
