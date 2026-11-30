import SmoothPoincare.MasterTwo.WeightedMarkedTail
import SmoothPoincare.MasterTwo.WeightedGaugeCoefficients
import DifferentialGeometry.Analysis.Integration.Measure.ModelHaar
import DifferentialGeometry.Analysis.Integration.Measure.Parametric.Integration

/-! # The physical Riemannian volume in the marked inverted chart
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The change from the library's model Haar measure to Cartesian volume is included. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Tensor.Coordinates Filter Set MeasureTheory
open scoped Manifold ContDiff Topology ENNReal

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M} [T2Space M]
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

private theorem weighted_param_density (h : SmoothRiemannianMetric I (poleOpen p))
    (η : PoleModel → poleOpen p) (x : PoleModel) :
    (Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume : ℝ) * paramDensity h η x =
      Real.sqrt (Matrix.of fun i j : Fin 4 => h.inner (η x)
        ((mfderiv 𝓘(ℝ,PoleModel) I η x) (EuclideanSpace.single i 1))
        ((mfderiv 𝓘(ℝ,PoleModel) I η x) (EuclideanSpace.single j 1))).det := by
  let L : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘(ℝ,PoleModel) I η x
  let B : LinearMap.BilinForm ℝ PoleModel := (h.inner (η x)).toBilinForm.comp L.toLinearMap L.toLinearMap
  have hh := modelHaarScalarFactor_mul_sqrt_det_toMatrix B (EuclideanSpace.basisFun (Fin 4) ℝ)
  have ha : B.toMatrix (chartModelBasis PoleModel) = paramGramMatrix h η x := by
    ext i j; rw [LinearMap.BilinForm.toMatrix_apply]; rfl
  have hb : B.toMatrix (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis = Matrix.of
      (fun i j : Fin 4 => h.inner (η x) (L (EuclideanSpace.single i 1)) (L (EuclideanSpace.single j 1))) := by
    ext i j; simp only [LinearMap.BilinForm.toMatrix_apply, OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply]; rfl
  rw [ha, hb] at hh
  exact hh

/-- The inverse end parametrization is smooth and injective on a full exterior.
It pushes the actual Cartesian Gram density to physical Riemannian volume on
each measurable subset of that exterior. Values of η outside it are immaterial. -/
theorem MarkedEndRadius.physicalTailVolume [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
    [I.Boundaryless] (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) :
    ∃ (R : ℝ) (η : PoleModel → poleOpen p), 0 < R ∧
      ContMDiffOn 𝓘(ℝ,PoleModel) I ∞ η {x | R < ‖x‖} ∧ InjOn η {x | R < ‖x‖} ∧
      (∀ x, R < ‖x‖ → (η x).val = C.chart.symm (poleInversion x) ∧ e.radius (η x) = ‖x‖) ∧
      ∀ K : Set PoleModel, MeasurableSet K → K ⊆ {x | R < ‖x‖} →
        Measure.map η ((volume.restrict K).withDensity
          (fun x => ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C x)))) =
        (riemannianVolumeMeasure I (poleOpen p) (poleEndMetric I g p e.logFactor e.smooth_logFactor)).restrict
          (η '' K) := by
  classical
  obtain ⟨b, U, hb, _, _, _, _, _, hr, htail⟩ := e.exists_cartesianTail C
  let V : Set PoleModel := {x | b⁻¹ < ‖x‖}
  have hV : IsOpen V := isOpen_lt continuous_const continuous_norm
  let y₀ := (b⁻¹ + 1) • EuclideanSpace.single (0 : Fin 4) (1 : ℝ)
  have hbase : b⁻¹ < ‖y₀‖ := by simp [y₀, norm_smul, abs_of_pos (by positivity : 0 < b⁻¹+1)]
  let q₀ : poleOpen p := ⟨_, (htail _ hbase).2.2⟩
  let η : PoleModel → poleOpen p := fun x => if hx : x ∈ V then
    ⟨_, (htail x hx).2.2⟩ else q₀
  have hη (x : PoleModel) (hx : x ∈ V) : (η x).val = C.chart.symm (poleInversion x) := by simp [η, hx]
  have hc (x : PoleModel) (hx : x ∈ V) : C.chart (η x).val = poleInversion x :=
    (congrArg C.chart (hη x hx)).trans (C.chart.right_inv (htail x hx).1)
  have hR (x : PoleModel) (hx : x ∈ V) : e.radius (η x) = ‖x‖ := by
    have hu := (hη x hx).symm ▸ (htail x hx).2.1
    simpa only [hc x hx, poleInversion_involutive] using hr (η x) hu
  have h0 (x : PoleModel) (hx : x ∈ V) : x ≠ 0 :=
    norm_pos_iff.mp ((inv_pos.mpr hb).trans hx)
  have heq (x : PoleModel) (hx : x ∈ V) : Subtype.val ∘ η =ᶠ[𝓝 x] C.chart.symm ∘ poleInversion :=
    (show ∀ᶠ y in 𝓝 x, y ∈ V from hV.mem_nhds hx).mono fun y hy => hη y hy
  have hηsmooth (x : PoleModel) (hx : x ∈ V) : ContMDiffAt 𝓘(ℝ,PoleModel) I ∞ η x := by
    apply (ContMDiffAt.subtypeVal_comp_iff (poleOpen p) η x).mp
    have hh : ContDiffAt ℝ ∞ (poleInversion : PoleModel → PoleModel) x :=
      contDiffAt_const.inversion contDiffAt_const contDiffAt_id (h0 x hx)
    exact ((C.chart.symm.contMDiffOn.contMDiffAt
      (C.chart.open_target.mem_nhds (htail x hx).1)).comp x hh.contMDiffAt).congr_of_eventuallyEq (heq x hx)
  have hηinj : InjOn η V := fun x hx y hy h => Function.LeftInverse.injective
    (fun v : PoleModel => poleInversion_involutive v)
    ((hc x hx).symm.trans ((congrArg (fun q : poleOpen p => C.chart q.val) h).trans (hc y hy)))
  have hVev : ∀ᶠ x in poleCoordinateInfinity, x ∈ V :=
    Filter.Eventually.comap (eventually_gt_atTop b⁻¹) _
  have hz : C.chart.symm 0 = p := by rw [← C.pole_eq_zero]; exact C.chart.left_inv C.pole_mem
  have ht : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hlim : Tendsto η poleCoordinateInfinity (comap (fun q : poleOpen p => q.val) (𝓝 p)) := by
    apply tendsto_comap_iff.mpr
    have hcont := (C.chart.symm.contMDiffOn.continuousOn.continuousAt (C.chart.open_target.mem_nhds ht)).tendsto
    have h := hcont.comp poleInversion_tendsto_zero_at_infinity
    rw [hz] at h
    exact h.congr' (hVev.mono fun x hx => (hη x hx).symm)
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let c := Measure.addHaarScalarFactor (modelHaar (E := PoleModel)) volume
  have hdens : ∀ᶠ x in poleCoordinateInfinity, (c : ℝ) * paramDensity h η x =
        cartesianVolumeRatio (invertedCartesianGram g C x) := by
    filter_upwards [hVev, hlim.eventually (e.invertedMetricEntry_eq C g)] with x hx hg
    rw [weighted_param_density]
    congr 2
    ext i j
    have hi := hg (EuclideanSpace.single i 1) (EuclideanSpace.single j 1)
    simp only [hc x hx, poleInversion_involutive] at hi
    have hd (v : PoleModel) : (mfderiv 𝓘(ℝ,PoleModel) I η x) v =
        (mfderiv 𝓘(ℝ,PoleModel) I (C.chart.symm ∘ poleInversion) x) v := by
      have hcomp := (heq x hx).mfderiv_eq (I := 𝓘(ℝ,PoleModel)) (I' := I)
      rw [mfderiv_comp x ((contMDiff_subtype_val (U := poleOpen p) (I := I) (n := ∞)).mdifferentiableAt (by simp))
        ((hηsmooth x hx).mdifferentiableAt (by simp))] at hcomp
      have hdv := DFunLike.congr_fun hcomp v
      change (mfderiv I I (Subtype.val : poleOpen p → M) (η x)) ((mfderiv 𝓘(ℝ,PoleModel) I η x) v) = _ at hdv
      rw [mfderiv_subtype_val_apply] at hdv
      exact hdv
    change h.inner (η x) ((mfderiv 𝓘(ℝ,PoleModel) I η x) (EuclideanSpace.single i 1))
      ((mfderiv 𝓘(ℝ,PoleModel) I η x) (EuclideanSpace.single j 1)) = invertedMetricEntry g C _ _ x
    rw [hd, hd]
    convert hi using 1; rw [hc x hx, poleInversion_involutive]
  obtain ⟨R, hcut⟩ := Filter.eventually_atTop.mp (Filter.eventually_comap.mp hdens)
  let R' := max R b⁻¹
  have hsub : {x : PoleModel | R' < ‖x‖} ⊆ V := fun y (hx : R' < ‖y‖) => (le_max_right R b⁻¹).trans_lt hx
  refine ⟨R', η, (inv_pos.mpr hb).trans_le (le_max_right ..), fun x hx =>
    (hηsmooth x (hsub hx)).contMDiffWithinAt, hηinj.mono hsub,
    fun x hx => ⟨hη x (hsub hx), hR x (hsub hx)⟩, ?_⟩
  intro K hK hKV
  have harea := map_withDensity_paramDensity h (isOpen_lt continuous_const continuous_norm :
    IsOpen {x : PoleModel | R' < ‖x‖}) hK hKV
    (fun x hx => ((hηsmooth x (hsub hx)).of_le (m := 1) (by simp)).contMDiffWithinAt)
    (hηinj.mono (hKV.trans hsub))
  refine Eq.trans ?_ harea
  congr 1
  rw [(modelHaar (E := PoleModel)).isAddLeftInvariant_eq_smul volume, Measure.restrict_smul]
  change _ = ((c : ℝ≥0∞) • volume.restrict K).withDensity _
  rw [withDensity_smul_measure, ← withDensity_smul' _ _ (by simp)]
  apply withDensity_congr_ae
  filter_upwards [ae_restrict_mem hK] with x hx
  change ENNReal.ofReal _ = (c : ℝ≥0∞) * ENNReal.ofReal _
  rw [← hcut ‖x‖ ((le_max_left ..).trans (hKV hx).le) x rfl, ENNReal.ofReal_mul c.coe_nonneg]
  simp

end SmoothPoincare.MasterTwo
