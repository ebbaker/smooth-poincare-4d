# SP4-M3 · Sole progress register

4 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `03d016df`; the session's files are uncommitted. No subagents were used. This register tracks the task family **SP4-M3** of the third master. [Overview](../research-overview/OVERVIEW.md) · [Plan and task specifications](../research-plan/PLAN.md) · [Manuscript](../manuscript/README.md) · [Continuation and launch prompt](../continuation-notes/CONTINUATION.md)

**Status.** Set up, with a first draft of the manuscript. Not activated: no round of the plan has run, no contest has been tested, and nothing in the draft has been replayed. From activation on, the lead selected by the author is the sole writer of this register. The branches of the [third series](../../investigations-3/README.md) are not activated on their own; they receive material through the tasks of this plan. Section and theorem numbers are those of the manuscript at SHA-256 prefix `9903021e26674114`.

## Evidence brought to the opening

| Input | Scope and first missing implication |
| --- | --- |
| The [draft manuscript](../manuscript/homotopy_four_spheres_by_cases.tex), 22 pages | Working project theorems of one session, with imports marked. Missing: a replay by a reader who has not seen the proofs (E01) and the primary readings (E02) |
| The [design note](../brainstorm/notes/claude/MASTER_3_DESIGN_AND_DERIVATIONS_20261204.md) | The statements and arguments the draft was written from, and the points a replay should attack. Superseded by the manuscript where the corrections below apply |
| The [enumeration of spherical cases](../numerics/claude/spherical_cases/README.md) | A machine check of the finite statements of Theorem 6.4 and Proposition 6.5(i) at 23 inputs, two of them controls. Missing: independently checked certificates and a formal request (E03) |
| The [source receipt](../../../references/claude/SOURCE_NOTES_MASTER_3_20261204.md) | What was read of each source and how. Hillman, Montesinos and Baykur–Sunukjian were read through a reader; Jabłonowski at the level of the abstract and in part; Plotnick and Suciu, Iwase, Kanenobu and Teragaito were not read. Missing: E02 |
| [E39](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md), [E70](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md), [E76](../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md) and the [section on the even prism closing](../../master/manuscript/claude/even_prism_closing.tex) | Repo. One prism sphere at order seventeen is standard through a filling with group \(S_3\): working proof with model replays; the orbit diagram was not rederived |
| Appendix A of the [program review of 3 December](../../master-2/reviews/claude/PROGRAM_REVIEW_20261203.md) | Repo. Candidate for the other prism sphere at seventeen and eleven through fillings with groups \(D_{22}\) and \(D_{18}\). Not replayed. Missing: E04 |
| The questions of the [first master](../../master/README.md) and the [second master](../../master-2/README.md) | Entry below \(8\pi^2\) and recognition there, both open; recognition from a zero-free pole form replayed, existence open. Used only to pose Section 7 |

## Claims of the first draft

Every row is to be frozen, revised or removed by SP4-M3-B01. The class is the class at setup.

| Claim | Statement | Class at setup | First missing step |
| --- | --- | --- | --- |
| M3-C1 | Theorem 3.3 and Proposition 3.4: cases correspond to two-spheres in homotopy four-spheres; the framing is the spin structure of the host; mapping tori and meridional automorphisms | Working project theorem. Restates Hillman's framework; Gluck's theorem on \(S^2\times S^1\) is an import | Replay; reading of Hillman §14 |
| M3-C2 | Theorems 4.2 and 4.3: rotation, and the three fillings indexed by a class modulo two | Working project theorem. Known in other language: Baykur and Sunukjian, Lemma 2; Montesinos, Theorem 5.3 for twins | Replay; comparison of the matrix conditions with Montesinos's original |
| M3-C3 | Theorem 4.4: a spin structure on the exterior of the torus extends over exactly one filling, and that filling is the spin surgery on the core of every torus surgery over which the structure extends | Working project theorem. Not located in the sources read | Replay, first of all the comparison of the invariant frame of the three-torus with the product frame of the solid piece |
| M3-C4 | Corollary 4.5: the Gluck twist is a torus surgery on the boundary of a solid torus meeting the circle once | Working project theorem. Iwase's theorem, read only as quoted by Naylor and Schwartz | Replay; reading of Iwase |
| M3-C5 | Lemma 5.1 and Theorem 5.2: equivariant surgery on an orbit for both framings; a case whose weight class is an orbit class is standard | Working project theorem on an import (Fintushel, Pao, Perelman; Theorem 3.2 of Galaz-García and Searle) | The originals, for the smooth category and the hypotheses |
| M3-C6 | Theorem 5.4 and Lemma 5.5: hosts over the admissible Dehn fillings; dihedral and cyclic terminals | Working project theorem. The mechanism of E76 and of Jabłonowski | Replay |
| M3-C7 | Proposition 5.6: a second circle action after surgery on the preimage of a disk; the spin functional changes by the class dual to the longitude | Working project theorem, corrected while drafting | Replay, with the control \(b=1\) against the framing rule of E76 |
| M3-C8 | Theorem 6.3: a spherical case of fixed type is standard | Working project theorem on M3-C5 | Replay |
| M3-C9 | Theorem 6.4: the table of spherical cases; the free type consists of the families P, T, I3, I5, I5′ | Working project theorem on imports (Hillman, Theorem 15.13; the classification of free linear actions on \(S^3\)). Machine check at small parameters | Certificates (E03); readings of Hillman §15 and of Plotnick and Suciu |
| M3-C10 | Propositions 6.5 and 6.6: the group and orbit orbifold of the prism family; a filling with dihedral or cyclic group is the host of a spherical case of fixed type | Working project theorem. The remark that the partner knot is a two-twist-spun two-bridge knot is a heuristic from memory | Replay; the reading for the remark |
| M3-C11 | Proposition 7.1: the host metric is conformally flat with scalar curvature 6; every spherical case has a positive Yamabe class; no conformally flat metric on the sphere extends the host metric outside a tube | Working project theorem on imports (Gromov and Lawson; Kuiper) | Replay; the normalization of the first master for the threshold |
| M3-C12 | Propositions 2.1 and 8.1: the three endings; descent in the spherical format | Formal. No content beyond the form | None |
| M3-H1 | Every spherical case of free type reduces to one of smaller order | Heuristic. Three prism orders reduce for one sphere each; nothing is known for T and I | Contest M3-K2 |

## Statements that failed or were tightened while the draft was written

The launch prompt asked for each failure to be recorded with the failed step. The manuscript carries the corrected statements.

| # | As first written | Failed step | Disposition |
| --- | --- | --- | --- |
| 1 | Design note, Theorem 6.1: \(gz\) has a fixed point for some \(z\) on a closed one-parameter subgroup of the centralizer | The combined flow is periodic on the host only if \(z\) has finite order | Hypothesis tightened in Theorem 6.3. Every row of the table satisfies it, since the angles are rational multiples of \(\pi\) |
| 2 | Design note and first text of Corollary 4.5: proof through the identity \(Z(a\pm\mu,\mu)=Z(a,\mu)_{T'}\) in a chart | The identity covers only tori that are products in a chart of a torus through the circle. Proposition 5.6 applies the corollary to the boundary of a fibred solid torus, which is not of that form | Replaced by a direct proof: a twist along the meridian disk of the solid torus. The chart identity is kept as a remark |
| 3 | Proposition 5.6, last assertion: in the unchanged chart the slopes admissible over the second orbifold are those not admissible over the first | The spin functional changes by the class dual to the longitude, so admissibility of \(p\,a+q\,\mu\) changes only for odd \(p\). The meridian is admissible for both | Corrected. The manuscript also states that the second orbifold is the first one again, by \(b\) twists along the disk, with the knot twisted \(b\) times about the singular arc |
| 4 | Theorem 6.4, row of cyclic \(K\): written for \(K=1\times C_n\) | A cyclic group acting freely has both components nontrivial in general | Row and proof rewritten for any cyclic \(K\) of odd order: \(g\) inverts \(K\), and either \(g\) has a fixed point or a circle centralizes \(G\) |
| 5 | Theorem 6.4, rows with \(T^*_k\): three classes because the elements of \(O^*\setminus T^*\) with a given real part form one class under \(T^*\) | That needs \(K\) to be a product, which holds only for \(k=1\) | For \(k\ge2\) the count uses the number of conjugacy classes of \(K\) fixed by \(g\). The normalizer for \(k=1\) is stated separately |
| 6 | Proposition 6.6: a filling with dihedral group gives the mapping torus of an involution; the two belt spheres meet in two points | The circle manifold over the filling was not identified, and the two spheres form such a pair only when the meridian and the slope are a basis of the lattice | Proof supplied through the classification of circle manifolds over a spherical orbifold by characters. Hypothesis added |
| 7 | Abstract and Section 6: hosts covered by \(S^3\times\mathbb R\) | The classification is of mapping tori of spherical three-manifolds. A host with that universal cover is not shown to be one | Wording corrected in the manuscript, the README and the overview |
| 8 | Status table: order eleven listed only as a candidate; the candidate attributed to the calculations manuscript | The first master records the sphere for which the longitude is admissible as standard at eleven by a replayed transfer; the candidate for the other sphere is in the program review | Rows and citations corrected |
| 9 | Section 8: the hypothesis of the descent proposition concerns finitely many knot exteriors for each bound on the order | For each case the knot under the section ranges over all knots of the orbifold in one class | Sentence corrected: finitely many cases, and a search over knots for each |
| 10 | The letter \(n\) for both the order of \(G/K\) and the index of a family | Notation clash, visible in the prism family where the order is six | The order of \(G/K\) is \(d\) |

One attribution was removed and not replaced: a sentence that described the orbifold at order seven as a surgery on one component of a Whitehead link with a cone angle on the other, ascribed to Jabłonowski. His abstract speaks of a Whitehead-link model of the orbit orbifold. Which component is filled and the cone angle were not read, so the sentence went beyond the level at which the source was read.

## Machine checks

| Check | Kind | Result | Artifact |
| --- | --- | --- | --- |
| Enumeration of 23 groups: one cyclic control, \(K=C_3,C_5,C_7\), \(K=Q_8,T^*,I^*\), \(P_n\) for the eight odd \(n\) from 3 to 17, \(T_{1,5},T_{1,7},T_{1,11},T_{2,1},T_{2,5}\), the twisted embedding at \(k=1\) as a control, \(I^*\times C_7\), \(I^*\times C_{11}\) | Exhaustive enumeration in floating point at tolerance \(10^{-6}\). A machine check of finite statements; not an independently checked certificate | Agrees with the table of Theorem 6.4 at these inputs: \(\lvert G\rvert=48n\) and two free classes for each \(P_n\); three classes for each T input, one with a fixed point and two free; nine classes for each I input, two not normal generators, one with a fixed point, six free. The control fails freeness as predicted | [runs/spherical_cases.txt](../numerics/claude/spherical_cases/runs/spherical_cases.txt), 104 lines, status 0 |

## Seeded contests

The predictions are those of the setup session. The lead confirms or replaces them in SP4-M3-B01 before any test. The full statements are in the [plan](../research-plan/PLAN.md).

| Contest | Proposer | Strongest challenge | First test | Outcomes and setup prediction |
| --- | --- | --- | --- | --- |
| M3-K1 · the calculus | The statements of Sections 3 to 5 hold with the stated hypotheses | Section 10 of the design note; ten statements already needed correction in drafting | E01, then E02 | Retained, or revised with the failed step. Prediction: they hold; an error is most likely in a sign or in a clause "relative to the boundary", and least likely in the rotation theorem |
| M3-K2 · reduction of the free type | Every spherical case of free type is joined to one of fixed type by changes of host | The known reductions are exceptional fillings; nothing is known for T and I; a family with no reduction for a structural reason would be the best candidate for an exotic sphere in the repository | E04, B02, E05 | A status change for named cases, a uniform statement for the prism family, or a case recorded as resisting. Prediction: for every odd \(n\) prime to three the longitude filling of the geodesic core has group \(S_3\); known at seven, eleven and seventeen. No prediction for the other sphere beyond eleven and seventeen, and none for T and I |
| M3-K3 · the repository's tools on a case | On a spherical case the chiral energy and the zero circles of a pole form are determined by a region with explicit boundary data | Neither tool has recognized an input; the least energy of a filling may be as hard as the general problem | E06 and E07, each on a case of fixed type first | A computed bound compared with \(8\pi^2\), a zero-free pole form on a case of open status, or a statement of what the calibration could not reach. Prediction: the calibration succeeds for the energy on the host of the trivial knot; no prediction at order seventeen |

## Queue

All readiness presupposes activation by the author. Specifications, scopes and escalation are in the [plan](../research-plan/PLAN.md).

| ID | State | Assignment |
| --- | --- | --- |
| SP4-M3-B01 | Ready on activation, first decision | Freeze claims M3-C1 to M3-C12 with their classes; confirm or replace the predictions; fix the range of E03; issue E01 and E02 |
| SP4-M3-E01, SP4-M3-E02 | After B01; may run together | Replay of Sections 3 to 5 by a helper who has not seen the proofs; primary readings |
| SP4-M3-E03 | After E01 | Certificates for the finite statements, and the formal request |
| SP4-M3-E04 | Waits for the author's assignment of the prism replay | The replay at seventeen and eleven, by hand, once |
| SP4-M3-B02 | After E04 | A uniform statement for the prism family |
| SP4-M3-E05, SP4-M3-E06, SP4-M3-E07, SP4-M3-E08 | In the order of the plan | First cases of T and I; chiral energy of the surgery region; pole forms; balanced presentations |
| SP4-M3-B03 | After E04 to E08 | Contest review; end of the first horizon |
| Stages C, D and E | Open only by a decision recorded at B03 | Other hosts, other formats, endings |

## Handoffs

None issued. The first expected handoffs are the results of E05 to the fibred branch and the atlas of the third series, of E06 to the first master, of E07 to the second master and of E08 to the Andrews–Curtis branch.

## Decisions for the author

1. Activation of SP4-M3-B01, and the lead that runs it.
2. The owner of the prism replay: `SP4-M2CUT-E03` in the second master, `SP4-FTK-E01` in the fibred branch of the third series, or `SP4-M3-E04` here. It should run once.
3. *Decided on 4 December 2026 and done:* the manuscript is registered in `tools/build_manuscripts.py` as `master-3`, and the tool builds it. Still open: whether `papers/master-3` and the four branches of `papers/investigations-3` are added to the branch list of the hygiene check. The second master and most of the second series are not in that list either. The third master has every file the list requires. Each branch of the third series lacks `manuscript/README.md`, which the list requires.
4. Whether the launch prompts of the four branches of the third series stay reserved or are retired, now that the work is led from this folder.
5. The author line of the manuscript. It reads "Drafted for Edward B. Baker III"; the other masters name the author directly.

## Milestones

**M3-M0 · 4 December 2026 · setup and first draft.** *What exists.* The folder with one ordered plan; a 22-page draft whose results are working project theorems; a machine check that agrees with the classification table at 23 inputs; the reference records and the receipt. *Assessment.* No status of any homotopy sphere changed in this session, and no contest was run. Rotation, the three fillings and the corollary on Gluck twists are known results. The spin filling theorem and the division into fixed and free type were not located in the sources read, and Plotnick and Suciu was not read, so no novelty is claimed for them. By entry 5 of the [list of traps](../../../AVOID.md) a reformulation is not progress, and the organization by cases is not counted as progress on the conjecture. What the draft supplies for the next step is a short explicit list of open cases, the free families, on which the repository's tools have definite questions. The weakest points are these: nothing is replayed; Theorem 6.4 rests on an import read through a reader; ten statements needed correction while the draft was written, so further errors should be expected by the replay. The first tests that can change the status of a case are E04 and E05. *Next.* The author's activation of SP4-M3-B01.
