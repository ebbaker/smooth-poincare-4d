import SmoothPoincare.MasterTwo.MarkedEndRadius
import SmoothPoincare.MasterTwo.PoleInversion
import DifferentialGeometry.Geometry.Exponential.NormalCoordinates.GramJets
import DifferentialGeometry.Analysis.Integration.Measure.ParamDensityComposition
import DifferentialGeometry.Analysis.Integration.Measure.ParamDensityCongruence

/-! # The original marked normal metric and its inverted coefficients
Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
The frame can be any of the original orthonormal frames. All estimates use
the given inverse chart germ and the same extension of inverse radius. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Tensor.Coordinates DifferentialGeometry.Geometry.Riemannian
  DifferentialGeometry.Geometry.Riemannian.VolumeComparison
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Geometry.Riemannian.Exponential Filter Set
open scoped Manifold ContDiff Topology Matrix.Norms.Elementwise

namespace SmoothPoincare.MasterTwo

abbrev PoleMetricForm := PoleModel →L[ℝ] PoleModel →L[ℝ] ℝ
private local instance : NormedAddCommGroup (PoleModel →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleModel →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup PoleMetricForm := ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ PoleMetricForm := ContinuousLinearMap.toNormedSpace
private abbrev J := Fin (Module.finrank ℝ PoleModel)
private abbrev Gram := Matrix J J ℝ

private def gramToForm : Gram →L[ℝ] PoleMetricForm :=
  LinearMap.toContinuousLinearMap
    { toFun := fun A => (A.toBilin (chartModelBasis PoleModel)).toContinuousBilinearMap
      map_add' := by intro A B; ext v w; simp
      map_smul' := by intro c A; ext v w; simp }

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}

/-- Compact chart metric in the author's coordinates, on its coordinate domain. -/
def markedNormalMetric (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (y : PoleModel) : PoleMetricForm :=
  let L := mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm y
  (ContinuousLinearMap.precomp ℝ L).comp ((g.inner (C.chart.symm y)).comp L)

private theorem metric_gram (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (y : PoleModel) : markedNormalMetric g C y = gramToForm (paramGramMatrix g C.chart.symm y) := by
  have h : (markedNormalMetric g C y).toBilinForm.toMatrix (chartModelBasis PoleModel) =
      paramGramMatrix g C.chart.symm y := by ext i j; rw [LinearMap.BilinForm.toMatrix_apply]; rfl
  rw [← h]
  ext v w
  change _ = (((markedNormalMetric g C y).toBilinForm.toMatrix _).toBilin _) v w
  rw [Matrix.toBilin_toMatrix]
  rfl

variable [I.Boundaryless] [T2Space (TangentBundle I M)] [T2Space M]

/-- Smooth metric coefficients and the vanishing first jet in the *specified* normal germ. -/
theorem markedNormalMetric_jet (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    markedNormalMetric g C 0 = innerSL ℝ ∧ ContDiffAt ℝ ∞ (markedNormalMetric g C) 0 ∧
      fderiv ℝ (markedNormalMetric g C) 0 = 0 := by
  let L : PoleModel ≃L[ℝ] PoleModel := F
  let A := LinearMap.toMatrix (chartModelBasis PoleModel) (chartModelBasis PoleModel) L.toLinearMap
  let K : Gram →L[ℝ] Gram := LinearMap.toContinuousLinearMap
    { toFun := fun B => A.transpose * B * A
      map_add' := by intro B D; simp [Matrix.mul_add, Matrix.add_mul]
      map_smul' := by intro c B; simp }
  have hzero : C.chart.symm 0 = p := by rw [← C.pole_eq_zero]; exact C.chart.left_inv C.pole_mem
  have hd := mfderiv_smoothPoleChart_symm_zero_of_normal_germ g p F C hn
  refine ⟨?_, ?_⟩
  · ext v w
    change g.inner (C.chart.symm 0)
      ((mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm 0) v)
      ((mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm 0) w) = inner ℝ v w
    rw [hd, hzero]
    exact ho v w
  have hψ : (C.chart.symm : PoleModel → M) =ᶠ[𝓝 0] expMapDiffeo g p ∘ L :=
    C.inverse_germ_of_germ_eq _ hn
  have hsrc : ∀ᶠ y : PoleModel in 𝓝 0, L y ∈ (expMapDiffeo g p).source :=
    L.continuous.continuousAt.preimage_mem_nhds (by
      simpa using (expMapDiffeo g p).open_source.mem_nhds (zero_mem_expMapDiffeo_source g p))
  have hgerm : markedNormalMetric g C =ᶠ[𝓝 0]
      fun y => gramToForm (K (normalGramMatrix g p (L y))) := by
    filter_upwards [paramGramMatrix_eventuallyEq g hψ, hsrc] with y hy hs
    rw [metric_gram, hy, paramGramMatrix_comp g ((expMapDiffeo g p).mdifferentiableAt one_ne_zero hs)
      L.differentiableAt, L.fderiv]
    rfl
  have hc := contDiffAt_normalGramMatrix_zero g p
  have hcomp : ContDiffAt ℝ ∞ (fun y => gramToForm (K (normalGramMatrix g p (L y)))) 0 :=
    gramToForm.contDiff.contDiffAt.comp 0 (K.contDiff.contDiffAt.comp 0
      ((by simpa using hc : ContDiffAt ℝ ∞ (normalGramMatrix g p) (L 0)).comp 0 L.contDiff.contDiffAt))
  refine ⟨hcomp.congr_of_eventuallyEq hgerm, ?_⟩
  have hdiff : HasFDerivAt (normalGramMatrix g p) (0 : PoleModel →L[ℝ] Gram) (L 0) := by
    rw [map_zero]
    exact (fderiv_normalGram_zero g p) ▸ (hc.differentiableAt (by simp)).hasFDerivAt
  have hD := gramToForm.hasFDerivAt.comp 0 (K.hasFDerivAt.comp 0
      (hdiff.comp 0 L.hasFDerivAt))
  rw [hgerm.fderiv_eq]
  exact hD.fderiv.trans (by apply ContinuousLinearMap.ext; intro v; change gramToForm (K 0) = (0 : PoleMetricForm); simp)

/-- A quadratic compact-coordinate error and its first derivative, with a common local bound. -/
theorem normalJet_bounds {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {G : PoleModel → V} (hs : ContDiffAt ℝ ∞ G 0) (hj : fderiv ℝ G 0 = 0) :
    ∃ b K : ℝ, 0 < b ∧ 0 ≤ K ∧ ∀ y, ‖y‖ < b →
      ‖G y - G 0‖ ≤ K * ‖y‖ ^ 2 ∧ ‖fderiv ℝ G y‖ ≤ K * ‖y‖ := by
  have hD := (hs.fderiv_right (m := 1) (by simp)).differentiableAt (by norm_num)
  obtain ⟨K, hK, hB⟩ := hD.isBigO_sub.exists_pos
  have hev : ∀ᶠ y in 𝓝 (0 : PoleModel), DifferentiableAt ℝ G y ∧
      ‖fderiv ℝ G y‖ ≤ K * ‖y‖ := by
    filter_upwards [(hs.of_le (show (1 : WithTop ℕ∞) ≤ ∞ by simp)).eventually (by simp), hB.bound] with y hy hb
    exact ⟨hy.differentiableAt (by simp), by simpa [hj] using hb⟩
  obtain ⟨b, hb, hball⟩ := Metric.mem_nhds_iff.mp hev
  refine ⟨b, K, hb, hK.le, fun y hy => ?_⟩
  have hlocal (z : PoleModel) (hz : z ∈ Metric.closedBall 0 ‖y‖) :=
    hball (show z ∈ Metric.ball 0 b by simpa using (show ‖z‖ ≤ ‖y‖ by simpa using hz).trans_lt hy)
  have h := (convex_closedBall (0 : PoleModel) ‖y‖).norm_image_sub_le_of_norm_fderiv_le
    (fun z hz => (hlocal z hz).1) (fun z hz =>
      (hlocal z hz).2.trans (mul_le_mul_of_nonneg_left (by simpa using hz : ‖z‖ ≤ ‖y‖) hK.le))
    (Metric.mem_closedBall_self (norm_nonneg y)) (show y ∈ Metric.closedBall 0 ‖y‖ by simp)
  exact ⟨by simpa [pow_two, mul_assoc] using h, (hball (by simpa using hy)).2⟩

end SmoothPoincare.MasterTwo
