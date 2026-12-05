import SmoothPoincare.Master3.NormalizedMetricSpinor
import DifferentialGeometry.Bundle.Section

/-! # Smooth unit sections for a supplied metric-dependent bundle

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex, gpt-6.2-astra / ultra. Master §7.2 and NMS `eq:costs` at
`d47e08f55576`, implementation baseline `288c32d8244f`. This is the
normalization step after supplying a smooth bundle modeled on the
underlying real space of the complex half-spin representation.
-/

set_option autoImplicit false

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Topology DifferentialGeometry.Integral.Measure
open MeasureTheory Function Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.Master3

variable {M : ConnectedClosedOrientedManifold 4}
local notation "SpinModel" => EuclideanSpace ℂ (Fin 2)
variable {S : M.Carrier → Type*} [∀ x, NormedAddCommGroup (S x)] [∀ x, NormedSpace ℝ (S x)]
  [TopologicalSpace (TotalSpace SpinModel S)] [FiberBundle SpinModel S] [VectorBundle ℝ SpinModel S]

private local instance : MeasurableSpace M.Carrier := borel M.Carrier
private local instance : BorelSpace M.Carrier := ⟨rfl⟩

/-- Unit smooth sections of the specified bundle, measured in the metric's own volume. -/
def MetricUnitSection (g : NormalizedMetric M) (S : M.Carrier → Type*)
    [∀ x, NormedAddCommGroup (S x)] [∀ x, NormedSpace ℝ (S x)]
    [TopologicalSpace (TotalSpace SpinModel S)] [FiberBundle SpinModel S] [VectorBundle ℝ SpinModel S] :=
  {ψ : Cₛ^∞⟮𝓡 4; SpinModel, S⟯ //
    ∫ x, ‖ψ x‖ ^ 2 ∂(riemannianVolumeMeasure (𝓡 4) M.Carrier g.val) = 1}

/-- Given the smooth bundle and its continuous fiber norm, every neighborhood
of a point supports a unit section. -/
theorem exists_metricUnitSection_tsupport_subset [ContMDiffVectorBundle ∞ SpinModel S (𝓡 4)]
    (g : NormalizedMetric M) (hNorm : Continuous (fun z : TotalSpace SpinModel S => ‖z.2‖))
    (p : M.Carrier) {U : Set M.Carrier} (hU : U ∈ 𝓝 p) :
    ∃ ψ : MetricUnitSection g S, tsupport (fun x => ‖ψ.val x‖) ⊆ U := by
  let μ := riemannianVolumeMeasure (𝓡 4) M.Carrier g.val
  let : IsFiniteMeasureOnCompacts μ := riemannianVolumeMeasure_isFiniteMeasureOnCompacts g.val
  let : μ.IsOpenPosMeasure := riemannianVolumeMeasure_isOpenPosMeasure g.val
  obtain ⟨a, ha⟩ := exists_ne (0 : SpinModel)
  let e := (trivializationAt SpinModel S p).continuousLinearEquivAt ℝ p
    (mem_baseSet_trivializationAt SpinModel S p)
  let v := e.symm a
  have hv : v ≠ 0 := by
    intro hz
    exact ha (by simpa [v] using congrArg e hz)
  obtain ⟨s, hs⟩ := ContMDiffSection.exists_eq_at (I := 𝓡 4) (F := SpinModel) (n := ⊤) p v
  obtain ⟨b, -, hb⟩ := (SmoothBumpFunction.nhds_basis_tsupport (I := 𝓡 4) p).mem_iff.mp hU
  let w : Cₛ^∞⟮𝓡 4; SpinModel, S⟯ := ⟨fun x => b x • s x, b.contMDiff.smul_section s.contMDiff⟩
  let m := ∫ x, ‖w x‖ ^ 2 ∂μ
  have hm : 0 < m := by
    apply ((hNorm.comp w.contMDiff.continuous).pow 2).integral_pos_of_hasCompactSupport_nonneg_nonzero
      (μ := μ) (x := p) (HasCompactSupport.of_compactSpace _) (fun x => sq_nonneg _)
    simpa [w, hs] using hv
  let ψ : Cₛ^∞⟮𝓡 4; SpinModel, S⟯ := (Real.sqrt m)⁻¹ • w
  have hunit : (∫ x, ‖ψ x‖ ^ 2 ∂μ) = 1 := by
    change (∫ x, ‖(Real.sqrt m)⁻¹ • w x‖ ^ 2 ∂μ) = 1
    simp_rw [norm_smul, mul_pow]
    rw [integral_const_mul]
    change ‖(Real.sqrt m)⁻¹‖ ^ 2 * m = 1
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_pow, Real.sq_sqrt hm.le,
      inv_mul_cancel₀ hm.ne']
  refine ⟨⟨ψ, hunit⟩, ?_⟩
  apply Subset.trans (closure_mono ?_) hb
  intro x hx
  contrapose! hx
  simp [ψ, w, mem_support, notMem_support.mp hx]

/-- Every metric occurs in the dependent sum once the bundle family and its
continuous norms have been supplied. -/
theorem metricUnitSection_fst_surjective
    (B : NormalizedMetric M → M.Carrier → Type*)
    [∀ g x, NormedAddCommGroup (B g x)] [∀ g x, NormedSpace ℝ (B g x)]
    [∀ g, TopologicalSpace (TotalSpace SpinModel (B g))]
    [∀ g, FiberBundle SpinModel (B g)] [∀ g, VectorBundle ℝ SpinModel (B g)]
    [∀ g, ContMDiffVectorBundle ∞ SpinModel (B g) (𝓡 4)]
    (hNorm : ∀ g, Continuous (fun z : TotalSpace SpinModel (B g) => ‖z.2‖)) :
    Surjective (Sigma.fst : (Σ g : NormalizedMetric M, MetricUnitSection g (B g)) → _) := by
  intro g
  obtain ⟨s, _⟩ := exists_metricUnitSection_tsupport_subset g (hNorm g)
    (Classical.arbitrary M.Carrier) Filter.univ_mem
  exact ⟨⟨g, s⟩, rfl⟩

end SmoothPoincare.Master3
