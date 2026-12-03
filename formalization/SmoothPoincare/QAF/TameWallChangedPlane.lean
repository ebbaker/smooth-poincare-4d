import SmoothPoincare.QAF.TameWallPlanes
import SmoothPoincare.QAF.TameCoefficientMass

/-! # Changed-plane lower evaluation for the fixed varying structure

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E06. TAM E30's changed-plane estimate, checkout b3804ec3882f.
Independent serving telemetry is unavailable. Both endomorphisms are values of
the same structure when used in the convolution. The invariant part uses the
structure at the curvature sample, and the test plane uses its own basepoint.
-/

noncomputable section

open Module ContinuousAlternatingMap Metric Set
open SmoothPoincare.MasterTwo

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "End" => V →L[ℝ] V
local notation "Alt" k => V [⋀^Fin k]→L[ℝ] ℝ

private def changedPlaneRightEval (F : PoleTwoForm) (v : V) : V →L[ℝ] ℝ :=
  (ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)).symm (F.curryLeft v)

private theorem changedPlaneRightEval_apply (F : PoleTwoForm) (v w : V) :
    changedPlaneRightEval F v w = F ![v, w] := by
  let e := ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)
  exact DFunLike.congr_fun (e.apply_symm_apply (F.curryLeft v)) ![w]

/-- The real bilinear form given by inserting the chosen complex structure in
the second slot of the invariant component. -/
def tameHermitianBilin (J : End) (F : PoleTwoForm) : LinearMap.BilinForm ℝ V where
  toFun v := ((changedPlaneRightEval (tameInvariantPart J F) v).comp J).toLinearMap
  map_add' v w := by
    ext z
    change changedPlaneRightEval (tameInvariantPart J F) (v + w) (J z) =
      changedPlaneRightEval (tameInvariantPart J F) v (J z) +
        changedPlaneRightEval (tameInvariantPart J F) w (J z)
    simp only [changedPlaneRightEval, map_add, _root_.add_apply]
  map_smul' a v := by
    ext z
    change changedPlaneRightEval (tameInvariantPart J F) (a • v) (J z) =
      a • changedPlaneRightEval (tameInvariantPart J F) v (J z)
    simp only [changedPlaneRightEval, map_smul, _root_.smul_apply]

@[simp] theorem tameHermitianBilin_apply (J : End) (F : PoleTwoForm) (v w : V) :
    tameHermitianBilin J F v w = tameInvariantPart J F ![v, J w] := by
  change changedPlaneRightEval (tameInvariantPart J F) v (J w) = _
  exact changedPlaneRightEval_apply _ _ _

theorem tameHermitianBilin_symm (J : End) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (v w : V) :
    tameHermitianBilin J F v w = tameHermitianBilin J F w v := by
  let H := tameInvariantPart J F
  have h := DFunLike.congr_fun (tameInvariantPart_comp J F hJ) ![v, J w]
  have hv : J ∘ ![v, J w] = ![J v, J (J w)] := by
    funext i
    fin_cases i <;> rfl
  change H (J ∘ ![v, J w]) = H ![v, J w] at h
  rw [hv, hJ] at h
  have hs : H ![J v, w] = -H ![w, J v] := by
    simpa using H.toAlternatingMap.map_swap (v := ![w, J v]) (i := (0 : Fin 2)) (j := 1) (by decide)
  have hn : H ![J v, -w] = -H ![J v, w] := by
    rw [← changedPlaneRightEval_apply, map_neg, changedPlaneRightEval_apply]
  rw [hn, hs, neg_neg] at h
  simpa only [tameHermitianBilin_apply] using h.symm

theorem tameHermitianBilin_nonneg (J : End) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (htame : ∀ v, 0 ≤ F ![v, J v]) (v : V) :
    0 ≤ tameHermitianBilin J F v v := by
  rw [tameHermitianBilin_apply, tameInvariantPart_apply_pair J F hJ]
  exact htame v

/-- The error in replacing the complex direction at the curvature sample by
the direction of the test plane, returned to the original complex pair. -/
def tameChangedPlaneDelta (Jx Jy : End) (v : V) : V := -(Jy ((Jx - Jy) v))

/-- Exact square completion on the invariant component. -/
theorem tameInvariantPart_changedPlane_eq_complete_square (Jx Jy : End) (F : PoleTwoForm)
    (hJy : ∀ v, Jy (Jy v) = -v) (v : V) :
    let d := tameChangedPlaneDelta Jx Jy v
    let h := tameHermitianBilin Jy F
    tameInvariantPart Jy F ![v, Jx v] =
      h (v + (1 / 2 : ℝ) • d) (v + (1 / 2 : ℝ) • d) - (1 / 4 : ℝ) * h d d := by
  let d := tameChangedPlaneDelta Jx Jy v
  let h := tameHermitianBilin Jy F
  have hreplace : Jy (v + d) = Jx v := by
    simp [d, tameChangedPlaneDelta, hJy]
  change tameInvariantPart Jy F ![v, Jx v] =
    h (v + (1 / 2 : ℝ) • d) (v + (1 / 2 : ℝ) • d) - (1 / 4 : ℝ) * h d d
  rw [← hreplace, ← tameHermitianBilin_apply]
  change h v (v + d) = _
  have hsym : h d v = h v d := tameHermitianBilin_symm Jy F hJy d v
  simp only [LinearMap.BilinForm.add_left, LinearMap.BilinForm.add_right,
    LinearMap.BilinForm.smul_left, LinearMap.BilinForm.smul_right, hsym]
  ring

/-- The anti-invariant term is linear in the difference of the two structures. -/
theorem tameAntiInvariantPart_changedPlane_eq (Jx Jy : End) (F : PoleTwoForm)
    (hJy : ∀ v, Jy (Jy v) = -v) (v : V) :
    tameAntiInvariantPart Jy F ![v, Jx v] = tameAntiInvariantPart Jy F ![v, (Jx - Jy) v] := by
  let B := tameAntiInvariantPart Jy F
  have hv : Jx v = Jy v + (Jx - Jy) v := by simp
  conv_lhs => rw [hv]
  rw [← changedPlaneRightEval_apply, map_add, changedPlaneRightEval_apply,
    changedPlaneRightEval_apply, tameAntiInvariantPart_apply_pair Jy F hJy v, zero_add]

private theorem changedPlane_norm_apply (F : PoleTwoForm) (v w : V) :
    ‖F ![v, w]‖ ≤ ‖F‖ * ‖v‖ * ‖w‖ := by
  simpa only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, mul_assoc] using
    F.le_opNorm ![v, w]

/-- The invariant error loses a quadratic factor and the anti-invariant error
loses one linear factor in the scale controlling the variation of (J). -/
theorem tame_changedPlane_lower_bound (Jx Jy : End) (F : PoleTwoForm)
    (hJy : ∀ v, Jy (Jy v) = -v) (htame : ∀ v, 0 ≤ F ![v, Jy v])
    (v : V) (hv : ‖v‖ = 1) {M L ε : ℝ}
    (hM : ‖Jy‖ ≤ M) (hL : ‖Jx - Jy‖ ≤ L * ε) (hL0 : 0 ≤ L) (hε : 0 ≤ ε) :
    -((M ^ 3 * L ^ 2 / 4) * ε ^ 2 * ‖tameInvariantPart Jy F‖ +
      L * ε * ‖tameAntiInvariantPart Jy F‖) ≤ F ![v, Jx v] := by
  let d := tameChangedPlaneDelta Jx Jy v
  let h := tameHermitianBilin Jy F
  let H := tameInvariantPart Jy F
  let B := tameAntiInvariantPart Jy F
  have hM0 : 0 ≤ M := (norm_nonneg _).trans hM
  have hdiff : ‖(Jx - Jy) v‖ ≤ L * ε := by
    have he := (Jx - Jy).le_opNorm v
    rw [hv, mul_one] at he
    exact he.trans hL
  have hd : ‖d‖ ≤ M * (L * ε) := by
    calc
      ‖d‖ = ‖Jy ((Jx - Jy) v)‖ := norm_neg _
      _ ≤ ‖Jy‖ * ‖(Jx - Jy) v‖ := Jy.le_opNorm _
      _ ≤ M * (L * ε) := mul_le_mul hM hdiff (norm_nonneg _) hM0
  have hJd : ‖Jy d‖ ≤ M * ‖d‖ :=
    (Jy.le_opNorm d).trans (mul_le_mul_of_nonneg_right hM (norm_nonneg _))
  have hhdd : h d d ≤ ‖H‖ * M ^ 3 * L ^ 2 * ε ^ 2 := by
    have hstep : ‖H‖ * ‖d‖ ≤ ‖H‖ * (M * (L * ε)) :=
      mul_le_mul_of_nonneg_left hd (norm_nonneg H)
    have hJstep : ‖Jy d‖ ≤ M * (M * (L * ε)) :=
      hJd.trans (mul_le_mul_of_nonneg_left hd hM0)
    calc
      h d d ≤ ‖h d d‖ := le_abs_self _
      _ ≤ ‖H‖ * ‖d‖ * ‖Jy d‖ := by
        change ‖tameHermitianBilin Jy F d d‖ ≤ _
        rw [tameHermitianBilin_apply]
        exact changedPlane_norm_apply H d (Jy d)
      _ ≤ (‖H‖ * (M * (L * ε))) * (M * (M * (L * ε))) :=
        mul_le_mul hstep hJstep (norm_nonneg _) (by positivity)
      _ = _ := by ring
  have hB : -(L * ε * ‖B‖) ≤ B ![v, Jx v] := by
    change -(L * ε * ‖B‖) ≤ tameAntiInvariantPart Jy F ![v, Jx v]
    rw [tameAntiInvariantPart_changedPlane_eq Jx Jy F hJy v]
    have hb := changedPlane_norm_apply B v ((Jx - Jy) v)
    rw [hv, mul_one] at hb
    have habs : |B ![v, (Jx - Jy) v]| ≤ ‖B‖ * (L * ε) :=
      hb.trans (mul_le_mul_of_nonneg_left hdiff (norm_nonneg _))
    nlinarith only [(abs_le.mp habs).1]
  have hH : -((M ^ 3 * L ^ 2 / 4) * ε ^ 2 * ‖H‖) ≤ H ![v, Jx v] := by
    have hc := tameInvariantPart_changedPlane_eq_complete_square Jx Jy F hJy v
    have hnonneg := tameHermitianBilin_nonneg Jy F hJy htame (v + (1 / 2 : ℝ) • d)
    change H ![v, Jx v] = h (v + (1 / 2 : ℝ) • d) (v + (1 / 2 : ℝ) • d) -
      (1 / 4 : ℝ) * h d d at hc
    change 0 ≤ h (v + (1 / 2 : ℝ) • d) (v + (1 / 2 : ℝ) • d) at hnonneg
    linarith only [hc, hnonneg, hhdd]
  have hsum : H ![v, Jx v] + B ![v, Jx v] = F ![v, Jx v] := by
    rw [← ContinuousAlternatingMap.add_apply, tameInvariantPart_add_antiInvariantPart]
  change -((M ^ 3 * L ^ 2 / 4) * ε ^ 2 * ‖H‖ + L * ε * ‖B‖) ≤ _
  linarith only [hH, hB, hsum]

/-- The invariant coefficient norm is bounded by the previously verified
Cartesian Hermitian trace density, with one fixed coordinate constant. -/
theorem norm_tameInvariantPart_le_traceDensity (J : End) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J)
    (htame : ∀ v ≠ 0, 0 < F ![v, J v]) :
    ‖tameInvariantPart J F‖ ≤
      (2 * ‖flatCoordinateFormEquiv.symm.toContinuousLinearMap‖) * tameHermitianTraceDensity J F := by
  let H := tameInvariantPart J F
  let L := flatCoordinateFormEquiv.symm.toContinuousLinearMap
  have hposTrace := tameHermitianTraceDensity_pos J hJ hpos F htame
  have hc : ‖flatCoordinateFormEquiv H‖ ≤ 2 * tameHermitianTraceDensity J F := by
    apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
    intro k
    rw [Real.norm_eq_abs]
    exact abs_tameInvariant_cartesianCoefficient_le_traceDensity J F hJ hpos htame k
  change ‖H‖ ≤ (2 * ‖L‖) * tameHermitianTraceDensity J F
  calc
    ‖H‖ = ‖L (flatCoordinateFormEquiv H)‖ :=
      congrArg (fun D : PoleTwoForm => ‖D‖) (flatCoordinateFormEquiv.symm_apply_apply H).symm
    _ ≤ ‖L‖ * ‖flatCoordinateFormEquiv H‖ := L.le_opNorm _
    _ ≤ ‖L‖ * (2 * tameHermitianTraceDensity J F) :=
      mul_le_mul_of_nonneg_left hc (norm_nonneg L)
    _ = _ := by ring

/-- A fixed Cartesian operator-norm bound for the anti-invariant part in terms
of its intrinsic norm and metric volume density. -/
theorem norm_tameAntiInvariantPart_le_intrinsic (J : End) (F : PoleTwoForm)
    (hJ : ∀ v, J (J v) = -v) (hpos : HasPositivePairedBasis J) :
    ‖tameAntiInvariantPart J F‖ ≤
      (24 * ‖flatCoordinateFormEquiv.symm.toContinuousLinearMap‖) *
      (Real.sqrt (tameAntiInvariantNormSq J F) *
        tameMetricVolumeDensity J weightedCartesianTangentBasis) := by
  let B := tameAntiInvariantPart J F
  let L := flatCoordinateFormEquiv.symm.toContinuousLinearMap
  let mass := Real.sqrt (tameAntiInvariantNormSq J F) *
    tameMetricVolumeDensity J weightedCartesianTangentBasis
  have hm : 0 ≤ mass :=
    mul_nonneg (Real.sqrt_nonneg _) (tameMetricVolumeDensity_cart_pos J hJ hpos).le
  have hc : ‖flatCoordinateFormEquiv B‖ ≤ 24 * mass := by
    apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
    intro k
    rw [Real.norm_eq_abs]
    simpa only [mass, ← mul_assoc] using
      abs_tameAntiInvariant_cartesianCoefficient_le J F hJ hpos k
  change ‖B‖ ≤ (24 * ‖L‖) * mass
  calc
    ‖B‖ = ‖L (flatCoordinateFormEquiv B)‖ :=
      congrArg (fun D : PoleTwoForm => ‖D‖) (flatCoordinateFormEquiv.symm_apply_apply B).symm
    _ ≤ ‖L‖ * ‖flatCoordinateFormEquiv B‖ := L.le_opNorm _
    _ ≤ ‖L‖ * (24 * mass) := mul_le_mul_of_nonneg_left hc (norm_nonneg L)
    _ = _ := by ring

/-- The one fixed positive reference form gives a strictly positive lower
denominator on all unit vector parameters of the marked lines. -/
theorem TameWallGeometry.exists_uniform_reference_denominator (g : TameWallGeometry) :
    ∃ κ : ℝ, 0 < κ ∧ ∀ p : TameWallPlane g.radius,
      κ ≤ g.reference ![p.vector, g.J p.point p.vector] := by
  let m (p : TameWallPlane g.radius) := g.reference ![p.vector, g.J p.point p.vector]
  have hJ0 : Continuous (fun p : ↥(closedBall (0 : V) g.radius) => g.J p.val) :=
    continuousOn_iff_continuous_domRestrict.mp g.continuousOn_J
  have hJ : Continuous (fun p : TameWallPlane g.radius => g.J p.point) :=
    hJ0.comp continuous_fst
  have hv := TameWallPlane.continuous_vector g.radius
  have hjv : Continuous (fun p : TameWallPlane g.radius => g.J p.point p.vector) := hJ.clm_apply hv
  let r := (ofSubsingletonLIE (𝕜 := ℝ) (E := V) (F := ℝ) (0 : Fin 1)).symm.toContinuousLinearEquiv
  have hc : Continuous (fun p : TameWallPlane g.radius => changedPlaneRightEval g.reference p.vector) := by
    change Continuous (fun p : TameWallPlane g.radius => r (g.reference.curryLeft p.vector))
    exact r.continuous.comp (g.reference.curryLeft.continuous.comp hv)
  have hm : Continuous m := by
    simp only [m, ← changedPlaneRightEval_apply]
    exact hc.clm_apply hjv
  have hSphere : (sphere (0 : V) 1).Nonempty := NormedSpace.sphere_nonempty.mpr zero_le_one
  obtain ⟨v, hv⟩ := hSphere
  let p : TameWallPlane g.radius := (⟨0, mem_closedBall_self g.radius_pos.le⟩, ⟨v, hv⟩)
  obtain ⟨q, _, hq⟩ := isCompact_univ.exists_isMinOn ⟨p, mem_univ p⟩ hm.continuousOn
  exact ⟨m q, g.reference_pos _ q.point_mem _ q.vector_ne_zero, fun a => hq (mem_univ a)⟩

/-- Apply the changed-plane estimate to the actual normalized marked line at
the evaluation point. The positive lower denominator is uniform over its unit
vector parameters, so the estimate depends only on the marked line. -/
theorem tame_changedPlane_normalized_lower_bound
    (g : TameWallGeometry) (p : TameWallLine g) (Jy : End) (F : PoleTwoForm)
    (hJy : ∀ v, Jy (Jy v) = -v) (htame : ∀ v, 0 ≤ F ![v, Jy v])
    {M L ε κ : ℝ} (hM : ‖Jy‖ ≤ M) (hL : ‖g.J p.point - Jy‖ ≤ L * ε)
    (hL0 : 0 ≤ L) (hε : 0 ≤ ε) (hκ : 0 < κ)
    (hden : ∀ v, ‖v‖ = 1 → κ ≤ g.reference ![v, g.J p.point v]) :
    -(((M ^ 3 * L ^ 2 / 4) * ε ^ 2 * ‖tameInvariantPart Jy F‖ +
      L * ε * ‖tameAntiInvariantPart Jy F‖) / κ) ≤
      g.normalizedEvaluation (fun _ => F) p := by
  obtain ⟨q, rfl⟩ := g.exists_markPlane p
  rw [g.normalizedEvaluation_markPlane]
  have hq : κ ≤ g.reference ![q.vector, g.J q.point q.vector] := hden q.vector q.norm_vector
  let loss := (M ^ 3 * L ^ 2 / 4) * ε ^ 2 * ‖tameInvariantPart Jy F‖ +
    L * ε * ‖tameAntiInvariantPart Jy F‖
  change -(loss / κ) ≤ F ![q.vector, g.J q.point q.vector] /
    g.reference ![q.vector, g.J q.point q.vector]
  have hM0 : 0 ≤ M := (norm_nonneg _).trans hM
  have hloss : 0 ≤ loss := by dsimp [loss]; positivity
  have hb : -loss ≤ F ![q.vector, g.J q.point q.vector] :=
    tame_changedPlane_lower_bound _ Jy F hJy htame q.vector q.norm_vector hM hL hL0 hε
  calc
    _ ≤ -(loss / g.reference ![q.vector, g.J q.point q.vector]) :=
      neg_le_neg (div_le_div_of_nonneg_left hloss hκ hq)
    _ ≤ _ := by
      rw [← neg_div]
      exact div_le_div_of_nonneg_right hb (hκ.trans_le hq).le

end SmoothPoincare.QAF
