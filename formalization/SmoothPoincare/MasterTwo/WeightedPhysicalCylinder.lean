import SmoothPoincare.MasterTwo.WeightedCylinderMeasure
import SmoothPoincare.MasterTwo.WeightedPhysicalTailMeasure

/-! # Exact weighted physical integration on the logarithmic cylinder
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
One marked parametrization works for every exponent and every nonnegative
measurable integrand on the original puncture, including infinite energies. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure Filter Set MeasureTheory Metric
open scoped Manifold ContDiff Topology ENNReal

namespace SmoothPoincare.MasterTwo

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

private theorem radial_log_change (k : PoleModel → ℝ≥0∞) (hk : Measurable k) :
    (∫⁻ x, ENNReal.ofReal ((‖x‖ ^ 4)⁻¹) * k x) =
      ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z : ℝ, k (Real.exp z • (θ : PoleModel))
        ∂volume ∂(volume : Measure PoleModel).toSphere := by
  let f := fun v : sphere (0 : PoleModel) 1 × ℝ => k (Real.exp v.2 • (v.1 : PoleModel))
  have hf : Measurable f := hk.comp (by fun_prop)
  have h := cylinderPolarEnergyMeasure volume f hf
  have he (x : ({0}ᶜ : Set PoleModel)) : f ((homeomorphUnitSphereProd PoleModel x).1,Real.log ‖x.val‖) = k x := by
    have hx : x.val ≠ 0 := x.property
    simp [f, Real.exp_log (norm_pos_iff.mpr hx), homeomorphUnitSphereProd_apply_fst_coe,
      smul_smul, norm_ne_zero_iff.mpr hx]
  simp_rw [he] at h
  rw [lintegral_subtype_comap (measurableSet_singleton (0 : PoleModel)).compl
    (fun x => ENNReal.ofReal ((‖x‖ ^ 4)⁻¹) * k x)] at h
  rwa [Measure.restrict_eq_self_of_ae_mem (show ∀ᵐ x : PoleModel, x ∈ ({0}ᶜ : Set PoleModel) from volume.ae_ne 0)] at h

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M} [T2Space M]
  [I.Boundaryless] [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- On one exterior, r^(γ-4) times physical volume becomes exp(γz) times
the physical Cartesian determinant density against dS dz, including angular dependence. -/
theorem MarkedEndRadius.physicalCylinderIntegral (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ (R : ℝ) (η : PoleModel → poleOpen p), 0 < R ∧
      (∀ x, R < ‖x‖ → (η x).val = C.chart.symm (poleInversion x) ∧ e.radius (η x) = ‖x‖) ∧
      ∀ (γ : ℝ) (f : poleOpen p → ℝ≥0∞), Measurable f →
        (∫⁻ q in η '' {x | R < ‖x‖},
          ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) * f q
          ∂riemannianVolumeMeasure I _ (poleEndMetric I g p e.logFactor e.smooth_logFactor)) =
        ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log R),
          let x := Real.exp z • (θ : PoleModel)
          ENNReal.ofReal (Real.exp (γ*z)) * ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C x)) * f (η x)
          ∂volume ∂(volume : Measure PoleModel).toSphere := by
  classical
  obtain ⟨R₁, η, hR₁, hη, _, hmark, hm⟩ := e.physicalTailVolume C g
  obtain ⟨_, _, hjet⟩ := invertedCartesianGram_bounds g C F hn ho
  obtain ⟨R₂, hreg⟩ := Filter.eventually_atTop.mp (Filter.eventually_comap.mp hjet)
  let R := max R₁ R₂
  let V : Set PoleModel := {x | R < ‖x‖}
  have hsub : V ⊆ {x | R₁ < ‖x‖} := fun x (hx : R < ‖x‖) => (le_max_left R₁ R₂).trans_lt hx
  have hR : 0 < R := hR₁.trans_le (le_max_left ..)
  have hV : MeasurableSet V := (isOpen_lt continuous_const continuous_norm).measurableSet
  let ρ := fun x => ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C x))
  have hρ : ContinuousOn ρ V := by
    intro x hx
    have hG := (hreg ‖x‖ ((le_max_right ..).trans (show R ≤ ‖x‖ from le_of_lt hx)) x rfl).2.2.continuousAt
    apply ContinuousAt.continuousWithinAt
    apply ENNReal.continuous_ofReal.continuousAt.comp
    apply Real.continuous_sqrt.continuousAt.comp
    exact (continuous_id.matrix_det.continuousAt.comp (continuousAt_pi.mpr fun i =>
      continuousAt_pi.mpr fun j => continuousAt_pi.mp (continuousAt_pi.mp hG i) j))
  have hηc := hη.continuousOn.mono hsub
  refine ⟨R, η, hR, fun x hx => hmark x (hsub hx), ?_⟩
  intro γ f hf
  let a := fun q => ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) * f q
  have hra := e.smooth.continuous.measurable
  have ha : Measurable a := by dsimp [a]; fun_prop
  let η' := V.piecewise η (fun _ => η 0)
  let ρ' := V.piecewise ρ (fun _ => 0)
  have hη' : Measurable η' := hηc.measurable_piecewise continuousOn_const hV
  have hρ' : Measurable ρ' := hρ.measurable_piecewise continuousOn_const hV
  let k := V.indicator (fun x => ENNReal.ofReal (‖x‖ ^ γ) * ρ' x * f (η' x))
  have hk : Measurable k := by dsimp [k]; apply Measurable.indicator _ hV; fun_prop
  have ht := hm V hV hsub
  change ∫⁻ q, a q ∂_ = _
  rw [← ht, lintegral_map' ha.aemeasurable ((hηc.aemeasurable hV).mono_ac (withDensity_absolutelyContinuous _ _))]
  change (∫⁻ x, (a ∘ η) x ∂(volume.restrict V).withDensity ρ) = _
  rw [lintegral_withDensity_eq_lintegral_mul₀ (μ := volume.restrict V) (hρ.aemeasurable hV)
    (ha.comp_aemeasurable (hηc.aemeasurable hV))]
  calc
    _ = ∫⁻ x, ENNReal.ofReal ((‖x‖^4)⁻¹) * k x := by
      rw [← lintegral_indicator hV]
      apply lintegral_congr
      intro x
      by_cases hx : x ∈ V
      · simp [hx, ρ, k, a, η', ρ', (hmark x (hsub hx)).2, mul_assoc, mul_comm, mul_left_comm]
      · simp [hx, k]
    _ = _ := by
      rw [radial_log_change k hk]
      apply lintegral_congr
      intro θ
      rw [← lintegral_indicator measurableSet_Ioi]
      apply lintegral_congr
      intro z
      have hnorm : ‖Real.exp z • (θ : PoleModel)‖ = Real.exp z := by
        simp [norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos _)]
      have hiff : Real.exp z • (θ : PoleModel) ∈ V ↔ Real.log R < z := by
        change R < ‖Real.exp z • (θ : PoleModel)‖ ↔ _
        rw [hnorm, Real.log_lt_iff_lt_exp hR]
      by_cases hz : Real.log R < z
      · simp [k, η', ρ', ρ, hiff.mpr hz, mem_Ioi.mpr hz, hnorm, Real.rpow_def_of_pos (Real.exp_pos _), mul_comm]
      · simp [k, mt hiff.mp hz, show z ∉ Ioi (Real.log R) from hz]

end SmoothPoincare.MasterTwo
