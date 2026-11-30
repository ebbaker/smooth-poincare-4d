# A bounded disk search, and the two definite results for 16n68278

29 November 2026 (America/New_York). Brainstorm note prepared for Edward B. Baker III, at his request, by Claude (Anthropic), model Claude Fable 5.2 (`claude-fable-5-2`), reasoning effort `max`, in one Claude Cowork session without subagents. Input: commit `a6bbf5dcb8a5`, as read for the [review of 09](../../../reviews/claude/REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129.md). Evidence: the knot-level facts used below were recomputed in the review's [checks folder](../../../reviews/claude/REVIEW_09_EMBEDDED_SURFACE_DISPROOF_20261129_checks/README.md); the arguments are mine and unchecked. Sources and reading levels are in the [source receipt](../../../../../../references/claude/SOURCE_NOTES_LAST_CIRCLE_AND_SURFACE_REVIEWS_20261129.md).

Labels as in the companion note for 08: **Import**, **Derived here**, **Heuristic**, **Proposal**, **Set aside**. Write $K_0=16n68278$ and $K'$ for its companion with the same zero surgery.

## 1. Only two outcomes count

**Derived here.** By Criterion 2.1 of the manuscript a smooth disk for $K_0$ in the four-ball gives an exotic sphere, and nothing weaker gives anything: an obstruction to one movie says nothing about the next. The opposite definite result is a proof that $K_0$ is not slice, which retires the route and, as the manuscript says, leaves the puncture comparison available for other inputs. Every round should be assignable to one of these two results, with a budget. At present the rounds are exclusions of hand-chosen movies, which belong to neither.

**Import (context for the budget).** Dunfield and Gong decided smooth sliceness for all but about 11,400 of 352.2 million knots, found about 1.6 million slice knots, and all of those are ribbon (abstract). $K_0$ is one of the undecided ones. The strategy has been resolved twice, by Nakamura for the five Manolescu–Piccirillo knots and by Oliveira-Smith for a Dunfield–Gong sphere, both times with a standard sphere (listings and abstracts).

## 2. The search, as a machine search with a stop rule

**Proposal.** A ribbon disk is a band presentation: a diagram of $K_0$ and $b$ bands whose surgery gives an unlink of $b+1$ components. A disk with maxima is the same thing for $K_0$ together with split unknots, or equivalently a ribbon disk for $K_0\#J$ with $J$ ribbon; the manuscript's midpoint proposition is the normal form of this. Both are finite searches once four numbers are fixed: the number of bands, the number of added unknots, the crossing budget of the diagrams, and the number of diagrams. Verification of a hit is cheap and independent of how it was found.

Before running anything, record the parameters of the two published searches, so that the new one starts where they stop. The locators of the Dunfield–Gong data and code are in the 07/01 note [E08](../../../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md). Kegel and Spreer describe their band search as Algorithm 3 and report 30,000 bands per diagram on the diagrams they tested (as I read the passage); their tests were on friends of knots concordant to the seeds, so they do not replace a direct search on $K_0$.

**Derived here (what the manuscript contributes to a machine search).** Its necessary conditions are filters, and two of them are strong. A ribbon successor has knot Floer homology containing that of $K_0$ (Zemke), so rank at least 97 and genus at least 3, hence at least 13 crossings by the manuscript's count. A composite successor reached by one fusion has exactly two prime factors with determinants $1<d\mid e$. Filters of this kind cut the candidate successors before any band is tried. Conversely, three facts recomputed in the review say which filters are useless: $\epsilon=0$, both torsion orders are 1, and the Alexander polynomial is 1, so nothing extracted from the knot Floer complex, and no classical invariant, separates $K_0$ from a ribbon knot.

**Proposal (stop rule).** Fix the budget in advance, for example every diagram of $K_0$ with at most 20 crossings reachable by a fixed number of random moves, one and two bands, and one added unknot, with band length bounded as in the published code. If the budget is exhausted the route closes and the exclusions are archived as a negative result of stated scope. A search that can only continue is not a route.

**Proposal (protocol for a hit).** A positive would be an extraordinary claim, so fix the verification now: the band presentation checked by two independent programs; the diagram identified with the census knot and with the row $r=+1$ of the published comparison, with orientations; and the consistency test of Section 4 below.

## 3. The other definite result: an obstruction through the projective plane

**Import.** Nakamura, Lemma 3.1 and Corollary 3.2 (read once through a text reader): for a zero-surgery homeomorphism from an RBG link in which $R$ is an unknot with framing $r=\pm1$, if one knot is slice then the other bounds a null-homologous disk in a punctured $\mathbb{CP}^2$ of the corresponding orientation. A later theorem of his (3.9, as I read it) concludes that Rasmussen's invariant of the other knot then vanishes, which is how the five Manolescu–Piccirillo knots were shown not to be slice.

**Derived here.** The published comparison for $K_0$ is a row with $r=+1$ (manuscript, Section 2). So if $K_0$ is slice then $K'$ is H-slice in a punctured projective plane. The invariant that shows $K'$ is not slice in the ball is the reduced pair-valued invariant $\widetilde s_c$ of Dunfield, Lipshitz and Schütz. Therefore $K_0$ is not slice as soon as that invariant, or any invariant that is nonzero on $K'$, is shown to obstruct null-homologous disks in $\mathbb{CP}^2$ with the right orientation and sign.

**Heuristic.** For Rasmussen's invariant such an inequality is the theorem of Manolescu, Marengon, Sarkar and Willis, and Ren and Willis recover it from lasagna modules (existing record `RenWillis2024Khovanov`). Its proof removes a neighbourhood of a projective line and reduces to a cobordism in $S^3\times I$ from the knot to a torus link $T(p,p)$ with mixed orientations, for which the invariant is computed. The same reduction applies to any invariant that is monotone under connected cobordisms and is defined for those links. So the question splits into two finite ones: does the refined invariant have the cobordism property for links, and what is its value on the oriented torus links that occur. I have not read the relevant part of Dunfield–Lipshitz–Schütz and I do not know whether either is available. Dunfield and Gong know Nakamura's work and left the sliceness of $K_0$ open, so the direct combination presumably fails for a reason visible in their Section 5, which I could not read.

**Proposal.** Read that section and Proposition 6.28 of Dunfield–Lipshitz–Schütz with this one question. If the reason is a sign or an orientation of the projective plane, record it and close this direction. If the reason is that no inequality is known for the refined invariant, the two finite questions above are a well-posed project whose success is a theorem about $K_0$. It would not bear on the conjecture except by closing this route, which is the point.

## 4. What a ribbon disk would produce, and a consistency test

**Derived here.** If $K_0$ had a ribbon disk with $m$ minima, the complement of the disk has a handle decomposition with one zero-handle, $m$ one-handles and $m-1$ two-handles, and the homotopy ball of Criterion 2.1 adds one two-handle. So the ball has no three-handles and comes with a balanced presentation of the trivial group on $m$ generators, and the sphere has a decomposition without three-handles. A disk with maxima gives three-handles and no such structure.

**Derived here (consistency test).** A compact Stein surface with boundary the three-sphere is the four-ball (Eliashberg, with Gromov and McDuff; from memory), and a handlebody with handles of index at most two is Stein when its two-handles can be drawn on Legendrian curves with framing one less than Thurston–Bennequin (Gompf 1998, from memory). The ball produced from a ribbon disk for $K_0$ cannot be standard, since $K'$ is slice in it. Hence no diagram of that ball can be put in Stein form. For a claimed ribbon disk this is a test that can only fail if something is wrong: if the resulting diagram is Stein, the claim, or the identification with the published row, contains an error.

**Heuristic.** The same structure links this branch to the presentation questions of 05. For $m=2$ the presentation has two generators and two relators, read off from the band and the companion's handle. If it is Andrews–Curtis trivial by moves that can be followed by handle slides, the ball is standard, which is again a contradiction. So a one-band disk for $K_0$ would produce a balanced two-generator presentation that is not geometrically trivialisable, an object of independent interest and a second consistency test.

## 5. The native route

**Proposal.** Two decisions should precede further work on the genus saving in the puncture of the presentation sphere. With 05, settle how the status of that sphere is to be recorded after the public capped enumerations (review of 08, Section 4): the route has value only while the sphere is not known to be standard. And decide whether the lower bound may rest on Lee's preprint; if not, the genus-one obstruction for the double sum has to be re-derived from Gilmer's and Litherland's published arguments, which the reference index says is where the surviving statement comes from. Until a genus-one surface is actually drawn in the handle diagram, the route consists of the inequality $1\le g_W\le2$.

## 6. Set aside

**Set aside.** Using the genus-one surface from the two opposite crossing changes and cancelling its double points by a Whitney move: the manuscript already records this, and I have nothing to add to its Whitney-tower discussion. Looking for a concordance from $K_0$ to a simpler knot of known status: this is what the Dunfield–Gong census does at scale, and $K_0$ is in their undecided list.

## 7. Status of each statement

| Statement | Status |
| --- | --- |
| Census numbers, the two resolved instances | Import, abstracts and listings |
| Filters from the manuscript; uselessness of Floer and classical filters | Derived from the manuscript and from the review's checks |
| Nakamura's lemma applied to the row $r=+1$ | Import read once; the application is mine and unchecked |
| Reduction of the inequality to torus links for a refined invariant | Heuristic |
| Handle structure from a ribbon disk; Stein test | Derived here; the two Stein imports are from memory |
| Search parameters, stop rule, protocol | Proposal |
