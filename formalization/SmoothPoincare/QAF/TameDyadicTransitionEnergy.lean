import SmoothPoincare.QAF.TameCoefficientMass
import SmoothPoincare.QAF.TameDyadicTransitionStokes
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-! # Curvature energy across the original dyadic transition

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E05, checkout `54ac9cca2b03`. Independent serving telemetry is
unavailable. The inputs are TAM §12 and TAM-E29. The integral of the
unhalved square reaches the fixed wall in the original Cartesian chart.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory Metric Set
open scoped Topology
open SmoothPoincare.MasterTwo
open scoped ContDiff

namespace SmoothPoincare.QAF

local notation "E" => PoleModel
local notation "e" => weightedCartesianTangentBasis
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

private theorem norm_oneForm_wedge_le (α β : Alt 1) :
    ‖α ∧[ℝ] β‖ ≤ 2 * ‖α‖ * ‖β‖ := by
  classical
  have hcard : Fintype.card (Equiv.Perm.ModSumCongr (Fin 1) (Fin 1)) ≤ 2 := by
    have hp : Fintype.card (Equiv.Perm (Fin 1 ⊕ Fin 1)) = 2 := by
      simp [Fintype.card_perm, Fintype.card_sum]
    rw [← hp]
    exact Fintype.card_le_of_surjective
      (Quotient.mk'' : Equiv.Perm (Fin 1 ⊕ Fin 1) → _)
      (fun q => Quotient.inductionOn' q (fun p => ⟨p, rfl⟩))
  have hc : (Fintype.card (Equiv.Perm.ModSumCongr (Fin 1) (Fin 1)) : ℝ) ≤ 2 :=
    by exact_mod_cast hcard
  calc
    _ ≤ _ := norm_wedge_product_le α β (ContinuousLinearMap.mul ℝ ℝ)
    _ ≤ _ := by
      calc
        _ ≤ 2 * (‖ContinuousLinearMap.mul ℝ ℝ‖ * ‖α‖ * ‖β‖) :=
          mul_le_mul_of_nonneg_right hc (by positivity)
        _ ≤ 2 * (1 * ‖α‖ * ‖β‖) := mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_right (ContinuousLinearMap.opNorm_mul_le ℝ ℝ) (norm_nonneg α))
            (norm_nonneg β)) (by norm_num)
        _ = _ := by ring

private theorem one_one_two_wedge_reorder (α β : Alt 1) (F : PoleTwoForm) :
    (α ∧[ℝ] (β ∧[ℝ] F)) = (F ∧[ℝ] (α ∧[ℝ] β)) := by
  have h := wedge_mul_assoc α β F
  have hassoc : (Fin.finAssoc (m := 1) (n := 1) (p := 2)).symm = Equiv.refl (Fin 4) :=
    by ext i; rfl
  rw [hassoc, domDomCongr_refl] at h
  have hcomm := wedge_antisymm (α ∧[ℝ] β) F
  have hflip : (Fin.finAddCongr (m := 2) (n := 2)) = Equiv.refl (Fin 4) :=
    by ext i; rfl
  rw [hflip] at hcomm
  norm_num at hcomm
  exact h.trans hcomm

private theorem tame_transition_pointwise
    (J : E →L[ℝ] E) (F : PoleTwoForm) (α P : Alt 1) {w k : ℝ}
    (hw : 0 ≤ w) (hw₁ : w ≤ 1) (hk : 0 ≤ k) (hnorm : ‖α ∧[ℝ] P‖ ≤ 2 * k)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J)
    (htame : ∀ v ≠ 0, 0 < F ![v, J v]) :
    |(2 * w) * (α ∧[ℝ] (P ∧[ℝ] F)) e| ≤
      4 * k * tameHermitianTraceDensity J F + (48 * k) ^ 2 / 2 * tameMetricVolumeDensity J e +
        (1 / 2) * (w ^ 2 * (F ∧[ℝ] F) e) := by
  let H := tameInvariantPart J F
  let B := tameAntiInvariantPart J F
  let D := α ∧[ℝ] P
  let t := tameHermitianTraceDensity J F
  let ρ := tameMetricVolumeDensity J e
  let n := tameAntiInvariantNormSq J F
  have ht : 0 ≤ t := (tameHermitianTraceDensity_pos J hJ hpos F htame).le
  have hρ : 0 ≤ ρ := (tameMetricVolumeDensity_cart_pos J hJ hpos).le
  obtain ⟨b, hb01, hb23, hbpos⟩ := hpos
  have hn₀ := tameAntiInvariantPart_wedge_square_nonneg J F b hJ hb01 hb23 e hbpos
  have hn : 0 ≤ n := div_nonneg hn₀ hρ
  have hQ : n * ρ ≤ (F ∧[ℝ] F) e := by
    rw [show n * ρ = (B ∧[ℝ] B) e from tameAntiInvariantNormSq_mul_volume J F hJ ⟨b, hb01, hb23, hbpos⟩]
    exact (tame_wedge_square_pos_and_antiInvariant_bound J F b hJ hb01 hb23 htame e hbpos).2
  have hInvariant : |(H ∧[ℝ] D) e| ≤ 2 * k * t :=
    (abs_tameInvariant_wedge_le J F D hJ ⟨b, hb01, hb23, hbpos⟩ htame).trans
      (mul_le_mul_of_nonneg_right hnorm ht)
  have hAntiInvariant : |(B ∧[ℝ] D) e| ≤ 24 * k * Real.sqrt n * ρ := by
    refine (abs_tameAntiInvariant_wedge_le J F D hJ ⟨b, hb01, hb23, hbpos⟩).trans ?_
    have h : 12 * ‖D‖ ≤ 24 * k := by linarith only [hnorm]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h (Real.sqrt_nonneg n)) hρ
  have hsplit : (F ∧[ℝ] D) e = (H ∧[ℝ] D) e + (B ∧[ℝ] D) e := by
    rw [← ContinuousAlternatingMap.add_apply, ← add_wedge,
      show H + B = F from tameInvariantPart_add_antiInvariantPart J F]
  have hH : (2 * w) * (2 * k * t) ≤ 4 * k * t := by
    calc
      _ ≤ (2 * 1) * (2 * k * t) := by gcongr
      _ = _ := by ring
  have hyoung : (2 * w) * (24 * k * Real.sqrt n * ρ) ≤
      (48 * k) ^ 2 / 2 * ρ + (1 / 2) * (w ^ 2 * (F ∧[ℝ] F) e) := by
    have h : (48 * k) * (w * Real.sqrt n) ≤
        (48 * k) ^ 2 / 2 + (w * Real.sqrt n) ^ 2 / 2 := by
      nlinarith only [sq_nonneg (48 * k - w * Real.sqrt n)]
    have hy := mul_le_mul_of_nonneg_right h hρ
    rw [show (w * Real.sqrt n) ^ 2 = w ^ 2 * n by rw [mul_pow, Real.sq_sqrt hn]] at hy
    have hsq := mul_le_mul_of_nonneg_left hQ (sq_nonneg w)
    nlinarith only [hy, hsq]
  rw [abs_mul, abs_of_nonneg (by positivity : 0 ≤ 2 * w), one_one_two_wedge_reorder, hsplit]
  calc
    _ ≤ (2 * w) * (|(H ∧[ℝ] D) e| + |(B ∧[ℝ] D) e|) :=
      mul_le_mul_of_nonneg_left (abs_add_le _ _) (by positivity)
    _ ≤ (2 * w) * (2 * k * t + 24 * k * Real.sqrt n * ρ) :=
      mul_le_mul_of_nonneg_left (add_le_add hInvariant hAntiInvariant) (by positivity)
    _ ≤ _ := by rw [mul_add]; linarith only [hH, hyoung]

private theorem roundShell_isOpen (r R : ℝ) : IsOpen (roundShell r R) :=
  (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)

private theorem compact_closedNormShell (r R : ℝ) :
    IsCompact {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} :=
  (isCompact_closedBall (0 : E) R).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const))
    (fun _ hx => mem_closedBall_zero_iff.mpr hx.2)

private theorem continuousOn_wedge {m n : ℕ} {u : E → Alt m} {v : E → Alt n}
    {S : Set E} (hu : ContinuousOn u S) (hv : ContinuousOn v S) :
    ContinuousOn (fun x => u x ∧[ℝ] v x) S := by
  simp only [← wedge_productL_apply]
  exact ((continuousOn_const (c := wedgeProductL (M := E) (m := m) (n := n)
    (ContinuousLinearMap.mul ℝ ℝ))).clm_apply hu).clm_apply hv

private theorem dyadic_volumeReal_le {S : Set E} {r : ℝ}
    (hr : 0 < r) (hS : S ⊆ roundShell r (2 * r)) :
    volume.real S ≤ 8 * Real.pi ^ 2 * r ^ 4 := by
  have sub : S ⊆ Metric.ball 0 (2 * r) := fun x hx => mem_ball_zero_iff.mpr (hS hx).2
  calc
    _ ≤ volume.real (Metric.ball 0 (2 * r) : Set E) := measureReal_mono sub
    _ = _ := by
      rw [Measure.real, InnerProductSpace.volume_ball_of_dim_even (k := 2) (by simp)]
      norm_num [ENNReal.toReal_mul, ENNReal.toReal_pow, hr.le]
      rw [ENNReal.toReal_ofReal (by positivity)]
      ring

set_option maxHeartbeats 650000 in
/-- Bound the actual transition of the original curvature using the mass of
its Hermitian trace on the subannulus containing the cutoff derivative. The
gauge is smooth on the open dyadic shell. The half-weighted square on the
right extends through all intermediate radii to the original outer wall. -/
theorem abs_integral_dyadic_transition_le_traceMass_add_half_square
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {χ h : E → ℝ} {U : Set E}
    {r R C M L ρmax : ℝ} (hr : 0 < r) (hrR : 2 * r < R) (hU : IsOpen U)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContinuousOn J {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R})
    (hh : ContDiffOn ℝ ∞ h (roundShell r (2 * r))) (hχ : ContDiff ℝ ∞ χ)
    (hχrange : ∀ x ∈ roundShell r (2 * r), χ x ∈ Icc (0 : ℝ) 1)
    (hχsupp : ∀ x ∈ roundShell r (2 * r) \ roundShell (17 * r / 16) (31 * r / 16),
      cartesianGaugeDifferential χ x = 0)
    (hC : 0 ≤ C) (hM : 0 ≤ M) (hρmax : 0 ≤ ρmax)
    (hχnorm : ∀ x ∈ roundShell (17 * r / 16) (31 * r / 16),
      ‖cartesianGaugeDifferential χ x‖ ≤ C / r)
    (hPnorm : ∀ x ∈ roundShell r (2 * r),
      ‖A x - cartesianGaugeDifferential h x‖ ≤ M / r)
    (hρ : ∀ x ∈ roundShell (17 * r / 16) (31 * r / 16), tameMetricVolumeDensity (J x) e ≤ ρmax)
    (hcomplex : ∀ x ∈ roundShell r R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ roundShell r R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell r R, ∀ v ≠ 0, 0 < extDeriv A x ![v, J x v])
    (hmass : (∫ x in roundShell (17 * r / 16) (31 * r / 16),
      tameHermitianTraceDensity (J x) (extDeriv A x)) ≤ L * r ^ 2) :
    |∫ x in roundShell r (2 * r), (2 * χ x) *
      ((cartesianGaugeDifferential χ x) ∧[ℝ]
        ((A x - cartesianGaugeDifferential h x) ∧[ℝ] (extDeriv A x))) e| ≤
      4 * (C * M) * L + 9216 * Real.pi ^ 2 * (C * M) ^ 2 * ρmax +
        (1 / 2) * (∫ x in roundShell r R, χ x ^ 2 * cartesianCurvatureSquareDensity A x) := by
  let K : Set E := {x | r ≤ ‖x‖ ∧ ‖x‖ ≤ R}
  let S := roundShell (17 * r / 16) (31 * r / 16)
  let T := roundShell r (2 * r)
  let W := roundShell r R
  let k := C * M / r ^ 2
  let F := extDeriv A
  let τ x := tameHermitianTraceDensity (J x) (F x)
  let Q x := χ x ^ 2 * cartesianCurvatureSquareDensity A x
  let g x := (2 * χ x) *
    ((cartesianGaugeDifferential χ x) ∧[ℝ] ((A x - cartesianGaugeDifferential h x) ∧[ℝ] (F x))) e
  let loss := (48 * k) ^ 2 / 2 * ρmax
  have hk : 0 ≤ k := by dsimp [k]; positivity
  have hloss : 0 ≤ loss := by dsimp [loss]; positivity
  have hS : MeasurableSet S := (roundShell_isOpen _ _).measurableSet
  have hT : IsOpen T := roundShell_isOpen _ _
  have hW : MeasurableSet W := (roundShell_isOpen _ _).measurableSet
  have hST : S ⊆ T := fun _ hx => ⟨by linarith [hx.1], by linarith [hx.2]⟩
  have hTW : T ⊆ W := fun _ hx => ⟨hx.1, hx.2.trans hrR⟩
  have hWK : W ⊆ K := fun _ hx => ⟨hx.1.le, hx.2.le⟩
  have hSK := hST.trans (hTW.trans hWK)
  have hK : IsCompact K := compact_closedNormShell _ _
  have hF := (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn
  have hτ : IntegrableOn τ S volume :=
    ((continuous_tameHermitianTraceDensity.comp_continuousOn
      (hJ.prodMk (hF.mono hKU))).integrableOn_compact hK).mono_set hSK
  have hQ : IntegrableOn Q W volume := by
    have hwedge : ContinuousOn (fun x => F x ∧[ℝ] F x) U :=
      continuousOn_wedge hF hF
    have hc : ContinuousOn (cartesianCurvatureSquareDensity A) U :=
      (ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp_continuousOn hwedge
    exact (((hχ.continuous.continuousOn.pow 2).mul (hc.mono hKU)).integrableOn_compact hK).mono_set hWK
  have hQ₀ (x : E) (hx : x ∈ W) : 0 ≤ Q x := by
    obtain ⟨b, h1, h3, hd⟩ := hpos x hx
    exact mul_nonneg (sq_nonneg _)
      (tame_wedge_square_pos_and_antiInvariant_bound (J x) (F x) b (hcomplex x hx)
        h1 h3 (htame x hx) e hd).1.le
  have hg : IntegrableOn (fun x => |g x|) S volume := by
    let Kₛ : Set E := {x | 17 * r / 16 ≤ ‖x‖ ∧ ‖x‖ ≤ 31 * r / 16}
    have hKₛT : Kₛ ⊆ T := fun _ hx => ⟨by linarith [hx.1], by linarith [hx.2]⟩
    have hKₛU := hKₛT.trans (hTW.trans (hWK.trans hKU))
    have hKS : IsCompact Kₛ := compact_closedNormShell _ _
    have hdc : ContinuousOn (cartesianGaugeDifferential χ) Kₛ :=
      (cartesianGaugeDifferential_contDiffOn isOpen_univ hχ.contDiffOn).continuousOn.mono
        (subset_univ Kₛ)
    have hdh : ContinuousOn (cartesianGaugeDifferential h) Kₛ :=
      (cartesianGaugeDifferential_contDiffOn hT hh).continuousOn.mono hKₛT
    have hp := (hA.continuousOn.mono hKₛU).sub hdh
    have hf := hF.mono hKₛU
    have hχc := hχ.continuous.continuousOn (s := Kₛ)
    have hinner : ContinuousOn (fun x => (A x - cartesianGaugeDifferential h x) ∧[ℝ] F x) Kₛ :=
      continuousOn_wedge hp hf
    have houter : ContinuousOn
        (fun x => cartesianGaugeDifferential χ x ∧[ℝ]
          ((A x - cartesianGaugeDifferential h x) ∧[ℝ] F x)) Kₛ :=
      continuousOn_wedge hdc hinner
    have htop := (ContinuousAlternatingMap.apply ℝ E ℝ e).continuous.comp_continuousOn houter
    have hc : ContinuousOn (fun x => |g x|) Kₛ :=
      continuous_abs.comp_continuousOn ((continuousOn_const.mul hχc).mul htop)
    exact (hc.integrableOn_compact hKS).mono_set (fun _ hx => ⟨hx.1.le, hx.2.le⟩)
  have hpoint (x : E) (hx : x ∈ S) : |g x| ≤ 4 * k * τ x + loss + (1 / 2) * Q x := by
    have hxT := hST hx
    have hxW := hTW hxT
    have hn : ‖cartesianGaugeDifferential χ x ∧[ℝ] (A x - cartesianGaugeDifferential h x)‖ ≤ 2 * k := by
      calc
        _ ≤ _ := norm_oneForm_wedge_le _ _
        _ ≤ 2 * (C / r) * (M / r) :=
          mul_le_mul (mul_le_mul_of_nonneg_left (hχnorm x hx) (by norm_num)) (hPnorm x hxT)
            (norm_nonneg _) (by positivity)
        _ = _ := by dsimp [k]; field_simp [hr.ne']
    have hlocal := tame_transition_pointwise (J x) (F x) (cartesianGaugeDifferential χ x)
      (A x - cartesianGaugeDifferential h x) (hχrange x hxT).1 (hχrange x hxT).2 hk hn
      (hcomplex x hxW) (hpos x hxW) (htame x hxW)
    have hρloss : (48 * k) ^ 2 / 2 * tameMetricVolumeDensity (J x) e ≤ loss :=
      mul_le_mul_of_nonneg_left (hρ x hx) (by positivity)
    exact hlocal.trans (add_le_add (add_le_add le_rfl hρloss) le_rfl)
  have hlocalize : (∫ x in T, g x) = ∫ x in S, g x := by
    refine setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hT.measurableSet hST ?_
    intro x hx
    simp [g, hχsupp x hx, ← wedge_productL_apply]
  have hQi := hQ.mono_set (hST.trans hTW)
  have hconst : IntegrableOn (fun _ : E => loss) S volume :=
    integrableOn_const (measure_ne_top_of_subset hST (by
      have hsub : T ⊆ Metric.ball 0 (2 * r) := fun _ hx => mem_ball_zero_iff.mpr hx.2
      exact measure_ne_top_of_subset hsub (measure_ball_lt_top.ne)))
  have hmass' : 4 * k * (∫ x in S, τ x) ≤ 4 * (C * M) * L := by
    calc
      _ ≤ 4 * k * (L * r ^ 2) := mul_le_mul_of_nonneg_left hmass (by positivity)
      _ = _ := by dsimp [k]; field_simp [hr.ne']
  have hvolume : volume.real S * loss ≤ 9216 * Real.pi ^ 2 * (C * M) ^ 2 * ρmax := by
    calc
      _ ≤ (8 * Real.pi ^ 2 * r ^ 4) * loss :=
        mul_le_mul_of_nonneg_right (dyadic_volumeReal_le hr hST) hloss
      _ = _ := by dsimp [loss, k]; field_simp [hr.ne']; ring
  have hbulk : (1 / 2) * (∫ x in S, Q x) ≤ (1 / 2) * (∫ x in W, Q x) := by
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    exact setIntegral_mono_set hQ ((ae_restrict_mem hW).mono hQ₀)
      (Filter.Eventually.of_forall fun _ hx => hTW (hST hx))
  change |∫ x in T, g x| ≤ _
  rw [hlocalize]
  calc
    _ ≤ ∫ x in S, |g x| := abs_integral_le_integral_abs
    _ ≤ ∫ x in S, 4 * k * τ x + loss + (1 / 2) * Q x :=
      setIntegral_mono_on hg (((hτ.const_mul (4 * k)).add hconst).add (hQi.const_mul (1 / 2))) hS hpoint
    _ = 4 * k * (∫ x in S, τ x) + volume.real S * loss + (1 / 2) * (∫ x in S, Q x) := by
      have hτ' : IntegrableOn (fun x => 4 * k * τ x) S volume := hτ.const_mul _
      have hsum : IntegrableOn (fun x => 4 * k * τ x + loss) S volume := hτ'.add hconst
      have hQ' : IntegrableOn (fun x => (1 / 2) * Q x) S volume := hQi.const_mul _
      rw [integral_add hsum hQ', integral_add hτ' hconst]
      simp only [integral_const_mul, setIntegral_const, smul_eq_mul]
    _ ≤ _ := add_le_add (add_le_add hmass' hvolume) hbulk

/-- For the fixed smooth dyadic radial cutoff, the local trace mass and the
scaled gauge norm give an explicit bound independent of the shell radius.
The Hermitian volume comparison is taken in the same fixed coordinates. -/
theorem abs_dyadicCutoffTransition_sub_gauge_le_traceMass_add_half_square
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {h : E → ℝ} {U : Set E}
    {r R M L ρmax : ℝ} (hr : 0 < r) (hrR : 2 * r < R) (hU : IsOpen U)
    (hKU : {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContinuousOn J {x : E | r ≤ ‖x‖ ∧ ‖x‖ ≤ R})
    (hh : ContDiffOn ℝ ∞ h (roundShell r (2 * r))) (hM : 0 ≤ M) (hρmax : 0 ≤ ρmax)
    (hPnorm : ∀ x ∈ roundShell r (2 * r),
      ‖A x - cartesianGaugeDifferential h x‖ ≤ M / r)
    (hρ : ∀ x ∈ roundShell (17 * r / 16) (31 * r / 16), tameMetricVolumeDensity (J x) e ≤ ρmax)
    (hcomplex : ∀ x ∈ roundShell r R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ roundShell r R, HasPositivePairedBasis (J x))
    (htame : ∀ x ∈ roundShell r R, ∀ v ≠ 0, 0 < extDeriv A x ![v, J x v])
    (hmass : (∫ x in roundShell (17 * r / 16) (31 * r / 16),
      tameHermitianTraceDensity (J x) (extDeriv A x)) ≤ L * r ^ 2) :
    |dyadicCutoffTransition hr A (A - cartesianGaugeDifferential h)| ≤
      8 * M * L + 36864 * Real.pi ^ 2 * M ^ 2 * ρmax +
        (1 / 2) * (∫ x in roundShell r R,
          dyadicRadialCutoff hr x ^ 2 * cartesianCurvatureSquareDensity A x) := by
  have hχsupp : ∀ x ∈ roundShell r (2 * r) \ roundShell (17 * r / 16) (31 * r / 16),
      cartesianGaugeDifferential (dyadicRadialCutoff hr) x = 0 := by
    intro x hx
    obtain ⟨c, hc⟩ : ∃ c : ℝ, dyadicRadialCutoff hr =ᶠ[𝓝 x] fun _ => c := by
      by_cases hleft : ‖x‖ ≤ 17 * r / 16
      · refine ⟨0, ?_⟩
        filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds
          (show ‖x‖ < 9 * r / 8 by linarith)] with y hy
        exact dyadicCutoff_eq_zero hr (le_of_lt (show ‖y‖ < 9 * r / 8 from hy))
      · have hright : 31 * r / 16 ≤ ‖x‖ :=
          le_of_not_gt fun h => hx.2 ⟨lt_of_not_ge hleft, h⟩
        refine ⟨1, ?_⟩
        filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds
          (show 15 * r / 8 < ‖x‖ by linarith)] with y hy
        exact dyadicCutoff_eq_one hr (le_of_lt (show 15 * r / 8 < ‖y‖ from hy))
    rw [cartesianGaugeDifferential_eq_fderiv, hc.fderiv_eq, fderiv_const_apply]
    exact (ofSubsingletonLIE (0 : Fin 1)).map_zero
  have he := abs_integral_dyadic_transition_le_traceMass_add_half_square
    (χ := dyadicRadialCutoff hr) (C := 2) hr hrR hU hKU hA hJ hh (dyadicRadialCutoff_contDiff hr)
    (fun x _ => dyadicCutoff_mem_Icc hr ‖x‖) hχsupp (by norm_num) hM hρmax
    (fun x _ => dyadicRadialCutoff_differential_norm_le hr x) hPnorm hρ hcomplex hpos htame hmass
  have hcoeff : 4 * (2 * M) * L + 9216 * Real.pi ^ 2 * (2 * M) ^ 2 * ρmax =
      8 * M * L + 36864 * Real.pi ^ 2 * M ^ 2 * ρmax := by ring
  rw [hcoeff] at he
  exact he

end SmoothPoincare.QAF
