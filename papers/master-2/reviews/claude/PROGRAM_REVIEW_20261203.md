# Program review · Which path deserves priority

3 December 2026 (America/New_York); the session began at 22:00 and this file reached the repository shortly after midnight. Assessment prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Claude Cowork session, reasoning effort max as configured, no subagents). It answers the [review request](../../continuation-notes/CLAUDE_PROGRAM_REVIEW_20261203.md), which was prepared at `5e56b101a86c`. Input: the repository at `03d016dfefc3`, with a clean tree when the reading began and when this file was written. The session's context was compacted once. Working notes were kept in a file, and the request, B04, route note 06, AGENTS.md, AVOID.md, E76 and the certificate note E03 were read again afterwards. Nothing was committed and no register was edited.

Evidence labels. *Repo*: a statement of the linked file at the level its owner gives it, which is a paper replay unless Lean is named. *Source*: a published statement; the [source receipt](../../../../references/claude/SOURCE_NOTES_PROGRAM_REVIEW_20261203.md) gives the level at which each was read, and most were read through a summarizing reader. *Here*: derived in this session and replayed by nobody. *Machine*: computed in this session; each entry says whether it proves a finite statement or is a bounded test. *Assessment*: my judgment. No statement of this review is Lean-checked.

## 1. Recommendation

**Pursue first an independent replay of a twisted orbit presentation of the odd order-17 prism.** The presentation was found in this session while testing the two proposals of the request. Its parts, the unconditional one first:

1. *Machine, proof of a finite statement.* The presentation of [Appendix A.2](#a2-marking-and-group), with five generators and nine relators, defines the dihedral group of order 22. GAP's coset enumeration and both enumeration strategies of sympy give 22, GAP's Tietze reduction returns \(\langle b,c\mid b^2,c^2,(bc)^{11}\rangle\), and the epimorphism is verified by hand in A.2.
2. *Here, not replayed.* That group is the orbit-orbifold group of an intermediate circle-action manifold for the **odd** closing of the order-17 prism exterior, the \(a+\mu\) framing that gate 3 left open. It comes from E70's diagram by changing the regular torus. A torus surgery supported away from the section, on the torus over a ring that links the projected section and one strand of the order-two singular knot, twists the projected loop twice around that strand. By [Lemma A.1](#a1-the-framing-exchange) the four-manifold and the section are unchanged up to diffeomorphism and the two framings of the section are exchanged. The lemma has an elementary proof and agrees with Iwase's theorem that a Gluck twist is a torus surgery.
3. *Repo, with 3 replaced by 11.* [E76](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E76_RECOGNITION_TRANSFER.md) recognized the even closing because its orbit group is the odd dihedral group \(S_3\): every loop of degree one is then isotopic to the order-two exceptional orbit, and reverse surgery there is equivariant for both framings. Its proof uses only that the group is dihedral of order \(2p\) with \(p\) odd.

If the three parts survive a replay, the odd order-17 prism sphere is diffeomorphic to \(S^4\). The same words at order eleven give \(D_{18}\), so the opposite framing at eleven would be standard too, subject to E07's marked geometry there. *Assessment:* I think the chain is likely to be correct, and it is not established. It is one session's work, its repository inputs E39, E70 and E76 are paper replays, the published statements were read through a summarizing reader, and nothing in it is formalized.

Why this comes first. It is the only place where the program can reach a decision about a sphere of unresolved type by one bounded packet of its own work. The mechanism is the one that already recognized the even closing, the finite statement is exact, and a failure would be located in one of three named places. It also gives the series that B04 recommends a concrete first operation, one that changes a marked decomposition and reaches a recognition theorem on an unresolved input.

| Rank | Path | Kind | First action | Owner |
| ---: | --- | --- | --- | --- |
| 1 | Twisted orbit presentation of the opposite prism framings, seventeen and then eleven | Recognition of a named sphere | Bounded E replay of Appendix A | SP4-M2CUT; E03 if its owner agrees |
| 2 | The same operation on the prism family, as the first investigation of investigations-3 | Recognition of a family | Only after 1 holds: a general-order diagram and \(D_{2(k+8)}\) by hand | New series; the author decides |
| 3 | Minus-word Miller–Schupp sphere: a witness for \(P_1\to\mathrm{AK}(3)\) | Recognition, conditional on a reported equivalence | Source recovery only | Set 02 |
| 4 | Signed #75 | Counterexample | One computation, and only with a stated reason | Set 02 and the obstruction owner |
| 5 | Universal recognition by pole forms or finite-volume repair | General proof | Proposals that pass both controls first | Master |

**One recommended next decision for Edward:** authorize the replay of Appendix A as the next bounded packet of SP4-M2CUT, before any further work on a B03 placement, and decide on investigations-3 from its return.

## 2. What the two masters established

*Repo, from the [second-series assessment](../SECOND_SERIES_RESULTS_20261203.md), the [formal edition](../../../../formalization/investigations-2/README.md) and my reviews of 26 and 27 November.*

- **First master.** The conjecture is equivalent to entry into the positive-Yamabe band of subcritical chiral energy together with recognition there. Neither half has been obtained on a type not already known to be standard.
- **Second master.** On each conformal class the pole forms make a three-dimensional space. One zero-free member recognizes the standard smooth sphere. Existence of a zero-free member on every smooth type is open, and the minimized zero-circle count would be one on an exotic type. An exact end can be repaired under a finite-volume hypothesis on the same form taming the same smoothly extending positive almost complex structure. The assessment notes that the known local models also work on controls with nontrivial fundamental group.
- **Named inputs.** Gate 3 retains standardness of both order-seven closings by the primary theorem of Jabłonowski's preprint and of the \(a\)-framings at eleven and seventeen by replayed transfers, with the opposite original framings open. The minus-word Miller–Schupp presentation is identified with the symmetric \(P_1\). The signed #75 knot bounds a smooth disk in its coordinate puncture and has the unknot's LEO class. Every integer fourth-band twist fails the original-belt singleton test.
- **Lean.** The formal register reports, for R16, a root build of 13,093 jobs with public-type and axiom audits. These cover certificates and local statements. [B04](../M2CUT_LOCAL_TRANSFER_20261203.md) states that the M2CUT round has no Lean verification. I read the formal README and the entries R16 to R11 of its [03 register](../../../../formalization/investigations-2/research-progress/03_REGISTER.md), and built nothing.

*Assessment.* Both masters are reformulations with the recognition half proved on paper and the existence half open. In the terms of AGENTS.md they have not changed the standing of the conjecture on any input. What the program has changed is the status of named inputs, and every such change so far has been a recognition by topology.

## 3. Three separate judgments

**A general proof.** *Assessment.* No route in the repository has an input that the topology of an arbitrary homotopy four-sphere supplies. The request asks for one. I do not have one that survives the two controls of [AVOID.md](../../../../AVOID.md) entry 2. What an arbitrary homotopy sphere offers is simple connectivity, standardness after stabilization (entry 13), and a standard product with a line (the last two from memory). The pole-space existence, the local repair theorem and the local contractions hold on the Poincaré-spin and Higman controls as well, so the step at which simple connectivity enters has not been located. For the finite-volume route the missing construction must control the same form taming the same smoothly extending positive \(J\) on the [residual disk](../../continuation-notes/SIGNED_N2_RESIDUAL_DISK_20261202.md), and a success on the named sphere would still leave existence on arbitrary input. I would give this route no lead time now. A proposal qualifies when it names the step that fails on both controls and says how the datum it needs will be computed.

**Recognition of one named sphere.** *Assessment.* This is where the next decision has the best ratio of value to cost. The odd order-17 prism has a candidate recognition (Section 1). The minus-word Miller–Schupp sphere is standard if a reported equivalence holds, and what is missing is its witness (Section 5, path 3).

**A possible counterexample.** *Assessment.* No specimen in the program has a positive reason to be exotic. If the replay of Appendix A holds, the odd prism leaves the list. On signed #75 the only route is ordinary nonsliceness of the 28-crossing knot \(J\), and its whole LEO class is the unknot's ([handoff](../../research-progress/handoffs/TO_OBS_MDW_ESD_M2C_SIGNED_75_20261203.md)). An obstruction would have to lie outside that class, for example in an invariant of a cable or in a different link homology, and nobody has named a feature of this diagram that should make one nonzero. Named candidates of this kind that were resolved in the past were resolved as standard (from memory: the Akbulut–Kirby sphere and many Cappell–Shaneson spheres). I agree with note 06 that one computation is justified only after that feature is stated.

## 4. The odd prism: the two proposals and a replacement

**Proposal 1, the outer three-torus.** *Here; details in [Appendix B](#appendix-b-the-outer-three-torus).* Write \(\Sigma_s=E\cup_{T^3}N_s\), with \(E\) the complement of the regular torus neighbourhood and \(N_s\) that neighbourhood after the circle surgery. \(N_s\) is a neighbourhood of two spheres meeting twice, the belt sphere and the compressed sphere. The loops \(a\) and \(\mu\) span the kernel of \(H_1(T^3)\to H_1(N_s)\), and the spin structure of \(N_s\) marks which of their mod-two classes bound: \(\mu\) and \(a+s\mu\). A comparison of the odd and even closings that keeps both pieces therefore needs a self-diffeomorphism of \(E\) carrying \(\{\mu,a+\mu\}\) to \(\{\mu,a\}\) modulo two. If it preserves the slope \(\mu\) it extends over the mapping torus and identifies the even intermediate \(W_0\), whose group is virtually cyclic, with an odd \(W_j\), whose orbit group is infinite by [E74](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E74_ALL_SLOPES.md) and E70. That is impossible. A map moving the slope \(\mu\) would identify the mapping torus with a different torus surgery of itself, and nothing in the geometry suggests one. This agrees with the PHI obstruction and with the [B03 replay](../../research-progress/handoffs/RETURN_M2CUT_B03_REPLAY_20261203.md). The answer to "which boundary map has a geometric reason to extend" is that the odd twist extends over neither piece as it stands. It does extend after the outer piece is changed: the odd closing of \(E\) is the even closing of \(E'\), where \(E'\) is \(E\) after one multiplicity-one torus surgery inside it (Lemma A.1). The cut moves because the torus moves.

**Proposal 2, the framed circle in \(W_1\).** *Assessment.* The orbit group of \(W_1\) is \(C_4*_{C_2}D_{14}\), the fibre is a sum of two lens spaces exchanged by the monodromy, and \(\delta^4\) is not central ([lens-sum reduction](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/ODD_LENS_SUM_REDUCTION.md)). So \(\delta\) is not isotopic to an orbit, and no equivariant cap is available there. A relative Kirby diagram would then have to be simplified completely by hand, and the proposal names no first move. That is the pattern of AVOID.md entry 35. The useful part of the proposal is its last sentence, that a simplification may move the outer torus. The replacement does this in a controlled way: it chooses an intermediate whose orbit group is finite, where \(\delta\) is isotopic to the order-two orbit and no diagram is needed.

**The replacement.** *Here.* On a fixed regular torus the parity of the slope is the framing, and E74 exhausted that family. The orbifold homotopy class of the projected section contains other loops. Twisting the loop twice around a strand of the order-two locus is realized by a torus surgery that leaves the four-manifold and the section unchanged up to diffeomorphism, shifts the base slope by two, and exchanges the framings once. In the twisted chart an even slope is the odd framing. A scan of such twists on E70's diagram, seventeen ring placements in all, found one ring for which the slope \(a+2\mu\) has orbit group \(D_{22}\).

## 5. The paths

### Path 1 · Twisted orbit presentation of the opposite prism framings

- **Specimen.** The \(a+\mu\) closing of the order-17 prism exterior, one sphere. Its companion at order eleven uses the same words.
- **First missing implication.** Independent confirmation of three items: Lemma A.1 in the actual \((a,\mu,f)\) chart; that the ring of A.2 bounds a disk meeting the projected section once and the singular knot once on E70's diagram, with group \(D_{22}\) at slope \(a+2\mu\); and E76's dihedral argument with 3 replaced by 11.
- **Positive reason.** The recognition mechanism has already worked on this exterior. The lemma is elementary and has the framing rule of E76 as its special case. The finite statement has two independent derivations of the presentation and two independent enumerations. The same ring gives \(D_{2(k+8)}\) on the certificate family for \(k=1,3\), where the geometry is checked, and for the extrapolated words at \(k=5,7\).
- **Smallest discriminating test.** A reader who has not seen the scripts redraws the ring on E70's figure from A.2, writes the Wirtinger words, and derives the group at \(a+2\mu\) by hand in the style of [E03](../../../investigations-2/05_certificates/notes/E03_MARKED_SWEEP.md). \(D_{22}\) confirms. Any other group reverses the ranking.
- **Success would establish** that both original prism framings at seventeen are standard, and at eleven after the same check, which closes the open framings of gate 3. It would also give a verified operation that changes a marked decomposition on an input that was unresolved. **Failure would establish** an error in one named place. An error in the diagram or its marking would also bear on the inputs of the even recognition.

### Path 2 · The operation on a family, as investigations-3

- **Quantifier.** Every prism order \(d=3k+8\) with \(k\) odd and positive, and after that every fibred two-knot in a homotopy sphere whose closed monodromy is periodic without fixed points.
- **First missing implication.** The marked orbit diagram for general \(d\). The repository has it at eleven and seventeen. Then the upper bound \(|G'|\le 2(k+8)\) by hand for all \(k\); the epimorphism onto \(D_{2(k+8)}\) holds for every \(k\) by the hand computation of A.2.
- **Positive reason.** *Machine, proof of finite statements about the extrapolated words:* orders 18, 22, 26, 30 at \(k=1,3,5,7\).
- **Smallest test.** Derive the diagram at \(d=23\) by the method of E02 and check \(D_{26}\).
- **Success** would recognize both Gluck twins for an infinite family of homotopy spheres. It would say nothing about an arbitrary homotopy sphere. **Failure** restricts the result to the checked orders.

### Path 3 · The minus-word Miller–Schupp sphere

- **Specimen.** The outward boundary for \(P=\mathrm{MS}(2,yx^2y^{-1}x^{-2})\), set 02.
- **First missing implication.** An exact trajectory, or a verified intermediate identity, from the symmetric \(P_1\) to \(\mathrm{AK}(3)\). Carreras supplies \(P\leftrightarrow P_1\) in 36 packaged moves, and Gompf's thickening handles the endpoint ([E17 audit](../E17_N2_SOURCE_AUDIT_20261129.md), [note 06](../../brainstorm/notes/06_ROUTE_SELECTION_AFTER_SERIES_TWO_20261203.md)).
- **Positive reason.** The primary report states the equivalence. The other half of the chain was recovered from an author's artifact in the same way.
- **Smallest test.** A request to the authors for the trajectory with its conventions, or a check of a new public ledger. The replay is mechanical.
- **Success** makes this sphere standard, unmarked. **Failure to recover** establishes nothing. E17 records public reports of exhaustive exclusion through total length 32, with 33 advertised, in a 14-move graph; it did not verify them. If they are right, a short path does not exist in that graph, so a search is not the cheap test. *Assessment:* I rank this below the prism because note 06's first choice waits on a source and gives the lead nothing to do. B51 stays as note 06 left it, open on a drawn first move.

### Path 4 · Signed #75

- **Specimen.** The sphere of the signed #75 presentation with boundary knot \(J\).
- **First missing implication.** \(J\) is not smoothly slice in the ordinary four-ball.
- **Positive reason.** None has been stated. The LEO class is the unknot's.
- **Smallest test.** One invariant outside that class, chosen for a stated feature of the diagram.
- **Success** would disprove the conjecture. **A zero** would retire one more invariant and no specimen.

### Path 5 · Universal recognition

- **Quantifier.** Every homotopy four-sphere.
- **First missing implication.** A zero-free pole form, or matching taming data, produced from the topology of the input.
- **Positive reason.** None that passes the controls.
- **Smallest test.** State the conclusion of the proposed step without its proof and ask whether it holds on the Poincaré-spin and Higman controls by any means (AVOID.md entries 2 and 3).
- **Success** on a named sphere would still need existence on arbitrary input.

## 6. What would reverse the ranking

- A replay that finds the ring meeting the singular knot differently, a different group at \(a+2\mu\), or an error in Lemma A.1. Path 1 then falls. I would allow one more bounded scan over loops in the same orbifold homotopy class, with a fixed number of candidates, and then stop.
- A witness for \(P_1\to\mathrm{AK}(3)\). Replay it at once, whatever else is running.
- A named feature of \(J\) with a computable invariant outside the LEO class. That raises path 4 above path 2.
- An input available on every homotopy sphere that fails on both controls. That raises path 5 above everything except a decision already in hand.

**The one test that could change the decision** is the smallest test of path 1: the ring redrawn from A.2 on E70's figure and the group at \(a+2\mu\) derived by hand.

## 7. Investigations-3

B04 recommends a new series for recognition by changing a marked decomposition, with the framed-annulus exchange as its operation. *Assessment.* That exchange has been realized on the prism and has not yet recognized anything, and B04 itself makes a new target conditional on a standard placement that is absent. I would open the series on these conditions:

1. the replay of Appendix A holds at order seventeen;
2. Lemma A.1 is written with its hypotheses and its controls: the case of a regular disk, which must reproduce the framing rule of E76, and the positive three-twist-spun trefoil of B04, where Fukuda's standardization is known;
3. a second unresolved input is realized, the opposite framing at eleven or the diagram at twenty-three.

Its first investigation should then be twisted orbit presentations: for a fixed-point-free circle action and a section over a regular loop, describe the loops in the orbifold homotopy class of the projection, the framing parity each one carries, and the slopes at which the orbit group is finite. B04's annulus exchange, its compressed-cut obstruction and the PHI obstruction belong to its charter: they say what a change of cut on a fixed torus can and cannot do. If the replay fails, I would not open the series.

## 8. The result I would build on in any case

The marked orbit diagram with the two-stage equivariant surgery and the exceptional-orbit recognition: [E39](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md), [E70](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E70_EQUIVARIANT_SURGERY.md) and E76, with the certificate practice of E03. It is the one piece of the program that has taken an input of unresolved type to the standard sphere by a mechanism, it is computable, and its inputs can be checked independently: this session reproduced its groups from the printed words and its crossing table from coordinates.

## 9. Dependencies and ownership

- **B03** stays with its lead. The candidate of Appendix A is not a placement of the native odd compressed sphere. It removes the need for one, and it is returned to the owner with its marking and first test in A.2 and A.5. The absent placement remains a dependency of any route that keeps the native cut.
- **E03** is reserved by the request for a complete smooth comparison with its cap restrictions. Appendix A.4 lists what that comparison is here. Whether E03 becomes the replay is the owner's and Edward's decision.
- **Set 02** keeps the Miller–Schupp endpoint and the #75 packets.
- This session wrote this review, a [numerics folder](../../numerics/claude/program_review_20261203/README.md), a source receipt with four bibliography records and one index paragraph, and an entry for its chat in the Claude registry of the second master: a record, or an awaiting-capture line if the browser route was unavailable. It wrote in no register.

## 10. Limits of this review

- Read in full: the request and its start list, the second-series assessment, note 06, B04, the 03 overview, plan and progress, the trefoil and prism note, the B03 replay, the E17 audit, the #75 handoff, the residual-disk note, the B51 handoff and the PHI return. In the tube child: the README and register, the marked-prism and framings notes, the lens-sum reduction, E70, E76, E88 and E89, and of E74 the header and its concluding statement. E39 was not opened. In the certificate branch: note E03 and the register lines for eleven. For the fifteen investigations and eighteen children I relied on the second-series assessment and did not follow most owner links.
- The published sources were read through a reader that summarizes. Iwase's paper was seen only as an abstract; the statement used was taken from Naylor and Schwartz's account and rederived. Jabłonowski's Propositions 8.4, 8.7 and 8.8 were read as statements. Novelty was not established: the session's search met order seventeen in none of the lists of prism-fibred two-knots in \(S^4\) that it saw, and that is not a literature review.
- The scan of rings was bounded: seventeen placements, nine around the plus strand and eight around the minus strand, both signs of the ring slope, even filling slopes up to 10 in absolute value (8 in the later runs), 60,000 cosets. "No finite group found" for the rings around the plus strand is a bounded test.
- The session ran for about two and a half hours, with one compaction of its context and one restart of its cloud workspace after the computations had been saved. Nothing here was read by a second model or by a person.

## Appendix A. The candidate recognition

Notation is that of E76: \(V\) is the period-six mapping torus of the prism manifold \(S^3/(Q_8\times C_{17})\) with its suspension circle action, \(O\) its orbit orbifold with order-two singular knot \(\kappa\), \(\ell\subset O\) the regular loop under the actual section \(C\), \(T\) the torus over \(\ell\), and \(S^1_a\times D^2_\mu\times S^1_f\) the chart around \(T\) with \(C=S^1_a\times\{0\}\times\{1\}\). \(\Sigma_s\) is the surgery on \(C\) whose framing turns \(s\) times in the \(\mu\)-plane; it depends on \(s\) modulo two. \(W_s\) is the intermediate manifold over the filled orbifold \(O(a+s\mu)\), and \(\Sigma_s\) is a framed surgery on its reverse circle \(\delta\).

### A.1 The framing exchange

**Lemma.** *Here.* Let \(V\) be an oriented four-manifold, \(C\subset V\) an embedded circle and \(H\cong S^1\times D^2\) an embedded solid torus meeting \(C\) transversally in one point. Let \(T'=\partial H\), let \(m\) be the meridian of \(T'\) in \(V\), and let \(c'\subset\partial\nu(T')\) be the push-off into \(H\) of the curve on \(T'\) that bounds a disk of \(H\). Let \(V'\) be \(V\) with \(\nu(T')\cong T^2\times D^2\) removed and reglued so that \(\partial D^2\) goes to \(m+\varepsilon c'\), \(\varepsilon=\pm1\). Then there is a diffeomorphism \(\Phi\colon V'\to V\) that is the identity outside a neighbourhood \(S^1\times B^3\) of \(H\), fixes \(C\), and carries each normal framing of \(C\) to the other one. Hence each framed surgery on \(C\subset V'\) is diffeomorphic to the surgery on \(C\subset V\) with the other framing.

*Proof.* Write the neighbourhood as \(S^1\times B^3\) with \(B^3=D^2\times[-1,1]\), \(H=S^1\times D^2_r\times\{0\}\) and \(T'=S^1\times U\), where \(U=\partial D^2_r\times\{0\}\) is an unknot in \(B^3\). Then \(m\) is the meridian of \(U\) and \(c'\) is its Seifert longitude \(\lambda\) in one slice, so \(V'\) is \(V\) with \(S^1\times B^3\) replaced by \(S^1\) times the \(\varepsilon\)-surgery on \(U\). Let \(\tau\) be the twist of \(B^3\setminus\nu(U)\) along the disk \(D^2_r\times\{0\}\): cut along the disk, turn once, reglue. It is the identity near \(\partial B^3\) and, for the direction of turning fixed by \(\varepsilon\), it carries \(m+\varepsilon\lambda\) to \(m\). So \(\mathrm{id}\times\tau\) extends over the surgery solid tori to \(\Phi\). Isotope \(C\) so that it meets the neighbourhood in \(\{\theta_0\}\times\{0\}\times[-1,1]\). The twist fixes this axis pointwise and turns its normal planes through one full turn as the axis crosses the disk. A normal framing of \(C\) is therefore changed by one full rotation in a plane, which is the generator of \(\pi_1SO(3)\). \(\square\)

*Source.* The statement agrees with Iwase's theorem as quoted by Naylor and Schwartz (their Theorem 1.9): a Gluck twist along a sphere is a multiplicity-one logarithmic transformation on any stabilization of it. Here the sphere is the belt sphere of the surgery on \(C\), and \(T'\) is that sphere with a tube whose meridian is \(c\). The proof above does not use the theorem.

**Equivariant form.** *Here.* Let \(V\) carry a smooth effective circle action without fixed points, \(\ell\) a regular loop, \(C\) a section over \(\ell\), and \(D'\subset|O|\) an embedded disk that meets \(\ell\) transversally once, meets the singular locus transversally in at most one point, where the isotropy has order \(b\) (put \(b=1\) if there is none), and has boundary \(\beta'\) in the regular stratum away from \(\ell\). Then \(H=\pi^{-1}(D')\) is a solid torus meeting \(C\) once, and its meridian projects to \(\beta'\) with degree \(b\). The class \(m+\varepsilon c'\) and the fibre span a primitive sublattice of \(H_1(T^3)\), so the regluing can be made equivariant, free on the new piece. The action on \(V'\) agrees with the old one elsewhere, and its orbit orbifold \(O'\) is \(O\) after surgery on \(\beta'\) with slope \(m_{\beta'}+\varepsilon b\,\lambda_{D'}\), where \(\lambda_{D'}\) is the longitude induced by \(D'\). The chart around \(T\) is untouched. By the lemma, for every \(s\),
\[
 \Sigma_s(V')\ \cong\ \Sigma_{s+1}(V),
\]
where the left side is the two-stage reverse surgery over \(O'(a+s\mu)\). The local model of E76 applies to \(V'\) word for word, because it uses only the chart, the regular loop and a fixed-point-free effective action.

Two cases. For \(b=1\) the disk is a meridian disk of \(\ell\), the surgery replaces \(a\) by \(a\mp\mu\), and the statement is E76's rule that the framing is \(s\) modulo two. This is the control. For \(b=2\) the base slope shifts by two and the framing changes once, so on the twisted loop an even slope is the odd framing. For odd \(b\) the slope shifts by an odd number and the framing changes once, so the framing is still the parity of the slope read in homology and the other framing is not reached. This is why the order-two locus matters.

### A.2 Marking and group

*Repo.* E70 gives an eight-crossing projection of the quotient tangle with its attachments: a circle \(F\) filled with relation \(F^3=\lambda_F^2\), the circle \(L=\ell\), and two arcs of \(\kappa\) with bottom meridians \(b\) (the plus strand) and \(c\) (the minus strand), with a corner relation that closes the tangle. With \(b_1=LbL^{-1}\), \(b_{\rm top}=Fb_1F^{-1}\), \(c_{\rm top}=FcF^{-1}\), \(\lambda_F=c^{-1}b^{-1}L^{-1}\), \(\lambda_L=b_1^{-1}F^{-1}\), the group of \(O(a+s\mu)\) has the relations \(b^2=c^2=1\), \([F,\lambda_F]=[L,\lambda_L]=1\), \(F^3=\lambda_F^2\), \((bb_{\rm top})^2(c_{\rm top}b_{\rm top})^{-3}=1\) and \(L^{s-1}\lambda_L=1\).

*Here.* **The ring.** In E70's projection the left side of the circle \(L\) and the minus strand are adjacent, in the region inside \(F\) and outside \(L\). Let \(D'\) be a thin disk, vertical to the projection plane, around a segment joining these two strands at the height of the centre of \(L\). It meets \(L\) once, on the arc that carries E70's generator \(L\), and \(\kappa\) once, on the arc that carries \(c\), and it is disjoint from \(F\) and from the plus strand. Let \(z\) be the meridian of \(\beta'=\partial D'\), with the lower side of the ring over both strands. Then \(L\) and \(c\) become \(L_{\rm hi}=z^{-1}Lz\) and \(c_{\rm hi}=z^{-1}cz\) above the ring, \(c_{\rm top}=Fc_{\rm hi}F^{-1}\), \(\lambda_L=z\,b_1^{-1}F^{-1}\), and \(\lambda_Z=L_{\rm hi}c_{\rm hi}\) is the longitude induced by \(D'\).

**The group.** Surgery on the ring with slope \(z\lambda_Z^2\) and filling of \(L\) with slope \(a+2\mu\) give
\[
G'=\Bigl\langle F,L,b,c,z\ \Bigm|\ b^2,\ c^2,\ [F,\lambda_F],\ [L,\lambda_L],\ [z,\lambda_Z],\ F^3\lambda_F^{-2},\ (bb_{\rm top})^2(c_{\rm top}b_{\rm top})^{-3},\ z\lambda_Z^{2},\ L\lambda_L\Bigr\rangle .
\]

*Machine, proof of a finite statement.* \(|G'|=22\) and \(G'\cong D_{22}\). The images of \(b\) and \(c\) are distinct reflections, \(F\) is trivial, and \(z\) has order eleven.

*Here, by hand.* In \(D_{22}=\langle B,C\mid B^2,C^2,(BC)^{11}\rangle\) put \(R=BC\) and send \(F\mapsto1\), \(L\mapsto BR^2\), \(b\mapsto B\), \(c\mapsto C=BR\), \(z\mapsto R^2\). Then \(L_{\rm hi}=BR^6\), \(c_{\rm hi}=BR^5\), \(\lambda_Z=R^{-1}\), so \(z\lambda_Z^2=1\). Next \(b_1=BR^4\) and \(\lambda_L=R^2\cdot BR^4=BR^2=L^{-1}\), so \(L\lambda_L=1\). Also \(\lambda_F=BR\cdot B\cdot BR^2=BR^3\) is an involution, so \(F^3\lambda_F^{-2}=1\). Finally \(bb_{\rm top}=R^4\) and \(c_{\rm top}b_{\rm top}=BR^5\cdot BR^4=R^{-1}\), so the corner relator is \(R^{8}R^{3}=1\). With corner exponent \(-k\) in place of \(-3\) the same computation gives \(R^{8+k}=1\), an epimorphism onto \(D_{2(k+8)}\) for every \(k\).

**Signs.** The lemma allows either sign of the ring slope. With the conventions of the scripts the finite group occurs at \(z\lambda_Z^{2}\), and \(z\lambda_Z^{-2}\) gave no finite group in the range tested. A replay with mirrored conventions should find it at its other sign. The filling relation \(L^{s-1}\lambda_L\) is E70's; reversing the sign of \(\mu\) replaces \(s\) by \(2-s\) and keeps parity.

### A.3 Recognition

*Repo, with 3 replaced by 11.* \(\Sigma_2(V')\) is the odd closing by A.1, so it is a homotopy sphere, and it is a framed surgery on the reverse circle \(\delta'\) of the intermediate \(W'_2\) over \(O'(a+2\mu)\), whose orbit group is \(D_{22}\). The order-two orbit over \(\kappa\) survives, since \(b\) and \(c\) map to reflections. E76's argument then runs as follows. \(H_1(W'_2)=\mathbb Z\). The principal orbit has degree \(\pm2\) because \(D_{22}^{\rm ab}=C_2\), and the order-two orbit has degree \(\pm1\). The commutator subgroup of \(\pi_1(W'_2)\) is \(C_{11}\), a degree-one element acts on it by inversion, and squaring permutes \(C_{11}\), so all elements of degree one are conjugate. Hence \(\delta'\) is isotopic to the order-two orbit, the surgery is equivariant for both framings, and the result is \(S^4\) by the classification of circle actions on simply connected four-manifolds as E76 cites it. *Source.* Jabłonowski's Proposition 8.8 states this for a dihedral base of order \(2p\) with \(p\) odd and an exceptional orbit of isotropy two; it was read as a statement only.

At order eleven the group is \(D_{18}\). Nine is odd and squaring permutes \(C_9\), so the argument is the same.

### A.4 The checks the request asks for, on this candidate

| Item | Status |
| --- | --- |
| Group | \(D_{22}\) for the base. The total group is \(C_{11}\rtimes\mathbb Z\) with inversion, virtually cyclic, by E76's argument. |
| Positive meridian | \(\delta'\) has degree one and is conjugate to the order-two orbit oriented with degree one. |
| Framing | Lemma A.1: the even slope \(a+2\mu\) of the twisted chart is the odd framing of the original section. The recognition covers both framings of \(\delta'\) in any case. |
| Smooth comparison with inverse | \(\Phi=\mathrm{id}\times\tau\) on \(S^1\times B^3\), identity elsewhere; its inverse is the opposite twist. |
| Cap charts | \(\Phi\) is the identity on the chart around \(T\) outside the neighbourhood of \(H\); inside it turns the surgery framing once along an arc of \(C\). The cap \(D^2\times S^2\) is glued in the turned framing. |

### A.5 What was computed, and what was not checked

All computations are in the [numerics folder](../../numerics/claude/program_review_20261203/README.md), which reruns from its own directory. GAP 4.12.1, Python 3.13 and sympy 1.14, in the session's cloud workspace.

| Check | Result | Kind |
| --- | --- | --- |
| E70's words with the tube restored | Order 816, `SmallGroup(816,104)`, equal to the abstract extension of \(C_6\) by \(Q_8\times C_{17}\) | Proof of a finite statement |
| The class of \(\ell\) there | Order 12; its sixth power is the central involution of \(Q_8\); it inverts \(C_{17}\) and acts on \(Q_8\) with order three | Proof of a finite statement; a necessary condition on the marking |
| E70's fillings | \(S_3\) at \(s=0\); relators \(c^2,(L^{-1}c)^4,(L^{-1}cL^{-1})^7\) at \(s=1\); abelianizations of order \(2\lvert 3s-1\rvert\) for \(\lvert s\rvert\le4\) | Agreement with E70 and E03 |
| Wirtinger engine from coordinates | Reproduces E70's eight crossings and both longitudes | Test of the engine on one diagram |
| Ring with the tube restored | Order 816, the same group, for ring slopes \(-3\) to \(3\) | Proof of finite statements; a necessary condition on the ring words |
| Twisted group at \(a+2\mu\) | 22 by GAP, 22 by sympy with two strategies; Tietze form; explicit images | Proof of a finite statement |
| Hand-written ring words against the engine | The same group, and \(D_{22}\) for the ring of A.2 and seven shifted, thinned or mirrored placements of it | Two derivations of one presentation |
| Other rings | No finite group at ring slopes \(\pm2\) and even \(s\) with \(\lvert s\rvert\le10\) (\(\lvert s\rvert\le8\) in two runs) for nine rings around the plus strand | Bounded test, 60,000 cosets |
| Family | \(D_{18},D_{22},D_{26},D_{30}\) at \(k=1,3,5,7\) | Finite statements about words; geometry checked in the repository only at \(k=1,3\) |

Not checked: that E70's diagram is the orbifold of the marked section, beyond the two necessary conditions above (E39, on which it rests, was not opened); the primary text of any published source; which lens space with group \(C_{11}\) occurs in the twisted intermediate. E76 was read, its dihedral argument was rederived, and its local model agrees with a derivation of the two-stage surgery made here before reading it; that is one reader's agreement and no replay. An error is most likely to sit in the diagram or its marking, less likely in the ring words, and least likely in the lemma.

### A.6 Predictions for the replay

Written before any replay. (1) The hand derivation gives \(D_{22}\). (2) The twisted intermediate is the mapping torus of an involution of a lens space whose group has order eleven, as E76's last paragraph gives for \(S_3\) with order three. (3) The same ring at order eleven gives \(D_{18}\). (4) A replay with mirrored crossing conventions finds the finite group at the other sign of the ring slope. (5) On the positive three-twist-spun trefoil the lemma is consistent with Fukuda's reconstruction.

A request the owner can adapt:

> Replay Appendix A of papers/master-2/reviews/claude/PROGRAM_REVIEW_20261203.md without using its scripts. First prove or refute Lemma A.1 and its equivariant form in the actual \((a,\mu,f)\) chart of E76, including the case \(b=1\). Then draw the ring of A.2 on E70's eight-crossing projection, write the Wirtinger words, and derive the group at slope \(a+2\mu\) by hand with a signed table as in E03. Then check each use of the number three in E76's dihedral section at eleven. Return the first failed identity, or the three confirmations with the lens space identified.

## Appendix B. The outer three-torus

*Here.* Let \(E=V\setminus\nu(T)\) and \(N_s=\nu(T)\) after surgery on \(C\) with slope \(a+s\mu\), so \(\Sigma_s=E\cup N_s\) along \(T^3\) with basis \((a,\mu,f)\).

1. \(N_s\) is a regular neighbourhood of the belt sphere and the compressed sphere \(S_T\), which meet in two points of opposite sign. \(H_1(N_s)=\mathbb Z\), generated by \(f\), and the kernel of \(H_1(T^3)\to H_1(N_s)\) is \(\langle a,\mu\rangle\).
2. Take curves linear in \(T^3\) with their linear framings. The two spin structures of \(N_s\) induce the same structure on each curve of \(\langle a,\mu\rangle\). The induced structure bounds on \(\mu\) and on \(a+s\mu\), which bound disks, and does not bound on \(a+(s+1)\mu\). Every diffeomorphism of \(N_s\) preserves this function on \(\langle a,\mu\rangle/2\). *Source, as a pointer:* this is the quadratic form of the standard torus in Montesinos's work on twins.
3. A diffeomorphism \(\Sigma_1\to\Sigma_0\) preserving both pieces restricts to \(\psi\colon E\to E\) whose boundary map preserves \(\langle a,\mu\rangle\) and carries \(\{\mu,a+\mu\}\) to \(\{\mu,a\}\) modulo two.
4. If \(\psi(\mu)=\pm\mu\), then \(\psi(a)=\pm a+j\mu\) with \(j\) odd, and \(\psi\) extends to a diffeomorphism of the torus surgeries \(W_0\to W_{\pm j}\). The group of \(W_0\) is virtually cyclic because \(G_0=S_3\). The group of \(W_{\pm j}\) is not, because it maps onto the infinite group \(G_{\pm j}\) with infinite central kernel (E74 for odd \(s\ne-1\), E70 for \(s=-1\)). So no such \(\psi\) exists.
5. Otherwise \(\psi\) moves the slope \(\mu\), and \(V\) would be diffeomorphic to its own surgery along \(T\) with a slope \(pa+q\mu\ne\pm\mu\). I know no reason for this and did not exclude it.
6. Lemma A.1 replaces the search for \(\psi\): with \(E'=V'\setminus\nu(T)\), one has \(\Sigma_{s+1}=E\cup N_{s+1}\cong E'\cup N_s\).

## Addendum, 4 December 2026 · Whether to open investigations-3 as a fresh start

Added in the same session, after the review above was returned, in answer to Edward's question whether a third series is worth starting once the odd order-17 prism has been checked, and whether it should start fresh from the most useful components of the earlier investigations. Everything here is *Assessment* unless marked. The published statements were read as abstracts and search excerpts only; the [source receipt](../../../../references/claude/SOURCE_NOTES_PROGRAM_REVIEW_20261203.md) has an addendum for them.

**Answer.** Yes, after the replay, and as a fresh start organized around one object instead of one method. The two series were organized by method, chiral energy and then pole forms, and their universal halves ended at reformulations. Every change in the status of an input came from topology, and those changes share a form: the homotopy sphere is a reverse surgery on a circle in an intermediate four-manifold whose structure is known. A circle in a four-manifold is determined up to isotopy by its homotopy class, and it has two framings. Recognition then has two parts, a computation in the group of the intermediate and a move that changes the intermediate. Section 7 named one instance of this as the first investigation. The object is the better charter.

**What the object covers.**

- The prisms. The intermediate carries a circle action, and the move is the torus twist of Lemma A.1.
- Presentation spheres such as the Miller–Schupp one. The intermediate is a connected sum of copies of \(S^1\times S^3\), the circles are the relators, and the moves are handle slides, that is Andrews–Curtis moves. The slide calculus of [05 in the first series](../../../investigations-1/05_collar_deformation_and_surgery/README.md) is the symmetry calculus of this intermediate.
- *Source.* The Cappell–Shaneson spheres, which are the homotopy spheres containing a two-knot fibred by punctured three-tori. Gompf related spheres of different matrices by logarithmic transformations in fishtail neighbourhoods and gave an example in which a Gluck twist is undone in that way. Kim and Yamada confirmed Gompf's conjecture for traces from \(-64\) to \(69\). Cha and Kim, who showed that Calegari's spheres are standard, describe the general Cappell–Shaneson question as open in 2024. So Lemma A.1 has a published relative: its novelty is lower than the review assumed, and my confidence in the mechanism is higher.

**The kit, by link and not by copy.**

1. E39, E70, E76 and Appendix A.
2. The certificate practice of E03, with Lean for the finite statements and a ledger of the cited geometric theorems.
3. The slide enumeration and mixed-cut recognition of 05 in the first series.
4. B04's annulus exchange with the PHI and B03 obstructions, as the record of what a fixed cut cannot do.
5. AVOID.md and the two controls, as the entry filter.

The pole-form recognition theorem stays as the statement of the universal problem. The analytic lines stay closed until an input passes both controls.

**Ladder.** The prisms at seventeen and eleven, replayed. Then the prism family. Then one calibration with a known answer: reproduce one of Gompf's identifications in the series' own calculus. Then one input of open status.

**Limits.** This is a program about classes of homotopy spheres. It contains no route to the universal statement, and reverse surgery in a structured intermediate is not known to reach every homotopy sphere. The classes are the ones in which the historical candidate counterexamples live, so each class settled removes candidates, and a class in which every such move is obstructed for a structural reason would be a better candidate than any now in the repository. If work on classes is outside the aim, the series should wait for an input to the universal statement that passes both controls. I do not have one.

**If the replay fails.** Consolidate anyway, around item 3 and the Miller–Schupp witness, and do not open a recognition series on the prism.

## Second addendum, 4 December 2026 · Finiteness and classification by levels

Added in the same session, in answer to Edward's question whether the classes of homotopy spheres are finite, so that they could be classified. *Assessment* and standard facts from memory, except the census statements, which are *Source* and were read as abstracts and search excerpts only (Section 7 of the source receipt).

1. The number of smooth homotopy four-spheres is not known to be finite. One, finitely many and infinitely many are all open. The families named in the first addendum are construction families: each is infinite, they overlap, and they are not known to contain every homotopy sphere. There is no finite list of classes to exhaust.
2. Finiteness does hold level by level once a complexity is bounded. Only finitely many closed four-manifolds have a triangulation with at most \(n\) pentachora, and the PL and smooth categories agree in dimension four. *Source.* Burke, Burton and Spreer classify the PL types of all triangulations with at most six pentachora, except that those homeomorphic to the four-sphere fall into at most four PL types, which they expect to be standard. Faber and Murphy's preprint of October 2026 reports that the one unresolved sphere with four pentachora is standard, by finding a marked two-sphere in it whose exterior leads to a Cappell–Shaneson filling. The [reference index of 09/02](../../../investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/references/README.md) already holds that preprint, with a fuller reading by its owner, and treats a path of Pachner moves as a certificate.
3. Classification level by level is not a proof. There are infinitely many levels, no theorem bounds the size at which a counterexample would first appear, and no algorithm is known that recognizes the four-sphere from a triangulation. The first master has a statement of the same kind in its own terms: given the attainment theorem, only finitely many nonstandard types lie below any chiral-energy level short of the entry threshold. That is finiteness without a list, and it concerns only spheres that enter.
4. For the ladder of the first addendum. The census spheres with six pentachora that are still unresolved form a finite, published and exhaustive list at their level, and a sequence of Pachner moves is a finite certificate of the kind Lean can check. They are a better-defined choice for the rung "one input of open status" than a Cappell–Shaneson matrix picked by hand. Faber and Murphy's method is the structure the proposed series is organized around, a two-sphere whose exterior is recognized. That it was needed already at four pentachora shows how little the size of a triangulation says about the difficulty.
