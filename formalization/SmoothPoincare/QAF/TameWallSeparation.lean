import SmoothPoincare.QAF.TameWallPlanes
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real

/-! # Relative positive separation on the fixed marked wall

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E06, TAM E13/E30. Checkout b3804ec3882f. Exact serving telemetry is
unavailable. The positive cone lives in continuous functions on the compact
marked-line carrier. Its separating functional is realized via Riesz--Markov
as a probability on that very carrier.
-/

noncomputable section

open Set Filter Metric MeasureTheory ContinuousAlternatingMap DifferentialGeometry
open scoped Topology ContDiff CompactlySupported ENNReal Pointwise
open SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "Alt" k => V [⋀^Fin k]→L[ℝ] ℝ

section PositiveCone

variable {X : Type*} [TopologicalSpace X]

local notation "CWall" => ContinuousMap X ℝ

private def wallPositiveCone (X : Type*) [TopologicalSpace X] : Set (ContinuousMap X ℝ) :=
  {f | ∀ p, 0 ≤ f p}

private theorem convex_wallPositiveCone : Convex ℝ (wallPositiveCone X) := by
  intro f hf k hk a b ha hb _ p
  change 0 ≤ a * f p + b * k p
  exact add_nonneg (mul_nonneg ha (hf p)) (mul_nonneg hb (hk p))

variable [CompactSpace X]

private theorem norm_continuousOne_le : ‖(1 : CWall)‖ ≤ 1 :=
  (ContinuousMap.norm_le _ zero_le_one).mpr (fun p => by simp)

private theorem wallPositiveCone_interior_nonempty : (interior (wallPositiveCone X)).Nonempty := by
  have hb : ball (1 : CWall) 1 ⊆ wallPositiveCone X := by
    intro f hf p
    have hd : ‖f - 1‖ < 1 := by simpa only [mem_ball, dist_eq_norm] using hf
    have hp : |f p - 1| ≤ ‖f - 1‖ := by
      simpa only [ContinuousMap.sub_apply, ContinuousMap.one_apply, Real.norm_eq_abs] using
        (f - 1).norm_coe_le_norm p
    linarith only [(abs_le.mp hp).1, hd]
  refine ⟨1, mem_interior_iff_mem_nhds.mpr ?_⟩
  exact Filter.mem_of_superset (isOpen_ball.mem_nhds (mem_ball_self zero_lt_one)) hb

private theorem pos_of_mem_wallPositiveCone_interior {f : CWall}
    (hf : f ∈ interior (wallPositiveCone X)) (p : X) : 0 < f p := by
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hf)
  let k : CWall := f - (ε / 2 : ℝ) • 1
  have hk : k ∈ ball f ε := by
    rw [mem_ball, dist_eq_norm, show k - f = -((ε / 2 : ℝ) • (1 : CWall)) by dsimp [k]; abel,
      norm_neg, norm_smul, Real.norm_of_nonneg (by positivity)]
    exact (mul_le_of_le_one_right (by positivity) norm_continuousOne_le).trans_lt (by linarith)
  have hp : 0 ≤ f p - (ε / 2 : ℝ) := by
    simpa [wallPositiveCone, k] using (he hk : k ∈ wallPositiveCone X) p
  linarith

private theorem exists_normalized_separating_functional
    (W : Submodule ℝ CWall) (a : CWall)
    (hno : ¬ ∃ w ∈ W, ∀ p, 0 < (a + w) p) :
    ∃ L : CWall →L[ℝ] ℝ, L 1 = 1 ∧ (∀ f ∈ wallPositiveCone X, 0 ≤ L f) ∧
      L a ≤ 0 ∧ ∀ w ∈ W, L w = 0 := by
  let S : Set CWall := a +ᵥ (W : Set CWall)
  have hac (w : CWall) (hw : w ∈ W) : a + w ∈ S := by
    change a +ᵥ w ∈ a +ᵥ (W : Set CWall)
    exact vadd_mem_vadd_set hw
  have ha : a ∈ S := by simpa only [add_zero] using hac 0 W.zero_mem
  have hs : Disjoint (interior (wallPositiveCone X)) S := Set.disjoint_left.mpr fun f hf hfs => by
    obtain ⟨w, hw, rfl⟩ := hfs
    exact hno ⟨w, hw, fun p => pos_of_mem_wallPositiveCone_interior hf p⟩
  obtain ⟨l, u, hln, hP, hS⟩ := geometric_hahn_banach_of_nonempty_interior
    convex_wallPositiveCone (W.convex.vadd a) hs wallPositiveCone_interior_nonempty ⟨a, ha⟩
  have hu : 0 ≤ u := by simpa using hP 0 (fun _ => by simp)
  have hP_nonpos (f : CWall) (hf : f ∈ wallPositiveCone X) : l f ≤ 0 := by
    by_contra! hp
    let c := (u + 1) / l f
    have hc : 0 ≤ c := div_nonneg (by linarith) hp.le
    have hcP : c • f ∈ wallPositiveCone X := fun x => mul_nonneg hc (hf x)
    have he := hP (c • f) hcP
    rw [map_smul, smul_eq_mul, show c * l f = u + 1 from div_mul_cancel₀ _ hp.ne'] at he
    linarith
  let L₀ : CWall →L[ℝ] ℝ := -l
  have hL₀_apply (f : CWall) : L₀ f = -(l f) := rfl
  have hL₀pos (f : CWall) (hf : f ∈ wallPositiveCone X) : 0 ≤ L₀ f := by
    rw [hL₀_apply]
    exact neg_nonneg.mpr (hP_nonpos f hf)
  have hL₀aff (w : CWall) (hw : w ∈ W) : L₀ (a + w) ≤ 0 := by
    rw [hL₀_apply]
    exact neg_nonpos.mpr (hu.trans (hS _ (hac w hw)))
  have hL₀zero (w : CWall) (hw : w ∈ W) : L₀ w = 0 := by
    by_contra hne
    let c := (1 - L₀ a) / L₀ w
    have hb := hL₀aff (c • w) (W.smul_mem c hw)
    rw [map_add, map_smul, smul_eq_mul, show c * L₀ w = 1 - L₀ a from div_mul_cancel₀ _ hne] at hb
    linarith
  have hL₀one : 0 < L₀ 1 := by
    have h0 : 0 ≤ L₀ 1 := hL₀pos 1 (fun _ => by simp)
    refine lt_of_le_of_ne h0 fun hzero => hln ?_
    ext f
    have hupper : 0 ≤ L₀ (‖f‖ • 1 - f) := hL₀pos _ fun p => by
      change 0 ≤ ‖f‖ * 1 - f p
      rw [mul_one, sub_nonneg]
      exact (le_abs_self _).trans (f.norm_coe_le_norm p)
    have hlower : 0 ≤ L₀ (‖f‖ • 1 + f) := hL₀pos _ fun p => by
      change 0 ≤ ‖f‖ * 1 + f p
      rw [mul_one]
      have hf := (neg_le_abs (f p)).trans (f.norm_coe_le_norm p)
      linarith only [hf]
    rw [map_sub, map_smul, hzero.symm, smul_zero, zero_sub] at hupper
    rw [map_add, map_smul, hzero.symm, smul_zero, zero_add] at hlower
    rw [hL₀_apply] at hupper hlower
    change l f = 0
    linarith only [hupper, hlower]
  let L : CWall →L[ℝ] ℝ := (L₀ 1)⁻¹ • L₀
  have hL (f : CWall) : L f = (L₀ 1)⁻¹ * L₀ f := rfl
  refine ⟨L, ?_, ?_, ?_, ?_⟩
  · rw [hL, inv_mul_cancel₀ hL₀one.ne']
  · intro f hf
    exact mul_nonneg (inv_nonneg.mpr hL₀one.le) (hL₀pos f hf)
  · have h := hL₀aff 0 W.zero_mem
    rw [add_zero] at h
    exact mul_nonpos_of_nonneg_of_nonpos (inv_nonneg.mpr hL₀one.le) h
  · intro w hw
    rw [hL, hL₀zero w hw, mul_zero]

variable [T2Space X] [MeasurableSpace X] [BorelSpace X]

private theorem normalized_positive_riesz_probability (L : CWall →L[ℝ] ℝ)
    (hOne : L 1 = 1) (hPos : ∀ f ∈ wallPositiveCone X, 0 ≤ L f) :
    ∃ μ : Measure X, IsProbabilityMeasure μ ∧ ∀ f : CWall, (∫ p, f p ∂μ) = L f := by
  let Λ : C_c(X, ℝ) →ₚ[ℝ] ℝ :=
    { toFun := fun f => L f.toContinuousMap
      map_add' := fun f k => L.map_add f.toContinuousMap k.toContinuousMap
      map_smul' := fun c f => L.map_smulₛₗ c f.toContinuousMap
      monotone' := by
        intro f k hfk
        have hk := hPos (k.toContinuousMap - f.toContinuousMap) (fun p => sub_nonneg.mpr (hfk p))
        simpa only [map_sub, sub_nonneg] using hk }
  let μ := RealRMK.rieszMeasure Λ
  have heq (f : CWall) : (∫ p, f p ∂μ) = L f :=
    RealRMK.integral_rieszMeasure Λ ⟨f, HasCompactSupport.of_compactSpace f⟩
  have hone := heq 1
  change (∫ _ : X, (1 : ℝ) ∂μ) = L 1 at hone
  rw [integral_const, hOne, smul_eq_mul, mul_one] at hone
  exact ⟨μ, ⟨(ENNReal.toReal_eq_one_iff (μ univ)).mp hone⟩, heq⟩

end PositiveCone

private def wallInteriorForms (g : TameWallGeometry) : Submodule ℝ (V → Alt 1) where
  carrier := {β | TameWallVariation g.radius β}
  zero_mem' := by
    exact ⟨contDiff_const, .zero, by simp only [tsupport_zero, empty_subset]⟩
  add_mem' := by
    intro β γ hβ hγ
    exact ⟨hβ.1.add hγ.1, hβ.2.1.add hγ.2.1,
      (tsupport_add β γ).trans (union_subset hβ.2.2 hγ.2.2)⟩
  smul_mem' := by
    intro a β hβ
    have hs : tsupport (a • β) ⊆ tsupport β := tsupport_smul_subset_right (fun _ : V => a) β
    exact ⟨hβ.1.const_smul a, hβ.2.1.of_isClosed_subset isClosed_closure hs, hs.trans hβ.2.2⟩

private def wallDerivativeEvaluation (g : TameWallGeometry) :
    wallInteriorForms g →ₗ[ℝ] ContinuousMap (TameWallLine g) ℝ where
  toFun β :=
    ⟨g.normalizedEvaluation (extDeriv β.val),
      g.continuous_normalizedEvaluation <|
        (DifferentialForm.contDiffOn_extDeriv_infty β.val
          β.property.1.contDiffOn isOpen_univ).continuousOn.mono (subset_univ _)⟩
  map_add' β γ := by
    ext p
    change g.normalizedEvaluation (extDeriv (β.val + γ.val)) p =
      g.normalizedEvaluation (extDeriv β.val) p + g.normalizedEvaluation (extDeriv γ.val) p
    simp only [TameWallGeometry.normalizedEvaluation, extDeriv_add
      (β.property.1.differentiable (by simp) p.point)
      (γ.property.1.differentiable (by simp) p.point), map_add]
  map_smul' a β := by
    ext p
    change g.normalizedEvaluation (extDeriv (a • β.val)) p =
      a • g.normalizedEvaluation (extDeriv β.val) p
    simp [TameWallGeometry.normalizedEvaluation, extDeriv_smul, map_smul]

/-- Relative separation on the compact marked carrier produces a smooth
compact-interior variation whose corrected curvature has strictly positive
normalized evaluation on every marked line. -/
theorem exists_exactVariation_positiveEvaluation_of_positive_wallAction
    (g : TameWallGeometry) {A : V → Alt 1} {U : Set V} (hU : IsOpen U)
    (hKU : closedBall 0 g.radius ⊆ U) (hA : ContDiffOn ℝ ∞ A U)
    (hpos : ∀ T : TameWallTest g, 0 < T.wallAction A) :
    ∃ β : V → Alt 1, TameWallVariation g.radius β ∧
      ∀ p : TameWallLine g, 0 < g.normalizedEvaluation (extDeriv A + extDeriv β) p := by
  let a : ContinuousMap (TameWallLine g) ℝ :=
    ⟨g.normalizedEvaluation (extDeriv A), g.continuous_normalizedEvaluation <|
      (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hKU⟩
  let E := wallDerivativeEvaluation g
  let W := E.range
  by_contra hno
  have hsep : ¬ ∃ w ∈ W, ∀ p, 0 < (a + w) p := by
    rintro ⟨w, ⟨β, rfl⟩, hw⟩
    apply hno
    refine ⟨β.val, β.property, fun p => ?_⟩
    have hp := hw p
    change 0 < p.val.2 (extDeriv A p.point) + p.val.2 (extDeriv β.val p.point) at hp
    change 0 < p.val.2 (extDeriv A p.point + extDeriv β.val p.point)
    rw [map_add]
    exact hp
  obtain ⟨L, hLone, hLpos, hLa, hLW⟩ := exists_normalized_separating_functional W a hsep
  obtain ⟨μ, hProb, hRep⟩ := normalized_positive_riesz_probability L hLone hLpos
  let T : TameWallTest g :=
    { measure := μ
      probability := hProb
      interior_closed := fun β hβ => by
        let b : wallInteriorForms g := ⟨β, hβ⟩
        change (∫ p, (E b) p ∂μ) = 0
        rw [hRep]
        exact hLW (E b) ⟨b, rfl⟩ }
  have ha : T.wallAction A = L a := hRep a
  have hwall : T.wallAction A ≤ 0 := by rw [ha]; exact hLa
  exact (hpos T).not_ge hwall

private theorem wallTwoForm_scale_pair (F : PoleTwoForm) (s : ℝ) (v w : V) :
    F ![s • v, s • w] = s ^ 2 * F ![v, w] := by
  change ((F.curryLeft (s • v)).curryLeft (s • w)) ![] = _
  simp only [map_smul, curryLeft_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul]
  change s * (s * F ![v, w]) = _
  ring

/-- A positive action on every admissible normalized test gives a smooth
relative exact correction which strictly tames the original structure on
the closed ball. Its primitive differs by the actual compact-interior form. -/
theorem exists_exactVariation_strictlyTaming_of_positive_wallAction
    (g : TameWallGeometry) {A : V → Alt 1} {U : Set V} (hU : IsOpen U)
    (hKU : closedBall 0 g.radius ⊆ U) (hA : ContDiffOn ℝ ∞ A U)
    (hpos : ∀ T : TameWallTest g, 0 < T.wallAction A) :
    ∃ β : V → Alt 1, TameWallVariation g.radius β ∧
      ∀ x ∈ closedBall 0 g.radius, ∀ v ≠ 0,
        0 < (extDeriv A x + extDeriv β x) ![v, g.J x v] := by
  obtain ⟨β, hβ, ht⟩ :=
    exists_exactVariation_positiveEvaluation_of_positive_wallAction g hU hKU hA hpos
  refine ⟨β, hβ, fun x hx v hv => ?_⟩
  let c : ℝ := ‖v‖⁻¹
  have hc : 0 < c := inv_pos.mpr (norm_pos_iff.mpr hv)
  have hv1 : ‖c • v‖ = 1 := by
    rw [norm_smul, Real.norm_of_nonneg hc.le]
    exact inv_mul_cancel₀ (norm_pos_iff.mpr hv).ne'
  let p : TameWallPlane g.radius := (⟨x, hx⟩, ⟨c • v, mem_sphere_zero_iff_norm.mpr hv1⟩)
  have htame := ht (g.markPlane p)
  rw [g.normalizedEvaluation_markPlane] at htame
  have hnumerator := (div_pos_iff_of_pos_right
    (g.reference_pos p.point p.point_mem p.vector p.vector_ne_zero)).mp htame
  change 0 < (extDeriv A x + extDeriv β x) ![c • v, g.J x (c • v)] at hnumerator
  rw [map_smul, wallTwoForm_scale_pair] at hnumerator
  exact (mul_pos_iff_of_pos_left (sq_pos_of_pos hc)).mp hnumerator

end SmoothPoincare.QAF
