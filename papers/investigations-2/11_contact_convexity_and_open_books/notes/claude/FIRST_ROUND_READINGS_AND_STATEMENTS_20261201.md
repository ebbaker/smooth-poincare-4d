# Contact convexity and open books: record of round R01

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents), acting as lead of SP4-CVX for this round at the author's request. Repository at `ba6e4e5f`. Inputs: the [overview](../../research-overview/OVERVIEW.md), [plan](../../research-plan/PLAN.md) and [register](../../research-progress/REGISTER.md) as set up the same day. The statements with their proofs are in the [draft manuscript](../../manuscript/presentation_spheres_as_convex_hypersurfaces.tex). This note records what was read, what was proved and what the round concluded. Project statements are *working*. Every import below was read only through a web reader that returns a summary of the arXiv file, so each is at the level *summary*, which is above *abstract only* and below a reading of the text.

## 1. Readings (parts of CVX-E01 and CVX-E02)

| Source | What the summary reports |
| --- | --- |
| Honda and Huang, arXiv:1907.06025, version 4 of 28 April 2026 | Definitions 1.1 to 1.3: convex hypersurface, dividing set \(\Gamma=\{\alpha(v)=0\}\), \(R_\pm=\{\pm\alpha(v)>0\}\), Weinstein convex. Theorem 1.4: every closed hypersurface in a contact manifold is \(C^0\)-approximated by a Weinstein convex one. Theorem 1.6: for a contact structure on \(\Sigma\times[0,1]\) with Weinstein convex ends, after a contact isotopy relative to the boundary the slices are 1-Weinstein convex except at finitely many times. Theorem 1.7: one such time is a bypass attachment. Corollaries 1.9 to 1.11: compatible open books with 1-Weinstein pages. Remark 1.5: the \(C^2\) version is false |
| Breen, Honda and Huang, arXiv:2307.02317, version 2 | Definition 1.1.5: positive stabilization of \((W,\phi)\) along a regular Lagrangian disk \(L_0\): attach a Weinstein handle \(h\) along \(\partial L_0\) and compose with the Dehn twist along \(L_0\cup\mathrm{core}(h)\). Theorem 1.1.8: any two strongly Weinstein open book decompositions of a closed contact manifold are strongly stably equivalent, by stabilizations, destabilizations, conjugations and strong Weinstein homotopies |
| Cieliebak and Eliashberg, *Flexible Weinstein manifolds*, arXiv:1305.1635 | Section 2: a subcritical Weinstein structure in dimension greater than four is flexible. Theorems 5.4 and 5.6: two flexible structures on a cobordism or manifold are joined by a flexible homotopy, given a Morse homotopy without critical points of index above the middle and a homotopy of the forms. Proposition 4.4: homotopic structures are symplectomorphic |
| Breen and Christian, arXiv:2410.04564, version 1 | Theorem 1.1, Propositions 3.1, 3.3, 3.5: clasp, stabilization and (for \(W^4\)) crossing-change moves on a Legendrian handle diagram of \(W\) are realized by a bypass attached to \(W\times[-1,1]\), giving \(W'\times[-1,1]\). Remark 3.4(4): in dimension four the hypersurfaces need not be diffeomorphic. Theorem 1.6: the moves preserve \(\mathrm{OB}(W,\mathrm{id})\). Example 1.7: for a Weinstein Mazur manifold the open book is the standard sphere. Corollary 1.3 and Theorem 1.8: see Section 4 |

Not read: Eliashberg and Pancholi beyond the excerpt of the setup; Honda and Huang's earlier paper on bypass attachments (arXiv:1803.09142), where the data of a bypass in higher dimensions are defined; Ding, Geiges and van Koert on diagrams for contact five-manifolds; Gompf; Baykur; Akbulut and Matveyev.

## 2. The setup statements

| Statement | Result of the round |
| --- | --- |
| S0, framings do not affect \(H_P\) | Proved: manuscript, Proposition 1.1 |
| S1 | Still an import from memory |
| S2, \(\mathrm{OB}(W,\mathrm{id})\) is the standard sphere for contractible \(W\) | Proof written, resting on the flexible uniqueness theorem as summarized: manuscript, Proposition 2.2. The Morse homotopy is the one of the h-cobordism theorem in dimension six |
| S3, the page neighborhood is convex with halves \(W\) | Proved by a three-line computation: manuscript, Proposition 2.1 |
| S4 | Statement now read at summary level. The one-parameter theorem is for a contact structure on a product \(\Sigma\times[0,1]\), as the challenger of CVX-K1 said |
| S5, S6 | S6 proved: manuscript, Proposition 2.4. S5 follows from S4 and the embedding lemma of 04 |
| S7 | Statement read at summary level: Theorem 1.1.8 of Breen, Honda and Huang, for strongly Weinstein open books. Whether \(\mathrm{OB}(W_P,\mathrm{id})\) is strongly Weinstein was not checked |
| S8 | Unchanged, abstract only |
| S9, the controls are convex in the standard sphere | Proved given S4: manuscript, Proposition 3.1 |

## 3. Three findings

1. **Convexity in the standard contact five-sphere does not use simple connectivity** (S9). The step that does is S2, and by van Kampen's theorem the property it gives, that both sides of \(\Sigma_P\) are neighborhoods of pages, restates simple connectivity.
2. **The hypersurface content of S7 is Wall's theorem.** A positive stabilization adds a two-handle along a knot bounding a disk in the page, so the double of the page gains an \(S^2\)-bundle over \(S^2\) (manuscript, Proposition 3.2). A common stabilization of \(\mathrm{OB}(W_P,\mathrm{id})\) and \(\mathrm{OB}(B^4,\mathrm{id})\) therefore identifies \(\Sigma_P\) and \(S^4\) after the same number of such summands, which holds for every homotopy four-sphere. What the contact statement adds is a common page with two factorizations of one mapping class into Dehn twists.
3. **The bypass moves between Weinstein hypersurfaces are five-dimensional handle calculus.** Clasps and crossing changes move an attaching knot in its homotopy class and double stabilizations change a framing by two. They change the four-dimensional thickening and keep the words of \(P\) and the handlebody \(H_P\). With Weinstein homotopies they give stable Andrews–Curtis moves. This supports the challenger of CVX-K2 for these moves. General bypasses, which do not keep the two halves equal, were not examined.

## 4. A flag

As summarized, Theorem 1.8 of Breen and Christian says, for Weinstein domains of dimension \(2n\ge4\): \(W\times D^2\) and \(W'\times D^2\) are almost symplectomorphic if and only if \(W\) and \(W'\) admit Weinstein handle decompositions related by their moves. Corollary 1.3 says that a contractible Weinstein domain is the positive half of a convex sphere in a Darboux ball. Take \(2n=4\), \(W=W_P\), \(W'=B^4\). The first condition always holds, because both products are the six-ball. The moves preserve the five-dimensional handlebody. So the second condition would give \(H_P\cong B^5\) for every balanced presentation of the trivial group: every presentation sphere would be standard, and with Weinstein homotopies \(P\) would be stably Andrews–Curtis trivial. Both are open problems. The part of the proof visible to the reader works handle by handle over a common subcritical part with homotopic attaching links, which is the situation of one fixed presentation.

The round therefore imports nothing from these two statements in dimension four. It does not conclude that they are wrong: the summary may have lost a hypothesis, for instance on the dimension or on the handle decompositions. Reading them in the primary text is the first task of the next round (CVX-E08).

## 5. The two rules

*Bearing.* Nothing in the round changes the standing of the first unproved implication, the cancellation of the stabilizing handles. The round is a control.

*Negative control.* S2, and with it S3 for the standard sphere and S7, fail on the controls; S9 shows that everything else runs on them.

## 6. Assessment

The contest CVX-K1 stands except for the cutting of an isotopy into products, which was not done. For CVX-K2 the evidence of the round is on the challenger's side. The setup rated the frame's chance as low, and the round lowers it: the first two things the frame was hoped to add both reduce to known smooth statements. The one result that could reverse this is a confirmation of the flagged statements in dimension four.
