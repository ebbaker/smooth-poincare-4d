import SmoothPoincare.QAF.ShellReduction
import Mathlib.Geometry.Manifold.Instances.Sphere

/-! # Entire tangential trace in the given positive ordinary chart
For Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF thm:cut, input only. The angular carrier includes the chosen free disk.
-/

noncomputable section
open DifferentialGeometry Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff

namespace SmoothPoincare.QAF

local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut
variable (C : OrdinaryCut T q) {s : ℝ} (hs : 0 < s)
  (hball : closedBall 0 (2*s) ⊆ C.freeChart)

include hs hball in
omit [I.Boundaryless] in
private theorem scaled_in_chart (n : S³) : s • n.val ∈ C.chart.chart.target := by
  have hn : ‖n.val‖ = 1 := mem_sphere_zero_iff_norm.mp n.property
  have hmem : s • n.val ∈ closedBall 0 (2*s) := by
    rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_pos hs, hn, mul_one]
    linarith
  exact (hball hmem).1

/-- The marked inclusion of the entire physical cut, parametrized from the unit sphere. -/
def sphereMap (n : S³) : twicePunctured p q :=
  C.exteriorPoint (C.scaled_in_chart hs hball n)
    (smul_ne_zero hs.ne' (norm_ne_zero_iff.mp ((mem_sphere_zero_iff_norm.mp n.property).trans_ne one_ne_zero)))

omit [I.Boundaryless] in
theorem sphereMap_smooth : ContMDiff 𝓘₃ I ∞ (C.sphereMap hs hball) := by
  apply (ContMDiff.subtypeVal_comp_iff _ _).mp
  intro n
  have hj : ContMDiff 𝓘₃ 𝓘(ℝ,PoleModel) ∞ (fun n : S³ => s • n.val) :=
    (s • ContinuousLinearMap.id ℝ PoleModel).contDiff.contMDiff.comp contMDiff_coe_sphere
  have hi := C.chart.chart.symm.contMDiffOn.contMDiffAt
    (C.chart.chart.open_target.mem_nhds (C.scaled_in_chart hs hball n))
  exact (contMDiff_subtype_val (I := I) (U := poleOpen p)).contMDiffAt.comp n (hi.comp n (hj n))

/-- Pullback of the given exterior primitive on the whole angular sphere. -/
def tracePrimitive (E : MarkedPrimitive T (twicePunctured p q)) : DifferentialForm 𝓘₃ S³ 1 :=
  E.form.pullback (C.sphereMap hs hball) (C.sphereMap_smooth hs hball)

/-- This trace is indexed by the exterior chosen for this cut. -/
def wholeTrace (E : MarkedPrimitive T (twicePunctured p q)) : DifferentialForm 𝓘₃ S³ 2 :=
  E.form.exteriorDerivative.pullback (C.sphereMap hs hball) (C.sphereMap_smooth hs hball)

theorem tracePrimitive_curvature (E : MarkedPrimitive T (twicePunctured p q)) :
    (C.tracePrimitive hs hball E).exteriorDerivative = C.wholeTrace hs hball E :=
  (DifferentialForm.exteriorDerivative_pullback _ _ _).symm

/-- Normalized signed trace error tested on two arbitrary angular tangent slots. -/
def traceError (E : MarkedPrimitive T (twicePunctured p q)) (c : ℝ)
    (n : S³) (u v : TangentSpace 𝓘₃ n) : ℝ :=
  let J := mfderiv 𝓘₃ 𝓘(ℝ, PoleModel) (Subtype.val : S³ → PoleModel) n
  let a : PoleModel := J u
  let b : PoleModel := J v
  (C.wholeTrace hs hball E n ![u, v]) / (c * s^2) -
    (a 0 * b 1 - a 1 * b 0 + (a 2 * b 3 - a 3 * b 2))

/-- Comass is measured in the round metric induced by the Euclidean inclusion. -/
def TracePinchAt (E : MarkedPrimitive T (twicePunctured p q)) (c : ℝ) (n : S³) : Prop :=
  ∀ u v : TangentSpace 𝓘₃ n,
    let J := mfderiv 𝓘₃ 𝓘(ℝ, PoleModel) (Subtype.val : S³ → PoleModel) n
    |C.traceError hs hball E c n u v| ≤ (1 / 10 : ℝ) * ‖J u‖ * ‖J v‖

/-- The manuscript's full one-cut hypothesis includes every point of the free disk. -/
def WholeTracePinch (E : MarkedPrimitive T (twicePunctured p q)) (c : ℝ) : Prop :=
  0 < c ∧ ∀ n, C.TracePinchAt hs hball E c n

/-- A complement with the exact model trace and a pointwise estimate on the
remaining disk can be combined only when both belong to this same exterior. -/
theorem wholeTracePinch_of_disk_bound (D : Set S³) {c : ℝ} (hc : 0 < c)
    (E : MarkedPrimitive T (twicePunctured p q))
    (hoff : ∀ n ∉ D, ∀ u v, C.traceError hs hball E c n u v = 0)
    (hdisk : ∀ n ∈ D, C.TracePinchAt hs hball E c n) : C.WholeTracePinch hs hball E c := by
  refine ⟨hc, fun n => ?_⟩
  by_cases hn : n ∈ D
  · exact hdisk n hn
  · intro u v
    dsimp only
    rw [hoff n hn u v, abs_zero]
    positivity

end OrdinaryCut
end SmoothPoincare.QAF
