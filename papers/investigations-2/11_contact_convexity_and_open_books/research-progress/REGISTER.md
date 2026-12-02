# SP4-CVX · Sole progress register

**Current status, 2 December 2026. Closed at K2.** K1 was revised and replayed. Signed contact data constrain individual moves. The native fixed-belt test rules out cancellation of the original pairs in the indicated class. No general reducing sequence has been obtained. K3 was not opened. [Closing handoff and conditional resumption](../continuation-notes/CLOSING_20261202.md)

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. This register tracks task family **SP4-CVX** only. Setup baseline `71ed31c1`. [Overview](../research-overview/OVERVIEW.md) · [Plan and task specifications](../research-plan/PLAN.md) · [Activation prompt](../continuation-notes/CONTINUATION.md)

**Historical status after R01.** Round R01 ran on 1 December 2026. The author asked the setup session for initial research and a draft manuscript, and that session acted as lead for the round. The choice of a lead for later rounds is the author's, and from then on that lead is the sole writer. The round is a control: it wrote out the setup statements, read the main sources at summary level, and found no evidence that the frame adds to smooth topology. One statement of the literature is flagged for a primary reading.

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

## Queue at the end of R01 (historical)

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

## Question carried from R01

1. If CVX-K2 retires the universal use of the frame, is a certificate format for named spheres still wanted for 05?

On 2 December the author delegated this judgment. The offer to 05 is recorded in E07.

## Recording a round

For each executed round: dated identifier; owners and the model and effort actually used; the exact claim and inputs with versions; both predictions, written before the result; evidence links; the scope that survives; the decision (retain, revise, replace, retire) and what would reverse it; the result of the two rules (bearing; both negative controls); the next task. Failed attempts stay visible.

## Milestones

The setup statements replayed with their imports read; the neighbors of the round sphere listed; a checked sequence for one named sphere; the frame retired with reasons. Each is reported when it occurs and entered in [`DRAFT_HISTORY.md`](../DRAFT_HISTORY.md).

### R02 · 2 December 2026 · E08 primary reading (opened before the test)

Edward B. Baker III activated the family. The selected Codex lead is retained. Exact lead model and effort will be reported only if exposed. A separate gpt-6.2-sol/ultra reader owns the bounded primary-text check. Inputs are R01 at repository HEAD 273b3271 and Breen–Christian, arXiv:2410.04564, comparing the posted versions. **Heuristic, proposer:** the printed range includes a four-dimensional page and a proof may give a stronger ball criterion. **Heuristic, challenger:** an additional hypothesis, or an unjustified identification of two handle presentations, intervenes before a ball follows. Test the statement, proof and smooth consequence separately. Notify Baker first if the text includes the input. Decisions on other contests follow this test.

**E08 initial verdict (lead, reported immediately).** V2 includes the test pair. Section 5.1 asserts simultaneous descent of a common handle decomposition immediately after its single-handle Claim. Its local calculation starts after the lower stage and attaching map upstairs have been fixed. No descent for both prescribed pages has been verified. The reader is checking this separately. Withhold the reverse direction and both dependent corollaries on this input. The same hypothesis fails for each nontrivial-group control since disk stabilization preserves its fundamental group.

**Decision on R02 (project assessment, replayed at the stated scope).** The [independent primary return](../notes/E08_PRIMARY_READING_20261202.md) agrees with the lead. Condition (1) is satisfied, by a smooth six-ball argument and homotopy of oriented nondegenerate forms. Condition (2) permits existential choices of Weinstein decompositions and names the local moves of Theorem 1.1. It supplies no independent change-of-presentation theorem. A zero-handle-only decomposition cannot descend verbatim to a non-ball Mazur page. No counterexample to the existential theorem was obtained. Gabai v2, Conj. 13.4(ii), is the precise conditional consequence. Direction (1) to (2) and dependent applications to an arbitrary presentation are withheld. No five-ball or stable Andrews–Curtis proof. The separate critical-lower-stage example in E08 is working only. Reopen on a proof comparing both prescribed pages under allowable changes upstairs. Baker was notified before B01. Bearing and both controls as above.

### R03 · 2 December 2026 · B01, before the new tests

**Heuristic, proposer:** S0, S2, S3, the qualified S5 and S6 survive on their stated markings, S7 gives stable comparison, and an appropriately subdivided smooth isotopy gives a finite, signed bypass witness. **Heuristic, challenger:** the parametric statement needs product boundaries, S6 needs appropriate fillings, and a rigid common stabilization need not allow cancellation. Test all on the fixed presentation, distinguish a bare abstract sphere from an ambient isotopy, and run S9 separately on each control. B01 freezes E01, E02, E03 (non-author, after both readings), and E04 (parallel with readings). No new imports until primary passages and hypotheses are recorded. Reverser: a marked product or a missing hypothesis with a counterexample to the proposed use.

**B01 provisional decision (working).** The primary readings distinguish stable equivalence of strongly Weinstein books from a common all-positive successor. The former follows for the identity models. The latter requires a new result. [A product on an already standard input](../notes/B01_BALL_SIDE_PRODUCT_20261202.md) avoids applying the parametric theorem to intersecting slices. This establishes the conditional recognition criterion subject to non-author replay. The board now has a K1 result, revised, sufficient to begin the fixed K2 tests while E03 completes its review. Reversal would require a source giving the stronger common page or a counterexample to the corrected product argument.

**R03 disposition, project theorems replayed.** [E01](../notes/E01_CONVEXITY_20261202.md), [E02](../notes/E02_PAGES_AND_FILLINGS_20261202.md) and [E03](../reviews/E03_FOUNDATIONS_20261202.md) close the revised K1. S0 concerns unmarked thickenings. S2 follows on the compact rounded six-ball from flexible uniqueness and boundary contact isotopy. S3 has the claimed dividing set and exact page models. S5 and the ball-side product give the unmarked existential bypass equivalence. S6 recognizes from a dividing three-sphere and exact fillings on the two correctly oriented sides. S7 is strong *stable equivalence*, including destabilizations, and supplies no common positive factorization in this reading. Baykur's S8 uses the Stein orientation on one piece and the reversed orientation on the other. S9 explicitly realizes the spin and the chosen Higman presentation boundary. The [formal statement](handoffs/TO_FORMALIZATION_CONDITIONAL_RECOGNITION_20261202.md) is requested. No Lean establishment.

| Proposed universal use | Spin of the Poincaré sphere | Chosen Higman homology sphere | Bearing on the first unproved implication |
| --- | --- | --- | --- |
| Framings, Stein word thickening, product-contactization and local page halves | Available on a balanced spine of the punctured homology three-sphere, whose disk product bounds the spin | Available on the balanced acyclic presentation complex | Produces the object on all three inputs |
| Unmarked standard contact boundary of the *identity book* and stable equivalence to the ball book there | Its identity-book ambient group is binary icosahedral | Its identity-book ambient group is Higman's group | Fails on the controls by van Kampen, but gives only stabilized information on the simply connected input |
| Ambient convexity in the standard sphere and a signed Stein decomposition | Holds; apply S9 and S8 | Holds; apply S9 and S8 | No recognition test |
| Finite bypass decomposition of a supplied embedded product; contact data at a single realizable move | Local/product theorem applies wherever its hypotheses hold | Same | Does not construct a ball-side product or reducing chain on the unknown |
| Realized sequence to a round endpoint or exact recognition at an S³ dividing set | Impossible on this smooth input by fundamental group | Impossible on this smooth input by fundamental group | Discriminates, but existence is equivalent to the recognition still needed |
| Common stabilized handle descent, E08 | Comparison with the standard six-ball fails already at π₁ | Same failure | The stabilized ball hypothesis does hold in the simply connected case; its asserted descent is the missing step in the source |
| Fixed-belt counting and tight-side disk tests | The rules apply for supplied data; the round reference rows are tests on the round model only | Same | A local exclusion can reject a candidate without constructing a successful move |

### R04 · 2 December 2026 · B02, before the bounded neighbor and Mazur tests

**Heuristic, proposer:** regular Lagrangian disks and their joint Legendrian placement restrict a round bypass; a concrete edge or short Mazur sequence might supply a cancellation unavailable smoothly. **Heuristic, challenger:** restrictions are real but concern admissibility of a move on an already specified embedding. The Mazur calibration is already covered by one-generator smooth cancellation. Discriminator on the original signed minus input: exhibit an ambient bypass with endpoint simplification, preserving the required markings for any marked claim, or a new constraint that forces such a step. A restriction on hypothetical round neighbors or a sequence on an already standard input earns no existence credit. Separate underlying smooth type, contact data and which disk is in each region. B02 freezes E05 and E06 in the next handoff. K3 held. Both controls admit local tests; neither can reach the round smooth type.

**R04 intermediate outcomes.** E04 produced the three [coded front diagrams](../notes/E04_WORD_FRONTS_20261202.svg) and checked the four inputs, including the recovered primary Figure 26 ([counts and framings](../notes/E04_NAMED_FRONTS_20261202.md)). E05 decided the three specified allowed disk pairs, their opposite placements and the singly stabilized-unknot exclusions ([list](../notes/E05_ROUND_NEIGHBORS_20261202.md), [non-author sign replay](../reviews/E05_SIGN_REPLAY_20261202.md)). All three allowed pairs yield the same round germ. Both below/above orders have a single transverse boundary intersection; only the below order supplies the indicated trivial layer on that side. In the other order the *same marked data* would also supply a trivial anti-bypass on the opposite side, forcing overtwistedness of the union. Tightness therefore does impose restrictions that smooth cancellation alone misses. These facts revise both opening predictions at their tested scope. For the native input the [fixed-belt test](../notes/B02_FIXED_BELTS_20261202.md) gives a concrete obstruction to geometric cancellation of either original pair by the local page moves with those markings fixed. A general bypass need not preserve that presentation.

**Native exclusion, project theorem (replayed).** The [independent coordinate replay](../reviews/E04_FIXED_BELTS_REPLAY_20261202.md) checks every passage through the original one-handle generator sections and distinguishes them from the cap belts of the two-handles. The four geometric minima (2,5) and (5,2) are attained. This rules out the first original cancellation under the precise fixed-class and fixed-basis hypothesis. The same check on the two [AK word diagrams](../brainstorm/notes/B04_DISCRIMINATING_POWER_20261202.md) gives (3,3), (2,3) for AK(2) and (3,3), (3,4) for AK(3). The general counting principle applies to both nontrivial-group controls in their own presentations. No new smooth recognition follows from this negative result.

**E06, returned at its specified stopping test.** The [dated move record](../notes/E06_MAZUR_MOVIE_20261202.md) is the lead integration of the supported prefix. The [non-author reconstruction](../reviews/E06_MAZUR_REPLAY_20261202.md) verifies the Figure 26 input, the local crossing replacement at B₂/C₂, its realization inside the original contactization, and the smooth reduction from three geometric belt passages to one. The contact interpretation must retain the cusps introduced by Figure 19 and preserve the labelled outside tangle. A bare smooth Reidemeister II move cannot certify that step. Section 5.2.1 gives the named Mazur argument independently of Theorem 1.8. The finite round test is on a previously standard smooth double. The local move prescription is equally available in any compatible chart on a negative control; a full round endpoint on either control is excluded by its group.

The non-author compared the final return with the primary figures and confirmed the labelled first replacement, the interior side, and the smooth-only belt reduction. The relative Legendrian clearing is missing. No terminal contact sequence certificate is issued.

**B04 decision (research heuristic) and end state.** Retire universal use at K2. The [decision and AK comparison](../brainstorm/notes/B04_DISCRIMINATING_POWER_20261202.md) record why neither opening prediction survives unchanged. The contact restrictions have content, while the required smooth existence implication on the original unrecognized input is still open. Both named negative controls pass ambient convexity and the general signed Stein splitting. Their nontrivial groups prevent a round terminal sphere. The revised foundations are replayed, discriminating power is retired at its universal scope, and cancellation K3/B03 was never opened. Reopen under the conditions in the [closing note](../continuation-notes/CLOSING_20261202.md).

**E07 (completed).** Handoffs are ready for [05](handoffs/TO_CERT_BYPASS_WITNESSES_20261202.md), [04](handoffs/TO_ENT_EMBEDDED_PRODUCT_20261202.md), [Master-2](handoffs/TO_MASTER2_CONTACT_RECOGNITION_20261202.md), [10 and 08/01](handoffs/TO_TAM_NSV_FIXED_NATIVE_BELTS_20261202.md) and [formalization](handoffs/TO_FORMALIZATION_CONDITIONAL_RECOGNITION_20261202.md). These are receiver-facing repository returns. The native status and the shared import ledger are owned by 05. No new task or formal edition is activated.
