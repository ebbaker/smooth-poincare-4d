# F3-RTS · Formalization register

**4 December 2026 · Parent F3-RTD-M2.** The conformal trace implication and the round frame and half-density comparisons below are checked. The next geometric input is the smooth marked principal spin reduction on the original sphere. This is the sole status owner for the spinor tasks in [set 02](../../research-progress/02_REGISTER.md). [Decision, inputs and missing operation](../notes/01_RTS_B01_B02_ROUND_COMPARISON.md) · [Public Lean replay](../../research-progress/handoffs/F3_RTD_M2_PUBLIC_CHECK.lean) · [Plan](../research-plan/PLAN.md)

| ID | Current state | Dependency or release |
| --- | --- | --- |
| F3-RTS-B01 | Frozen and checked at M2 | Continuous densities, smooth centered real tests, finite full-support Borel measure and unit integral of the spin density. |
| F3-RTS-E01 | Checked at M2 | From these tests and a supplied zero, the nonnegative residual density vanishes at every point. |
| F3-RTS-B02 | Partial comparison delivered to parent B02 | The round lift on a supplied cover and the section derivative for supplied fiber isometries are checked. The missing smooth principal spin atlas and corresponding equivariance are specified in the decision. |
| F3-RTS-E02 | Awaiting geometric suppliers | Derive the tests on real positive spin sections, force the zero by the Chern number, and prove the global twistor curvature implication. |
| F3-RTS-B03 | Available on activation | Independent pointwise Clifford symbol. |
| F3-RTS-E03 | Reserved | B03 adapted-frame and coordinate-quotient type. |
| F3-RTS-B04 | Awaiting B01/B02 | Type the whole-interval weak passage including the \(C^1\) limit. |
| F3-RTS-E04a | Reserved | B04, trace at a compulsory zero, smooth metric limit, elliptic regularity and dissipation for twistor attainment and energy decay. |
| F3-RTS-E04b | Reserved | E04a's twistor, E02's curvature implication and parent F3-RTD-E03b for same-carrier recognition. |
| F3-RTS-B05 | Awaiting B03 | Specify the exact round rotation path and first-commuted energy (5) on the moving background. |
| F3-RTS-E05 | Reserved | B05 types, E03 shear symbol, round solution and marked coordinate suppliers for (1)–(9). |

The [paper register](../../../../papers/investigations-3/06_real_time_dynamics/05_dirac_twistor_evolution/research-progress/REGISTER.md) records the exact moving-zero orbit and the failure of the specified first-commuted forward energy bound on smooth jets. The paper's derivative-loss follow-up remains a separate open input.

## M2 proof returns

Prepared for Edward B. Baker III with OpenAI Codex, lead `gpt-6.2-astra` / ultra at `1c7c4dc8b301`. The bounded E packets used `gpt-6.2-sol` / ultra and disjoint modules. The lead owned the section comparison, B decisions, public checks and integration. The exact Lean types, imports and hypotheses are in the linked modules and public replay.

| Fixed return | Declaration or group of declarations | Module |
| --- | --- | --- |
| E01 scalar and integral trace | `zeroDefect_of_trace_at_zero`, `residual_eq_zero_of_conformalTrace` | [TwistorCritical](../../../SmoothPoincare/Master3/RealTime/TwistorCritical.lean) |
| E01 smooth tests and normalization | `eq_mean_of_smooth_meanZero_tests`, `residual_eq_zero_of_smooth_conformal_tests` | [SmoothMeanTrace](../../../SmoothPoincare/Master3/RealTime/SmoothMeanTrace.lean) · [ConformalStationarity](../../../SmoothPoincare/Master3/RealTime/ConformalStationarity.lean) |
| B02 marked carrier | `outwardRoundHost_orientation_characterization` tests the determinant with the radial vector first | [OutwardRoundHost](../../../SmoothPoincare/Master3/RealTime/OutwardRoundHost.lean) |
| B02 ordinary frames | `symmetricFrameMatrix_spec`, `symmetricFrameMatrix_one`, `symmetricFrameMatrix_orthogonal_conj`, `symmetricFrameMatrix_continuousOn` for the positive-definite locus | [Matrix](../../../SmoothPoincare/Master3/RealTime/SymmetricFrameMatrix.lean) · [Change of reference basis](../../../SmoothPoincare/Master3/RealTime/SymmetricFrameEquivariance.lean) · [Continuity](../../../SmoothPoincare/Master3/RealTime/SymmetricFrameContinuity.lean) |
| B02 tangent basis | `metricFrameGram_posDef`, `symmetricMetricFrame` and its column, basepoint and identity specifications, `continuous_symmetricMetricFrame` | [Tangent frames](../../../SmoothPoincare/Master3/RealTime/SymmetricMetricFrame.lean) · [Continuous families](../../../SmoothPoincare/Master3/RealTime/ContinuousMetricFrame.lean) |
| B02 initial frame velocity in (1) | `hasDerivAt_symmetricFrameMatrix` takes a path with positive-definite Grams near zero, \(G(0)=I\), \(G'(0)=H\), and gives \((G^{-1/2})'(0)=-H/2\). | [Frame derivative](../../../SmoothPoincare/Master3/RealTime/SymmetricFrameDerivative.lean) |
| B02 double cover | `metricSpinFrameProjection_covering`, `metricSpinFrameProjection_twoSheets`, `liftMetricSpinFrameFamily_spec`, `liftRoundSymmetricFrames` and its projection, initial value, membership and basepoint | [Metric cover](../../../SmoothPoincare/Master3/RealTime/MetricSpinFrames.lean) · [Round specialization](../../../SmoothPoincare/Master3/RealTime/RoundFrameLift.lean) |
| B02 half-density | `hasDerivAt_halfDensitySpinPullback`, `framePullbackSection`, `roundHalfDensitySection`, its pointwise and integrated squared norms and `hasDerivAt_roundHalfDensitySection` | [Fiber product rule](../../../SmoothPoincare/Master3/RealTime/SpinHalfDensity.lean) · [Actual metric weight on smooth sections](../../../SmoothPoincare/Master3/RealTime/RoundSpinSection.lean) |

All 41 declarations in these returns passed the sole public import, type checks and individual axiom audit. Each reported exactly `[propext, Classical.choice, Quot.sound]`. The parent register owns the [shared verification and the round operator handoff](../../research-progress/02_REGISTER.md#m2-verification). The child plan assigns each checked blueprint statement to its source. [09 plan](../research-plan/PLAN.md)
