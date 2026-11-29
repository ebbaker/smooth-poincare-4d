# ESD-E36 · Whitney arcs for the row 1 and row 7 switches

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. Actual serving variant and effort unavailable. This bounded calculation uses the first signed WEX-E08 PD, with compact JSON SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`, and the E17 witness with SHA-256 `8e734b7f1ce572d8a1119594417f08cb18764d0333466e46551bedeac845be63`. We work in the smooth oriented standard ball. [Frozen request](../research-progress/handoffs/REQUEST_SEPARATED_FEET_20261129.md) · [Literal input](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check) · [E17](E17_TORSION_RECHECK.md) · [E25](../reviews/E25_TORSION_BUDGET_REPLAY.md)

The row 1 and row 7 Whitney circle below has two linked lobes in the common crossing level. Its projection-up push-off represents the square of the meridian and obstructs a disk with that prescribed collar. A meridian-adjusted collar does bound a framed *immersed* Whitney disk with interior disjoint from the original two-double-point disk. The embedding of that Whitney disk remains open.

## The actual movie and its preimage arcs

In a spherical shell in \(B^4\), use time \(s\) increasing inward and give each radial copy of \(S^3\) its outward-boundary orientation. Realize each crossing change in a separate 3-ball about the corresponding row of the projection. Both changes can be made at the same time \(s_*=1/2\), before applying the E25 isotopy and attaching the standard cap. Near each crossing the two strands run in their original projected crossing directions and move through each other at opposite nonzero vertical speeds. The space-time sheets are transverse. Interchanging the height velocities reverses the double-point sign in this local model. E25 gives opposite signs for the original crossings, hence opposite double-point signs for the two switches performed in the same movie direction. Orient the trace to induce the increasing-label orientation on its outer boundary.

In the preimage annulus use \((\theta,s)\) with \(\theta\in\mathbb R/32\mathbb Z\). Fix the parameters \(\theta=j\) at the visit \(v_j\) between incoming arc \(j\) and outgoing arc \(j+1\) (indices modulo 32). The singular level has these four preimages in cyclic order.

| Visit | Original PD row | Original strand | Incoming to outgoing arc |
| --- | ---: | --- | --- |
| \(v_1\) | 1 | Over | \(1\to2\) |
| \(v_4\) | 1 | Under | \(4\to5\) |
| \(v_{10}\) | 7 | Over | \(10\to11\) |
| \(v_{29}\) | 7 | Under | \(29\to30\) |

Take the arcs \([v_4,v_{10}]\) and \([v_{29},v_1]\), each in increasing traversal at \(s_*=1/2\). Their images join the two double points, one along each branch at each corner, without further intersections. Their union is a Whitney circle \(\gamma\). For comparison the matching \((v_1,v_{10}),(v_4,v_{29})\) also gives disjoint embedded arcs in the preimage disk by using different sides of the middle level. Take graphs over \([1,10]\) and \([4,29]\) with heights \(s_* - \epsilon\sin(\pi(\theta-1)/9)\) and \(s_* + \epsilon\sin(\pi(\theta-4)/25)\), respectively, for small \(\epsilon>0\). Their interiors lie at different times from the singular level and they meet distinct preimages at the endpoints. The link calculation below concerns the first matching.

## The smoothing and a disk in the crossing level

Apply oriented smoothing at rows 1 and 7. Each smoothing connects the incoming original over arc to the outgoing original under arc and the incoming under arc to the outgoing over arc, through opposite quadrants. Thus the row 1 connections are \(1\to5\) and \(4\to2\), and the row 7 connections are \(10\to30\) and \(29\to11\). All other crossing signs and heights are unchanged. The resulting oriented diagram is \(A\cup B\cup C\), where \(A\) and \(B\) round the two double-point loops and \(C\) rounds \(\gamma\).

| Component | Original arcs in traversal order | Self-crossing rows | Writhe |
| --- | --- | --- | ---: |
| \(A\) | \(2,3,4\) | None | 0 |
| \(B\) | \(11,\ldots,29\) | \(8,9,10,11,13,14\), all negative | \(-6\) |
| \(C\) | \(5,\ldots,10,30,31,32,1\) | None | 0 |

| Component pair | Original signed crossing rows | Linking number |
| --- | --- | ---: |
| \(A,B\) | None | 0 |
| \(A,C\) | \(2^+,3^+\) | \(+1\) |
| \(B,C\) | \(4^-,5^-,6^+,12^+,15^+,16^+\) | \(+1\) |

The mixed signs follow from the original oriented crossing tuples. Equivalently each linking number is the signed sum over crossings where the first listed component runs over the second. The same table holds if both selected rows are switched before smoothing.

A level disk for \(\gamma\) with the standard corner sector at each double point has algebraic intersection \(+1\) with each lobe after rounding. Indeed, truncate and round its corners within their sectors and smooth each lobe through the opposite sector. The two local roundings can be made disjoint near each corner. If the original disk had interior disjoint from the singular knot, these operations would give a spanning disk of \(C\) disjoint from both \(A\) and \(B\), contrary to the two linking numbers. For generic intersections away from the corners, each lobe requires at least one. In particular the fact that \(C\) has a crossingless projection after removing the other components supplies no disk in the common level with interior disjoint from the trace.

## Complement quotient and a fixed push-off

Write \(D_0\) for the capped movie, \(X=B^4\setminus\nu D_0\) for its exterior using a plumbed regular neighborhood, and \(m\) for a positive sheet meridian. The local complement of the two transverse sheets has the two coordinate meridians and their commutator relation. On either side of the switch the local slice is a two-strand tangle with two free meridians. Reading the exterior across the switch imposes their commutator, with the common basing in the crossing chart. In a Wirtinger presentation from the original side the two original under meridians thus agree, and the same commutator also gives agreement of the two under meridians in the switched presentation. The interior-side presentation is therefore the switched knot group modulo the two local commutators. E25 identifies the switched knot with the unknot and the cap is standard. The exterior handle construction of Cha–Orr–Powell for simultaneous switches followed by exactly this cap starts with one 1-handle, has one 2-handle for each switch, and has trivial attaching words in the group of the 1-handle. It gives \(\pi_1(X)=\langle m\rangle\cong\mathbb Z\) and \(H_2(X;\mathbb Z[m^{\pm1}])\cong\mathbb Z[m^{\pm1}]^2\). The inclusion of a slice just inside the switches induces the meridian-preserving isomorphism on the fundamental group. [Cha–Orr–Powell, §6.2, proof of Lemma 6.2 and Fig. 13](https://www.maths.gla.ac.uk/~mpowell/whitney-abelian-published.pdf)

Specify a push-off by rounding a loop in the projected smoothing quadrant and lifting it vertically a small amount above the page. Place this push-off in the slice just inside the switches, with the vertical lift larger than the remaining strand heights in the two smoothing charts and smaller than the separations at unchanged crossings. These inequalities can be arranged by choosing the slice sufficiently close and localizing the two smoothing charts. This describes a collar of the cornered curve in the complement: at a corner the rounded curves run inside its quadrant between the projected axes, so moving them upward and slightly inward in time misses the sheets. Along the regular edges a small positive vertical displacement gives the collar, with the time displacement taken small relative to the vertical displacement. The displacements can vanish to first order at the corner by using a positive multiple of the product of the two positive quadrant coordinates there. The endpoint is denoted by \(J^{\uparrow}\) for \(J=C,A,B\), using the given orientation of the smoothed component.

In computing linking with the switched knot, replace the two crossing tangles by the oriented smoothings inside the charts below the push-off. The two oriented 1-cycles differ by a chain supported in those charts disjoint from the push-off. Consequently linking with the switched knot equals linking with \(A\cup B\cup C\). For the term belonging to the same component the projected upward push is homotopic in its normal plane to the blackboard push and gives the writhe. The other terms are the mixed linking numbers above. Thus the words in \(X\) for these specific push-offs are

\[
[C^{\uparrow}]=m^2,\qquad [A^{\uparrow}]=m,\qquad [B^{\uparrow}]=m^{-5}.
\]

In particular any filling of \(C^{\uparrow}\) meets \(D_0\), even if the filling leaves the crossing level. The signed count has absolute value two for a generic oriented filling transverse to \(D_0\), using the exponent's linking interpretation. These words depend on the collar. A full meridional winding of the push-off along an embedded subarc changes its exponent by one with the appropriate sign. Cha–Orr–Powell use this adjustment for double-point loops and Whitney circles. [Cha–Orr–Powell, Lemma 2.2 and following remark, §7.2](https://www.maths.gla.ac.uk/~mpowell/whitney-abelian-published.pdf)

## Framing after adjusting the collar

Use two negative meridional windings along a regular subarc of \(\gamma\) to set the collar's pushed-off boundary word to one. This is a choice of collar before filling. It keeps the original disk and both preimage arcs fixed. The null-homotopy in \(X\) gives a smooth immersed Whitney disk \(W\) after adding the collar. Its interior is disjoint from \(D_0\), with possible transverse self-intersections. There is one Whitney disk and it pairs both order-zero intersections. There are no order-one intersections, so \(D_0\cup W\) is an order-two tower in the potentially twisted sense of Cha–Orr–Powell. Their Theorem 1.9 determines the parity of the twisting from \(\Delta_K(-1)\). The signed input has \(\Delta_K=1\), both by the published identification and by the Fox calculation in E06. Thus the relative Euler number of the Whitney framing of \(W\) is even. Interior twists in balls disjoint from \(D_0\) change this Euler number by \(\pm2\) and introduce self-intersections of \(W\). Repetition yields a framed Whitney disk with interior disjoint from \(D_0\). [Cha–Orr–Powell, §1.1, §1.2 and Theorem 1.9](https://www.maths.gla.ac.uk/~mpowell/whitney-abelian-published.pdf) · [E06, signed Fox calculation](../reviews/E06_MOVIE_CHALLENGE.md#exact-parity-obstruction-at-the-fixed-forward-knot) · [Dunfield–Gong, Theorem 5.14 proof](https://arxiv.org/pdf/2512.21825#page=47)

A smooth Whitney cancellation requires the disk to be embedded as well as framed and disjoint in its interior from \(D_0\). The complement and framing calculation leaves the Whitney disk's self-intersections unresolved. The calculated exclusions apply to the same-level disk and the fixed projection-up collar. [Schneiderman–Teichner, Definition 5.2 and §§7.A–7.A.1](https://pure.mpg.de/rest/items/item_3180959/component/file_3180960/content)
