import SmoothPoincare.QAF.TameCoefficientMass
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls

/-! # An annular scalar gauge bounds the Hermitian mass on the cutoff transition

For Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E05, checkout 54ac9cca2b03. TAM §12 uses the fundamental form of the
original smooth structure. Its derivative is included in the test below.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "Alt" k => V [⋀^Fin k]→L[ℝ] ℝ
local notation "e" => weightedCartesianTangentBasis

private theorem trace_eq_wedge_fundamental (J : V →L[ℝ] V) (F : Alt 2)
    (hc : ∀ v, J (J v) = -v) (hp : HasPositivePairedBasis J) :
    tameHermitianTraceDensity J F = (F ∧[ℝ] tameFundamentalForm J) e := by
  obtain ⟨b,h1,h3,hd,hb⟩ := exists_tameUnitaryBasis J hc hp
  have ht := tameHermitianTraceDensity_eq_trace_mul_volume J hc F b h1 h3 hb hd
  have h10 : J (b 1) = -b 0 := h1 ▸ hc (b 0)
  have hneg (u v : V) : tameMetric J (-u) v = -tameMetric J u v := by
    change (tameMetricBilin J (-u)) v = _
    rw [map_neg, LinearMap.neg_apply]
  let D := F ∧[ℝ] tameFundamentalForm J
  have he : D e = D b * b.det e :=
    congrArg (fun k : V [⋀^Fin 4]→ₗ[ℝ] ℝ => k e) (D.toAlternatingMap.eq_smul_basis_det b)
  rw [ht, tameMetricVolumeDensity_eq_det J b hb e hd, he]
  dsimp only [D]
  rw [tame_wedge_apply_basis]
  have hpair (i j : Fin 4) (h : J (b i) = b j) :
      tameInvariantPart J F ![b i, b j] = F ![b i, b j] := by
    rw [← h, tameInvariantPart_apply_pair J F hc]
  simp [tameFundamentalForm_apply J hc, h1, h3, h10, hneg, hb, hpair 0 1 h1, hpair 2 3 h3]

private theorem exists_shellTest :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ r : ℝ, 0 < r → ∃ η : V → ℝ, ContDiff ℝ ∞ η ∧
      (∀ x, η x ∈ Icc 0 1) ∧ (∀ x, ‖fderiv ℝ η x‖ ≤ C / r) ∧
      (∀ x, 17*r/16 ≤ ‖x‖ → ‖x‖ ≤ 31*r/16 → η x = 1) ∧
      (∀ x, ‖x‖ ≤ 65*r/64 ∨ 127*r/64 ≤ ‖x‖ → η x = 0) := by
  let S := roundShell (65/64) (127/64)
  let K := {x : V | 17/16 ≤ ‖x‖ ∧ ‖x‖ ≤ 31/16}
  have ho : IsOpen S := (isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)
  have hc : IsClosed K := (isClosed_le continuous_const continuous_norm).inter
    (isClosed_le continuous_norm continuous_const)
  have hsub : K ⊆ S := fun x hx => ⟨lt_of_lt_of_le (by norm_num) hx.1,
    lt_of_le_of_lt hx.2 (by norm_num)⟩
  obtain ⟨b,hb,hunit,hsupp,hone⟩ := exists_contDiff_support_eq_eq_one_iff
    (n := ⊤) ho hc hsub
  have hcompact : HasCompactSupport b := by
    apply (isCompact_closedBall (0:V) 2).of_isClosed_subset isClosed_closure
    change closure (Function.support b) ⊆ _
    rw [hsupp]
    exact closure_minimal (fun x hx => mem_closedBall_zero_iff.mpr
      (le_trans hx.2.le (by norm_num))) isClosed_closedBall
  obtain ⟨C,hC⟩ := (hcompact.fderiv (𝕜 := ℝ)).exists_bound_of_continuous
    ((hb.of_le (show (1 : ℕ∞ω) ≤ ∞ by simp)).continuous_fderiv one_ne_zero)
  refine ⟨max C 0, le_max_right _ _, fun r hr => ?_⟩
  let L : V →L[ℝ] V := r⁻¹ • ContinuousLinearMap.id ℝ V
  have hL (x : V) : ‖L x‖ = ‖x‖ / r := by simp [L, norm_smul, abs_of_pos hr, div_eq_inv_mul]
  refine ⟨b ∘ L, hb.comp L.contDiff, fun x => hunit ⟨_, rfl⟩, fun x => ?_, fun x hlo hhi => ?_,
    fun x h => ?_⟩
  · rw [fderiv_comp x (hb.differentiable (by simp) _) L.differentiableAt, L.fderiv,
      div_eq_mul_inv]
    apply (ContinuousLinearMap.opNorm_comp_le _ _).trans
    apply mul_le_mul ((hC _).trans (le_max_left C 0)) _ (norm_nonneg _) (le_max_right _ _)
    rw [show ‖L‖ = ‖r⁻¹‖ * ‖ContinuousLinearMap.id ℝ V‖ from norm_smul _ _,
      Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr)]
    exact mul_le_of_le_one_right (inv_nonneg.mpr hr.le) ContinuousLinearMap.norm_id_le
  · apply (hone _).mp
    change 17/16 ≤ ‖L x‖ ∧ ‖L x‖ ≤ 31/16
    rw [hL, le_div_iff₀ hr, div_le_iff₀ hr]
    constructor <;> linarith
  · change b (L x) = 0
    apply Function.notMem_support.mp
    rw [hsupp]
    change ¬(65/64 < ‖L x‖ ∧ ‖L x‖ < 127/64)
    rw [hL, lt_div_iff₀ hr, div_lt_iff₀ hr]
    rintro ⟨a,b'⟩
    rcases h with h | h <;> linarith

private theorem deriv_one_wedge_two {P : V → Alt 1} {T : V → Alt 2} {x : V}
    (hP : DifferentiableAt ℝ P x) (hT : DifferentiableAt ℝ T x) :
    extDeriv (fun y => P y ∧[ℝ] T y) x =
      ((extDeriv P x) ∧[ℝ] T x) - (P x ∧[ℝ] (extDeriv T x)) := by
  have h := DifferentialForm.extDeriv_wedge_at P T hP hT
  have a : finCongr (Nat.add_assoc 1 2 1) = Equiv.refl (Fin 4) := by ext i; rfl
  have b : Fin.finAddFlipAssoc (m := 1) (p := 1) (n := 2) = Equiv.refl (Fin 4) := by ext i; rfl
  rw [a,b,domDomCongr_refl, domDomCongr_refl] at h
  simpa [sub_eq_add_neg] using h

private theorem wedge_one_three_bound :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (P : Alt 1) (T : Alt 3), ‖(P ∧[ℝ] T) e‖ ≤ C * ‖P‖ * ‖T‖ := by
  let q : ℝ := Fintype.card (Equiv.Perm.ModSumCongr (Fin 1) (Fin 3))
  let m := ContinuousLinearMap.mul ℝ ℝ
  refine ⟨q * ‖m‖ * ∏ i, ‖e i‖, by positivity, fun P T => ?_⟩
  calc
    _ ≤ ‖P ∧[ℝ] T‖ * ∏ i, ‖e i‖ := (P ∧[ℝ] T).le_opNorm _
    _ ≤ (q * (‖m‖ * ‖P‖ * ‖T‖)) * ∏ i, ‖e i‖ :=
      mul_le_mul_of_nonneg_right (norm_wedge_product_le P T m) (by positivity)
    _ = _ := by ring

set_option backward.isDefEq.respectTransparency false in
set_option maxHeartbeats 600000 in
/-- A primitive bounded by M/r on the open dyadic annulus controls the
Hermitian mass on its compactly contained transition. The constant is uniform
in the radius and the primitive; the smooth structure and wall stay fixed. -/
theorem exists_uniform_dyadic_transition_trace_bound
    {J : V → V →L[ℝ] V} {W : Set V} {R M : ℝ}
    (hW : IsOpen W) (hJ : ContDiffOn ℝ ∞ J W) (hdom : closedBall 0 R ⊆ W)
    (hM : 0 ≤ M) :
    ∃ L : ℝ, 0 ≤ L ∧ ∀ (r : ℝ), 0 < r → r ≤ 1 → 2*r ≤ R →
      ∀ (P : V → Alt 1), ContDiffOn ℝ ∞ P (roundShell r (2*r)) →
      (∀ x ∈ roundShell r (2*r), ‖P x‖ ≤ M/r) →
      (∀ x ∈ roundShell r (2*r), ∀ v, J x (J x v) = -v) →
      (∀ x ∈ roundShell r (2*r), HasPositivePairedBasis (J x)) →
      (∀ x ∈ roundShell r (2*r), ∀ v ≠ 0, 0 < extDeriv P x ![v,J x v]) →
      (∫ x in roundShell (17*r/16) (31*r/16),
        tameHermitianTraceDensity (J x) (extDeriv P x)) ≤ L*r^2 := by
  let Ω := fun x => tameFundamentalForm (J x)
  have hΩ : ContDiffOn ℝ ∞ Ω W := tameFundamentalForm.contDiff.comp_contDiffOn hJ
  obtain ⟨a,ha⟩ := (isCompact_closedBall (0:V) R).exists_bound_of_continuousOn
    (hΩ.continuousOn.mono hdom)
  obtain ⟨b,hb⟩ := (isCompact_closedBall (0:V) R).exists_bound_of_continuousOn
    ((hΩ.continuousOn_fderiv_of_isOpen hW (by simp)).mono hdom)
  obtain ⟨k,hk,htest⟩ := exists_shellTest
  obtain ⟨c,hc,hwedge⟩ := wedge_one_three_bound
  let D := 3*(max b 0 + k * max a 0)
  have hD : 0 ≤ D := by dsimp [D]; positivity
  let B := c*M*D
  have hB : 0 ≤ B := mul_nonneg (mul_nonneg hc hM) hD
  refine ⟨8 * Real.pi^2 * B, by positivity, fun r hr hr1 hrR P hP hbound hj hp ht => ?_⟩
  obtain ⟨η,hη,hunit,hgrad,hone,hzero⟩ := htest r hr
  let S := roundShell r (2*r)
  let X := roundShell (65*r/64) (127*r/64)
  let Y := roundShell (17*r/16) (31*r/16)
  let K := {x : V | 65*r/64 ≤ ‖x‖ ∧ ‖x‖ ≤ 127*r/64}
  have hXo : IsOpen X := (isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)
  have hSo : IsOpen S := (isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)
  have hKs : K ⊆ S := fun x hx => ⟨lt_of_lt_of_le (by linarith) hx.1,
    lt_of_le_of_lt hx.2 (by linarith)⟩
  have hXK : X ⊆ K := fun _ hx => ⟨hx.1.le,hx.2.le⟩
  have hYX : Y ⊆ X := fun _ hx => ⟨lt_trans (by linarith) hx.1, lt_trans hx.2 (by linarith)⟩
  have hwall : S ⊆ closedBall (0:V) R := fun _ hx => mem_closedBall_zero_iff.mpr (hx.2.le.trans hrR)
  have hKc : IsCompact K := (isCompact_closedBall (0:V) R).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const))
    (hKs.trans hwall)
  have hDΩ := hΩ.mono (hwall.trans hdom)
  let T := fun x => η x • Ω x
  have hT : ContDiffOn ℝ ∞ T S := hη.contDiffOn.smul hDΩ
  let β := fun x => P x ∧[ℝ] T x
  have hβ : ContDiffOn ℝ ∞ β S := DifferentialForm.contDiffOn_wedge_product_infty P T hP hT
  let τ := fun x => tameHermitianTraceDensity (J x) (extDeriv P x)
  let w := fun x => η x * τ x
  let z := fun x => (P x ∧[ℝ] extDeriv T x) e
  have hzpos (x : V) (hx : x ∈ S) : 0 ≤ w x :=
    mul_nonneg (hunit x).1 (tameHermitianTraceDensity_pos _ (hj x hx) (hp x hx) _ (ht x hx)).le
  have hJc : ContinuousOn J S := hJ.continuousOn.mono (hwall.trans hdom)
  have hFc : ContinuousOn (extDeriv P) S :=
    (DifferentialForm.contDiffOn_extDeriv_infty P hP hSo).continuousOn
  have hJF : ContinuousOn (fun x => (J x, extDeriv P x)) S := hJc.prodMk hFc
  have hτ : ContinuousOn τ S := by
    change ContinuousOn (fun x : V =>
      (fun t : (V →L[ℝ] V) × PoleTwoForm => tameHermitianTraceDensity t.1 t.2)
        (J x, extDeriv P x)) S
    exact continuous_tameHermitianTraceDensity.comp_continuousOn' hJF
  have hwc : ContinuousOn w S := (hη.continuous.continuousOn (s := S)).mul hτ
  have hzc : ContinuousOn z S := (ContinuousAlternatingMap.apply ℝ V ℝ e).continuous.comp_continuousOn'
    (DifferentialForm.contDiffOn_wedge_product_infty P (extDeriv T) hP
      (DifferentialForm.contDiffOn_extDeriv_infty T hT hSo)).continuousOn
  have hwi : IntegrableOn w X volume := ((hwc.mono hKs).integrableOn_compact hKc).mono_set hXK
  have hzi : IntegrableOn z X volume := ((hzc.mono hKs).integrableOn_compact hKc).mono_set hXK
  have hflux (s : ℝ) (hz : ∀ x, ‖x‖ = s → η x = 0) : outwardRoundFlux β s = 0 := by
    have heq : EqOn β 0 (sphere 0 s) := by
      intro x hx
      simp [β,T,hz x (mem_sphere_zero_iff_norm.mp hx),← wedge_productL_apply]
    rw [outwardRoundFlux_congr heq]
    simp [outwardRoundFlux,cartesianFluxCoefficient]
  have hstokes := integral_roundShell_extDeriv_eq_outwardFlux_sub hSo
    (show 0 < 65*r/64 by linarith) (show 65*r/64 < 127*r/64 by linarith) hKs hβ
  rw [hflux _ (fun x hx => hzero x (.inr hx.ge)), hflux _ (fun x hx => hzero x (.inl hx.le)),
    sub_self] at hstokes
  have hparts : (∫ x in X, w x) = ∫ x in X, z x := by
    apply sub_eq_zero.mp
    rw [← integral_sub hwi hzi, ← hstokes]
    apply setIntegral_congr_fun hXo.measurableSet
    intro x hx
    have hs := hKs (hXK hx)
    have hder := deriv_one_wedge_two ((hP.contDiffAt (hSo.mem_nhds hs)).differentiableAt (by simp))
      ((hT.contDiffAt (hSo.mem_nhds hs)).differentiableAt (by simp))
    change η x * tameHermitianTraceDensity (J x) (extDeriv P x) - _ = extDeriv β x e
    rw [trace_eq_wedge_fundamental _ _ (hj x hs) (hp x hs)]
    change _ = (extDeriv (fun y => P y ∧[ℝ] T y) x) e
    rw [hder]
    simp only [ContinuousAlternatingMap.sub_apply,T,Ω,wedge_smul,
      ContinuousAlternatingMap.smul_apply,smul_eq_mul,z]
  have htestbound (x : V) (hx : x ∈ S) : ‖extDeriv T x‖ ≤ D/r := by
    have hdx := (hDΩ.contDiffAt (hSo.mem_nhds hx)).differentiableAt (by simp)
    have hηx : ‖η x‖ ≤ 1 := by simpa [Real.norm_eq_abs,abs_of_nonneg (hunit x).1] using (hunit x).2
    have dΩ := (hb x (hwall hx)).trans (le_max_left b 0)
    have Ωx := (ha x (hwall hx)).trans (le_max_left a 0)
    have hdT : ‖fderiv ℝ T x‖ ≤ max b 0 + k/r * max a 0 := by
      rw [show fderiv ℝ T x = _ from fderiv_fun_smul (hη.differentiable (by simp) x) hdx]
      apply (norm_add_le (η x • fderiv ℝ Ω x) ((fderiv ℝ η x).smulRight (Ω x))).trans
      rw [ContinuousLinearMap.norm_smulRight_apply]
      exact add_le_add ((ContinuousLinearMap.opNorm_smul_le (η x) (fderiv ℝ Ω x)).trans
        (by simpa using mul_le_mul hηx dΩ (norm_nonneg _) (by positivity)))
        (mul_le_mul (hgrad x) Ωx (norm_nonneg _) (by positivity))
    calc
      ‖extDeriv T x‖ ≤ 3 * ‖fderiv ℝ T x‖ := by
        convert norm_alternatizeUncurryFin_le (fderiv ℝ T x) using 1 <;> norm_num [extDeriv]
      _ ≤ 3 * (max b 0 + k/r * max a 0) := by linarith only [hdT]
      _ ≤ D / r := by
        rw [le_div_iff₀ hr]
        dsimp [D]
        have hh := mul_le_mul_of_nonneg_left hr1 (le_max_right b 0)
        field_simp
        nlinarith
  have hsize (x : V) (hx : x ∈ X) : z x ≤ B/r^2 := by
    have hs := hKs (hXK hx)
    calc
      z x ≤ ‖z x‖ := le_abs_self _
      _ ≤ c*‖P x‖*‖extDeriv T x‖ := hwedge _ _
      _ ≤ c*(M/r)*(D/r) := mul_le_mul
        (mul_le_mul_of_nonneg_left (hbound x hs) hc) (htestbound x hs)
        (norm_nonneg _) (by positivity)
      _ = B/r^2 := by dsimp [B]; ring
  have hball : X ⊆ ball (0:V) (2*r) := fun _ hx => mem_ball_zero_iff.mpr (hKs (hXK hx)).2
  have hvol : volume.real X ≤ 8*Real.pi^2*r^4 := by
    apply (measureReal_mono hball).trans_eq
    rw [Measure.real, InnerProductSpace.volume_ball_of_dim_even (k := 2) (by simp)]
    simp only [ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal (show 0 ≤ 2*r by positivity),
      ENNReal.toReal_ofReal (by positivity : 0 ≤ Real.pi^2 / (Nat.factorial 2 : ℝ))]
    norm_num
    ring
  have hfinite : volume X < ⊤ := lt_of_le_of_lt (measure_mono hball) measure_ball_lt_top
  calc
    (∫ x in Y, τ x) = ∫ x in Y, w x := by
      apply setIntegral_congr_fun ((isOpen_lt continuous_const continuous_norm).inter
        (isOpen_lt continuous_norm continuous_const)).measurableSet
      intro x hx
      simp [w, hone x hx.1.le hx.2.le]
    _ ≤ ∫ x in X, w x := setIntegral_mono_set hwi (by
      filter_upwards [ae_restrict_mem (μ := volume) hXo.measurableSet] with x hx
      exact hzpos x (hKs (hXK hx))) (Filter.Eventually.of_forall hYX)
    _ = ∫ x in X, z x := hparts
    _ ≤ ∫ _ in X, B/r^2 := setIntegral_mono_on hzi (integrableOn_const hfinite.ne)
      hXo.measurableSet hsize
    _ ≤ (8*Real.pi^2*r^4)*(B/r^2) := by
      rw [setIntegral_const, smul_eq_mul]
      exact mul_le_mul_of_nonneg_right hvol (by positivity)
    _ = _ := by field_simp

end SmoothPoincare.QAF
