import SmoothPoincare.QAF.TameFixedWall
import SmoothPoincare.QAF.TameCoefficientMass
import SmoothPoincare.QAF.TamePunctureWeakClosure

/-! # Coefficient extension across a finite-volume tame puncture

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
All conclusions use one extending structure, one primitive, and the original ball.
Weak closure tests the full ball and allows any representative value at the centre.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry MeasureTheory Metric Set Filter
open SmoothPoincare.MasterTwo
open scoped ContDiff RealInnerProductSpace

namespace SmoothPoincare.QAF

local notation "E" => PoleModel
local notation "Alt" k => E [⋀^Fin k]→L[ℝ] ℝ

/-- Finite volume gives the two Hermitian coefficient estimates and a closed
locally integrable two-form on the whole ball. Tests are smooth one-forms
compactly supported strictly inside the prescribed wall. -/
theorem finiteVolume_tameCoefficientExtension
    {A : E → Alt 1} {J : E → E →L[ℝ] E} {U V : Set E} {R : ℝ}
    (hU : IsOpen U) (hV : IsOpen V) (hR : 0 < R)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ J V)
    (hAdom : {x : E | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hJdom : closedBall 0 R ⊆ V)
    (hcomplex : ∀ x ∈ closedBall (0 : E) R, ∀ v, J x (J x v) = -v)
    (hpos : ∀ x ∈ closedBall (0 : E) R, HasPositivePairedBasis (J x))
    (horth : ∀ u v, ⟪J 0 u, J 0 v⟫ = ⟪u,v⟫)
    (htame : ∀ x ∈ roundShell 0 R, ∀ v ≠ 0, 0 < extDeriv A x ![v,J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤) :
    IntegrableOn (fun x => tameHermitianTraceDensity (J x) (extDeriv A x)) (ball 0 R) volume ∧
    MemLp (fun x => Real.sqrt (tameAntiInvariantNormSq (J x) (extDeriv A x))) 2
      (tamePuncturedVolume J R) ∧
    ∀ G : E → Alt 2, EqOn G (extDeriv A) (roundShell 0 R) →
      IntegrableOn G (ball 0 R) volume ∧ ∀ α : E → Alt 1, ContDiff ℝ ∞ α →
        HasCompactSupport α → tsupport α ⊆ ball 0 R →
        (∫ x in ball 0 R, (G x ∧[ℝ] extDeriv α x) weightedCartesianTangentBasis) = 0 := by
  let S := roundShell 0 R
  have hS : MeasurableSet S := ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)).measurableSet
  have hSK : S ⊆ closedBall (0 : E) R := fun _ hx => mem_closedBall_zero_iff.mpr hx.2.le
  have hSU : S ⊆ U := fun _ hx => hAdom ⟨hx.1,hx.2.le⟩
  have htrace := integrableOn_tameHermitianTraceDensity_fixedWall hU hV hR hA hJ hAdom hJdom
    hcomplex (hpos 0 (mem_closedBall_self hR.le)) horth htame hfinite
  have hB := tameAntiInvariant_memLp_two_of_finiteVolume hU hA hSU
    (hJ.continuousOn.mono (hSK.trans hJdom)) (fun x hx => hcomplex x (hSK hx))
    (fun x hx => hpos x (hSK hx)) htame hfinite
  have hF := integrableOn_tameCurvature_of_traceDensity_and_finiteVolume hU hA hSU
    (hJ.continuousOn.mono hJdom) (fun x hx => hcomplex x (hSK hx))
    (fun x hx => hpos x (hSK hx)) htame hfinite htrace
  have hμ := Measure.restrict_congr_set (roundShell_ae_eq_ball R)
  refine ⟨?_, hB, ?_⟩
  · unfold IntegrableOn at htrace ⊢
    rwa [← hμ]
  · intro G hG
    have heq : G =ᵐ[volume.restrict S] extDeriv A := (ae_restrict_mem hS).mono hG
    constructor
    · unfold IntegrableOn
      rw [← hμ]
      exact hF.congr heq.symm
    · intro α hα hc hs
      rw [← hμ]
      have hweak := integral_roundShell_curvature_wedge_test_eq_zero hR (hA.mono hSU)
        hF.norm hα hc hs
      exact (integral_congr_ae (heq.mono fun x hx =>
        congrArg (fun z : Alt 2 => (z ∧[ℝ] extDeriv α x) weightedCartesianTangentBasis) hx)).trans hweak

end SmoothPoincare.QAF
