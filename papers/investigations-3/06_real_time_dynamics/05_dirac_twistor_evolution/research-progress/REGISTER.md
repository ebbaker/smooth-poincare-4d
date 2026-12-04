# SP4-RTS · Progress register

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout `81951a139563`. Actual lead model variant and effort unavailable.

The SP4-RTS lead owns this task family. The parent performed the [opening research](../../../../master-3/brainstorm/notes/06_DIRAC_TWISTOR_DYNAMICS_20261204.md). The original setup questions below are retained as the pre-activation baseline. Current dispositions follow in R01 and RTS-M1.

| ID | Opening assignment |
| --- | --- |
| SP4-RTS-B01 | One selected phase space and equation with its constraint, marking and evidence standard. |
| SP4-RTS-E01 | At \(g=g_{\mathrm{rd}}\), freeze one unit positive twistor field \(u_0\), one unit positive field \(u_1\) with \(D^2u_1=9u_1\) and one \(0<\varepsilon<1\). Compare the free solution from \(\psi_\varepsilon=\sqrt{1-\varepsilon^2}\,u_0+\varepsilon u_1\) with the formal inertial solution from the same field and zero pair velocity. Derive \(F''(0)\) with the volume projection and unitary spin transport included. Identify the metric contribution to the initial acceleration and state exactly what depends on local existence. |
| SP4-RTS-B02 | Determine whether the candidate admits a justified gauge-fixed initial-value theory with control of degeneracy and concentration, then ask for vanishing defect and smooth same-manifold attainment on a specified input. Keep local round evidence at that scope. |

Potential discriminator at opening. The free defect-squared stays \(15\varepsilon^2/4\). For the inertial equation at rest \(F'(0)=0\). Its first predicted decrease is \(F''(0)=-\|\operatorname{grad}_{\mathcal G}F\|_{\mathcal G}^2\), using the metric of the kinetic energy. In this expression the spinor term alone contributes \(-(\tfrac{15}{4})^2\varepsilon^2(1-\varepsilon^2)\). Check the full constrained calculation before inferring strict decrease for any smooth coupled trajectory. R01 records the pre-run choice and RTS-M1 the result. [Parent register](../../research-progress/REGISTER.md)

## R01 · Activation and predictions, 4 December 2026

B01 fixed the [Cauchy data, normalization, gauge and observer](../brainstorm/notes/01_ROUND_CAUCHY_DATA_20261204.md) at checkout `515d7317ac2f`, with gpt-6.2-astra/ultra configured. E01 issued on that single input. Before execution the competing predictions are a nonzero projected metric force and a purely spinorial release at the round metric. The free evolution should preserve the positive initial defect. [Issued computation and file ownership](handoffs/01_ISSUE_RTS_E01_20261204.md)

R01 coefficients come from exact analytic returns. The spectral calculation gives a constant free potential 27/40 and projected spin force of squared norm 81/25. Both metric variations returned the same nonzero projected squared norm, 27621/(6400 V), for round volume V. B02 therefore proceeds to the first smooth Cauchy dependency. Before the [E02 symbol test](handoffs/05_ISSUE_RTS_E02_20261204.md), the proposed quotient kernel is one conformal mode off the zero set and a larger space on it. The challenger tests for trace-free kernel off the zero set and for restrictions from the two integral constraints.


## RTS-M1 · Assessed round release and smooth Cauchy dependency, 4 December 2026

| Task | Evidence and disposition |
| --- | --- |
| SP4-RTS-B01 · complete | Damped zero-shift constrained law, unitary spin transport, fixed total volume, spin marking, smooth solution class and closed observer [frozen before E01](../brainstorm/notes/01_ROUND_CAUCHY_DATA_20261204.md). |
| SP4-RTS-E01 · complete on one input | The exact free full-spinor potential is \(27/40\) for all time. At rest the inertial law assigns \(F''=-81/25-27621/(6400V)\). The horizontal metric stress is nonzero even after the global volume projection. The metric calculation agrees between all-tensor and warped variations. [Integrated calculation](../notes/01_ROUND_ACCELERATION_20261204.md) · [Spectral](handoffs/02_RETURN_RTS_E01A_20261204.md) · [All-tensor](handoffs/03_RETURN_RTS_E01B_20261204.md) · [Warped](handoffs/04_RETURN_RTS_E01C_20261204.md) |
| SP4-RTS-E02 · complete, B02 diagnostic | At \(x=0\) the joint spatial principal symbol has one kernel direction modulo coordinate directions. At \(x=-1/3\) it has six. Both integral constraints are retained. [Kernel and quotient calculation](handoffs/06_RETURN_RTS_E02_20261204.md) |
| SP4-RTS-B02 · assessed, Cauchy theory open | Strict initial decrease applies to any smooth local solution. The first trajectory dependency is a local construction or closed estimate retaining the conformal mode and the transverse shear with coefficient \(\lvert\psi\rvert^2/16\) for a unit covector. The inherited endpoint recognizes a smooth same-carrier limit under the native compactness hypotheses. A sequence with those properties on a new named case remains open. [Assessment and controls](../reviews/01_CAUCHY_AND_RECOGNITION_20261204.md) · [Continuation](../continuation-notes/01_AFTER_ROUND_RELEASE_20261204.md) |

The proposer’s nonzero metric-force prediction holds. The pointwise kernel agrees with the prospective E02 counts. The control and symbol have analytic checks with shared geometric conventions. They supply no new case status, format closure, bound or descent. Results returned by handoff to the [series-1 tool owner](../../../../investigations-1/03_first_order_twistor/02_dirac_and_twistor_spinors/research-progress/handoffs/01_FROM_RTS_DIRAC_TWISTOR_CONTROL_20261204.md) and the [real-time parent](../../research-progress/handoffs/08_FROM_RTS_ROUND_PAIR_RELEASE_20261204.md). The parent and atlas retain their respective registers.

## RTS-M2 · First manuscript and conditional attainment, 4 December 2026

The requested [manuscript](../manuscript/README.md) organizes the results of RTS-M1 and derives two further working implications. Conformal stationarity at a normalized pair forces \(3|P\psi|^2=\lambda(5|\psi|^2-2/V)\) with \(\lambda=\|P\psi\|_2^2\). Evaluating at a topologically compulsory zero gives \(\lambda=0\). Consequently every nonzero-defect release on a homotopy sphere has a strictly negative forced \(F''(0)\).

For an assumed global damped solution, Theorem 6.2 replaces presumed vanishing defect by spatial \(C^1\) compactness on late unit-time intervals after one fixed spin pullback per interval, uniform metric positivity and a smooth subsequential initial-time metric limit. The limiting conformal variation in the weak law uses the time-integrated kinetic bound. The result supplies conditional recognition and energy decay on that orbit. No local theorem through zeros, compactness proof on an unresolved case, or atlas change follows. The [B02 Cauchy dependency](../continuation-notes/01_AFTER_ROUND_RELEASE_20261204.md) remains first. The lead and bounded readers checked the conformal identity by the normalized quotient and the stress trace and audited the weak limit. This is a written proof at working status.

[Return to the dynamics parent](../../research-progress/handoffs/11_FROM_RTS_COMPACT_INTERVALS_20261204.md) · [Return to the earlier spinor owner](../../../../investigations-1/03_first_order_twistor/02_dirac_and_twistor_spinors/research-progress/handoffs/02_FROM_RTS_CONFORMAL_STATIONARITY_20261204.md)

## RTS-B02 · Moving simple zero, 4 December 2026, before E03

At input 0e15cd5bfefc the lead chose one first-spatial-derivative energy for the original constrained law. The round pure twistor starts with zero metric velocity and spinor velocity from a rotation moving the south pole. The proposer predicts that tracking the zero and retaining the spinor controls the time derivative. The challenger predicts that physical transport restores an unbounded shear term. E03a–c check the same instantaneous estimate on smooth Cauchy jets. [Frozen energy, signs, failure test and assignments](handoffs/07_ISSUE_RTS_E03_MOVING_ZERO_20261204.md)

E03a–c returned the coefficient, transport and localization calculations. E03d was issued for a bounded joined proof reading of the special solution and differential estimate. [Returns and reading scope](handoffs/08_RETURN_RTS_E03_MOVING_ZERO_20261204.md)

**Disposition · E03a–d complete, RTS-B02 smooth Cauchy theory open.** For the pure normalized positive twistor and zero metric velocity take \(\nu=-D_X\psi\), where the rotation field \(X\) moves the south pole \(p\) with unit speed. The fixed-carrier equation with \(\gamma=1\) has the explicit smooth solution \((g_0,f_{-(1-e^{-t})}^*\psi)\), with zero at \(f_{1-e^{-t}}p\).

The challenger’s prediction holds for the frozen energy. In a frame following this zero, the source and target transport commutator restores the physical time derivative of the metric–spinor residual. High-frequency smooth shear jets at distance \(\epsilon\) behind the zero have zero physical variation velocity and satisfy all tangencies. Their \(E'_1(0)/E_1(0)\) tends to \(\cot(\epsilon/2)\) at each fixed center. Taking \(\epsilon\downarrow0\) excludes \(E'_1(0)\le C E_1(0)\) for any uniform finite \(C\) on these jets. [Derivation](../notes/02_RTS_B02_MOVING_SIMPLE_ZERO_20261204.md) · [Four bounded checks](handoffs/08_RETURN_RTS_E03_MOVING_ZERO_20261204.md) · [Return to RTD](../../research-progress/handoffs/16_FROM_RTS_MOVING_SIMPLE_ZERO_20261204.md)

The explicit orbit converges smoothly on the known standard carrier. Smooth local well-posedness on a neighborhood, spatial compactness of general global orbits on marked late intervals, and existence of a recognizing orbit on an unresolved smooth type remain separate open questions. The [next proposed test](../continuation-notes/02_AFTER_THE_MOVING_ZERO_TEST_20261204.md) would allow specified derivative loss over a time interval. Reopen this differential estimate only for a changed energy or a restricted class excluding its packet jets.
