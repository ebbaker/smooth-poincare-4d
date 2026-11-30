import SmoothPoincare.MasterTwo.WeightedPunctureCompletion
import SmoothPoincare.MasterTwo.WeightedGaugeCoefficients
import DifferentialGeometry.Analysis.Integration.DivergenceTheorem.WithBoundary.Divergence.CovariantTrace
import DifferentialGeometry.Analysis.Integration.Measure.ModelHaar
import DifferentialGeometry.Topology.Manifold.OpenSubtypeModel
import DifferentialGeometry.Topology.Manifold.PartialDiffeomorph.Opens

/-! # Negative divergence in the Cartesian pole parametrization
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The formula uses the actual negative divergence on the puncture and the smooth
parametrization's Cartesian frame. -/

noncomputable section
open Bundle Manifold Set Filter MeasureTheory DifferentialGeometry
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Curvature
  DifferentialGeometry.Geometry.Operator DifferentialGeometry.Integral.DivergenceTheorem
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Tensor.Coordinates DifferentialGeometry.Analysis
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
private abbrev cartBasis := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
private abbrev cartVec (i : Fin 4) : PoleModel := EuclideanSpace.single i 1
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

private def densityFactor : ℝ :=
  Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume

private theorem cartBasis_apply (i : Fin 4) : cartBasis i = cartVec i := by
  simp [cartBasis, EuclideanSpace.basisFun_apply]

private theorem openModelBase (U : TopologicalSpace.Opens PoleModel) (x y : U) :
    y ∈ (trivializationAt PoleModel (TangentSpace 𝓘₄) x).baseSet := by
  rw [TangentBundle.trivializationAt_baseSet, TopologicalSpace.Opens.chartAt_eq,
    OpenPartialHomeomorph.subtypeRestr_source, chartAt_self_eq]
  trivial

private theorem openModelDensity (U : TopologicalSpace.Opens PoleModel)
    (q : SmoothRiemannianMetric 𝓘₄ U) (x y : U) (Q : PoleCartesianGram)
    (hQ : ∀ i j, Q i j = q.inner y (cartVec i) (cartVec j)) :
    densityFactor * chartDensity q x y = cartesianVolumeRatio Q := by
  rw [densityFactor, modelHaarScalarFactor_mul_chartDensity q x y (EuclideanSpace.basisFun (Fin 4) ℝ)]
  congr 2
  ext i j
  simp [symmL_opens_model, EuclideanSpace.basisFun_apply, hQ, cartVec]
  rfl

private theorem openModelChartCoeff (U : TopologicalSpace.Opens PoleModel) (x y : U)
    (Y : Cₛ^∞⟮𝓘₄; PoleModel, (TangentSpace 𝓘₄ : U → Type)⟯)
    (i : Fin (Module.finrank ℝ PoleModel)) :
    chartCoeff x Y i y = (chartModelBasis PoleModel).repr (Y y) i := by
  rw [chartCoeff_def]
  have hm := congrArg (fun L : PoleModel →L[ℝ] PoleModel => L (Y y))
    (continuousLinearMapAt_opens_model U x y)
  change (trivializationAt PoleModel (TangentSpace 𝓘₄) x).continuousLinearMapAt ℝ y (Y y) =
    Y y at hm
  let e := trivializationAt PoleModel (TangentSpace 𝓘₄) x
  have hval : e.continuousLinearMapAt ℝ y (Y y) = (e ⟨y, Y y⟩).2 := by
    exact congrFun ((e.continuousLinearMapAt_apply ℝ y).trans
      (e.coe_linearMapAt_of_mem (R := ℝ) (openModelBase U x y))) (Y y)
  exact congrArg (fun w : PoleModel => (chartModelBasis PoleModel).repr w i) (hval.symm.trans hm)

set_option backward.isDefEq.respectTransparency false in
private theorem openModelDivergence (U : TopologicalSpace.Opens PoleModel)
    (q : SmoothRiemannianMetric 𝓘₄ U) (x : U)
    (Y : Cₛ^∞⟮𝓘₄; PoleModel, (TangentSpace 𝓘₄ : U → Type)⟯)
    (G : PoleModel → PoleCartesianGram) (flux : Fin 4 → PoleModel → ℝ)
    (hG : ∀ᶠ y in 𝓝 (x : PoleModel), ∀ hy : y ∈ U, ∀ i j,
      G y i j = q.inner ⟨y, hy⟩ (cartVec i) (cartVec j))
    (hflux : ∀ᶠ y in 𝓝 (x : PoleModel), ∀ hy : y ∈ U, ∀ i,
      flux i y = cartesianVolumeRatio (G y) * cartBasis.repr (Y ⟨y, hy⟩) i) :
    divergence (metricCov q) Y x =
      (∑ i : Fin 4, fderiv ℝ (flux i) (x : PoleModel) (cartVec i)) /
        cartesianVolumeRatio (G (x : PoleModel)) := by
  let b := chartModelBasis PoleModel
  let F (i : Fin (Module.finrank ℝ PoleModel)) (y : PoleModel) :=
    chartCoeffOnE x Y i y * chartDensityOnE q x y
  let W (y : PoleModel) := ∑ i, F i y • b i
  have hx : (x : PoleModel) ∈ (extChartAt 𝓘₄ x).target := by
    rw [extChartAt_opens_target]; exact x.property
  have hU : (U : Set PoleModel) ∈ 𝓝 (x : PoleModel) := U.isOpen.mem_nhds x.property
  have hdF (i : Fin (Module.finrank ℝ PoleModel)) : DifferentiableAt ℝ (F i) (x : PoleModel) := by
    apply ((chartCoeffOnE_mul_chartDensityOnE_contDiffOn q x Y i).contDiffAt ?_).differentiableAt
      (by simp)
    rwa [extChartAt_opens_target]
  have hdW : DifferentiableAt ℝ W (x : PoleModel) := by
    exact DifferentiableAt.fun_sum fun i _ => (hdF i).smul_const (b i)
  have hW (y : U) : W y = chartDensity q x y • (Y y : PoleModel) := by
    unfold W F chartDensityOnE chartCoeffOnE
    rw [extChartAt_opens_symm_apply]
    simp_rw [openModelChartCoeff]
    calc
      _ = ∑ i, chartDensity q x y • (b.repr (Y y) i • b i) := by
        apply Finset.sum_congr rfl
        intro i _
        rw [smul_smul, mul_comm]
      _ = _ := by
        rw [← Finset.smul_sum]
        exact congrArg (fun w : PoleModel => chartDensity q x y • w) (b.sum_repr (Y y : PoleModel))
  have hρ := openModelDensity U q x x (G x) (hG.self_of_nhds x.property)
  have hinterior : x ∈ ModelWithCorners.interior (I := 𝓘₄) U := by
    rw [ModelWithCorners.interior_eq_univ]; trivial
  rw [metricCov, ← divergence_g_eq_leviCivita_divergence_of_isInteriorPoint q Y hinterior,
    divergence_g_def, localDivergence_def, extChartAt_opens_apply]
  change (∑ i, fderiv ℝ (F i) (x : PoleModel) (b i)) / chartDensity q x x = _
  have htrace : ∑ i, fderiv ℝ (F i) (x : PoleModel) (b i) =
      LinearMap.trace ℝ PoleModel (fderiv ℝ W (x : PoleModel)).toLinearMap := by
    rw [LinearMap.trace_eq_matrix_trace ℝ b, Matrix.trace]
    apply Finset.sum_congr rfl
    intro i _
    let c : PoleModel →L[ℝ] ℝ := (b.coord i).toContinuousLinearMap
    have heq : F i = c ∘ W := by
      funext y
      change F i y = (b.coord i) (∑ k, F k y • b k)
      rw [Module.Basis.coord_apply, b.repr_sum_self]
    rw [heq, (c.hasFDerivAt.comp (x : PoleModel) hdW.hasFDerivAt).fderiv,
      Matrix.diag_apply, LinearMap.toMatrix_apply]
    rfl
  have hcart (i : Fin 4) : fderiv ℝ (flux i) (x : PoleModel) (cartVec i) =
      densityFactor * cartBasis.repr ((fderiv ℝ W (x : PoleModel)) (cartVec i)) i := by
    let c : PoleModel →L[ℝ] ℝ := (cartBasis.coord i).toContinuousLinearMap
    have hev : flux i =ᶠ[𝓝 (x : PoleModel)] fun y => densityFactor * c (W y) := by
      filter_upwards [hU, hG, hflux] with y hy hg hf
      rw [hf hy i, ← openModelDensity U q x ⟨y, hy⟩ (G y) (hg hy)]
      change (densityFactor * chartDensity q x ⟨y, hy⟩) * _ = densityFactor * (cartBasis.coord i) (W y)
      rw [show W y = _ from hW ⟨y, hy⟩, map_smul, Module.Basis.coord_apply, smul_eq_mul]
      ring
    have hd := (c.hasFDerivAt.comp (x : PoleModel) hdW.hasFDerivAt).const_mul densityFactor
    rw [hev.fderiv_eq]
    change (fderiv ℝ (fun y => densityFactor * (c ∘ W) y) (x : PoleModel)) _ = _
    rw [hd.fderiv]
    rfl
  rw [htrace, ← hρ]
  simp_rw [hcart, ← cartBasis_apply, ← Finset.mul_sum]
  rw [LinearMap.trace_eq_matrix_trace ℝ cartBasis, Matrix.trace]
  change _ = (densityFactor * _) / (densityFactor * _)
  have hc : densityFactor ≠ 0 := by
    unfold densityFactor
    exact_mod_cast (Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure
      (modelHaar (E := PoleModel)) volume).ne'
  rw [mul_div_mul_left _ _ hc]
  simp only [Matrix.diag_apply, LinearMap.toMatrix_apply]
  rfl

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M}

private theorem densityFactor_pos : 0 < densityFactor := by
  unfold densityFactor
  exact_mod_cast (Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure
    (modelHaar (E := PoleModel)) volume)

/-- The Cartesian components of the pullback of a smooth potential by the end chart. -/
def parametricPotentialComponent (Φ : PartialDiffeomorph 𝓘₄ I PoleModel (poleOpen p) ∞)
    (a : DifferentialForm I (poleOpen p) 1) (j : Fin 4) (y : PoleModel) : ℝ :=
  (ContinuousAlternatingMap.ofSubsingletonLIE
    (𝕜 := ℝ) (E := TangentSpace I (Φ y)) (F := ℝ) (0 : Fin 1)).symm (a (Φ y))
      (mfderiv 𝓘₄ I (Φ : PoleModel → poleOpen p) y (EuclideanSpace.single j 1))

private theorem parametricPotentialComponent_eq_inner
    (h : SmoothRiemannianMetric I (poleOpen p))
    (Φ : PartialDiffeomorph 𝓘₄ I PoleModel (poleOpen p) ∞)
    (a : DifferentialForm I (poleOpen p) 1) (j : Fin 4) (y : PoleModel) :
    parametricPotentialComponent Φ a j y =
      h.inner (Φ y) (polePotentialSharp I h a (Φ y))
        (mfderiv 𝓘₄ I (Φ : PoleModel → poleOpen p) y (cartVec j)) := by
  rw [polePotentialSharp, inner_metricSharp]
  rfl

set_option backward.isDefEq.respectTransparency false in
/-- Voss–Weyl for the intrinsic negative divergence in the Cartesian frame of a
smooth partial diffeomorphism into the puncture. The ambient Gram representative
agrees with the pulled-back metric on a neighborhood of the calculation point. -/
theorem poleGaugeCodifferential_eq_parametricFlux
    (h : SmoothRiemannianMetric I (poleOpen p))
    (Φ : PartialDiffeomorph 𝓘₄ I PoleModel (poleOpen p) ∞)
    (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel} (hx : x ∈ Φ.source)
    (G : PoleModel → PoleCartesianGram)
    (hG : ∀ᶠ y in 𝓝 x, ∀ i j,
      G y i j = h.inner (Φ y)
        (mfderiv 𝓘₄ I (Φ : PoleModel → poleOpen p) y (EuclideanSpace.single i 1))
        (mfderiv 𝓘₄ I (Φ : PoleModel → poleOpen p) y (EuclideanSpace.single j 1))) :
    poleGaugeCodifferential I h a (Φ x) =
      -(∑ i : Fin 4, fderiv ℝ
        (fun y => ∑ j : Fin 4, cartesianGaugeFlux (G y) i j * parametricPotentialComponent Φ a j y)
        x (EuclideanSpace.single i 1)) / cartesianVolumeRatio (G x) := by
  let U : TopologicalSpace.Opens PoleModel := ⟨Φ.source, Φ.open_source⟩
  have hU : (U : Set PoleModel) ⊆ Φ.source := Subset.rfl
  let V : TopologicalSpace.Opens (poleOpen p) :=
    ⟨(Φ : PoleModel → poleOpen p) '' (U : Set PoleModel), image_opens_isOpen Φ hU⟩
  let Ψ : Diffeomorph 𝓘₄ I U V ∞ := Φ.toOpensDiffeo hU
  let u : U := ⟨x, hx⟩
  let X : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type)⟯ :=
    ⟨polePotentialSharp I h a, contMDiff_polePotentialSharp I h a⟩
  let Z := restrictOpenTangentSection V X
  let Y := pushFwdSectionCross Ψ.symm Z
  let q := Diffeomorph.pullbackMetricCross (h.restrictOpen V) Ψ
  have hY (y : U) :
      mfderiv 𝓘₄ I (Φ : PoleModel → poleOpen p) y (Y y) = X (Φ y) := by
    have hy := pushFwdSectionCross_apply_at_image Ψ.symm Z (Ψ y)
    rw [Ψ.symm_apply_apply] at hy
    change Y y = mfderiv I 𝓘₄ (Ψ.symm : V → U) (Ψ y) (Z (Ψ y)) at hy
    have hcomp : (Ψ : U → V) ∘ (Ψ.symm : V → U) = id := funext Ψ.apply_symm_apply
    have ho : MDifferentiableAt 𝓘₄ I (Ψ : U → V) (Ψ.symm (Ψ y)) := by
      rw [Ψ.symm_apply_apply]
      exact Ψ.contMDiff.mdifferentiable (by simp) y
    have he := mfderiv_comp (Ψ y) ho (Ψ.symm.contMDiff.mdifferentiable (by simp) (Ψ y))
    rw [hcomp, mfderiv_id, Ψ.symm_apply_apply] at he
    rw [← Φ.mfderiv_toOpensDiffeo hU y, hy]
    have hv := DFunLike.congr_fun he.symm (Z (Ψ y))
    have hz : Z (Ψ y) = X (Φ y) := restrictOpenTangentSection_apply V X (Ψ y)
    exact hv.trans hz
  have hG' : ∀ᶠ y in 𝓝 x, ∀ hy : y ∈ U, ∀ i j,
      G y i j = q.inner ⟨y, hy⟩ (cartVec i) (cartVec j) := by
    filter_upwards [hG] with y hg
    intro hy i j
    change _ = (Diffeomorph.pullbackMetricCross (h.restrictOpen V) (Φ.toOpensDiffeo hU)).inner
      ⟨y, hy⟩ (cartVec i) (cartVec j)
    rw [Diffeomorph.pullbackMetricCross_inner, Φ.mfderiv_toOpensDiffeo hU,
      Φ.mfderiv_toOpensDiffeo hU]
    exact hg i j
  let flux (i : Fin 4) (y : PoleModel) :=
    ∑ j : Fin 4, cartesianGaugeFlux (G y) i j * parametricPotentialComponent Φ a j y
  have hflux : ∀ᶠ y in 𝓝 x, ∀ hy : y ∈ U, ∀ i,
      flux i y = cartesianVolumeRatio (G y) * cartBasis.repr (Y ⟨y, hy⟩) i := by
    filter_upwards [hG'] with y hg
    intro hy i
    let v : U := ⟨y, hy⟩
    have hρ : 0 < cartesianVolumeRatio (G y) := by
      rw [← openModelDensity U q u v (G y) (hg hy)]
      exact mul_pos densityFactor_pos (chartDensity_pos q u (openModelBase U u v))
    have hdet : IsUnit (Matrix.of (G y)).det :=
      (Real.sqrt_pos.mp hρ).ne'.isUnit
    let c : Fin 4 → ℝ := fun j => cartBasis.repr (Y v) j
    have hsys : (Matrix.of (G y)).mulVec c = fun j => parametricPotentialComponent Φ a j y := by
      funext j
      have hcomponent : parametricPotentialComponent Φ a j y = q.inner v (cartVec j) (Y v) := by
        rw [parametricPotentialComponent_eq_inner h, q.symm, Diffeomorph.pullbackMetricCross_inner]
        change _ = h.inner (Φ y) _ _
        rw [Φ.mfderiv_toOpensDiffeo hU, Φ.mfderiv_toOpensDiffeo hU, hY]
        rfl
      rw [hcomponent]
      conv_rhs => rw [← cartBasis.sum_repr (Y v)]
      rw [map_sum, Matrix.mulVec, dotProduct]
      apply Finset.sum_congr rfl
      intro k _
      rw [map_smul, smul_eq_mul, Matrix.of_apply, hg hy j k, cartBasis_apply]
      exact mul_comm _ _
    have hinv : (Matrix.of (G y))⁻¹.mulVec (fun j => parametricPotentialComponent Φ a j y) = c := by
      rw [← hsys, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hdet, Matrix.one_mulVec]
    have hi := congrFun hinv i
    change (∑ j, cartesianCometric (G y) i j * parametricPotentialComponent Φ a j y) = c i at hi
    simp only [flux, cartesianGaugeFlux, mul_assoc, ← Finset.mul_sum, hi]
    rfl
  have hpush : pushFwdSectionCross Ψ Y = Z := by
    ext z
    obtain ⟨y, rfl⟩ := Ψ.surjective z
    change pushFwdSectionCross Ψ Y (Ψ y) = Z (Ψ y)
    rw [pushFwdSectionCross_apply_at_image]
    have hz : Z (Ψ y) = X (Φ y) := restrictOpenTangentSection_apply V X (Ψ y)
    exact (Φ.mfderiv_toOpensDiffeo hU y (Y y)).trans ((hY y).trans hz.symm)
  have hdiv := divergence_metricCov_pullbackCross (h.restrictOpen V) Ψ Y u
  rw [hpush, divergence_metricCov_restrictOpen] at hdiv
  change _ = divergence (metricCov h) (polePotentialSharp I h a) (Φ x) at hdiv
  rw [poleGaugeCodifferential, ← show divergence (metricCov h) _ _ =
    divergence (leviCivitaConnectionOfMetric h) (polePotentialSharp I h a) (Φ x) from rfl, ← hdiv]
  rw [openModelDivergence U q u Y G flux hG' hflux, neg_div]

private theorem gaugeFlux_differentiableAt {Q : PoleCartesianGram}
    (hρ : 0 < cartesianVolumeRatio Q) (i j : Fin 4) :
    DifferentiableAt ℝ (fun R => cartesianGaugeFlux R i j) Q := by
  have hdet : (Matrix.of Q).det ≠ 0 := (Real.sqrt_pos.mp hρ).ne'
  have hentries (i j : Fin 4) : ContDiff ℝ ∞ (fun R : PoleCartesianGram => Matrix.of R i j) := by
    change ContDiff ℝ ∞ (fun R : PoleCartesianGram => R i j)
    fun_prop
  have hD := (contDiff_det_of_entries Matrix.of hentries).contDiffAt (x := Q)
  have hd := (hD.sqrt hdet).differentiableAt (by simp)
  have hI := (contDiffAt_inv_of_entries Matrix.of hentries hdet i j).differentiableAt (by simp)
  exact hd.mul hI

/-- The same scalar slot after multiplication by the Cartesian radius, with the
principal derivative and the previously estimated drift displayed separately. -/
theorem norm_mul_poleGaugeCodifferential_eq_parametricPrincipal_add_drift
    (h : SmoothRiemannianMetric I (poleOpen p))
    (Φ : PartialDiffeomorph 𝓘₄ I PoleModel (poleOpen p) ∞)
    (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel} (hx : x ∈ Φ.source)
    (G : PoleModel → PoleCartesianGram)
    (hG : ∀ᶠ y in 𝓝 x, ∀ i j,
      G y i j = h.inner (Φ y)
        (mfderiv 𝓘₄ I (Φ : PoleModel → poleOpen p) y (EuclideanSpace.single i 1))
        (mfderiv 𝓘₄ I (Φ : PoleModel → poleOpen p) y (EuclideanSpace.single j 1)))
    (hdG : DifferentiableAt ℝ G x)
    (hρ : 0 < cartesianVolumeRatio (G x))
    (ha : ∀ j, DifferentiableAt ℝ (parametricPotentialComponent Φ a j) x) :
    ‖x‖ * poleGaugeCodifferential I h a (Φ x) =
      -(∑ i : Fin 4, ∑ j : Fin 4, cartesianCometric (G x) i j *
        fderiv ℝ (parametricPotentialComponent Φ a j) x (‖x‖ • EuclideanSpace.single i 1)) +
      ∑ j : Fin 4, cylindricalGaugeDrift G j x * parametricPotentialComponent Φ a j x := by
  let ρ := cartesianVolumeRatio (G x)
  let A := parametricPotentialComponent Φ a
  let P (i j : Fin 4) := cartesianCometric (G x) i j *
    fderiv ℝ (A j) x (cartVec i)
  let T (i j : Fin 4) := fderiv ℝ ((fun Q => cartesianGaugeFlux Q i j) ∘ G) x (cartVec i) * A j x
  have hf (i j : Fin 4) : DifferentiableAt ℝ ((fun Q => cartesianGaugeFlux Q i j) ∘ G) x :=
    (gaugeFlux_differentiableAt hρ i j).comp x hdG
  have hflux (i : Fin 4) :
      fderiv ℝ (fun y => ∑ j : Fin 4, cartesianGaugeFlux (G y) i j * A j y) x (cartVec i) =
        ρ * (∑ j, P i j) + ∑ j, T i j := by
    have hd (j : Fin 4) :
        DifferentiableAt ℝ (fun y => cartesianGaugeFlux (G y) i j * A j y) x :=
      (hf i j).mul (ha j)
    rw [fderiv_fun_sum (fun j _ => hd j), _root_.sum_apply,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    have hd' : DifferentiableAt ℝ (fun y => cartesianGaugeFlux (G y) i j) x := hf i j
    have ha' : DifferentiableAt ℝ (A j) x := ha j
    rw [fderiv_fun_mul hd' ha']
    simp only [_root_.add_apply, _root_.smul_apply,
      smul_eq_mul, cartesianGaugeFlux, P, T, ρ]
    ring_nf
    rfl
  have hprin :
      ∑ i : Fin 4, ∑ j : Fin 4, cartesianCometric (G x) i j *
        fderiv ℝ (A j) x (‖x‖ • cartVec i) = ‖x‖ * ∑ i, ∑ j, P i j := by
    simp only [Finset.mul_sum, map_smul, smul_eq_mul, P]
    exact congrArg (fun f : Fin 4 → ℝ => ∑ i, f i) (funext fun i =>
      Finset.sum_congr rfl fun j _ => by ring)
  have hdrift : ∑ j : Fin 4, cylindricalGaugeDrift G j x * A j x =
      -(‖x‖ / ρ) * ∑ i, ∑ j, T i j := by
    rw [Finset.sum_comm, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    simp only [cylindricalGaugeDrift, Finset.mul_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    simp only [T, ρ]
    ring
  rw [poleGaugeCodifferential_eq_parametricFlux h Φ a hx G hG]
  change ‖x‖ * (-(∑ i : Fin 4,
    fderiv ℝ (fun y => ∑ j : Fin 4, cartesianGaugeFlux (G y) i j * A j y) x (cartVec i)) / ρ) =
    -(∑ i : Fin 4, ∑ j : Fin 4, cartesianCometric (G x) i j *
      fderiv ℝ (A j) x (‖x‖ • cartVec i)) + ∑ j : Fin 4, cylindricalGaugeDrift G j x * A j x
  rw [hprin, hdrift]
  simp_rw [hflux, Finset.sum_add_distrib, ← Finset.mul_sum]
  field_simp [show ρ ≠ 0 from hρ.ne']
  ring

end SmoothPoincare.MasterTwo
