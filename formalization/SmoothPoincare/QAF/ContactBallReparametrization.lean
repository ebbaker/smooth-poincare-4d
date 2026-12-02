import SmoothPoincare.QAF.ContactCobordismInnerCollar
import SmoothPoincare.QAF.HopfFrame

/-! # Reparametrizing the original contact ball

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026
(America/New_York). M2F-02-E13-P, checkout `d0e3292c`, Lean `v4.35.0-rc3`,
mathlib `c55e6e78`, and DifferentialGeometry `788efe97`.
Actual serving model and effort are unavailable.

The smooth angular isotopy extends by a radial cutoff, fixing the center and
preserving each concentric sphere. The geometric contact input uses Echeverria,
Corollary 2, and Eliashberg (1992), Theorem 2.1.1, followed by Gray stability.
-/

noncomputable section

open DifferentialGeometry Manifold Metric Set Filter TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₁" => 𝓘(ℝ, ℝ)
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘cyl" => ModelWithCorners.prod 𝓘₁ 𝓘₃
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

/-- A smooth sphere isotopy on the whole time line. A smooth isotopy on the
unit interval can be parametrized to be stationary near its endpoints. -/
structure RoundLinkIsotopy where
  angular : ℝ → RoundLink ≃ RoundLink
  smooth : ContMDiff 𝓘cyl 𝓘₃ ∞ (fun y : ℝ × RoundLink => angular y.1 y.2)
  smooth_inv : ContMDiff 𝓘cyl 𝓘₃ ∞ (fun y : ℝ × RoundLink => (angular y.1).symm y.2)
  at_zero : ∀ n, angular 0 n = n

namespace RoundLinkIsotopy

private theorem norm_round (n : RoundLink) : ‖n.val‖ = 1 :=
  mem_sphere_zero_iff_norm.mp n.property

private def direction (x : PoleModel) : RoundLink :=
  if hx : x = 0 then
    ⟨EuclideanSpace.basisFun (Fin 4) ℝ 0,
      mem_sphere_zero_iff_norm.mpr ((EuclideanSpace.basisFun (Fin 4) ℝ).norm_eq_one _)⟩
  else
    ⟨‖x‖⁻¹ • x, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg x)),
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)])⟩

private theorem direction_val {x : PoleModel} (hx : x ≠ 0) :
    (direction x).val = ‖x‖⁻¹ • x := by simp [direction, hx]

private theorem direction_radial {s : ℝ} (hs : 0 < s) (n : RoundLink) :
    direction (s • n.val) = n := by
  have hnorm : ‖s • n.val‖ = s := by
    rw [norm_smul, Real.norm_of_nonneg hs.le, norm_round, mul_one]
  have hne : s • n.val ≠ 0 := norm_ne_zero_iff.mp (by
    rw [hnorm]
    exact hs.ne')
  apply Subtype.ext
  rw [direction_val hne, hnorm, smul_smul, inv_mul_cancel₀ hs.ne', one_smul]

private theorem radial_direction (x : PoleModel) : ‖x‖ • (direction x).val = x := by
  by_cases hx : x = 0
  · simp [hx]
  · rw [direction_val hx, smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hx), one_smul]

private theorem direction_contMDiffAt {x : PoleModel} (hx : x ≠ 0) :
    ContMDiffAt 𝓘₄ 𝓘₃ ∞ direction x := by
  let U : Opens PoleModel := ⟨{0}ᶜ, isClosed_singleton.isOpen_compl⟩
  have hn : ContMDiff 𝓘₄ 𝓘₄ ∞ (fun z : U => ‖z.val‖⁻¹ • z.val) := by
    intro z
    let N (y : PoleModel) := ‖y‖⁻¹ • y
    have hz : z.val ≠ 0 := z.property
    have h : ContDiffAt ℝ ∞ N z.val :=
      ((contDiffAt_norm ℝ hz).inv (norm_ne_zero_iff.mpr hz)).smul contDiffAt_id
    exact (contMDiffAt_subtype_iff (U := U) (x := z) (f := N)).mpr h.contMDiffAt
  have hm (z : U) : ‖z.val‖⁻¹ • z.val ∈ sphere (0 : PoleModel) 1 := by
    rw [← direction_val (show z.val ≠ 0 from z.property)]
    exact (direction z.val).property
  have he : (fun z : U => direction z.val) = Set.codRestrict (fun z : U => ‖z.val‖⁻¹ • z.val) _ hm := by
    funext z
    exact Subtype.ext (direction_val z.property)
  apply (contMDiffAt_subtype_iff (U := U) (x := ⟨x, hx⟩)).mp
  rw [he]
  exact (hn.codRestrict_sphere (n := 3) hm).contMDiffAt

private def timeBump {s : ℝ} (hs : 0 < s) : ContDiffBump (s ^ 2) :=
  ⟨s ^ 2 / 4, s ^ 2 / 2, by positivity, by linarith [sq_pos_of_pos hs]⟩

private def time {s : ℝ} (hs : 0 < s) (x : PoleModel) : ℝ :=
  timeBump hs (‖x‖ ^ 2)

private theorem time_smooth {s : ℝ} (hs : 0 < s) : ContDiff ℝ ∞ (time hs) :=
  (timeBump hs).contDiff.comp (contDiff_norm_sq ℝ)

private theorem time_eq_zero {s : ℝ} (hs : 0 < s) {x : PoleModel} (hx : x ∈ ball 0 (s / 3)) :
    time hs x = 0 := by
  apply (timeBump hs).zero_of_le_dist
  change s ^ 2 / 2 ≤ dist (‖x‖ ^ 2) (s ^ 2)
  have h := mem_ball_zero_iff.mp hx
  have hsq : ‖x‖ ^ 2 < (s / 3) ^ 2 := (sq_lt_sq₀ (norm_nonneg _) (by positivity)).mpr h
  rw [Real.dist_eq, abs_of_nonpos (by nlinarith [sq_nonneg s])]
  nlinarith [sq_nonneg s]

private theorem time_eq_one {s : ℝ} (hs : 0 < s) {x : PoleModel} (hx : ‖x‖ = s) :
    time hs x = 1 := by
  unfold time
  rw [hx]
  exact (timeBump hs).one_of_mem_closedBall (mem_closedBall_self (timeBump hs).rIn_pos.le)

private def radialApply {s : ℝ} (hs : 0 < s) (f : ℝ × RoundLink → RoundLink) (x : PoleModel) :
    PoleModel :=
  ‖x‖ • (f (time hs x, direction x)).val

private theorem norm_radialApply {s : ℝ} (hs : 0 < s)
    (f : ℝ × RoundLink → RoundLink) (x : PoleModel) : ‖radialApply hs f x‖ = ‖x‖ := by
  rw [radialApply, norm_smul, Real.norm_of_nonneg (norm_nonneg x), norm_round, mul_one]

private theorem radialApply_near_center {s : ℝ} (hs : 0 < s)
    {f : ℝ × RoundLink → RoundLink} (hzero : ∀ n, f (0, n) = n)
    {x : PoleModel} (hx : x ∈ ball 0 (s / 3)) : radialApply hs f x = x := by
  rw [radialApply, time_eq_zero hs hx, hzero, radial_direction]

private theorem radialApply_smooth {s : ℝ} (hs : 0 < s)
    {f : ℝ × RoundLink → RoundLink} (hf : ContMDiff 𝓘cyl 𝓘₃ ∞ f)
    (hzero : ∀ n, f (0, n) = n) : ContDiff ℝ ∞ (radialApply hs f) := by
  rw [contDiff_iff_contDiffAt]
  intro x
  by_cases hx : x = 0
  · subst x
    apply contDiffAt_id.congr_of_eventuallyEq
    filter_upwards [isOpen_ball.mem_nhds (mem_ball_self (by linarith : 0 < s / 3))]
      with y hy using radialApply_near_center hs hzero hy
  · have harg := (time_smooth hs).contDiffAt.contMDiffAt.prodMk (direction_contMDiffAt hx)
    have hcoe : ContMDiff 𝓘₃ 𝓘₄ ∞ (Subtype.val : RoundLink → PoleModel) := contMDiff_coe_sphere
    exact (contDiffAt_norm ℝ hx).smul (hcoe.contMDiffAt.comp _ (hf.contMDiffAt.comp _ harg)).contDiffAt

private theorem radialApply_radialApply {s : ℝ} (hs : 0 < s)
    {f g : ℝ × RoundLink → RoundLink} (hinv : ∀ t n, g (t, f (t, n)) = n)
    (x : PoleModel) : radialApply hs g (radialApply hs f x) = x := by
  by_cases hx : x = 0
  · simp [radialApply, hx]
  · have ht : time hs (radialApply hs f x) = time hs x := by
      simp only [time, norm_radialApply]
    have hd : direction (radialApply hs f x) = f (time hs x, direction x) :=
      direction_radial (norm_pos_iff.mpr hx) _
    change ‖radialApply hs f x‖ • (g (time hs (radialApply hs f x),
      direction (radialApply hs f x))).val = x
    rw [norm_radialApply, ht, hd, hinv, radial_direction]

/-- Extend the endpoint to all of Cartesian space, with a stationary center. -/
def radialExtension (J : RoundLinkIsotopy) {s : ℝ} (hs : 0 < s) :
    PoleModel ≃ₘ[ℝ] PoleModel where
  toEquiv := {
    toFun := radialApply hs (fun y => J.angular y.1 y.2)
    invFun := radialApply hs (fun y => (J.angular y.1).symm y.2)
    left_inv := radialApply_radialApply hs (fun t n => (J.angular t).symm_apply_apply n)
    right_inv := radialApply_radialApply hs (fun t n => (J.angular t).apply_symm_apply n) }
  contMDiff_toFun := (radialApply_smooth hs (f := fun y => J.angular y.1 y.2) J.smooth J.at_zero).contMDiff
  contMDiff_invFun := (radialApply_smooth hs (f := fun y => (J.angular y.1).symm y.2) J.smooth_inv
    (fun n => (J.angular 0).symm_apply_eq.mpr (J.at_zero n).symm)).contMDiff

theorem norm_radialExtension (J : RoundLinkIsotopy) {s : ℝ} (hs : 0 < s) (x : PoleModel) :
    ‖J.radialExtension hs x‖ = ‖x‖ := by
  change ‖radialApply hs (fun y => J.angular y.1 y.2) x‖ = ‖x‖
  exact norm_radialApply hs _ x

theorem radialExtension_eqOn_center (J : RoundLinkIsotopy) {s : ℝ} (hs : 0 < s) :
    EqOn (J.radialExtension hs) id (ball (0 : PoleModel) (s / 3)) :=
  fun _ hx => radialApply_near_center hs (f := fun y => J.angular y.1 y.2) J.at_zero hx

theorem radialExtension_on_sphere (J : RoundLinkIsotopy) {s : ℝ} (hs : 0 < s) (n : RoundLink) :
    J.radialExtension hs (shellSphereParameter s n) = shellSphereParameter s (J.angular 1 n) := by
  have hn : ‖s • n.val‖ = s := by
    rw [norm_smul, Real.norm_of_nonneg hs.le, norm_round, mul_one]
  have ht := time_eq_one hs hn
  change radialApply hs (fun y => J.angular y.1 y.2) (s • n.val) = s • (J.angular 1 n).val
  rw [radialApply, hn, ht, direction_radial hs]

/-- The ambient Jacobian cannot change sign from its value at the fixed center. -/
theorem radialExtension_det_pos (J : RoundLinkIsotopy) {s : ℝ} (hs : 0 < s) (x : PoleModel) :
    0 < (fderiv ℝ (J.radialExtension hs) x).det := by
  let e := J.radialExtension hs
  let d (z : PoleModel) := (fderiv ℝ e z).det
  have hcont : Continuous d :=
    ContinuousLinearMap.continuous_det.comp (e.contDiff.continuous_fderiv (by simp))
  have hne (z : PoleModel) : d z ≠ 0 := by
    let L := e.mfderivToContinuousLinearEquiv (by simp) z
    change (fderiv ℝ e z).toLinearMap.det ≠ 0
    have he : (L.toContinuousLinearMap : PoleModel →L[ℝ] PoleModel) = fderiv ℝ e z := by
      rw [show (L.toContinuousLinearMap : TangentSpace 𝓘₄ z →L[ℝ] TangentSpace 𝓘₄ (e z)) =
        mfderiv 𝓘₄ 𝓘₄ e z from e.mfderivToContinuousLinearEquiv_coe (x := z) (by simp),
        mfderiv_eq_fderiv]
      rfl
    rw [← he]
    exact (LinearEquiv.isUnit_det' L.toLinearEquiv).ne_zero
  have hcenter : d 0 = 1 := by
    have h : (e : PoleModel → PoleModel) =ᶠ[𝓝 0] id := by
      filter_upwards [isOpen_ball.mem_nhds (mem_ball_self (by linarith : 0 < s / 3))]
        with z hz using J.radialExtension_eqOn_center hs hz
    change (fderiv ℝ e 0).toLinearMap.det = 1
    rw [h.fderiv_eq, fderiv_id]
    exact LinearMap.det_id
  change 0 < d x
  by_contra! hx
  obtain ⟨z, hz⟩ := intermediate_value_univ x 0 hcont
    (show (0 : ℝ) ∈ Icc (d x) (d 0) from ⟨hx, hcenter ▸ zero_le_one⟩)
  exact hne z hz

def endpoint (J : RoundLinkIsotopy) : RoundLink → RoundLink := J.angular 1

theorem endpoint_smooth (J : RoundLinkIsotopy) : ContMDiff 𝓘₃ 𝓘₃ ∞ J.endpoint :=
  J.smooth.comp (contMDiff_const.prodMk contMDiff_id)

end RoundLinkIsotopy

open SecondPuncture

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}
  {A : DifferentialForm I (twicePunctured p q) 1}

namespace ContactBallChart

variable (B : ContactBallChart T q D) (J : RoundLinkIsotopy)

private def angularChart : SmoothPoleChart I (poleOpen p) ⟨q, B.cut.distinct⟩ where
  chart := B.cut.chart.chart.trans (J.radialExtension B.radius_pos).symm.toPartialDiffeomorph
  pole_mem := ⟨B.cut.chart.pole_mem, mem_univ _⟩
  pole_eq_zero := by
    let e := J.radialExtension B.radius_pos
    change e.symm (B.cut.chart.chart ⟨q, B.cut.distinct⟩) = 0
    rw [B.cut.chart.pole_eq_zero]
    exact e.toEquiv.symm_apply_eq.mpr (J.radialExtension_eqOn_center B.radius_pos
      (mem_ball_self (by linarith [B.radius_pos]))).symm

omit [I.Boundaryless] in
private theorem angularChart_positive :
    PositiveChart (restrictSmoothForm (poleOpen p) T.volume) (B.angularChart J) := by
  let e := J.radialExtension B.radius_pos
  let P := B.cut.chart.chart
  let ν := restrictSmoothForm (poleOpen p) T.volume
  intro z hz
  have hP : e z ∈ P.target := hz.2
  let L := mfderiv 𝓘₄ I P.symm (e z)
  let F := fderiv ℝ e z
  let τ := (ν (P.symm (e z))).compContinuousLinearMap L
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  have hbase : 0 < τ b := B.cut.positive (e z) hP
  have hderiv : mfderiv 𝓘₄ I (P.symm ∘ e) z = L.comp F := by
    rw [mfderiv_comp z (P.symm.mdifferentiableAt (by simp) hP)
      ((e.mdifferentiable (by simp)) z), mfderiv_eq_fderiv]
    rfl
  change 0 < ν (P.symm (e z)) (fun i => mfderiv 𝓘₄ I (P.symm ∘ e) z (b i))
  rw [hderiv]
  have he := DFunLike.congr_fun (τ.toAlternatingMap.eq_smul_basis_det b) (F.toLinearMap ∘ b)
  change τ (F.toLinearMap ∘ b) = τ b * b.det (F.toLinearMap ∘ b) at he
  rw [Module.Basis.det_comp, Module.Basis.det_self, mul_one] at he
  change 0 < τ (F.toLinearMap ∘ b)
  rw [he]
  exact mul_pos hbase (J.radialExtension_det_pos B.radius_pos z)

/-- Compose the original inverse chart with the radial extension. Its closed
ball has the same image and center, including for a compatible shrunk end. -/
def reparametrize {a : Fin 3 → ℝ} (adapt : CompatibleContactEnd T a) :
    ContactBallChart adapt.model q D where
  cut := {
    distinct := B.cut.distinct
    clear := fun h => B.cut.clear (closure_mono adapt.near_le h)
    chart := B.angularChart J
    positive := by
      rw [adapt.volume_eq]
      exact B.angularChart_positive J }
  radius := B.radius
  radius_pos := B.radius_pos
  closedBall_subset := by
    intro z hz
    let e := J.radialExtension B.radius_pos
    have he : e z ∈ closedBall 0 B.radius := by
      rwa [mem_closedBall_zero_iff, J.norm_radialExtension, ← mem_closedBall_zero_iff]
    obtain ⟨htarget, hclear⟩ := B.closedBall_subset he
    exact ⟨⟨mem_univ _, htarget⟩, fun h => hclear (closure_mono adapt.near_le h)⟩
  image_closedBall := by
    let e := J.radialExtension B.radius_pos
    have he : e '' closedBall 0 B.radius = closedBall 0 B.radius := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩
        rwa [mem_closedBall_zero_iff, J.norm_radialExtension, ← mem_closedBall_zero_iff]
      · intro hz
        refine ⟨e.symm z, ?_, e.apply_symm_apply z⟩
        rwa [mem_closedBall_zero_iff, ← J.norm_radialExtension B.radius_pos (e.symm z),
          show e (e.symm z) = z from e.apply_symm_apply z, ← mem_closedBall_zero_iff]
    let chartInv (y : PoleModel) := (B.cut.chart.chart.symm y).val
    change (fun y => chartInv (e y)) '' closedBall 0 B.radius = D
    rw [← image_image chartInv e, he]
    exact B.image_closedBall

omit [I.Boundaryless] in
theorem reparametrize_rim {a : Fin 3 → ℝ} (adapt : CompatibleContactEnd T a) (n : RoundLink) :
    (B.reparametrize J adapt).rimMap n = B.rimMap (J.endpoint n) := by
  apply Subtype.ext
  change (B.cut.chart.chart.symm (J.radialExtension B.radius_pos
    (shellSphereParameter B.radius n))).val =
      (B.cut.chart.chart.symm (shellSphereParameter B.radius (J.endpoint n))).val
  rw [J.radialExtension_on_sphere]
  rfl

end ContactBallChart

/-- The actual contact one-form read in the original positive ball coordinates. -/
def OutwardContactCut.boundaryContactForm (C : OutwardContactCut T D A) :
    DifferentialForm 𝓘₃ RoundLink 1 :=
  C.alpha.pullback C.innerRimMap C.innerRimMap_smooth

/-- Geometric boundary input to E13. The endpoint preserves the cooriented
contact hyperplanes on the original rim. Smoothness of the proportionality
factor follows from the coorientation condition. -/
structure ContactBoundaryIsotopy (C : OutwardContactCut T D A) where
  isotopy : RoundLinkIsotopy
  cooriented : ∀ n, ∃ c : ℝ, 0 < c ∧
    (C.boundaryContactForm.pullback isotopy.endpoint isotopy.endpoint_smooth) n =
      c • hopfAlpha n

namespace ContactBoundaryIsotopy

variable {C : OutwardContactCut T D A}

private theorem hopfAlpha_value (n : RoundLink) :
    hopfAlpha n ![hopfAngular n 0] = (1 / 2 : ℝ) := by
  rw [hopfAlpha_angular]
  norm_num

private theorem hopfAlpha_ne_zero (n : RoundLink) : hopfAlpha n ≠ 0 := by
  have h := hopfAlpha_value n
  intro hz
  rw [hz] at h
  change (0 : ℝ) = 1 / 2 at h
  norm_num at h

/-- Kernel transport and a positive test on a Hopf transverse direction
imply positive proportionality at the endpoint. -/
def ofKernel (J : RoundLinkIsotopy)
    (hker : ∀ (n : RoundLink) (w : TangentSpace 𝓘₃ n), hopfAlpha n ![w] = 0 →
      (C.boundaryContactForm.pullback J.endpoint J.endpoint_smooth) n ![w] = 0)
    (hpos : ∀ n : RoundLink,
      0 < (C.boundaryContactForm.pullback J.endpoint J.endpoint_smooth) n ![hopfAngular n 0]) :
    ContactBoundaryIsotopy C where
  isotopy := J
  cooriented := by
    intro n
    let β := C.boundaryContactForm.pullback J.endpoint J.endpoint_smooth
    let c := 2 * β n ![hopfAngular n 0]
    refine ⟨c, mul_pos two_pos (hpos n), ?_⟩
    apply ContinuousAlternatingMap.toAlternatingMap_injective
    apply (hopfAngularBasis n).ext_alternating
    intro ij _
    have htuple : (fun j => hopfAngularBasis n (ij j)) = ![hopfAngular n (ij 0)] := by
      funext j
      fin_cases j
      exact hopfAngularBasis_apply n (ij 0)
    change β n (fun j => hopfAngularBasis n (ij j)) =
      (c • hopfAlpha n) (fun j => hopfAngularBasis n (ij j))
    rw [htuple, ContinuousAlternatingMap.smul_apply]
    generalize hi : ij 0 = i
    fin_cases i
    · change β n ![hopfAngular n 0] = c * hopfAlpha n ![hopfAngular n 0]
      rw [hopfAlpha_value]
      change β n ![hopfAngular n 0] = (2 * β n ![hopfAngular n 0]) * (1 / 2)
      ring
    · change β n ![hopfAngular n 1] = c * hopfAlpha n ![hopfAngular n 1]
      have hz : hopfAlpha n ![hopfAngular n 1] = 0 := by
        rw [hopfAlpha_angular]
        rfl
      rw [hz, mul_zero]
      exact hker n _ hz
    · change β n ![hopfAngular n 2] = c * hopfAlpha n ![hopfAngular n 2]
      have hz : hopfAlpha n ![hopfAngular n 2] = 0 := by
        rw [hopfAlpha_angular]
        rfl
      rw [hz, mul_zero]
      exact hker n _ hz

private def endpointForm (P : ContactBoundaryIsotopy C) : DifferentialForm 𝓘₃ RoundLink 1 :=
  C.boundaryContactForm.pullback P.isotopy.endpoint P.isotopy.endpoint_smooth

/-- The normalization of the standard one-form reads one half on the first
Hopf angular column, so the coefficient is twice that column of the endpoint. -/
def profile (P : ContactBoundaryIsotopy C) (n : RoundLink) : ℝ :=
  2 * P.endpointForm n ![hopfAngular n 0]

private theorem profile_pos_and_eq (P : ContactBoundaryIsotopy C) (n : RoundLink) :
    0 < P.profile n ∧ P.endpointForm n = P.profile n • hopfAlpha n := by
  obtain ⟨c, hc, he⟩ := P.cooriented n
  change P.endpointForm n = c • hopfAlpha n at he
  have hp : P.profile n = c := by
    rw [profile, he, ContinuousAlternatingMap.smul_apply, hopfAlpha_value]
    change 2 * (c * (1 / 2)) = c
    ring
  rw [hp]
  exact ⟨hc, he⟩

/-- The contact multiplier is smooth. In a local bundle trivialization, its
value is the quotient of the same nonzero coefficient of the two forms. -/
theorem profile_smooth (P : ContactBoundaryIsotopy C) : ContMDiff 𝓘₃ 𝓘₁ ∞ P.profile := by
  intro n
  let V := EuclideanSpace ℝ (Fin 3)
  let F := V [⋀^Fin 1]→L[ℝ] ℝ
  let E := Bundle.continuousAlternatingMap ℝ (Fin 1) V
    (TangentSpace 𝓘₃ : RoundLink → Type) ℝ (Bundle.Trivial RoundLink ℝ)
  let e := trivializationAt F E n
  have hn : n ∈ e.baseSet := mem_baseSet_trivializationAt F E n
  let chart (α : DifferentialForm 𝓘₃ RoundLink 1) (x : RoundLink) : F := (e ⟨x, α x⟩).2
  have hSmooth (α : DifferentialForm 𝓘₃ RoundLink 1) :
      ContMDiffAt 𝓘₃ 𝓘(ℝ, F) ∞ (chart α) n :=
    (Bundle.contMDiffAt_section (IB := 𝓘₃) (F := F) (E := E) (s := fun x => α x) n).mp
      (α.contMDiff_toFun n)
  have hCoeff : chart hopfAlpha n ≠ 0 := by
    change (e.continuousLinearEquivAt ℝ n hn) (hopfAlpha n) ≠ 0
    intro hz
    apply hopfAlpha_ne_zero n
    apply (e.continuousLinearEquivAt ℝ n hn).injective
    rwa [_root_.map_zero]
  obtain ⟨v, hv⟩ : ∃ v, chart hopfAlpha n v ≠ 0 := by
    by_contra! h
    exact hCoeff (ContinuousAlternatingMap.ext h)
  let ev : F →L[ℝ] ℝ := ContinuousAlternatingMap.apply ℝ V ℝ v
  have hTop := (contMDiffAt_const (c := ev)).clm_apply (hSmooth P.endpointForm)
  have hBottom := (contMDiffAt_const (c := ev)).clm_apply (hSmooth hopfAlpha)
  have hNonzero : ev (chart hopfAlpha n) ≠ 0 := hv
  refine (hTop.div₀ hBottom hNonzero).congr_of_eventuallyEq ?_
  filter_upwards [e.open_baseSet.mem_nhds hn, hBottom.continuousAt.eventually_ne hNonzero] with x hx hxne
  symm
  apply (div_eq_iff hxne).mpr
  have he := congrArg (e.continuousLinearEquivAt ℝ x hx) (P.profile_pos_and_eq x).2
  rw [map_smul] at he
  exact congrArg ev he

/-- The endpoint identifies the original rim form with the positive Hopf profile. -/
theorem endpointForm_eq (P : ContactBoundaryIsotopy C) :
    P.endpointForm = hopfProfile P.profile P.profile_smooth := by
  apply ContMDiffSection.ext
  intro n
  exact (P.profile_pos_and_eq n).2

/-- Exhibit the E13 parametrization using the original ball and collar. -/
def toExtendedContactParametrization {a : Fin 3 → ℝ}
    (P : ContactBoundaryIsotopy C) (adapt : CompatibleContactEnd T a) :
    ExtendedContactParametrization C adapt.model where
  chart := C.givenBall.reparametrize P.isotopy adapt
  profile := P.profile
  smooth := P.profile_smooth
  positive := fun n => (P.profile_pos_and_eq n).1
  pullback := by
    let B := C.givenBall.reparametrize P.isotopy adapt
    let h (n : RoundLink) := C.rim_in (B.range_rimMap_eq_frontier ▸ Set.mem_range_self n)
    have he : B.rimMapOn C.collar h = C.innerRimMap ∘ P.isotopy.endpoint := by
      funext n
      apply Subtype.ext
      exact congrArg (fun x : twicePunctured p q => x.val)
        (C.givenBall.reparametrize_rim P.isotopy adapt n)
    change C.alpha.pullback (B.rimMapOn C.collar h) (B.rimMapOn_smooth h) = _
    simp only [he, ← P.endpointForm_eq]
    exact DifferentialForm.pullback_comp P.isotopy.endpoint P.isotopy.endpoint_smooth
      C.innerRimMap C.innerRimMap_smooth C.alpha

end ContactBoundaryIsotopy

end SmoothPoincare.QAF
