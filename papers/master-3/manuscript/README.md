# Manuscript — Third master

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`; the session's files are uncommitted.

| File | Role |
| --- | --- |
| [homotopy_four_spheres_by_cases.tex](homotopy_four_spheres_by_cases.tex) | *Homotopy four-spheres by cases: hosts, slopes and circle actions.* Working draft of 4 December 2026: 22 pages, 28 references, 1678 source lines. |

**Status.** A first draft, written in one session for the author by Claude. Each result proved in it is a *working project theorem*: it has a written proof, no second reader has replayed it, and nothing is formalized. Statements from the literature are marked as *imports* where they are used, at the reading levels of the [source receipt](../../../references/claude/SOURCE_NOTES_MASTER_3_20261204.md). The machine checks are supporting evidence. The draft settles no case of unknown status and does not prove the conjecture. Its Section 1.4 lists every result with its label and the earlier statements it is close to.

## Contents

| Section | Content | Label |
| --- | --- | --- |
| 2 | Formats, levels, and the three ways a classification can end: finite split, bound, descent | Formal |
| 3 | Framings and spin structures; cases; the correspondence between cases and two-spheres in homotopy four-spheres; mapping tori and fibred two-knots | Working. Restates Hillman's framework. Gluck's theorem is an import |
| 4 | Change of host: rotation, the three fillings, the spin filling theorem, the Gluck twist as a torus surgery | Working. Rotation, the three fillings and the corollary are known (Baykur and Sunukjian; Montesinos; Iwase). The spin filling theorem was not located in the sources read |
| 5 | Circle actions: equivariant surgery on an orbit, recognition, hosts over the Dehn fillings of the orbit orbifold, dihedral and cyclic terminals, a second action | Working, on the imported classification of circle actions. The mechanism is that of the repository's E76 and of Jabłonowski's preprint |
| 6 | Spherical cases: fixed points of quaternion pairs, the weight criterion, fixed type is standard, the classification table, the prism family, what a dihedral or cyclic filling means | Working, on Hillman's list of groups and the classification of free linear actions. Machine check at small parameters |
| 7 | Spherical hosts are conformally flat with positive scalar curvature; every spherical case has a positive Yamabe class; no conformally flat metric extends the host metric; two problems for the tools of the first and second masters | Working, on Gromov and Lawson and on Kuiper |
| 8 | Status of the free families, reduction and descent, problems, limits | Status at the level of each source |
| Appendix A | The supporting enumeration | Machine check |

## Statements corrected while the draft was written

The launch prompt asked that a statement that fails be recorded with the failed step, and not repaired silently. Ten items are recorded in the [register](../research-progress/REGISTER.md), in its section on statements that failed or were tightened. Two of them change mathematics that a reader of the design note would rely on. The fixed-type theorem needs the twisting element to have finite order. The exchange of admissible slopes under the second circle action holds only for slopes with odd longitude coefficient.

## Build

The manuscript is registered in the build tool as `master-3`, at the author's instruction of 4 December 2026, so the continuous build of the repository includes it. From the repository root:

    python3 tools/build_manuscripts.py master-3

The [reading copy (PDF)](../../../output/pdf/master-3/homotopy_four_spheres_by_cases.pdf) goes under `output/pdf/master-3/`, which git ignores. The bibliography is the repository's [references.bib](../../../references/references.bib) with the style `unsrturl`, as in the other manuscripts.

The author's computer lacks that style (entry 27 of the [list of traps](../../../AVOID.md)), and there the tool stops at the bibliography step for this manuscript as it does for the others. On 4 December 2026 the tool was therefore run in the session's cloud workspace, on copies of the tool, the source and the bibliography with the hashes below. It ended with status 0 and printed `BUILT` for a PDF of 22 pages. A direct `latexmk` run with the same flags reported no undefined reference, no undefined citation and no overfull box.

| Input or output | SHA-256 prefix |
| --- | --- |
| `homotopy_four_spheres_by_cases.tex` | `9903021e26674114` |
| `references/references.bib` as built | `03bf4bdcb777690a` |
| `tools/build_manuscripts.py` with the entry `master-3` | `bc03a6fc134cbf8d` |
| `output/pdf/master-3/homotopy_four_spheres_by_cases.pdf` | `6c696aa05b2bbab3` |
| [Design and derivations](../brainstorm/notes/claude/MASTER_3_DESIGN_AND_DERIVATIONS_20261204.md) | `0863feafc344c439` |

No snapshot of the manuscript is kept.
