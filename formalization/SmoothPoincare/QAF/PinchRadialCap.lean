import SmoothPoincare.QAF.CartesianRadialPrimitive
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! # The logarithmic radial cap in Cartesian coordinates

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E05, the preliminary cap in `thm:cut`.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

private abbrev OffZero : Set PoleModel := ({0} : Set PoleModel)ᶜ
private abbrev OneForm := PoleModel [⋀^Fin 1]→L[ℝ] ℝ
private abbrev AngularOneForm := DifferentialForm 𝓘₃ RoundLink 1

private theorem offZero_open : IsOpen OffZero := isClosed_singleton.isOpen_compl

private theorem direction_smoothAt {x : PoleModel} (hx : x ≠ 0) :
    ContMDiffAt 𝓘₄ 𝓘₃ ∞ cartesianDirection x :=
  cartesianDirection_contMDiffOn.contMDiffAt (offZero_open.mem_nhds hx)

private theorem norm_shellPoint {r : ℝ} (hr : 0 < r) (n : RoundLink) :
    ‖shellSphereParameter r n‖ = r := by
  rw [shellSphereParameter, norm_smul, Real.norm_of_nonneg hr.le,
    mem_sphere_zero_iff_norm.mp n.property, mul_one]

private theorem shellPoint_ne_zero {r : ℝ} (hr : 0 < r) (n : RoundLink) :
    shellSphereParameter r n ≠ 0 :=
  norm_ne_zero_iff.mp ((norm_shellPoint hr n).trans_ne hr.ne')

private theorem direction_shellPoint {r : ℝ} (hr : 0 < r) (n : RoundLink) :
    cartesianDirection (shellSphereParameter r n) = n := by
  apply Subtype.ext
  rw [cartesianDirection_val (shellPoint_ne_zero hr n), norm_shellPoint hr n,
    shellSphereParameter, inv_smul_smul₀ hr.ne']

private theorem mfderiv_direction_shellAngular {r : ℝ} (hr : 0 < r) (n : RoundLink) :
    (mfderiv 𝓘₄ 𝓘₃ cartesianDirection (shellSphereParameter r n)).comp
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n) =
      ContinuousLinearMap.id ℝ (TangentSpace 𝓘₃ n) := by
  have heq : cartesianDirection ∘ shellSphereParameter r = id := funext (direction_shellPoint hr)
  rw [← mfderiv_comp n ((direction_smoothAt (shellPoint_ne_zero hr n)).mdifferentiableAt (by simp))
      ((shellSphereParameter_smooth r).mdifferentiableAt (by simp)), heq, mfderiv_id]

private theorem mfderiv_direction_shellRadial {r : ℝ} (hr : 0 < r) (n : RoundLink) :
    mfderiv 𝓘₄ 𝓘₃ cartesianDirection (shellSphereParameter r n) n.val = 0 := by
  let γ : ℝ → PoleModel := fun t => shellSphereParameter t n
  have hγ : Differentiable ℝ γ :=
    ((ContinuousLinearMap.id ℝ ℝ).smulRight n.val).differentiable
  have h := mfderiv_comp r
    ((direction_smoothAt (shellPoint_ne_zero hr n)).mdifferentiableAt (by simp))
    ((hγ r).mdifferentiableAt)
  have heq : cartesianDirection ∘ γ =ᶠ[𝓝 r] fun _ => n := by
    filter_upwards [Ioi_mem_nhds hr] with t ht
    exact direction_shellPoint ht n
  rw [heq.mfderiv_eq, mfderiv_const, mfderiv_eq_fderiv] at h
  have h1 := DFunLike.congr_fun h (1 : ℝ)
  change 0 = mfderiv 𝓘₄ 𝓘₃ cartesianDirection (shellSphereParameter r n)
    (fderiv ℝ (fun t => shellSphereParameter t n) r 1) at h1
  rw [fderiv_shellSphereParameter_radial] at h1
  exact h1.symm

private theorem fderiv_radius_shellAngular {r : ℝ} (hr : 0 < r)
    (n : RoundLink) (v : TangentSpace 𝓘₃ n) :
    fderiv ℝ (norm : PoleModel → ℝ) (shellSphereParameter r n)
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n v) = 0 := by
  have hN : ContDiffAt ℝ ∞ (norm : PoleModel → ℝ) (shellSphereParameter r n) :=
    contDiffAt_norm ℝ (shellPoint_ne_zero hr n)
  have hn := hN.differentiableAt (by simp)
  have h := mfderiv_comp n hn.mdifferentiableAt
    ((shellSphereParameter_smooth r).mdifferentiableAt (by simp))
  have heq : (norm : PoleModel → ℝ) ∘ shellSphereParameter r = fun _ => r :=
    funext (norm_shellPoint hr)
  rw [heq, mfderiv_const, mfderiv_eq_fderiv] at h
  exact (DFunLike.congr_fun h v).symm

private theorem fderiv_radius_shellRadial {r : ℝ} (hr : 0 < r) (n : RoundLink) :
    fderiv ℝ (norm : PoleModel → ℝ) (shellSphereParameter r n) n.val = 1 := by
  let γ : ℝ →L[ℝ] PoleModel := (ContinuousLinearMap.id ℝ ℝ).smulRight n.val
  have hN : ContDiffAt ℝ ∞ (norm : PoleModel → ℝ) (shellSphereParameter r n) :=
    contDiffAt_norm ℝ (shellPoint_ne_zero hr n)
  have hn := hN.differentiableAt (by simp)
  have h := fderiv_comp r hn γ.differentiableAt
  have heq : (norm : PoleModel → ℝ) ∘ γ =ᶠ[𝓝 r] id := by
    filter_upwards [Ioi_mem_nhds hr] with t ht
    exact norm_shellPoint ht n
  rw [heq.fderiv_eq, fderiv_id, γ.fderiv] at h
  have h1 := DFunLike.congr_fun h (1 : ℝ)
  simpa [γ, shellSphereParameter] using h1.symm

/-- Angular Euler primitive on the unit sphere. -/
def pinchEulerTrace (F : PoleTwoForm) : AngularOneForm :=
  (constantEulerPrimitive F).pullback (shellSphereParameter 1) (shellSphereParameter_smooth 1)

theorem pinchEulerTrace_curvature (F : PoleTwoForm) :
    (pinchEulerTrace F).exteriorDerivative = shellSphereConstantTrace 1 F := by
  rw [pinchEulerTrace, ← DifferentialForm.exteriorDerivative_pullback, shellSphereConstantTrace]
  congr 1
  apply ContMDiffSection.ext
  intro x
  exact constantEulerPrimitive_curvature F x

/-- The logarithmically ramped angular primitive in punctured Cartesian coordinates. -/
def pinchPuncturedPrimitive (α η : AngularOneForm) (τ : ℝ → ℝ) (c s : ℝ)
    (x : PoleModel) : OneForm :=
  (c * ‖x‖ ^ 2) • cartesianInnerLift α x +
    (c * ‖x‖ ^ 2 * τ (Real.log (‖x‖ / s))) • cartesianInnerLift η x

private theorem rampCoefficient_smoothAt {τ : ℝ → ℝ}
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : s ≠ 0) {x : PoleModel} (hx : x ≠ 0) :
    ContDiffAt ℝ ∞ (fun y : PoleModel => τ (Real.log (‖y‖ / s))) x :=
  hτ.contDiffAt.comp x (((contDiffAt_norm ℝ hx).div_const s).log
    (div_ne_zero (norm_ne_zero_iff.mpr hx) hs))

/-- Smoothness on all nonzero Cartesian points. -/
theorem pinchPuncturedPrimitive_smooth (α η : AngularOneForm) {τ : ℝ → ℝ}
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (c : ℝ) :
    ContDiffOn ℝ ∞ (pinchPuncturedPrimitive α η τ c s) ({0}ᶜ : Set PoleModel) := by
  intro x hx
  have hρ : ContDiffAt ℝ ∞ (fun y : PoleModel => c * ‖y‖ ^ 2) x :=
    contDiffAt_const.mul ((contDiffAt_norm ℝ hx).pow 2)
  have hα := (cartesianInnerLift_smooth α).contDiffAt (offZero_open.mem_nhds hx)
  have hη := (cartesianInnerLift_smooth η).contDiffAt (offZero_open.mem_nhds hx)
  exact ((hρ.smul hα).add ((hρ.mul (rampCoefficient_smoothAt hτ hs.ne' hx)).smul hη)).contDiffWithinAt

private theorem extDeriv_one_apply {a : PoleModel → OneForm} {x : PoleModel}
    (ha : DifferentiableAt ℝ a x) (u v : PoleModel) :
    extDeriv a x ![u, v] =
      fderiv ℝ (fun y => a y ![v]) x u - fderiv ℝ (fun y => a y ![u]) x v := by
  have h₀ : (0 : Fin 2).removeNth ![u, v] = ![v] := by funext i; fin_cases i; rfl
  have h₁ : (1 : Fin 2).removeNth ![u, v] = ![u] := by funext i; fin_cases i; rfl
  rw [extDeriv_apply ha, Fin.sum_univ_two, h₀, h₁]
  simp [sub_eq_add_neg]

private theorem extDeriv_smul_one_apply {ρ : PoleModel → ℝ} {a : PoleModel → OneForm}
    {x : PoleModel} (hρ : DifferentiableAt ℝ ρ x) (ha : DifferentiableAt ℝ a x)
    (u v : PoleModel) :
    extDeriv (fun y => ρ y • a y) x ![u, v] =
      fderiv ℝ ρ x u * a x ![v] - fderiv ℝ ρ x v * a x ![u] +
        ρ x * extDeriv a x ![u, v] := by
  have hval (w : PoleModel) : DifferentiableAt ℝ (fun y => a y ![w]) x :=
    ha.continuousAlternatingMap_apply_const ![w]
  rw [extDeriv_one_apply (a := fun y => ρ y • a y) (hρ.smul ha), extDeriv_one_apply ha]
  simp only [ContinuousAlternatingMap.smul_apply, smul_eq_mul]
  rw [fderiv_fun_mul hρ (hval v), fderiv_fun_mul hρ (hval u)]
  simp only [_root_.add_apply, _root_.smul_apply, smul_eq_mul]
  ring

private theorem hasDerivAt_radialWeight (c r : ℝ) :
    HasDerivAt (fun t : ℝ => c * t ^ 2) (2 * c * r) r := by
  exact (((hasDerivAt_id r).pow 2).const_mul c).congr_deriv (by simp; ring)

private theorem hasDerivAt_rampWeight {s r : ℝ} (hs : 0 < s) (hr : 0 < r) (c : ℝ)
    {τ : ℝ → ℝ} (hτ : ContDiff ℝ ∞ τ) :
    HasDerivAt (fun t : ℝ => c * t ^ 2 * τ (Real.log (t / s)))
      (c * r * (2 * τ (Real.log (r / s)) + deriv τ (Real.log (r / s)))) r := by
  have hlog : HasDerivAt (fun t : ℝ => Real.log (t / s)) r⁻¹ r := by
    have hdiv : HasDerivAt (fun t : ℝ => t / s) (1 / s) r := (hasDerivAt_id r).div_const s
    exact (hdiv.log (div_ne_zero hr.ne' hs.ne')).congr_deriv (by field_simp)
  have hτ' := (hτ.differentiable (by simp) (Real.log (r / s))).hasDerivAt
  have h := (hasDerivAt_radialWeight c r).mul (hτ'.comp r hlog)
  refine h.congr_deriv ?_
  change (2 * c * r) * τ (Real.log (r / s)) + (c * r ^ 2) *
    (deriv τ (Real.log (r / s)) * r⁻¹) = _
  field_simp

private theorem fderiv_radialWeight_comp {x : PoleModel} (hx : x ≠ 0) (c : ℝ)
    (v : PoleModel) :
    fderiv ℝ (fun y : PoleModel => c * ‖y‖ ^ 2) x v =
      (2 * c * ‖x‖) * fderiv ℝ (norm : PoleModel → ℝ) x v := by
  have hN : ContDiffAt ℝ ∞ (norm : PoleModel → ℝ) x := contDiffAt_norm ℝ hx
  have hn := hN.differentiableAt (by simp)
  rw [show (fun y : PoleModel => c * ‖y‖ ^ 2) = (fun t : ℝ => c * t ^ 2) ∘ norm from rfl,
    fderiv_comp x (hasDerivAt_radialWeight c ‖x‖).differentiableAt hn,
    (hasDerivAt_radialWeight c ‖x‖).hasFDerivAt.fderiv]
  simp [mul_comm]

private theorem fderiv_rampWeight_comp {x : PoleModel} (hx : x ≠ 0)
    {s : ℝ} (hs : 0 < s) (c : ℝ) {τ : ℝ → ℝ} (hτ : ContDiff ℝ ∞ τ) (v : PoleModel) :
    fderiv ℝ (fun y : PoleModel => c * ‖y‖ ^ 2 * τ (Real.log (‖y‖ / s))) x v =
      (c * ‖x‖ * (2 * τ (Real.log (‖x‖ / s)) + deriv τ (Real.log (‖x‖ / s)))) *
        fderiv ℝ (norm : PoleModel → ℝ) x v := by
  have hN : ContDiffAt ℝ ∞ (norm : PoleModel → ℝ) x := contDiffAt_norm ℝ hx
  have hn := hN.differentiableAt (by simp)
  have h := hasDerivAt_rampWeight hs (norm_pos_iff.mpr hx) c hτ
  rw [show (fun y : PoleModel => c * ‖y‖ ^ 2 * τ (Real.log (‖y‖ / s))) =
      (fun t : ℝ => c * t ^ 2 * τ (Real.log (t / s))) ∘ norm from rfl,
    fderiv_comp x h.differentiableAt hn, h.hasFDerivAt.fderiv]
  simp [mul_comm]

private theorem angularLift_derivative (α : AngularOneForm) {x : PoleModel} (hx : x ≠ 0) :
    extDeriv (cartesianInnerLift α) x = coordinatePullback α.exteriorDerivative cartesianDirection x :=
  (coordinatePullback_germ α offZero_open cartesianDirection_contMDiffOn hx).2

/-- Full punctured Cartesian curvature in any two slots, using the actual differentials
of the radius and of the angular projection. -/
theorem pinchPuncturedPrimitive_curvature (α η : AngularOneForm) {τ : ℝ → ℝ}
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (c : ℝ) {x : PoleModel} (hx : x ≠ 0)
    (u v : PoleModel) :
    let r := ‖x‖
    let t := Real.log (r / s)
    let dr := fderiv ℝ (norm : PoleModel → ℝ) x
    let m (w : PoleModel) :=
      2 * cartesianInnerLift α x ![w] + (2 * τ t + deriv τ t) * cartesianInnerLift η x ![w]
    extDeriv (pinchPuncturedPrimitive α η τ c s) x ![u, v] =
      c * r * (dr u * m v - dr v * m u) +
        c * r ^ 2 * (coordinatePullback α.exteriorDerivative cartesianDirection x ![u, v] +
          τ t * coordinatePullback η.exteriorDerivative cartesianDirection x ![u, v]) := by
  have hρ : ContDiffAt ℝ ∞ (fun y : PoleModel => c * ‖y‖ ^ 2) x :=
    contDiffAt_const.mul ((contDiffAt_norm ℝ hx).pow 2)
  have hw := hρ.mul (rampCoefficient_smoothAt hτ hs.ne' hx)
  have hα := ((cartesianInnerLift_smooth α).contDiffAt (offZero_open.mem_nhds hx)).differentiableAt
    (by simp)
  have hη := ((cartesianInnerLift_smooth η).contDiffAt (offZero_open.mem_nhds hx)).differentiableAt
    (by simp)
  dsimp only
  change extDeriv ((fun y => (c * ‖y‖ ^ 2) • cartesianInnerLift α y) +
    fun y => (c * ‖y‖ ^ 2 * τ (Real.log (‖y‖ / s))) • cartesianInnerLift η y) x ![u, v] = _
  have hA : DifferentiableAt ℝ (fun y => (c * ‖y‖ ^ 2) • cartesianInnerLift α y) x :=
    (hρ.differentiableAt (by simp)).smul hα
  have hE : DifferentiableAt ℝ
      (fun y => (c * ‖y‖ ^ 2 * τ (Real.log (‖y‖ / s))) • cartesianInnerLift η y) x :=
    (hw.differentiableAt (by simp)).smul hη
  rw [extDeriv_add hA hE, ContinuousAlternatingMap.add_apply,
    extDeriv_smul_one_apply (hρ.differentiableAt (by simp)) hα,
    extDeriv_smul_one_apply (hw.differentiableAt (by simp)) hη,
    angularLift_derivative α hx, angularLift_derivative η hx,
    fderiv_radialWeight_comp hx, fderiv_radialWeight_comp hx,
    fderiv_rampWeight_comp hx hs c hτ, fderiv_rampWeight_comp hx hs c hτ]
  ring

private theorem angularLift_shellAngular (α : AngularOneForm)
    {r : ℝ} (hr : 0 < r) (n : RoundLink) (v : TangentSpace 𝓘₃ n) :
    cartesianInnerLift α (shellSphereParameter r n) ![mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n v]
      = α n ![v] := by
  unfold cartesianInnerLift coordinatePullback
  rw [compContinuousLinearMap_apply, direction_shellPoint hr n]
  apply congrArg (α n)
  funext i
  fin_cases i
  exact DFunLike.congr_fun (mfderiv_direction_shellAngular hr n) v

/-- At the cut the angular primitive agrees in every slot with the final ramp value. -/
theorem pinchPuncturedPrimitive_outer_trace (α η : AngularOneForm) (τ : ℝ → ℝ)
    (houter : τ 0 = 1) {s : ℝ} (hs : 0 < s) (c : ℝ) (n : RoundLink) :
    (pinchPuncturedPrimitive α η τ c s (shellSphereParameter s n)).compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) = (c * s ^ 2) • (α n + η n) := by
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = ![v 0] := by funext i; fin_cases i; rfl
  rw [hv, compContinuousLinearMap_apply]
  let J := mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n
  have hvec : (fun i => J (![v 0] i)) = ![J (v 0)] := by
    funext i
    fin_cases i
    rfl
  change (pinchPuncturedPrimitive α η τ c s (shellSphereParameter s n))
    (fun i => J (![v 0] i)) = _
  rw [hvec, pinchPuncturedPrimitive, norm_shellPoint hs n, div_self hs.ne', Real.log_one, houter]
  simp only [mul_one, ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply,
    smul_eq_mul]
  rw [angularLift_shellAngular α hs n, angularLift_shellAngular η hs n]
  ring

private theorem angularCurvature_shellRadial (β : DifferentialForm 𝓘₃ RoundLink 2)
    {r : ℝ} (hr : 0 < r) (n : RoundLink) (w : PoleModel) :
    coordinatePullback β cartesianDirection (shellSphereParameter r n) ![n.val, w] = 0 := by
  unfold coordinatePullback
  rw [compContinuousLinearMap_apply]
  exact (β _).map_coord_zero 0 (mfderiv_direction_shellRadial hr n)

private theorem angularCurvature_shellAngular (β : DifferentialForm 𝓘₃ RoundLink 2)
    {r : ℝ} (hr : 0 < r) (n : RoundLink) (u v : TangentSpace 𝓘₃ n) :
    let J := mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n
    coordinatePullback β cartesianDirection (shellSphereParameter r n) ![J u, J v] = β n ![u, v] := by
  dsimp only
  unfold coordinatePullback
  rw [compContinuousLinearMap_apply, direction_shellPoint hr n]
  apply congrArg (β n)
  funext i
  have h (w : TangentSpace 𝓘₃ n) :=
    DFunLike.congr_fun (mfderiv_direction_shellAngular hr n) w
  fin_cases i
  · exact h u
  · exact h v

/-- The radial-angular curvature inserts the outward unit radial vector first. -/
theorem pinchPuncturedPrimitive_curvature_mixed (α η : AngularOneForm) {τ : ℝ → ℝ}
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (c : ℝ)
    {r : ℝ} (hr : 0 < r) (n : RoundLink) (v : TangentSpace 𝓘₃ n) :
    let t := Real.log (r / s)
    extDeriv (pinchPuncturedPrimitive α η τ c s) (shellSphereParameter r n)
        ![n.val, mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n v] =
      c * r * (2 * α n ![v] + (2 * τ t + deriv τ t) * η n ![v]) := by
  dsimp only
  rw [pinchPuncturedPrimitive_curvature α η hτ hs c (shellPoint_ne_zero hr n)]
  dsimp only
  rw [norm_shellPoint hr n, fderiv_radius_shellAngular hr n, fderiv_radius_shellRadial hr n,
    angularLift_shellAngular α hr n, angularLift_shellAngular η hr n,
    angularCurvature_shellRadial α.exteriorDerivative hr n,
    angularCurvature_shellRadial η.exteriorDerivative hr n]
  ring

/-- The full angular curvature uses both actual differential slots of the radius sphere. -/
theorem pinchPuncturedPrimitive_curvature_angular (α η : AngularOneForm) {τ : ℝ → ℝ}
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (c : ℝ)
    {r : ℝ} (hr : 0 < r) (n : RoundLink) (u v : TangentSpace 𝓘₃ n) :
    let J := mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n
    extDeriv (pinchPuncturedPrimitive α η τ c s) (shellSphereParameter r n) ![J u, J v] =
      c * r ^ 2 * (α.exteriorDerivative n ![u, v] +
        τ (Real.log (r / s)) * η.exteriorDerivative n ![u, v]) := by
  dsimp only
  rw [pinchPuncturedPrimitive_curvature α η hτ hs c (shellPoint_ne_zero hr n)]
  dsimp only
  rw [norm_shellPoint hr n, fderiv_radius_shellAngular hr n, fderiv_radius_shellAngular hr n,
    angularCurvature_shellAngular α.exteriorDerivative hr n,
    angularCurvature_shellAngular η.exteriorDerivative hr n]
  ring

private theorem eulerLift_weighted (F : PoleTwoForm) {x : PoleModel} (hx : x ≠ 0) :
    ‖x‖ ^ 2 • cartesianInnerLift (pinchEulerTrace F) x = constantEulerPrimitive F x := by
  let d := cartesianDirection x
  let V := (Subtype.val : RoundLink → PoleModel) ∘ cartesianDirection
  have hV : ContMDiffAt 𝓘₄ 𝓘₄ ∞ V x :=
    contMDiff_coe_sphere.contMDiffAt.comp x (direction_smoothAt hx)
  have hval : ContMDiff 𝓘₃ 𝓘₄ ∞ (Subtype.val : RoundLink → PoleModel) :=
    contMDiff_coe_sphere
  have hchain := mfderiv_comp x (hval.mdifferentiableAt (by simp) (x := d))
    ((direction_smoothAt hx).mdifferentiableAt (by simp))
  rw [mfderiv_eq_fderiv] at hchain
  change fderiv ℝ V x = (mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) d).comp
    (mfderiv 𝓘₄ 𝓘₃ cartesianDirection x) at hchain
  have hr : ‖x‖ • d.val = x := polarCartesian_radialSection hx
  have hid : (fun y : PoleModel => (‖y‖ : ℝ) • V y) =ᶠ[𝓝 x] id := by
    filter_upwards [offZero_open.mem_nhds hx] with y hy
    exact polarCartesian_radialSection hy
  have hn : ContDiffAt ℝ ∞ (norm : PoleModel → ℝ) x := contDiffAt_norm ℝ hx
  have hd := hid.fderiv_eq (𝕜 := ℝ)
  rw [fderiv_fun_smul (hn.differentiableAt (by simp)) (hV.contDiffAt.differentiableAt (by simp)),
    fderiv_id, hchain] at hd
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = ![v 0] := by funext i; fin_cases i; rfl
  rw [hv]
  let w := v 0
  let A : TangentSpace 𝓘₃ d →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) d
  let L : PoleModel →L[ℝ] TangentSpace 𝓘₃ d := mfderiv 𝓘₄ 𝓘₃ cartesianDirection x
  have hdiff : w = ‖x‖ • A (L w) + fderiv ℝ (norm : PoleModel → ℝ) x w • d.val :=
    (DFunLike.congr_fun hd w).symm
  have hdF : F ![d.val, d.val] = 0 :=
    F.map_eq_zero_of_eq _ (i := 0) (j := 1) rfl (by decide)
  have hEuler (y z : PoleModel) : (constantEulerPrimitive F y) ![z] = (1 / 2 : ℝ) * F ![y, z] := by
    change ((1 / 2 : ℝ) • F.curryLeft y) ![z] = _
    rfl
  have happ : (cartesianInnerLift (pinchEulerTrace F) x) ![w] =
      (1 / 2 : ℝ) * F ![d.val, A (L w)] := by
    rw [cartesianInnerLift, coordinatePullback, compContinuousLinearMap_apply]
    change (pinchEulerTrace F d) (L ∘ ![w]) = _
    rw [pinchEulerTrace, DifferentialForm.pullback_apply, compContinuousLinearMap_apply,
      mfderiv_shellSphereParameter]
    change constantEulerPrimitive F ((1 : ℝ) • d.val) (((1 : ℝ) • A) ∘ L ∘ ![w]) = _
    rw [one_smul, one_smul, show A ∘ L ∘ ![w] = ![A (L w)] by funext i; fin_cases i; rfl]
    exact hEuler _ _
  change (‖x‖ ^ 2 • cartesianInnerLift (pinchEulerTrace F) x) ![w] =
    (constantEulerPrimitive F x) ![w]
  rw [ContinuousAlternatingMap.smul_apply, smul_eq_mul, happ, hEuler x w]
  have hF : F ![x, w] = ‖x‖ ^ 2 * F ![d.val, A (L w)] := by
    calc
      F ![x, w] = F ![‖x‖ • d.val, ‖x‖ • A (L w) + (fderiv ℝ (norm : PoleModel → ℝ) x w) • d.val] :=
        congrArg₂ (fun a b => F ![a, b]) hr.symm hdiff
      _ = ‖x‖ ^ 2 * F ![d.val, A (L w)] := by
        change F.curryLeft (‖x‖ • d.val)
          ![‖x‖ • A (L w) + (fderiv ℝ (norm : PoleModel → ℝ) x w) • d.val] = _
        rw [map_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul]
        let P := (F.curryLeft d.val).curryLeft
        have happly (u : PoleModel) :
            P u (0 : Fin 0 → PoleModel) = F ![d.val, u] := by
          simp only [P, curryLeft_apply_apply]
          apply congrArg F
          funext i
          fin_cases i <;> rfl
        change ‖x‖ * F ![d.val, ‖x‖ • A (L w) + (fderiv ℝ (norm : PoleModel → ℝ) x w) • d.val] = _
        rw [← happly, map_add, ContinuousAlternatingMap.add_apply, map_smul, map_smul]
        simp only [ContinuousAlternatingMap.smul_apply, smul_eq_mul, happly, hdF, mul_zero, add_zero]
        ring
  rw [hF]
  ring

private def eulerCoefficients (F : PoleTwoForm) (x : PoleModel) : OneForm :=
  constantEulerPrimitive F x

/-- Globally defined cap coefficients. The radial factor itself is zero at the origin. -/
def pinchRadialCapCoefficients (F : PoleTwoForm) (η : AngularOneForm) (τ : ℝ → ℝ)
    (c s : ℝ) (x : PoleModel) : OneForm :=
  c • eulerCoefficients F x +
    (c * ‖x‖ ^ 2 * τ (Real.log (‖x‖ / s))) • cartesianInnerLift η x

theorem pinchRadialCapCoefficients_eq_punctured (F : PoleTwoForm) (η : AngularOneForm)
    (τ : ℝ → ℝ) (c s : ℝ) {x : PoleModel} (hx : x ≠ 0) :
    pinchRadialCapCoefficients F η τ c s x = pinchPuncturedPrimitive (pinchEulerTrace F) η τ c s x := by
  rw [pinchRadialCapCoefficients, pinchPuncturedPrimitive, show eulerCoefficients F x = _ from (eulerLift_weighted F hx).symm, smul_smul]

theorem pinchRadialCapCoefficients_center (F : PoleTwoForm) (η : AngularOneForm)
    (τ : ℝ → ℝ) (hinner : ∀ t ≤ -5, τ t = 0) (c : ℝ) {s : ℝ} (hs : 0 < s)
    {x : PoleModel} (hx : ‖x‖ < s * Real.exp (-5)) :
    pinchRadialCapCoefficients F η τ c s x =
      c • (show OneForm from constantEulerPrimitive F x) := by
  change _ = c • eulerCoefficients F x
  rw [pinchRadialCapCoefficients]
  by_cases hzero : x = 0
  · simp [hzero]
  have ht : Real.log (‖x‖ / s) ≤ -5 :=
    (Real.log_le_iff_le_exp (div_pos (norm_pos_iff.mpr hzero) hs)).mpr
      ((div_le_iff₀ hs).mpr (by simpa only [mul_comm] using hx.le))
  rw [hinner _ ht, mul_zero, zero_smul, add_zero]

private theorem eulerCoefficients_smooth (F : PoleTwoForm) :
    ContDiff ℝ ∞ (eulerCoefficients F) := by
  change ContDiff ℝ ∞ ((1 / 2 : ℝ) • F.curryLeft)
  exact ((1 / 2 : ℝ) • F.curryLeft).contDiff

/-- The inner plateau gives smooth Cartesian coefficients across the origin. -/
theorem pinchRadialCapCoefficients_smooth (F : PoleTwoForm) (η : AngularOneForm) {τ : ℝ → ℝ}
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (hinner : ∀ t ≤ -5, τ t = 0)
    (c : ℝ) : ContDiff ℝ ∞ (pinchRadialCapCoefficients F η τ c s) := by
  rw [contDiff_iff_contDiffAt]
  intro x
  by_cases hx : x = 0
  · subst x
    have hnear : pinchRadialCapCoefficients F η τ c s =ᶠ[𝓝 (0 : PoleModel)]
        fun y => c • eulerCoefficients F y := by
      filter_upwards [ball_mem_nhds (0 : PoleModel) (mul_pos hs (Real.exp_pos (-5)))] with y hy
      exact pinchRadialCapCoefficients_center F η τ hinner c hs (mem_ball_zero_iff.mp hy)
    exact ((eulerCoefficients_smooth F).const_smul c).contDiffAt.congr_of_eventuallyEq hnear
  · have hnear : pinchRadialCapCoefficients F η τ c s =ᶠ[𝓝 x]
        pinchPuncturedPrimitive (pinchEulerTrace F) η τ c s := by
      filter_upwards [offZero_open.mem_nhds hx] with y hy
      exact pinchRadialCapCoefficients_eq_punctured F η τ c s hy
    exact ((pinchPuncturedPrimitive_smooth (pinchEulerTrace F) η hτ hs c).contDiffAt
      (offZero_open.mem_nhds hx)).congr_of_eventuallyEq hnear

/-- The smooth Cartesian cap associated with a constant curvature and an angular perturbation. -/
def pinchRadialCap (F : PoleTwoForm) (η : AngularOneForm) (τ : ℝ → ℝ)
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (hinner : ∀ t ≤ -5, τ t = 0)
    (c : ℝ) : DifferentialForm 𝓘₄ PoleModel 1 :=
  compactHodgeEuclideanForm (pinchRadialCapCoefficients F η τ c s)
    (pinchRadialCapCoefficients_smooth F η hτ hs hinner c)

theorem pinchRadialCap_center (F : PoleTwoForm) (η : AngularOneForm)
    (τ : ℝ → ℝ) (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s)
    (hinner : ∀ t ≤ -5, τ t = 0) (c : ℝ) {x : PoleModel} (hx : ‖x‖ < s * Real.exp (-5)) :
    pinchRadialCap F η τ hτ hs hinner c x = c • constantEulerPrimitive F x :=
  pinchRadialCapCoefficients_center F η τ hinner c hs hx

/-- The primitive pulls back to the final angular primitive on the entire cut. -/
theorem pinchRadialCap_primitive_trace (F : PoleTwoForm) (η : AngularOneForm)
    (τ : ℝ → ℝ) (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s)
    (hinner : ∀ t ≤ -5, τ t = 0) (houter : τ 0 = 1) (c : ℝ) :
    (pinchRadialCap F η τ hτ hs hinner c).pullback
      (shellSphereParameter s) (shellSphereParameter_smooth s) =
        (c * s ^ 2) • (pinchEulerTrace F + η) := by
  apply ContMDiffSection.ext
  intro n
  rw [DifferentialForm.pullback_apply]
  change (pinchRadialCapCoefficients F η τ c s (shellSphereParameter s n)).compContinuousLinearMap
    (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) = _
  rw [pinchRadialCapCoefficients_eq_punctured F η τ c s (shellPoint_ne_zero hs n)]
  exact pinchPuncturedPrimitive_outer_trace (pinchEulerTrace F) η τ houter hs c n

theorem pinchRadialCap_curvature_coefficients (F : PoleTwoForm) (η : AngularOneForm) (τ : ℝ → ℝ)
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (hinner : ∀ t ≤ -5, τ t = 0)
    (c : ℝ) (x : PoleModel) :
    (pinchRadialCap F η τ hτ hs hinner c).exteriorDerivative x =
      extDeriv (pinchRadialCapCoefficients F η τ c s) x :=
  compactHodgeEuclideanForm_exteriorDerivative _ _ x

theorem pinchRadialCap_curvature_eq_punctured (F : PoleTwoForm) (η : AngularOneForm) (τ : ℝ → ℝ)
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (hinner : ∀ t ≤ -5, τ t = 0)
    (c : ℝ) {x : PoleModel} (hx : x ≠ 0) :
    (pinchRadialCap F η τ hτ hs hinner c).exteriorDerivative x =
      extDeriv (pinchPuncturedPrimitive (pinchEulerTrace F) η τ c s) x := by
  rw [pinchRadialCap_curvature_coefficients]
  apply Filter.EventuallyEq.extDeriv_eq
  filter_upwards [offZero_open.mem_nhds hx] with y hy
  exact pinchRadialCapCoefficients_eq_punctured F η τ c s hy

theorem pinchRadialCap_curvature_center (F : PoleTwoForm) (η : AngularOneForm) (τ : ℝ → ℝ)
    (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s) (hinner : ∀ t ≤ -5, τ t = 0)
    (c : ℝ) {x : PoleModel} (hx : ‖x‖ < s * Real.exp (-5)) :
    (pinchRadialCap F η τ hτ hs hinner c).exteriorDerivative x = c • F := by
  have hnear : pinchRadialCapCoefficients F η τ c s =ᶠ[𝓝 x]
      c • eulerCoefficients F := by
    filter_upwards [isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr hx)] with y hy
    exact pinchRadialCapCoefficients_center F η τ hinner c hs (mem_ball_zero_iff.mp hy)
  rw [pinchRadialCap_curvature_coefficients, hnear.extDeriv_eq, extDeriv_smul]
  congr 1
  exact (compactHodgeEuclideanForm_exteriorDerivative _ (eulerCoefficients_smooth F) x).symm.trans
    (constantEulerPrimitive_curvature F x)

theorem pinchRadialCap_curvature_mixed (F : PoleTwoForm) (η : AngularOneForm)
    (τ : ℝ → ℝ) (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s)
    (hinner : ∀ t ≤ -5, τ t = 0) (c : ℝ) {r : ℝ} (hr : 0 < r)
    (n : RoundLink) (v : TangentSpace 𝓘₃ n) :
    let t := Real.log (r / s)
    (pinchRadialCap F η τ hτ hs hinner c).exteriorDerivative (shellSphereParameter r n)
        ![n.val, mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n v] =
      c * r * (2 * pinchEulerTrace F n ![v] + (2 * τ t + deriv τ t) * η n ![v]) := by
  rw [pinchRadialCap_curvature_eq_punctured F η τ hτ hs hinner c (shellPoint_ne_zero hr n)]
  exact pinchPuncturedPrimitive_curvature_mixed (pinchEulerTrace F) η hτ hs c hr n v

theorem pinchRadialCap_curvature_angular (F : PoleTwoForm) (η : AngularOneForm)
    (τ : ℝ → ℝ) (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s)
    (hinner : ∀ t ≤ -5, τ t = 0) (c : ℝ) {r : ℝ} (hr : 0 < r)
    (n : RoundLink) (u v : TangentSpace 𝓘₃ n) :
    let J := mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n
    (pinchRadialCap F η τ hτ hs hinner c).exteriorDerivative (shellSphereParameter r n) ![J u, J v] =
      c * r ^ 2 * ((pinchEulerTrace F).exteriorDerivative n ![u, v] +
        τ (Real.log (r / s)) * η.exteriorDerivative n ![u, v]) := by
  rw [pinchRadialCap_curvature_eq_punctured F η τ hτ hs hinner c (shellPoint_ne_zero hr n)]
  exact pinchPuncturedPrimitive_curvature_angular (pinchEulerTrace F) η hτ hs c hr n u v

/-- Whole outer curvature pullback at the cut, including all angular slots. -/
theorem pinchRadialCap_curvature_trace (F : PoleTwoForm) (η : AngularOneForm)
    (τ : ℝ → ℝ) (hτ : ContDiff ℝ ∞ τ) {s : ℝ} (hs : 0 < s)
    (hinner : ∀ t ≤ -5, τ t = 0) (houter : τ 0 = 1) (c : ℝ) :
    (pinchRadialCap F η τ hτ hs hinner c).exteriorDerivative.pullback
      (shellSphereParameter s) (shellSphereParameter_smooth s) =
        (c * s ^ 2) • (shellSphereConstantTrace 1 F + η.exteriorDerivative) := by
  apply ContMDiffSection.ext
  intro n
  rw [DifferentialForm.pullback_apply]
  apply ContinuousAlternatingMap.ext
  intro v
  have hv : v = ![v 0, v 1] := by funext i; fin_cases i <;> rfl
  rw [hv]
  change _ =
    (c * s ^ 2) * (shellSphereConstantTrace 1 F n ![v 0, v 1] + η.exteriorDerivative n ![v 0, v 1])
  rw [compContinuousLinearMap_apply, show (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) ∘ ![v 0, v 1] =
    ![mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n (v 0), mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n (v 1)] by
      funext i
      fin_cases i <;> rfl]
  rw [pinchRadialCap_curvature_angular F η τ hτ hs hinner c hs,
    div_self hs.ne', Real.log_one, houter, one_mul, pinchEulerTrace_curvature]

end SmoothPoincare.QAF
