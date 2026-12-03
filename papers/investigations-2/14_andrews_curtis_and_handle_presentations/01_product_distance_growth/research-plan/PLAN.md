# SP4-ACG · Research plan

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Baseline `f2025325bd03323e2e1ec3e1657fd425061109bc` with the working [ACP continuation](../../continuation-notes/ACP_GROWTH_SIX_PRODUCTS_AND_NATIVE_MOVES_20261202.md) and [parent register](../../research-progress/REGISTER.md) through R03. Selected lead `gpt-6.2-astra`/ultra. Bounded execution recommendation `gpt-6.2-sol`/ultra. Actual serving variant, effort and tier are unavailable. [Fixed graph](../research-overview/OVERVIEW.md) · [Sole register](../research-progress/REGISTER.md)

## First contests

### A counting witness versus loss of slope

Write \(X=x^{-1}\), \(Y=y^{-1}\), and \(P=xyxYX\). Use the candidate \(w=P y P^{-1}Y\) for the reduced word of \(W\) from the parent proof. For a reduced word \(u\), let \(c_u(g)\) be the maximum number of disjoint copies of \(u\) in the reduced word of \(g\). Set \(h=c_w-c_{w^{-1}}\), \(q(g)=\lim_{n\to\infty} h(g^n)/n\), and \(\phi=q-\ell\), where the real homomorphism \(\ell\) agrees with \(q\) on \(H,x\). Determine \(\ell\) from the two exponent rows and check that \(\ell(W)=0\). The primary-source bound \(D(h)\le 2\) and the homogenization bound make \(D(\phi)\le 4\) the candidate uniform defect estimate. [Parent word](../../notes/B02_RESTORING_THE_RELATOR_20261202.md) · [Counting and defect passages](../references/README.md)

The proponent predicts \(q(W)=1\) and a growing lower bound. The challenger predicts loss of slope if an inverse copy recurs across the cyclic junction or if the proposed reduced representative is wrong. The first test checks the initial reduction and all length-\(|w|\) windows in one cyclic period, including windows crossing the junction. An inverse copy at a cyclic shift would force reconsideration of this witness. If the windows exclude it and supply the positive disjoint count at every power, verify \(0<|\phi(W)|\le D(\phi)\) using the commutator estimate. For \(M=\max_i|\phi(r_i)|\), check both slots, all arbitrary conjugators and both signs in \(M_{j+1}\le 2M_j+D(\phi)\). Compare \(M_0=0\) and the endpoint estimate \(M_m\ge |k|\,|\phi(W)|-D(\phi)\) to target \(2^{d(k)}D(\phi)\ge |k|\,|\phi(W)|\) for all \(k\). [Homogeneity, conjugacy and commutators](../references/README.md)

### Linear cost versus compression

The linear-growth prediction is that exact restoration of the original ordered exponent rows and the literal first relator constrain the accumulation of defects enough to force \(d(k)\ge c|k|-C\) with \(c>0\). The competing prediction is that a repeated ordinary move pattern can retain the large power at the endpoint while undoing its auxiliary changes. A first compression target is a sequence \(k_j\) of a declared sign with \(|k_j|\ge b^j\), \(b>1\), and witnesses of cost \(Aj+B\). Test one signed row loop and its reverse with shared based words, tracking the signed recurrence for \(\phi\) and whether the error at each step corresponds to actual words. A family of row loops alone tests only the row estimate. A based compression certificate must quantify its whole exponent domain, restore both endpoint words and replay in reverse. An upper bound on a subsequence distinguishes it from a uniform linear lower bound. Matching asymptotic bounds require the same quantified range, including both signs for an all-integer result.

### Sharp controls

Compare each proposed inequality with the exact either-slot distances at \(0,\pm1,\pm2,\pm3\), as well as with evenness and the all-integer upper bound. If a proposed bound overshoots a known distance, trace the failure to an endpoint assumption or a step estimate. A weak lower bound at these cases can still prove divergence. The exact \(k=4\) and native tests can supply additional compatible controls through a checked SP4-ACS handoff. [Parent replayed controls](../../continuation-notes/CLOSING_SIX_PRODUCTS_20261202.md) · [SP4-ACS register](../../02_six_product_paths/research-progress/REGISTER.md) · [Research traps](../../../../../AVOID.md)

## Initial routing

B packets require Astra/ultra for a conceptual choice. E packets use bounded Sol/ultra because their inputs and completion tests are fixed. Readiness and later packet revisions belong to the [sole register](../research-progress/REGISTER.md).

| ID | Type, scope and dependency | Deliverable and escalation |
| --- | --- | --- |
| B01 | Astra/ultra, choose and freeze the witness test on this one word and its inverse. Ready on activation. | Record the exact lower-bound claim, counterprediction and E01 freeze. If the witness loses slope, choose one new pattern or a different family invariant before execution resumes. |
| E01 | Sol/ultra, evaluate the single frozen counting witness on the cyclic windows, verify the defect import and normalization, and reconstruct the conditional recurrence for all integers. Depends on B01. | Give the literal word check, defect and slope with hypotheses, the full-graph inequality and low-power consistency. Return a failed premise to B01. |
| B02 | Astra/ultra, compare the linear and compression predictions on one signed row loop with exact word constraints. Start after the E01 return or a scoped impasse. | State which part of a stronger bound or compression survives the test and specify a symbolic E task with a quantified domain. If the row data admit amplification without an implementing word path, route to a genuinely word-level test. |
| E02 | Sol/ultra, implement a single specified stronger estimate or path pattern with a stated exponent domain and symbolic limits. Reserved until B02 fixes the mechanism. | Supply a uniform proof or a reversible parametric path with cost, or name the failed implication. An unresolved replacement mechanism goes back to B02. |
| E03 | Sol/ultra non-author replay of one prospective milestone per request, after the relevant return. | Reconstruct exact claims from frozen inputs and identify shared premises. Check arbitrary basings, the declared sign range, literal endpoints and small-power controls. Identify any step where a row test has been used as a word proof. Report discrepancies to the corresponding B task. |

Freeze requests and returns under `research-progress/handoffs/`. Keep derivations in `notes/`, conceptual decisions in `brainstorm/notes/` and non-author replay in `reviews/`, with disjoint outputs. Any separately authorized numerical graph goes through CERT with the exact graph, word and work caps, and evidence scope frozen. A bounded search supplies a capped statement until a theorem justifies transfer to the full graph.

The first significant milestone is a replayed uniform growing lower bound. Continue through useful dependencies for matching growth or verified compression. A branch component can close as established, replayed with a formal statement requested, refuted, reduced to one open statement after a second reader checks the impasse, or external with a named handoff. Record each integration in the register and draft history. Record precise Lean requests by handoff and return transferable results to ACP. A genuine interruption leaves a resumable handoff. [Series working rules](../../../README.md#how-sessions-work-in-this-series) · [Formalization intake](../../../../../formalization/FORMALIZATION_SETUP_WORKFLOW.md)

## Activated sequence beyond the opening horizon

Dated 2 December 2026. [Sole register and results](../research-progress/REGISTER.md). The selected B setting and the configured bounded E setting stay as above.

| IDs | Frozen route and test | Result owner |
| --- | --- | --- |
| E04 | Single-conjugation excursion, fixed bare inverse and literal first return. | [E04](../notes/E04_SEAM.md) |
| B03, E05–E07 | Implement both orders of each product on commutator carriers, synthesize signed Fibonacci translations, and replay every inverse. | [Issued packet](../research-progress/handoffs/B03_DIGITS_E03_E05_E06_20261202.md) |
| B04, E08–E10 | Check returning rows and word endpoints, classify exact carrier substitutions, test the subgroup graph and shifted-axis cost. | [Frame packet](../research-progress/handoffs/B04_ENDPOINTS_E07_E08_E09_20261202.md) |
| B05, E11–E12 | Retain the literal second word through two external left products. Isolate the distance to the original first word and have a second reader challenge that reduction with a formal parameter and its roots. | [Endpoint packet](../research-progress/handoffs/B05_EXIT_E10_E11_E12_20261202.md) |
| B06, E13–E15 | Bound paths with three returning-slot products, quantify moves in both slots in a logarithmic path, and test repeated doubling between restored tuples. | [Schedule packet](../research-progress/handoffs/B06_E13_E14_CHANGE_COUNTS_20261202.md) · [Refinement replay](../research-progress/handoffs/E15_FINAL_REPLAY_20261202.md) |
| B07, E16–E17 | Test the first four-change schedule with matched scalar errors on the two long blocks. Check based realizability confined to the actual starting subgroup. | [Four-change packet](../research-progress/handoffs/B07_E16_E17_FOUR_CHANGES_20261202.md) |
| B08 | Exterior word test. In the two padded blocks of B07, allow exterior basings at individual products. Solve the four coupled return equations for an unbounded signed domain or derive a quantitative inequality for the discrepancy between their two errors. A word solution of cost \(O(N)\) at \(k=N(N+2)\) refutes a linear lower bound on that domain. Failure of this schedule alone calls for a new itinerary or a lower bound uniform over schedules. | [Precise equations and endpoint masks](../notes/B07_FOUR_CHANGES.md) |

The B08 exterior test and B09 replacement are in [R08–R09](../research-progress/REGISTER.md#r08r09--testing-exterior-conjugators-on-the-first-padded-block). B10 takes as actual input the new pair \(a_1,b_1\) and asks for compatible \(b_2,a_2,b_3,a_3\) through the second large block and both final word equations. A solver must account for the error bounds and exact conjugacies over the same words. [Frozen source and test](../notes/B09_SIGNED_SEAM.md#first-unclosed-test)
