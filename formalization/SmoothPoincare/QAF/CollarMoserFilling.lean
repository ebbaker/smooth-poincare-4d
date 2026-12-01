import SmoothPoincare.QAF.CollarMoserPath
import SmoothPoincare.QAF.CollarCurvatureTransport
import SmoothPoincare.QAF.CollarInverseCap
import SmoothPoincare.QAF.CollarGauge
import SmoothPoincare.QAF.DyadicAnnulusForms
import SmoothPoincare.QAF.DyadicMarkedCap

/-! # Matching a positive cap to the same exterior from one tangential trace
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
QAF-F10-E03, R01–R09, `lem:ball-match`.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.QAF.OrdinaryCut
set_option backward.isDefEq.respectTransparency false

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

private theorem mem_collar_iff {x : PoleModel} {s a : ℝ} :
    x ∈ collarOpen s a ↔ |‖x‖-s| < a := by
  change (s-a < ‖x‖ ∧ ‖x‖ < s+a) ↔ _
  rw [abs_lt]
  constructor <;> rintro ⟨h₁,h₂⟩ <;> constructor <;> linarith

/-- The corrected cap lives on the original cap domain, has its prescribed
center germ, and equals the exact exterior on a whole open two-sided collar. -/
theorem exists_matchedCartesianCap_of_tangential_eq (C : OrdinaryCut T q)
    (E : MarkedPrimitive T (twicePunctured p q)) {s : ℝ} (hs : 0 < s)
    (U : Opens PoleModel) (hball : closedBall 0 s ⊆ (U : Set PoleModel) ∩ C.freeChart)
    (A : PoleModel → OneForm) (hA : ContDiffOn ℝ ∞ A U)
    (hpos : ∀ x ∈ U, 0 < orientedSquare (extDeriv A x))
    (htrace : EqualCollarTrace s (extDeriv A) (C.exteriorCoordinateCurvature E)) :
    ∃ (A' : DifferentialForm 𝓘₄ U 1) (ρ b : ℝ), 0 < ρ ∧ 0 < b ∧ b < s ∧
      (∀ x : U, 0 < orientedSquare (A'.exteriorDerivative x)) ∧
      (∀ x : U, ‖x.val‖ < ρ → A' x = A x.val) ∧
      ∃ (hi : collarOpen s b ≤ U) (he : collarOpen s b ≤ C.puncturedChartOpen),
        ∀ x : collarOpen s b, A' (Opens.inclusion hi x) =
          C.chartExteriorPrimitive E (Opens.inclusion he x) := by
  let F := extDeriv A
  let G := C.exteriorCoordinateCurvature E
  obtain ⟨P⟩ := C.nonempty_collarMoserPath E hs U.isOpen hball A hA hpos htrace
  let φ := Diffeomorph.timeDependentFlow P.field P.smooth P.compact 1 0
  let K := Prod.snd '' tsupport P.field
  have hK : IsCompact K := P.compact.image continuous_snd
  have hsub : K ⊆ {x : PoleModel | |‖x‖-s| < 2*P.d} := by
    rintro _ ⟨z,hz,rfl⟩
    exact P.support z hz
  have hband : {x : PoleModel | |‖x‖-s| < 2*P.d} ⊆ U := fun x hx => (P.inside x (le_of_lt hx)).1.1
  have hfix : EqOn φ id Kᶜ := (Diffeomorph.timeDependentFlow_eqOn_compl_image_tsupport
    P.field P.smooth P.compact 1 0).1
  obtain ⟨_, hsm, hcurv, hp, hcenter, _⟩ :=
    collarInverseCap_spec U.isOpen A hA hpos φ hK hsub hband hfix P.away
  let Astar := openCartesianForm U (collarInverseCap A φ) hsm
  let a := P.d * Real.exp (-P.C) / 2
  have hd := P.hd
  have hds := P.away
  have ha : 0 < a := by dsimp [a]; positivity
  have had : a ≤ P.d/2 := by
    have he := Real.exp_le_one_iff.mpr (neg_nonpos.mpr P.nonneg)
    dsimp [a]; linarith [mul_le_mul_of_nonneg_left he hd.le]
  have has : a < s := by linarith
  have hi : collarOpen s a ≤ U := fun x hx => hband (show |‖x‖-s| < 2*P.d from
    (mem_collar_iff.mp hx).trans_le (by linarith))
  have he : collarOpen s a ≤ C.puncturedChartOpen := by
    intro x hx
    have hm := P.inside x ((mem_collar_iff.mp hx).le.trans (by linarith))
    exact ⟨hm.1.2.1,hm.2⟩
  have hG : ContDiffOn ℝ ∞ G {x | |‖x‖-s| < 2*P.d} := by
    intro x hx
    have hm := P.inside x (le_of_lt hx)
    exact (C.exteriorCoordinateCurvature_germ E hm.1.2.1 hm.2).1.contDiffWithinAt
  have hTr := curvature_eq_pullback_timeDependentFlow P.field P.smooth P.compact hs hd ha F G P.theta
    ((DifferentialForm.contDiffOn_extDeriv_infty A hA U.isOpen).mono hband)
    hG P.theta_smooth (fun x hx => extDeriv_extDeriv_apply
      (hA.contDiffAt (U.isOpen.mem_nhds (hband hx))) (by simp [minSmoothness_of_isRCLikeNormedField]))
    P.derivative (fun t ht x hx => P.solves t ht x hx.le) P.trapped
  have hfull (x : collarOpen s a) : Astar.exteriorDerivative (Opens.inclusion hi x) =
      (C.chartExteriorPrimitive E).exteriorDerivative (Opens.inclusion he x) := by
    rw [C.chartExteriorPrimitive_curvature, openCartesianForm_exteriorDerivative,
      hcurv _ (hi x.property)]
    exact (hTr x.val (mem_collar_iff.mp x.property)).symm
  obtain ⟨A',hD,h₀,heq⟩ := exists_twoSidedCollarGaugeReplacement ha has hi he
    Astar (C.chartExteriorPrimitive E) hfull
  let hm := collarOpen_mono s (show a/2 ≤ a by linarith)
  refine ⟨A',s-2*P.d,a/2,sub_pos.mpr hds,by positivity,by linarith,?_,?_,
    hm.trans hi,hm.trans he,?_⟩
  · intro x
    rw [hD, openCartesianForm_exteriorDerivative]
    exact hp x.val x.property
  · intro x hx
    rw [h₀ x (by linarith)]
    exact hcenter hx
  · intro x
    exact heq (Opens.inclusion hm x) x.property

/-- The marked filling on the original puncture retains the actual exterior
on its open retained set and outside the cut, and the cap's original
Cartesian germ at the ordinary point. -/
theorem exists_positiveFilling_of_tangential_eq (C : OrdinaryCut T q)
    (E : MarkedPrimitive T (twicePunctured p q)) {s : ℝ} (hs : 0 < s)
    (U : Opens PoleModel) (hball : closedBall 0 s ⊆ (U : Set PoleModel) ∩ C.freeChart)
    (A : PoleModel → OneForm) (hA : ContDiffOn ℝ ∞ A U)
    (hpos : ∀ x ∈ U, 0 < orientedSquare (extDeriv A x))
    (htrace : EqualCollarTrace s (extDeriv A) (C.exteriorCoordinateCurvature E)) :
    ∃ (R : LocalBallReplacement C s E) (B : MarkedPrimitive T (poleOpen p))
      (φ : R.cap → cartesianCapBall s), ContMDiff I 𝓘₄ ∞ φ ∧
      (∀ x, (φ x).val = C.chart.chart (Opens.inclusion R.cap_in x)) ∧
      restrictSmoothFormOfLE R.cap_in B.form = R.primitive ∧
      restrictSmoothFormOfLE (R.retained_in.trans inf_le_left) B.form =
        restrictSmoothFormOfLE R.retained_in E.form ∧
      (∀ x : twicePunctured p q, OutsideCut C s x →
        B.form (Opens.inclusion inf_le_left x) = E.form x) ∧
      ∃ ρ > 0, ∀ x : R.cap, ‖(φ x).val‖ < ρ →
        B.form (Opens.inclusion R.cap_in x) =
          (A (φ x).val).compContinuousLinearMap (mfderiv I 𝓘₄ φ x) := by
  obtain ⟨A',ρ,b,hρ,hb,hbs,hp,h₀,hi,he,hm⟩ :=
    C.exists_matchedCartesianCap_of_tangential_eq E hs U hball A hA hpos htrace
  have hBU : cartesianCapBall s ≤ U := fun _ hx => (hball (ball_subset_closedBall hx)).1
  let Ac := restrictSmoothFormOfLE hBU A'
  have hAc (z : cartesianCapBall s) : 0 < orientedSquare (Ac.exteriorDerivative z) := by
    simpa only [Ac, curvature_restrict, restrictSmoothFormOfLE_apply] using hp (Opens.inclusion hBU z)
  obtain ⟨R,φ,hφ,hchart,hcap,_⟩ := C.exists_localBallReplacement_of_cartesianCap hs hb hbs
    (fun x hx => (hball hx).2) E Ac hAc (fun z hz => by
      have hzs := mem_ball_zero_iff.mp z.property
      let w : collarOpen s b := ⟨z.val,hz,by linarith⟩
      have h := hm w
      rw [C.chartExteriorPrimitive_apply] at h
      rw [show Ac z = A' (Opens.inclusion hBU z) from restrictSmoothFormOfLE_apply _ _ _]
      exact h)
  obtain ⟨B,hc,hr,ho⟩ := R.paste
  refine ⟨R,B,φ,hφ,hchart,hc,hr,ho,ρ,hρ,?_⟩
  intro x hx
  have h := DFunLike.congr_fun (hc.trans hcap) x
  rw [restrictSmoothFormOfLE_apply, DifferentialForm.pullback_apply] at h
  change B.form (Opens.inclusion R.cap_in x) = (Ac (φ x)).compContinuousLinearMap _ at h
  simpa only [Ac, restrictSmoothFormOfLE_apply, h₀ (Opens.inclusion hBU (φ x)) hx] using h

/-- The cap supplier consumed by the exact Hopf and pinching applications. -/
theorem nonempty_localBallReplacement_of_tangential_eq (C : OrdinaryCut T q)
    (E : MarkedPrimitive T (twicePunctured p q)) {s : ℝ} (hs : 0 < s)
    (U : Opens PoleModel) (hball : closedBall 0 s ⊆ (U : Set PoleModel) ∩ C.freeChart)
    (A : PoleModel → OneForm) (hA : ContDiffOn ℝ ∞ A U)
    (hpos : ∀ x ∈ U, 0 < orientedSquare (extDeriv A x))
    (htrace : EqualCollarTrace s (extDeriv A) (C.exteriorCoordinateCurvature E)) :
    Nonempty (LocalBallReplacement C s E) := by
  obtain ⟨R,_⟩ := C.exists_positiveFilling_of_tangential_eq E hs U hball A hA hpos htrace
  exact ⟨R⟩

end SmoothPoincare.QAF.OrdinaryCut
