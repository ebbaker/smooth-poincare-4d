# Patterns to avoid and traps observed

1 December 2026, America/New_York. Started for Edward B. Baker III at his request by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured). The entries below were observed in that session, during the [review of sub-investigation 08/02](papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md) of the second series and the work that followed it, unless an entry names another source.

Read this before writing an overview or a plan, and again before a contest review. Each entry names a pattern, says where it was seen and says what to do instead. The entries are observations with their evidence. They do not override [AGENTS.md](AGENTS.md) or the workflows. A session that meets a new trap adds a dated entry with a link to its evidence, and an entry that turns out to be wrong is marked as such and kept.

## In the mathematics

1. **Analysing an object that only an existence theorem supplies.** Rounds R08 to R48 of SP4-QAF prove statements of the form "a filling follows if quantity \(Q\) of the solution satisfies a bound" for a solution produced by a relative h-principle and a later isotopy. No computation can read \(Q\), so forty-one rounds left the first unproved implication where it was. *Instead:* before a round, name the datum the test needs and say how it will be computed. If it cannot be computed without constructing the object, the round is a control. (Review, Section 3.1.)

2. **A step that also holds where the conclusion is false.** Every universal step of 08/02 holds on integral homology four-spheres with nontrivial fundamental group, where no filling exists. Such steps cannot add up to a proof. *Instead:* run each proposed universal step on two controls, the spin of the Poincaré homology sphere and a homology four-sphere with Higman's group, and name the later step that is expected to fail there. (Review, Section 3.2; manuscript of 08/02, Proposition 8.1.)

3. **Running the control on a construction instead of on its conclusion.** A step is said to fail on a control because the construction used for it fails there, while another construction gives the same kind of object. The first draft of the setup of investigation 11 said that convexity in the standard contact five-sphere uses simple connectivity, because the page construction does. The control spheres embed in the five-sphere by another route and become convex there. *Instead:* state the conclusion of the step without its proof, and ask whether that conclusion holds on the control by any means. ([Overview of 11](papers/investigations-2/11_contact_convexity_and_open_books/research-overview/OVERVIEW.md), statement S9.)

4. **A mechanism that only finite covers or flat connections can see.** The second control has no finite quotient and no nontrivial finite-dimensional representation, so an argument through finite covers, flat bundles with compact group or character varieties runs on it unchanged. What separates a homotopy sphere from it is that loops bound disks. (Brainstorm note of 08/02, constraint C2.)

5. **Counting a reformulation as progress.** "Some twice-punctured solution has a fillable cut", "some almost complex structure has no compact cycle", and "some convex embedding has a three-sphere as dividing set" are each equivalent to the conjecture. [AGENTS.md](AGENTS.md) already says this. The trap is that a reformulation with new vocabulary feels like a step. *Instead:* state the first unproved implication in the new language and ask whether its standing changed on an input not known to be standard.

6. **Moving the unknown to a smaller set.** The unmeasured quantity of 08/02 went from a sphere to a disk, to a box in the disk, to cells of a grid, to faces of the cells. The quantifier at the end of each chain, "for some member", did not change. Localization is progress only if the local quantity can be measured or bounded.

7. **Prescribing one number when rigidity concerns all of them.** The signed flux that R09 learned to prescribe is the action of one invariant measure of the cut, the volume. Recognition needs positivity for every invariant measure. Any quantity a soft construction can prescribe is of the first kind. (Manuscript of 08/02, Corollary 8.4.)

8. **A threshold that belongs to the method.** The pinching constant \(1/10\) and the exact Hopf profile of the filling tests are not thresholds of the problem: a cut of contact type already forces the standard sphere, by results that were already in the parent investigation and its review. *Instead:* before refining a quantitative sufficient test, look for the qualitative hypothesis it implies and check which existing theorem applies to it. (Manuscript of 08/02, Theorem 8.3.)

9. **Expecting a flexible construction to reach a rigid endpoint.** The h-principle reaches open manifolds and overtwisted ends. Tight to tight exists exactly on the standard sphere, and the mixed cases are impossible. A route that uses only open-manifold flexibility ends where it started. (Note of 08/02, Section 8.)

10. **Deleting a point to gain freedom, for an object that extends across it.** A closed two-form taming the standard complex structure on a punctured ball has positive action on every complex line through the puncture. So no closed taming form exists on the complement of a smooth point of a compact holomorphic curve, and a second puncture placed on an obstruction curve gives nothing. (Manuscript of 08/02, Theorem 8.11 and Corollary 8.13; working, unreplayed.)

11. **Recognition without control of one sphere.** A diffeomorphism of the puncture with \(\mathbb R^4\) that is not controlled at infinity, or a product structure whose level spheres are not known to bound balls, stops one conjecture short. The gap is the four-dimensional Schoenflies problem. Keep the end literally, and state which sphere bounds which ball.

12. **A structure that exists on every four-manifold.** Decompositions into two Stein pieces with matching contact structures exist on every closed oriented four-manifold (Akbulut and Matveyev; Baykur; read at abstract level). The same holds for folded symplectic forms, broken Lefschetz fibrations and trisections (from memory, not read in that session). Such a structure carries no information by itself, and an argument that starts from it must say where simple connectivity enters afterwards.

13. **A stable statement.** Every homotopy four-sphere becomes standard after connected sum with copies of \(S^2\times S^2\) (Wall; from memory). Statements "after stabilization", for handle decompositions, open books or presentations, are therefore expected to hold and are not progress until something is cancelled.

14. **A named specimen whose status is already conditional.** The native sphere of 08 is standard if a reported Andrews–Curtis equivalence holds. A complete construction on it would re-prove a conditional known fact, and a failure to find one would say nothing. *Instead:* obtain the status from the certificates branch before investing in a named input. ([Review of 07](papers/investigations-2/07_counterexample_tests/reviews/claude/REVIEW_07_COUNTEREXAMPLE_TESTS_20261128.md), Section 3.4; review of 08/02, Section 3.4.)

15. **Averaging outside its range.** Averaging over a symmetry keeps a convex condition and an invariant quantity. It was valid for the puncture theorem because the taming inequality is convex and the circle is invariant. It does not keep a pairing with an object that is not invariant, and it does not turn a statement about the average into one about the original form.

16. **A procedure with cost bounded in the size of the presentation.** Balanced presentations of the trivial group can need enormous trivializations (Bridson; a pointer in the bibliography that was not opened in that session). A handle-by-handle or cell-by-cell construction with estimates uniform in the size of the input should be expected to fail, and a certificate for a named sphere may need features much finer than the atlas that states the problem. (Brainstorm note of 08/02, constraint C4.)

## In the evidence

17. **A replay that shares the frame.** The packets and their replays in 08/02 came from one pipeline. The replays sampled were careful and caught slips. None questioned the frame, because the frame was their input. *Instead:* at intervals, have a reader from outside the pipeline assess the route and not the steps.

18. **No rule under which a line closes.** Each round of 08/02 released a new unmeasured quantity, and the register had no rule that would end the line. *Instead:* write the closing condition into the plan when a line opens. At each contest review ask whether the round changed the standing of the first unproved implication on an input not known to be standard, and record it as a control if it did not.

19. **A verification paragraph that was not rebuilt from the committed sources.** The register reported that all citations resolved while the canonical bibliography lacked an entry the manuscript cited. *Instead:* build from a clean copy of the committed files and record where the build ran.

20. **An import taken from a secondary citation or from memory.** In the session of 1 December several theorems were used as quoted by other papers, or from memory. This is recorded in the source receipt, entry by entry. It is a debt: read the primary source before any formal use, and do not let "the receipt says so" stand in for the reading.

21. **Numbers quoted from memory.** Statement numbers, page counts, error counts and journal data drift. In that session the baseline of the hygiene check was remembered as coming from one folder, while the tool's output also listed two chat records of another branch. Journal data taken from memory are marked as such in the source receipt. Take numbers from the artifact, at the time of writing.

22. **A check described as more than a test.** A script that runs a construction on random examples tests the construction on those examples. A script that verifies an identity used in a proof does not test the theorem. Say which in the text next to the result.

23. **A summary that gives every conditional result equal weight.** A reader of the abstract of 08/02 cannot tell that the last unconditional step is the existence theorem with two punctures. State first what is unconditional.

## In the repository and the tools

24. **Writing in a register one does not lead.** A register has one writer. A reviewing session that wants to change a branch's direction writes a review and a handoff, and opens a new sub-investigation for a new route. The session of 1 December first appended to the overview, plan and register of 08/02 and then removed those sections at the author's suggestion.

25. **Names the tools reject or ignore.** The hygiene check fails if a root entry is named `avoid` or `result-summaries`, which is why this file is `AVOID.md` with its extension. On a file system that ignores case, a root entry `AVOID` without the extension would also be rejected. It requires exactly one file matching `*REGISTER*.md` in each `research-progress/` folder, so a second progress file needs another name. Git ignores `*.log` and everything under `output/`, so run outputs that should be tracked are saved as `.txt`.

26. **Retyping a file through the conversation.** Text copied by hand from tool output can be truncated or altered. *Instead:* stage the file, edit it with exact string operations, and write it back with the modification time recorded at staging as a guard. Where a transfer must pass through the conversation, as for the chat-history reader, check a hash at the other end.

27. **Assuming the shell on the computer can do what the cloud workspace can.** It cannot delete files without approval, and it lacks the bibliography style the manuscripts use. Plan moves as renames, build in the cloud workspace from copies, compare hashes afterwards, and say in the record where a build ran. Run the repository's Python with `-B` so that no cache folders appear.

28. **Working state kept only in the conversation.** Long sessions are compacted and cloud environments restart. Keep a running notes file with decisions, hashes and the next step, and re-read the files themselves after a break.

29. **Editing while another session works in the same clone.** Several leads work in this repository at once and the author commits. Re-read a shared file immediately before changing it, change only one's own branch and the shared indexes one must, and never commit.

30. **Capturing the chat before the last change.** The record of a session is refreshed as the last repository action of a turn. A capture made earlier misses what followed. The reader in the browser has to be installed again after each navigation and must answer with the expected hash before a read is trusted, and a record is never edited by hand. ([Chat history](tools/CHAT_HISTORY.md).)
