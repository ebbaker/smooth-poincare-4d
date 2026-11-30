import SmoothPoincare.MasterTwo.WeightedEndDomains
import Mathlib.Analysis.InnerProductSpace.Dual

/-! # Physical-volume duality for the weighted end target

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The weight identifies coefficient classes with a Hilbert L² space. Riesz
representation there produces the physical-volume pairing and its unique
almost-everywhere representative in the complementary weighted class.
-/

noncomputable section

open MeasureTheory Set Filter
open scoped ENNReal

namespace SmoothPoincare.MasterTwo

variable {X : Type*} [MeasurableSpace X]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {μ : Measure X} {r : X → ℝ} {R δ : ℝ}

private theorem ae_positive_onPhysicalEnd (hr : Measurable r) (hR : 0 ≤ R) :
    ∀ᵐ x ∂physicalEndMeasure μ r R, 0 < r x :=
  (ae_restrict_mem (hr measurableSet_Ioi)).mono fun _ hx => hR.trans_lt hx

private theorem physicalEnd_ac_cylindrical (hr : Measurable r) (hR : 0 ≤ R) :
    physicalEndMeasure μ r R ≪ cylindricalEndMeasure μ r R := by
  apply withDensity_absolutelyContinuous'
  · exact ((hr.pow measurable_const).ennreal_ofReal).aemeasurable
  · filter_upwards [ae_positive_onPhysicalEnd (μ := μ) hr hR] with x hx
    exact (ENNReal.ofReal_pos.mpr (Real.rpow_pos_of_pos hx _)).ne'

/-- The Hilbert-model coefficient of a member of the weighted class. -/
def weightedEndToLp {u : X → E} (hu : WeightedEndL2 μ r R δ u) :
    Lp E 2 (cylindricalEndMeasure μ r R) :=
  hu.toLp (weightedEndCoefficient r δ u)

theorem weightedEndToLp_coe_ae {u : X → E} (hu : WeightedEndL2 μ r R δ u) :
    weightedEndToLp hu =ᵐ[cylindricalEndMeasure μ r R] weightedEndCoefficient r δ u :=
  hu.coeFn_toLp

/-- Undo the weight on an ordinary L² representative. -/
def weightedEndDeweight (r : X → ℝ) (δ : ℝ) (a : X → E) (x : X) : E :=
  r x ^ δ • a x

private theorem reweightedEndDeweight_ae (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ)
    (a : X → E) :
    weightedEndCoefficient r δ (weightedEndDeweight r δ a) =ᵐ[cylindricalEndMeasure μ r R] a := by
  have hp := (withDensity_absolutelyContinuous (physicalEndMeasure μ r R)
    (cylindricalEndDensity r)).ae_le (ae_positive_onPhysicalEnd (μ := μ) hr hR)
  filter_upwards [hp] with x hx
  change r x ^ (-δ) • (r x ^ δ • a x) = a x
  rw [smul_smul, ← Real.rpow_add hx, neg_add_cancel, Real.rpow_zero, one_smul]

/-- Every model L² coefficient has a representative in the chosen weighted class. -/
theorem weightedEndL2_deweight (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ)
    (a : Lp E 2 (cylindricalEndMeasure μ r R)) :
    WeightedEndL2 μ r R δ (weightedEndDeweight r δ a) :=
  (Lp.memLp a).ae_eq (reweightedEndDeweight_ae hr hR δ a).symm

theorem weightedEndToLp_deweight (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ)
    (a : Lp E 2 (cylindricalEndMeasure μ r R)) :
    weightedEndToLp (weightedEndL2_deweight hr hR δ a) = a := by
  apply Lp.ext
  exact (weightedEndToLp_coe_ae (weightedEndL2_deweight hr hR δ a)).trans
    (reweightedEndDeweight_ae hr hR δ a)

/-- Equality in the model L² space is exactly almost-everywhere equality in the
physical end measure. The positive cylindrical density has the same null sets. -/
theorem weightedEndToLp_eq_iff (hr : Measurable r) (hR : 0 ≤ R) {u v : X → E}
    (hu : WeightedEndL2 μ r R δ u) (hv : WeightedEndL2 μ r R δ v) :
    weightedEndToLp hu = weightedEndToLp hv ↔ u =ᵐ[physicalEndMeasure μ r R] v := by
  have ha := weightedEndToLp_coe_ae hu
  have hb := weightedEndToLp_coe_ae hv
  constructor
  · intro heq
    rw [← heq] at hb
    have hweights := (physicalEnd_ac_cylindrical (μ := μ) hr hR).ae_eq (ha.symm.trans hb)
    filter_upwards [ae_positive_onPhysicalEnd (μ := μ) hr hR, hweights] with x hx hw
    exact (smul_right_injective E (Real.rpow_pos_of_pos hx (-δ)).ne') hw
  · intro heq
    have h := (withDensity_absolutelyContinuous (physicalEndMeasure μ r R)
      (cylindricalEndDensity r)).ae_eq heq
    apply Lp.ext
    filter_upwards [ha, hb, h] with x hax hbx hux
    rw [hax, hbx]
    exact congrArg (r x ^ (-δ) • ·) hux

section Dual

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [FiniteDimensional ℝ V]

/-- A complementary weighted coefficient defines a continuous linear functional
on the renormalized target Hilbert space. -/
def weightedEndDualFunctional {v : X → V} (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v) :
    Lp V 2 (cylindricalEndMeasure μ r R) →L[ℝ] ℝ :=
  InnerProductSpace.toDual ℝ _ (weightedEndToLp hv)

theorem weightedEndDualFunctional_apply (hr : Measurable r) (hR : 0 ≤ R)
    {u v : X → V} (hu : WeightedEndL2 μ r R (δ - 1) u)
    (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v) :
    weightedEndDualFunctional hv (weightedEndToLp hu) =
      ∫ x, inner ℝ (u x) (v x) ∂physicalEndMeasure μ r R := by
  rw [weightedEndDualFunctional, InnerProductSpace.toDual_apply_apply, real_inner_comm,
    MeasureTheory.L2.inner_def, weightedEnd_physical_inner_eq hr hR δ u v]
  apply integral_congr_ae
  filter_upwards [weightedEndToLp_coe_ae hu, weightedEndToLp_coe_ae hv] with x hx hy
  rw [hx, hy]

theorem norm_weightedEndDualFunctional {v : X → V}
    (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v) :
    ‖weightedEndDualFunctional hv‖ = ‖weightedEndToLp hv‖ :=
  (InnerProductSpace.toDual ℝ (Lp V 2 (cylindricalEndMeasure μ r R))).norm_map _

/-- Every bounded real linear functional on the weighted target is obtained from
a deweighted Riesz representative in the complementary weighted class. -/
theorem weightedEndDualFunctional_surjective (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ) :
    Function.Surjective (fun v : {v : X → V // WeightedEndL2 μ r R (endAdjointWeight δ) v} =>
      weightedEndDualFunctional v.2) := by
  intro Λ
  let A := InnerProductSpace.toDual ℝ (Lp V 2 (cylindricalEndMeasure μ r R))
  let b := A.symm Λ
  refine ⟨⟨weightedEndDeweight r (endAdjointWeight δ) b,
      weightedEndL2_deweight hr hR (endAdjointWeight δ) b⟩, ?_⟩
  change A (weightedEndToLp (weightedEndL2_deweight hr hR (endAdjointWeight δ) b)) = Λ
  rw [weightedEndToLp_deweight hr hR]
  exact A.apply_symm_apply Λ

theorem weightedEndDualFunctional_eq_iff (hr : Measurable r) (hR : 0 ≤ R) {v w : X → V}
    (hv : WeightedEndL2 μ r R (endAdjointWeight δ) v)
    (hw : WeightedEndL2 μ r R (endAdjointWeight δ) w) :
    weightedEndDualFunctional hv = weightedEndDualFunctional hw ↔
      v =ᵐ[physicalEndMeasure μ r R] w := by
  unfold weightedEndDualFunctional
  rw [(InnerProductSpace.toDual ℝ (Lp V 2 (cylindricalEndMeasure μ r R))).injective.eq_iff]
  exact weightedEndToLp_eq_iff hr hR hv hw

/-- Existence and almost-everywhere uniqueness for physical-volume representation
of bounded real linear functionals on the entire weighted target. -/
theorem exists_weightedEndDualPairing (hr : Measurable r) (hR : 0 ≤ R) (δ : ℝ)
    (Λ : Lp V 2 (cylindricalEndMeasure μ r R) →L[ℝ] ℝ) :
    ∃ v : X → V, WeightedEndL2 μ r R (endAdjointWeight δ) v ∧
      (∀ (u : X → V) (hu : WeightedEndL2 μ r R (δ - 1) u),
        Λ (weightedEndToLp hu) = ∫ x, inner ℝ (u x) (v x) ∂physicalEndMeasure μ r R) ∧
      (∀ w : X → V, WeightedEndL2 μ r R (endAdjointWeight δ) w →
        (∀ (u : X → V) (hu : WeightedEndL2 μ r R (δ - 1) u),
          Λ (weightedEndToLp hu) = ∫ x, inner ℝ (u x) (w x) ∂physicalEndMeasure μ r R) →
        v =ᵐ[physicalEndMeasure μ r R] w) := by
  obtain ⟨⟨v, hv⟩, hΛ⟩ := weightedEndDualFunctional_surjective hr hR δ Λ
  change weightedEndDualFunctional hv = Λ at hΛ
  refine ⟨v, hv, fun u hu => ?_, fun w hw h => ?_⟩
  · rw [← hΛ]
    exact weightedEndDualFunctional_apply hr hR hu hv
  · apply (weightedEndDualFunctional_eq_iff hr hR hv hw).mp
    ext a
    let u := weightedEndDeweight r (δ - 1) a
    have hu : WeightedEndL2 μ r R (δ - 1) u := weightedEndL2_deweight hr hR (δ - 1) a
    have ha : weightedEndToLp hu = a := weightedEndToLp_deweight hr hR (δ - 1) a
    rw [hΛ, ← ha, h u hu, weightedEndDualFunctional_apply hr hR hu hw]

end Dual

end SmoothPoincare.MasterTwo
