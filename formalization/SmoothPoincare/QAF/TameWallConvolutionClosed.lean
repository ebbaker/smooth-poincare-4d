import SmoothPoincare.QAF.TameWallConvolutionSmooth
import SmoothPoincare.MasterTwo.CovariantExteriorBridge
import DifferentialGeometry.Tensor.Exterior.Leibniz

/-! # Weak closure tested against shifted kernels

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E06, master R04 and TAM E30. Effective serving settings are unavailable.
The convolution is the fixed-source Euclidean coefficient convolution, and the
weak tests are compactly supported strictly inside the original ball.
-/

noncomputable section

open Filter Function MeasureTheory Metric Set ContinuousAlternatingMap
open SmoothPoincare.MasterTwo
open exteriorPower Module
open scoped ContDiff Convolution Topology

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "Alt" n => V [⋀^Fin n]→L[ℝ] ℝ
local notation "e" => weightedCartesianTangentBasis

local instance derivativeNormed : NormedAddCommGroup (V →L[ℝ] PoleTwoForm) :=
  ContinuousLinearMap.toNormedAddCommGroup

local instance : ESeminormedAddMonoid (V →L[ℝ] PoleTwoForm) :=
  derivativeNormed.toENormedAddCommMonoid.toESeminormedAddMonoid

local instance : ContinuousENorm PoleTwoForm := ESeminormedAddMonoid.toContinuousENorm

set_option maxHeartbeats 900000 in
private theorem hasFDerivAt_tameWallPlaneConvolution {ε s : ℝ} (hε : 0 < ε)
    {G : V → PoleTwoForm} (hG : IntegrableOn G (closedBall (0 : V) s) volume) (x : V) :
    HasFDerivAt (tameWallPlaneConvolution ε s G)
      (∫ y in closedBall (0 : V) s,
        (fderiv ℝ (tameWallConvolutionKernel ε) (x - y)).smulRight (G y)) x := by
  let L : PoleTwoForm →L[ℝ] ℝ →L[ℝ] PoleTwoForm := (ContinuousLinearMap.lsmul ℝ ℝ).flip
  let S := closedBall (0 : V) s
  let G₀ := S.indicator G
  let k := tameWallConvolutionKernel ε
  have hk : ContDiff ℝ 1 k := (tameWallConvolutionKernel_contDiff ε).of_le (by simp)
  have hS : MeasurableSet S := measurableSet_closedBall
  have hi : Integrable G₀ volume := (integrable_indicator_iff hS).mpr hG
  have hD := (hasCompactSupport_tameWallConvolutionKernel hε).hasFDerivAt_convolution_right
    L hi.locallyIntegrable hk x
  change HasFDerivAt (G₀ ⋆[L, volume] k)
    ((G₀ ⋆[L.precompR V, volume] fderiv ℝ k) x) x at hD
  have heq : (G₀ ⋆[L.precompR V, volume] fderiv ℝ k) x =
      ∫ y in S, (fderiv ℝ k (x - y)).smulRight (G y) := by
    rw [MeasureTheory.convolution_def, ← integral_indicator measurableSet_closedBall]
    apply integral_congr_ae
    filter_upwards with y
    by_cases hy : y ∈ S
    · have hy' : y ∈ closedBall (0 : V) s := hy
      simp only [G₀, indicator_of_mem hy, indicator_of_mem hy']
      rfl
    · have hy' : y ∉ closedBall (0 : V) s := hy
      simp only [G₀, indicator_of_notMem hy, indicator_of_notMem hy', _root_.map_zero,
        _root_.zero_apply]
  rw [heq] at hD
  rw [tameWallPlaneConvolution_eq_convolution]
  exact hD

private theorem wallKernel_hasFDerivAt_eval (ε : ℝ) (x y : V) :
    HasFDerivAt (fun z => tameWallConvolutionKernel ε (z - y))
      (fderiv ℝ (tameWallConvolutionKernel ε) (x - y)) x := by
  have hk := (tameWallConvolutionKernel_contDiff ε).differentiable (by simp)
  have hsub : HasFDerivAt (fun z : V => z - y) (ContinuousLinearMap.id ℝ V) x :=
    HasFDerivAt.sub_const y (hasFDerivAt_id x)
  simpa only [Function.comp_def, ContinuousLinearMap.comp_id] using
    (hk (x - y)).hasFDerivAt.comp x hsub

private theorem integrableOn_wallConvolutionDerivative {ε s : ℝ} (hε : 0 < ε)
    {G : V → PoleTwoForm} (hG : IntegrableOn G (closedBall (0 : V) s) volume) (x : V) :
    IntegrableOn (fun y => (fderiv ℝ (tameWallConvolutionKernel ε) (x - y)).smulRight (G y))
      (closedBall (0 : V) s) volume := by
  let k := tameWallConvolutionKernel ε
  have hc : Continuous (fderiv ℝ k) :=
    (tameWallConvolutionKernel_contDiff ε).continuous_fderiv (by simp)
  obtain ⟨C, hC⟩ := ((hasCompactSupport_tameWallConvolutionKernel hε).fderiv (𝕜 := ℝ)).exists_bound_of_continuous hc
  have hbil : Continuous (fun p : (V →L[ℝ] ℝ) × PoleTwoForm => p.1.smulRight p.2) :=
    (isBoundedBilinearMap_smulRight : IsBoundedBilinearMap ℝ
      (fun p : (V →L[ℝ] ℝ) × PoleTwoForm => p.1.smulRight p.2)).continuous
  have hdc : Continuous (fun y => fderiv ℝ k (x - y)) := hc.comp (continuous_const.sub continuous_id)
  have hm := hbil.comp_aestronglyMeasurable (hdc.aestronglyMeasurable.prodMk hG.aestronglyMeasurable)
  apply (hG.norm.const_mul C).mono' hm
  filter_upwards with y
  change ‖(fderiv ℝ k (x - y)).smulRight (G y)‖ ≤ C * ‖G y‖
  rw [ContinuousLinearMap.norm_smulRight_apply]
  exact mul_le_mul_of_nonneg_right (hC (x - y)) (norm_nonneg _)

set_option backward.isDefEq.respectTransparency false in
/-- The exterior derivative of the actual fixed-source convolution is the
integral of exterior derivatives in its evaluation variable. -/
theorem extDeriv_tameWallPlaneConvolution_eq_integral {ε s : ℝ} (hε : 0 < ε)
    {G : V → PoleTwoForm} (hG : IntegrableOn G (closedBall (0 : V) s) volume) (x : V) :
    extDeriv (tameWallPlaneConvolution ε s G) x =
      ∫ y in closedBall (0 : V) s,
        extDeriv (fun z => tameWallConvolutionKernel ε (z - y) • G y) x := by
  let alt : (V →L[ℝ] PoleTwoForm) →L[ℝ] (Alt 3) := alternatizeUncurryFinCLM ℝ V ℝ
  let k := tameWallConvolutionKernel ε
  rw [extDeriv, (hasFDerivAt_tameWallPlaneConvolution hε hG x).fderiv]
  change alt (∫ y in closedBall (0 : V) s, (fderiv ℝ k (x - y)).smulRight (G y)) = _
  have halt := ContinuousLinearMap.integral_comp_comm (𝕜 := ℝ)
    (E := V →L[ℝ] PoleTwoForm) (Fₗ := Alt 3) alt (integrableOn_wallConvolutionDerivative hε hG x)
  rw [← halt]
  apply integral_congr_ae
  filter_upwards with y
  rw [extDeriv, ((wallKernel_hasFDerivAt_eval ε x y).smul_const (G y)).fderiv]
  rfl

/-- A constant two-form moved across the exterior derivative of a scalar
multiple of a constant one-form gives the same four-form. -/
private theorem extDeriv_smul_const_wedge (φ : V → ℝ) (F : PoleTwoForm)
    (β : Alt 1) (x : V) (hφ : DifferentiableAt ℝ φ x) :
    (extDeriv (fun y => φ y • F) x ∧[ℝ] β) =
      (F ∧[ℝ] extDeriv (fun y => φ y • β) x) := by
  have h₁ := DifferentialForm.extDeriv_wedge_at
    (fun y => φ y • F) (fun _ => β) (x := x) (hφ.smul_const _) (differentiableAt_const β)
  have h₂ := DifferentialForm.extDeriv_wedge_at
    (fun _ => F) (fun y => φ y • β) (x := x) (differentiableAt_const F) (hφ.smul_const _)
  have hre : finCongr (Nat.add_assoc 2 1 1) = Equiv.refl (Fin 4) := rfl
  have hflip : Fin.finAddFlipAssoc (m := 2) (n := 1) (p := 1) = Equiv.refl (Fin 4) := by
    ext i
    rfl
  have zeroExt {n : ℕ} (D : Alt n) : extDeriv (fun _ : V => D) x = 0 := by
    simp [extDeriv, ← alternatizeUncurryFinCLM_apply]
  rw [hre, hflip, domDomCongr_refl, domDomCongr_refl, zeroExt] at h₁ h₂
  have hscalar₁ : (fun y => (φ y • F) ∧[ℝ] β) = fun y => φ y • (F ∧[ℝ] β) := by
    funext y
    exact smul_wedge _ _ _ _
  have hscalar₂ : (fun y => F ∧[ℝ] (φ y • β)) = fun y => φ y • (F ∧[ℝ] β) := by
    funext y
    exact wedge_smul _ _ _ _
  rw [hscalar₁] at h₁
  rw [hscalar₂] at h₂
  simp only [show (-1 : ℝ) ^ 2 = 1 by norm_num, one_smul, ← wedge_productL_apply,
    _root_.map_zero, _root_.zero_apply, zero_add, add_zero] at h₁ h₂
  exact h₁.symm.trans h₂

private theorem wallKernel_reverseDerivative_smul (ε : ℝ) (x y : V) (D : Alt 1) :
    extDeriv (fun z => tameWallConvolutionKernel ε (z - y) • D) x =
      -extDeriv (fun z => tameWallConvolutionKernel ε (x - z) • D) y := by
  let k := tameWallConvolutionKernel ε
  have hk := (tameWallConvolutionKernel_contDiff ε).differentiable (by simp)
  have hP := wallKernel_hasFDerivAt_eval ε x y
  have hy : HasFDerivAt (fun z : V => x - z) (-(ContinuousLinearMap.id ℝ V)) y :=
    (hasFDerivAt_id y).const_sub x
  have hN : HasFDerivAt (fun z => k (x - z)) (-(fderiv ℝ k (x - y))) y := by
    simpa only [Function.comp_def, ContinuousLinearMap.comp_neg, ContinuousLinearMap.comp_id]
      using (hk (x - y)).hasFDerivAt.comp y hy
  rw [extDeriv, extDeriv, (hP.smul_const D).fderiv, (hN.smul_const D).fderiv]
  let L := ContinuousLinearMap.smulRightL ℝ V (Alt 1)
  let alt := alternatizeUncurryFinCLM ℝ V ℝ (n := 1)
  change alt (L (fderiv ℝ k (x - y)) D) = -alt (L (-fderiv ℝ k (x - y)) D)
  rw [map_neg, _root_.neg_apply, map_neg, neg_neg]

set_option backward.isDefEq.respectTransparency false in
/-- The actual weak identity forces the exterior derivative of the convolution
to pair to zero with every constant covector at every centre whose whole kernel
lies strictly inside the fixed source ball. -/
theorem extDeriv_tameWallPlaneConvolution_wedge_probe_eq_zero
    {ε s R : ℝ} (hε : 0 < ε) (hsR : s ≤ R)
    {G : V → PoleTwoForm} (hG : IntegrableOn G (closedBall (0 : V) s) volume)
    (hweak : ∀ α : V → Alt 1, ContDiff ℝ ∞ α →
      HasCompactSupport α → tsupport α ⊆ ball 0 R →
      (∫ y in ball 0 R, (G y ∧[ℝ] extDeriv α y) e) = 0)
    (x : V) (hx : ‖x‖ + ε < s) (β : Alt 1) :
    (extDeriv (tameWallPlaneConvolution ε s G) x ∧[ℝ] β) e = 0 := by
  let k := tameWallConvolutionKernel ε
  let α (y : V) := k (x - y) • β
  let D (y : V) := extDeriv (fun z => k (z - y) • G y) x
  let pair : (Alt 3) →L[ℝ] ℝ :=
    (ContinuousAlternatingMap.apply ℝ V ℝ e).comp
      ((wedgeProductL (ContinuousLinearMap.mul ℝ ℝ)).flip β)
  let alt : (V →L[ℝ] PoleTwoForm) →L[ℝ] (Alt 3) := alternatizeUncurryFinCLM ℝ V ℝ
  have D_eq (y : V) : D y = alt ((fderiv ℝ k (x - y)).smulRight (G y)) := by
    unfold D
    rw [extDeriv, ((wallKernel_hasFDerivAt_eval ε x y).smul_const (G y)).fderiv]
    rfl
  have hDerivative := integrableOn_wallConvolutionDerivative hε hG x
  have hDi' : IntegrableOn (fun y => alt ((fderiv ℝ k (x - y)).smulRight (G y)))
      (closedBall (0 : V) s) volume := by
    exact ContinuousLinearMap.integrable_comp (𝕜 := ℝ) (𝕜' := ℝ)
      (H := V →L[ℝ] PoleTwoForm) (E := Alt 3) (σ := RingHom.id ℝ)
      (μ := volume.restrict (closedBall (0 : V) s))
      (φ := fun y => (fderiv ℝ k (x - y)).smulRight (G y)) alt hDerivative
  have hDi : IntegrableOn D (closedBall (0 : V) s) volume :=
    hDi'.congr (Eventually.of_forall fun y => (D_eq y).symm)
  have hαsmooth : ContDiff ℝ ∞ α :=
    ((tameWallConvolutionKernel_contDiff ε).comp (contDiff_const.sub contDiff_id)).smul_const _
  have hαsupport : tsupport α ⊆ closedBall x ε := by
    apply closure_minimal _ isClosed_closedBall
    intro y hy
    by_contra h
    have hout : ε ≤ ‖x - y‖ := by
      rw [norm_sub_rev, ← dist_eq_norm]
      exact (not_le.mp h).le
    exact hy (by simp [α, k, tameWallConvolutionKernel_eq_zero hε hout])
  have hαcompact : HasCompactSupport α :=
    (isCompact_closedBall x ε).of_isClosed_subset (isClosed_tsupport _) hαsupport
  have hαinside : tsupport α ⊆ ball (0 : V) s := by
    intro y hy
    have h : dist y x ≤ ε := hαsupport hy
    have hsum := norm_add_le (y - x) x
    rw [sub_add_cancel, ← dist_eq_norm] at hsum
    apply mem_ball_zero_iff.mpr
    linarith only [hsum, h, hx]
  have hαwall : tsupport α ⊆ ball (0 : V) R :=
    hαinside.trans (ball_subset_ball hsR)
  have hterm (y : V) (hy : y ∉ tsupport α) : (G y ∧[ℝ] extDeriv α y) e = 0 := by
    simp [extDeriv, fderiv_of_notMem_tsupport ℝ hy, ← alternatizeUncurryFinCLM_apply,
      ← wedge_productL_apply]
  have hweakS : (∫ y in closedBall (0 : V) s, (G y ∧[ℝ] extDeriv α y) e) = 0 := by
    rw [setIntegral_eq_integral_of_forall_compl_eq_zero (fun y hy =>
      hterm y (fun h => hy (ball_subset_closedBall (hαinside h)))),
      ← setIntegral_eq_integral_of_forall_compl_eq_zero
        (fun y hy => hterm y (fun h => hy (hαwall h)))]
    exact hweak α hαsmooth hαcompact hαwall
  change pair (extDeriv (tameWallPlaneConvolution ε s G) x) = 0
  rw [extDeriv_tameWallPlaneConvolution_eq_integral hε hG x, ← pair.integral_comp_comm hDi]
  have hpair (y : V) : pair (D y) = -((G y ∧[ℝ] extDeriv α y) e) := by
    have hd : DifferentiableAt ℝ (fun z => k (z - y)) x :=
      (wallKernel_hasFDerivAt_eval ε x y).differentiableAt
    change (D y ∧[ℝ] β) e = _
    unfold D
    rw [extDeriv_smul_const_wedge _ _ β x hd, wallKernel_reverseDerivative_smul]
    simp only [← wedge_productL_apply, map_neg, ContinuousAlternatingMap.neg_apply, α, k]
  simp_rw [hpair, integral_neg, hweakS, neg_zero]

private abbrev asOneForm := ofSubsingleton ℝ V ℝ (0 : Fin 1)

private theorem exterior_wedge_append {m n : ℕ}
    (f : Fin m → PoleCovector) (g : Fin n → PoleCovector) :
    exteriorPower.wedge ℝ PoleCovector m n (ιMulti ℝ m f) (ιMulti ℝ n g) =
      ιMulti ℝ (m + n) (Fin.append f g) := by
  apply Subtype.ext
  simp only [DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul, ιMulti_apply_coe,
    ExteriorAlgebra.ιMulti_apply, List.ofFn_add, List.prod_append, Fin.append_left', Fin.append_right]

private theorem unitCovector_bridge (ξ : V →L[ℝ] ℝ) :
    covariantExteriorBridge V 1 (ιMulti ℝ 1 (fun _ => ξ.toLinearMap)) = asOneForm ξ := by
  apply ContinuousAlternatingMap.ext
  intro v
  rw [covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_one]
  rfl

private theorem covectorWedgeThree_eq_wedge (ξ : V →L[ℝ] ℝ) (Z : Alt 3) :
    covectorWedge ξ Z = (asOneForm ξ ∧[ℝ] Z) := by
  let A : (Alt 3) →L[ℝ] (Alt 4) :=
    uncurryFinCLM.comp (ContinuousLinearMap.smulRightL ℝ V (Alt 3) ξ)
  let B : (Alt 3) →L[ℝ] (Alt 4) :=
    (wedgeProductL (m := 1) (n := 3) (ContinuousLinearMap.mul ℝ ℝ)) (asOneForm ξ)
  let L := (covariantExteriorBridge V 3).toLinearMap
  have h : A.toLinearMap.comp L = B.toLinearMap.comp L := by
    apply ((Module.finBasis ℝ PoleCovector).exteriorPower 3).ext
    intro i
    simp only [LinearMap.comp_apply, exteriorPower.basis_apply, exteriorPower.ιMulti_family]
    let u : Fin 3 → PoleCovector :=
      (Module.finBasis ℝ PoleCovector) ∘ (Set.powersetCard.ofFinEmbEquiv.symm i)
    change covectorWedge ξ (covariantExteriorBridge V 3 (ιMulti ℝ 3 u)) =
      (asOneForm ξ ∧[ℝ] covariantExteriorBridge V 3 (ιMulti ℝ 3 u))
    rw [← unitCovector_bridge, ← covariantExteriorBridge_wedge, exterior_wedge_append]
    apply ContinuousAlternatingMap.ext
    intro v
    rw [covectorWedge, uncurryFin_apply, covariantExteriorBridge_apply_ιMulti,
      Matrix.det_succ_column_zero]
    apply Finset.sum_congr rfl
    intro j _
    rw [ContinuousLinearMap.smulRight_apply, ContinuousAlternatingMap.smul_apply,
      covariantExteriorBridge_apply_ιMulti, zsmul_eq_mul]
    have hminor :
        (Matrix.of (fun r c => u c (j.removeNth v r))) =
          (Matrix.of (fun r c => (Fin.append (fun _ : Fin 1 => ξ.toLinearMap) u) c (v r))).submatrix
            j.succAbove Fin.succ := by
      ext r c
      rw [Matrix.of_apply, Matrix.submatrix_apply, Matrix.of_apply]
      rw [show c.succ = Fin.natAdd 1 c from Fin.ext (by simp [Nat.add_comm]), Fin.append_right]
      rfl
    rw [hminor]
    change (↑(((-1 : ℤ) ^ j.val)) : ℝ) * (ξ (v j) * _) =
      (-1 : ℝ) ^ j.val * (Fin.append (fun _ : Fin 1 => ξ.toLinearMap) u 0 (v j)) * _
    rw [show (0 : Fin 4) = Fin.castAdd 3 (0 : Fin 1) from rfl, Fin.append_left]
    push_cast
    ring
  obtain ⟨z, rfl⟩ := (covariantExteriorBridge V 3).surjective Z
  exact DFunLike.congr_fun h z

/-- In dimension four the wedge pairings with constant one-forms in the
Cartesian basis detect every coefficient of an actual three-form. -/
private theorem threeForm_eq_zero_of_probe (Z : Alt 3)
    (h : ∀ β : Alt 1, (Z ∧[ℝ] β) e = 0) : Z = 0 := by
  have hdelete (j : Fin 4) : Z (j.removeNth (⇑e)) = 0 := by
    let ξ := (weightedCartesianTangentBasis.coord j).toContinuousLinearMap
    have hξ (i : Fin 4) : ξ (e i) = if i = j then 1 else 0 := by
      simp [ξ, Basis.coord_apply, eq_comm]
    have hsw := wedge_antisymm (asOneForm ξ) Z
    have hre : Fin.finAddCongr (m := 3) (n := 1) = Equiv.refl (Fin 4) := by
      ext i
      rfl
    rw [hre, domDomCongr_refl] at hsw
    have hz : (asOneForm ξ ∧[ℝ] Z) e = 0 := by
      rw [hsw, ContinuousAlternatingMap.smul_apply, h, smul_zero]
    rw [← covectorWedgeThree_eq_wedge, covectorWedge, uncurryFin_apply] at hz
    simp only [ContinuousLinearMap.smulRight_apply, ContinuousAlternatingMap.smul_apply, hξ] at hz
    rw [Finset.sum_eq_single j] at hz
    · simp only [ite_true, one_smul, zsmul_eq_mul] at hz
      have hsign : (↑((-1 : ℤ) ^ j.val) : ℝ) ≠ 0 := by
        exact_mod_cast pow_ne_zero j.val (show (-1 : ℤ) ≠ 0 by norm_num)
      exact (mul_eq_zero.mp hz).resolve_left hsign
    · intro i _ hi
      simp [hi]
    · simp
  apply ContinuousAlternatingMap.toAlternatingMap_injective
  apply weightedCartesianTangentBasis.ext_alternating
  intro v hv
  have hns : ¬Surjective v := by
    intro hs
    have hcard := Fintype.card_le_of_surjective v hs
    norm_num at hcard
  unfold Function.Surjective at hns
  push Not at hns
  obtain ⟨j, hj⟩ := hns
  choose w hw using fun i => Fin.exists_succAbove_eq (hj i)
  have hinj : Injective w := by
    intro a b hab
    exact hv (by rw [← hw a, ← hw b, hab])
  let σ := Equiv.ofBijective w ⟨hinj, Finite.surjective_of_injective hinj⟩
  have heq : ⇑e ∘ v = j.removeNth (⇑e) ∘ σ := by
    funext i
    change e (v i) = e (j.succAbove (w i))
    rw [hw]
  change Z (⇑e ∘ v) = 0
  rw [heq]
  have hp := Z.toAlternatingMap.map_perm (j.removeNth (⇑e)) σ
  change Z (j.removeNth (⇑e) ∘ σ) = _ • Z (j.removeNth (⇑e)) at hp
  rw [hp, hdelete, smul_zero]

/-- The fixed-source coefficient convolution is classically closed wherever
the kernel lies strictly inside its source ball. The original weak identity
is tested only strictly inside the original wall. -/
theorem extDeriv_tameWallPlaneConvolution_eq_zero
    {ε s R : ℝ} (hε : 0 < ε) (hsR : s ≤ R)
    {G : V → PoleTwoForm} (hG : IntegrableOn G (closedBall (0 : V) s) volume)
    (hweak : ∀ α : V → Alt 1, ContDiff ℝ ∞ α →
      HasCompactSupport α → tsupport α ⊆ ball 0 R →
      (∫ y in ball 0 R, (G y ∧[ℝ] extDeriv α y) e) = 0)
    (x : V) (hx : ‖x‖ + ε < s) :
    extDeriv (tameWallPlaneConvolution ε s G) x = 0 :=
  threeForm_eq_zero_of_probe _
    (extDeriv_tameWallPlaneConvolution_wedge_probe_eq_zero hε hsR hG hweak x hx)

end SmoothPoincare.QAF

namespace SmoothPoincare.QAF

/-- Open-ball integrability, as supplied by the finite-volume weak extension,
suffices for the same fixed-source classical closure. The Euclidean sphere
is null, including when the source radius equals the original wall radius. -/
theorem extDeriv_tameWallPlaneConvolution_eq_zero_of_integrableOn_ball
    {ε s R : ℝ} (hε : 0 < ε) (hsR : s ≤ R)
    {G : PoleModel → PoleTwoForm} (hG : IntegrableOn G (ball (0 : PoleModel) R) volume)
    (hweak : ∀ α : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ, ContDiff ℝ ∞ α →
      HasCompactSupport α → tsupport α ⊆ ball 0 R →
      (∫ y in ball 0 R, (G y ∧[ℝ] extDeriv α y) weightedCartesianTangentBasis) = 0)
    (x : PoleModel) (hx : ‖x‖ + ε < s) : extDeriv (tameWallPlaneConvolution ε s G) x = 0 := by
  have hSphere : ∀ᵐ y : PoleModel ∂volume, y ∉ sphere 0 R := by
    exact measure_eq_zero_iff_ae_notMem.mp (Measure.addHaar_sphere (volume : Measure PoleModel) 0 R)
  have hBall : closedBall (0 : PoleModel) R =ᵐ[volume] ball 0 R := by
    filter_upwards [hSphere] with y hy
    apply propext
    exact ⟨fun hc => lt_of_le_of_ne hc hy, fun ho => ball_subset_closedBall ho⟩
  have hGclosed := (hG.congr_set_ae hBall).mono_set (closedBall_subset_closedBall hsR)
  exact extDeriv_tameWallPlaneConvolution_eq_zero hε hsR hGclosed hweak x hx

end SmoothPoincare.QAF
