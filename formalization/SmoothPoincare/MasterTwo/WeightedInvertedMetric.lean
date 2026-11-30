import SmoothPoincare.MasterTwo.WeightedNormalMetric

/-! # Cartesian first jet of the physical end metric
Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
The angular changes of frame are differentiated as well as the normal Gram matrix. -/
noncomputable section

open Bundle DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

private local instance : NormedAddCommGroup (PoleModel →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleModel →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup PoleMetricForm := ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ PoleMetricForm := ContinuousLinearMap.toNormedSpace

/-- Cartesian directions reflected in the inversion differential. -/
def poleEndReflection (x : PoleModel) : PoleModel ≃ₗᵢ[ℝ] PoleModel := (ℝ ∙ x)ᗮ.reflection

theorem norm_poleInversion (x : PoleModel) : ‖poleInversion x‖ = ‖x‖⁻¹ := by
  rw [poleInversion_eq, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  by_cases hx : x = 0
  · simp [hx]
  · field_simp [norm_ne_zero_iff.mpr hx]

private theorem reflection_smul (x : PoleModel) {a : ℝ} (ha : a ≠ 0) :
    poleEndReflection (a • x) = poleEndReflection x := by
  exact congrArg (fun U : Submodule ℝ PoleModel => Uᗮ.reflection)
    (Submodule.span_singleton_smul_eq (isUnit_iff_ne_zero.mpr ha) x)

private theorem reflection_smooth {x : PoleModel} (hx : x ≠ 0) (v : PoleModel) :
    ContDiffAt ℝ ∞ (fun z => poleEndReflection z v) x := by
  have h : ContDiffAt ℝ ∞ (poleInversion : PoleModel → PoleModel) x :=
    contDiffAt_const.inversion contDiffAt_const contDiffAt_id hx
  have hD := (h.fderiv_right (m := ∞) (by simp)).clm_apply (contDiffAt_const (c := v))
  apply (((contDiffAt_norm ℝ hx).pow 2).smul hD).congr_of_eventuallyEq
  filter_upwards [isOpen_ne.mem_nhds hx] with y hy
  change poleEndReflection y v = ‖y‖ ^ 2 • (fderiv ℝ poleInversion y) v
  rw [(hasFDerivAt_poleInversion hy).fderiv]
  simp [poleEndReflection, smul_smul, norm_ne_zero_iff.mpr hy]

/-- A smooth degree-zero angular multiplier is bounded and its Cartesian derivative is O(1/r). -/
theorem angularMultiplier_bounds {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (A : PoleModel → V) (hs : ∀ x ≠ 0, ContDiffAt ℝ ∞ A x)
    (hh : ∀ (a : ℝ), 0 < a → ∀ x, A (a • x) = A x) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ x ≠ 0, ‖A x‖ ≤ B ∧ ‖fderiv ℝ A x‖ ≤ B * ‖x‖⁻¹ := by
  let S := Metric.sphere (0 : PoleModel) 1
  have hn {x : PoleModel} (hx : x ∈ S) : x ≠ 0 := by rintro rfl; simp [S] at hx
  obtain ⟨B, hb⟩ := (isCompact_sphere (0 : PoleModel) 1).exists_bound_of_continuousOn
    (f := A) (fun x hx => (hs x (hn hx)).continuousAt.continuousWithinAt)
  obtain ⟨K, hk⟩ := (isCompact_sphere (0 : PoleModel) 1).exists_bound_of_continuousOn
    (f := fderiv ℝ A) (fun x hx => ((hs x (hn hx)).continuousAt_fderiv (by simp)).continuousWithinAt)
  refine ⟨max 0 (max B K), le_max_left .., fun x hx => ?_⟩
  let t := ‖x‖⁻¹
  have ht : 0 < t := inv_pos.mpr (norm_pos_iff.mpr hx)
  have hS : t • x ∈ S := by simp [t, S, norm_smul, norm_ne_zero_iff.mpr hx]
  let L : PoleModel →L[ℝ] PoleModel := t • ContinuousLinearMap.id ℝ _
  have h := ((hs (t • x) (smul_ne_zero ht.ne' hx)).differentiableAt (by simp)).hasFDerivAt.comp x L.hasFDerivAt
  have he : A ∘ L = A := funext (hh t ht)
  have hD : fderiv ℝ A x = (fderiv ℝ A (t • x)).comp L := (congrArg (fun f => fderiv ℝ f x) he).symm.trans h.fderiv
  have hL : ‖L‖ = t := by simp [L, norm_smul, Real.norm_eq_abs, abs_of_pos ht]
  refine ⟨(hh t ht x ▸ hb _ hS).trans ((le_max_left B K).trans (le_max_right ..)), ?_⟩
  rw [hD]
  apply ((fderiv ℝ A (t • x)).opNorm_comp_le L).trans
  rw [hL]
  exact mul_le_mul_of_nonneg_right ((hk _ hS).trans ((le_max_right B K).trans (le_max_right ..))) ht.le

/-- The actual two compact-coordinate slots sampled in inverted Cartesian directions. -/
def invertedMetricEntry {H M : Type*} [TopologicalSpace H] [TopologicalSpace M]
    [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p) (v w x : PoleModel) : ℝ :=
  markedNormalMetric g C (poleInversion x) (poleEndReflection x v) (poleEndReflection x w)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M} [I.Boundaryless] [T2Space M]

omit [I.Boundaryless] in
/-- On the marked radius germ this coefficient is exactly the physical h pairing of
the derivatives of the true inverse end chart. Tangent vectors on the open subtype
are identified with the ambient tangent vectors by its inclusion. -/
theorem MarkedEndRadius.invertedMetricEntry_eq (C : SmoothPoleChart I M p)
    (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M) :
    ∀ᶠ q in comap (fun z : poleOpen p => (z : M)) (𝓝 p), ∀ v w : PoleModel,
      let x := poleInversion (C.chart q.val)
      let T := mfderiv 𝓘(ℝ, PoleModel) I (C.chart.symm ∘ poleInversion) x
      (poleEndMetric I g p e.logFactor e.smooth_logFactor).inner q (T v) (T w) =
        invertedMetricEntry g C v w x := by
  filter_upwards [e.at_pole, Filter.Eventually.comap (C.chart.open_source.mem_nhds C.pole_mem)
    (fun z : poleOpen p => z.val)] with q hr hq
  let y := C.chart q.val
  let x := poleInversion y
  have hy : y ≠ 0 := fun h => q.property (C.chart.injOn hq C.pole_mem (h.trans C.pole_eq_zero.symm))
  have hxy : poleInversion x = y := poleInversion_involutive _
  have hx : x ≠ 0 := by intro h; apply hy; rw [← hxy, h, poleInversion_eq]; simp
  have hi := hasFDerivAt_poleInversion hx
  have hchart : MDifferentiableAt 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x) := by
    rw [hxy]
    exact C.chart.symm.mdifferentiableAt (by simp) (C.chart.map_source hq)
  have hT := mfderiv_comp (I := 𝓘(ℝ, PoleModel)) x hchart hi.differentiableAt.mdifferentiableAt
  rw [mfderiv_eq_fderiv, hi.fderiv] at hT
  have hr' : e.radius q = ‖x‖ := hr.trans (norm_poleInversion y).symm
  intro v w
  dsimp only
  refine (e.metric_inner g q _ _).trans ?_
  rw [hr']
  change ‖x‖ ^ 4 * g.inner q.val
    ((mfderiv 𝓘(ℝ, PoleModel) I (C.chart.symm ∘ poleInversion) x) v)
    ((mfderiv 𝓘(ℝ, PoleModel) I (C.chart.symm ∘ poleInversion) x) w) = _
  have hvec (a : PoleModel) :
      (mfderiv 𝓘(ℝ, PoleModel) I (C.chart.symm ∘ poleInversion) x) a =
        (mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x))
          ((‖x‖ ^ 2)⁻¹ • poleEndReflection x a) := by rw [hT]; rfl
  rw [hvec, hvec]
  let Y : PoleModel →L[ℝ] PoleModel := mfderiv 𝓘(ℝ, PoleModel) I C.chart.symm (poleInversion x)
  change ‖x‖^4 * g.inner q.val (Y (_ • poleEndReflection x v)) (Y (_ • poleEndReflection x w)) =
    g.inner (C.chart.symm (poleInversion x)) (Y (poleEndReflection x v)) (Y (poleEndReflection x w))
  rw [show C.chart.symm (poleInversion x) = q.val from hxy ▸ C.chart.left_inv hq]
  let B : PoleMetricForm := g.inner q.val
  change ‖x‖^4 * B (Y (_ • _)) (Y (_ • _)) = B _ _
  rw [Y.map_smul, Y.map_smul, B.map_smul, smul_apply, map_smul]
  change ‖x‖^4 * ((‖x‖^2)⁻¹ * ((‖x‖^2)⁻¹ * _)) = _
  field_simp [norm_ne_zero_iff.mpr hx]


/-- Infinity in the actual inverted Cartesian coordinates. -/
def poleCoordinateInfinity : Filter PoleModel := comap (fun x : PoleModel => ‖x‖) atTop

theorem poleInversion_tendsto_zero_at_infinity :
    Tendsto (poleInversion : PoleModel → PoleModel) poleCoordinateInfinity (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  simpa only [norm_poleInversion, Function.comp_def, poleCoordinateInfinity] using
    (tendsto_inv_atTop_zero.comp (tendsto_comap : Tendsto (fun x : PoleModel => ‖x‖)
      poleCoordinateInfinity atTop))

private theorem norm_fderiv_inversion {x : PoleModel} (hx : x ≠ 0) :
    ‖fderiv ℝ poleInversion x‖ = ‖x‖⁻¹ ^ 2 := by
  rw [(hasFDerivAt_poleInversion hx).fderiv, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (by positivity)]
  simp [inv_pow]

/-- Taylor's estimate after inversion with a moving degree-zero multiplier. This
also controls the term from differentiating the angular multiplier. -/
theorem inverted_normalJet_bounds {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W]
    (G : PoleModel → V) (hs : ContDiffAt ℝ ∞ G 0) (hj : fderiv ℝ G 0 = 0)
    (A : PoleModel → V →L[ℝ] W) (ha : ∀ x ≠ 0, ContDiffAt ℝ ∞ A x)
    (hh : ∀ t : ℝ, 0 < t → ∀ x, A (t • x) = A x) :
    let f := fun x => A x (G (poleInversion x) - G 0)
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity,
      ‖f x‖ ≤ K * ‖x‖⁻¹ ^ 2 ∧ ‖fderiv ℝ f x‖ ≤ K * ‖x‖⁻¹ ^ 3 ∧ DifferentiableAt ℝ f x := by
  obtain ⟨b, C, hb, hC, h⟩ := normalJet_bounds hs hj
  obtain ⟨B, hB, hA⟩ := angularMultiplier_bounds A ha hh
  refine ⟨2 * B * C, by positivity, ?_⟩
  have hd := (hs.of_le (show (1 : WithTop ℕ∞) ≤ ∞ by simp)).eventually (by simp)
  have hxpos : ∀ᶠ x in poleCoordinateInfinity, 0 < ‖x‖ :=
    Filter.Eventually.comap (eventually_gt_atTop (0 : ℝ)) _
  filter_upwards [poleInversion_tendsto_zero_at_infinity.eventually (Metric.ball_mem_nhds 0 hb),
    poleInversion_tendsto_zero_at_infinity.eventually hd, hxpos] with x hx hd hp
  have hn := norm_pos_iff.mp hp
  have hI := (hasFDerivAt_poleInversion hn).differentiableAt
  have hG := hd.differentiableAt (by norm_num)
  have hF : DifferentiableAt ℝ (fun y => G (poleInversion y) - G 0) x := (hG.comp x hI).sub_const (G 0)
  have hAx := (ha x hn).differentiableAt (by simp)
  have he := h (poleInversion x) (by simpa using hx)
  rw [norm_poleInversion] at he
  obtain ⟨ha₀, ha₁⟩ := hA x hn
  refine ⟨((A x).le_opNorm _).trans ?_, ?_, hAx.clm_apply hF⟩
  · have h₀ := mul_le_mul ha₀ he.1 (norm_nonneg _) hB
    nlinarith [mul_nonneg (mul_nonneg hB hC) (sq_nonneg ‖x‖⁻¹)]
  · rw [fderiv_clm_apply hAx hF]
    have hchain := ((fderiv ℝ G (poleInversion x)).opNorm_comp_le (fderiv ℝ poleInversion x))
    rw [norm_fderiv_inversion hn] at hchain
    have hdifference : fderiv ℝ (fun y => G (poleInversion y) - G 0) x =
        (fderiv ℝ G (poleInversion x)).comp (fderiv ℝ poleInversion x) := by
      exact ((hG.hasFDerivAt.comp x hI.hasFDerivAt).sub_const (G 0)).fderiv
    rw [hdifference]
    apply (norm_add_le _ _).trans
    apply (add_le_add ((A x).opNorm_comp_le _) ((fderiv ℝ A x).flip.le_opNorm _)).trans
    rw [ContinuousLinearMap.opNorm_flip]
    have h₁ := hchain.trans (mul_le_mul_of_nonneg_right he.2 (sq_nonneg _))
    have h₂ := mul_le_mul ha₀ h₁ (norm_nonneg _) hB
    have h₃ := mul_le_mul ha₁ he.1 (norm_nonneg _) (by positivity)
    exact (add_le_add h₂ h₃).trans_eq (by ring)

/-- Gram coefficients in the standard Cartesian basis of the inverted end. -/
abbrev PoleCartesianGram := Fin 4 → Fin 4 → ℝ

def flatCartesianGram : PoleCartesianGram := fun i j => if i = j then 1 else 0

private def angularGram (x : PoleModel) : PoleMetricForm →L[ℝ] PoleCartesianGram :=
  LinearMap.toContinuousLinearMap
    { toFun := fun B i j => B (poleEndReflection x (EuclideanSpace.single i 1))
        (poleEndReflection x (EuclideanSpace.single j 1))
      map_add' := by intro B D; rfl
      map_smul' := by intro c B; rfl }

private theorem angularGram_smooth (x : PoleModel) (hx : x ≠ 0) :
    ContDiffAt ℝ ∞ angularGram x := by
  apply ContDiffOn.contDiffAt (s := ({0} : Set PoleModel)ᶜ) _ (isOpen_ne.mem_nhds hx)
  apply contDiffOn_clm_apply.mpr
  intro B y hy
  apply ContDiffAt.contDiffWithinAt
  apply contDiffAt_pi.mpr
  intro i
  apply contDiffAt_pi.mpr
  intro j
  exact (B.contDiff.contDiffAt.comp y (reflection_smooth hy _)).clm_apply (reflection_smooth hy _)

def invertedCartesianGram (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (x : PoleModel) : PoleCartesianGram :=
  fun i j => invertedMetricEntry g C (EuclideanSpace.single i 1) (EuclideanSpace.single j 1) x

/-- Uniform O(r⁻²) and O(r⁻³) estimates for the metric and its Cartesian first
derivative, for the given positive normal chart germ and original metric. -/
theorem invertedCartesianGram_bounds [T2Space (TangentBundle I M)]
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity,
      ‖invertedCartesianGram g C x - flatCartesianGram‖ ≤ K * ‖x‖⁻¹ ^ 2 ∧
      ‖fderiv ℝ (invertedCartesianGram g C) x‖ ≤ K * ‖x‖⁻¹ ^ 3 ∧
      DifferentiableAt ℝ (invertedCartesianGram g C) x := by
  obtain ⟨h0, hs, hd⟩ := markedNormalMetric_jet g C F hn ho
  have he (x : PoleModel) : angularGram x (markedNormalMetric g C (poleInversion x) -
      markedNormalMetric g C 0) = invertedCartesianGram g C x - flatCartesianGram := by
    rw [map_sub, h0]
    congr 1
    funext i j
    change inner ℝ (poleEndReflection x (EuclideanSpace.single i 1))
      (poleEndReflection x (EuclideanSpace.single j 1)) = _
    rw [LinearIsometryEquiv.inner_map_map]
    simp [EuclideanSpace.inner_single_left, flatCartesianGram]
  obtain ⟨K, hK, h⟩ := inverted_normalJet_bounds (markedNormalMetric g C) hs hd angularGram
    angularGram_smooth (fun t ht x => by
      apply ContinuousLinearMap.ext; intro B; funext i j
      change (B (poleEndReflection (t • x) _) (poleEndReflection (t • x) _)) = _
      rw [reflection_smul x ht.ne']; rfl)
  refine ⟨K, hK, ?_⟩
  simp only [he] at h
  filter_upwards [h] with x hx
  have hDiff : DifferentiableAt ℝ (invertedCartesianGram g C) x := by
    simpa using hx.2.2.add_const flatCartesianGram
  refine ⟨hx.1, ?_, hDiff⟩
  have hdsub : fderiv ℝ (fun y => invertedCartesianGram g C y - flatCartesianGram) x =
      fderiv ℝ (invertedCartesianGram g C) x := (hDiff.hasFDerivAt.sub_const flatCartesianGram).fderiv
  exact hdsub ▸ hx.2.1

end SmoothPoincare.MasterTwo
