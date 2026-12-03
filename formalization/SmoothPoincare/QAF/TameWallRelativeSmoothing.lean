import SmoothPoincare.QAF.TameWallConvolutionSmooth
import SmoothPoincare.QAF.TameWallFixedGerm
import SmoothPoincare.QAF.TamePointTest

/-! # Regularize the compact interior defect of the original primitive

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The cutoff extension agrees with the given primitive outside half the original
radius. Only the difference of its curvature from the supplied coefficient
representative is convolved. This preserves the outer collar exactly.
-/
noncomputable section
open Set MeasureTheory Metric Filter DifferentialGeometry ContinuousAlternatingMap
open SmoothPoincare.MasterTwo
open scoped ContDiff Topology
namespace SmoothPoincare.QAF
local notation "V" => PoleModel
local notation "One" => V [⋀^Fin 1]→L[ℝ] ℝ

/-- Frozen primitive extension with a genuine zero core, smooth on an open
neighborhood of the original closed ball. -/
theorem exists_tameWall_collarExtension {A : V → One} {R : ℝ} (hR : 0 < R) {U : Set V}
    (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U)
    (hdom : {x : V | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) :
    ∃ (Ab : V → One) (W : Set V), IsOpen W ∧ closedBall 0 R ⊆ W ∧ ContDiffOn ℝ ∞ Ab W ∧
      EqOn Ab 0 (ball 0 (R/4)) ∧ EqOn Ab A {x | R/2 ≤ ‖x‖} := by
  let b : ContDiffBump (0 : V) := ⟨R/4,R/2,by positivity,by linarith⟩
  let f (x : V) := (1-b x) • A x
  have hsmall : EqOn f 0 (ball (0 : V) (R/4)) := by
    intro x hx
    simp [f,b.one_of_mem_closedBall (ball_subset_closedBall hx)]
  refine ⟨f,U ∪ ball 0 (R/4),hU.union isOpen_ball,?_,?_,hsmall,?_⟩
  · intro x hx
    by_cases h : x = 0
    · exact Or.inr (h ▸ mem_ball_self (by positivity))
    · exact Or.inl (hdom ⟨norm_pos_iff.mpr h,mem_closedBall_zero_iff.mp hx⟩)
  · apply ContDiffOn.union_of_isOpen _ _ hU isOpen_ball
    · exact (contDiff_const.sub b.contDiff).contDiffOn.smul hA
    · exact contDiffOn_const.congr hsmall
  · intro x hx
    have h : b.rOut ≤ dist x 0 := by rw [dist_zero_right]; exact hx
    simp [f,b.zero_of_le_dist h]

/-- Smooth candidate obtained by convolving only the compact defect relative
to the fixed extension. -/
def tameWallRelativeSmoothing (ε R : ℝ) (G : V → PoleTwoForm) (Ab : V → One) (x : V) :
    PoleTwoForm :=
  extDeriv Ab x + tameWallPlaneConvolution ε R (fun y => G y - extDeriv Ab y) x

theorem tameWallRelativeSmoothing_smooth {ε R : ℝ} (hε : 0 < ε) {G : V → PoleTwoForm}
    {Ab : V → One} {W : Set V} (hW : IsOpen W) (hK : closedBall 0 R ⊆ W)
    (hAb : ContDiffOn ℝ ∞ Ab W) (hG : IntegrableOn G (closedBall (0 : V) R) volume) :
    ContDiffOn ℝ ∞ (tameWallRelativeSmoothing ε R G Ab) W := by
  have hd := DifferentialForm.contDiffOn_extDeriv_infty Ab hAb hW
  have hdef := hG.sub ((hd.continuousOn.mono hK).integrableOn_compact (isCompact_closedBall ..))
  exact hd.add (contDiff_tameWallPlaneConvolution hε hdef).contDiffOn

/-- On a genuine open outer collar this candidate equals the original exterior
curvature, including on the wall itself. Source data need only agree almost everywhere. -/
theorem tameWallRelativeSmoothing_eq_outer {ε R b : ℝ} (hε : 0 < ε)
    {G : V → PoleTwoForm} {Ab : V → One}
    (hmatch : ∀ᵐ y ∂volume.restrict (closedBall (0 : V) R), b ≤ ‖y‖ → G y = extDeriv Ab y)
    {x : V} (hx : b+ε ≤ ‖x‖) :
    tameWallRelativeSmoothing ε R G Ab x = extDeriv Ab x := by
  unfold tameWallRelativeSmoothing tameWallPlaneConvolution
  suffices h : (∫ y in closedBall (0 : V) R,
      tameWallConvolutionKernel ε (x-y) • (G y - extDeriv Ab y)) = 0 by rw [h,add_zero]
  apply integral_eq_zero_of_ae
  filter_upwards [hmatch] with y hy
  by_cases h : b ≤ ‖y‖
  · simp [hy h]
  · have hd : ε ≤ ‖x-y‖ := by
      have ht := norm_add_le (x-y) y
      rw [sub_add_cancel] at ht
      linarith [lt_of_not_ge h]
    simp [tameWallConvolutionKernel_eq_zero hε hd]

/-- Throughout the inner evaluation ball the candidate equals the actual
coefficient convolution, on the same fixed source. -/
theorem tameWallRelativeSmoothing_eq_inner {ε R a : ℝ} (hε : 0 < ε)
    {G : V → PoleTwoForm} {Ab : V → One} (hnear : EqOn Ab 0 (ball (0 : V) a))
    {x : V} (hx : ‖x‖+ε ≤ a) :
    tameWallRelativeSmoothing ε R G Ab x = tameWallPlaneConvolution ε R G x := by
  have hd (y : V) (hy : ‖y‖ < a) : extDeriv Ab y = 0 := by
    have hz := hnear.eventuallyEq_of_mem (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr hy))
    rw [hz.extDeriv_eq]
    ext v
    simp [extDeriv,ContinuousAlternatingMap.alternatizeUncurryFin_apply]
  have hdx := hd x (by linarith)
  unfold tameWallRelativeSmoothing tameWallPlaneConvolution
  rw [hdx,zero_add]
  apply integral_congr_ae
  filter_upwards with y
  by_cases h : ε ≤ ‖x-y‖
  · simp [tameWallConvolutionKernel_eq_zero hε h]
  · have ht := norm_add_le (y-x) x
    rw [sub_add_cancel,norm_sub_rev] at ht
    rw [hd y (by linarith [lt_of_not_ge h]),sub_zero]

/-- The actual defect of the cutoff primitive has integrable coefficients,
is weakly closed, and is zero almost everywhere on the fixed outer collar. -/
theorem tameWall_relativeDefect_data
    {R : ℝ} (hR : 0 < R) {A Ab : V → One} {G : V → PoleTwoForm} {U W : Set V}
    (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U) (hAdom : roundShell 0 R ⊆ U)
    (hW : IsOpen W) (hAb : ContDiffOn ℝ ∞ Ab W) (hWdom : closedBall 0 R ⊆ W)
    (hmatch : EqOn Ab A {x | R/2 ≤ ‖x‖}) (hG : EqOn G (extDeriv A) (roundShell 0 R))
    (hGi : IntegrableOn G (ball 0 R) volume) :
    let D := fun x => G x - extDeriv Ab x
    IntegrableOn D (closedBall 0 R) volume ∧
    (∀ᵐ y ∂volume.restrict (closedBall (0 : V) R), 5*R/8 ≤ ‖y‖ → G y = extDeriv Ab y) ∧
    ∀ α : V → One, ContDiff ℝ ∞ α → HasCompactSupport α → tsupport α ⊆ ball 0 R →
      (∫ x in ball 0 R, (D x ∧[ℝ] extDeriv α x) weightedCartesianTangentBasis) = 0 := by
  let S := roundShell 0 R
  have hS : IsOpen S :=
    (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
  have hSK : S ⊆ closedBall 0 R := fun _ hx => mem_closedBall_zero_iff.mpr hx.2.le
  have hball := (tameWall_closedBall_ae_eq_roundShell R).trans (roundShell_ae_eq_ball R)
  have hGc : IntegrableOn G (closedBall (0 : V) R) volume := by
    change Integrable G (volume.restrict _)
    rwa [Measure.restrict_congr_set hball]
  have hd := hGc.sub (((DifferentialForm.contDiffOn_extDeriv_infty Ab hAb hW).continuousOn.mono
    hWdom).integrableOn_compact (isCompact_closedBall ..))
  have hd' (x : V) (hx : x ∈ S) : extDeriv (A-Ab) x = G x - extDeriv Ab x := by
    rw [hG hx, sub_eq_add_neg A, ← neg_one_smul ℝ Ab,
      extDeriv_add ((hA.contDiffAt (hU.mem_nhds (hAdom hx))).differentiableAt (by simp))
        (((hAb.contDiffAt (hW.mem_nhds (hWdom (hSK hx)))).differentiableAt (by simp)).const_smul _),
      extDeriv_smul,neg_one_smul,sub_eq_add_neg]
  refine ⟨hd,?_,?_⟩
  · rw [Measure.restrict_congr_set (tameWall_closedBall_ae_eq_roundShell R)]
    filter_upwards [ae_restrict_mem (μ := volume) hS.measurableSet] with x hx h
    have hx' : R/2 < ‖x‖ := by linarith
    have he : Ab =ᶠ[𝓝 x] A := by
      filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hx'] with y hy
      exact hmatch hy.le
    exact (hG hx).trans he.extDeriv_eq.symm
  · intro α hα hαc hαs
    have hdc := (hd.mono_set hSK).norm
    have hL1 := hdc.congr (ae_restrict_mem (μ := volume) hS.measurableSet |>.mono
      fun x hx => congrArg norm (hd' x hx).symm)
    have hi := integral_ball_curvature_wedge_test_eq_zero hR ((hA.mono hAdom).sub (hAb.mono
      (hSK.trans hWdom))) hL1 hα hαc hαs
    rw [← setIntegral_congr_set (roundShell_ae_eq_ball R)] at hi ⊢
    convert hi using 1
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem (μ := volume) hS.measurableSet] with x hx
    exact congrArg (fun z : PoleTwoForm => (z ∧[ℝ] extDeriv α x) weightedCartesianTangentBasis) (hd' x hx).symm

end SmoothPoincare.QAF
