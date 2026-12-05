# F3-RTW · Weyl formalization register

4 December 2026. Sole live register for formal branch 07. Prepared for Edward B. Baker III with OpenAI Codex. Setup model and effort unavailable. [Versions and paper evidence](../research-overview/OVERVIEW.md) · [Plan and target types](../research-plan/PLAN.md) · [Series set 02](../../research-progress/02_REGISTER.md)

| Task | Current state | Routing and deliverable |
| --- | --- | --- |
| F3-RTW-E01 | Accepted at F3-RTD-M1 | The public declaration below checks the frozen coefficient, its signed derivative at zero and both strict inequalities at the specified input. |
| F3-RTW-B01 | Ready for geometric statement design on activation | Astra/ultra for the choice of TT and operator interfaces. Record which hypotheses in the spatial test have suppliers in the pinned project. |
| F3-RTW-E02 | Awaits B01 and the packet suppliers | Sol 6.2/ultra for one frozen theorem once its inputs have been fixed. |

**Setup milestone.** The scalar handoff now has a formal owner. The paper's obstruction and frozen linear estimate retain their manuscript evidence. At setup, no proof packet had been issued or checked. [Paper register](../../../../papers/investigations-3/06_real_time_dynamics/03_inertial_weyl_metrics/research-progress/REGISTER.md) · [Next handoff](../continuation-notes/CONTINUATION.md)

## E01 return · 4 December 2026

Prepared for Edward B. Baker III with OpenAI Codex on `24505fa14141`. Lead configuration `gpt-6.2-astra` / ultra, bounded E01 helper `gpt-6.2-sol` / ultra. The [frozen request](../../research-progress/handoffs/01_FROM_RTW_FROZEN_COEFFICIENT_20261204.md) uses Appendix A, `eq:coefficient`, in the [source manuscript](../../../../papers/investigations-3/06_real_time_dynamics/03_inertial_weyl_metrics/manuscript/inertial_chiral_weyl_energy.tex), SHA-256 prefix `f1baccbe866f`.

The [WeylShear module](../../../SmoothPoincare/Master3/RealTime/WeylShear.lean) defines `SmoothPoincare.Master3.RealTime.weylShearCoefficient` by the displayed square-root formula. Its `weylShearCoefficient_spec` proves, for that function \(c\),

```lean
c 0 = 1 / 8 ∧ HasDerivAt c (-(1 / 4 : ℝ)) 0 ∧
  0 < c (1 / 1000) ∧ c (1 / 1000) < c 0
```

The scoped proof used the pinned Mathlib modules `Analysis.Calculus.Deriv.Add`, `Analysis.Calculus.Deriv.Inv` and `Analysis.SpecialFunctions.Sqrt`. From `formalization/`, `lake build` passed (13,171 jobs), then `lake env lean investigations-3/research-progress/handoffs/F3_RTD_M1_PUBLIC_CHECK.lean` checked the definition and theorem via `import SmoothPoincare`. Each reported exactly `[propext, Classical.choice, Quot.sound]`. Blueprint node `m3:rtd-weyl-shear` has checked statement and proof. The next geometric step is to identify this scalar with the projected fourth-order symbol on the marked shear. The spatial loss theorem also needs a support-preserving round TT packet construction and uniform Sobolev estimates. [Public replay](../../research-progress/handoffs/F3_RTD_M1_PUBLIC_CHECK.lean) · [B01 geometric packet](../research-plan/PLAN.md)
