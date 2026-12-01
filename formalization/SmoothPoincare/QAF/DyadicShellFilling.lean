import SmoothPoincare.QAF.RoundSpherePrimitive
import SmoothPoincare.QAF.DyadicPerturbation
import SmoothPoincare.QAF.DyadicPolarTrace
import SmoothPoincare.QAF.DyadicRadialPrimitive

/-! # Starting radial replacement on the specified marked exterior
For Edward B. Baker III, 1 December 2026, with OpenAI Codex. The initial
gauge is selected after the disk, scale and full exterior have been fixed.
-/

noncomputable section
open DifferentialGeometry Manifold MeasureTheory Metric Set SmoothPoincare.MasterTwo
open scoped Manifold ContDiff
namespace SmoothPoincare.QAF

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

/-- The radius-s primitive of the actual shell error, with the original
uniform tolerance retained for every point of the dyadic interval. -/
theorem exists_dyadicInnerPrimitive (C : OrdinaryCut T q) {s : ℝ}
    {E : MarkedPrimitive T (twicePunctured p q)} {F₀ : PoleTwoForm}
    (h : QualifyingShell C E F₀ s) :
    ∃ ε ≥ 0, (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀ ∧
      (∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
        s ≤ ‖z‖ → ‖z‖ ≤ 2*s → ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε) ∧
      ∃ a : DifferentialForm 𝓘₃ RoundLink 1,
        a.exteriorDerivative = C.shellSphereError h.1 h.2.2.1 E F₀ ∧
        ∀ (n : RoundLink) (u : TangentSpace 𝓘₃ n),
          |a n ![u]| ≤ Real.pi * s^2 * ε *
            ‖mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n u‖ := by
  obtain ⟨ε, he, hstrict, hfull⟩ := h.2.2.2
  refine ⟨ε,he,hstrict,hfull,?_⟩
  let β := C.shellSphereError h.1 h.2.2.1 E F₀
  have hinner (n : RoundLink) :
      ‖C.exteriorCurvature E (C.shellSphereParameter_mem_chart h.1 h.2.2.1 n)
        (shellSphereParameter_ne_zero h.1 n) - F₀‖ ≤ ε := by
    have hn : ‖shellSphereParameter s n‖ = s := by
      simp [shellSphereParameter, norm_smul, Real.norm_of_nonneg h.1.le,
        mem_sphere_zero_iff_norm.mp n.property]
    exact hfull _ _ _ hn.ge (hn.le.trans (by linarith [h.1]))
  have hb : ε ∈ roundBounds s β := by
    refine ⟨he,fun n v => ?_⟩
    have hv : v = ![v 0,v 1] := by funext i; fin_cases i <;> rfl
    have ht := C.shellSphereError_bound h.1 h.2.2.1 E F₀ hinner n (v 0) (v 1)
    rw [Fin.prod_univ_two, roundLength_eq h.1.le, roundLength_eq h.1.le]
    conv_lhs => rw [hv]
    exact ht.trans_eq (by ring)
  obtain ⟨a,ha,haB⟩ := exists_roundSphere_primitive_of_bound h.1 β
    (C.shellSphereError_closed h.1 h.2.2.1 E F₀) hb
  refine ⟨a,ha,fun n v => ?_⟩
  have hav := haB.2 n ![v]
  rw [Fin.prod_univ_one, roundLength_eq h.1.le] at hav
  simp only [Matrix.cons_val_zero] at hav
  exact hav.trans_eq (by ring)

/-- Integrating the original mixed curvature trace from the bounded inner primitive
preserves the physical π s ε bound on every ray, including both shell boundaries. -/
theorem exists_dyadicRadialTracePrimitive (C : OrdinaryCut T q) {s : ℝ}
    {E : MarkedPrimitive T (twicePunctured p q)} {F₀ : PoleTwoForm}
    (h : QualifyingShell C E F₀ s) :
    ∃ ε ≥ 0, (1 + 2 * Real.pi) * ε < minSkewSingularValue F₀ ∧
      (∀ z : PoleModel, ∀ hz : z ∈ C.chart.chart.target, ∀ hn : z ≠ 0,
        s ≤ ‖z‖ → ‖z‖ ≤ 2*s → ‖C.exteriorCurvature E hz hn - F₀‖ ≤ ε) ∧
      ∃ a : DifferentialForm 𝓘₃ RoundLink 1,
        a.exteriorDerivative = C.shellSphereError h.1 h.2.2.1 E F₀ ∧
        ∀ r : ℝ, s ≤ r → r ≤ 2*s → ∀ (n : RoundLink) (v : TangentSpace 𝓘₃ n),
          IntervalIntegrable (C.dyadicPolarMixedTrace E F₀ n v) volume s r ∧
          |a n ![v] + ∫ t in s..r, C.dyadicPolarMixedTrace E F₀ n v t| / r ≤
            Real.pi * s * ε * ‖mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n v‖ := by
  obtain ⟨ε,he,hm,hfull,a,hda,ha⟩ := C.exists_dyadicInnerPrimitive h
  refine ⟨ε,he,hm,hfull,a,hda,fun r hsr hrs n v => ⟨
    C.dyadicPolarMixedTrace_intervalIntegrable h.1 h.2.2.1 E F₀ n v hsr hrs, ?_⟩⟩
  let d := ‖mfderiv 𝓘₃ 𝓘₄ (Subtype.val : RoundLink → PoleModel) n v‖
  have hd : 0 ≤ d := norm_nonneg _
  have hstart : ‖a n ![v]‖ ≤ Real.pi * s^2 * (ε*d) := by
    rw [Real.norm_eq_abs]
    exact (ha n v).trans_eq (by change _ * d = _; ring)
  have hp (t : ℝ) (ht : t ∈ Icc s r) : ‖C.dyadicPolarMixedTrace E F₀ n v t‖ ≤ t * (ε*d) := by
    rw [Real.norm_eq_abs, ← mul_assoc]
    exact (C.dyadicPolarTrace_bounds h.1 h.2.2.1 E F₀ hfull ht.1 (ht.2.trans hrs) n v v).1
  have hh := dyadicRadial_primitive_norm_bound h.1 hsr hrs (mul_nonneg he hd)
    (a n ![v]) (C.dyadicPolarMixedTrace E F₀ n v) hstart hp
  rw [Real.norm_eq_abs] at hh
  exact hh.trans_eq (by change _ = _ * d; ring)

end OrdinaryCut
end SmoothPoincare.QAF
