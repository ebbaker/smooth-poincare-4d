# SSR-E03ar · Marked replay of the two move-9 corner routes

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance at 801ea1905e83. The frozen E dispatch was
gpt-6.2-sol/ultra. Exact serving telemetry was unavailable. The input is the
smooth oriented regular three-sphere between the saddles of the signed #75
row-1 disk movie, with ordered link $(I_0,I_1,m,\gamma_u)$. Each receipt pins
the preceding signed chart, independent reconstruction, 21 marks, saved pure
movie, pure feet and lower saddle reference by SHA-256.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE9_CORNER_TEST_20261130.md)
· [Marked restart](../row1_move9_marks/receipt.json)

## Specified first moves

| Case | Crossings | Side subedges | Signed upper-circle columns on sides 1, 2, 3 (pure over, pure under) | Mark changes |
| --- | ---: | --- | --- | --- |
| Restart | 56 | $(1,3,1)$ | $(0,0),(1,1),(0,0)$ | |
| Interior birth from upper arc 40.3 over 25.0 | 58 | $(3,3,1)$ | $(0,0),(1,1),(0,0)$ | All rows agree with the restart |
| Exterior III on 25.1 44.1 39.0 | 56 | $(2,2,1)$ | $(-1,0),(0,1),(0,0)$ | $1^-$ is at $2/3$ from 40.2 to 25.1 |

The control birth inserts $61^+,62^-$ on unmarked support edges, at $1/2$
and $3/4$ from each ordered support dart. The exterior III transfers an
upper-circle visit to side 1, with $\gamma_u$ below both pure branches at
25. In both cases $1^-$ remains a boundary mark, and $6^+$ remains at
$1/2$ from 37.2 to 59.2 raw and to 59.0 normalized outside the support.
[Birth control](control_a.json) · [First exterior III](first_b.json)

## Selected words

Arm A begins with 0.1 over 40.3 across the interior pentagon. Arm B uses
the specified exterior III before its birth with the same ordered darts in
the resulting quadrilateral. Both births use the unmarked-edge cutpoints
$1/2,3/4$. Arm A changes the middle side's pure-under column at 35, then
the pure-over column at 35, with $\gamma_u$ below the incident $I_1$ branch
both times. Arm B visits 25, 0 and 35 in that order. Its corner heights
are below both, below both, then above $I_0$ and below $I_1$. Arm A
exposes the target after three preparations and arm B after four. Each
last operation is the pure III on 25.0 35.2 0.1.
[Arm A](arm_a.json) · [Arm B](arm_b.json)

All charts match the corresponding production mates and arrows in both
slot conventions. The two 58-crossing endpoints match the saved signed
move-9 projection on all 60 pure darts and both component arrows. The
only changing marked row is puncture $1^-$.

| Arm | Edges carrying $1^-$ at successive levels, including restart and endpoint |
| --- | --- |
| A | 40.2 → 39.3, 40.2 → 39.3, 35.2 → 39.3, 39.1 → 35.0, 39.1 → 25.1 |
| B | 40.2 → 39.3, 40.2 → 25.1, 40.2 → 25.1, 40.2 → 25.1, 35.2 → 25.1, 25.3 → 35.0 |

All fractions in this table are $2/3$ from the first dart, in both
conventions. Immediately before the pure III, $1^-$ is outside the
triangle in A and on side 2 in B. Static inspection of the next saved
triangle gives side lengths $(4,1,6)$ in A and $(3,1,5)$ in B. In both,
the sole mark on the boundary is $R_+$ at $2/3$ from 13.0 to 4.1 on
side 2, with an empty marked interior. The replays stop at move 9.
[Producing charts](../row1_move9_corner_search/)

## Disk and lower attachment

All twelve ports, seven signed intersections and both feet round-trip
at every level on the same local strand maps. The maps match III
exteriors by boundary germ and central subedges by fraction. A birth
uses affine subdivision, with cuts beyond the furthest named mark in
its ordered direction. This specifies a monotone material correspondence
on each moving strand. The local link isotopy and its ambient extension
carry the disk, preserving the signs of all its transverse intersections.
The cyclic orders retain 19 sites with coincidences $(R_-,2^-)$ and
$(P_-,5^-)$. The disk bounded by $I_1$ meets $(I_0,m,\gamma_u)$ in
$(4,2,1)$ points with signed sums $(0,0,-1)$. The separate normalized
reconstruction agrees on all directed rows, cyclic orders and ordered
intervals in both controls and both selected words.
[Cross-replay agreement](../row1_move9_corner_check/marked_agreement.json)

In the printed direction on unsurgered $I_0$, the open foot-to-foot
intervals contain $(2^-,3^+)$ and $(4^+,1^-)$ in order, each of sum zero.
The feet stay at $1/2$ on the pure edges 0.1 → 12.0 and 3.3 → 16.0.
Their joint positions are $1/2$ from 27.1 to 19.0 and $1/3$ from
23.1 to 51.0, in both conventions. The pure-coordinate knots and both
foot paths round-trip in each arm. The second foot retains the central
segment choice at inverse III 13 in the pure reference movie.
[Pure foot trajectories](../row1_move5_feet/receipt.json)

The lower framed strip is the one-positive-half-twist band 0a05_0_1
with stored face path 10, 9, 6. The stored foot darts are 1.1 and 2.2,
with interior sides 1.1 and 0.3. The receipt uses closed intervals
$[5/12,7/12]$ of the respective directed pure-edge coordinates as small
representatives of the two actual band attachments. Their widths are a
coordinate choice around the stored midpoints. On the joint edges they
are $[5/12,7/12]$ from 27.1 to 19.0 and $[1/6,1/2]$ from 23.1 to
51.0. Neither interval meets a disk puncture. The archive's subdivision
convention specifies the underlying band with a dual path and half-twist.
[Dunfield–Gong, §2.2 and Fig. 7](https://arxiv.org/pdf/2512.21825v1#page=16)

The zero-framed lower saddle circle belongs to the stage-2 chart below
the band. Its reference disk has the two arcs 10.1 → 0.1 and 10.2 → 2.0
and signed intersections $(+1,-1,0)$ with $(U_0,U_1,U_2)$. The receipts
preserve that reference, both bands, all 17 pure interstage moves and
the signed endpoint map, cap closures $(U_1,U_2,U_0)$ and the $+3,0$
coefficients of $m,\gamma_u$. Common placement of the lower strip and
saddle circle relative to the carried disk remains open.
[Lower saddle and cap incidence](../row1_belts/README.md)
· [Stage 1](../row1_movie/stage_1.json) · [Stage 2](../row1_movie/stage_2.json)

## Reproduction

Run from this directory with the Python standard library.

~~~
python3 -B replay.py A-control ../row1_move9_corner_search/control_a.json | cmp - control_a.json
python3 -B replay.py B-first | cmp - first_b.json
python3 -B replay.py A | cmp - arm_a.json
python3 -B replay.py B | cmp - arm_b.json
~~~
