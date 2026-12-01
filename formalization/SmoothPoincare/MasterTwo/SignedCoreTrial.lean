import SmoothPoincare.MasterTwo.SignedHarmonicBoundary
import Mathlib.Analysis.Real.Pi.Bounds

/-! # Exact margins for the fixed E03 trial calculations

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The measured geometric inputs are verified in the compact-core trial note.
-/

namespace SmoothPoincare.MasterTwo

open MeasureTheory Metric Set
open scoped ENNReal RealInnerProductSpace

/-- The round shell has squared energy `5 * π ^ 2 / 2`, each moment is
one, and the global negative trial energy is zero. -/
theorem roundCoreTrialBracket :
    1 - (1 / 1024 : ℝ) * (Real.sqrt (96 / 5) / (Real.pi * (1 / 4 : ℝ) ^ 3)) *
        Real.sqrt (5 * Real.pi ^ 2 / 2) = 1 - Real.sqrt 3 / 4 := by
  have hH : Real.sqrt (5 * Real.pi ^ 2 / 2) = Real.sqrt (5 / 2) * Real.pi := by
    rw [show 5 * Real.pi ^ 2 / 2 = 5 / 2 * Real.pi ^ 2 by ring,
      Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 5 / 2), Real.sqrt_sq Real.pi_pos.le]
  have hroots : Real.sqrt (96 / 5) * Real.sqrt (5 / 2) = 4 * Real.sqrt 3 := by
    rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 96 / 5)]
    rw [show (96 / 5 : ℝ) * (5 / 2) = 16 * 3 by norm_num,
      Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 16)]
    rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 4)]
  rw [hH]
  have hfactor : (1 / 1024 : ℝ) *
      (Real.sqrt (96 / 5) / (Real.pi * (1 / 4 : ℝ) ^ 3)) *
      (Real.sqrt (5 / 2) * Real.pi) =
        (Real.sqrt (96 / 5) * Real.sqrt (5 / 2)) / 16 := by
    field_simp [Real.pi_pos.ne']
    ring
  rw [hfactor, hroots]
  ring

theorem roundCoreTrialBracket_gt_half :
    (1 / 2 : ℝ) <
      1 - (1 / 1024 : ℝ) * (Real.sqrt (96 / 5) / (Real.pi * (1 / 4 : ℝ) ^ 3)) *
        Real.sqrt (5 * Real.pi ^ 2 / 2) := by
  rw [roundCoreTrialBracket]
  have hs : Real.sqrt 3 < 2 :=
    (Real.sqrt_lt (by norm_num) (by norm_num)).mpr (by norm_num)
  linarith

/-- On the native second cap the measured moments are one. The physical
residual lower bound `13 < E` alone outweighs those moments. -/
theorem nativeSecondCapTrialBracket_lt_negTwentyThousand
    {E H η : ℝ} (hE : 13 < E) (hH : 0 ≤ H) (hη : 0 ≤ η) :
    1 - (Real.sqrt (24 / 5) / (Real.pi * (1 / 50 : ℝ) ^ 2)) * E -
      η * (Real.sqrt (96 / 5) / (Real.pi * (1 / 50 : ℝ) ^ 3)) * H < -20000 := by
  have hs : (2 : ℝ) < Real.sqrt (24 / 5) := by
    rw [Real.lt_sqrt (by norm_num)]
    norm_num
  have hp : Real.pi < 22 / 7 := Real.pi_lt_d4.trans (by norm_num)
  have hc : (1590 : ℝ) <
      Real.sqrt (24 / 5) / (Real.pi * (1 / 50 : ℝ) ^ 2) := by
    apply (lt_div_iff₀ (by positivity)).2
    calc
      _ < 2 := by nlinarith
      _ < _ := hs
  have hcost := mul_lt_mul hc hE.le (by norm_num : (0 : ℝ) < 13) (by positivity :
    0 ≤ Real.sqrt (24 / 5) / (Real.pi * (1 / 50 : ℝ) ^ 2))
  have hnet : 0 ≤ η * (Real.sqrt (96 / 5) / (Real.pi * (1 / 50 : ℝ) ^ 3)) * H := by
    positivity
  linarith

private theorem roundShell_measure :
    (volume : Measure BallKernelSpace).real
      (ball 0 (3 / 2) \ closedBall 0 (1 / 2)) = 5 * Real.pi ^ 2 / 2 := by
  rw [measureReal_sdiff (closedBall_subset_ball (by norm_num)) measurableSet_closedBall]
  have hdim : Module.finrank ℝ BallKernelSpace = 2 * 2 := by simp
  simp only [Measure.real, InnerProductSpace.volume_ball_of_dim_even hdim,
    InnerProductSpace.volume_closedBall_of_dim_even hdim, hdim, ENNReal.toReal_mul,
    ENNReal.toReal_pow]
  simp only [ENNReal.toReal_ofReal (by norm_num : (0 : ℝ) ≤ 3 / 2),
    ENNReal.toReal_ofReal (by norm_num : (0 : ℝ) ≤ 1 / 2),
    ENNReal.toReal_ofReal (by positivity : (0 : ℝ) ≤ Real.pi ^ 2 / ↑(Nat.factorial 2))]
  norm_num
  ring

/-- Apply the signed estimate to the constant unit column in the Euclidean
chart of the round control. The finite net here comes from compactness. -/
theorem roundCoreTrialChart (γ : EuclideanSpace ℝ (Fin 6)) (hγ : ‖γ‖ = 1) :
    let Ω := ball (0 : BallKernelSpace) 1
    let S := ball (0 : BallKernelSpace) (3 / 2) \ closedBall 0 (1 / 2)
    ∃ net : Finset (frontier Ω), net.Nonempty ∧
      (∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ 1 / 1024) ∧
      (∀ y ∈ net, quarticBallKernelShellMoment (1 / 4) S (fun _ => ⟪γ, γ⟫) y = 1) ∧
      (∀ z ∈ closure Ω, 1 - Real.sqrt 3 / 4 ≤
        ⟪(fun _ : BallKernelSpace => γ) z, γ⟫) := by
  classical
  let Ω := ball (0 : BallKernelSpace) 1
  let S := ball (0 : BallKernelSpace) (3 / 2) \ closedBall 0 (1 / 2)
  have hfront : frontier Ω = sphere 0 1 := frontier_ball _ one_ne_zero
  have hcompact : IsCompact (frontier Ω) := hfront ▸ isCompact_sphere _ _
  have hfrontNonempty : (frontier Ω).Nonempty := by
    rw [hfront]
    exact NormedSpace.sphere_nonempty.mpr zero_le_one
  have hCover : ∀ x ∈ frontier Ω, ball x (1 / 4) ⊆ S := by
    intro x hx z hz
    have hxNorm : ‖x‖ = 1 := by simpa [hfront, mem_sphere, dist_zero_right] using hx
    have hzDist : dist z x < 1 / 4 := hz
    have hu := dist_triangle z x 0
    have hl := dist_triangle x z 0
    rw [dist_comm x z, dist_zero_right, hxNorm, dist_zero_right] at hl
    rw [dist_zero_right, dist_zero_right, hxNorm] at hu
    constructor
    · rw [mem_ball, dist_zero_right]
      linarith
    · rw [mem_closedBall, dist_zero_right]
      linarith
  obtain ⟨net, hnetCover⟩ := hcompact.elim_finite_subcover
    (fun x : frontier Ω => ball (x : BallKernelSpace) (1 / 1024)) (fun _ => isOpen_ball) (by
      intro x hx
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, mem_ball_self (by norm_num)⟩)
  have hnet : ∀ x ∈ frontier Ω, ∃ y ∈ net, dist x (y : BallKernelSpace) ≤ 1 / 1024 := by
    intro x hx
    obtain ⟨y, hy, hdist⟩ := mem_iUnion₂.mp (hnetCover hx)
    exact ⟨y, hy, (show dist x (y : BallKernelSpace) < 1 / 1024 from hdist).le⟩
  have hne : net.Nonempty := by
    obtain ⟨x, hx⟩ := hfrontNonempty
    obtain ⟨y, hy, _⟩ := hnet x hx
    exact ⟨y, hy⟩
  have hS : MeasurableSet S := measurableSet_ball.diff measurableSet_closedBall
  have hinner : ⟪γ, γ⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hγ, one_pow]
  have hm (y : frontier Ω) : quarticBallKernelShellMoment (1 / 4) S (fun _ => ⟪γ, γ⟫) y = 1 := by
    simpa only [quarticBallKernelShellMoment, hinner, mul_one] using
      quarticBallKernel_shell_mass (by norm_num) hS (hCover y y.property)
  refine ⟨net, hne, hnet, fun y _ => hm y, ?_⟩
  have htrialN :
      (∫ _ in S, ‖γ‖ ^ 2) = 5 * Real.pi ^ 2 / 2 := by
    rw [hγ, one_pow, setIntegral_const, smul_eq_mul, mul_one]
    exact roundShell_measure
  have : IsFiniteMeasure ((volume : Measure BallKernelSpace).restrict S) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact (measure_mono sdiff_subset).trans_lt measure_ball_lt_top⟩
  have hcase := quarticBallKernel_open_harmonic_signed_closure_lowerBound
    (ℓ := 1 / 4) (η := 1 / 1024) (E := 0) (H := Real.sqrt (5 * Real.pi ^ 2 / 2))
    (U := univ) (w := fun _ => γ) (Q := fun _ => γ) (by norm_num)
    hS isOpen_ball isBounded_ball (subset_univ _) (fun _ _ => subset_univ _) hCover hγ
    (InnerProductSpace.harmonicOnNhd_const _) (memLp_const γ)
    (by simpa only [sub_self] using (memLp_const (0 : EuclideanSpace ℝ (Fin 6))))
    (by simp) (by rw [htrialN]) net hne hnet
  simp only [hm, Finset.inf'_const, mul_zero, sub_zero, roundCoreTrialBracket] at hcase
  exact hcase

end SmoothPoincare.MasterTwo
