# F3-RTS · Formalization register

**4 December 2026 · Set 03 F3-MS-M2.** This is the sole spinor-task register for the real-time parent and the shared set 03 spin construction. The smooth principal atlas on the given marked cover is checked. The next F3-RTS-B02 construction lifts the Levi–Civita connection on its actual tangent frames. [Decision and overlap proof](../notes/03_MARKED_METRIC_SPIN_ATLAS.md) · [M2 public checks](../../research-progress/handoffs/09_MS_M2_PUBLIC_CHECK.lean) · [Plan](../research-plan/PLAN.md)

| ID | Current state | Dependency or release |
| --- | --- | --- |
| F3-RTS-B01 | Frozen and checked at M2 | Continuous densities, smooth centered real tests, finite full-support Borel measure and unit integral of the spin density. |
| F3-RTS-E01 | Checked at M2 | From these tests and a supplied zero, the nonnegative residual density vanishes at every point. |
| F3-RTS-B02 | Smooth marked principal atlas and associated half-spin bundles checked at MS-M2 | Lift the actual Levi–Civita connection and verify its inhomogeneous gauge change on these overlaps. The earlier round comparison and M1 fiber conventions remain inputs. [M2 decision](../notes/03_MARKED_METRIC_SPIN_ATLAS.md) |
| F3-RTS-E02 | Awaiting geometric suppliers | Derive the tests on real positive spin sections, force the zero by the Chern number, and prove the global twistor curvature implication. |
| F3-RTS-B03 | Available on activation | Independent pointwise Clifford symbol. |
| F3-RTS-E03 | Reserved | B03 adapted-frame and coordinate-quotient type. |
| F3-RTS-B04 | Awaiting B01/B02 | Type the whole-interval weak passage including the \(C^1\) limit. |
| F3-RTS-E04a | Reserved | B04, trace at a compulsory zero, smooth metric limit, elliptic regularity and dissipation for twistor attainment and energy decay. |
| F3-RTS-E04b | Reserved | E04a's twistor, E02's curvature implication and parent F3-RTD-E03b for same-carrier recognition. |
| F3-RTS-B05 | Awaiting B03 | Specify the exact round rotation path and first-commuted energy (5) on the moving background. |
| F3-RTS-E05 | Reserved | B05 types, E03 shear symbol, round solution and marked coordinate suppliers for (1)–(9). |

The [paper register](../../../../papers/investigations-3/06_real_time_dynamics/05_dirac_twistor_evolution/research-progress/REGISTER.md) records the exact moving-zero orbit and the failure of the specified first-commuted forward energy bound on smooth jets. The paper's derivative-loss follow-up remains a separate open input.

## Set 03 return · Marked principal atlas

4 December 2026, for Edward B. Baker III. Lead gpt-6.2-astra / ultra, bounded disjoint gpt-6.2-sol / ultra helpers, baseline `4181028aab6d` with M1. The based right action on the actual restricted cover preserves its projected metric frame; the simultaneous minus exchanges sheets. Signed division gives product charts through either prescribed sheet. The overlap is smooth into the product three-sphere Lie group, has the stated frame matrix and satisfies the unreduced triple law. The inverted charts supply `Bundle.IsPrincipalBundle` over exactly the subtypes of actual marked frames at each carrier point. The two smooth representations descend to the associated bundles with invariant metrics. Parent E01 uses the positive half in M1’s chart-supported normalization. The next identity to check is the Levi–Civita transformation in these marked coordinates, including the derivative of the transition. [Native adapter](../../../SmoothPoincare/Master3/RealTime/MetricSpinPrincipalBundle.lean) · [Associated bundles](../../../SmoothPoincare/Master3/RealTime/MetricSpinAssociated.lean) · [Signed overlaps](../../../SmoothPoincare/Master3/RealTime/MetricSpinAtlas.lean) · [Public audit](../../research-progress/handoffs/09_MS_M2_PUBLIC_CHECK.lean)

The sole-public-import replay checked 103 frame, atlas and associated declarations, plus the parent's 16 domain declarations and five inherited comparisons. Every report listed exactly `[propext, Classical.choice, Quot.sound]`. The native left torsor inverse recovers the right action on actual elements. The two transported representations preserve the **complex** Hermitian pairing on the literal M1 fiber. The group law, central exchange, metric projection and triple overlap all use the specified cover. [Verification and commands](../../research-progress/03_REGISTER.md#m2-public-verification) · [Resume](../../continuation-notes/05_AFTER_MARKED_SPIN_ATLAS.md)

## Set 03 return · Half-spin frame comparison

4 December 2026, for Edward B. Baker III. OpenAI Codex gpt-6.2-astra / ultra lead and gpt-6.2-sol / ultra bounded fiber proof at `288c32d8244f`. In the actual quaternion cover the left factor acts on positive spinors and the right factor on negative spinors, both by left multiplication. Their actions preserve norm, commute with the chosen right complex structure, and intertwine the repository's graded Clifford operator with the covered rotation. Central sheet exchange changes the sign of a spinor. All 13 fiber declarations reported exactly `[propext, Classical.choice, Quot.sound]`. This checks transition compatibility on the model fibers. The parent requests smooth equivariant local trivializations over the restricted spin cover of every fixed spin carrier, with overlap and cocycle verification. [Pointwise Lean result](../../../SmoothPoincare/Master3/RealTime/HalfSpinFrameAction.lean) · [Parent domain decision](../../notes/01_MS_B01_NORMALIZED_METRIC_SPINOR.md) · [Public replay](../../research-progress/handoffs/07_MS_M1_PUBLIC_CHECK.lean)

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
