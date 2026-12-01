import SmoothPoincare.QAF.SphereHomotopy
import SmoothPoincare.MasterTwo.CovariantHodge
import DifferentialGeometry.Topology.Diffeomorph.TimeDependentFlow

/-! # Moser curvature transport on the terminal collar

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E03d, the backward-trajectory step of `lem:ball-match`.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Set SmoothPoincare.MasterTwo
open scoped ContDiff Topology

namespace SmoothPoincare.QAF

private abbrev SpaceTime := PoleModel × ℝ
private abbrev OneForm := PoleModel [⋀^Fin 1]→L[ℝ] ℝ
private abbrev SpaceTimeForm (k : ℕ) := SpaceTime [⋀^Fin k]→L[ℝ] ℝ
private abbrev band (s r : ℝ) : Set PoleModel := {x | |‖x‖ - s| < r}

private theorem band_open (s r : ℝ) : IsOpen (band s r) :=
  isOpen_lt ((continuous_norm.sub continuous_const).abs) continuous_const

private def liftForm {k : ℕ} (A : PoleModel → PoleModel [⋀^Fin k]→L[ℝ] ℝ)
    (p : SpaceTime) : SpaceTimeForm k :=
  (A p.1).compContinuousLinearMap (ContinuousLinearMap.fst ℝ PoleModel ℝ)

private theorem liftForm_contDiffOn {k : ℕ} {U : Set PoleModel}
    {A : PoleModel → PoleModel [⋀^Fin k]→L[ℝ] ℝ} (hA : ContDiffOn ℝ ∞ A U) :
    ContDiffOn ℝ ∞ (liftForm A) (U ×ˢ univ) := by
  let L := compContinuousLinearMapCLM (ι := Fin k) (F := ℝ)
    (ContinuousLinearMap.fst ℝ PoleModel ℝ)
  change ContDiffOn ℝ ∞ (L ∘ A ∘ Prod.fst) (U ×ˢ univ)
  exact L.contDiff.comp_contDiffOn (hA.comp contDiffOn_fst (fun _ hp => hp.1))

private theorem liftForm_extDeriv {k : ℕ}
    {A : PoleModel → PoleModel [⋀^Fin k]→L[ℝ] ℝ} {p : SpaceTime}
    (hA : DifferentiableAt ℝ A p.1) :
    extDeriv (liftForm A) p = liftForm (extDeriv A) p := by
  let P := ContinuousLinearMap.fst ℝ PoleModel ℝ
  have h := extDeriv_pullback (f := P) hA P.contDiff.contDiffAt
    (r := ∞) (by simp [minSmoothness_of_isRCLikeNormedField])
  simp only [ContinuousLinearMap.fderiv] at h
  change extDeriv (liftForm A) p = liftForm (extDeriv A) p at h
  exact h

private theorem extDeriv_one_pair {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : E → E [⋀^Fin 1]→L[ℝ] ℝ) (p u v : E) :
    extDeriv A p ![u, v] = fderiv ℝ A p u ![v] - fderiv ℝ A p v ![u] := by
  rw [extDeriv, alternatizeUncurryFin_apply, Fin.sum_univ_two]
  have h₀ : Fin.removeNth (0 : Fin 2) ![u, v] = ![v] := by
    funext i
    fin_cases i
    rfl
  have h₁ : Fin.removeNth (1 : Fin 2) ![u, v] = ![u] := by
    funext i
    fin_cases i
    rfl
  rw [h₀, h₁]
  simp [sub_eq_add_neg]

private def timeScaledLift (θ : PoleModel → OneForm) (p : SpaceTime) : SpaceTimeForm 1 :=
  p.2 • liftForm θ p

private theorem timeScaledLift_extDeriv_pair (θ : PoleModel → OneForm)
    (p u v : SpaceTime) (hθ : DifferentiableAt ℝ θ p.1) :
    extDeriv (timeScaledLift θ) p ![u, v] =
      p.2 * extDeriv θ p.1 ![u.1, v.1] +
        u.2 * θ p.1 ![v.1] - v.2 * θ p.1 ![u.1] := by
  let P := ContinuousLinearMap.fst ℝ PoleModel ℝ
  let S := ContinuousLinearMap.snd ℝ PoleModel ℝ
  let L := compContinuousLinearMapCLM (ι := Fin 1) (F := ℝ) P
  have hlift : HasFDerivAt (liftForm θ) (L.comp ((fderiv ℝ θ p.1).comp P)) p :=
    L.hasFDerivAt.comp p (hθ.hasFDerivAt.comp p P.hasFDerivAt)
  have hfun := (S.hasFDerivAt.smul hlift).fderiv
  change fderiv ℝ (timeScaledLift θ) p = _ at hfun
  have hslot (w z : SpaceTime) :
      fderiv ℝ (timeScaledLift θ) p w ![z] =
        p.2 * fderiv ℝ θ p.1 w.1 ![z.1] + w.2 * θ p.1 ![z.1] := by
    rw [hfun]
    change (p.2 • liftForm (fun _ => fderiv ℝ θ p.1 w.1) p +
      w.2 • liftForm θ p) ![z] = _
    simp only [ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply, smul_eq_mul]
    change p.2 * fderiv ℝ θ p.1 w.1 (P ∘ ![z]) + w.2 * θ p.1 (P ∘ ![z]) = _
    rw [show P ∘ ![z] = ![z.1] from by
      funext i
      fin_cases i
      rfl]
  rw [extDeriv_one_pair, hslot, hslot, extDeriv_one_pair]
  ring

private def collarSpaceTimeForm (F : PoleModel → PoleTwoForm) (θ : PoleModel → OneForm)
    (p : SpaceTime) : SpaceTimeForm 2 :=
  liftForm F p + extDeriv (timeScaledLift θ) p

private theorem collarSpaceTimeForm_contDiffOn {U : Set PoleModel} (hU : IsOpen U)
    {F : PoleModel → PoleTwoForm} {θ : PoleModel → OneForm}
    (hF : ContDiffOn ℝ ∞ F U) (hθ : ContDiffOn ℝ ∞ θ U) :
    ContDiffOn ℝ ∞ (collarSpaceTimeForm F θ) (U ×ˢ univ) :=
  (liftForm_contDiffOn hF).add
    (DifferentialForm.contDiffOn_extDeriv_infty (timeScaledLift θ)
      (contDiffOn_snd.smul (liftForm_contDiffOn hθ)) (hU.prod isOpen_univ))

private theorem collarSpaceTimeForm_closed {F : PoleModel → PoleTwoForm}
    {θ : PoleModel → OneForm} {p : SpaceTime} (hF : DifferentiableAt ℝ F p.1)
    (hθ : ContDiffAt ℝ ∞ θ p.1) (hclosed : extDeriv F p.1 = 0) :
    extDeriv (collarSpaceTimeForm F θ) p = 0 := by
  let L₁ := compContinuousLinearMapCLM (ι := Fin 1) (F := ℝ)
    (ContinuousLinearMap.fst ℝ PoleModel ℝ)
  let L₂ := compContinuousLinearMapCLM (ι := Fin 2) (F := ℝ)
    (ContinuousLinearMap.fst ℝ PoleModel ℝ)
  have hθt : ContDiffAt ℝ ∞ (timeScaledLift θ) p :=
    contDiff_snd.contDiffAt.smul
      (L₁.contDiff.contDiffAt.comp p (hθ.comp p contDiff_fst.contDiffAt))
  have hLiftF : DifferentiableAt ℝ (liftForm F) p :=
    L₂.differentiableAt.comp p
      (hF.comp p differentiableAt_fst)
  have hdθt : DifferentiableAt ℝ (extDeriv (timeScaledLift θ)) p := by
    have hd : ContDiffAt ℝ ∞ (fderiv ℝ (timeScaledLift θ)) p :=
      hθt.fderiv_right (by simp)
    exact ((alternatizeUncurryFinCLM ℝ SpaceTime ℝ).contDiff.contDiffAt.comp p hd).differentiableAt
      (by simp)
  change extDeriv (fun q => liftForm F q + extDeriv (timeScaledLift θ) q) p = 0
  rw [extDeriv_fun_add hLiftF hdθt, liftForm_extDeriv hF,
    extDeriv_extDeriv_apply hθt (by simp [minSmoothness_of_isRCLikeNormedField]), add_zero, liftForm,
    hclosed]
  rfl

private theorem collarSpaceTimeForm_pair (F G : PoleModel → PoleTwoForm)
    (θ : PoleModel → OneForm) (p u v : SpaceTime) (hθ : DifferentiableAt ℝ θ p.1)
    (hdθ : extDeriv θ p.1 = G p.1 - F p.1) :
    collarSpaceTimeForm F θ p ![u, v] =
      ((1 - p.2) • F p.1 + p.2 • G p.1) ![u.1, v.1] +
        u.2 * θ p.1 ![v.1] - v.2 * θ p.1 ![u.1] := by
  rw [collarSpaceTimeForm, ContinuousAlternatingMap.add_apply,
    timeScaledLift_extDeriv_pair θ p u v hθ, hdθ]
  have hLift : liftForm F p ![u, v] = F p.1 ![u.1, v.1] := by
    apply congrArg (F p.1)
    funext i
    fin_cases i <;> rfl
  rw [hLift]
  simp only [ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.sub_apply,
    ContinuousAlternatingMap.smul_apply, smul_eq_mul]
  ring

variable (X : ℝ × PoleModel → PoleModel) (hX : ContDiff ℝ ∞ X) (hXc : HasCompactSupport X)

private def flowTimeGraph (p : SpaceTime) : SpaceTime :=
  (Diffeomorph.timeDependentFlow X hX hXc 1 p.2 p.1, p.2)

private theorem flowTimeGraph_contDiff : ContDiff ℝ ∞ (flowTimeGraph X hX hXc) :=
  ((Diffeomorph.contDiff_timeDependentFlow X hX hXc).comp
    (contDiff_const.prodMk (contDiff_snd.prodMk contDiff_fst))).prodMk contDiff_snd

private theorem fderiv_flowTimeGraph_space (y : PoleModel) (t : ℝ) (v : PoleModel) :
    fderiv ℝ (flowTimeGraph X hX hXc) (y, t) (v, 0) =
      (fderiv ℝ (fun x => Diffeomorph.timeDependentFlow X hX hXc 1 t x) y v, 0) := by
  let g : PoleModel → SpaceTime := fun x => (x, t)
  have hg : HasFDerivAt g (ContinuousLinearMap.inl ℝ PoleModel ℝ) y :=
    (hasFDerivAt_id y).prodMk (hasFDerivAt_const t y)
  have hcomp := ((flowTimeGraph_contDiff X hX hXc).differentiable (by simp)
    (y, t)).hasFDerivAt.comp y hg
  have hspatial := (Diffeomorph.timeDependentFlow X hX hXc 1 t).contMDiff.contDiff
  have hs := (hspatial.differentiable (by simp) y).hasFDerivAt.prodMk (hasFDerivAt_const t y)
  have he := DFunLike.congr_fun (hcomp.fderiv.symm.trans hs.fderiv) v
  exact he

private theorem fderiv_flowTimeGraph_time (y : PoleModel) (t : ℝ) :
    fderiv ℝ (flowTimeGraph X hX hXc) (y, t) (0, 1) =
      (X (t, Diffeomorph.timeDependentFlow X hX hXc 1 t y), 1) := by
  let g : ℝ → SpaceTime := fun u => (y, u)
  have hg : HasFDerivAt g (ContinuousLinearMap.inr ℝ PoleModel ℝ) t :=
    hasFDerivAt_prodMk_right y t
  have hcomp := ((flowTimeGraph_contDiff X hX hXc).differentiable (by simp)
    (y, t)).hasFDerivAt.comp t hg
  have hcurve := Diffeomorph.isIntegralCurve_timeDependentFlow X hX hXc 1 y t
  have hs := hcurve.hasFDerivAt.prodMk (hasFDerivAt_id t)
  have he := DFunLike.congr_fun (hcomp.fderiv.symm.trans hs.fderiv) 1
  simpa [ContinuousLinearMap.toSpanSingleton_apply] using he

set_option maxHeartbeats 400000 in
/-- The actual backward flow transports the initial curvature to the terminal
curvature on an open band whenever the trajectories stay in the region where
the Moser contraction equation holds. The equality gives both Cartesian slots. -/
theorem curvature_eq_pullback_timeDependentFlow {s d a : ℝ}
    (_hs : 0 < s) (hd : 0 < d) (_ha : 0 < a)
    (F_c F_e : PoleModel → PoleTwoForm) (Θ : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ)
    (hFc : ContDiffOn ℝ ∞ F_c {x | |‖x‖ - s| < 2 * d})
    (_hFe : ContDiffOn ℝ ∞ F_e {x | |‖x‖ - s| < 2 * d})
    (hΘ : ContDiffOn ℝ ∞ Θ {x | |‖x‖ - s| < 2 * d})
    (hclosed : ∀ x, |‖x‖ - s| < 2 * d → extDeriv F_c x = 0)
    (hdΘ : ∀ x, |‖x‖ - s| < 2 * d → extDeriv Θ x = F_e x - F_c x)
    (hcontract : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x, |‖x‖ - s| < d →
      ((1 - t) • F_c x + t • F_e x).curryLeft (X (t, x)) = -Θ x)
    (htrap : ∀ y, |‖y‖ - s| < a → ∀ t ∈ Icc (0 : ℝ) 1,
      |‖Diffeomorph.timeDependentFlow X hX hXc 1 t y‖ - s| < d)
    (y : PoleModel) (hy : |‖y‖ - s| < a) :
    F_e y = (F_c (Diffeomorph.timeDependentFlow X hX hXc 1 0 y)).compContinuousLinearMap
      (fderiv ℝ (fun x => Diffeomorph.timeDependentFlow X hX hXc 1 0 x) y) := by
  let Φ (t : ℝ) (z : PoleModel) := Diffeomorph.timeDependentFlow X hX hXc 1 t z
  let g := flowTimeGraph X hX hXc
  -- Pull the closed form F_c + d(t Θ) back along the spacetime flow.
  let B := collarSpaceTimeForm F_c Θ
  let η (p : SpaceTime) := (B (g p)).compContinuousLinearMap (fderiv ℝ g p)
  let U := band s (2 * d) ×ˢ (univ : Set ℝ)
  have hU : IsOpen U := (band_open _ _).prod isOpen_univ
  have hg : ContDiff ℝ ∞ g := flowTimeGraph_contDiff X hX hXc
  have hB : ContDiffOn ℝ ∞ B U := collarSpaceTimeForm_contDiffOn (band_open _ _) hFc hΘ
  have hη : ContDiffOn ℝ ∞ η (g ⁻¹' U) :=
    DifferentialForm.contDiffOn_pullback_infty g B hg.contDiffOn hB (fun _ h => h)
      (hU.preimage hg.continuous)
  have hmem (z : PoleModel) (hz : |‖z‖ - s| < a) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      g (z, t) ∈ U := by
    refine ⟨(htrap z hz t ht).trans ?_, mem_univ _⟩
    linarith
  have hMixed (z : PoleModel) (hz : |‖z‖ - s| < a) (t : ℝ)
      (ht : t ∈ Icc (0 : ℝ) 1) : contractCylinderTime (η (z, t)) = 0 := by
    apply ContinuousAlternatingMap.ext
    intro v
    have hv : v = ![v 0] := by
      funext i
      fin_cases i
      rfl
    rw [hv, contractCylinderTime_apply]
    let w := fderiv ℝ (Φ t) z (v 0)
    change B (g (z, t)) (fderiv ℝ g (z, t) ∘ ![(0, 1), (v 0, 0)]) = 0
    have hvec : fderiv ℝ g (z, t) ∘ ![(0, 1), (v 0, 0)] =
        ![(X (t, Φ t z), 1), (w, 0)] := by
      funext i
      fin_cases i
      · exact fderiv_flowTimeGraph_time X hX hXc z t
      · exact fderiv_flowTimeGraph_space X hX hXc z t (v 0)
    rw [hvec]
    have hpt : Φ t z ∈ band s (2 * d) := (hmem z hz t ht).1
    have hΘd : DifferentiableAt ℝ Θ (Φ t z) :=
      (hΘ.contDiffAt ((band_open s (2 * d)).mem_nhds hpt)).differentiableAt (by simp)
    have hΘeq : extDeriv Θ (Φ t z) = F_e (Φ t z) - F_c (Φ t z) :=
      hdΘ (Φ t z) hpt
    change collarSpaceTimeForm F_c Θ (Φ t z, t) ![(X (t, Φ t z), 1), (w, 0)] = 0
    rw [collarSpaceTimeForm_pair F_c F_e Θ (Φ t z, t) (X (t, Φ t z), 1) (w, 0) hΘd hΘeq]
    have heval := DFunLike.congr_fun (hcontract t ht (Φ t z) (htrap z hz t ht)) ![w]
    rw [curryLeft_apply_apply, ContinuousAlternatingMap.neg_apply] at heval
    change ((1 - t) • F_c (Φ t z) + t • F_e (Φ t z)) ![X (t, Φ t z), w] =
      -Θ (Φ t z) ![w] at heval
    change ((1 - t) • F_c (Φ t z) + t • F_e (Φ t z)) ![X (t, Φ t z), w] +
      1 * Θ (Φ t z) ![w] - 0 * Θ (Φ t z) ![X (t, Φ t z)] = 0
    rw [heval, one_mul, zero_mul, sub_zero, neg_add_cancel]
  have hHorizontal (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      cylinderHorizontal (η (y, t)) =
        ((1 - t) • F_c (Φ t y) + t • F_e (Φ t y)).compContinuousLinearMap
          (fderiv ℝ (Φ t) y) := by
    apply ContinuousAlternatingMap.ext
    intro v
    let D := fderiv ℝ (Φ t) y
    let w := fun i => (D (v i), (0 : ℝ))
    change B (g (y, t)) (fun i => fderiv ℝ g (y, t) (v i, 0)) =
      ((1 - t) • F_c (Φ t y) + t • F_e (Φ t y)) (D ∘ v)
    have hvec : (fun i => fderiv ℝ g (y, t) (v i, 0)) = ![w 0, w 1] := by
      funext i
      fin_cases i
      · exact fderiv_flowTimeGraph_space X hX hXc y t (v 0)
      · exact fderiv_flowTimeGraph_space X hX hXc y t (v 1)
    rw [hvec]
    have hpt : Φ t y ∈ band s (2 * d) := (hmem y hy t ht).1
    have hΘd : DifferentiableAt ℝ Θ (Φ t y) :=
      (hΘ.contDiffAt ((band_open s (2 * d)).mem_nhds hpt)).differentiableAt (by simp)
    have hΘeq : extDeriv Θ (Φ t y) = F_e (Φ t y) - F_c (Φ t y) :=
      hdΘ (Φ t y) hpt
    change collarSpaceTimeForm F_c Θ (Φ t y, t) ![w 0, w 1] = _
    rw [collarSpaceTimeForm_pair F_c F_e Θ (Φ t y, t) (w 0) (w 1) hΘd hΘeq]
    simp only [w, zero_mul, add_zero, sub_zero]
    congr 1
    funext i
    fin_cases i <;> rfl
  let H (t : ℝ) := cylinderHorizontal (η (y, t))
  have hConst (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : HasDerivAt H 0 t := by
    have hpt := hmem y hy t ht
    have hηd := (hη.contDiffAt ((hU.preimage hg.continuous).mem_nhds
      (show (y, t) ∈ g ⁻¹' U from hpt))).differentiableAt (by simp)
    have hFcAt := (hFc.contDiffAt ((band_open s (2 * d)).mem_nhds hpt.1)).differentiableAt (by simp)
    have hΘAt := hΘ.contDiffAt ((band_open s (2 * d)).mem_nhds hpt.1)
    have hηclosed : extDeriv η (y, t) = 0 := by
      change extDeriv (fun p => (B (g p)).compContinuousLinearMap (fderiv ℝ g p)) (y, t) = 0
      rw [extDeriv_pullback ((hB.contDiffAt (hU.mem_nhds hpt)).differentiableAt (by simp))
        hg.contDiffAt (by simp [minSmoothness_of_isRCLikeNormedField]),
        collarSpaceTimeForm_closed hFcAt hΘAt (hclosed _ hpt.1)]
      rfl
    -- Mixed cancellation holds on an open neighborhood of the terminal point.
    have hz : (fun z => contractCylinderTime (η (z, t))) =ᶠ[𝓝 y] fun _ => 0 := by
      filter_upwards [(band_open s a).mem_nhds hy] with z hz
      exact hMixed z hz t ht
    have hzero : extDeriv (fun z => contractCylinderTime (η (z, t))) y = 0 := by
      rw [hz.extDeriv_eq, extDeriv, fderiv_fun_const, Pi.zero_apply,
        ← alternatizeUncurryFinCLM_apply, _root_.map_zero]
    simpa only [H, hzero] using hasDerivAt_cylinderHorizontal_of_closed η y t hηd hηclosed
  have hEq : H 1 = H 0 :=
    (convex_Icc (0 : ℝ) 1).is_const_of_fderivWithin_eq_zero
      (fun t ht => (hConst t ht).differentiableAt.differentiableWithinAt)
      (fun t ht => by
        rw [(hConst t ht).hasFDerivAt.hasFDerivWithinAt.fderivWithin
          (uniqueDiffOn_Icc_zero_one t ht)]
        ext v
        simp)
      (by simp) (by simp)
  change cylinderHorizontal (η (y, 1)) = cylinderHorizontal (η (y, 0)) at hEq
  rw [hHorizontal 1 (by simp), hHorizontal 0 (by simp)] at hEq
  have hid : (F_e y).compContinuousLinearMap (ContinuousLinearMap.id ℝ PoleModel) = F_e y :=
    ContinuousAlternatingMap.ext fun _ => rfl
  simpa [Φ, hid] using hEq

end SmoothPoincare.QAF
