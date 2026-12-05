# 02 · Real-time dynamics formalization register

**F3-RTD-M2 · Round comparison, 4 December 2026.** For a supplied double cover, Lean lifts the symmetric change of round frames over the identity. For supplied unitary fiber comparisons on smooth sections it proves the half-density norm integral and the trace-quarter derivative using the actual metric volume ratio. The first missing bundle operation for (1) is the marked smooth principal spin reduction and its equivariant action on positive spinors. [09 decision](../09_dirac_twistor_evolution/notes/01_RTS_B01_B02_ROUND_COMPARISON.md) · [09 returns](../09_dirac_twistor_evolution/research-progress/REGISTER.md#m2-proof-returns) · [Public replay](handoffs/F3_RTD_M2_PUBLIC_CHECK.lean)

**F3-RTD-M1 · Active, 4 December 2026.** Lean checks the transverse-infimum implication and the characterization of every closed-kernel vector by graph convergence from the core. Branch 07 separately checks the scalar Weyl shear coefficient. The next round dependency is the symmetric-frame half-density comparison in 09, followed by identification and closure of the geometric operator. [Domain and exact E01 type](../notes/F3_RTD_B01_TRANSVERSE_GAP.md) · [Public replay](handoffs/F3_RTD_M1_PUBLIC_CHECK.lean) · [Resume the round comparison](../continuation-notes/02_REAL_TIME_DYNAMICS.md)

**F3-RTD-M0 · Setup, 4 December 2026.** Six equation owners and their proof targets were assigned. Setup accepted zero new Lean declarations. [Versioned overview](../research-overview/02_OVERVIEW.md) · [Proof plan](../research-plan/02_PLAN.md) · [Scientific register](../../../papers/investigations-3/06_real_time_dynamics/research-progress/REGISTER.md)

This is the sole live register for **F3-RTD**. Child leads own their local tasks. The [original series register](REGISTER.md) continues to own its case and surgery work.

| Parent ID | Current status | Evidence or next requirement |
| --- | --- | --- |
| F3-RTD-B01 | Frozen at M1 | The domain subtype uses the ambient kinetic norm and the orthogonal complement of the partial map’s entire kernel in the source. [Domain, pairing, graph core and E01 type](../notes/F3_RTD_B01_TRANSVERSE_GAP.md) |
| F3-RTD-E01 | Checked at M1 | `transverseInf_eq_zero_of_sequence` takes an actual sequence of transverse unit vectors. The controls below test a nontrivial kernel. |
| F3-RTD-B02 | Compared through M2 | The symmetric frame change and its continuous lift are typed on the fixed outward round host. The section derivative needs the principal spin reduction to supply the actual positive-spinor family and equivariant comparison. [09 decision and chart construction to resume](../09_dirac_twistor_evolution/notes/01_RTS_B01_B02_ROUND_COMPARISON.md#first-missing-bundle-operation-for-1) |
| F3-RTD-E02 | Awaiting B02 | The full curved round residual derivative, dense constrained smooth core and verified graph closure. |
| F3-RTD-E02.graph | Checked at M1 | `mem_ker_closure_iff_exists_sequence`, assuming closability of the supplied partial map. E02 still owns the geometric identification and closability proof. |
| F3-RTD-E02a | Awaiting E02 | Two exact weighted shell integrals for the chosen round pair. |
| F3-RTD-E02b | Awaiting E02 | Distributional two-block vanishing for every closed-kernel vector and the exact pairing against the shell. |
| F3-RTD-E02c | Awaiting geometric E02a–b | The smooth normalized sequence and zero infimum at that pair. |
| F3-RTD-B03 | Available on activation | Marked witness type and shared metric-recognition interface with 09. |
| F3-RTD-E03a | Awaiting B03 | Transport/recognition in both directions with the marking quantifiers checked. |
| F3-RTD-E03b | Awaiting B03 and cited geometric suppliers | Closed-carrier recognition for positive Weyl vanishing or strict Yamabe pinching, with hypotheses audited separately. |
| F3-RTD-E03c | Awaiting E03b, marked round pullback and 09 | Rest and compact-window equivalences on the actual carrier. |
| F3-RTD-B04 | Awaiting 09’s rest-pair conventions | Topologies, spectral representation and dissipation identity for the proposed three dynamical conclusions. |
| F3-RTD-E04a | Reserved after B04 and the conformal rest family | Nearby inequivalent rest pairs separated by curvature oscillation. |
| F3-RTD-E04b | Reserved after B04 and spectral suppliers | Strong graph-norm limit for each finite-energy datum. |
| F3-RTD-E04c | Awaiting B04, E02c and the energy solution | Failure of uniform transverse decay at the chosen pair. |

## M2 verification

For Edward B. Baker III with OpenAI Codex, 4 December 2026. The selected lead ran `gpt-6.2-astra` / ultra at checkout `1c7c4dc8b301`. Branch 09 owns the [frozen packet returns, types and source links](../09_dirac_twistor_evolution/research-progress/REGISTER.md#m2-proof-returns). Its E01 now derives the pointwise trace from smooth centered tests and eliminates the residual at a supplied zero. The geometric critical-pair theorem still needs the normalized conformal variation and a compulsory spinor zero.

For (1), the unweighted frame derivative is the half-density velocity minus one quarter of the metric trace times the initial spinor. The missing principal atlas, compatible chiral action and spin connection prevent identifying (1) as a linear partial map on the marked geometric core. E02 retains density of all constrained smooth pairs and closability into the real Clifford-trace-free target. M1's abstract graph lemma has no geometric instantiation yet. E02a–c retain (5) for the actual shell norms, (7) for every closed-kernel vector, and the construction of the kinetically normalized transverse sequence. [Exact representation and continuation](../09_dirac_twistor_evolution/notes/01_RTS_B01_B02_ROUND_COMPARISON.md)

### Public import

From `formalization/`, `lake build` passed with 13,185 jobs. The [M2 replay](handoffs/F3_RTD_M2_PUBLIC_CHECK.lean) imports only `SmoothPoincare` and exposes all 41 new declarations from 14 modules. The four topological frame-lift properties and the section comparison can be used through that import.

### Theorem types

`lake env lean investigations-3/research-progress/handoffs/F3_RTD_M2_PUBLIC_CHECK.lean` passed. In the frame-lift type the round spin cover and joint Gram continuity are arguments. In the smooth-section derivative type the metric weight is computed, the fiber isometry and unweighted derivative are arguments, and the conclusion is a derivative at each fixed point. The replay checks the original sphere carrier by definitional equality and specializes the derivative at a spinor zero.

### Axioms

`#print axioms` on each of the 41 declarations reported exactly `[propext, Classical.choice, Quot.sound]`.

### Blueprint and repository checks

`make -C formalization/blueprint-3` rebuilt the print and web editions. The PDF contains the four new lemmas. The rendered dependency graph marks their statements and proofs checked, with edges to the open critical-pair and round-operator claims. The shell, full-kernel pairing and round-gap nodes also remain open. The repository hygiene check and the scoped whitespace check passed. [Blueprint source](../../blueprint-3/src/real_time_dynamics.tex)

## M1 verification

Prepared for Edward B. Baker III with OpenAI Codex on 4 December 2026. Lead configuration `gpt-6.2-astra` at ultra effort, as recorded for this chat. The bounded proof and control packets used the requested `gpt-6.2-sol` / ultra configuration. Input checkout `24505fa14141`. The [B01 decision](../notes/F3_RTD_B01_TRANSVERSE_GAP.md) identifies the text versions and the [07 register](../07_inertial_weyl_metrics/research-progress/REGISTER.md) owns the independent coefficient return.

| Parent declaration in `SmoothPoincare.Master3.RealTime` | Defining module | What was verified |
| --- | --- | --- |
| `TransverseUnit` | [TransverseGap](../../SmoothPoincare/Master3/RealTime/TransverseGap.lean) | Domain vectors of ambient norm one orthogonal to `T.ker`. The public replay expands membership to pairing zero against each annihilated domain vector. |
| `transverseInf_eq_zero_of_sequence` | [TransverseGap](../../SmoothPoincare/Master3/RealTime/TransverseGap.lean) | Zero infimum over the entire transverse unit domain given one sequence with squared residual norms tending to zero. |
| `mem_ker_closure_iff_exists_sequence` | [GraphKernel](../../SmoothPoincare/Master3/RealTime/GraphKernel.lean) | For closable `T₀`, `k ∈ T₀.closure.ker` iff core vectors tend to `k` in the source and their images tend to zero in the target. This supplies the approximation step of gap note §3. |

From `formalization/`, `lake build` passed with 13,171 jobs. The command `lake env lean investigations-3/research-progress/handoffs/F3_RTD_M1_PUBLIC_CHECK.lean` imported only `SmoothPoincare` and checked the public definitions, theorem types and axioms. Each of the three parent declarations and each of the two 07 declarations reported exactly `[propext, Classical.choice, Quot.sound]`. The print and web editions rebuilt with `make -C formalization/blueprint-3` from the repository root. Statement and proof carry separate checks on the infimum, abstract graph kernel and scalar shear nodes. The round operator, shell, curvature pairing and round gap are open Lean nodes. [Public replay and controls](handoffs/F3_RTD_M1_PUBLIC_CHECK.lean) · [Blueprint chapter](../../blueprint-3/src/real_time_dynamics.tex)

The full-domain zero operator on ℝ has 1 in its kernel and an empty transverse unit type. For first-coordinate projection on Euclidean ℝ², the second unit basis vector lies in the kernel and is inadmissible. The first unit basis vector is admissible and has squared residual 1. Both controls used the public `TransverseUnit` definition. [Frozen requests and returns](handoffs/04_RTD_M1_TRANSVERSE_SEQUENCE_20261204.md)

## Setup checks

All six child directories contain the five workflow files. The seven plans and registers agree on 44 task IDs. Each of the 25 proposed blueprint labels is assigned in an owning plan, and every dependency label resolves. On 4 December, `make -C formalization/blueprint-3` rebuilt the print and web editions, including the existing Lake package (13,168 jobs). All 25 nodes appear in the rendered chapter and dependency graph. The repository hygiene check passed. These checks establish the setup and build status. At that cut all proof nodes awaited execution.

## Child registers and incoming handoffs

| Register | Scientific input or request |
| --- | --- |
| [05 · Punctured hypercomplex waves](../05_punctured_hypercomplex_waves/research-progress/REGISTER.md) | [Flat quotient symbol and Taylor lower bound](handoffs/02_FROM_RTH_FLAT_SYMBOL_AND_POLE_20261204.md) |
| [06 · Two-puncture form flows](../06_two_puncture_form_flows/research-progress/REGISTER.md) | [Wedge derivative sent directly by the paper owner](../../../papers/investigations-3/06_real_time_dynamics/02_two_puncture_form_flows/research-progress/handoffs/07_TO_FORMALIZATION_WEDGE_VARIATION_20261204.md) |
| [07 · Inertial Weyl metrics](../07_inertial_weyl_metrics/research-progress/REGISTER.md) | [Frozen shear coefficient](handoffs/01_FROM_RTW_FROZEN_COEFFICIENT_20261204.md) |
| [08 · Hyperbolic Yang–Mills](../08_hyperbolic_yang_mills/research-progress/REGISTER.md) | [Round crossing and signed jet](../../../papers/investigations-3/06_real_time_dynamics/research-progress/handoffs/06_FROM_RTY_ROUND_CROSSING_20261204.md) |
| [09 · Dirac–twistor evolution](../09_dirac_twistor_evolution/research-progress/REGISTER.md) | [Compact marked intervals and recognition](../../../papers/investigations-3/06_real_time_dynamics/research-progress/handoffs/11_FROM_RTS_COMPACT_INTERVALS_20261204.md) · [Exact moving-zero orbit and energy obstruction](../../../papers/investigations-3/06_real_time_dynamics/research-progress/handoffs/16_FROM_RTS_MOVING_SIMPLE_ZERO_20261204.md) |
| [10 · Expanding Einstein metrics](../10_expanding_einstein_metrics/research-progress/REGISTER.md) | [Boundary Weyl two-jet](handoffs/03_FROM_RTE_BOUNDARY_WEYL_JET_20261204.md) |

For a completed packet, record the date, exact inputs, declaration and module, public import and axiom audit, which paper implication it verifies, and the first remaining obligation. Record an unsuccessful packet at the tested domain and norm. The separate paper project owns scientific status, including any subsequent moving-zero result. A future proposal to use these results on a case must identify its actual carrier and marking.

Setup provenance for Edward B. Baker III with OpenAI Codex assistance. Exact setup serving model and effort unavailable. Baseline Git 0e15cd5bfefc, round-gap note SHA-256 prefix 0139f71115a8.
