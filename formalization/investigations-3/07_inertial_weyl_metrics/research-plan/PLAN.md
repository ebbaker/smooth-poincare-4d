# Proof plan for the Weyl coefficient and packet test

Use the source versions and conventions in the [overview](../research-overview/OVERVIEW.md). Names below are proposed in `SmoothPoincare.Master3.RealTime`. Files are relative to the [shared Lean package](../../../README.md). [Blueprint chapter](../../../blueprint-3/src/real_time_dynamics.tex) · [Series plan 02](../../research-plan/02_PLAN.md)

| Task | Manuscript → blueprint → intended declaration | Packet and acceptance |
| --- | --- | --- |
| F3-RTW-E01 | Appendix A `eq:coefficient`, parent `cu:shear` → `m3:rtd-weyl-shear` → `weylShearCoefficient_spec` | In `SmoothPoincare/Master3/RealTime/WeylShear.lean`, define the [requested real function](../../research-progress/handoffs/01_FROM_RTW_FROZEN_COEFFICIENT_20261204.md). Prove the four conjuncts below at exactly the two specified inputs. |
| F3-RTW-B01 | [§2 `thm:symbol`, §3 `prop:loss` and Appendix A](../../../../papers/investigations-3/06_real_time_dynamics/03_inertial_weyl_metrics/manuscript/inertial_chiral_weyl_energy.tex) → `m3:rtd-weyl-loss` | Specify the round TT constraint, chart and Sobolev spaces, localized packet construction and two-sided growth bounds. Identify which project theorem or paper argument supplies each. Deliver a dated decision in this branch's `notes/`. If a supplier is missing, freeze the first independently meaningful lemma. |
| F3-RTW-E02 | `prop:loss`, `eq:loss`, parent `cu:weyl` → `m3:rtd-weyl-loss` → `ttPackets_of_nonzeroResidualSymbol` | Reserved for the [spatial statement](../research-overview/OVERVIEW.md) in `SmoothPoincare/Master3/RealTime/WeylPackets.lean`. Release upon B01's identification of the projected operator, a support-preserving TT construction and the order estimates. Verify both norm powers with constants uniform in frequency and support in the given neighborhood. Return a changed support, norm, gauge or operator to B01. |

Proposed type for E01, where `c` denotes `weylShearCoefficient : ℝ → ℝ`.

```lean
c 0 = 1 / 8 ∧ HasDerivAt c (-(1 / 4 : ℝ)) 0 ∧
  0 < c (1 / 1000) ∧ c (1 / 1000) < c 0
```

Pinned Mathlib's `Mathlib.Analysis.SpecialFunctions.Sqrt` provides `Real.hasDerivAt_sqrt` for a nonzero argument, here \(1\) at \(t=0\). The two test arguments permit exact real arithmetic. The project frame normalization and chiral compression are inputs to B01's convention check. Identify them with the metric variation and the symbol on this chart before applying them. [Frame energy](../../../FirstOrderTwistor/FrameEnergy.lean) · [Geometric self-dual block](../../../FirstOrderTwistor/GeometricChiralBlock.lean)

Use Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. For each released proof, compare the elaborated type with the cited passage, expose it via the public import, run `lake build` from `formalization/`, then `#check` and `#print axioms` through that import. Record commands, actual axioms and run settings in the [register](../research-progress/REGISTER.md). Acceptance excludes `sorryAx` and unreviewed project axioms. The lead links the accepted declaration with `\lean`, records checked statement and proof separately with `\leanok` and rebuilds the blueprint. [Toolchain](../../../lean-toolchain) · [Manifest](../../../lake-manifest.json) · [Acceptance workflow](../../../FORMALIZATION_SETUP_WORKFLOW.md)
