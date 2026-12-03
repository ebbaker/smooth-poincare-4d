import SmoothPoincare.QAF.TameHermitianDensity
import SmoothPoincare.QAF.TameRadialCutoff

/-! # Hermitian trace bound in any paired unitary frame

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
QAF-F14-E07, checkout `ef772fc2f015`. Effective serving settings are unavailable.
The pointwise input is the trace estimate in master R04 (SHA-256 prefix
`0f371b2609f1`). The real frame is ordered as two complex pairs.
-/

noncomputable section

open ContinuousAlternatingMap Module SmoothPoincare.MasterTwo
open scoped InnerProductSpace

namespace SmoothPoincare.QAF

/-- The actual invariant component of a taming form wedges with any form
bounded below by `c` on metric-unit complex lines to give at least `c` times
its Hermitian trace in a paired unitary basis. Mixed Hermitian coefficients are allowed. -/
theorem tameInvariantPart_trace_le_wedge
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (F D : PoleTwoForm) (hF : ∀ v ≠ 0, 0 < F ![v, J v])
    (b : Basis (Fin 4) ℝ PoleModel)
    (h01 : J (b 0) = b 1) (h23 : J (b 2) = b 3)
    (hb : ∀ i j, tameMetric J (b i) (b j) = if i = j then 1 else 0)
    {c : ℝ} (hD : ∀ v, c * tameMetric J v v ≤ D ![v, J v]) :
    let H := tameInvariantPart J F
    c * (H ![b 0, b 1] + H ![b 2, b 3]) ≤ (H ∧[ℝ] D) b := by
  let H := tameInvariantPart J F
  let a := H ![b 0, b 1]
  let d := H ![b 2, b 3]
  let p := H ![b 0, b 2]
  let q := H ![b 0, b 3]
  let r := d - (p ^ 2 + q ^ 2) / a
  have ha : 0 < a := by
    change 0 < H ![b 0, b 1]
    rw [← h01, tameInvariantPart_apply_pair J F hJ]
    exact hF _ (b.ne_zero 0)
  have hdpos : 0 < b.det b := by rw [b.det_self]; norm_num
  have hdet := tameInvariantPart_wedge_square_pos J F b hJ h01 h23 hF b hdpos
  dsimp only at hdet
  rw [tameInvariantPart_wedge_square J F b hJ h01 h23] at hdet
  change 0 < 2 * (a * d - p ^ 2 - q ^ 2) at hdet
  have hr : 0 < r := by
    change 0 < d - (p ^ 2 + q ^ 2) / a
    apply sub_pos.mpr
    apply (div_lt_iff₀ ha).mpr
    linarith only [hdet]
  -- Complete the Hermitian square using two decomposable covector wedges.
  let e (i : Fin 4) := (b.coord i).toContinuousLinearMap
  let α := e 0 + (q / a) • e 2 + (-(p / a)) • e 3
  let β := e 2
  have hα0 : α (b 0) = 1 := by simp [α, e, Basis.coord_apply]
  have hα1 : α (b 1) = 0 := by simp [α, e, Basis.coord_apply]
  have hα2 : α (b 2) = q / a := by simp [α, e, Basis.coord_apply]
  have hα3 : α (b 3) = -(p / a) := by simp [α, e, Basis.coord_apply]
  have hβ0 : β (b 0) = 0 := by simp [β, e, Basis.coord_apply]
  have hβ1 : β (b 1) = 0 := by simp [β, e, Basis.coord_apply]
  have hβ2 : β (b 2) = 1 := by simp [β, e, Basis.coord_apply]
  have hβ3 : β (b 3) = 0 := by simp [β, e, Basis.coord_apply]
  have hj10 : J (b 1) = -b 0 := h01 ▸ hJ (b 0)
  have hj32 : J (b 3) = -b 2 := h23 ▸ hJ (b 2)
  obtain ⟨h13, h12⟩ := tameInvariant_coordinates J F b hJ h01 h23
  change H ![b 1, b 3] = p at h13
  change H ![b 1, b 2] = -q at h12
  have hsplit : (H ∧[ℝ] D) b =
      a * (D ∧[ℝ] tameRadialCutoffForm J α) b + r * (D ∧[ℝ] tameRadialCutoffForm J β) b := by
    simp only [tame_wedge_apply_basis, h13, h12, tameRadialCutoffForm_apply,
      h01, h23, hj10, hj32, map_neg, hα0, hα1, hα2, hα3, hβ0, hβ1, hβ2, hβ3]
    dsimp only [a, d, p, q, r]
    have ha' : H ![b 0, b 1] ≠ 0 := ha.ne'
    field_simp [ha']
    ring
  let w := tameRadialCutoffVector α b
  let z := tameRadialCutoffVector β b
  have hw : w = (q / a) • b 0 + (p / a) • b 1 + (-1 : ℝ) • b 2 := by
    simp [w, tameRadialCutoffVector, hα0, hα1, hα2, hα3]
  have hz : z = b 0 := by simp [z, tameRadialCutoffVector, hβ0, hβ1, hβ2, hβ3]
  have hgw : tameMetric J w w = 1 + (p / a) ^ 2 + (q / a) ^ 2 := by
    rw [hw]
    simp [hb, smul_eq_mul]
    ring
  have hgz : tameMetric J z z = 1 := by rw [hz, hb]; simp
  change c * (a + d) ≤ (H ∧[ℝ] D) b
  rw [hsplit, tameRadialCutoff_wedge_eq_complexLine J hJ α D b h01 h23,
    tameRadialCutoff_wedge_eq_complexLine J hJ β D b h01 h23]
  change c * (a + d) ≤ a * D ![w, J w] + r * D ![z, J z]
  calc
    c * (a + d) = a * (c * tameMetric J w w) + r * (c * tameMetric J z z) := by
      rw [hgw, hgz]
      dsimp only [r]
      field_simp [ha.ne']
      ring
    _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left (hD w) ha.le)
      (mul_le_mul_of_nonneg_left (hD z) hr.le)

/-- The averaged metric's fundamental form, represented as a continuous
linear map of the endomorphism in the fixed real coordinates. -/
def tameFundamentalForm : (PoleModel →L[ℝ] PoleModel) →L[ℝ] PoleTwoForm :=
  let toForm := (ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ)
    (0 : Fin 1)).toContinuousLinearMap
  let innerToForm := toForm.comp (innerSL ℝ (E := PoleModel))
  (1 / 2 : ℝ) • (alternatizeUncurryFinCLM ℝ PoleModel ℝ).comp
    (ContinuousLinearMap.compL ℝ PoleModel PoleModel _ innerToForm)

/-- The actual fundamental form evaluates to the averaged metric with the
complex structure in the first slot. -/
theorem tameFundamentalForm_apply
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (u v : PoleModel) : tameFundamentalForm J ![u, v] = tameMetric J (J u) v := by
  change (1 / 2 : ℝ) * alternatizeUncurryFin _ ![u, v] = _
  have hu : (0 : Fin 2).removeNth ![u, v] = ![v] := by
    funext i
    fin_cases i
    rfl
  have hv : (1 : Fin 2).removeNth ![u, v] = ![u] := by
    funext i
    fin_cases i
    rfl
  rw [alternatizeUncurryFin_apply, Fin.sum_univ_two, hu, hv]
  norm_num
  change (1 / 2 : ℝ) * (⟪J u, v⟫_ℝ - ⟪J v, u⟫_ℝ) = _
  rw [tameMetric_eq, hJ, inner_neg_left, real_inner_comm u (J v)]
  ring

local notation "e" => weightedCartesianTangentBasis

/-- The Hermitian trace against Cartesian volume, expressed by an actual
four-form evaluation in the fixed positive chart. -/
def tameHermitianTraceDensity (J : PoleModel →L[ℝ] PoleModel) (F : PoleTwoForm) : ℝ :=
  (tameInvariantPart J F ∧[ℝ] tameFundamentalForm J) e

theorem continuous_tameHermitianTraceDensity :
    Continuous (fun t : (PoleModel →L[ℝ] PoleModel) × PoleTwoForm =>
      tameHermitianTraceDensity t.1 t.2) := by
  have hp : Continuous (fun t : (PoleModel →L[ℝ] PoleModel) × PoleTwoForm =>
      (compContinuousLinearMapCLM t.1 : PoleTwoForm →L[ℝ] PoleTwoForm) t.2) :=
    (continuous_compContinuousLinearMapCLM.comp continuous_fst).clm_apply continuous_snd
  have hH : Continuous (fun t : (PoleModel →L[ℝ] PoleModel) × PoleTwoForm =>
      tameInvariantPart t.1 t.2) :=
    (continuous_const (y := (1 / 2 : ℝ))).smul (continuous_snd.add hp)
  have hΩ : Continuous (fun t : (PoleModel →L[ℝ] PoleModel) × PoleTwoForm =>
      tameFundamentalForm t.1) :=
    tameFundamentalForm.continuous.comp continuous_fst
  simp only [tameHermitianTraceDensity, ← wedge_productL_apply]
  fun_prop

private theorem tame_topForm_transport (A : PoleModel [⋀^Fin 4]→L[ℝ] ℝ)
    (b : Basis (Fin 4) ℝ PoleModel) : A e = A b * b.det e :=
  congrArg (fun g : PoleModel [⋀^Fin 4]→ₗ[ℝ] ℝ => g e) (A.toAlternatingMap.eq_smul_basis_det b)

/-- In every positively oriented paired unitary basis, the density is the
Hermitian trace times the Gram volume density in the Cartesian chart. -/
theorem tameHermitianTraceDensity_eq_trace_mul_volume
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (F : PoleTwoForm) (b : Basis (Fin 4) ℝ PoleModel)
    (h01 : J (b 0) = b 1) (h23 : J (b 2) = b 3)
    (hb : ∀ i j, tameMetric J (b i) (b j) = if i = j then 1 else 0)
    (hdet : 0 < b.det e) :
    let H := tameInvariantPart J F
    tameHermitianTraceDensity J F =
      (H ![b 0, b 1] + H ![b 2, b 3]) * tameMetricVolumeDensity J e := by
  have hj10 : J (b 1) = -b 0 := h01 ▸ hJ (b 0)
  have hmetric_neg (u v : PoleModel) : tameMetric J (-u) v = -tameMetric J u v := by
    change (tameMetricBilin J (-u)) v = _
    rw [map_neg, LinearMap.neg_apply]
  dsimp only
  rw [tameHermitianTraceDensity, tame_topForm_transport _ b,
    tameMetricVolumeDensity_eq_det J b hb e hdet, tame_wedge_apply_basis]
  simp [tameFundamentalForm_apply J hJ, h01, h23, hj10, hmetric_neg, hb]

/-- Strict taming gives a positive trace density in the positive chart. -/
theorem tameHermitianTraceDensity_pos
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hpos : HasPositivePairedBasis J) (F : PoleTwoForm)
    (hF : ∀ v ≠ 0, 0 < F ![v, J v]) : 0 < tameHermitianTraceDensity J F := by
  obtain ⟨b, h01, h23, hdet, hb⟩ := exists_tameUnitaryBasis J hJ hpos
  have heq := tameHermitianTraceDensity_eq_trace_mul_volume J hJ F b h01 h23 hb hdet
  dsimp only at heq
  rw [heq]
  refine mul_pos (add_pos ?_ ?_) (tameMetricVolumeDensity_cart_pos J hJ hpos)
  · rw [← h01, tameInvariantPart_apply_pair J F hJ]
    exact hF _ (b.ne_zero 0)
  · rw [← h23, tameInvariantPart_apply_pair J F hJ]
    exact hF _ (b.ne_zero 2)

/-- The arbitrary-frame trace wedge bound transported to the fixed Cartesian
chart with the same signed volume coefficient. -/
theorem tameHermitianTraceDensity_le_wedge
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (hpos : HasPositivePairedBasis J) (F D : PoleTwoForm)
    (hF : ∀ v ≠ 0, 0 < F ![v, J v])
    {c : ℝ} (hD : ∀ v, c * tameMetric J v v ≤ D ![v, J v]) :
    c * tameHermitianTraceDensity J F ≤ (tameInvariantPart J F ∧[ℝ] D) e := by
  obtain ⟨b, h01, h23, hdet, hb⟩ := exists_tameUnitaryBasis J hJ hpos
  have heq := tameHermitianTraceDensity_eq_trace_mul_volume J hJ F b h01 h23 hb hdet
  have hle := tameInvariantPart_trace_le_wedge J hJ F D hF b h01 h23 hb hD
  dsimp only at heq hle
  rw [heq, tameMetricVolumeDensity_eq_det J b hb e hdet, ← mul_assoc,
    tame_topForm_transport _ b]
  exact mul_le_mul_of_nonneg_right hle hdet.le

/-- A Euclidean lower bound on every complex line also holds for the averaged
metric, by applying it to both (v) and (Jv). -/
theorem tameComplexLine_metric_lowerBound
    (J : PoleModel →L[ℝ] PoleModel) (hJ : ∀ v, J (J v) = -v)
    (D : PoleTwoForm) (c : ℝ) (hD : ∀ v, c * ‖v‖ ^ 2 ≤ D ![v, J v]) (v : PoleModel) :
    c * tameMetric J v v ≤ D ![v, J v] := by
  have hswap : D ![J v, v] = -D ![v, J v] := by
    simpa using D.toAlternatingMap.map_swap (v := ![v, J v]) (i := (0 : Fin 2)) (j := 1)
      (by decide)
  have hneg : D ![J v, -v] = -D ![J v, v] := by
    change ((D.curryLeft (J v)).curryLeft (-v)) ![] = _
    rw [map_neg, ContinuousAlternatingMap.neg_apply]
    rfl
  have h := hD (J v)
  rw [hJ, hneg, hswap, neg_neg] at h
  rw [tameMetric_eq, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq]
  linarith only [h, hD v]

end SmoothPoincare.QAF
