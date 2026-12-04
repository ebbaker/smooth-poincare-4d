# Repository tools on this branch · SP4-CEN

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, at repository baseline `03d016df`. Uncommitted. A setup note. Nothing in it was run, and it activates nothing.

**Why this note exists.** On 4 December 2026 the author asked that the tools built in the other parts of the repository be used in the third series, because they give the best chance of a result that is not already in the literature. The [third master](../../../../../master-3/README.md) leads the work in one sequence. Section 5 of its [overview](../../../../../master-3/research-overview/OVERVIEW.md) has the matrix of tools and cases, and Stage B of its [plan](../../../../../master-3/research-plan/PLAN.md) has the tasks. This note says what that means for the family `SP4-CEN`, task by task.

**Evidence level of the tools.** The first addendum of the [program review of 3 December](../../../../../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) found that every change in the status of an input of the earlier series came from topology, and that those changes share one form: surgery on a circle in an intermediate manifold whose structure is known. The two-stage equivariant surgery of the tube investigation is the tool behind the prism results (Repo, working proof with replays). The energy and pole tools have not recognized an input. The certificate practice and the formal edition check statements and do not find them.

## Rules for the lead of this branch

1. In CEN-B01 the lead records, for each E task, the tool it uses, or one sentence saying why none applies.
2. A tool is run first on a case whose answer is known, the calibration named below, and its prediction is written in the register before the run.
3. A tool is used under its owner's rules. Its result returns to the owner by handoff, and this branch does not write in the owner's register.
4. A use counts only if it changes the status of a case, or shows with a recorded reason that the tool cannot act at this scope. Rewriting a case in the language of a tool is not a result (entry 5 of the [list of traps](../../../../../../AVOID.md)).

## Tools with a definite use

| Tool, and where it lives | What it needs from this branch | Task that uses it | Calibration | What would count as a result |
| --- | --- | --- | --- | --- |
| **Paths of moves as certificates.** [Standard sphere recognition](../../../../../investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/README.md) of the second series, which records the preprint on the four-pentachoron sphere | A triangulation and a path of moves | CEN-E03, CEN-E05 | The four-pentachoron sphere, whose path is published | A certificate format that a second reader can check without the search software |
| **Certificates and the formal edition.** [Certificates](../../../../../investigations-2/05_certificates/README.md), [E03](../../../../../investigations-2/05_certificates/notes/E03_MARKED_SWEEP.md), [formal edition](../../../../../../formalization/investigations-2/README.md) | The certificate of the pilot | CEN-E05 | The same sphere | A finite statement about a path of moves that the formal edition accepts as a request |
| **Slide enumeration, Andrews–Curtis moves and handle presentations.** [Collar deformation and surgery](../../../../../investigations-1/05_collar_deformation_and_surgery/README.md), [Andrews–Curtis and handle presentations](../../../../../investigations-2/14_andrews_curtis_and_handle_presentations/README.md), [geometric handle moves](../../../../../investigations-2/15_geometric_handle_moves/README.md), [formal handle descent](../../../../../../formalization/investigations-2/17_relative_handle_descent/README.md) | A handle decomposition read from the triangulation, and its presentation of the trivial group | CEN-B02 and CEN-E04, as one of the admissible tests | A standard sphere at the same number of pentachora | A trivialization within the standing bounds of those branches, with the word identities that lift to moves; or the record that none was found at that bound |
| **The case format and the tools of branch 02.** Theorem 3.3 of the third master's [manuscript](../../../../../master-3/manuscript/README.md); the [tool note of branch 02](../../../../02_fibred_two_knot_spheres/brainstorm/notes/claude/REPOSITORY_TOOLS_20261204.md) | An embedded two-sphere in an unresolved census sphere, found by the branch's own search | CEN-B02, CEN-E04 | A sphere in a standard triangulation whose host has infinite cyclic group | The host of an unresolved case with its group and weight class. If the host carries a circle action or a fibration, the surgery tools apply to it |
| **Recognition from a height.** [Hypersurface immersions](../../../../../investigations-1/04_hypersurface_immersions/README.md) of the first series | A height function with its attaching tubes, framings and upper closing, read from the triangulation | CEN-E04, as one of the admissible tests | The four-pentachoron sphere | Recognition from the height, or the first datum the height does not supply |
| **The invariants filter.** [Invariants and candidate spheres](../../../../../investigations-2/06_invariants_and_candidates/README.md) | A case recorded as resisting | Only after CEN-E04 | The filter's own controls | Which invariants a theorem excludes on that case |
| **Controls.** Entry 2 of the [list of traps](../../../../../../AVOID.md) | Any structural test proposed in CEN-B02 | CEN-B02 | A triangulated homology sphere that is not simply connected, at a comparable number of pentachora | A test that separates the control for a stated reason |

## Not assessed at setup

[Entropy of embeddings](../../../../../investigations-2/04_entropy_of_embeddings/README.md) needs an embedding in \(\mathbb R^5\). The lead decides in CEN-B01 whether a triangulated sphere of six pentachora supplies one of computable entropy.

## Do not apply

The energy and pole tools need a conformal class with explicit data. A census sphere has none until a structure is found on it.

Links were checked when this note was written. The descriptions of the tools are at the level of their READMEs and of the program review; the setup session did not reread their manuscripts.
