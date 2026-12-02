# SP4-CVX · Sole progress register

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. This register tracks task family **SP4-CVX** only. Setup baseline `71ed31c1`. [Overview](../research-overview/OVERVIEW.md) · [Plan and task specifications](../research-plan/PLAN.md) · [Activation prompt](../continuation-notes/CONTINUATION.md)

**Status.** Round R01 ran on 1 December 2026. The author asked the setup session for initial research and a draft manuscript, and that session acted as lead for the round. The choice of a lead for later rounds is the author's, and from then on that lead is the sole writer. The round is a control: it wrote out the setup statements, read the main sources at summary level, and found no evidence that the frame adds to smooth topology. One statement of the literature is flagged for a primary reading.

## Evidence brought to the opening

| Input | Scope and first missing implication |
| --- | --- |
| Setup statements S0 to S9 of the [overview](../research-overview/OVERVIEW.md) | S0, S2, S3, S6 and S9 are project statements, working, with proofs only sketched; S1, S4, S7 and S8 are imports read at abstract level or cited from memory; S5 combines a replayed statement of 04 with S4. Missing: the readings, then a replay |
| Embedding lemma of [investigation 04](../../04_entropy_of_embeddings/reviews/E07_EMBEDDING_REPLAY.md) | Project statement, replayed there: a homotopy four-sphere embeds in five-space and is standard exactly when the region it bounds is a ball |
| [Brainstorm note of 08/02](../../08_last_circle_proof/02_quaternionic_annular_fillings/brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_QAF_REVIEW_20261201.md), Section 5 | The proposal and its negative control. Heuristic |
| [Source receipt](../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md), Section 5 | What was read of each source, and how |

## Seeded contests

The predictions are those of the setup session. The lead confirms or replaces them in CVX-B01 and CVX-B02 before any test.

| Contest | Proposer | Strongest challenge | First test | Outcomes and setup prediction |
| --- | --- | --- | --- | --- |
| CVX-K1 · foundations | S0 and S2 to S7 hold as used: a presentation sphere is a convex hypersurface of the standard contact five-sphere with halves \(W_P\), standard exactly when bypasses lead to the round sphere | The subcritical uniqueness may not give the boundary statement; the one-parameter theorem is for families of disjoint hypersurfaces; the argument for S0 is a sketch | CVX-E01, CVX-E02, CVX-E03 | All hold; one fails and the statement is revised; the frame closes. Prediction: S0, S2, S3 and S6 hold; the use of the one-parameter theorem needs an added argument |
| CVX-K2 · discriminating power | The neighbors of the round sphere are a restricted list given by Lagrangian disk fillings; the Mazur double has a short explicit sequence | Convexity is generic, so neighbors are unrestricted in any useful sense; the sequence only translates Kirby calculus | CVX-B02, CVX-E04, CVX-E05, CVX-E06 | Continue to the Akbulut–Kirby spheres; or retire the universal use. Prediction: the challenger is right about neighbors; the sequence exists; the question of the Akbulut–Kirby spheres is the informative one |
| CVX-K3 · cancellation (joint with K3 of the decision program) | Equal products of Dehn twists in a common stabilized page force matching systems of Lagrangian spheres | A symplectic Hurwitz problem at least as hard as the smooth one | CVX-B03 | An exact statement in one page; an impasse note. Not expected to close |

One statement of the setup session's first draft was wrong and is kept on record. The draft said that the first step of the frame fails on a homology sphere with nontrivial fundamental group. Only the page construction fails there: by S9 the control spheres are convex hypersurfaces of the standard contact five-sphere as well. The overview states what the step that uses simple connectivity is and is not worth.

## Rounds

### R01 · 1 December 2026 · readings, setup statements and first test

- **Owner and settings.** Claude (Anthropic), `claude-fable-5-2`, reasoning effort max as configured, Cowork session, no helpers. Lead for this round at the author's request.
- **Claims and inputs.** CVX-K1 (foundations) and a first look at CVX-K2 (discriminating power), on the setup files as left by the setup. Sources read through a web reader's summaries of the arXiv files; none read in full.
- **Predictions before the result.** Setup: S0, S2, S3 and S6 hold; the use of the one-parameter theorem needs an added argument; for CVX-K2 the challenger is right about neighbors.
- **Result for CVX-K1.** S0, S3, S6 and S9 proved; S2 proved on the flexible uniqueness theorem as summarized ([manuscript](../manuscript/presentation_spheres_as_convex_hypersurfaces.tex), Propositions 1.1, 2.1, 2.2, 2.4, 3.1). The one-parameter theorem is stated for a contact structure on a product, as predicted; the cutting of an isotopy into products was not done. S7 is Theorem 1.1.8 of Breen, Honda and Huang for strongly Weinstein open books; whether \(\mathrm{OB}(W_P,\mathrm{id})\) qualifies was not checked.
- **Result for CVX-K2, partial.** Two reductions to known smooth statements. The hypersurface content of S7 is Wall's stable theorem (manuscript, Proposition 3.2). The bypass moves of Breen and Christian between neighborhoods of Weinstein hypersurfaces keep the words of the presentation and the handlebody \(H_P\); with Weinstein homotopies they are stable Andrews–Curtis moves. General bypasses were not examined.
- **Flag.** As summarized, Theorem 1.8 and Corollary 1.3 of Breen and Christian (arXiv:2410.04564) are stated for dimension \(2n\ge4\). For \(W_P\) and the four-ball their hypothesis always holds, and their conclusion would give \(H_P\cong B^5\) for every balanced presentation of the trivial group. That is an open problem. Nothing is imported from the two statements in dimension four, and the round does not claim they are wrong: the summary may have lost a hypothesis.
- **Flag, second reading the same day.** The reader was pointed at version 2 of the file, dated 18 March 2026. As reported, Theorem 1.8 is still stated for dimension \(2n\ge4\) with no further hypothesis, and its second condition names the clasping and stabilizing moves of Theorem 1.1. Remark 3.4(4) says that in dimension four the hypersurfaces before and after a stabilization move are in general not diffeomorphic. The flag stands, still at the level of a summary; CVX-E08 is unchanged.
- **Evidence.** [Manuscript](../manuscript/presentation_spheres_as_convex_hypersurfaces.tex) · [record of the round](../notes/claude/FIRST_ROUND_READINGS_AND_STATEMENTS_20261201.md) · [source receipt](../../../../references/claude/SOURCE_NOTES_TAM_CVX_FIRST_ROUND_20261201.md). Status: working; imports at summary level.
- **Decision.** Retain CVX-K1 with the product condition as its open point. For CVX-K2 the evidence is on the challenger's side; the decision is left to the next lead after CVX-E08. CVX-K3 stays unopened.
- **Bearing.** The standing of the first unproved implication, cancellation of the stabilizing handles, did not change. A control.
- **Negative controls.** S2, and with it S7, fail on the controls. By S9 convexity in the standard sphere and the existence of Weinstein halves run on them.
- **Next.** CVX-E08, then CVX-B02.

## Queue

All readiness presupposes activation by the author. Specifications, scopes and escalation are in the [plan](../research-plan/PLAN.md#tasks).

| ID | State | Assignment |
| --- | --- | --- |
| CVX-B01 | Ready, first decision | Freeze S0 and S2 to S7 as claims with predictions, and S9 as the statement about the controls; issue E01, E02, E03; decide on E04 |
| CVX-E01 | Statements read at summary level in R01; the full reading stands | Reading: convex hypersurface theory, the one-parameter theorem, bypass data in dimension five |
| CVX-E02 | Statements of the first two read at summary level in R01; the full reading stands | Reading: Giroux correspondence, subcritical structures, Stein handlebodies, Stein decompositions |
| CVX-E03 | Ready: the proofs are written in the manuscript of R01 | Independent reading of S0, S2, S3, S5, S6 and S9 by a reader who did not write them |
| CVX-E04 | Ready after B01 | Legendrian diagrams of Stein thickenings for four named inputs |
| CVX-B02 | Reserved for E01 | Certificate format and the test of CVX-K2 |
| CVX-E05 | Reserved for B02 | Lagrangian disk fillings and the neighbors of the round sphere |
| CVX-E06 | Reserved for B02 and E04 | One explicit sequence for the Mazur double |
| CVX-B03 | Reserved for the returns of CVX-K1 and CVX-K2 | CVX-K3 in one explicit page |
| CVX-E07 | Reserved for E03 | Handoffs to 05, 04 and the second master |
| CVX-B04 | Reserved for the returns of CVX-K1 and CVX-K2 | Contest review, and closing or resuming |
| CVX-E08 | Ready, first | Primary reading of Breen and Christian, Theorem 1.8 and Corollary 1.3, in dimension four: the exact hypotheses, what changes of handle decomposition the second condition allows, and where the proof matches handle structures |

## Questions for the author

1. If CVX-K2 retires the universal use of the frame, is a certificate format for named spheres still wanted for 05?

Work continues on what does not depend on the answer.

## Recording a round

For each executed round: dated identifier; owners and the model and effort actually used; the exact claim and inputs with versions; both predictions, written before the result; evidence links; the scope that survives; the decision (retain, revise, replace, retire) and what would reverse it; the result of the two rules (bearing; both negative controls); the next task. Failed attempts stay visible.

## Milestones

The setup statements replayed with their imports read; the neighbors of the round sphere listed; a checked sequence for one named sphere; the frame retired with reasons. Each is reported when it occurs and entered in [`DRAFT_HISTORY.md`](../DRAFT_HISTORY.md).
