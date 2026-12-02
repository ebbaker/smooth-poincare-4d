# Review of sub-investigation 08/02: quaternionic annular fillings

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as the session's configuration records it, no subagents). Inputs read at repository revision `9cef4638` (the tree was clean; `71ed31c1` appeared during the session and touches only `formalization/`). Objects reviewed: the [manuscript](../../manuscript/quaternionic_annular_fillings.tex) (100 pages in this session's build of the committed sources; the register reports 101), the [research overview](../../research-overview/OVERVIEW.md), the [plan](../../research-plan/PLAN.md) and the [sole SP4-QAF register](../../research-progress/REGISTER.md) through round R48. The [companion note](../../notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md) carries the proofs of the statements this review derives, and the [brainstorm note](../../brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_QAF_REVIEW_20261201.md) the consequences for the route to the conjecture.

Reading depth is marked throughout. **A**: recomputed here, by script or by hand. **B**: proof read and followed. **C**: statement read, proof not followed. Statements of this review carry the labels of the second series: *import*, *project theorem (working)*, *heuristic*, *assessment*. Nothing here is replayed or established.

## 1. Verdict

1. **What is correct.** Everything I checked is correct at the scope it states: the reduction to one extra puncture (Theorem 1.1 and Section 2), the three sufficient tests for filling a ball (Section 3), the flux range (Section 4.1), the negative-action example (Proposition 4.4), the native north-box computation and the boundary-class obstruction at the second cap (Sections 6 and 7). I found no error. The manuscript and the register are candid: each round ends by naming what is still unmeasured.

2. **What the work has decided.** Rounds R01 to R07 answered the branch's opening questions. Two independent flat Fueter equations cannot carry the end germ across a nonconformal transition. Transport of the real curvature works locally, and a global version would be a developing map. A positive exact curvature with the prescribed end exists on every homotopy sphere once a second point is deleted, and restoring that point is equivalent to the conjecture for that sphere. At that moment the branch had a definite result in the series' sense: *reduced* to the frame statement that a marked filling exists.

3. **What has not moved.** Rounds R08 to R48, forty-one rounds and about a hundred helper packets, study one member \(A'\) of the twice-punctured family whose values near the cut are fixed only by an existence theorem. The register says so in R14: "its unheld jet is given existentially". Every result of these rounds has the form "a filling follows if quantity \(Q\) of \(A'\) satisfies a bound", and each \(Q\) is a quantity that no computation can read, because \(A'\) is not constructed. The standing of the first unproved implication, that some member has a fillable trace, is the same at R48 as at R07.

4. **Why it cannot move as set up (Section 3.2).** Every construction and every implication in Sections 2 to 4 of the manuscript that does not name the native atlas holds word for word on an integral homology four-sphere with nontrivial fundamental group. There the conclusion is false: a marked filling would make the puncture \(\mathbb R^4\) by Gromov's theorem. So no chain of these steps can prove the conjecture, and whatever step eventually does must use simple connectivity in a way none of them does. This is the negative-control test with which the decision program was set up: rule 3 of its [plan](../../../../../master-2/research-plan/claude/PLAN.md) in commit `03a96ea`, which the current plan words more weakly. The branch has not applied it.

5. **What the branch leaves unused (Section 3.3).** The same imports that give the parent its enclosing-sphere proposition constrain every cut of every member. A cut cannot be weakly convex. If it is of contact type it is concave and tight, and the sphere is standard, with no pinching constant. Every cut on a nonstandard input carries invariant measures of both signs of action. The scalar flux that R09 learned to prescribe is the action of one invariant measure.

6. **Recommendation.** Close the line on the frozen member, record R08 to R48 as controls and lemmas, and return the branch's question to the parent with the definite result *reduced*. If the branch continues, base it on objects that are rigid and exist on every input. The companion and brainstorm notes propose two such bases. At the author's suggestion they are set up as two new sub-investigations of the series, [10](../../../../10_tame_structures_and_punctures/README.md) (an explicit almost complex structure and its obstruction cycles) and [11](../../../../11_contact_convexity_and_open_books/README.md) (presentation spheres as convex hypersurfaces in the standard contact five-sphere). This branch's overview, plan and register were left as their lead wrote them.

## 2. What the branch contains

| Part | Content | Depth |
| --- | --- | --- |
| §1 | Marked filling, recognition through Gromov's relative splitting and the return through the pole | B (argument read; the import was not re-read) |
| §2 | Frame extension with clutch degrees \((1,-1)\); twice-punctured existence by the relative theorem for open invariant relations | A for the clutch degrees and the lift \((u\mathbf k,-\bar u\mathbf k)\); B for the rest |
| §3 | Averaged primitive; dyadic shell; collar matching; exact Hopf profile; the \(1/10\) test | A for the inequalities \(73/700\), \(121/350\), \(c^2/14\); B for the proofs |
| §4 opening, §4.1 | Angular aperture; helicity budget; flux range \((-\infty,U)\) | B |
| §4.2–4.4 | Negative-action periodic tube; exit-map test; filled comparator \(\widehat A\); changed exterior \(A'\); second-tube control | B for Propositions 4.4, 4.5 and 4.7, C for Lemma 4.6 |
| §4.5–4.6 | Passage, residence and action identities; radial energy criterion (Theorem 4.9) | B for Proposition 4.8 and Theorem 4.9 |
| §4.7 onward | Action caps, one-disk comparator, disk repair, inverse slot, slice estimate, band path, constant-flux path, terminal sweep, middle cells, grid passages, face rectangles, side sweeps, graph defect (Propositions 4.10 to 4.34) | C: all statements read, proofs sampled only |
| §5 | Fueter operator, two-star lemma, annular freedom | B |
| §6 | Native north box and transport to the second seam | A for the box (script, Section 7 below); B for the seam and the belt |
| §7 | Boundary-class obstruction; changed cap with a sector match | B |

## 3. Findings

### 3.1 The object of rounds R14 to R48 is not available to measurement

The member \(A'\) is defined as follows (Sections 4.2 to 4.4; register, R10 to R14). Start from a formal positive tensor, apply the relative theorem of Eliashberg and Mishachev with a list of held germs, then apply a finite isotopy that relocates volume, and stop at the first parameter where the flux through the cut equals the Hopf value. The theorem returns a solution with no bound on its derivatives away from the held sets. The isotopy is chosen after the solution. The manuscript states the consequence itself: on the unheld region the trace is "the pullback by \(h_\tau^{-1}\circ j_s\)" of a seed whose curvature "still needs evaluation".

The later rounds therefore prove conditional statements about an object with no accessible data. Proposition 4.8 and Theorem 4.9 characterize complete traversal of the gate. Proposition 4.10 and Corollary 4.12 turn traversal and an action bound into a filling. Theorem 4.14 confines the mismatch with a filled ball to one disk and Proposition 4.16 gives an inequality on that disk. Propositions 4.17 to 4.34 refine where the unknown sits. I have no objection to any of these as mathematics. But each release condition in the register (B22: "the genuine seed on its unmoved subbox"; B23: "one measured interior section") asks for a number that exists only if the solution is constructed, and constructing a solution with control near \(q\) is the original problem. The branch's own controls show that nothing can be inferred without that number: the member with a second tube in the gate (E39) shares every held germ and the exact flux, and it does not fill at that cut by the tests of those rounds.

*Assessment.* Under the bearing rule with which the decision program was set up (rule 1 of its plan in commit `03a96ea`: a round counts toward a route only if it changes the standing of the route's first unproved implication on an input not known to be standard), R08 to R48 are controls. The current plan of that program asks for a review of transfer and opportunity cost after three consecutive control-only rounds. They did not reduce the problem; they relocated the unknown from a sphere to a disk, to a box in the disk, to cells of a grid in the box, and to faces of the cells. The quantifier at the end of each chain is unchanged: "for some member".

### 3.2 The negative control

*Project theorem (working; proof in the companion note, Section 2).* Let \(Y\) be a closed oriented smooth integral homology four-sphere. Then:

1. The frame proposition of Section 2 holds for \(Y\) with the same clutch degrees: the compact side \(K\) is acyclic, so its tangent bundle is trivial and any two framings are homotopic, and the Euler number and first Pontryagin number of \(TY\) are those of \(TS^4\).
2. Theorem 2.2 (twice-punctured existence), Section 3 (all three filling tests), Corollary 4.1, the flux identity, Proposition 4.2 and Corollary 4.3, and every proposition of Section 4 that does not name the native atlas hold for \(Y\) with the same proofs. They use the relative h-principle, Stokes' theorem, \(H^1(S^3)=H^2(S^3)=0\) and local constructions near \(q\).
3. If \(\pi_1(Y)\ne1\), no marked filling exists on \(Y\setminus\{p\}\). The recognition argument of Section 1 uses only \(H_2(K)=0\) and would give \(Y\setminus\{p\}\cong\mathbb R^4\).

Such \(Y\) exist. The spin of the Poincaré homology sphere has the binary icosahedral group. Kervaire's construction gives a homology four-sphere for every perfect group with a balanced presentation, in particular for Higman's four-generator group, which has no nontrivial finite quotient and hence no nontrivial finite-dimensional linear representation.

Consequences, each a rigorous statement about \(Y\):

| Result of the manuscript | What it says on \(Y\) with \(\pi_1(Y)\neq1\) |
| --- | --- |
| Theorem 1.1, condition (2) | No member has a qualifying shell, in any chart, at any scale |
| Theorem 3.5 | For every member, sphere and scale, \(\delta>1/10\) |
| Proposition 4.5 (exit test) | For every member whose trace is standard off a box: no complete traversal, or the mixed derivative changes sign, or the height bound fails |
| Proposition 4.10, Corollary 4.12 | No complete traversal, or \(-\min S\ge 2Th_-\) |
| Theorem 4.14 with Proposition 4.16 | For every comparator \(B_U\) the repair inequality fails |
| Propositions 4.17 to 4.34 | The stated sufficient budgets fail for every admissible choice |

Nothing in the local analysis distinguishes the member built on \(Y\) from the member built on a homotopy sphere: the recipe is the same and the held germs are the same. So no argument of the kind pursued since R08 can conclude that \(A'\) fills. A proof needs a step that fails on \(Y\), and the second example shows that it cannot fail there for reasons visible to finite covers or to flat connections with compact structure group, because that group has neither. *(Assessment.)* This is the same gap that the decision program records as contest K3 for the parent route.

### 3.3 Rigid constraints at the cut

A *cut* is a smoothly embedded three-sphere \(S\) in \(M\setminus\{p,q\}\) bounding a smooth closed ball \(D\subset M\setminus\{p\}\) with \(q\) in its interior, oriented as \(\partial D\). The following hold for every homotopy sphere \(M\), every marked twice-punctured primitive and every cut. Proofs and exact imports are in the companion note, Sections 3 to 5; they are *project theorems (working)*, derived in this session from imports already in the repository's bibliography. Items 1 to 3 are the transplant to \(q\) of Proposition 5.1 of the [parent manuscript](../../../manuscript/last_circle_and_smooth_recognition.tex) and Proposition A of the [review of 08](../../../reviews/claude/REVIEW_08_LAST_CIRCLE_PROOF_20261129.md).

1. **No weakly convex cut.** There is no contact structure on \(S\), positive for the orientation of \(S\) as boundary of the region between \(S\) and the end, on which the curvature is positive. (McDuff's connectedness theorem.)
2. **A contact cut is concave, tight and standard.** If \(S\) is of contact type with Liouville field pointing out of \(D\), the contact structure is tight, the ball can be filled, and \(M\cong S^4\). No closeness to the Hopf form is needed. This replaces the constant \(1/10\) of Theorem 3.5 and the exact profile of Proposition 3.4 by the qualitative hypothesis they imply. (Echeverria's naturality, the isomorphism induced by a homology cobordism, Eliashberg's uniqueness.)
3. **Actions of both signs.** By McDuff's criterion, every cut carries an invariant probability measure of the characteristic flow with action \(\ge0\). If all invariant measures have positive action, \(M\cong S^4\). So on a nonstandard input, and on \(Y\), every cut of every member carries invariant measures of action \(\le0\) and of action \(\ge0\). The negative-action orbit of Proposition 4.4 is one example of something forced.
4. **Tameness on a long shell fills (new).** Let \(J_0\) be a constant complex structure of the \(q\)-chart. If on a shell \(r_a\le r\le r_b\) one has \(c|v|^2\le F(v,J_0v)\) and \(\lVert F\rVert\le C\), and \(\log(r_b/r_a)>\tfrac12\log(4+8\pi\Lambda)+2.1\Lambda^2+\log2\) with \(\Lambda=C/c\), then the ball fills with literal agreement outside. No closeness to a constant form is assumed. Hence on a nonstandard input the dilatation \(\Lambda\) of every member is unbounded on shells of the corresponding length around \(q\), in every chart and for every \(J_0\).
5. **Exact Lagrangian tori (new here).** On every \(M\), the standard sphere included, there are members with an exact Lagrangian torus in any prescribed free ball of the exterior. For such a member no cut with the torus outside \(D\) can be filled, by Gromov's theorem. Fillability of a member is a global symplectic property of its exterior.

Item 3 explains the status of R08 and R09. The helicity is \(\int_S\gamma(X)\,\nu\), the action of the invariant measure given by the volume. The branch can prescribe it because it is one linear functional. Rigidity concerns all invariant measures, and that is where the content of the conjecture sits.

The flexible counterpart is also on record. Eliashberg and Murphy construct Liouville cobordisms on any almost symplectic cobordism whose negative end is overtwisted, and in dimension four they need the positive end overtwisted as well; their Proposition 1.10 says the condition is essential. For the cobordism \(W\) between two spheres around \(p\) and \(q\): overtwisted to overtwisted always exists, tight to tight exists exactly when \(M\) is standard, and the mixed cases are impossible. The branch's question lies entirely on the rigid side of this line, and the h-principle it uses reaches only the open manifold \(M\setminus\{p,q\}\).

### 3.4 The named specimen

The [review of 07](../../../../07_counterexample_tests/reviews/claude/REVIEW_07_COUNTEREXAMPLE_TESTS_20261128.md), Section 3.4, found that the minus Miller–Schupp presentation and the classical presentation \(\langle x,y\mid x^{-1}y^2x=y^3,\ y^{-1}x^2y=x^3\rangle\) have the same presentation complex, and that if the Andrews–Curtis equivalence with \(\mathrm{AK}(3)\) reported by Shehper and coauthors is correct, the native sphere is \(S^4\). The register's "named recognition" target should carry that condition. A complete positive curvature on the 223 pieces would then re-prove a conditional known fact by the longest available route, and a failure to find one says nothing. The explicit results of Sections 6 and 7 keep their value as checked computations in a hard atlas.

### 3.5 The opening question has an answer

The branch asked whether the end connection can be continued through the interior. There is exactly one rigid way to do it: fix a conformal class and require the curvature to be self-dual. That is the pole form of the second master, and its failure to be positive is its zero set. Imposing flat Fueter equations chart by chart is inconsistent (R01). Dropping self-duality gives the flexible family with a puncture (R05). So the branch's object is either the parent's object or an object without control, and the overview's sentence "its interior values are free" is the source of both the existence theorem and the absence of estimates.

## 4. Remarks on particular statements

- **Theorem 1.1.** Correct. It is the classical division between Gromov's h-principle on open manifolds and Gromov's rigidity for forms standard at infinity. As the working rules require, it is a reformulation, and the abstract's first sentence should say so.
- **Theorem 3.5.** Correct (A). It is strictly weaker than item 2 of Section 3.3, which should be cited next to it.
- **Proposition 4.4.** Correct (B). Its last sentence can be strengthened by item 1: the trace has no contact primitive of either sign.
- **Lemma 4.6.** Plausible (C): a ball whose boundary contains a piece of \(\partial D^2\times D^2\) seen from outside has such a tube. I did not follow the isotopy.
- **Theorem 4.9.** Correct (B). It is an equivalence between two unmeasured properties of \(A'\).
- **Proposition 7.1.** Correct (B) and the most durable negative result of the branch: it is formal, so it holds for every positive tensor, closed or not.
- **Abstract.** At roughly 500 words it lists every conditional result with equal weight. A reader cannot tell from it that the last unconditional step is the two-puncture existence.

## 5. Process and evidence

The 121 packets and their replays were produced by one pipeline in one day. The replays I sampled (E16, E48, E120) are careful reconstructions and they catch slips. They share the framing, and the framing is what Sections 3.1 and 3.2 question. Each round's "release" names a new unmeasured quantity, and the register has no rule under which the line would close. Neither the bearing rule nor the negative-control rule of the decision program's setup was applied. No statement of the branch is in Lean, and none of R08 to R48 is close to a form the formal side could use, because their hypotheses are about an unspecified object.

One defect of record. Built from the committed sources at `9cef4638`, the manuscript has one undefined citation: `Sugimoto2019SharpCapacity`, cited in `side_swept_cut.tex` (Theorem 2 and Corollary 1 of arXiv:1903.07051), has no entry in the canonical bibliography, although the branch's source list describes the reading. The register's verification paragraphs for R40 to R48 report that all entries resolve. This session added the missing entry when it rebuilt the manuscript (source receipt, Section 3).

## 6. Recommendations

These are recommendations to the branch's lead and to the author. This session did not enter them in the branch's overview, plan or register.

1. Record in the register that the question "does some member fill" is *reduced* to the frame statement, with this review as the second reading asked for by the series' rules, and route it to the parent. Mark B22 and B23 suspended, with the reopening condition: a member constructed with explicit data near the cut, or a step that fails on a homology sphere with nontrivial fundamental group.
2. Keep E40 and E41 held. Remove "named recognition" as a live target until the status of the native sphere is settled by the certificates branch.
3. Add the two closing rules (bearing; negative control with both examples of Section 3.2) to the branch plan.
4. Have the rigid statements of Section 3.3 replayed by a reader who did not write them. At the author's request this session already inserted them in the manuscript as Section 8, marked as working and unreplayed, and added seven sentences to the abstract; until the replay (task TAM-E01 of sub-investigation 10) they should not be cited as replayed. When the manuscript is next revised, shorten the abstract to what is unconditional.
5. Continue on objects that are rigid and explicit. Two sub-investigations were opened for this: [tame structures and punctures](../../../../10_tame_structures_and_punctures/README.md) and [contact convexity and open books](../../../../11_contact_convexity_and_open_books/README.md). In the first the object is an almost complex structure on the puncture, for which taming forms are a convex set and the obstruction is a compact complex cycle, so it has no existential member in it. The second gives every presentation sphere explicit rigid surroundings: it is a convex hypersurface of the standard contact five-sphere with an explicit Stein domain as each half. Simple connectivity enters there at one named step, the identification of the ambient manifold with the five-sphere, which translates a known smooth statement. Its setup rates its chance as low, and its first tasks are readings.

## 7. Checks

Scripts and run logs are in the [checks folder](REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/README.md). They were run in this session's cloud workspace with Python 3.13.18, numpy 2.5.3, sympy 1.14.0 and mpmath 1.3.0, and use nothing from the repository.

| Script | Result | Covers |
| --- | --- | --- |
| `check_r01_native_box.py` | all pass | Section 6.2 of the manuscript: the derivative of \(G\) on the axis, the anti-self-dual coefficient \((1-v/(h\sqrt{1-h^2}))/(2v^4)\) at three points, the square coefficient \(\rho^{-8}v/(h\sqrt{1-h^2})\) at 400 random points of \(\mathcal U\), the bound \(>81\) (the infimum on \(\mathcal U\) is above 8500), and the explicit primitive |
| `check_puncture_positivity.py` | all pass | Theorem 8.11 of the manuscript, proved after this review was written (note, Section 10): the pointwise identity behind the proof at 12 random points, the Laplacian convention on the base, and the actions of Hopf circles in two examples, one with a residue that depends on the direction |
| `check_long_tame_shell.py` | all pass | Item 4 of Section 3.3: the a-priori constants for five values of \(\Lambda\), and the construction itself on three random multi-scale tame forms (minimum eigenvalue of the symmetric form over 120,000 points equal to the predicted inner value \(\delta=c/4\)) |

By hand: the clutch lift and its degrees; the three rational inequalities of Theorem 3.5; the helicity identity \(\mathcal H(b)=\int\gamma(X)\,\nu\).

## 8. Sources

Reading levels and locators are in the [source receipt](../../../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md). Bibliography keys refer to [`references/references.bib`](../../../../../../references/references.bib). Used here: `EliashbergMishachev2002HPrinciple`, `Gromov1985PseudoHolomorphic`, `McDuff1991ContactBoundaries` through `GeigesZehmisch2013Ball`, `Echeverria2020Naturality`, `KronheimerMrowka2007Monopoles`, `Eliashberg1992Contact`, `McDuff1987Convex`, `EliashbergMurphy2015Cobordisms`, `Kervaire1969HomologySpheres`, `Higman1951Group`, `Hillman2002FourManifolds`.

## 9. Not covered

I did not follow the proofs of Propositions 4.10 to 4.34, read the 204 handoff files beyond three returns, or check the native seam and cap computations beyond one reading. I did not re-read Gromov's splitting theorem or Kronheimer and Mrowka's book; the receipt says which statements are taken from secondary citations. The statements of Sections 3.2 and 3.3 are my derivations and have had no independent reading. The branch's chat histories and the parallel formalization work were not examined.
