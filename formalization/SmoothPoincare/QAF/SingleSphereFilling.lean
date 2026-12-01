import SmoothPoincare.QAF.HopfSphere

/-! # One cut and its marked exterior

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
Both one-sphere criteria use the closed measured ball in the free chart.
-/
noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold
namespace SmoothPoincare.QAF.OrdinaryCut
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} (C : OrdinaryCut T q)

def singleSphereChart {s : ℝ} (hs : 0 < s) (hb : closedBall 0 s ⊆ C.freeChart)
    (n : RoundLink) : C.puncturedChartOpen :=
  ⟨shellSphereParameter s n, (hb (by
    rw [mem_closedBall_zero_iff, shellSphereParameter, norm_smul, Real.norm_of_nonneg hs.le,
      mem_sphere_zero_iff_norm.mp n.property, mul_one])).1, shellSphereParameter_ne_zero hs n⟩

omit [I.Boundaryless] in
theorem singleSphereChart_smooth {s : ℝ} (hs : 0 < s) (hb : closedBall 0 s ⊆ C.freeChart) :
    ContMDiff 𝓘₃ 𝓘₄ ∞ (C.singleSphereChart hs hb) :=
  (ContMDiff.subtypeVal_comp_iff _ _).mp (shellSphereParameter_smooth s)

/-- Primitive and curvature both come from the specified exterior on the entire cut. -/
def singleSpherePrimitive {s : ℝ} (hs : 0 < s) (hb : closedBall 0 s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) : DifferentialForm 𝓘₃ RoundLink 1 :=
  (C.chartExteriorPrimitive E).pullback (C.singleSphereChart hs hb) (C.singleSphereChart_smooth hs hb)

def singleSphereTrace {s : ℝ} (hs : 0 < s) (hb : closedBall 0 s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) : DifferentialForm 𝓘₃ RoundLink 2 :=
  (C.singleSpherePrimitive hs hb E).exteriorDerivative

theorem singleSphereTrace_apply {s : ℝ} (hs : 0 < s) (hb : closedBall 0 s ⊆ C.freeChart)
    (E : MarkedPrimitive T (twicePunctured p q)) (n : RoundLink) :
    C.singleSphereTrace hs hb E n =
      (C.exteriorCoordinateCurvature E (shellSphereParameter s n)).compContinuousLinearMap
        (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) := by
  rw [singleSphereTrace, singleSpherePrimitive, ← DifferentialForm.exteriorDerivative_pullback,
    DifferentialForm.pullback_apply, C.chartExteriorPrimitive_curvature]
  congr 1
  exact (DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓘₃) (J := 𝓘₄)
    (C.singleSphereChart hs hb) n).symm

theorem singleSphereTrace_eq_wholeTrace {s : ℝ} (hs : 0 < s)
    (hb : closedBall 0 (2*s) ⊆ C.freeChart) (E : MarkedPrimitive T (twicePunctured p q)) :
    C.singleSphereTrace hs ((closedBall_subset_closedBall (by linarith)).trans hb) E =
      C.wholeTrace hs hb E := by
  apply ContMDiffSection.ext
  intro n
  rw [C.singleSphereTrace_apply, C.wholeTrace_eq_coordinateTrace]

/-- The marked output includes the original chart and Euler germ, the open
retained primitive equality and its pointwise consequence all the way to the rim. -/
def HasEulerGermFilling (s : ℝ) (E : MarkedPrimitive T (twicePunctured p q)) (m : ℝ) : Prop :=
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
        (m • constantEulerPrimitive hopfSigma (φ x).val).compContinuousLinearMap (mfderiv I 𝓘₄ φ x)

theorem hasEulerGermFilling_of_preliminary {s m ρ : ℝ} (hs : 0 < s)
    (hb : closedBall 0 s ⊆ C.freeChart) (E : MarkedPrimitive T (twicePunctured p q))
    (A : PoleModel → OneForm) (hA : ContDiff ℝ ∞ A)
    (hp : ∀ x, 0 < orientedSquare (extDeriv A x)) (hρ : 0 < ρ)
    (hcenter : ∀ x, ‖x‖ < ρ → A x = m • constantEulerPrimitive hopfSigma x)
    (htrace : (compactHodgeEuclideanForm A hA).exteriorDerivative.pullback
      (shellSphereParameter s) (shellSphereParameter_smooth s) = C.singleSphereTrace hs hb E) :
    C.HasEulerGermFilling s E m := by
  have hm : EqualCollarTrace s (extDeriv A) (C.exteriorCoordinateCurvature E) := by
    intro n
    have ht := DFunLike.congr_fun htrace n
    rw [DifferentialForm.pullback_apply, compactHodgeEuclideanForm_exteriorDerivative,
      C.singleSphereTrace_apply] at ht
    exact ht
  obtain ⟨R,B,φ,hφ,hchart,hcap,hext,hout,r,hr,hg⟩ :=
    C.exists_positiveFilling_of_tangential_eq E hs ⊤ (fun x hx => ⟨Set.mem_univ x, hb hx⟩)
      A hA.contDiffOn (fun x _ => hp x) hm
  refine ⟨R,B,φ,hφ,hchart,hcap,hext,hout,min r ρ,lt_min hr hρ,?_⟩
  intro x hx
  rw [hg x (lt_min_iff.mp hx).1, hcenter _ (lt_min_iff.mp hx).2]

end SmoothPoincare.QAF.OrdinaryCut
