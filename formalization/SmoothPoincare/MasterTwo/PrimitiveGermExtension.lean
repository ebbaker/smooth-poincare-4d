import DifferentialGeometry.Tensor.Exterior.Basic
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! # Extend a smooth one-form germ from a chart to the original manifold

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and the pinned exterior derivative and smooth cutoff APIs.
Actual serving model and effort unavailable.
-/

noncomputable section

open Bundle DifferentialGeometry Filter Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

private abbrev Alt (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] (k : ℕ) :=
  E [⋀^Fin k]→L[ℝ] ℝ

private abbrev FormFiber (k : ℕ) :=
  Bundle.continuousAlternatingMap ℝ (Fin k) E (TangentSpace I) ℝ (Bundle.Trivial M ℝ)

/-- Read a form in the tangent trivialization of the extended chart of `p`. -/
def chartDifferentialForm {k : ℕ} (b : DifferentialForm I M k) (p : M) (z : E) :
    E [⋀^Fin k]→L[ℝ] ℝ :=
  (trivializationAt (Alt E k) (FormFiber (I := I) k) p
    ⟨(extChartAt I p).symm z, b ((extChartAt I p).symm z)⟩).2

private theorem formTrivialization_mem {k : ℕ} {p y : M}
    (hy : y ∈ (extChartAt I p).source) :
    y ∈ (trivializationAt (Alt E k) (FormFiber (I := I) k) p).baseSet := by
  change y ∈ (trivializationAt E (TangentSpace I) p).baseSet ∩
    (trivializationAt ℝ (Bundle.Trivial M ℝ) p).baseSet
  exact ⟨by simpa [extChartAt_source] using hy, trivial⟩

variable [FiniteDimensional ℝ E] [T2Space M] [CompactSpace M]

/-- A coordinate one-form smooth on a chart ball extends as an ambient smooth germ.
The cutoff is supported in the given chart ball and the extension agrees on an open
neighborhood of its center. -/
theorem exists_ambientOneForm_germ_of_chart (p : M) {r : ℝ} (hr : 0 < r)
    (a₀ : E → E [⋀^Fin 1]→L[ℝ] ℝ)
    (ha₀ : ContDiffOn ℝ ∞ a₀ (Metric.ball (extChartAt I p p) r)) :
    ∃ (W : Set M) (a : DifferentialForm I M 1), IsOpen W ∧ p ∈ W ∧
      W ⊆ (extChartAt I p).source ∩ (extChartAt I p) ⁻¹' Metric.ball (extChartAt I p p) r ∧
      ∀ y ∈ W, chartDifferentialForm a p (extChartAt I p y) = a₀ (extChartAt I p y) := by
  let c := extChartAt I p
  let U := c.source ∩ c ⁻¹' Metric.ball (c p) r
  have hU : IsOpen U := isOpen_extChartAt_preimage' p Metric.isOpen_ball
  have hpU : p ∈ U := ⟨mem_extChartAt_source p, Metric.mem_ball_self hr⟩
  have hdisjoint : Disjoint Uᶜ ({p} : Set M) := by simpa using hpU
  obtain ⟨χ, hχ₀, hχ₁, -⟩ :=
    exists_contMDiffMap_zero_one_nhds_of_isClosed I hU.isClosed_compl isClosed_singleton
      hdisjoint (n := ⊤)
  let e := trivializationAt (Alt E 1) (FormFiber (I := I) 1) p
  let f : (y : M) → FormFiber (I := I) 1 y :=
    fun y => e.symmL ℝ y (χ y • a₀ (c y))
  have he {y : M} (hy : y ∈ U) : y ∈ e.baseSet := formTrivialization_mem hy.1
  have hfcoord {y : M} (hy : y ∈ U) : (e ⟨y, f y⟩).2 = χ y • a₀ (c y) := by
    rw [← Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ e (he hy)]
    exact e.continuousLinearMapAt_symmL (R := ℝ) (he hy) _
  have hform : ContMDiff I (I.prod 𝓘(ℝ, Alt E 1)) ∞
      (fun y => TotalSpace.mk' (Alt E 1) y (f y)) := by
    intro y
    by_cases hy : y ∈ U
    · rw [e.contMDiffAt_section_iff (he hy)]
      have hCy : ContMDiffAt I 𝓘(ℝ, E) ∞ c y :=
        contMDiffAt_extChartAt' (by simpa only [c, extChartAt_source] using hy.1)
      have hAy : ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, Alt E 1) ∞ a₀ (c y) :=
        (ha₀.contDiffAt (Metric.isOpen_ball.mem_nhds hy.2)).contMDiffAt
      apply ((χ.contMDiff y).smul (hAy.comp y hCy)).congr_of_eventuallyEq
      exact eventually_of_mem (hU.mem_nhds hy) fun z hz => hfcoord hz
    · have hχy : ∀ᶠ z in 𝓝 y, χ z = 0 := nhds_le_nhdsSet (show y ∈ Uᶜ from hy) hχ₀
      let zero : DifferentialForm I M 1 := 0
      apply (zero.contMDiff_toFun y).congr_of_eventuallyEq
      filter_upwards [hχy] with z hz
      change TotalSpace.mk' (Alt E 1) z (f z) = TotalSpace.mk' (Alt E 1) z (0 : FormFiber (I := I) 1 z)
      simp [f, hz]
  let a : DifferentialForm I M 1 := ⟨f, hform⟩
  have hχ : ∀ᶠ y in 𝓝 p, χ y = 1 := nhds_le_nhdsSet (mem_singleton p) hχ₁
  obtain ⟨W, hWsub, hW, hpW⟩ := mem_nhds_iff.mp (inter_mem (hU.mem_nhds hpU) hχ)
  refine ⟨W, a, hW, hpW, hWsub.trans inter_subset_left, ?_⟩
  intro y hy
  obtain ⟨hyU, hyχ⟩ := hWsub hy
  change (e ⟨c.symm (c y), f (c.symm (c y))⟩).2 = a₀ (c y)
  rw [c.left_inv hyU.1, hfcoord hyU, show χ y = 1 from hyχ, one_smul]

variable [BoundarylessManifold I M]

/-- If a chart one-form differentiates to the chart representative of a given ambient
form, the ambient extension of its germ differentiates to that same form. -/
theorem exists_ambientOneFormPrimitive_germ_of_chart (b : DifferentialForm I M 2)
    (p : M) {r : ℝ} (hr : 0 < r)
    (hball : Metric.ball (extChartAt I p p) r ⊆ (extChartAt I p).target)
    (a₀ : E → E [⋀^Fin 1]→L[ℝ] ℝ)
    (ha₀ : ContDiffOn ℝ ∞ a₀ (Metric.ball (extChartAt I p p) r))
    (hda₀ : EqOn (extDeriv a₀) (chartDifferentialForm b p) (Metric.ball (extChartAt I p p) r)) :
    ∃ W : Set M, IsOpen W ∧ p ∈ W ∧
      ∃ a : DifferentialForm I M 1, ∀ y ∈ W, a.exteriorDerivative y = b y := by
  let c := extChartAt I p
  obtain ⟨W, a, hW, hpW, hWsub, ha⟩ := exists_ambientOneForm_germ_of_chart p hr a₀ ha₀
  refine ⟨W, hW, hpW, a, ?_⟩
  intro y hy
  have hyU := hWsub hy
  have hpre : c.symm ⁻¹' W ∈ 𝓝 (c y) := by
    apply (continuousAt_extChartAt_symm' hyU.1).preimage_mem_nhds
    rw [c.left_inv hyU.1]
    exact hW.mem_nhds hy
  have hlocal : chartDifferentialForm a p =ᶠ[𝓝 (c y)] a₀ := by
    filter_upwards [Metric.isOpen_ball.mem_nhds hyU.2, hpre] with z hz hzW
    have h := ha (c.symm z) hzW
    change chartDifferentialForm a p (c (c.symm z)) = a₀ (c (c.symm z)) at h
    rwa [c.right_inv (hball hz)] at h
  have hda : chartDifferentialForm a.exteriorDerivative p (c y) =
      extDeriv (chartDifferentialForm a p) (c y) := by
    unfold chartDifferentialForm
    rw [c.left_inv hyU.1, DifferentialForm.exteriorDerivative_apply]
    exact DifferentialForm.exteriorDerivative_localRepresentation a hyU.1
      BoundarylessManifold.isInteriorPoint
  rw [hlocal.extDeriv_eq, hda₀ hyU.2] at hda
  unfold chartDifferentialForm at hda
  rw [c.left_inv hyU.1] at hda
  let e := trivializationAt (Alt E 2) (FormFiber (I := I) 2) p
  have he : y ∈ e.baseSet := formTrivialization_mem hyU.1
  change (e ⟨y, a.exteriorDerivative y⟩).2 = (e ⟨y, b y⟩).2 at hda
  simp only [← Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ e he] at hda
  exact (e.symmL_continuousLinearMapAt (R := ℝ) he _).symm.trans
    ((congrArg (e.symmL ℝ y) hda).trans (e.symmL_continuousLinearMapAt (R := ℝ) he _))

end SmoothPoincare.MasterTwo
