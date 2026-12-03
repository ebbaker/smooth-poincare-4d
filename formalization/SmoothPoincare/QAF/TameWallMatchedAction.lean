import SmoothPoincare.QAF.TameWallRelativeSmoothing
import SmoothPoincare.QAF.TameWallSeparation

/-! # Positive action from one family of collar-preserving primitives

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
The outer reserve is fixed before choosing the inner loss and the smoothing scale.
All thresholds and primitives are common to all admissible normalized tests.
-/

noncomputable section
open Set Metric MeasureTheory Filter DifferentialGeometry ContinuousAlternatingMap
open SmoothPoincare.MasterTwo
open scoped Topology ContDiff
namespace SmoothPoincare.QAF
local notation "V" => PoleModel
local notation "One" => V [⋀^Fin 1]→L[ℝ] ℝ

theorem uniform_wallAction_of_relativeSmoothing
    (g : TameWallGeometry) {Ab : V → One} {G : V → PoleTwoForm} {W : Set V}
    (hW : IsOpen W) (hK : closedBall 0 g.radius ⊆ W) (hAb : ContDiffOn ℝ ∞ Ab W)
    (hnear : EqOn Ab 0 (ball (0 : V) (g.radius/4)))
    (hprim : ∀ ε : ℝ, 0 < ε → ε < g.radius/16 → ∃ P : V → One, ContDiffOn ℝ ∞ P W ∧
      EqOn P Ab {x | 15*g.radius/16 < ‖x‖} ∧
      EqOn (extDeriv P) (tameWallRelativeSmoothing ε g.radius G Ab) (closedBall 0 g.radius))
    (houter : ∃ s c : ℝ, 0 < s ∧ s < g.radius ∧ 0 < c ∧
      (∀ T : TameWallTest g, 1/2 ≤ T.measure.real (tameWallOuterLines g s)) ∧
      ∀ δ : ℝ, 0 < δ → δ < s → ∀ᶠ ε in 𝓝[>] (0 : ℝ),
        (∀ p ∈ tameWallOuterLines g s,
          c/2 ≤ g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p) ∧
        (∀ p : TameWallLine g, δ < ‖p.point‖ → ‖p.point‖ < s →
          0 ≤ g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p))
    (hloss : ∀ η : ℝ, 0 < η → ∃ d > 0, ∀ δ : ℝ, 0 < δ → δ ≤ d →
      ∀ (T : TameWallTest g) (ε : ℝ), 0 < ε → ε ≤ δ →
        (∫ p in tameWallInnerLines g δ,
          max 0 (-g.normalizedEvaluation (tameWallPlaneConvolution ε g.radius G) p) ∂T.measure) < η) :
    ∃ k > 0, ∀ T : TameWallTest g, k ≤ T.wallAction Ab := by
  obtain ⟨s,c,hs,_,hc,hmass,hann⟩ := houter
  obtain ⟨d,hd,hl⟩ := hloss (c/8) (by positivity)
  let δ := min (min d (s/2)) (g.radius/8)
  have hδ : 0 < δ := lt_min (lt_min hd (by positivity)) (div_pos g.radius_pos (by norm_num))
  have hδd : δ ≤ d := (min_le_left ..).trans (min_le_left ..)
  have hδs : δ < s := ((min_le_left ..).trans (min_le_right d (s/2))).trans_lt (by linarith)
  have hδR : δ ≤ g.radius/8 := min_le_right ..
  have hev : ∀ᶠ ε in 𝓝[>] (0:ℝ), 0 < ε ∧ ε < δ ∧ ε < g.radius/16 := by
    filter_upwards [self_mem_nhdsWithin,nhdsWithin_le_nhds (Iio_mem_nhds hδ),
      nhdsWithin_le_nhds (Iio_mem_nhds (div_pos g.radius_pos (show (0:ℝ)<16 by norm_num)))]
      with ε hε he heR
    exact ⟨hε,he,heR⟩
  obtain ⟨ε,⟨hε,heδ,heR⟩,hext,hmid⟩ := (hev.and (hann δ hδ hδs)).exists
  obtain ⟨P,hP,hcoll,hcurv⟩ := hprim ε hε heR
  have heval (p : TameWallLine g) : g.normalizedEvaluation (extDeriv P) p =
      g.normalizedEvaluation (tameWallRelativeSmoothing ε g.radius G Ab) p :=
    congrArg p.val.2 (hcurv p.point_mem)
  refine ⟨c/8,by positivity,fun T => ?_⟩
  apply T.wallAction_lower_of_matched_primitive g hW hK hAb hP
    (r := 15*g.radius/16) (t := 1) (by linarith [g.radius_pos]) (by linarith [g.radius_pos])
    (by norm_num) (fun x hx => (hcoll hx.1).symm) hδs hc
    (fun p hp => (heval p).symm ▸ hext p hp) (hmass T)
    (fun p hp hq => (heval p).symm ▸ hmid p hp hq)
  have hEq : ∀ᵐ p ∂T.measure.restrict (tameWallInnerLines g δ),
      max 0 (-g.normalizedEvaluation (extDeriv P) p) =
      max 0 (-g.normalizedEvaluation (tameWallPlaneConvolution ε g.radius G) p) := by
    filter_upwards [ae_restrict_mem (μ := T.measure) (isClosed_tameWallInnerLines g δ).measurableSet]
      with p hp
    rw [heval p]
    unfold TameWallGeometry.normalizedEvaluation
    rw [tameWallRelativeSmoothing_eq_inner hε hnear
      (show ‖p.point‖ + ε ≤ g.radius/4 by linarith [mem_closedBall_zero_iff.mp hp])]
  exact (integral_congr_ae hEq).trans_le (hl δ hδ hδd T ε hε heδ.le).le

/-- Relative separation supplies a single smooth primitive on the original
closed ball, literally equal to the input on an open neighborhood of its
entire exterior. -/
theorem exists_tameWall_repair_of_uniform_action (g : TameWallGeometry)
    {A Ab : V → One} {W : Set V} (hW : IsOpen W) (hK : closedBall 0 g.radius ⊆ W)
    (hAb : ContDiffOn ℝ ∞ Ab W) (hmatch : EqOn Ab A {x | g.radius/2 ≤ ‖x‖})
    (hpos : ∀ T : TameWallTest g, 0 < T.wallAction Ab) :
    ∃ (P : V → One) (O : Set V), IsOpen O ∧ (ball 0 g.radius)ᶜ ⊆ O ∧ EqOn P A O ∧
      ContDiffOn ℝ ∞ P W ∧ ∀ x ∈ closedBall 0 g.radius, ∀ v ≠ 0, 0 < extDeriv P x ![v,g.J x v] := by
  obtain ⟨β,⟨hb,_,hbs⟩,ht⟩ :=
    exists_exactVariation_strictlyTaming_of_positive_wallAction g hW hK hAb hpos
  let O := (tsupport β)ᶜ ∩ {x : V | g.radius/2 < ‖x‖}
  refine ⟨Ab+β,O,(isClosed_tsupport _).isOpen_compl.inter (isOpen_lt continuous_const continuous_norm),
    ?_,?_,hAb.add hb.contDiffOn,?_⟩
  · intro x hx
    have hR : g.radius ≤ ‖x‖ := le_of_not_gt (fun h => hx (mem_ball_zero_iff.mpr h))
    exact ⟨fun h => hx (hbs h),(half_lt_self g.radius_pos).trans_le hR⟩
  · intro x hx
    have hz : β x = 0 := Function.notMem_support.mp fun h => hx.1 (subset_closure h)
    change Ab x + β x = A x
    rw [hz,add_zero]
    exact hmatch (le_of_lt (show g.radius/2 < ‖x‖ from hx.2))
  · intro x hx v hv
    rw [extDeriv_add ((hAb.contDiffAt (hW.mem_nhds (hK hx))).differentiableAt (by simp))
      (hb.differentiable (by simp) x)]
    exact ht x hx v hv

end SmoothPoincare.QAF
