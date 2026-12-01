import SmoothPoincare.QAF.RoundComass
import SmoothPoincare.QAF.GaugeTransport
import DifferentialGeometry.Topology.Sphere.SphereSimplyConnected
import DifferentialGeometry.Topology.ClosedBall.OpenAnnulus

/-! # The single-valued gauge on the measured open dyadic shell
For Edward B. Baker III, 1 December 2026, with OpenAI Codex.
The exterior in the gauge equation is pulled back through the specified
ordinary chart and is the same exterior used in the curvature measurement.
-/

noncomputable section
open DifferentialGeometry Manifold Metric Set TopologicalSpace ContinuousAlternatingMap
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff
namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
set_option backward.isDefEq.respectTransparency false

def dyadicOpen (s : ℝ) : Opens PoleModel :=
  ⟨{x | s < ‖x‖ ∧ ‖x‖ < 2*s}, (isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)⟩

private def dyadicRescale {s : ℝ} (hs : 0 < s) :
    dyadicOpen s ≃ₜ {x : PoleModel // 1/2 < ‖x‖ ∧ ‖x‖ < 1} where
  toFun x := ⟨(2*s)⁻¹ • x.val, by
    rw [norm_smul, Real.norm_of_nonneg (by positivity), ← div_eq_inv_mul]
    exact ⟨(lt_div_iff₀ (by positivity)).mpr (by linarith [x.property.1]),
      (div_lt_iff₀ (by positivity)).mpr (by linarith [x.property.2])⟩⟩
  invFun x := ⟨(2*s) • x.val, by
    change s < ‖(2*s) • x.val‖ ∧ ‖(2*s) • x.val‖ < 2*s
    rw [norm_smul, Real.norm_of_nonneg (by positivity)]
    constructor <;> nlinarith [mul_pos hs (sub_pos.mpr x.property.1),
      mul_pos hs (sub_pos.mpr x.property.2)]⟩
  left_inv x := Subtype.ext (smul_inv_smul₀ (by positivity) x.val)
  right_inv x := Subtype.ext (inv_smul_smul₀ (by positivity) x.val)
  continuous_toFun := (continuous_subtype_val.const_smul (2*s)⁻¹).subtype_mk _
  continuous_invFun := (continuous_subtype_val.const_smul (2*s)).subtype_mk _

theorem dyadicOpen_simplyConnected {s : ℝ} (hs : 0 < s) : SimplyConnectedSpace (dyadicOpen s) := by
  let : SimplyConnectedSpace RoundLink := DifferentialGeometry.Topology.simplyConnectedSpace_sphere_of_two_le (by decide : 2 ≤ 3)
  let := DifferentialGeometry.Topology.simplyConnectedSpace_annulus (E := PoleModel)
    (show 0 ≤ (1 / 2 : ℝ) by norm_num) (by norm_num)
  exact (dyadicRescale hs).toHomotopyEquiv.simplyConnectedSpace

/-- The Euler primitive of the supplied constant curvature in this chart. -/
def constantEulerPrimitive (F₀ : PoleTwoForm) : DifferentialForm 𝓘₄ PoleModel 1 :=
  let L := (1/2 : ℝ) • F₀.curryLeft
  compactHodgeEuclideanForm L L.contDiff

theorem constantEulerPrimitive_curvature (F₀ : PoleTwoForm) (x : PoleModel) :
    (constantEulerPrimitive F₀).exteriorDerivative x = F₀ := by
  let L := (1/2 : ℝ) • F₀.curryLeft
  rw [constantEulerPrimitive, compactHodgeEuclideanForm_exteriorDerivative]
  unfold extDeriv
  rw [L.fderiv, show L = (1/2 : ℝ) • F₀.curryLeft from rfl, alternatizeUncurryFin_smul,
    alternatizeUncurryFin_curryLeft]
  ext v
  simp only [ContinuousAlternatingMap.smul_apply, nsmul_eq_mul, smul_eq_mul]
  ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

variable (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s) (hball : closedBall 0 (2*s) ⊆ C.freeChart)

include hball in
omit [I.Boundaryless] in
private theorem dyadic_target (x : dyadicOpen s) : x.val ∈ C.chart.chart.target :=
  (hball (mem_closedBall_zero_iff.mpr x.property.2.le)).1

/-- Coordinate inclusion of the open shell into the twice-punctured exterior. -/
def dyadicExteriorMap (x : dyadicOpen s) : twicePunctured p q :=
  C.exteriorPoint (C.dyadic_target hball x) (norm_pos_iff.mp (hs.trans x.property.1))

omit [I.Boundaryless] in
theorem dyadicExteriorMap_smooth : ContMDiff 𝓘₄ I ∞ (C.dyadicExteriorMap hs hball) := by
  apply (ContMDiff.subtypeVal_comp_iff _ _).mp
  intro x
  have h := C.chart.chart.symm.contMDiffOn.contMDiffAt
    (C.chart.chart.open_target.mem_nhds (C.dyadic_target hball x))
  exact (contMDiff_subtype_val (I := I) (U := poleOpen p)).contMDiffAt.comp x
    (h.comp x (contMDiff_subtype_val (I := 𝓘₄) (U := dyadicOpen s) x))

def dyadicExteriorPrimitive (E : MarkedPrimitive T (twicePunctured p q)) :
    DifferentialForm 𝓘₄ (dyadicOpen s) 1 :=
  E.form.pullback (C.dyadicExteriorMap hs hball) (C.dyadicExteriorMap_smooth hs hball)

/-- Once the transported angular primitive has the measured curvature error,
the shell admits one global smooth gauge restoring this exact exterior primitive. -/
theorem exists_dyadicGauge (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (a : DifferentialForm 𝓘₄ (dyadicOpen s) 1)
    (h : a.exteriorDerivative = (C.dyadicExteriorPrimitive hs hball E).exteriorDerivative -
      (restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)).exteriorDerivative) :
    ∃ f : C^∞⟮𝓘₄, dyadicOpen s; ℝ⟯, C.dyadicExteriorPrimitive hs hball E =
      restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀) + a +
      (DifferentialForm.ofFunctionMap f).exteriorDerivative := by
  let := dyadicOpen_simplyConnected hs
  let Ae := C.dyadicExteriorPrimitive hs hball E
  let L := restrictSmoothForm (dyadicOpen s) (constantEulerPrimitive F₀)
  have hd : (Ae - L - a).exteriorDerivative = 0 := by
    change DifferentialForm.exteriorDerivativeLinearMap 1 (Ae - L - a) = 0
    simp only [map_sub]
    change Ae.exteriorDerivative - L.exteriorDerivative - a.exteriorDerivative = 0
    rw [h]
    abel
  obtain ⟨f,hf⟩ := exists_function_primitive_of_simplyConnected (Ae-L-a) hd
  refine ⟨f,?_⟩
  rw [hf]
  change Ae = L + a + (Ae-L-a)
  abel

end OrdinaryCut
end SmoothPoincare.QAF
