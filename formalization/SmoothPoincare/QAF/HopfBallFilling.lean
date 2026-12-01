import SmoothPoincare.QAF.SingleSphereFilling
import SmoothPoincare.QAF.HopfRayEmbedding
import SmoothPoincare.QAF.HopfReebTest

/-! # Filling an exact Hopf trace on the chosen marked exterior

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
QAF-F10-E04, R01–R09, `prop:ball-hopf`.
-/
noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.QAF
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

/-- The pullback scales the Euler primitive in both the argument and the base
point. The equality is an equality of smooth one-forms on the whole sphere. -/
theorem hopfRayCap_trace {s : ℝ} (hs : 0 < s) (h : RoundLink → ℝ)
    (hh : ContMDiff 𝓘₃ 𝓘(ℝ,ℝ) ∞ h) (hp : ∀ n, 0 < h n)
    {a : PoleModel → ℝ} (ha : ContDiff ℝ ∞ a)
    (hsphere : ∀ n, a (shellSphereParameter s n) = Real.sqrt (h n)/s) :
    (compactHodgeEuclideanForm (hopfRayCap hopfSigma a) (contDiff_hopfRayCap _ ha)).pullback
      (shellSphereParameter s) (shellSphereParameter_smooth s) = hopfProfile h hh := by
  apply ContMDiffSection.ext
  intro n
  rw [DifferentialForm.pullback_apply, compactHodgeEuclideanForm_apply, hopfRayCap, hsphere,
    ContinuousAlternatingMap.compContinuousLinearMap_smul, eulerPrimitive_sphere_scale, smul_smul]
  have he : (Real.sqrt (h n)/s)^2*s^2 = h n := by
    rw [div_pow, div_mul_cancel₀ _ (pow_ne_zero _ hs.ne'), Real.sq_sqrt (hp n).le]
  rw [he]
  rfl

/-- On all of Cartesian space the preliminary ray cap has the sharp stated
lower bound, the Euler center germ, and the prescribed full cut curvature. -/
theorem exists_preliminaryHopfRayCap {s : ℝ} (hs : 0 < s)
    (h : RoundLink → ℝ) (hh : ContMDiff 𝓘₃ 𝓘(ℝ,ℝ) ∞ h) (hp : ∀ n, 0 < h n) :
    ∃ (k₀ : ℝ) (a : PoleModel → ℝ) (ha : ContDiff ℝ ∞ a), 0 < k₀ ∧
      Topology.IsOpenEmbedding (hopfRayMap a) ∧
      (∀ x, 2*k₀^4 ≤ orientedSquare (extDeriv (hopfRayCap hopfSigma a) x)) ∧
      (∀ x, ‖x‖ < s/4 → hopfRayCap hopfSigma a x = k₀^2 • constantEulerPrimitive hopfSigma x) ∧
      extDeriv (hopfRayCap hopfSigma a) 0 = k₀^2 • hopfSigma ∧
      (∀ (r : ℝ) (n : RoundLink), s/2 ≤ r →
        a (shellSphereParameter r n) = Real.sqrt (h n)/s) ∧
      (compactHodgeEuclideanForm (hopfRayCap hopfSigma a) (contDiff_hopfRayCap _ ha)).exteriorDerivative.pullback
        (shellSphereParameter s) (shellSphereParameter_smooth s) = (hopfProfile h hh).exteriorDerivative := by
  obtain ⟨k,a,hk,ha,hl,hd,hi,ho⟩ := exists_hopfRayScale_with_outer_plateau hs h hh hp
  have hinner (x) (hx : ‖x‖ < s/4) :
      hopfRayCap hopfSigma a x = k^2 • constantEulerPrimitive hopfSigma x := by
    rw [hopfRayCap, hi x hx]
  refine ⟨k,a,ha,hk,isOpenEmbedding_hopfRayMap ha (fun x => hk.trans_le (hl x)) hd,?_,hinner,?_,ho,?_⟩
  · intro x
    rw [orientedSquare_hopfRayCap _ ha, orientedSquare_hopfSigma]
    have h := mul_le_mul (pow_le_pow_left₀ hk.le (hl x) 3)
      ((hl x).trans (le_add_of_nonneg_right (hd x))) hk.le (pow_nonneg (hk.le.trans (hl x)) _)
    nlinarith only [h]
  · have he : hopfRayCap hopfSigma a =ᶠ[𝓝 0] fun x => k^2 • constantEulerPrimitive hopfSigma x := by
      filter_upwards [Metric.ball_mem_nhds (0 : PoleModel) (show 0 < s/4 by positivity)] with x hx
      exact hinner x (mem_ball_zero_iff.mp hx)
    rw [he.extDeriv_eq]
    let L : PoleModel → OneForm := fun x => constantEulerPrimitive hopfSigma x
    refine (extDeriv_smul (x := (0 : PoleModel)) (k^2) L).trans ?_
    change k^2 • extDeriv L 0 = _
    have hcurv := constantEulerPrimitive_curvature hopfSigma 0
    rw [constantEulerPrimitive, compactHodgeEuclideanForm_exteriorDerivative] at hcurv
    exact congrArg (fun z : PoleTwoForm => k^2 • z) hcurv
  · rw [DifferentialForm.exteriorDerivative_pullback, hopfRayCap_trace hs h hh hp ha
      (fun n => ho s n (by linarith))]

namespace OrdinaryCut
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

/-- The exact Hopf test gives the marked filling with the same retained
exterior and the positive Euler germ in the original chart. -/
theorem exists_positiveFilling_of_exactHopfTrace (C : OrdinaryCut T q) {s : ℝ}
    (hs : 0 < s) (hb : closedBall 0 s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (h : RoundLink → ℝ)
    (hh : ContMDiff 𝓘₃ 𝓘(ℝ,ℝ) ∞ h) (hp : ∀ n, 0 < h n)
    (htrace : C.singleSphereTrace hs hb E = (hopfProfile h hh).exteriorDerivative) :
    ∃ k₀ > 0, C.HasEulerGermFilling s E (k₀^2) := by
  obtain ⟨k,a,ha,hk,_,hpos,hi,_,_,ht⟩ := exists_preliminaryHopfRayCap hs h hh hp
  exact ⟨k,hk,C.hasEulerGermFilling_of_preliminary hs hb E _ (contDiff_hopfRayCap _ ha)
    (fun x => lt_of_lt_of_le (by positivity) (hpos x)) (by positivity) hi (ht.trans htrace.symm)⟩

/-- The same-exterior criterion stated entirely in terms of the measured trace. -/
theorem exists_positiveFilling_of_hopfReebTest (C : OrdinaryCut T q) {s : ℝ}
    (hs : 0 < s) (hb : closedBall 0 s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) :
    let b := C.singleSphereTrace hs hb E
    (∀ n, 0 < hopfTraceQuotient b n) →
    (∀ (n : RoundLink) (i : Fin 3), i ≠ 0 → b n ![hopfReeb n, hopfAngular n i] =
      -(show ℝ from mfderiv 𝓘₃ 𝓘(ℝ,ℝ) (hopfTraceQuotient b) n (hopfAngular n i))) →
    ∃ k₀ > 0, C.HasEulerGermFilling s E (k₀^2) := by
  intro b hp hR
  obtain ⟨h,hh,hpos,heq⟩ := (exists_positive_hopfProfile_iff b).mpr ⟨hp,hR⟩
  exact C.exists_positiveFilling_of_exactHopfTrace hs hb E h hh hpos heq

end OrdinaryCut
end SmoothPoincare.QAF
