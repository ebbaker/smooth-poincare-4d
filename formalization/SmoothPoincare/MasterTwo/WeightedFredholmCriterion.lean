import SmoothPoincare.MasterTwo.WeightedEndDual
import Mathlib.Analysis.Normed.Operator.Fredholm.Basic
import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
import Mathlib.Analysis.Normed.Operator.Banach

/-! # Closed range and the physical-volume annihilator
Prepared for Edward B. Baker III with OpenAI Codex assistance, 29 November 2026.
This criterion is conditional on a supplied bounded Fredholm realization, the
images of its test potentials, and both geometric vanishing arguments. -/
noncomputable section
open MeasureTheory Filter
open scoped RealInnerProductSpace
namespace SmoothPoincare.MasterTwo

/-- A supplied Fredholm realization into the renormalized Hilbert target has a
bounded inverse once its kernel and the physical annihilator of its test images vanish. -/
theorem weightedInverse_of_fredholm_and_weakNull
    {X A V : Type*} [MeasurableSpace X] [NormedAddCommGroup A] [NormedSpace ℝ A]
    [CompleteSpace A] [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    {μ : Measure X} {r : X → ℝ} {R δ : ℝ} (hr : Measurable r) (hR : 0 ≤ R)
    (D : A →L[ℝ] Lp V 2 (cylindricalEndMeasure μ r R)) (hF : D.IsFredholm)
    (test : Set A) (source : (a : test) → X → V)
    (hu : ∀ a, WeightedEndL2 μ r R (δ - 1) (source a))
    (hD : ∀ a : test, D a.val = weightedEndToLp (hu a))
    (hker : D.ker = ⊥)
    (hnull : ∀ v : X → V, WeightedEndL2 μ r R (endAdjointWeight δ) v →
      (∀ a : test, (∫ x, inner ℝ (source a x) (v x) ∂physicalEndMeasure μ r R) = 0) →
      v =ᵐ[physicalEndMeasure μ r R] 0) :
    ∃ T : A ≃L[ℝ] Lp V 2 (cylindricalEndMeasure μ r R), T.toContinuousLinearMap = D := by
  have ho : D.rangeᗮ = ⊥ := by
    apply eq_bot_iff.mpr
    intro y hy
    let v := weightedEndDeweight r (endAdjointWeight δ) (y : X → V)
    have hv : WeightedEndL2 μ r R (endAdjointWeight δ) v :=
      weightedEndL2_deweight hr hR _ y
    have hrep : weightedEndToLp hv = y := weightedEndToLp_deweight hr hR _ y
    have hz := hnull v hv fun a => by
      rw [← weightedEndDualFunctional_apply hr hR (hu a) hv,
        weightedEndDualFunctional, InnerProductSpace.toDual_apply_apply, hrep, ← hD a,
        real_inner_comm]
      exact hy _ ⟨a.val, rfl⟩
    change y = 0
    apply Lp.ext
    have he := (withDensity_absolutelyContinuous (physicalEndMeasure μ r R)
      (cylindricalEndDensity r)).ae_eq hz
    have hc := weightedEndToLp_coe_ae hv
    rw [hrep] at hc
    filter_upwards [he, hc, Lp.coeFn_zero V 2 (cylindricalEndMeasure μ r R)] with x hx hc h0
    rw [hc, h0]
    change r x ^ (-endAdjointWeight δ) • v x = 0
    rw [show v x = 0 from hx, smul_zero]
  have hs : D.range = ⊤ := by
    rw [← hF.isClosed_range.submodule_topologicalClosure_eq,
      ← Submodule.orthogonal_orthogonal_eq_closure, ho, Submodule.bot_orthogonal_eq_top]
  exact ⟨ContinuousLinearEquiv.ofBijective D hker hs, rfl⟩

end SmoothPoincare.MasterTwo
