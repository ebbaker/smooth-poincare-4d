import SmoothPoincare.QAF.DyadicGauge
import SmoothPoincare.QAF.DyadicPolarTrace
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct

/-! # Cartesian coefficients as smooth forms on the open marked annulus
For Edward B. Baker III, 1 December 2026, with OpenAI Codex.
The open-subset tangent identification preserves the full exterior derivative.
-/

noncomputable section
open Bundle DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.QAF
set_option backward.isDefEq.respectTransparency false
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "Alt" k => PoleModel [⋀^Fin k]→L[ℝ] ℝ

private theorem coefficient_germ {k : ℕ} {U : Opens PoleModel} {b : PoleModel → Alt k}
    (hb : ContDiffOn ℝ ∞ b U) (x : U) :
    ∃ g : PoleModel → Alt k, ContDiff ℝ ∞ g ∧ g =ᶠ[𝓝 x.val] b := by
  obtain ⟨r,hr,hsub⟩ := Metric.mem_nhds_iff.mp (U.isOpen.mem_nhds x.property)
  let f : ContDiffBump x.val := ⟨r/4,r/2,by positivity,by linarith⟩
  refine ⟨fun y => f y • b y, contDiff_iff_contDiffAt.mpr (fun y => ?_), ?_⟩
  · by_cases hy : y ∈ U
    · exact f.contDiff.contDiffAt.smul (hb.contDiffAt (U.isOpen.mem_nhds hy))
    have hout : y ∉ closedBall x.val f.rOut := fun h => hy (hsub
      ((closedBall_subset_ball (show f.rOut < r from by change r/2 < r; linarith)) h))
    refine (contDiffAt_const (c := (0 : Alt k))).congr_of_eventuallyEq ?_
    filter_upwards [isClosed_closedBall.isOpen_compl.mem_nhds hout] with z hz
    rw [f.zero_of_le_dist (le_of_lt (lt_of_not_ge (show ¬ dist z x.val ≤ f.rOut from hz))), zero_smul]
  · filter_upwards [f.eventuallyEq_one] with y hy
    rw [hy, Pi.one_apply, one_smul]

/-- Bundle a smooth Cartesian coefficient field on its own open domain. -/
def openCartesianForm {k : ℕ} (U : Opens PoleModel) (b : PoleModel → Alt k)
    (hb : ContDiffOn ℝ ∞ b U) : DifferentialForm 𝓘₄ U k := by
  refine ⟨fun x => b x.val, fun x => ?_⟩
  obtain ⟨g,hg,he⟩ := coefficient_germ hb x
  let A := restrictSmoothForm U (compactHodgeEuclideanForm g hg)
  apply (A.contMDiff x).congr_of_eventuallyEq
  filter_upwards [continuous_subtype_val.continuousAt.preimage_mem_nhds he] with y hy
  change (TotalSpace.mk' (Alt k) y (b y.val)) = ⟨y,A y⟩
  rw [show A y = g y.val from restrictSmoothForm_apply _ _ _, hy]

/-- The derivative of the bundled form is the ordinary Cartesian derivative on the open set. -/
theorem openCartesianForm_exteriorDerivative {k : ℕ} (U : Opens PoleModel)
    (b : PoleModel → Alt k) (hb : ContDiffOn ℝ ∞ b U) (x : U) :
    (openCartesianForm U b hb).exteriorDerivative x = extDeriv b x.val := by
  classical
  let j : PoleModel → U := fun z => if hz : z ∈ U then ⟨z,hz⟩ else x
  have he {z : PoleModel} (hz : z ∈ U) : (Subtype.val ∘ j) =ᶠ[𝓝 z] id := by
    filter_upwards [U.isOpen.mem_nhds hz] with w hw
    change (j w).val = w
    rw [show j w = ⟨w,hw⟩ from dite_eq_left hw]
  have hj : ContMDiffOn 𝓘₄ 𝓘₄ ∞ j U := by
    intro z hz
    apply ContMDiffAt.contMDiffWithinAt
    apply (ContMDiffAt.subtypeVal_comp_iff U j z).mp
    exact contMDiffAt_id.congr_of_eventuallyEq (he hz)
  have hd {z : PoleModel} (hz : z ∈ U) : mfderiv 𝓘₄ 𝓘₄ j z = ContinuousLinearMap.id ℝ PoleModel := by
    exact (DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓘₄) (J := 𝓘₄) j z).symm.trans
      (((he hz).mfderiv_eq (I := 𝓘₄) (I' := 𝓘₄)).trans (mfderiv_id (I := 𝓘₄) (x := z)))
  let A := openCartesianForm U b hb
  have heq : coordinatePullback A j =ᶠ[𝓝 x.val] b := by
    filter_upwards [U.isOpen.mem_nhds x.property] with z hz
    ext v
    change b (j z).val ((mfderiv 𝓘₄ 𝓘₄ j z : PoleModel →L[ℝ] PoleModel) ∘ v) = b z v
    rw [hd hz, show j z = ⟨z,hz⟩ from dite_eq_left hz]
    rfl
  calc
    A.exteriorDerivative x = coordinatePullback A.exteriorDerivative j x.val := by
      ext v
      change A.exteriorDerivative x v = A.exteriorDerivative (j x.val)
        ((mfderiv 𝓘₄ 𝓘₄ j x.val : PoleModel →L[ℝ] PoleModel) ∘ v)
      rw [hd x.property, show j x.val = x from dite_eq_left x.property]
      rfl
    _ = extDeriv (coordinatePullback A j) x.val :=
      (coordinatePullback_germ A U.isOpen hj x.property).2.symm
    _ = extDeriv b x.val := heq.extDeriv_eq


variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut
variable (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s) (hb : closedBall 0 (2*s) ⊆ C.freeChart)

theorem dyadicExteriorPrimitive_curvature_apply (E : MarkedPrimitive T (twicePunctured p q))
    (x : dyadicOpen s) :
    (C.dyadicExteriorPrimitive hs hb E).exteriorDerivative x = C.exteriorCoordinateCurvature E x.val := by
  have hz : x.val ∈ C.chart.chart.target := (hb (mem_closedBall_zero_iff.mpr x.property.2.le)).1
  have hn := norm_pos_iff.mp (hs.trans x.property.1)
  let f := C.dyadicExteriorMap hs hb
  let g := C.chart.chart.symm ∘ (Subtype.val : dyadicOpen s → PoleModel)
  have hd : mfderiv 𝓘₄ I f x = mfderiv 𝓘₄ I C.chart.chart.symm x.val := by
    have h₀ := DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓘₄) (J := I) f x
    have h₂ := DifferentialGeometry.mfderiv_subtypeVal_comp (I := 𝓘₄) (J := I) g x
    have hc := mfderiv_comp (I := 𝓘₄) (I' := 𝓘₄) (I'' := I) x
      ((C.chart.chart.symm.contMDiffOn.contMDiffAt (C.chart.chart.open_target.mem_nhds hz)).mdifferentiableAt (by simp))
      (hasMFDerivAt_subtype_val (I := 𝓘₄) (dyadicOpen s) x).mdifferentiableAt
    rw [mfderiv_subtype_val] at hc
    exact h₀.symm.trans (h₂.trans (hc.trans (by ext; rfl)))
  rw [dyadicExteriorPrimitive, ← DifferentialForm.exteriorDerivative_pullback,
    DifferentialForm.pullback_apply, C.exteriorCoordinateCurvature_apply E hz hn]
  change (E.form.exteriorDerivative (f x)).compContinuousLinearMap (mfderiv 𝓘₄ I f x) = _
  rw [hd]
  rfl

end OrdinaryCut
end SmoothPoincare.QAF
