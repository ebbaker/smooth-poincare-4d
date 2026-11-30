import SmoothPoincare.MasterTwo.WeightedCylinderComparison
import SmoothPoincare.MasterTwo.WeightedMarkedFredholm
import Mathlib.Geometry.Manifold.Instances.Sphere

/-! # The angular pencil of the frozen marked gauge operator

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Actual serving model and effort unavailable. Input checkout `bcacf7a`.
The angular expression uses the same four signed rows as the real flat operator. -/

noncomputable section
open Bundle DifferentialGeometry Filter Matrix Set TopologicalSpace
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- The Cartesian symbol with its real entries embedded into the complex numbers. -/
def flatComplexSymbol (j : Fin 4) : Matrix (Fin 4) (Fin 4) ℂ :=
  (flatWeightedSymbol (Pi.single j 1)).map Complex.ofReal

/-- The complexification of the frozen Cartesian operator. All derivatives are real. -/
def flatComplexD0 (a : PoleModel → Fin 4 → ℂ) (x : PoleModel) : Fin 4 → ℂ :=
  ∑ j : Fin 4, (flatComplexSymbol j).mulVec
    (fderiv ℝ a x (EuclideanSpace.single j 1))

/-- The angular expression of the frozen cylinder, tested against exponent q.
At frequency λ the exponent is q = iλ. Only the tangent derivative of the
ambient extension enters the angular slot. -/
def flatAngularPencil (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ) (θ : PoleModel) : Fin 4 → ℂ :=
  ∑ j : Fin 4, (flatComplexSymbol j).mulVec
    (((endCylinderDirection θ (EuclideanSpace.single j 1)).1 : ℂ) • (q • ψ θ) +
      fderiv ℝ ψ θ (endCylinderDirection θ (EuclideanSpace.single j 1)).2)

/-- In the Cartesian single basis, the radial velocity is the j-th entry of θ
and the angular direction is the orthogonal projection of the basis vector. -/
theorem flatAngularPencil_apply (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ) (θ : PoleModel) :
    flatAngularPencil q ψ θ =
      ∑ j : Fin 4, (flatComplexSymbol j).mulVec
        (((θ j : ℝ) : ℂ) • (q • ψ θ) +
          fderiv ℝ ψ θ (EuclideanSpace.single j 1 - (θ j : ℝ) • θ)) := by
  simp [flatAngularPencil, endCylinderDirection, EuclideanSpace.inner_single_right]

/-- The separated lift in the original Cartesian variables. -/
def flatAngularLift (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ) (x : PoleModel) : Fin 4 → ℂ :=
  Complex.exp (q * (Real.log ‖x‖ : ℂ)) • ψ (‖x‖⁻¹ • x)

private theorem norm_unitDirection {x : PoleModel} (hx : x ≠ 0) :
    ‖‖x‖⁻¹ • x‖ = 1 := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity),
    inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]

private theorem contDiffAt_endCylinderChart {n : ℕ∞ω} (R : ℝ) {x : PoleModel}
    (hx : x ≠ 0) : ContDiffAt ℝ n (endCylinderChart R) x := by
  have hn : ContDiffAt ℝ n (fun y : PoleModel => ‖y‖) x := contDiffAt_norm ℝ hx
  exact (hn.log (norm_ne_zero_iff.mpr hx) |>.sub contDiffAt_const).prodMk
    ((hn.inv (norm_ne_zero_iff.mpr hx)).smul contDiffAt_id)

private def angularProduct (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ) (y : ℝ × PoleModel) :
    Fin 4 → ℂ := Complex.exp (q * (y.1 : ℂ)) • ψ y.2

private theorem angularProduct_contDiffAt {n : ℕ∞ω} (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ)
    (y : ℝ × PoleModel) (hψ : ContDiffAt ℝ n ψ y.2) :
    ContDiffAt ℝ n (angularProduct q ψ) y := by
  unfold angularProduct
  exact ((contDiffAt_const.mul
    (Complex.ofRealCLM.contDiff.contDiffAt.comp y contDiffAt_fst)).cexp).smul
    (hψ.comp y contDiffAt_snd)

private theorem flatAngularLift_eq_comp (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ) :
    flatAngularLift q ψ = angularProduct q ψ ∘ endCylinderChart 1 := by
  funext x
  simp [flatAngularLift, angularProduct, endCylinderChart]

theorem contDiffAt_flatAngularLift {n : ℕ∞ω} (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ)
    (hψ : ∀ θ, ‖θ‖ = 1 → ContDiffAt ℝ n ψ θ) {x : PoleModel} (hx : x ≠ 0) :
    ContDiffAt ℝ n (flatAngularLift q ψ) x := by
  rw [flatAngularLift_eq_comp]
  apply (angularProduct_contDiffAt q ψ (endCylinderChart 1 x) _).comp x
    (contDiffAt_endCylinderChart 1 hx)
  exact hψ _ (norm_unitDirection hx)

private theorem angularProduct_fderiv (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ)
    (y v : ℝ × PoleModel) (hψ : DifferentiableAt ℝ ψ y.2) :
    fderiv ℝ (angularProduct q ψ) y v = Complex.exp (q * (y.1 : ℂ)) •
      ((v.1 : ℂ) • (q • ψ y.2) + fderiv ℝ ψ y.2 v.2) := by
  have hlin := (Complex.ofRealCLM.hasFDerivAt (x := y.1)).comp y
    (hasFDerivAt_fst (𝕜 := ℝ) (p := y))
  have hexp := (Complex.hasStrictFDerivAt_exp_real (q * (y.1 : ℂ))).hasFDerivAt.comp y
    (hlin.const_mul q)
  have hψ' := hψ.hasFDerivAt.comp y (hasFDerivAt_snd (𝕜 := ℝ) (p := y))
  rw [show fderiv ℝ (angularProduct q ψ) y = _ from (hexp.smul hψ').fderiv]
  ext k
  simp only [_root_.add_apply, _root_.smul_apply,
    ContinuousLinearMap.comp_apply, ContinuousLinearMap.smulRight_apply,
    Function.comp_apply, Complex.ofRealCLM_apply, one_apply_eq_self, Pi.add_apply, Pi.smul_apply,
    smul_eq_mul]
  change Complex.exp (q * (y.1 : ℂ)) * fderiv ℝ ψ y.2 v.2 k +
    Complex.exp (q * (y.1 : ℂ)) * (q * (v.1 : ℂ)) * ψ y.2 k = _
  ring

/-- This is the separation identity for the actual complexified frozen operator.
The radial normalization is exactly the one of the marked Cartesian cylinder. -/
theorem flatComplexD0_flatAngularLift (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ)
    {x : PoleModel} (hx : x ≠ 0) (hψ : DifferentiableAt ℝ ψ (‖x‖⁻¹ • x)) :
    ‖x‖ • flatComplexD0 (flatAngularLift q ψ) x =
      Complex.exp (q * (Real.log ‖x‖ : ℂ)) • flatAngularPencil q ψ (‖x‖⁻¹ • x) := by
  let y := endCylinderChart 1 x
  have hd : DifferentiableAt ℝ (angularProduct q ψ) y := by
    have hq : DifferentiableAt ℝ (fun a : ℝ × PoleModel => Complex.exp (q * (a.1 : ℂ))) y :=
      ((Complex.ofRealCLM.differentiableAt.comp y differentiableAt_fst).const_mul q).cexp
    exact hq.smul (hψ.comp y differentiableAt_snd)
  rw [flatComplexD0, flatAngularPencil, Finset.smul_sum, Finset.smul_sum,
    flatAngularLift_eq_comp, fderiv_comp x hd
      ((contDiffAt_endCylinderChart (n := 1) 1 hx).differentiableAt one_ne_zero)]
  apply Finset.sum_congr rfl
  intro j _
  rw [← Matrix.mulVec_smul, ← map_smul, ContinuousLinearMap.comp_apply,
    endCylinderChart_scaledDerivative 1 x (EuclideanSpace.single j 1) hx,
    angularProduct_fderiv q ψ y _ hψ, Matrix.mulVec_smul]
  simp [y, endCylinderChart]

private def realComponent (τ : ℂ →L[ℝ] ℝ) : (Fin 4 → ℂ) →L[ℝ] (Fin 4 → ℝ) :=
  ContinuousLinearMap.pi (fun j => τ.comp (ContinuousLinearMap.proj j))

private theorem realComponent_apply (τ : ℂ →L[ℝ] ℝ) (a : Fin 4 → ℂ) (j : Fin 4) :
    realComponent τ a j = τ (a j) := rfl

/-- Both real components of the complex operator are obtained using the same
real signed principal rows. -/
theorem flatComplexD0_realComponent (τ : ℂ →L[ℝ] ℝ) (a : PoleModel → Fin 4 → ℂ)
    {x : PoleModel} (ha : DifferentiableAt ℝ a x) :
    (fun j => τ (flatComplexD0 a x j)) = flatWeightedD0 (fun z j => τ (a z j)) x := by
  have hd : fderiv ℝ (fun z j => τ (a z j)) x =
      (realComponent τ).comp (fderiv ℝ a x) :=
    ((realComponent τ).hasFDerivAt.comp x ha.hasFDerivAt).fderiv
  ext i
  rw [flatComplexD0, flatWeightedD0, hd]
  simp only [Finset.sum_apply, Matrix.mulVec, dotProduct, map_sum, flatComplexSymbol,
    Matrix.map_apply, ContinuousLinearMap.comp_apply, realComponent_apply]
  simp only [← Complex.real_smul, map_smul, smul_eq_mul]

private theorem unitDirection_smul {t : ℝ} (ht : 0 < t) {x : PoleModel} (hx : x ≠ 0) :
    ‖t • x‖⁻¹ • (t • x) = ‖x‖⁻¹ • x := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos ht, smul_smul]
  congr 1
  field_simp [ht.ne', norm_ne_zero_iff.mpr hx]

private theorem exp_log_eq_cpow (q : ℂ) {t : ℝ} (ht : 0 < t) :
    Complex.exp (q * (Real.log t : ℂ)) = (t : ℂ) ^ q := by
  rw [Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr ht.ne'),
    Complex.ofReal_log ht.le, mul_comm]

theorem flatAngularLift_homogeneous (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ) (j : Fin 4) :
    FlatScalarHomogeneous q (fun x => flatAngularLift q ψ x j) := by
  intro x hx t ht
  simp only [flatAngularLift, unitDirection_smul ht hx, Pi.smul_apply, smul_eq_mul]
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos ht,
    Real.log_mul ht.ne' (norm_ne_zero_iff.mpr hx), Complex.ofReal_add, mul_add,
    Complex.exp_add, exp_log_eq_cpow q ht, mul_assoc]

@[simp] theorem flatAngularLift_unit (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ)
    {θ : PoleModel} (hθ : ‖θ‖ = 1) : flatAngularLift q ψ θ = ψ θ := by
  simp [flatAngularLift, hθ]

private theorem ne_zero_of_unit {θ : PoleModel} (hθ : ‖θ‖ = 1) : θ ≠ 0 :=
  norm_ne_zero_iff.mp (hθ ▸ one_ne_zero)

private theorem flatComplexD0_congr {a b : PoleModel → Fin 4 → ℂ} {x : PoleModel}
    (h : a =ᶠ[𝓝 x] b) : flatComplexD0 a x = flatComplexD0 b x := by
  rw [flatComplexD0, flatComplexD0, h.fderiv_eq]

/-- The angular expression is independent of how the sphere profile is extended. -/
theorem flatAngularPencil_congr (q : ℂ) {ψ χ : PoleModel → Fin 4 → ℂ}
    (hEq : ∀ θ, ‖θ‖ = 1 → ψ θ = χ θ) {θ : PoleModel} (hθ : ‖θ‖ = 1)
    (hψ : DifferentiableAt ℝ ψ θ) (hχ : DifferentiableAt ℝ χ θ) :
    flatAngularPencil q ψ θ = flatAngularPencil q χ θ := by
  have hlift : flatAngularLift q ψ =ᶠ[𝓝 θ] flatAngularLift q χ := by
    filter_upwards [eventually_ne_nhds (ne_zero_of_unit hθ)] with x hx
    exact congrArg (_ • ·) (hEq _ (norm_unitDirection hx))
  have hψ' : DifferentiableAt ℝ ψ (‖θ‖⁻¹ • θ) := by simpa [hθ] using hψ
  have hχ' : DifferentiableAt ℝ χ (‖θ‖⁻¹ • θ) := by simpa [hθ] using hχ
  calc
    flatAngularPencil q ψ θ = flatComplexD0 (flatAngularLift q ψ) θ := by
      simpa [hθ] using (flatComplexD0_flatAngularLift q ψ (ne_zero_of_unit hθ) hψ').symm
    _ = flatComplexD0 (flatAngularLift q χ) θ := flatComplexD0_congr hlift
    _ = flatAngularPencil q χ θ := by
      simpa [hθ] using flatComplexD0_flatAngularLift q χ (ne_zero_of_unit hθ) hχ'

/-- Nonzero angular profiles in the kernel, with a Cartesian extension of the given regularity. -/
def HasFlatAngularMode (n : ℕ∞ω) (q : ℂ) : Prop :=
  ∃ ψ : PoleModel → Fin 4 → ℂ,
    (∀ θ, ‖θ‖ = 1 → ContDiffAt ℝ n ψ θ) ∧
    (∀ θ, ‖θ‖ = 1 → flatAngularPencil q ψ θ = 0) ∧
    ∃ θ, ‖θ‖ = 1 ∧ ψ θ ≠ 0

theorem hasFlatGaugeMode_of_angularMode {n : ℕ∞ω} (hn : 2 ≤ n) {q : ℂ}
    (hmode : HasFlatAngularMode n q) : HasFlatGaugeMode q := by
  obtain ⟨ψ, hψ, hP, θ, hθ, hne⟩ := hmode
  let a := flatAngularLift q ψ
  have ha (x : PoleModel) (hx : x ≠ 0) : ContDiffAt ℝ 2 a x :=
    (contDiffAt_flatAngularLift q ψ hψ hx).of_le hn
  have hD (x : PoleModel) (hx : x ≠ 0) : flatComplexD0 a x = 0 := by
    have hψ' := (hψ (‖x‖⁻¹ • x) (norm_unitDirection hx)).differentiableAt
      (ne_of_gt (lt_of_lt_of_le (by norm_num : (0 : ℕ∞ω) < 2) hn))
    have h := flatComplexD0_flatAngularLift q ψ hx hψ'
    rw [hP _ (norm_unitDirection hx), smul_zero] at h
    exact (smul_eq_zero.mp h).resolve_left (norm_ne_zero_iff.mpr hx)
  refine ⟨a, flatAngularLift_homogeneous q ψ, ?_, ?_, ?_, ?_, θ, ne_zero_of_unit hθ, ?_⟩
  · intro x hx
    exact (realComponent Complex.reCLM).contDiff.contDiffAt.comp x (ha x hx)
  · intro x hx
    exact (realComponent Complex.imCLM).contDiff.contDiffAt.comp x (ha x hx)
  · intro x hx
    change flatWeightedD0 (fun z j => Complex.reCLM (a z j)) x = 0
    rw [← flatComplexD0_realComponent Complex.reCLM a ((ha x hx).differentiableAt (by norm_num)),
      hD x hx]
    funext j
    exact map_zero _
  · intro x hx
    change flatWeightedD0 (fun z j => Complex.imCLM (a z j)) x = 0
    rw [← flatComplexD0_realComponent Complex.imCLM a ((ha x hx).differentiableAt (by norm_num)),
      hD x hx]
    funext j
    exact map_zero _
  · simpa only [a, flatAngularLift_unit q ψ hθ] using hne

private theorem flatAngularLift_of_homogeneous {a : PoleModel → Fin 4 → ℂ} {q : ℂ}
    (hom : ∀ j, FlatScalarHomogeneous q (fun x => a x j)) {x : PoleModel} (hx : x ≠ 0) :
    flatAngularLift q a x = a x := by
  have hr := norm_pos_iff.mpr hx
  have hscale : ‖x‖ • (‖x‖⁻¹ • x) = x := by
    rw [smul_smul, mul_inv_cancel₀ hr.ne', one_smul]
  ext j
  have h := hom j (‖x‖⁻¹ • x) (ne_zero_of_unit (norm_unitDirection hx)) ‖x‖ hr
  rw [hscale] at h
  simpa only [flatAngularLift, Pi.smul_apply, smul_eq_mul, exp_log_eq_cpow q hr] using h.symm

/-- Restricting a homogeneous mode to the sphere gives a kernel profile at its
supplied C² regularity. -/
theorem hasFlatAngularMode_of_gaugeMode {q : ℂ} (h : HasFlatGaugeMode q) :
    HasFlatAngularMode 2 q := by
  obtain ⟨a, hhom, hR, hI, hDr, hDi, x, hx, hne⟩ := h
  have ha (y : PoleModel) (hy : y ≠ 0) : ContDiffAt ℝ 2 a y := by
    apply contDiffAt_pi.mpr
    intro j
    have hr := contDiffAt_pi.mp (hR y hy) j
    have hi := contDiffAt_pi.mp (hI y hy) j
    have hp := Complex.equivRealProdCLM.symm.contDiff.contDiffAt.comp y (hr.prodMk hi)
    change ContDiffAt ℝ 2 (fun z => Complex.equivRealProdCLM.symm ((a z j).re, (a z j).im)) y at hp
    simpa only [Complex.equivRealProdCLM_symm_apply, Complex.re_add_im] using hp
  have hD (y : PoleModel) (hy : y ≠ 0) : flatComplexD0 a y = 0 := by
    have hdiff := (ha y hy).differentiableAt (by norm_num)
    have hre := (flatComplexD0_realComponent Complex.reCLM a hdiff).trans (hDr y hy)
    have him := (flatComplexD0_realComponent Complex.imCLM a hdiff).trans (hDi y hy)
    funext j
    exact Complex.ext (congrFun hre j) (congrFun him j)
  refine ⟨a, fun θ hθ => ha θ (ne_zero_of_unit hθ), ?_, ‖x‖⁻¹ • x, norm_unitDirection hx, ?_⟩
  · intro θ hθ
    have hθ₀ := ne_zero_of_unit hθ
    have heq : flatAngularLift q a =ᶠ[𝓝 θ] a :=
      (eventually_ne_nhds hθ₀).mono fun y hy => flatAngularLift_of_homogeneous hhom hy
    have hdiff := (ha (‖θ‖⁻¹ • θ) (ne_zero_of_unit (norm_unitDirection hθ₀))).differentiableAt
      (by norm_num)
    have hid := flatComplexD0_flatAngularLift q a hθ₀ hdiff
    rw [flatComplexD0_congr heq, hD θ hθ₀, smul_zero] at hid
    simpa [hθ] using hid.symm
  · intro hz
    apply hne
    rw [← flatAngularLift_of_homogeneous hhom hx, flatAngularLift, hz, smul_zero]

theorem hasFlatAngularMode_two_iff (q : ℂ) : HasFlatAngularMode 2 q ↔ HasFlatGaugeMode q :=
  ⟨hasFlatGaugeMode_of_angularMode le_rfl, hasFlatAngularMode_of_gaugeMode⟩

/-- The intrinsic unit three-sphere in the original Cartesian model. -/
abbrev PoleAngularSphere : Type := Metric.sphere (0 : PoleModel) 1

private theorem norm_poleAngularSphere (θ : PoleAngularSphere) : ‖(θ : PoleModel)‖ = 1 := by
  rw [← dist_zero_right]
  exact θ.2

private local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) :=
  ⟨by simp [PoleModel]⟩

private def angularPuncturedOpen : Opens PoleModel :=
  ⟨{0}ᶜ, isOpen_compl_singleton⟩

private def angularSphereDirection (x : PoleModel) (hx : x ≠ 0) : PoleAngularSphere :=
  ⟨‖x‖⁻¹ • x, by simpa [Metric.mem_sphere, dist_zero_right] using norm_unitDirection hx⟩

/-- The canonical degree-zero extension of an intrinsic sphere profile. -/
def intrinsicAngularExtension (ψ : PoleAngularSphere → Fin 4 → ℂ) (x : PoleModel) :
    Fin 4 → ℂ :=
  if hx : x ≠ 0 then ψ (angularSphereDirection x hx) else 0

@[simp] theorem intrinsicAngularExtension_unit (ψ : PoleAngularSphere → Fin 4 → ℂ)
    (θ : PoleAngularSphere) : intrinsicAngularExtension ψ (θ : PoleModel) = ψ θ := by
  have hθ := norm_poleAngularSphere θ
  rw [intrinsicAngularExtension, dite_eq_left (ne_zero_of_unit hθ)]
  congr 1
  apply Subtype.ext
  change ‖(θ : PoleModel)‖⁻¹ • (θ : PoleModel) = (θ : PoleModel)
  simp [hθ]

theorem intrinsicAngularExtension_smul (ψ : PoleAngularSphere → Fin 4 → ℂ)
    {t : ℝ} (ht : 0 < t) {x : PoleModel} (hx : x ≠ 0) :
    intrinsicAngularExtension ψ (t • x) = intrinsicAngularExtension ψ x := by
  rw [intrinsicAngularExtension, intrinsicAngularExtension, dite_eq_left (smul_ne_zero ht.ne' hx),
    dite_eq_left hx]
  exact congrArg ψ (Subtype.ext (unitDirection_smul ht hx))

theorem contDiffAt_intrinsicAngularExtension {n : ℕ∞ω}
    (ψ : PoleAngularSphere → Fin 4 → ℂ) (hψ : ContMDiff (𝓡 3) 𝓘(ℝ, Fin 4 → ℂ) n ψ)
    {x : PoleModel} (hx : x ≠ 0) : ContDiffAt ℝ n (intrinsicAngularExtension ψ) x := by
  have ha : ContMDiff 𝓘(ℝ, PoleModel) 𝓘(ℝ, PoleModel) n
      (fun y : angularPuncturedOpen => ‖(y : PoleModel)‖⁻¹ • (y : PoleModel)) := by
    intro y
    have hs : ContDiffAt ℝ n (fun z : PoleModel => ‖z‖⁻¹ • z) (y : PoleModel) :=
      (contDiffAt_endCylinderChart (n := n) 1 y.2).snd
    exact (contMDiffAt_subtype_iff (f := fun z : PoleModel => ‖z‖⁻¹ • z) (x := y)).mpr
      hs.contMDiffAt
  have hdir : ContMDiff 𝓘(ℝ, PoleModel) (𝓡 3) n
      (fun y : angularPuncturedOpen => angularSphereDirection y y.2) :=
    ha.codRestrict_sphere (fun y => (angularSphereDirection y y.2).2)
  let z : angularPuncturedOpen := ⟨x, hx⟩
  have he : (fun y : angularPuncturedOpen => intrinsicAngularExtension ψ y) =
      ψ ∘ (fun y : angularPuncturedOpen => angularSphereDirection y y.2) := by
    funext y
    simp only [intrinsicAngularExtension, dite_eq_left (show (y : PoleModel) ≠ 0 from y.2),
      Function.comp_apply]
  rw [← contMDiffAt_iff_contDiffAt, ← contMDiffAt_subtype_iff (x := z), he]
  exact (hψ.comp hdir) z

/-- The same pencil on an intrinsic sphere profile, using the canonical extension. -/
def intrinsicFlatAngularPencil (q : ℂ) (ψ : PoleAngularSphere → Fin 4 → ℂ)
    (θ : PoleAngularSphere) : Fin 4 → ℂ :=
  flatAngularPencil q (intrinsicAngularExtension ψ) θ

/-- Every intrinsic smooth mode is represented by its degree-zero extension, and
every ambient mode depends only on its intrinsic restriction. -/
theorem hasFlatAngularMode_iff_intrinsic {n : ℕ∞ω} (hn : n ≠ 0) (q : ℂ) :
    HasFlatAngularMode n q ↔ ∃ ψ : PoleAngularSphere → Fin 4 → ℂ,
      ContMDiff (𝓡 3) 𝓘(ℝ, Fin 4 → ℂ) n ψ ∧
      (∀ θ, intrinsicFlatAngularPencil q ψ θ = 0) ∧ ∃ θ, ψ θ ≠ 0 := by
  constructor
  · rintro ⟨a, ha, hA, θ, hθ, hne⟩
    let ψ : PoleAngularSphere → Fin 4 → ℂ := fun z => a z
    have hunit := norm_poleAngularSphere
    have hψ : ContMDiff (𝓡 3) 𝓘(ℝ, Fin 4 → ℂ) n ψ := by
      intro z
      exact (ha z (hunit z)).contMDiffAt.comp z (contMDiff_coe_sphere z)
    let z : PoleAngularSphere := ⟨θ, by simpa [Metric.mem_sphere, dist_zero_right] using hθ⟩
    refine ⟨ψ, hψ, ?_, z, hne⟩
    intro w
    have he (v : PoleModel) (hv : ‖v‖ = 1) : intrinsicAngularExtension ψ v = a v := by
      let u : PoleAngularSphere := ⟨v, by simpa [Metric.mem_sphere, dist_zero_right] using hv⟩
      exact intrinsicAngularExtension_unit ψ u
    exact (flatAngularPencil_congr q he (hunit w)
      ((contDiffAt_intrinsicAngularExtension ψ hψ (ne_zero_of_unit (hunit w))).differentiableAt hn)
      ((ha w (hunit w)).differentiableAt hn)).trans (hA w (hunit w))
  · rintro ⟨ψ, hψ, hP, θ, hne⟩
    have hθ := norm_poleAngularSphere θ
    refine ⟨intrinsicAngularExtension ψ, fun w hw =>
      contDiffAt_intrinsicAngularExtension ψ hψ (ne_zero_of_unit hw), ?_,
      θ, hθ, by simpa only [intrinsicAngularExtension_unit ψ θ] using hne⟩
    intro v hv
    let w : PoleAngularSphere := ⟨v, by simpa [Metric.mem_sphere, dist_zero_right] using hv⟩
    exact hP w

/-- The exceptional Euclidean weights of the smooth frozen angular pencil.
The frequency convention is exp(iλz), hence the weight is −Im λ. -/
def flatAngularExceptionalWeights : Set ℝ :=
  {t | ∃ freq : ℂ, t = -freq.im ∧ HasFlatAngularMode ∞ (Complex.I * freq)}

theorem mem_flatAngularExceptionalWeights_iff_intrinsic (t : ℝ) :
    t ∈ flatAngularExceptionalWeights ↔ ∃ freq : ℂ, t = -freq.im ∧
      ∃ ψ : PoleAngularSphere → Fin 4 → ℂ,
        ContMDiff (𝓡 3) 𝓘(ℝ, Fin 4 → ℂ) ∞ ψ ∧
        (∀ θ, intrinsicFlatAngularPencil (Complex.I * freq) ψ θ = 0) ∧ ∃ θ, ψ θ ≠ 0 := by
  change (∃ freq : ℂ, t = -freq.im ∧ HasFlatAngularMode ∞ (Complex.I * freq)) ↔ _
  simp only [hasFlatAngularMode_iff_intrinsic (by simp : (∞ : ℕ∞ω) ≠ 0)]

theorem flatAngularExceptionalWeights_mode {t : ℝ} (ht : t ∈ flatAngularExceptionalWeights) :
    ∃ freq : ℂ, t = -freq.im ∧ HasFlatGaugeMode (Complex.I * freq) := by
  obtain ⟨freq, rfl, h⟩ := ht
  exact ⟨freq, rfl, hasFlatGaugeMode_of_angularMode (by norm_num) h⟩

theorem not_mem_flatAngularExceptionalWeights {t : ℝ} (hl : -3 < t) (hr : t < 0) :
    t ∉ flatAngularExceptionalWeights := by
  intro ht
  obtain ⟨freq, rfl, h⟩ := flatAngularExceptionalWeights_mode ht
  exact noFlatGaugeMode (by simpa [Complex.mul_re] using hl) (by simpa [Complex.mul_re] using hr) h

end SmoothPoincare.MasterTwo
