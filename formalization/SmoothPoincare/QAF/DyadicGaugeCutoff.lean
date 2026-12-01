import SmoothPoincare.QAF.DyadicGauge
import SmoothPoincare.QAF.DyadicCutoff
import SmoothPoincare.QAF.DyadicPerturbation

/-! # Smooth positive cutoff on the actual open dyadic annulus

Prepared for Edward B. Baker III on 1 December 2026 with OpenAI Codex
assistance. QAF-F10-E02, input `a87852fc`, routed to `gpt-6.2-sol`/ultra.
The shell uses the positive ordinary chart and the chosen exterior primitive.
-/

noncomputable section

open Bundle ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set
  SmoothPoincare.MasterTwo TopologicalSpace
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
set_option backward.isDefEq.respectTransparency false

private def radialCutoffMap {s : ℝ} (hs : 0 < s) : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯ :=
  ⟨fun x => dyadicCutoff hs ‖x.val‖, by
    intro x
    apply (contMDiffAt_subtype_iff (U := dyadicOpen s) (x := x)
      (f := fun z : PoleModel => dyadicCutoff hs ‖z‖)).mpr
    have hx : x.val ≠ 0 := norm_pos_iff.mp (hs.trans x.property.1)
    exact ((dyadicCutoff_contDiff hs).contDiffAt.comp x.val
      (contDiffAt_norm ℝ hx)).contMDiffAt⟩

private theorem derivative_ofFunctionMap_shell_apply {s : ℝ}
    (f : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯) (x : dyadicOpen s) (v : Fin 1 → PoleModel) :
    (DifferentialForm.ofFunctionMap f).exteriorDerivative x v =
      mfderiv 𝓘₄ 𝓘(ℝ, ℝ) f x (v 0) := by
  have hv : v = fun _ : Fin 1 => v 0 := funext fun i => congrArg v (Fin.eq_zero i)
  conv_lhs => rw [hv]
  exact DifferentialForm.exteriorDerivative_ofFunction_apply f f.contMDiff x (v 0)

private theorem radialCutoffDifferential_norm_le {s : ℝ} (hs : 0 < s) (x : dyadicOpen s) :
    ‖(DifferentialForm.ofFunctionMap (radialCutoffMap hs)).exteriorDerivative x‖ ≤ 2 / s := by
  let φ := radialCutoffMap hs
  have hbound : ‖mfderiv 𝓘₄ 𝓘(ℝ, ℝ) φ x‖ ≤ 2 / s := by
    let g (z : PoleModel) := dyadicCutoff hs ‖z‖
    change ‖mfderiv 𝓘₄ 𝓘(ℝ, ℝ) (fun z : dyadicOpen s => g z.val) x‖ ≤ 2 / s
    rw [DifferentialGeometry.mfderiv_restrict_open g (dyadicOpen s) x, mfderiv_eq_fderiv]
    have hx : x.val ≠ 0 := norm_pos_iff.mp (hs.trans x.property.1)
    have hnorm := (contDiffAt_norm (𝕜 := ℝ) (n := ∞) hx).differentiableAt (by simp)
    have hφ := ((dyadicCutoff_contDiff hs).differentiable (by simp) ‖x.val‖).hasDerivAt
    have hcomp := (hφ.comp_hasFDerivAt x.val hnorm.hasFDerivAt).fderiv
    change ‖fderiv ℝ g x.val‖ ≤ 2 / s
    rw [show fderiv ℝ g x.val = deriv (dyadicCutoff hs) ‖x.val‖ •
      fderiv ℝ (norm : PoleModel → ℝ) x.val from hcomp, norm_smul, Real.norm_eq_abs]
    have hN : ‖fderiv ℝ (norm : PoleModel → ℝ) x.val‖ ≤ 1 :=
      (norm_fderiv_norm hnorm).le
    exact (mul_le_of_le_one_right (abs_nonneg _) hN).trans (dyadicCutoff_abs_deriv_le hs _)
  let L := ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  have heq : (DifferentialForm.ofFunctionMap φ).exteriorDerivative x =
      L (mfderiv 𝓘₄ 𝓘(ℝ, ℝ) φ x) := by
    apply ContinuousAlternatingMap.ext
    intro v
    exact derivative_ofFunctionMap_shell_apply φ x v
  change ‖(DifferentialForm.ofFunctionMap φ).exteriorDerivative x‖ ≤ _
  rw [heq, L.norm_map]
  exact hbound

private theorem scalar_wedge_apply {s : ℝ} {k : ℕ}
    (φ : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯) (a : DifferentialForm 𝓘₄ (dyadicOpen s) k)
    (x : dyadicOpen s) (hk : 0 + k = k := Nat.zero_add k) :
    DifferentialForm.reindex (finCongr hk) (DifferentialForm.wedge (DifferentialForm.ofFunctionMap φ) a) x =
      φ x • a x := by
  classical
  let σ₀ : Equiv.Perm (Fin 0 ⊕ Fin k) := 1
  let e₀ : Equiv.Perm.ModSumCongr (Fin 0) (Fin k) := Quotient.mk'' σ₀
  have he₀ : ∀ e : Equiv.Perm.ModSumCongr (Fin 0) (Fin k), e = e₀ := by
    intro e
    refine Quotient.inductionOn' e fun σ => ?_
    apply Quotient.sound'
    rw [QuotientGroup.leftRel_apply]
    exact Equiv.Perm.mem_sumCongrHom_range_of_perm_mapsTo_inl
      (fun _ ⟨i, _⟩ => Fin.elim0 i)
  apply ContinuousAlternatingMap.ext
  intro v
  change wedgeProduct (DifferentialForm.ofFunctionMap φ x) (a x)
    (ContinuousLinearMap.mul ℝ ℝ) (v ∘ finCongr hk) = (φ x • a x).toFun v
  rw [wedge_product_mul, uncurryFinAdd, ContinuousAlternatingMap.domDomCongr_apply,
    uncurrySum_apply, _root_.sum_apply, Finset.sum_eq_single e₀ (fun e _ h => (h (he₀ e)).elim) (by simp)]
  change uncurrySum.summand _ (Quotient.mk'' σ₀) ((v ∘ finCongr hk) ∘ finSumFinEquiv) = _
  rw [uncurrySum_summand_eval]
  have hv : (fun i : Fin k => ((v ∘ finCongr hk) ∘ finSumFinEquiv) (σ₀ (Sum.inr i))) = v := by
    funext i
    apply congrArg v
    apply Fin.ext
    exact Nat.zero_add _
  rw [hv]
  simp only [σ₀, map_one, one_smul]
  rfl

private theorem derivative_scalar_wedge {s : ℝ} (φ : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯)
    (a : DifferentialForm 𝓘₄ (dyadicOpen s) 1) :
    ((DifferentialForm.ofFunctionMap φ).wedge a).exteriorDerivative =
      (DifferentialForm.ofFunctionMap φ).exteriorDerivative.wedge a +
        (DifferentialForm.ofFunctionMap φ).wedge a.exteriorDerivative := by
  have h := DifferentialForm.exteriorDerivative_wedge (DifferentialForm.ofFunctionMap φ) a
  have hre : Fin.finAddFlipAssoc (m := 0) (p := 1) (n := 1) = Equiv.refl (Fin 2) := by
    ext i
    rfl
  rw [hre, DifferentialForm.reindex_refl] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 2)) _ = _ at h
  simpa only [DifferentialForm.reindex_refl, pow_zero, one_smul] using h

private theorem scalar_wedge_one_apply {s : ℝ} (φ : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯)
    (a : DifferentialForm 𝓘₄ (dyadicOpen s) 1) (x : dyadicOpen s) :
    (DifferentialForm.ofFunctionMap φ).wedge a x = φ x • a x := by
  have h := scalar_wedge_apply φ a x (rfl : 0 + 1 = 1)
  have hre : finCongr (rfl : 0 + 1 = 1) = Equiv.refl (Fin 1) := rfl
  rwa [hre, DifferentialForm.reindex_refl] at h

private theorem scalar_wedge_two_apply {s : ℝ} (φ : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯)
    (a : DifferentialForm 𝓘₄ (dyadicOpen s) 2) (x : dyadicOpen s) :
    (DifferentialForm.ofFunctionMap φ).wedge a x = φ x • a x := by
  have h := scalar_wedge_apply φ a x (rfl : 0 + 2 = 2)
  have hre : finCongr (rfl : 0 + 2 = 2) = Equiv.refl (Fin 2) := rfl
  rwa [hre, DifferentialForm.reindex_refl] at h

private theorem euler_shell_curvature {s : ℝ} (F₀ : PoleTwoForm) (x : dyadicOpen s) :
    (restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)).exteriorDerivative x = F₀ := by
  unfold restrictSmoothForm
  rw [← DifferentialForm.exteriorDerivative_pullback]
  change restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀).exteriorDerivative x = F₀
  rw [restrictSmoothForm_apply, constantEulerPrimitive_curvature]

private theorem differentialCongr_shell {s : ℝ} (f g : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯)
    (x : dyadicOpen s) (he : (f : dyadicOpen s → ℝ) =ᶠ[𝓝 x] (g : dyadicOpen s → ℝ)) :
    (DifferentialForm.ofFunctionMap f).exteriorDerivative x =
      (DifferentialForm.ofFunctionMap g).exteriorDerivative x := by
  apply ContinuousAlternatingMap.ext
  intro v
  rw [derivative_ofFunctionMap_shell_apply, derivative_ofFunctionMap_shell_apply,
    he.mfderiv_eq]
  rfl

private theorem differentialZero_shell {s : ℝ} (x : dyadicOpen s) :
    (DifferentialForm.ofFunctionMap (0 : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯)).exteriorDerivative x = 0 := by
  apply ContinuousAlternatingMap.ext
  intro v
  rw [derivative_ofFunctionMap_shell_apply]
  change mfderiv 𝓘₄ 𝓘(ℝ, ℝ) (fun _ : dyadicOpen s => (0 : ℝ)) x (v 0) = 0
  rw [mfderiv_const]
  rfl

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

/-- The shell exterior derivative in the inherited Cartesian fiber. -/
def dyadicFormCurvature {s : ℝ} (a : DifferentialForm 𝓘₄ (dyadicOpen s) 1)
    (x : dyadicOpen s) : PoleTwoForm :=
  a.exteriorDerivative x

/-- The corrected smooth primitive preserves the positive square and agrees
with the prescribed primitives on both open plateaus of the actual annulus. -/
theorem exists_dyadicCutoffPrimitive (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s)
    (hball : closedBall (0 : PoleModel) (2*s) ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (h₀ : 0 < orientedSquare F₀) {ε : ℝ}
    (hstrict : (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀)
    (hΩ : ∀ x : dyadicOpen s,
      ‖dyadicFormCurvature (C.dyadicExteriorPrimitive hs hball E) x - F₀‖ ≤ ε)
    (a : DifferentialForm 𝓘₄ (dyadicOpen s) 1)
    (hda : a.exteriorDerivative = (C.dyadicExteriorPrimitive hs hball E).exteriorDerivative -
      (restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)).exteriorDerivative)
    (ha : ∀ x : dyadicOpen s, ‖a x‖ ≤ Real.pi * s * ε) :
    ∃ G : DifferentialForm 𝓘₄ (dyadicOpen s) 1,
      (∀ x : dyadicOpen s, 0 < orientedSquare (G.exteriorDerivative x)) ∧
      (∀ x : dyadicOpen s, ‖x.val‖ < 9*s/8 → G x = constantEulerPrimitive F₀ x.val) ∧
      (∀ x : dyadicOpen s, 15*s/8 < ‖x.val‖ → G x = C.dyadicExteriorPrimitive hs hball E x) := by
  obtain ⟨f, hf⟩ := C.exists_dyadicGauge hs hball E F₀ a hda
  let L := restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)
  let φ := radialCutoffMap hs
  let g : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯ := ⟨fun x => φ x * f x, φ.contMDiff.mul f.contMDiff⟩
  let G := L + (DifferentialForm.ofFunctionMap φ).wedge a +
    (DifferentialForm.ofFunctionMap g).exteriorDerivative
  refine ⟨G, ?_, ?_, ?_⟩
  · intro x
    have hd : G.exteriorDerivative = L.exteriorDerivative +
        ((DifferentialForm.ofFunctionMap φ).exteriorDerivative.wedge a +
          (DifferentialForm.ofFunctionMap φ).wedge a.exteriorDerivative) := by
      dsimp only [G]
      rw [DifferentialForm.exteriorDerivative_add, DifferentialForm.exteriorDerivative_add,
        DifferentialForm.exteriorDerivative_sq, add_zero, derivative_scalar_wedge]
    have hda_x : (a.exteriorDerivative x : PoleTwoForm) =
        dyadicFormCurvature (C.dyadicExteriorPrimitive hs hball E) x - F₀ := by
      rw [hda]
      change dyadicFormCurvature (C.dyadicExteriorPrimitive hs hball E) x +
        (-1 : ℝ) • dyadicFormCurvature L x = _
      rw [show dyadicFormCurvature L x = F₀ from euler_shell_curvature F₀ x, sub_eq_add_neg]
      congr 1
      apply ContinuousAlternatingMap.ext
      intro v
      change (-1 : ℝ) * F₀ v = -(F₀ v)
      ring
    rw [hd]
    change 0 < orientedSquare
      (L.exteriorDerivative x + (((DifferentialForm.ofFunctionMap φ).exteriorDerivative.wedge a) x +
        ((DifferentialForm.ofFunctionMap φ).wedge a.exteriorDerivative) x))
    rw [show L.exteriorDerivative x = F₀ from euler_shell_curvature F₀ x,
      scalar_wedge_two_apply, hda_x, ← add_assoc]
    rw [add_right_comm]
    let dφx : PoleModel [⋀^Fin 1]→L[ℝ] ℝ := (DifferentialForm.ofFunctionMap φ).exteriorDerivative x
    let ax : PoleModel [⋀^Fin 1]→L[ℝ] ℝ := a x
    change 0 < orientedSquare
      (F₀ + φ x • (dyadicFormCurvature (C.dyadicExteriorPrimitive hs hball E) x - F₀) +
        wedgeProduct dφx ax (ContinuousLinearMap.mul ℝ ℝ))
    have hφ := dyadicCutoff_mem_Icc hs ‖x.val‖
    exact orientedSquare_pos_of_dyadicCutoff hs h₀ hstrict (hΩ x) hφ.1 hφ.2
      (radialCutoffDifferential_norm_le hs x) (ha x)
  · intro x hx
    have hcont : Continuous (fun y : dyadicOpen s => ‖y.val‖) := continuous_subtype_val.norm
    have hzero : φ x = 0 := dyadicCutoff_eq_zero hs hx.le
    have hgz : (g : dyadicOpen s → ℝ) =ᶠ[𝓝 x] (0 : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯) := by
      filter_upwards [(isOpen_lt hcont continuous_const).mem_nhds hx] with y hy
      change dyadicCutoff hs ‖y.val‖ * f y = 0
      rw [dyadicCutoff_eq_zero hs (le_of_lt hy), zero_mul]
    have hd := (differentialCongr_shell g 0 x hgz).trans (differentialZero_shell x)
    change L x + (DifferentialForm.ofFunctionMap φ).wedge a x +
      (DifferentialForm.ofFunctionMap g).exteriorDerivative x = _
    rw [scalar_wedge_one_apply, hzero, zero_smul, hd, add_zero, add_zero,
      show L x = constantEulerPrimitive F₀ x.val from restrictSmoothForm_apply _ _ _]
  · intro x hx
    have hcont : Continuous (fun y : dyadicOpen s => ‖y.val‖) := continuous_subtype_val.norm
    have hone : φ x = 1 := dyadicCutoff_eq_one hs hx.le
    have hgf : (g : dyadicOpen s → ℝ) =ᶠ[𝓝 x] (f : dyadicOpen s → ℝ) := by
      filter_upwards [(isOpen_lt continuous_const hcont).mem_nhds hx] with y hy
      change dyadicCutoff hs ‖y.val‖ * f y = f y
      rw [dyadicCutoff_eq_one hs (le_of_lt hy), one_mul]
    change L x + (DifferentialForm.ofFunctionMap φ).wedge a x +
      (DifferentialForm.ofFunctionMap g).exteriorDerivative x = _
    rw [scalar_wedge_one_apply, hone, one_smul, differentialCongr_shell g f x hgf]
    exact (DFunLike.congr_fun hf x).symm

end OrdinaryCut
end SmoothPoincare.QAF
