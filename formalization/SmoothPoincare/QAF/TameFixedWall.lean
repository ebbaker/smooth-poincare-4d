import SmoothPoincare.QAF.TameTraceIntegral
import SmoothPoincare.QAF.TameRadialLevi

/-! # Integrable Hermitian trace up to the original wall

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The coordinate chart is adapted at the centre. The Levi coercivity radius
is chosen inside the original wall and the rest is a compact smooth annulus.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff RealInnerProductSpace Topology

namespace SmoothPoincare.QAF

local notation "E" => PoleModel
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- The trace density is integrable all the way to the prescribed wall.
Only the centre requires an adapted Euclidean frame. The smaller ball,
its complete cutoff family, and the outer annulus use the same data. -/
theorem integrableOn_tameHermitianTraceDensity_fixedWall
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {U V : Set E} {R : ℝ}
    (hU : IsOpen U) (hV : IsOpen V) (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J V)
    (hAdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hJdom : closedBall 0 R ⊆ V)
    (hcomplex : ∀ x ∈ closedBall (0 : E) R, ∀ v, J x (J x v) = -v)
    (hpos0 : HasPositivePairedBasis (J 0))
    (horth : ∀ u v, ⟪J 0 u, J 0 v⟫ = ⟪u,v⟫)
    (htame : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤) :
    IntegrableOn (fun x => tameHermitianTraceDensity (J x) (extDeriv A x))
      (roundShell 0 R) volume := by
  have hzero : (0 : E) ∈ closedBall 0 R := mem_closedBall_self hR.le
  have hJ0 := hJ.contDiffAt (hV.mem_nhds (hJdom hzero))
  obtain ⟨r, hr, hLevi⟩ := tameRadialLevi_exists_ball_complexLine_lowerBound J
    (hJ0.of_le (by simp)) (hcomplex 0 hzero) horth
  obtain ⟨p, hp, hpair⟩ := Metric.mem_nhds_iff.mp
    (eventually_hasPositivePairedBasis hJ0.continuousAt hpos0)
  let s := min (min r p) (R / 2)
  have hs : 0 < s := lt_min (lt_min hr hp) (half_pos hR)
  have hsr : s ≤ r := (min_le_left ..).trans (min_le_left ..)
  have hsp : s ≤ p := (min_le_left ..).trans (min_le_right ..)
  have hsR : s ≤ R := (min_le_right ..).trans (half_le_self hR.le)
  have hsub : roundShell 0 s ⊆ roundShell 0 R := fun _ hx => ⟨hx.1, hx.2.trans_le hsR⟩
  have hball : closedBall (0 : E) s ⊆ closedBall 0 R := closedBall_subset_closedBall hsR
  have hsmall := (integrableOn_tameHermitianTraceDensity_of_finiteVolume
    (R := s) (c := 2) hU hV hs (by norm_num)
    (fun _ hx => hAdom ⟨hx.1, hx.2.trans hsR⟩) (hball.trans hJdom) hA hJ
    (fun x hx => hcomplex x (mem_closedBall_zero_iff.mpr (hsub hx).2.le))
    (fun x hx => hpair (mem_ball_zero_iff.mpr (hx.2.trans_le hsp)))
    (fun x hx => htame x (hsub hx)) ((measure_mono hsub).trans_lt hfinite)
    (fun x hx => hLevi x (hx.2.trans_le hsr))).1
  let K := {x : E | s ≤ ‖x‖ ∧ ‖x‖ ≤ R}
  have hKV : K ⊆ V := fun _ hx => hJdom (mem_closedBall_zero_iff.mpr hx.2)
  have hKU : K ⊆ U := fun _ hx => hAdom ⟨hs.trans_le hx.1,hx.2⟩
  have hK : IsCompact K := (isCompact_closedBall (0 : E) R).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter (isClosed_le continuous_norm continuous_const))
    (fun x hx => mem_closedBall_zero_iff.mpr hx.2)
  have hcont := continuous_tameHermitianTraceDensity.comp_continuousOn
    ((hJ.continuousOn.mono hKV).prodMk
      ((DifferentialForm.contDiffOn_extDeriv_infty A hA hU).continuousOn.mono hKU))
  apply (hsmall.union (hcont.integrableOn_compact hK)).mono_set
  intro x hx
  by_cases h : ‖x‖ < s
  · exact Or.inl ⟨hx.1,h⟩
  · exact Or.inr ⟨le_of_not_gt h,hx.2.le⟩

end SmoothPoincare.QAF
