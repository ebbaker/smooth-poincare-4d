import SmoothPoincare.QAF.ContactCobordismInnerCollar
import SmoothPoincare.QAF.MonopoleOuterContact
import SmoothPoincare.MasterTwo.CollaredSurfaceTransport
import DifferentialGeometry.Topology.Manifold.SphereOrthogonalAction

/-! # The reflected round marking of the actual negative inner rim

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026
(America/New_York). QAF-F-E06 / M2F-02-E13, checkout `a01ba9d4` with the
working outer-contact module, Lean `v4.35.0-rc3`, mathlib `c55e6e78`,
DifferentialGeometry `788efe97`. Actual serving model and effort unavailable.

The original positive chart of the given ball identifies its outward-oriented
frontier with the round sphere. One orthogonal reflection gives the marking
with the inward normal-first orientation, used at the negative inner Floer
end. The round analytic datum and its absolute grading are transported by
this marking. The contact germ and its cone counts are separate data.
-/

noncomputable section

open DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo SmoothPoincare.QAF.SecondPuncture
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF.OutwardContactCut

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}
  {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A)

private abbrev innerReflection : Diffeomorph 𝓘₃ 𝓘₃ RoundLink RoundLink ∞ :=
  DifferentialGeometry.Geometry.sphereDiffeo (n := 3) punctureReflection

/-- The literal inner frontier with the marking from the original inverse
ball chart preceded by one reflection of the unit round sphere. -/
def innerNegativeSphereHomeomorph : RoundLink ≃ₜ C.innerGerm.sphere := by
  let f (n : RoundLink) : C.innerGerm.sphere :=
    ⟨(C.innerRimMap (innerReflection n)).val, by
      change (C.givenBall.rimMap (innerReflection n)).val ∈ frontier D
      rw [← C.givenBall.range_rimMap_eq_frontier]
      exact mem_range_self (innerReflection n)⟩
  have hf : Function.Bijective f := by
    constructor
    · intro u v huv
      apply innerReflection.injective
      apply C.innerRimMap_injective
      exact Subtype.ext (congrArg (fun z : C.innerGerm.sphere => z.val) huv)
    · intro x
      have hx : x.val ∈ frontier D := x.property
      obtain ⟨n, hn⟩ := C.givenBall.range_rimMap_eq_frontier.symm ▸ hx
      exact ⟨innerReflection.symm n, Subtype.ext (by
        change (C.innerRimMap (innerReflection (innerReflection.symm n))).val = x.val
        rwa [innerReflection.apply_symm_apply])⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf)
    (((continuous_subtype_val.comp C.innerRimMap_smooth.continuous).comp
      innerReflection.continuous).subtype_mk _)

@[simp] theorem innerNegativeSphereHomeomorph_val (n : RoundLink) :
    (C.innerNegativeSphereHomeomorph n).val =
      (C.givenBall.cut.chart.chart.symm (C.givenBall.radius • punctureReflection n.val)).val := rfl

/-- The smooth atlas in the reflected, normalized coordinates on the same rim. -/
@[instance_reducible] def innerNegativeSphereChartedSpace :
    ChartedSpace (EuclideanSpace ℝ (Fin 3)) C.innerGerm.sphere :=
  DifferentialGeometry.Manifold.Homeomorph.pullbackChartedSpace C.innerNegativeSphereHomeomorph.symm

theorem innerNegativeSphereIsManifold : letI := C.innerNegativeSphereChartedSpace
    IsManifold 𝓘₃ ∞ C.innerGerm.sphere :=
  DifferentialGeometry.Manifold.Homeomorph.instIsManifoldPullback C.innerNegativeSphereHomeomorph.symm

/-- The reflected round marking and its inverse are smooth. -/
def innerNegativeSphereDiffeomorph : letI := C.innerNegativeSphereChartedSpace
    Diffeomorph 𝓘₃ 𝓘₃ RoundLink C.innerGerm.sphere ∞ := by
  letI := C.innerNegativeSphereChartedSpace
  let e := C.innerNegativeSphereHomeomorph
  exact ⟨e.toEquiv,
    DifferentialGeometry.Manifold.Homeomorph.contMDiff_symm_pullback e.symm,
    DifferentialGeometry.Manifold.Homeomorph.contMDiff_pullback e.symm⟩

/-- The marked points in the original open collar. -/
def innerNegativeSphereParam (n : RoundLink) : C.collar := C.innerRimMap (innerReflection n)

theorem innerNegativeSphereParam_smooth : ContMDiff 𝓘₃ I ∞ C.innerNegativeSphereParam :=
  C.innerRimMap_smooth.comp innerReflection.contMDiff

theorem innerNegativeSphereInclusion_smooth : letI := C.innerNegativeSphereChartedSpace
    ContMDiff 𝓘₃ I ∞ (Subtype.val : C.innerGerm.sphere → M) := by
  let := C.innerNegativeSphereChartedSpace
  apply ContMDiff.congr (f := (Subtype.val : C.collar → M) ∘
    C.innerNegativeSphereParam ∘ C.innerNegativeSphereDiffeomorph.symm)
    (contMDiff_subtype_val.comp
      (C.innerNegativeSphereParam_smooth.comp C.innerNegativeSphereDiffeomorph.symm.contMDiff))
  intro x
  exact congrArg Subtype.val (C.innerNegativeSphereHomeomorph.apply_symm_apply x).symm

/-- Along a positive coordinate ray, the condition for the original point to
be in the closed ball is exactly the original radial bound. -/
theorem innerNegativeRay_mem_iff (n : RoundLink) {s : ℝ} (hs : 0 < s)
    (hchart : s • punctureReflection n.val ∈ C.givenBall.cut.chart.chart.target) :
    (C.givenBall.cut.chart.chart.symm (s • punctureReflection n.val)).val ∈ D ↔
      s ≤ C.givenBall.radius := by
  let e := C.givenBall.cut.chart.chart
  have hnorm : ‖s • punctureReflection n.val‖ = s := by
    rw [norm_smul, LinearIsometryEquiv.norm_map, mem_sphere_zero_iff_norm.mp n.property,
      Real.norm_of_nonneg hs.le, mul_one]
  have hmem : (e.symm (s • punctureReflection n.val)).val ∈
      (Subtype.val ∘ e.symm) '' closedBall 0 C.givenBall.radius ↔
      (e.symm (s • punctureReflection n.val)).val ∈ D :=
    Iff.of_eq (congrArg (fun U : Set M => (e.symm (s • punctureReflection n.val)).val ∈ U)
      C.givenBall.image_closedBall)
  rw [← hmem]
  constructor
  · rintro ⟨z, hz, h⟩
    have hz' := e.symm.injOn (C.givenBall.closedBall_subset hz).1 hchart (Subtype.ext h)
    simpa only [mem_closedBall_zero_iff, hz', hnorm] using hz
  · intro h
    have hz : s • punctureReflection n.val ∈ closedBall (0 : PoleModel) C.givenBall.radius := by
      rwa [mem_closedBall_zero_iff, hnorm]
    exact mem_image_of_mem (Subtype.val ∘ e.symm) hz

/-- A strict decrease of the marked radius enters the interior of the same
ball. This identifies the inward side for the normal-first sign calculation. -/
theorem innerNegativeRay_mem_interior_iff (n : RoundLink) {s : ℝ} (hs : 0 < s)
    (hchart : s • punctureReflection n.val ∈ C.givenBall.cut.chart.chart.target) :
    (C.givenBall.cut.chart.chart.symm (s • punctureReflection n.val)).val ∈ interior D ↔
      s < C.givenBall.radius := by
  constructor
  · intro hx
    have hD := interior_subset hx
    have hle := (C.innerNegativeRay_mem_iff n hs hchart).mp hD
    refine lt_of_le_of_ne hle (fun he => ?_)
    have hrim : (C.givenBall.cut.chart.chart.symm (s • punctureReflection n.val)).val ∈ frontier D := by
      rw [he, ← C.innerNegativeSphereHomeomorph_val]
      exact (C.innerNegativeSphereHomeomorph n).property
    exact (mem_interior_iff_notMem_frontier hD).mp hx hrim
  · intro h
    let e := C.givenBall.cut.chart.chart.toOpenPartialHomeomorph
    let U : Set M := Subtype.val '' (e.symm '' ball 0 C.givenBall.radius)
    have htarget : ball 0 C.givenBall.radius ⊆ e.target :=
      fun _ hz => (C.givenBall.closedBall_subset (ball_subset_closedBall hz)).1
    have hopen : IsOpen U := (poleOpen p).isOpen.isOpenMap_subtype_val _
      (e.isOpen_image_symm_of_subset_target isOpen_ball htarget)
    have hsub : U ⊆ D := by
      rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
      have hmember := mem_image_of_mem (Subtype.val ∘ e.symm) (ball_subset_closedBall hz)
      exact C.givenBall.image_closedBall ▸ hmember
    have hz : s • punctureReflection n.val ∈ ball (0 : PoleModel) C.givenBall.radius := by
      rw [mem_ball_zero_iff, norm_smul, LinearIsometryEquiv.norm_map,
        mem_sphere_zero_iff_norm.mp n.property, Real.norm_of_nonneg hs.le, mul_one]
      exact h
    have hx : (C.givenBall.cut.chart.chart.symm (s • punctureReflection n.val)).val ∈ U :=
      ⟨_, ⟨_, hz, rfl⟩, rfl⟩
    exact interior_mono hsub (hopen.interior_eq.symm ▸ hx)

private theorem mfderiv_innerNegativeSphereParam (n : RoundLink) :
    let y := C.givenBall.radius • punctureReflection n.val
    let L := mfderiv 𝓘₄ I C.givenBall.cut.chart.chart.symm y
    let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
    mfderiv 𝓘₃ I C.innerNegativeSphereParam n =
      L.comp ((C.givenBall.radius • punctureReflection.toContinuousLinearMap).comp J) := by
  let e := C.givenBall.cut.chart.chart
  let r := C.givenBall.radius
  let k : PoleModel →L[ℝ] PoleModel := r • punctureReflection.toContinuousLinearMap
  let f : RoundLink → PoleModel := k ∘ Subtype.val
  have htarget : f n ∈ e.target :=
    ((C.givenBall.cut.singleSphereChart C.givenBall.radius_pos C.givenBall.closedBall_subset)
      (innerReflection n)).property.1
  have hcoe : MDifferentiableAt 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n :=
    (contMDiff_coe_sphere (m := ∞)).mdifferentiableAt (by simp)
  have hf : MDifferentiableAt 𝓘₃ 𝓘₄ f n := k.mdifferentiableAt.comp n hcoe
  have he : MDifferentiableAt 𝓘₄ I (fun u : PoleModel => (e.symm u).val) (f n) :=
    (MDifferentiableAt.subtypeVal_comp_iff (I := 𝓘₄) (J := I) e.symm (f n)).mpr
      ((e.symm.contMDiffOn.contMDiffAt (e.open_target.mem_nhds htarget)).mdifferentiableAt (by simp))
  change mfderiv 𝓘₃ I C.innerNegativeSphereParam n = _
  rw [← DifferentialGeometry.mfderiv_subtypeVal_comp C.innerNegativeSphereParam n]
  change mfderiv 𝓘₃ I ((fun u : PoleModel => (e.symm u).val) ∘ f) n = _
  rw [mfderiv_comp n he hf, DifferentialGeometry.mfderiv_subtypeVal_comp]
  unfold f
  rw [mfderiv_comp n k.mdifferentiableAt hcoe, k.mfderiv_eq]
  rfl

/-- The reflected tangent frame and the inward radial vector give the
positive normal-first orientation on the negative inner rim. Changing to the
outward radial vector of the ball reverses the volume. -/
theorem innerNegativeSphere_normalFirst_volume_sign (n : RoundLink)
    (v : Fin 3 → TangentSpace 𝓘₃ n) :
    let y := C.givenBall.radius • punctureReflection n.val
    let L := mfderiv 𝓘₄ I C.givenBall.cut.chart.chart.symm y
    let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
    let τ := mfderiv 𝓘₃ I C.innerNegativeSphereParam n ∘ v
    let ν := T.volume (C.innerNegativeSphereParam n).val
    (0 < ν (Fin.cons (L (-y)) τ) ↔
      0 < (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det (Fin.cons n.val (J ∘ v))) ∧
      ν (Fin.cons (L y) τ) = -ν (Fin.cons (L (-y)) τ) := by
  let r := C.givenBall.radius
  let e := C.givenBall.cut.chart.chart
  let y := r • punctureReflection n.val
  let L := mfderiv 𝓘₄ I e.symm y
  let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n
  let τ := mfderiv 𝓘₃ I C.innerNegativeSphereParam n ∘ v
  let ν := T.volume (C.innerNegativeSphereParam n).val
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  let w : Fin 4 → PoleModel := Fin.cons n.val (J ∘ v)
  let F := (ν.compContinuousLinearMap L).toAlternatingMap
  have htarget : y ∈ e.target :=
    ((C.givenBall.cut.singleSphereChart C.givenBall.radius_pos C.givenBall.closedBall_subset)
      (innerReflection n)).property.1
  have hpositive : 0 < F b := by
    have h := C.givenBall.cut.positive y htarget
    rw [restrictSmoothForm_apply] at h
    exact h
  have hframe : Fin.cons (L y) τ = L ∘ fun i => r • punctureReflection (w i) := by
    funext i
    refine Fin.cases rfl (fun j => ?_) i
    change mfderiv 𝓘₃ I C.innerNegativeSphereParam n (v j) = L (r • punctureReflection (J (v j)))
    rw [C.mfderiv_innerNegativeSphereParam n]
    rfl
  have hdet : b.det (fun i => r • punctureReflection (w i)) = -(r ^ 4 * b.det w) := by
    calc
      _ = r ^ 4 * b.det (punctureReflection.toLinearMap ∘ w) := by
        simpa only [Function.comp_apply, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
          LinearEquiv.coe_coe, LinearIsometryEquiv.coe_toLinearEquiv, smul_eq_mul] using
          b.det.map_smul_univ (fun _ => r) (punctureReflection.toLinearMap ∘ w)
      _ = _ := by rw [Module.Basis.det_comp, punctureReflection_det, neg_one_mul, mul_neg]
  have hout : ν (Fin.cons (L y) τ) = -(F b * (r ^ 4 * b.det w)) := by
    rw [hframe]
    change F (fun i => r • punctureReflection (w i)) = _
    rw [show F (fun i => r • punctureReflection (w i)) =
      F b * b.det (fun i => r • punctureReflection (w i)) from
        DFunLike.congr_fun (F.eq_smul_basis_det b) _, hdet, mul_neg]
  have hreversal : ν (Fin.cons (L (-y)) τ) = -ν (Fin.cons (L y) τ) := by
    simpa only [Fin.update_cons_zero, map_neg, ContinuousAlternatingMap.coe_toAlternatingMap] using
      ν.toAlternatingMap.map_update_neg (Fin.cons (L y) τ) 0 (L y)
  change (0 < ν (Fin.cons (L (-y)) τ) ↔ 0 < b.det w) ∧
    ν (Fin.cons (L y) τ) = -ν (Fin.cons (L (-y)) τ)
  rw [hreversal, hout, neg_neg]
  exact ⟨(mul_pos_iff_of_pos_left hpositive).trans
    (mul_pos_iff_of_pos_left (pow_pos C.givenBall.radius_pos _)), rfl⟩

section RoundEquations

variable {W : Type*} [NormedAddCommGroup W] [NormedSpace ℂ W]

/-- Reindex the round equations on the literal negative inner rim. -/
abbrev innerNegativeSphereRimEquations (R : RimMonopoleEquations RoundLink W) :
    RimMonopoleEquations C.innerGerm.sphere W :=
  R.reindex C.innerNegativeSphereHomeomorph.toEquiv

/-- The full gauge classes move through the reflected marking at each eigenvalue. -/
def innerNegativeSphereGaugeClassesEquiv (R : RimMonopoleEquations RoundLink W) (t : ℝ) :
    R.GaugeClasses t ≃ (C.innerNegativeSphereRimEquations R).GaugeClasses t :=
  R.reindexGaugeClassesEquiv C.innerNegativeSphereHomeomorph.toEquiv t

variable {R : RimMonopoleEquations RoundLink W}

abbrev innerNegativeSphereSpectrum (S₀ : RoundRimSpectrum R) :
    RoundRimSpectrum (C.innerNegativeSphereRimEquations R) :=
  S₀.reindex C.innerNegativeSphereHomeomorph.toEquiv

abbrev innerNegativeSphereGrading (S₀ : RoundRimSpectrum R) (G₀ : S₀.Grading) :
    (C.innerNegativeSphereSpectrum S₀).Grading :=
  RoundRimSpectrum.Grading.reindex S₀ G₀ C.innerNegativeSphereHomeomorph.toEquiv

/-- The spectral label selects the transported full gauge class at the same eigenvalue. -/
theorem innerNegativeSphereSpectrum_classAt (S₀ : RoundRimSpectrum R) (i : ℤ) :
    (C.innerNegativeSphereSpectrum S₀).classAt i =
      ⟨S₀.eigenvalue i, C.innerNegativeSphereGaugeClassesEquiv R (S₀.eigenvalue i)
        (S₀.classAt i).2⟩ := by
  apply congrArg (Sigma.mk (S₀.eigenvalue i))
  exact ((C.innerNegativeSphereSpectrum S₀).atSimple i).injective (Subsingleton.elim _ _)

theorem innerNegativeSphereGrading_apply (S₀ : RoundRimSpectrum R) (G₀ : S₀.Grading)
    (x : R.AllReducibles) :
    (C.innerNegativeSphereGrading S₀ G₀).degree
      ⟨x.1, C.innerNegativeSphereGaugeClassesEquiv R x.1 x.2⟩ = G₀.degree x := by
  rcases x with ⟨t, x⟩
  change G₀.degree ⟨t, (C.innerNegativeSphereGaugeClassesEquiv R t).symm
    (C.innerNegativeSphereGaugeClassesEquiv R t x)⟩ = G₀.degree ⟨t, x⟩
  rw [Equiv.symm_apply_apply]

variable {P : RimMonopoleEquations C.innerGerm.sphere W}
  (S : RoundRimSpectrum P) (G : S.Grading)

/-- The stable gauge orbits on the actual negative inner rim at each ordinary degree. -/
def innerNegativeStableLevelEquiv (j : ℤ) :
    {x : P.AllReducibles // 0 < x.1 ∧ G.degree x = j} ≃ roundRimCriticalPoints.stable j := by
  apply Equiv.symm (S.indexEquiv.subtypeEquiv ?_)
  intro i
  change (0 ≤ i ∧ 2 * i = j) ↔ (0 < S.eigenvalue i ∧ G.degree (S.classAt i) = j)
  rw [S.positive_iff, G.degree_classAt]
  by_cases hi : 0 ≤ i <;> simp [RoundRimSpectrum.ordinaryDegree, hi]

/-- The unstable gauge orbits on the actual negative inner rim at each ordinary degree. -/
def innerNegativeUnstableLevelEquiv (j : ℤ) :
    {x : P.AllReducibles // x.1 < 0 ∧ G.degree x = j} ≃ roundRimCriticalPoints.unstable j := by
  apply Equiv.symm (S.indexEquiv.subtypeEquiv ?_)
  intro i
  change (i < 0 ∧ 2 * i + 1 = j) ↔ (S.eigenvalue i < 0 ∧ G.degree (S.classAt i) = j)
  rw [S.negative_iff, G.degree_classAt]
  by_cases hi : i < 0
  · simp [RoundRimSpectrum.ordinaryDegree, hi, Int.not_le.mpr hi]
  · simp [hi]

/-- The first positive line at the negative inner end is the degree-zero
stable generator of the round check complex. -/
theorem innerNegativeStableLevelEquiv_first :
    (⟨0, .inr (C.innerNegativeStableLevelEquiv S G 0
      ⟨S.classAt 0, S.firstPositive, G.origin⟩)⟩ : roundRimCriticalPoints.CheckGenerator) =
      MonopoleCriticalPoints.roundFirstStableCheckGenerator rfl :=
  MonopoleCriticalPoints.eq_roundFirstStableCheckGenerator rfl rfl

end RoundEquations

end SmoothPoincare.QAF.OutwardContactCut
