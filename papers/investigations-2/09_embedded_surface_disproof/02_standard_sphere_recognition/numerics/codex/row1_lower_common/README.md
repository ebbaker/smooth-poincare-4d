# SSR-E03j lower saddle and the two candidate cap disks

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `2369602547e4`. The bounded E dispatch
requested gpt-6.2-sol at ultra effort. Actual serving model and effort are
unavailable. The inputs are the saved row-1 oriented smooth ribbon disk of
the signed #75 case and the stated cap movie. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE3_20261130.md) · [Replay](replay.py) · [Exact receipt](receipt.json)

## Lower cap movie

The replay verifies all nine pure moves and their component arrows.
The cap order is $U_1,U_2,U_0$ at moves 5, 8 and 9. It then inserts the
saved lower saddle circle $\gamma_\ell$ at
`(10,1)–(0,1)` and `(10,2)–(2,0)`, using the archived four-crossing
local disk boundary. This circle is the zero-framed boundary of the two
local pushoffs of the outward band core and short returns. The oriented
linking vector against $(U_0,U_1,U_2)$ is $(+1,-1,0)$.
[Stage 2](../row1_movie/stage_2.json) · [Saved saddle sections](../row1_belts/README.md) · [Nash–Stipsicz, §2 and Figure 2](https://arxiv.org/pdf/1103.5571#page=3)

The fixed first RIII is legal. At the second move the required pure bigon
`[(6,2),(2,3)]` is the quadrilateral
`[(14,2),(13,0),(6,2),(2,3)]`. One of its edges is the arc of
$\gamma_\ell$ between 13 and 14. The other side of the pure bigon
contains the $U_0$ edge whose face head is `(2,3)`. The following
local repair restores the literal bigon.

| Operation | Support in the current chart |
| --- | --- |
| Inverse mixed RII, labels 15 and 16 | Cross the $U_0$ edge with head `(2,3)` over the lower circle edge with head `(13,0)` in the quadrilateral. |
| Mixed RIII | `[(13,0),(6,2),(16,1)]` |
| Mixed RIII | `[(14,2),(15,0),(2,3)]` |
| Fixed pure RII | `[(6,2),(2,3)]`. Erase labels 2 and 6. |

The inverse pair has opposite signs. Each mixed preparation preserves
the literal signed rotation and the three oriented cap cycles on
forgetting $\gamma_\ell$. The last row gives the exact signed shadow of
fixed move 2. All four marked components and the original mixed
crossings of $\gamma_\ell$ with each of $U_0,U_1$ survive. The mixed moves leave
the self-writhe and lower circle's zero framing fixed. The receipt saves
each before or after chart and the cyclic dart lists.

The finite local check tries the six ordered inverse-II placements
between the lower arc and one of the three other edges of the original
quadrilateral. It allows at most twelve subsequent mixed RIII and
mixed RII deletions, with participating labels in the original
quadrilateral or the inserted pair. It visits 23 states across the six
branches before the fixed RII and one distinct state after it. The
first move beyond the repaired prefix is the fixed RIII
`[(8,1),(1,0),(10,1)]`. Its sides, in that order, have these successive
edge heads.

| From corner | Successive edge heads |
| --- | --- |
| `(8,1)` | `(15,1),(16,3),(1,0)` |
| `(1,0)` | `(10,1)` |
| `(10,1)` | `(13,1),(14,0),(8,1)` |

There is a legal mixed triangle
`[(16,1),(11,0),(1,3)]` just outside the allowed corner labels.
It is a concrete start for a new support choice around the blocked
triangle. The continuation would have to carry both pairs of added
edge heads while keeping the signed shadow fixed. The packet ends
before the moves that close $U_1$ or $U_0$ in the decorated movie.

## Disks in the four-component chart

Both tests keep all three dotted components and the lower circle drawn.
The table gives the smallest one-passage result for each displayed
disk construction. The vectors count unsigned
punctures in the stated order.

| Cap and construction | At the archived start, also after fixed move 1 | After repaired fixed move 2 |
| --- | --- | --- |
| $U_0$, two lobe disks and one band, counted against $(U_1,U_2,\gamma_\ell)$ | $(2,2,1)$ | $(2,2,1)$ |
| $U_1$, either side of its Jordan projection, counted against $(U_0,U_2,\gamma_\ell)$ | $(2,0,1)$ | $(2,0,1)$ |
| $U_1$, vertical wall with a high or low lid, in the same order as above | High $(4,0,1)$ and low $(2,0,1)$ | High and low $(2,0,1)$ |

For $U_0$, the only self-crossing is 1. Gluing faces across edges
of the other components gives three regions. The opposite corners
`(1,0),(1,2)` each lie on a separate lobe region. Truncate those
regions in a small disk about crossing 1 and use the oriented Seifert
smoothing there. The two planar disks lie at height zero. The local
half-twisted band gives the original crossing and joins the disks
to one spanning disk. Its small projection neighborhood misses
every other strand. Thus only the recorded lobe interiors contribute
punctures.

For $U_1$, gluing the projection faces across all edges except those
of $U_1$ gives its two disk sides. For the projection disks in the
table, put the cap boundary at height zero. Give the other strand at
a boundary crossing height $+1$ when it goes over and $-1$ when it
goes under. At each interior crossing, the ordered
under/over height pair can be $(-2,-1)$, $(-1,+1)$ or $(+1,+2)$.
The replay enumerates these three possible sign pairs, checks the
crossing inequalities and interpolates heights along each projected
edge. A sign change gives a single transverse intersection with the
height-zero disk in the edge interior. The exterior crossing heights
can be chosen independently at each crossing and interpolated on
the remaining edges. Smoothing near the vertices preserves all
recorded punctures. For a walled lid, leave the cap at its given
height along its Jordan projection and attach the vertical wall up
to a lid beyond every other curve, or down to such a lid. The wall
counts crossings where the other strand is above or below the cap,
respectively.

In one repaired $U_1$ side the height model also gives $(0,0,3)$.
This clears both other dots at the cost of two extra passages of
$\gamma_\ell$. The receipt gives all realized count vectors in
the enumerated constructions and the explicit height samples for
the displayed witnesses. In particular a one-passage disk clear
of the other dots is absent among these tested constructions.
Other spanning disks or ambient isotopies of the common chart
remain possible.

## Marks needed for cancellation

The upper saddle circle $\gamma_u$ has a source section in the
39-crossing joint first-saddle chart. The two sides are the
unsubdivided edges `(38,1)–(35,2)` and `(38,2)–(32,0)` under
the archived signed chart map. No marked trace of this circle
through the interstage sequence and the actual lower saddle is in
the tested lower chart. The $+3$ trefoil $m$ is marked at the
first-saddle interface. Its full interstage transport, the lift of the
lower band in the presence of both surviving attaching curves and
their framed lower-level chart are still needed here. Neither
$\gamma_u$ nor $m$ has lower-chart darts or verified puncture counts
on either tested disk. The three dots, lower circle and local zero
framing are present throughout the four-component replay.
[Joint upper saddle](../row1_joint_band/receipt.json) · [Archived lower band and cap order](../row1_movie/stage_2.json)

Orient $\gamma_u$ by its archived dart cycle
`(19,3),(21,1),(20,0),(18,0)`. With this arrow the linking vector on
the printed first-saddle branches is $(+1,-1)$. The pure-to-joint map
preserves both printed branch arrows. The printed branch arrows are
both reversed relative to the arrows induced by the seed, making
the induced vector $(-1,+1)$ for $\gamma_u$. For $m$ use the orientation
of the outer signed collar. Its printed first-saddle arrow is reversed
too, so correcting the branch and core arrows together gives the
same vector $(+1,0)$ as the raw joint linking matrix. The endpoint
map of the pure interstage isotopy acts by $(+1,-1)$ on the printed
branches relative to the stored intermediate. The induced arrows
of $(I_0,I_1)$ are therefore $(-1,+1)$ there. The lower band witness
records $(-1,-1,+1)$ on its output relative to the stored source
branches $(I_0,I_0,I_1)$, so the induced arrows agree with the printed
arrows of all three caps. [Upper-saddle orientations](../row1_belts/receipt.json) · [Joint linking matrix](../row1_joint_band/receipt.json) · [Interstage arrow maps](../row1_movie/stage_1.json) · [Lower-band arrow maps](../row1_movie/stage_2.json)

The lower band splits $I_0$ into $U_0,U_1$. For a completed transport
in the complement of the two carried attaching curves, the necessary
signed sums are

$$
\operatorname{lk}(\gamma_u,U_0)+\operatorname{lk}(\gamma_u,U_1)=-1,
\qquad
\operatorname{lk}(m,U_0)+\operatorname{lk}(m,U_1)=+1.
$$

A disk at either cap disjoint from both curves forces both its
entries to vanish and both prescribed sums to occur on the other cap.
Consequently at most one cap can support this particular disjointness
criterion. These sums do not determine which cap, and vanishing
linking would still require checking geometric disjointness.

A full cancellation requires a common chart and a before/after
transport of the remaining handles. The geometric cancellation in
the published control occurs after a specified move producing a
canceling pair in its full presentation. The present packet has no
six-component cancellation diagram.
[Oliveira-Smith, Theorem 1.1 and Figure 6](https://arxiv.org/pdf/2603.23717#page=7)

From this directory, with Python 3.10.0, SnapPy 3.1.1 and
Spherogram 2.4.1, run `python -B replay.py | cmp - receipt.json`.
