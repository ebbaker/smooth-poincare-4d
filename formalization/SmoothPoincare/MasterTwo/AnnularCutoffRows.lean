import SmoothPoincare.MasterTwo.AnnularCoefficientRows
import SmoothPoincare.MasterTwo.AnnularCoefficientLeibniz

/-! # The original marked annular cutoff commutator

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
M2F-01-CUTOFF-ROWS, input 9e102441525e577ebf8d7b8da2fc540e599ec8eb.
Selected lead GPT-6.2 Astra/ultra. Bounded E writer configured GPT-6.2 Sol/ultra.
Actual serving model and effort unavailable.
-/

noncomputable section

open DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- The derivative of the cutoff in the first slot times the potential
component in the second. -/
def annularCutoffJet (χ : PoleModel → ℝ) (u : AnnularColumn)
    (y : PoleModel) (ij : Fin 4 × Fin 4) : ℝ :=
  annularWordDerivative [ij.1] χ y * u y ij.2

/-- The principal inverse-metric and signed chiral rows applied to
the differentiated cutoff times the undifferentiated potential. -/
def annularCutoffFromRows (a : MarkedCoefficientSlot → PoleModel → ℝ)
    (χ : PoleModel → ℝ) (u : AnnularColumn) : AnnularColumn :=
  fun y => Fin.cons
    (-(∑ i : Fin 4, ∑ j : Fin 4, a (.inverseMetric i j) y * annularCutoffJet χ u y (i,j)))
    (fun i => ∑ j : Fin 6, a (.chiral i j) y *
      (annularCutoffJet χ u y (annularJetPairs j) -
        annularCutoffJet χ u y (annularJetPairs j).swap))

theorem annularCut_eventually_zero (χ : PoleModel → ℝ) (u : AnnularColumn)
    {y : PoleModel} (hy : y ∉ tsupport χ) :
    annularCut χ u =ᶠ[𝓝 y] (0 : AnnularColumn) := by
  filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hy] with x hx
  funext j
  simp [annularCut, hx]

private theorem annularCut_ordinaryJet (χ : PoleModel → ℝ) (u : AnnularColumn)
    (hχ : Differentiable ℝ χ) (hu : ∀ y ∈ tsupport χ, DifferentiableAt ℝ u y)
    (y : PoleModel) (ij : Fin 4 × Fin 4) :
    rescaledOrdinaryJet (annularCut χ u) y ij =
      χ y * rescaledOrdinaryJet u y ij + annularCutoffJet χ u y ij := by
  by_cases hy : y ∈ tsupport χ
  · have hv : DifferentiableAt ℝ (fun z => u z ij.2) y :=
      ((ContinuousLinearMap.proj ij.2 : (Fin 4 → ℝ) →L[ℝ] ℝ).differentiableAt
        (x := u y)).comp y (hu y hy)
    change fderiv ℝ (fun z => χ z * u z ij.2) y (annularDirection ij.1) = _
    rw [fderiv_fun_mul (hχ y) hv]
    simp only [add_apply, smul_apply, smul_eq_mul,
      rescaledOrdinaryJet, annularCutoffJet, annularWordDerivative, List.map_singleton,
      coefficientDerivatives]
    ring
  · have hχ0 := notMem_tsupport_iff_eventuallyEq.mp hy
    have h0 : (fun x => annularCut χ u x ij.2) =ᶠ[𝓝 y] (fun _ => 0) :=
      (annularCut_eventually_zero χ u hy).mono fun _ hx => congrFun hx ij.2
    simp [rescaledOrdinaryJet, annularCutoffJet, annularWordDerivative,
      coefficientDerivatives, h0.fderiv_eq, hχ0.fderiv_eq, hχ0.self_of_nhds]

theorem annularCutoffFromRows_eventually_zero (a : MarkedCoefficientSlot → PoleModel → ℝ)
    (χ : PoleModel → ℝ) (u : AnnularColumn) {y : PoleModel} (hy : y ∉ tsupport χ) :
    annularCutoffFromRows a χ u =ᶠ[𝓝 y] (0 : AnnularColumn) := by
  have hzero (j : Fin 4) : annularWordDerivative [j] χ =ᶠ[𝓝 y] (fun _ => 0) := by
    simpa [annularWordDerivative, coefficientDerivatives] using
      annularWordDerivative_eventuallyEq (notMem_tsupport_iff_eventuallyEq.mp hy) [j]
  filter_upwards [Filter.eventually_all.mpr hzero] with x hx
  funext i
  induction i using Fin.cases with
  | zero => simp [annularCutoffFromRows, annularCutoffJet, hx]
  | succ i => simp [annularCutoffFromRows, annularCutoffJet, hx]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

/-- The commutator in the original scaled Coulomb and signed chiral rows. -/
def annularCutoffCommutator (R : ℝ) (χ : PoleModel → ℝ) (u : AnnularColumn) :
    AnnularColumn :=
  rescaledAnnularOperator g C R (annularCut χ u) -
    annularCut χ (rescaledAnnularOperator g C R u)

/-- The drift cancels exactly, and every remaining term is zeroth order in the
potential. Its first derivatives are used only to justify the product rule on
the cutoff support. -/
theorem annularCutoffCommutator_eq_fromRows (R : ℝ) (χ : PoleModel → ℝ)
    (u : AnnularColumn) (hχ : Differentiable ℝ χ)
    (hu : ∀ y ∈ tsupport χ, DifferentiableAt ℝ u y) :
    annularCutoffCommutator g C R χ u =
      annularCutoffFromRows (rescaledAnnularRow g C R) χ u := by
  unfold annularCutoffCommutator
  rw [rescaledAnnularOperator_eq_fromRows, rescaledAnnularOperator_eq_fromRows]
  funext y k
  induction k using Fin.cases with
  | zero =>
    simp only [annularOperatorFromRows, annularCutoffFromRows, Pi.sub_apply, Fin.cons_zero,
      annularCut, annularCut_ordinaryJet χ u hχ hu, mul_add, Finset.sum_add_distrib]
    simp_rw [← mul_assoc, mul_comm (rescaledAnnularRow g C R _ y) (χ y),
      mul_assoc, ← Finset.mul_sum]
    ring
  | succ i =>
    simp only [annularOperatorFromRows, annularCutoffFromRows, Pi.sub_apply, Fin.cons_succ,
      annularCut, annularAlternatingJet, annularCut_ordinaryJet χ u hχ hu]
    simp_rw [add_sub_add_comm, ← mul_sub, mul_add, Finset.sum_add_distrib,
      ← mul_assoc, mul_comm (rescaledAnnularRow g C R _ y) (χ y), mul_assoc, ← Finset.mul_sum]
    ring

end SmoothPoincare.MasterTwo
