import SmoothPoincare.MasterTwo.WeightedLinkChartDensity
import SmoothPoincare.MasterTwo.WeightedMarkedSourceNorm

/-! # Ordinary log and angular derivatives of the marked source components
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849, the checked radial sector and original marked source readout. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Geometry DifferentialGeometry.Geometry.Riemannian MeasureTheory Filter Metric Set
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false
private local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
private abbrev U := EuclideanSpace ℝ (Fin 3)
private abbrev split : PoleModel ≃L[ℝ] ℝ × U := EuclideanSpace.finSuccEquivProd 3
private abbrev pack := split.symm

/-- The original inverse sphere chart at exponential radius, as a map of
ordinary real coordinates with the time coordinate first. -/
def markedLogChartMap (q : MarkedCrossSection) (c : ℝ × U) : PoleModel :=
  markedLinkSectorMap q (pack (Real.exp c.1,c.2))

theorem markedLogChartMap_apply (q : MarkedCrossSection) (z : ℝ) (u : U) :
    markedLogChartMap q (z,u) = Real.exp z • ((extChartAt (𝓡 3) q).symm u : PoleModel) := by
  change (split (pack (Real.exp z,u))).1 •
    ((extChartAt (𝓡 3) q).symm ((split (pack (Real.exp z,u))).2) : PoleModel) = _
  rw [split.apply_symm_apply]

/-- Change of cotangent coordinates at unit radius. -/
def markedLinkUnitDifferential (q : MarkedCrossSection) (u : U) : (ℝ × U) →L[ℝ] PoleModel :=
  (fderiv ℝ (markedLinkSectorMap q) (pack (1,u))).comp pack.toContinuousLinearMap

private theorem sector_mem (q : MarkedCrossSection) {u : U} (hu : u ∈ (extChartAt (𝓡 3) q).target)
    {t : ℝ} (ht : 0 < t) : pack (t,u) ∈ markedLinkSectorSource q := by
  have he := split.apply_symm_apply (t,u)
  change (split (pack (t,u))).2 ∈ (extChartAt (𝓡 3) q).target ∧ 0 < (split (pack (t,u))).1
  rw [he]
  exact ⟨hu,ht⟩

theorem markedLogChartMap_hasFDerivAt (q : MarkedCrossSection) (z : ℝ) {u : U}
    (hu : u ∈ (extChartAt (𝓡 3) q).target) :
    HasFDerivAt (markedLogChartMap q) (Real.exp z • markedLinkUnitDifferential q u) (z,u) := by
  let c := (z,u)
  let E := Real.exp z
  let L := ContinuousLinearMap.fst ℝ ℝ U
  let R := ContinuousLinearMap.snd ℝ ℝ U
  have hr : HasFDerivAt (fun c : ℝ × U => Real.exp c.1) (E • L) c :=
    (Real.hasDerivAt_exp (L c)).comp_hasFDerivAt c L.hasFDerivAt
  have hs := sector_mem q hu (Real.exp_pos z)
  have h1 := sector_mem q hu zero_lt_one
  have hD := (markedLinkSectorMap_smoothOn q).contDiffAt
    ((isOpen_markedLinkSectorSource q).mem_nhds hs)
  have he := (hD.differentiableAt (by simp)).hasFDerivAt.comp c
    (pack.hasFDerivAt.comp c (hr.prodMk R.hasFDerivAt))
  apply he.congr_fderiv
  apply ContinuousLinearMap.ext
  intro v
  change fderiv ℝ (markedLinkSectorMap q) (pack (E,u)) (pack (E*v.1,v.2)) =
    E • fderiv ℝ (markedLinkSectorMap q) (pack (1,u)) (pack v)
  rw [markedLinkSectorMap_fderiv q hs, markedLinkSectorMap_fderiv q h1]
  let θ := (extChartAt (𝓡 3) q).symm
  let T : U → U →L[ℝ] PoleModel := fun w : U => (dIncl (n := 3) (θ w)).comp (mfderiv 𝓘(ℝ,U) (𝓡 3) θ w)
  change (split (pack (E*v.1,v.2))).1 • (θ ((split (pack (E,u))).2) : PoleModel) +
    (split (pack (E,u))).1 • T ((split (pack (E,u))).2) ((split (pack (E*v.1,v.2))).2) =
    E • ((split (pack v)).1 • (θ ((split (pack (1,u))).2) : PoleModel) +
      (split (pack (1,u))).1 • T ((split (pack (1,u))).2) ((split (pack v)).2))
  simp only [pack, ContinuousLinearEquiv.apply_symm_apply, smul_add, one_smul, mul_smul]


/-- The ordinary first differential of any actual chart coefficient is the
scaled Cartesian first differential composed with the unit chart frame. -/
theorem markedLogChartMap_pullback (q : MarkedCrossSection) (z : ℝ) {u : U}
    (hu : u ∈ (extChartAt (𝓡 3) q).target) {f : PoleModel → ℝ}
    (hf : DifferentiableAt ℝ f (markedLogChartMap q (z,u))) :
    fderiv ℝ (f ∘ markedLogChartMap q) (z,u) =
      (Real.exp z • fderiv ℝ f (markedLogChartMap q (z,u))).comp (markedLinkUnitDifferential q u) := by
  rw [(hf.hasFDerivAt.comp (z,u) (markedLogChartMap_hasFDerivAt q z hu)).fderiv]
  apply ContinuousLinearMap.ext
  intro v
  simp [ContinuousLinearMap.comp_apply]

/-- On compact subcharts the change of cotangent coordinates and its
inverse are uniformly bounded, also for every scalar coefficient in the
localized first jet. The constants are independent of log radius. -/
theorem markedLinkUnitDifferential_compact_bounds (q : MarkedCrossSection) {K : Set U}
    (hK : IsCompact K) (hU : K ⊆ (extChartAt (𝓡 3) q).target) :
    ∃ m > 0, ∃ b > 0, ∀ u ∈ K, ∀ l : PoleModel →L[ℝ] ℝ,
      m * ‖l‖ ≤ ‖l.comp (markedLinkUnitDifferential q u)‖ ∧
      ‖l.comp (markedLinkUnitDifferential q u)‖ ≤ b * ‖l‖ := by
  let S := sphere (0 : PoleModel →L[ℝ] ℝ) 1
  let F := fun z : U × (PoleModel →L[ℝ] ℝ) => ‖z.2.comp (markedLinkUnitDifferential q z.1)‖
  have cont (u : U) (hu : u ∈ K) : ContinuousAt (markedLinkUnitDifferential q) u := by
    have hs := sector_mem q (hU hu) zero_lt_one
    have hD := ((markedLinkSectorMap_smoothOn q).contDiffAt
      ((isOpen_markedLinkSectorSource q).mem_nhds hs)).fderiv_right (m := 0) (by simp)
    have hp : Continuous (fun u : U => pack (1,u)) := pack.continuous.comp
      (continuous_const.prodMk continuous_id)
    have hd : ContinuousAt (fun w : U => fderiv ℝ (markedLinkSectorMap q) (pack (1,w))) u :=
      hD.continuousAt.tendsto.comp hp.continuousAt
    exact hd.clm_comp continuousAt_const
  have unit_pos (z : U × (PoleModel →L[ℝ] ℝ)) (hz : z ∈ K ×ˢ S) : 0 < F z := by
    by_contra hn
    have hzero : z.2.comp (markedLinkUnitDifferential q z.1) = 0 :=
      norm_eq_zero.mp (le_antisymm (not_lt.mp hn) (norm_nonneg _))
    have hs := markedLinkSectorMap_fderiv_surjective q (sector_mem q (hU hz.1) zero_lt_one)
    have hs' : Function.Surjective (markedLinkUnitDifferential q z.1) := hs.comp pack.surjective
    have hnull : z.2 = 0 := by
      apply ContinuousLinearMap.ext
      intro y
      obtain ⟨v,rfl⟩ := hs' y
      exact DFunLike.congr_fun hzero v
    have hnorm := hz.2
    simp [S,hnull] at hnorm
  have hscaled (u : U) (l : PoleModel →L[ℝ] ℝ) (hl : l ≠ 0) :
      F (u,‖l‖⁻¹ • l) * ‖l‖ = ‖l.comp (markedLinkUnitDifferential q u)‖ := by
    dsimp only [F]
    rw [ContinuousLinearMap.smul_comp, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg _))]
    field_simp [(norm_pos_iff.mpr hl).ne']
  by_cases hne : (K ×ˢ S).Nonempty
  · have hc := hK.prod (isCompact_sphere (0 : PoleModel →L[ℝ] ℝ) 1)
    have hF : ContinuousOn F (K ×ˢ S) := fun z hz =>
      (continuousAt_snd.clm_comp ((cont z.1 hz.1).comp continuousAt_fst)).norm.continuousWithinAt
    obtain ⟨lo,hlo,lb⟩ := hc.exists_isMinOn hne hF
    obtain ⟨hi,hhi,ub⟩ := hc.exists_isMaxOn hne hF
    refine ⟨F lo,unit_pos lo hlo,F hi,unit_pos hi hhi,fun u hu l => ?_⟩
    by_cases hl : l = 0
    · simp [hl]
    · have hz : (u,‖l‖⁻¹ • l) ∈ K ×ˢ S := ⟨hu,by simp [S,norm_smul,(norm_pos_iff.mpr hl).ne']⟩
      have h₁ := mul_le_mul_of_nonneg_right (lb hz) (norm_nonneg l)
      have h₂ := mul_le_mul_of_nonneg_right (ub hz) (norm_nonneg l)
      rw [hscaled u l hl] at h₁ h₂
      exact ⟨h₁,h₂⟩
  · refine ⟨1,zero_lt_one,1,zero_lt_one,fun u hu l => ?_⟩
    by_cases hl : l = 0
    · simp [hl]
    · exact (hne ⟨(u,‖l‖⁻¹ • l),hu,by simp [S,norm_smul,(norm_pos_iff.mpr hl).ne']⟩).elim

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {g : SmoothRiemannianMetric I M}

/-- Uniform two-sided first-derivative bounds in the original link chart for
all four moving Cartesian components of every global potential. Substitution
of a localized compact test differentiates the entire product. -/
theorem MarkedCartesianAtlas.logChartPotential_bounds (A : MarkedCartesianAtlas C e g)
    (q : MarkedCrossSection) {K : Set U} (hK : IsCompact K)
    (hU : K ⊆ (extChartAt (𝓡 3) q).target) :
    ∃ m > 0, ∃ b > 0, ∀ u ∈ K, ∀ z : ℝ, A.R < Real.exp z →
      ∀ (a : DifferentialForm I (poleOpen p) 1) (j : Fin 4),
      let f := fun y => A.potentialValue a y j
      let l := Real.exp z • fderiv ℝ f (markedLogChartMap q (z,u))
      m * ‖l‖ ≤ ‖fderiv ℝ (f ∘ markedLogChartMap q) (z,u)‖ ∧
      ‖fderiv ℝ (f ∘ markedLogChartMap q) (z,u)‖ ≤ b * ‖l‖ := by
  obtain ⟨m,hm,b,hb,h⟩ := markedLinkUnitDifferential_compact_bounds q hK hU
  refine ⟨m,hm,b,hb,fun u hu z hz a j => ?_⟩
  have hx : A.R < ‖markedLogChartMap q (z,u)‖ := by
    simpa [markedLogChartMap_apply,norm_smul,norm_eq_of_mem_sphere,abs_of_pos (Real.exp_pos z)] using hz
  dsimp only
  rw [markedLogChartMap_pullback q z (hU hu)
    ((A.potentialValue_smooth a (A.source_mem _ hx) j).differentiableAt (by simp))]
  exact h u hu _

end SmoothPoincare.MasterTwo
