import SmoothPoincare.MasterTwo.PolePrincipalPart

/-! # Remainder estimates for the order-zero inversion principal part

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The estimates and the coefficient are supplied on the puncture at coordinate zero.
-/

noncomputable section
open Asymptotics Filter
open scoped Topology

namespace SmoothPoincare.MasterTwo

/-- An error of order minus two gives the order-four rescaled limit at the marked zero. -/
theorem hasPolePrincipalPart_of_bigO {A : PoleModel → PoleTwoForm} {β : PoleTwoForm}
    (h : (fun y => A y - β.compContinuousLinearMap (fderiv ℝ poleInversion y))
      =O[𝓝[≠] (0 : PoleModel)] (fun y => (‖y‖ ^ 2)⁻¹)) : HasPolePrincipalPart A β := by
  have hscaled := (isBigO_refl (fun y : PoleModel => ‖y‖ ^ 4) (𝓝[≠] 0)).smul h
  have hn : ∀ᶠ y : PoleModel in 𝓝[≠] 0, y ≠ 0 := self_mem_nhdsWithin
  have hpow : (fun y : PoleModel => ‖y‖ ^ 4 • (‖y‖ ^ 2)⁻¹) =ᶠ[𝓝[≠] 0]
      fun y => ‖y‖ ^ 2 := by
    filter_upwards [hn] with y hy
    have hsplit : ‖y‖ ^ (4 : ℕ) = ‖y‖ ^ 2 * ‖y‖ ^ 2 := pow_add ‖y‖ 2 2
    rw [smul_eq_mul, hsplit, mul_assoc,
      mul_inv_cancel₀ (pow_ne_zero _ (norm_ne_zero_iff.mpr hy)), mul_one]
  have ht : Tendsto (fun y : PoleModel => ‖y‖ ^ 2) (𝓝[≠] 0) (𝓝 0) := by
    simpa using ((tendsto_nhdsWithin_of_tendsto_nhds (s := {(0 : PoleModel)}ᶜ)
      (tendsto_id (x := 𝓝 (0 : PoleModel)))).norm.pow 2)
  exact (hscaled.congr' EventuallyEq.rfl hpow).trans_tendsto ht

/-- The zeroth iterated derivative has exactly the norm of the remainder value. -/
theorem PoleRemainderBounds.zero_order {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {R : PoleModel → F} (hR : PoleRemainderBounds R) :
    R =O[𝓝[≠] (0 : PoleModel)] (fun y => (‖y‖ ^ 2)⁻¹) := by
  simpa only [isBigO_iff, norm_iteratedFDeriv_zero, Nat.add_zero] using hR.2 0

/-- An actual remainder with the stated derivative bounds gives a principal part. -/
theorem hasPolePrincipalPart_of_remainder {A R : PoleModel → PoleTwoForm} {β : PoleTwoForm}
    (hR : PoleRemainderBounds R)
    (hA : ∀ᶠ y in 𝓝[≠] (0 : PoleModel),
      A y = β.compContinuousLinearMap (fderiv ℝ poleInversion y) + R y) :
    HasPolePrincipalPart A β := by
  apply hasPolePrincipalPart_of_bigO
  refine hR.zero_order.congr' (hA.mono fun y hy => ?_) EventuallyEq.rfl
  change R y = A y - β.compContinuousLinearMap (fderiv ℝ poleInversion y)
  rw [hy, add_sub_cancel_left]

/-- A coordinate field has at most one order-zero inversion principal coefficient. -/
theorem HasPolePrincipalPart.unique {A : PoleModel → PoleTwoForm} {β γ : PoleTwoForm}
    (hβ : HasPolePrincipalPart A β) (hγ : HasPolePrincipalPart A γ) : β = γ := by
  have h := polePrincipalPart_changeChart hβ hγ id rfl contDiffAt_id
    (c := 1) one_ne_zero (by rw [fderiv_id, one_smul])
    (Eventually.of_forall fun y => by
      rw [fderiv_id]
      apply ContinuousAlternatingMap.ext
      intro v
      rfl)
  simpa only [one_pow, one_smul] using h.symm

end SmoothPoincare.MasterTwo
