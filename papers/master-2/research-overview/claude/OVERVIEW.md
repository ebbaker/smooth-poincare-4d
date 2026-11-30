# Research overview — decision program `SP4-DEC`

29 November 2026, America/New_York. Prepared for Edward B. Baker III, at his request, by Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), reasoning effort `max`, in a Cowork session, following the [setup workflow](../../../../INVESTIGATION_SETUP_WORKFLOW.md). Setup baseline `9f16ccf`. The [register](../../research-progress/claude/REGISTER.md) alone owns live status for the task family `SP4-DEC`; the [plan](../../research-plan/claude/PLAN.md) holds the contests, the tasks and the authority of the lead; the [continuation note](../../continuation-notes/claude/CONTINUATION.md) holds the activation prompts. The frame A1, A2, Z and the fixed setting and conventions are those of the [second master's overview](../OVERVIEW.md), which this file cites and does not repeat. Setup activated nothing.

## The question, with its quantifiers

Decide the smooth four-dimensional Poincaré conjecture. Exactly one of two statements is to be established.

- **Proof.** For every closed, connected, oriented smooth four-manifold $M$ homotopy equivalent to $S^4$, $M$ is diffeomorphic to $S^4$. In the frame this is statement Z followed by A2: for every such $M$ there exist a conformal class $c$, a point $p$ and one unit coefficient $u$ such that the pole form $\omega_u$ of $(M,c,p)$ has no zero on $M\setminus p$.
- **Disproof.** There exists one such manifold $M_0$ that is not diffeomorphic to $S^4$, given with a certificate a reader can check: a construction of $M_0$, a proof that it is a homotopy sphere, and an embedded surface or invariant that distinguishes it from $S^4$.

A result short of these counts for what it contributes to them, as the [working rules](../../../investigations-2/README.md#working-rules) say. Closing a route by a replayed obstruction of stated scope is a result of this family. Reformulating the target is not.

The family is run as self-play in the sense of the setup workflow. A proof side and a disproof side each put exact claims on record, each claim is attacked on the same input, and the lead chooses the next test by what it can decide. The plan gives the lead broad authority to retire a claim, to change assumptions and to open a route that is not listed here.

## Why a separate family

The 29 November reviews of [08 and its child](../../../investigations-2/08_last_circle_proof/reviews/claude/REVIEW_08_LAST_CIRCLE_PROOF_20261129.md) and of [09](../../../investigations-2/09_embedded_surface_disproof/reviews/claude/REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129.md) found no mathematical error and four structural problems. The enclosing-ball hypothesis of 08 is equivalent to the target and has no local part. Most rounds of 08 are controls on an input already known to be standard. The disk search of 09 has no enumerator and no stop rule, and omits the public record on its knot. No register has a rule under which a route is closed. This family exists to put those findings to an independent test and, where they hold, to act on them across 08, 08/01 and 09 from the level of the second master, which owns the gate decisions. It does not replace `SP4-M2`, `SP4-LCP`, `SP4-NSV` or `SP4-ESD`; their registers stay live for their own task families.

## Objects added to the fixed setting

Everything is in the smooth category with Riemannian metrics, as in the second master. No complex, twistor or neutral-signature structure is used.

- *Prepared form.* A pole form of some $(M,c,p)$, or a closed positive form equal to it near the end, whose zero set is one transverse circle $Z$ with non-orientable splitting (the last twisted circle), as supplied by [LINE](../../../investigations-2/03_lines_and_broken_fibrations/research-progress/handoffs/TO_MASTER2_LAST_CIRCLE_20261127.md).
- *Cap.* The marked positive cap of [LINE B01](../../../investigations-2/03_lines_and_broken_fibrations/notes/LINE_B01_MARKED_CAP.md): a closed manifold $Y$ containing $X=M\setminus p$ and a positive symplectic line $L$ (written $L_\infty$ there), with $Y\setminus L=X$. An admissible almost complex structure $J$ on $Y\setminus Z$ is compatible with the form and adapted near $Z$ as in Taubes.
- *Currents.* The chamber current $C$ is the degree-zero current: disjoint from $L$, intersection number one with a linking two-sphere $S$ of $Z$, area $P=\int_Z\alpha$ for a global primitive $\alpha$ on $X$. Degree-one currents meet $L$ once and have area $\omega(L)+P$. Orientation of $S$ is fixed by $C\cdot S=1$; then $K\cdot S=2$ for the canonical class (sign as in the companion note, from memory; to be confirmed in `SP4-DEC-E02`).
- *Ends at a twisted circle.* In the tube model the characteristic flow on the boundary of a thin tube has, among its closed orbits, three kinds that matter here: two simple orbits in the expanding plane, of class $+1$ along the circle; a one-parameter family in that plane that closes after two turns, of class $+2$; and one orbit in the contracting direction that closes after two turns, of class $-2$. There are further closed orbits on intermediate tori. An end of a current is asymptotic to a closed orbit. The signed total for a chamber current is $+1$. A *simple end* is a single end at one of the two simple orbits. (Heuristic from the model of the 08 manuscript; to be tabulated in `SP4-DEC-E04`.)
- *Control.* Gerig's Example 1.7 on the standard sphere and its birth model $\mu_G$, with the circle symmetry $(z,w)\mapsto(e^{-2i\psi}z,e^{i\psi}w)$ and moment map $H$ of the [companion note](../../../investigations-2/08_last_circle_proof/brainstorm/notes/claude/RIGID_ENCLOSING_SPHERES_AND_DEGREE_ONE_LINES_20261129.md), Section 3.
- *Negative control.* An integral homology four-sphere $N$ with nontrivial fundamental group. The standing example is the spin of the Poincaré homology sphere $\Sigma$, the boundary of $(\Sigma\setminus B^3)\times D^2$, with the circle action that rotates the disc. Its fixed set is a two-sphere and its orbit space is $\Sigma\setminus B^3$.
- *Knots.* $K_0=16n68278$ and the other two knots of Dunfield–Gong's Theorem 1.12, each with a companion of the same zero surgery that is not slice; the criterion of Section 2 of the [09 manuscript](../../../investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex).
- *Named spheres.* As in [08/01](../../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/research-overview/OVERVIEW.md). The presentation sphere is recorded here as of open status.
- *Labels.* Import, project theorem (working, replayed, established), certificate and heuristic, as in the working rules.

## What is inherited, with evidence level

| Statement | Source | Evidence level |
| --- | --- | --- |
| A1, A2 and the equivalence of Z with the conjecture | [Second master](../OVERVIEW.md) | Replayed project theorems; no Lean |
| One twisted circle; chamber current of multiplicity one and boundary degree one | [LINE return](../../../investigations-2/03_lines_and_broken_fibrations/research-progress/handoffs/TO_MASTER2_LAST_CIRCLE_20261127.md), [chamber calculation](../../../investigations-2/03_lines_and_broken_fibrations/notes/CAP_DEGREE_AND_CHAMBERS.md) | Imports and replayed project deductions |
| One half-sheet of the current off finitely many points; a local energy test equivalent to an embedded collar | [Twisted-circle note](../../notes/TWISTED_CIRCLE_DENSITY_20261127.md) | Replayed project theorems; the energy bound itself is open |
| Proposition 5.1 of 08 (a ball around $Z$ whose boundary has positive action gives a zero-free form) | [08 manuscript](../../../investigations-2/08_last_circle_proof/manuscript/last_circle_and_smooth_recognition.tex) | Project theorem replayed inside the pipeline; read once by me and found correct |
| The criterion "a smooth disk for $K_0$ gives an exotic sphere" | 09 manuscript, Section 2; Dunfield–Gong, Theorem 1.12 | Import read by the pipeline; project argument read once by me and found correct |
| Knot-level facts about $K_0$ | [Review of 09](../../../investigations-2/09_embedded_surface_disproof/reviews/claude/REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129.md), Section 2 | Recomputed independently (16 checks) |
| Public record: census, survey status, two resolved instances, two machine searches, capped Andrews–Curtis enumerations | [Source receipt](../../../../references/claude/SOURCE_NOTES_LAST_CIRCLE_AND_SURFACE_REVIEWS_20261129.md) | Abstracts and checked passages at the levels recorded there; the two repositories are unreviewed and were not run |

## Statements proposed at setup

None of these has been checked by a second reader. Each is the claim of a contest in the plan.

**S1. Enclosing spheres are end spheres (working).** Proposition A of the review of 08: an embedded three-sphere that encloses $Z$ and has positive action for every invariant measure has the standard contact structure, bounds a ball together with $p$ on the outside, and bounds a punctured copy of $M$ on the inside. Hence a ball with such a boundary exists exactly when $M$ is standard.

**S2. Containment, and genus equals linking (working).** Propositions B and C of the companion note: for a $J$ of contact type near such a sphere the chamber current lies inside it; a closed embedded $J$-curve homologous to $L$ of class $[L]+m[S]$ has genus $m$ and meets the current in $m$ points.

**S3. Equivariant dictionary (working, derived at setup).** Let a circle act by isometries and let $\omega$ be an invariant closed self-dual form on $X$, with generating field $\xi$. Since $H^1(X)=0$, $\iota_\xi\omega=dH$ for an invariant function $H$. A nonzero self-dual form is nondegenerate, so away from the fixed set the critical points of $H$ are exactly the zeros of $\omega$. The planes spanned by $\xi$ and $\nabla H$ are integrable and $J$-invariant, so the orbit of each gradient line is a holomorphic cylinder. On the free part of the orbit space, with quotient metric $h$ and $W=|\xi|$, the form is $(d\tau+A)\wedge dH+W^{-1}\star_h dH$ and closedness reads $d(W^{-1}\star_h dH)+dA\wedge dH=0$: a linear elliptic equation for $H$ with no zeroth-order term. So $H$ has no interior local extremum, and a nondegenerate zero circle that is a free orbit is a saddle of index one or two. In the control this is the picture of the companion note: the chamber current is the descending disc of the fixed point and the twisted circle is an exceptional orbit. On the spin of a homology three-sphere it turns invariant pole forms into a boundary value problem on the punctured three-manifold, where the number of saddles is bounded below by Morse theory.

**S4. Death criterion (heuristic).** The last circle can be removed by a change of the form supported in a ball if it bounds an embedded symplectic disc, disjoint from $L$ in homology, whose approach to $Z$ is that of the model disc. Supporting computation: for a disc in the relative class of the current plus $m[S]$, relative adjunction gives $-2m=2m$, so $m=0$ and the relative self-intersection is that of the model. No framing obstruction remains, and a relative Moser argument, with Honda's normal form at $Z$, would identify a neighbourhood of the closed disc with the birth core, where the manuscript's thin death applies.

**S5. The fork (follows from S4, A2 and Gromov's theorem).** On a homology sphere with nontrivial fundamental group there is no zero-free pole form. So if S4 holds, no prepared form there has a chamber current that is an embedded disc with a simple end and model collar. Consequently a statement of the form "for generic adapted $J$ the chamber current at a single twisted circle is an embedded plane with a simple end" cannot be proved by index, adjunction and positivity alone, because those arguments use only $b_1=0$ and $b^+=1$ of the cap and would apply to the homology sphere as well. Either S4 fails, or ends of both signs occur and index does not exclude them.

**S6. The missing mechanism (assessment).** As far as I can see, nothing in the frame uses simple connectivity. A1 uses $b_1=b_2=0$. The preparation of one twisted circle is local. The current exists by a wall-crossing count that needs $b_1=0$ and $b^+=1$. A2 uses exactness of the form. All of these run on a homology sphere with nontrivial fundamental group, where the conclusion is false. A proof must therefore contain a step that converts simple connectivity into a symplectic or holomorphic object, and no such step is known, here or in the literature I have read. In closed symplectic four-manifolds positivity of intersections makes algebraic and geometric intersection numbers agree, which is why Gromov's and McDuff's arguments need no Whitney trick. At a zero circle ends of both signs are possible, and a current of signed degree one with more than one end is the symplectic form of an uncancelled pair. This is where the classical difficulty reappears.

**S7. For the disproof side (working and heuristic).** From the review and note for 09: Nakamura's lemma applies to the published row $r=+1$, so sliceness of $K_0$ would make its companion bound a null-homologous disk in a punctured projective plane (import read once; application unchecked). A ribbon disk with $m$ minima would give a homotopy ball without three-handles and a balanced presentation on $m$ generators, and no diagram of that ball can be Stein (working).

## What a realistic path requires

The two paths are stated link by link. A link is a theorem on record, a bounded task with a fixed completion test, or a named open statement.

| Proof path | Standing |
| --- | --- |
| P1. A zero-free pole form recognises $S^4$ | A2, replayed |
| P2. Every $M$ has a prepared form with one twisted circle and a chamber current of degree one | Inherited from LINE |
| P3. The circle dies if it bounds a symplectic disc with model collar | S4; task `E05` proves it or finds the failing step |
| P4. On every homotopy sphere some prepared form has such a disc, or an equivalent object | **Open, and the whole difficulty.** Needs the mechanism of S6. Tasks `E04`, `E06`, `E07` and the decision `B04` are designed to produce a candidate mechanism or to show at bounded cost that the available objects cannot supply one |
| P5. Control at the end, so that the conclusion is a diffeomorphism with $S^4$ and not only with $\mathbb R^4$ on the puncture | Supplied by A2 once a zero-free form exists |
| P6. Formal statement | Requested by handoff when P3 and P4 are replayed |

| Disproof path | Standing |
| --- | --- |
| D1. A smooth disk for one of the three knots gives an exotic sphere | Import and project criterion |
| D2. Such a disk exists | **Open.** A bounded machine search (`E09`) either exhibits a band presentation or closes at its budget |
| D3. The disk is verified | Protocol fixed in advance in `B06`; a band presentation is a certificate |
| D4. Alternatively, a genus saving in the puncture of a named sphere of open status | Two constructions and one unrefereed import away; reserved |
| D5. The opposite outcome: the knot is not slice | Reduced to an inequality for a refined invariant in the projective plane (`E10`) |

This is realistic in a limited sense. Every link is a theorem on record, a bounded task, or one of the two open statements P4 and D2, and each of those has a first test that can fail. On the disproof side the endpoint is a finite certificate and the search is bounded, but the public record puts the prior low: the same strategy has been resolved twice, both times with a standard sphere, the census search left these knots undecided, and a second machine search seeded with $K_0$ reports no ribbon certificate. On the proof side nobody has P4, and the first horizon may end with the proof track suspended and an impasse note. That would itself be a definite result of the kind the working rules name. The plan does not promise either endpoint. It makes sure that effort goes to tests that can change the decision, and that a route which stops producing such tests is closed.

## Local inputs and what they would need globally

The circle symmetry is special to the control and to spun manifolds; a general input has none, so S3 is a laboratory, not a method. The tube model, the orbit table and the death criterion are local at $Z$ or along one disc. The breaking of lines observed in a control says nothing about an input that is not known to be standard. Each of these becomes a statement about every homotopy sphere only through P4.

## Milestones

A significant milestone is any of the following, integrated and reported when it occurs: S1 replayed or refuted; the orbit and index table at a twisted circle; the death criterion proved or its failing step located; the negative control computed, with the ends of its currents; a candidate mechanism for P4 that survives the negative control, or a checked impasse note; the bounded disk search completed with a certificate or a negative result of stated scope; the inequality for the refined invariant proved or its missing property identified; the status of the presentation sphere settled either way.

## Unresolved decisions for the author

Which lead runs the family, and whether it is activated alone or together with 08, 08/01 and 09 under one lead (the continuation note has a prompt for each). The compute budget for the bounded disk search. Whether the closing rules of the plan may be applied by the lead inside 08 and 09 or only recommended to them by handoff. Whether a Lean edition is opened for the finite claims. These are recorded in the register.

## Ownership

This family owns its contests, its tasks and the files it writes in `papers/master-2`. It owns no statement of A1, A2 or Z, no gate decision, and nothing in the children. Results that bear on another register are sent by handoff named `TO_<receiver>_<subject>_<date>.md`.
