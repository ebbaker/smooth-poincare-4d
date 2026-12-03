import SmoothPoincare.QAF.TameWallCoefficientInput
import SmoothPoincare.QAF.TameWallConvolutionAction
import SmoothPoincare.QAF.TameWallConvolutionSmooth
import SmoothPoincare.QAF.TameWallOuterAction

/-! # Finite volume gives uniform inner action control on the original germ

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
Every test and every small radius uses the same curvature representative and
one original closed source ball for convolution. Values at the puncture are free.
-/
noncomputable section
open Set MeasureTheory Metric Filter SmoothPoincare.MasterTwo
open scoped RealInnerProductSpace ContDiff
namespace SmoothPoincare.QAF
local notation "V" => PoleModel

/-- Local negative action control directly at the Euclidean E30 coefficient
exponents, with one original closed source ball for evaluation at every scale. -/
theorem uniform_inner_negative_action_of_coefficients (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius)) {G : V → PoleTwoForm}
    (hGi : IntegrableOn G (ball 0 g.radius) volume)
    (hH : IntegrableOn (fun x => tameInvariantPart (g.J x) (G x)) (ball 0 g.radius) volume)
    (hB : MemLp (fun x => tameAntiInvariantPart (g.J x) (G x)) 2 (volume.restrict (ball 0 g.radius)))
    (htae : ∀ᵐ x ∂volume.restrict (ball (0 : V) g.radius), ∀ v, 0 ≤ G x ![v,g.J x v])
    (η : ℝ) (hη : 0 < η) :
    ∃ d > 0, ∀ δ : ℝ, 0 < δ → δ ≤ d → ∀ (T : TameWallTest g) (ε : ℝ), 0 < ε → ε ≤ δ →
      let negPart (p : TameWallLine g) :=
        max 0 (-g.normalizedEvaluation (tameWallPlaneConvolution ε g.radius G) p)
      IntegrableOn negPart (tameWallInnerLines g δ) T.measure ∧
        (∫ p in tameWallInnerLines g δ, negPart p ∂T.measure) < η := by
  obtain ⟨d,hd,hloss⟩ := g.innerConvolutionNegativeAction_eventually_small j href hJ
    hGi hH.norm (fun _ _ => norm_nonneg _) hB.norm (fun _ _ => norm_nonneg _) htae
    (ae_of_all _ fun _ => le_rfl) (ae_of_all _ fun _ => le_rfl) η hη
  refine ⟨min d (g.radius/2),lt_min hd (half_pos g.radius_pos),?_⟩
  intro δ hδ hδd T ε hε heδ
  have h := hloss δ hδ (hδd.trans (min_le_left ..)) T ε hε heδ
  have hsub : δ+ε ≤ g.radius := by linarith [hδd.trans (min_le_right d (g.radius/2))]
  have heq : ∀ᵐ p ∂T.measure.restrict (tameWallInnerLines g δ),
      max 0 (-g.normalizedEvaluation (tameWallPlaneConvolution ε (δ+ε) G) p) =
      max 0 (-g.normalizedEvaluation (tameWallPlaneConvolution ε g.radius G) p) := by
    filter_upwards [ae_restrict_mem (μ := T.measure) (isClosed_tameWallInnerLines g δ).measurableSet] with p hp'
    unfold TameWallGeometry.normalizedEvaluation
    rw [tameWallPlaneConvolution_eq_on_inner G hε hsub hp']
  exact ⟨h.1.congr heq,(integral_congr_ae heq).symm.trans_lt h.2⟩

theorem finiteVolume_uniform_inner_negative_action (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (hI : g.J 0 = j.I)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : V → V [⋀^Fin 1]→L[ℝ] ℝ} {U W : Set V} (hU : IsOpen U) (hW : IsOpen W)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ g.J W)
    (hAdom : {x : V | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U) (hJdom : closedBall 0 g.radius ⊆ W)
    (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (ht : ∀ x ∈ roundShell 0 g.radius, ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 g.radius) < ⊤)
    {G : V → PoleTwoForm} (hG : EqOn G (extDeriv A) (roundShell 0 g.radius))
    (η : ℝ) (hη : 0 < η) :
    ∃ d > 0, ∀ δ : ℝ, 0 < δ → δ ≤ d → ∀ (T : TameWallTest g) (ε : ℝ), 0 < ε → ε ≤ δ →
      let negPart (p : TameWallLine g) :=
        max 0 (-g.normalizedEvaluation (tameWallPlaneConvolution ε g.radius G) p)
      IntegrableOn negPart (tameWallInnerLines g δ) T.measure ∧
        (∫ p in tameWallInnerLines g δ, negPart p ∂T.measure) < η := by
  obtain ⟨hGi,hH,hB,_⟩ := finiteVolume_wallCoefficientInput hU hW g.radius_pos hA hJ hAdom hJdom
    g.sq_neg hp (by rw [hI]; exact j.orth) ht hfinite hG
  have hS : MeasurableSet (roundShell 0 g.radius) :=
    ((isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)).measurableSet
  have htae : ∀ᵐ x ∂volume.restrict (ball (0 : V) g.radius), ∀ v, 0 ≤ G x ![v,g.J x v] := by
    rw [← Measure.restrict_congr_set (roundShell_ae_eq_ball g.radius)]
    filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx v
    by_cases hv : v = 0
    · subst v
      rw [map_zero, (G x).map_eq_zero_of_eq (i := (0 : Fin 2)) (j := 1) _ rfl (by decide)]
    · rw [hG hx]; exact (ht x hx v hv).le
  exact uniform_inner_negative_action_of_coefficients g j href (hJ.mono hJdom)
    hGi hH hB htae η hη

end SmoothPoincare.QAF
