# Manuscript — Third master

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`; the session's files are uncommitted.

| File | Role |
| --- | --- |
| [homotopy_four_spheres_by_cases.tex](homotopy_four_spheres_by_cases.tex) | *Homotopy four-spheres by cases: hosts, slopes and circle actions.* Working manuscript including the set 04 analytical revision. The current build has 27 pages and 24 cited references. |

**Set 04 revision, 4 December 2026.** For Edward B. Baker III with OpenAI Codex, lead turn configuration gpt-6.2-astra/ultra, on NMS-M1 at `0290fe0d41f9`. [Section 7.2](normalized_twistor_selection.tex) derives the curvature cost at small twistor defect and the compact selection criterion on the surgered manifold. It explains how an obstructed exterior persists along a bounded-cost concentrating family. The [NMS paper](../../investigations-3/07_normalized_metric_spinor/manuscript/README.md) proves the sharp flat-chart threshold. Section 7.3 presents the marked calibrations. [R20](../research-progress/04_PROGRESS.md) · [Continuation 08](../continuation-notes/08_AFTER_CURVATURE_COST_AND_SELECTION_20261204.md)

**Stage B revision.** The authorship and input hashes below describe the opening draft. A proof-blind reader reconstructed §§3–5. Six nonmeridional E05 presentations have independent exact group certificates. The revised status section gives the two native E04 closings, the coprime prism construction and six recognized T/I spin labels. Its analytic calibration gives small energy and a zero-free invariant pole field on a matched standard sphere. The [contest review](../reviews/B03_CONTEST_REVIEW_20261204.md) records the mathematical scope of each result and the [source crosswalk](../research-progress/handoffs/RETURN_E02.md) gives the original passages actually used.

## Contents

| Section | Content | Label |
| --- | --- | --- |
| 2 | Formats, levels, and the three ways a classification can end: finite split, bound, descent | Formal |
| 3 | Framings and spin structures; cases; the correspondence between cases and two-spheres in homotopy four-spheres; mapping tori and fibred two-knots | Working. Hillman's knot-manifold framework; smooth boundary extension by Laudenbach–Poénaru |
| 4 | Change of host: rotation, the three fillings, the spin filling theorem, the Gluck twist as a torus surgery | Working. The marked rotation and parity statements were replayed. Baykur–Sunukjian and Iwase give primary comparisons; the Montesinos matrix crosswalk is open |
| 5 | Circle actions: equivariant surgery on an orbit, recognition, hosts over the Dehn fillings of the orbit orbifold, dihedral and cyclic terminals, a second action | Working, on the imported classification of circle actions. The mechanism is that of the repository's E76 and of Jabłonowski's preprint |
| 6 | Spherical cases: fixed points of quaternion pairs, the weight criterion, fixed type is standard, the classification table, the prism family, what a dihedral or cyclic filling means | Working on the specified models. Hillman gives the abstract group list. E03 certifies its finite range |
| 7 | Geometry and recognition on the surgered carrier. Positive Yamabe classes, exterior holonomy, curvature cost of small twistor defect, compact selection, and supporting marked calibrations | Working results. Recognition from a compact sequence is conditional on producing that sequence on the given closing |
| 8 | Status of the free families, reduction and descent, problems, limits | Status at the level of each source |
| Appendix A | The opening floating enumeration and the E03 exact checks | Finite tests and certificates |

## Statements corrected while the draft was written

The launch prompt asked that a statement that fails be recorded with the failed step, and not repaired silently. Ten items are recorded in the [register](../research-progress/REGISTER.md), in its section on statements that failed or were tightened. Two of them change mathematics that a reader of the design note would rely on. The fixed-type theorem needs the twisting element to have finite order. The exchange of admissible slopes under the second circle action holds only for slopes with odd longitude coefficient.

## Build

The manuscript is registered in the build tool as `master-3`, at the author's instruction of 4 December 2026, so the continuous build of the repository includes it. From the repository root:

    python3 tools/build_manuscripts.py master-3

The [reading copy (PDF)](../../../output/pdf/master-3/homotopy_four_spheres_by_cases.pdf) goes under `output/pdf/master-3/`, which git ignores. The bibliography is the repository's [references.bib](../../../references/references.bib) with the style `unsrturl`, as in the other manuscripts.

The Stage B revision built locally with the installed TeX Live 2023 copy of the style. A separate clean latexmk run had no undefined cross-reference or citation, no LaTeX warning and no overfull box. The following hashes describe the earlier M0 build, when the setup environment required a separate cloud run.

| Input or output | SHA-256 prefix |
| --- | --- |
| `homotopy_four_spheres_by_cases.tex` | `9903021e26674114` |
| `references/references.bib` as built | `03bf4bdcb777690a` |
| `tools/build_manuscripts.py` with the entry `master-3` | `bc03a6fc134cbf8d` |
| `output/pdf/master-3/homotopy_four_spheres_by_cases.pdf` | `6c696aa05b2bbab3` |
| [Design and derivations](../brainstorm/notes/claude/MASTER_3_DESIGN_AND_DERIVATIONS_20261204.md) | `0863feafc344c439` |

No snapshot of the manuscript is kept.
