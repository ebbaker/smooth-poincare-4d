import SmoothPoincare.QAF.TameDyadicGaugeNorm
import SmoothPoincare.QAF.TameDyadicTraceMass
import SmoothPoincare.QAF.TameDyadicTransitionEnergy
import SmoothPoincare.QAF.TameDyadicWallExhaustion
import SmoothPoincare.QAF.TameWallSparseRepair

/-! # Finite volume and coefficient extension from isolated dyadic gauges

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 14-E05, checkout `54ac9cca2b03`. Exact serving settings are unavailable.
This assembles the fixed Cartesian argument in TAM §12 and E29 and uses the
existing finite-volume coefficient and relative wall repair theorems.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff ENNReal RealInnerProductSpace Topology

namespace SmoothPoincare.QAF

local notation "E" => PoleModel
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ
local notation "e" => weightedCartesianTangentBasis

private theorem isOpen_roundShell (r R : ℝ) : IsOpen (roundShell r R) :=
  (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)

/-- Finite lower limit of the scaled gauge norm of the original primitive
gives finite unhalved square volume on the fixed punctured ball. -/
theorem finiteCurvatureSquareVolume_of_finiteDyadicGaugeLiminf
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {U W : Set E} {R : ℝ}
    (hU : IsOpen U) (hW : IsOpen W) (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J W)
    (hAdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hJdom : closedBall 0 R ⊆ W)
    (hcomplex : ∀ x ∈ closedBall (0 : E) R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ closedBall (0 : E) R, HasPositivePairedBasis (J x))
    (htame : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (hliminf : liminf (dyadicGaugeNorm A) (𝓝[>] (0 : ℝ)) < ⊤) :
    cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤ := by
  obtain ⟨M, hM, hgauges⟩ := exists_cofinal_smoothDyadicGauges_of_finite_liminf hliminf
  obtain ⟨L, _, htrace⟩ := exists_uniform_dyadic_transition_trace_bound hW hJ hJdom hM.le
  obtain ⟨ρ, hρ⟩ := (isCompact_closedBall (0 : E) R).exists_bound_of_continuousOn
    (continuous_tameMetricVolumeDensity.comp_continuousOn (hJ.continuousOn.mono hJdom))
  let ρmax := max ρ 0
  let wall := outwardRoundFlux (cartesianHelicityForm A) R
  let loss := 8 * M * L + 36864 * Real.pi ^ 2 * M ^ 2 * ρmax
  apply finiteCurvatureSquareVolume_of_uniform_dyadicWeightedIntegrals hU hR hAdom hA
  · intro x hx hxR
    have hxB := mem_closedBall_zero_iff.mpr hxR
    obtain ⟨b, hb01, hb23, hbpos⟩ := hpos x hxB
    exact (tame_wedge_square_pos_and_antiInvariant_bound _ _ b (hcomplex x hxB)
      hb01 hb23 (htame x hx hxR) e hbpos).1.le
  · refine ⟨2 * (wall + loss), fun δ hδ => ?_⟩
    have hsmall : 0 < min 1 (min δ R / 2) :=
      lt_min zero_lt_one (div_pos (lt_min hδ hR) (by norm_num))
    obtain ⟨r, hr, hrsmall, f, hf, hfbound⟩ := hgauges _ hsmall
    have hr₁ : r ≤ 1 := hrsmall.le.trans (min_le_left _ _)
    have hrmin : r < min δ R / 2 := hrsmall.trans_le (min_le_right _ _)
    have hrδ : 2 * r < δ := by linarith [min_le_left δ R]
    have hrR : 2 * r < R := by linarith [min_le_right δ R]
    refine ⟨r, hr, hrδ, hrR, ?_⟩
    let S := roundShell r (2 * r)
    let T := roundShell (17 * r / 16) (31 * r / 16)
    let P := A - cartesianGaugeDifferential f
    let K : Set E := {x | r ≤ ‖x‖ ∧ ‖x‖ ≤ R}
    have hKU : K ⊆ U := fun _ hx => hAdom ⟨hr.trans_le hx.1, hx.2⟩
    have hKB : K ⊆ closedBall (0 : E) R := fun _ hx => mem_closedBall_zero_iff.mpr hx.2
    have hSK : S ⊆ K := fun _ hx => ⟨hx.1.le, (hx.2.trans hrR).le⟩
    have hTK : T ⊆ S := fun _ hx => ⟨lt_trans (by linarith) hx.1, lt_trans hx.2 (by linarith)⟩
    have houterK : roundShell r R ⊆ K := fun _ hx => ⟨hx.1.le, hx.2.le⟩
    have hAS : ContDiffOn ℝ ∞ A S := hA.mono (hSK.trans hKU)
    have hS := isOpen_roundShell r (2 * r)
    have hPS : ContDiffOn ℝ ∞ P S := hAS.sub (cartesianGaugeDifferential_contDiffOn hS hf)
    have hcurv (x : E) (hx : x ∈ S) : extDeriv P x = extDeriv A x :=
      extDeriv_sub_cartesianGaugeDifferential hS hAS hf hx
    have hmass := htrace r hr hr₁ hrR.le P hPS hfbound
      (fun x hx => hcomplex x (hKB (hSK hx))) (fun x hx => hpos x (hKB (hSK hx)))
      (fun x hx v hv => by rw [hcurv x hx]; exact htame x (hr.trans hx.1) (hSK hx).2 v hv)
    have htrace_eq : EqOn (fun x => tameHermitianTraceDensity (J x) (extDeriv P x))
        (fun x => tameHermitianTraceDensity (J x) (extDeriv A x)) T := by
      intro x hx
      change tameHermitianTraceDensity (J x) (extDeriv P x) =
        tameHermitianTraceDensity (J x) (extDeriv A x)
      rw [hcurv x (hTK hx)]
    rw [setIntegral_congr_fun (isOpen_roundShell _ _).measurableSet htrace_eq] at hmass
    have hρmax : ∀ x ∈ T, tameMetricVolumeDensity (J x) e ≤ ρmax :=
      fun x hx => (Real.le_norm_self _).trans ((hρ x (hKB (hSK (hTK hx)))).trans (le_max_left _ _))
    have henergy := abs_dyadicCutoffTransition_sub_gauge_le_traceMass_add_half_square
      hr hrR hU hKU hA (hJ.continuousOn.mono (hKB.trans hJdom)) hf hM.le (le_max_right ρ 0)
      (fun x hx => by simpa only [Pi.sub_apply] using hfbound x hx) hρmax
      (fun x hx => hcomplex x (hKB (houterK hx))) (fun x hx => hpos x (hKB (houterK hx)))
      (fun x hx => htame x (hr.trans hx.1) hx.2.le) hmass
    have hstokes := integral_roundShell_dyadicWeighted_eq_outwardFlux_sub_transition
      hr hrR.le hU hKU hA
    rw [← dyadicCutoffTransition_sub_cartesianGaugeDifferential hr hAS hf] at hstokes
    change (∫ x in roundShell r R, dyadicRadialCutoff hr x ^ 2 *
      cartesianCurvatureSquareDensity A x) ≤ 2 * (wall + loss)
    dsimp only [wall, loss]
    linarith only [hstokes, henergy, neg_abs_le (dyadicCutoffTransition hr A P)]

/-- The same primitive yields finite square volume, an integrable Hermitian
trace, a square-integrable anti-invariant part and a weakly closed extension
for every representative agreeing on the punctured ball. -/
theorem sparseGauge_closedL1Extension
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {U W : Set E} {R : ℝ}
    (hU : IsOpen U) (hW : IsOpen W) (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J W)
    (hAdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hJdom : closedBall 0 R ⊆ W)
    (hcomplex : ∀ x ∈ closedBall (0 : E) R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ closedBall (0 : E) R, HasPositivePairedBasis (J x))
    (horth : ∀ u v, ⟪J 0 u, J 0 v⟫ = ⟪u,v⟫)
    (htame : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (hliminf : liminf (dyadicGaugeNorm A) (𝓝[>] (0 : ℝ)) < ⊤) :
    cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤ ∧
    IntegrableOn (fun x => tameHermitianTraceDensity (J x) (extDeriv A x)) (ball 0 R) volume ∧
    MemLp (fun x => Real.sqrt (tameAntiInvariantNormSq (J x) (extDeriv A x))) 2
      (tamePuncturedVolume J R) ∧
    ∀ G : E → Alt 2, EqOn G (extDeriv A) (roundShell 0 R) →
      IntegrableOn G (ball 0 R) volume ∧ ∀ α : E → Alt 1, ContDiff ℝ ∞ α →
        HasCompactSupport α → tsupport α ⊆ ball 0 R →
        (∫ x in ball 0 R, (G x ∧[ℝ] extDeriv α x) e) = 0 := by
  have hfinite := finiteCurvatureSquareVolume_of_finiteDyadicGaugeLiminf
    hU hW hR hA hJ hAdom hJdom hcomplex hpos htame hliminf
  exact ⟨hfinite, finiteVolume_tameCoefficientExtension hU hW hR hA hJ hAdom hJdom
    hcomplex hpos horth (fun x hx => htame x hx.1 hx.2.le) hfinite⟩

/-- At the fixed reference normalization, the finite dyadic lower limit gives
relative repairs at the original wall and at each smaller positive radius. -/
theorem exists_relativeTamingRepair_of_finiteGaugeLiminf (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (hI : g.J 0 = j.I)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : E → Alt 1} {U W : Set E} (hU : IsOpen U) (hW : IsOpen W)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ g.J W)
    (hAdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U) (hJdom : closedBall 0 g.radius ⊆ W)
    (hpos : ∀ x ∈ closedBall (0 : E) g.radius, HasPositivePairedBasis (g.J x))
    (htame : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v])
    (hliminf : liminf (dyadicGaugeNorm A) (𝓝[>] (0 : ℝ)) < ⊤) :
    HasTameWallRelativeRepair g A g.radius ∧
      ∀ r, 0 < r → r < g.radius → HasTameWallRelativeRepair g A r := by
  have hfinite := finiteCurvatureSquareVolume_of_finiteDyadicGaugeLiminf hU hW g.radius_pos
    hA hJ hAdom hJdom g.sq_neg hpos htame hliminf
  exact ⟨finiteVolume_tameWallRelativeRepair g j hI href hU hW hA hJ hAdom hJdom hpos htame hfinite,
    (finiteVolume_iff_arbitrarilySmallTameWallRelativeRepairs g j hI href hU hW hA hJ
      hAdom hJdom hpos htame).mp hfinite⟩

end SmoothPoincare.QAF
