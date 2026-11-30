# SSR-E03y · Two lower-band points at the pure fifth level

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Fixed E dispatch gpt-6.2-sol/ultra,
exact serving model and effort unavailable. Request baseline
`024650ca71a7`, execution checkout `c74de3a1b7e4`. The replay reads
the pinned stage-1 and stage-2 receipts and the row-1 archive.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE5_20261130.md)
· [Exact receipt](receipt.json) · [Replay](replay.py)

The chosen pointed movie gives the ordered pure level-5 darts
`(0,1) ← (12,0)` and `(10,2) ← (16,0)`. The left label is the
receiving dart and the right is its mate, so the arrows agree with
the smooth disk-induced orientation on component slot 0. Both
reverse the corresponding printed arrow. A forward replay of all
twelve local maps and the signed endpoint isomorphism recovers
both literal feet. The second level-5 dart depends on a choice at
inverse move 13.

## Literal endpoints and directions

The stage-2 input band `0a05_0_1` has a positive half-twist and no
interior crossings with the link. The encoded band-top slots
`(1,1),(2,2)` give the ordered cuts with mates `(6,0),(0,3)`.
The directed dual walk uses the saved faces 10, 9, 6. Its band
interior lies on the `(1,1)` side of the first foot and the
`(0,3)` side of the second. The latter side uses the mate of the
second band-top slot because the dual walk leaves face 9 there.
The two marks are the midpoints of the cut edges, as in the
subdivided dual-graph convention. The endpoint map preserves
cyclic order and over/under parity. Its component multipliers are
`(+1,-1)` against the printed arrows. Both marks map backwards
by zero slot rotations to `(0,1),(16,2)`, with mates
`(12,0),(2,3)`. The original disk arrows have multipliers
`(-1,-1)` on the pure movie and `(-1,+1)` in the stored chart.
[Stage 1](../row1_movie/stage_1.json) · [Stage 2](../row1_movie/stage_2.json)
· [Dunfield–Gong, §2.2 and Fig. 7](https://arxiv.org/pdf/2512.21825v1#page=16)

## Inverse moves and the choice at III 13

The first dart and its mate stay `(0,1) ← (12,0)` throughout the
pure movie. The second follows the table. The receipt gives each
III disk's paired boundary slots and old and new strand walks,
and each deletion's arc through the deleted crossings and its
surviving endpoints. Both marks stay on unchanged edges in the
two RI and two RII deletions.

| Pure level after move | Second dart and mate |
| --- | --- |
| 17, 16 | `(16,2) ← (2,3)` |
| 15, 14, 13 | `(16,2) ← (4,3)` |
| 12 | `(4,1) ← (16,0)` |
| 11, 10, 9, 8 | `(3,3) ← (16,0)` |
| 7, 6, 5 | `(10,2) ← (16,0)` |

On a III choose boundary cuts on the six external germs closer to
the incident crossings than the edge midpoint. For a marked
exterior portion keep its midpoint with the matching boundary
germ. At inverse III 13 the second mark is on the central
subedge of the disk strand with exterior mates `(14,0),(3,3)`.
The support runs through `(4,1),(4,3),(16,2),(16,0)` after the
move and `(16,2),(16,0),(4,1),(4,3)` before it. The representative
matches central subedge to central subedge on that strand, with
the midpoint retained in its normalized interval. The forward
map reverses these conventions and checks both intermediate
trajectories as well as the final cuts.

With exterior matching fixed, inverse III 13 is the first step
where the boundary correspondence alone leaves a mark's subedge
underdetermined. Before the move, the same material strand
offers three directed subedges in boundary order
`(16,2) ← (14,0)`, `(4,1) ← (16,0)`, and
`(3,3) ← (4,3)`. A smooth increasing reparametrization of this
strand, fixed near its two boundary points, can place a single
point in the portion of any of these subedges inside the disk.
To realize the selected pointed move, interpolate such a
reparametrization to the identity during a smooth local III.
Precomposition changes the material-point trajectory with the
same unpointed embeddings at each time. Thus the saved III
identifies the material strand, while the central matching fixes
the marked subedge for this representative.

The scope is two points on the pure oriented links in the
specified smooth disk movie. The receipt preserves both band
encodings, all seventeen interstage moves and the three
terminal cap slots. A relative transport of the lower strip at a
common level with the upper attaching curves requires its own
geometric data.

Run `python3 -B replay.py | cmp - receipt.json` in this directory.
The replay uses the Python standard library. A separate input
check with SnapPy 3.1.1 and Spherogram 2.4.1 rebuilt the literal
stage-2 surgery and identified both cut edges in the stored chart.
