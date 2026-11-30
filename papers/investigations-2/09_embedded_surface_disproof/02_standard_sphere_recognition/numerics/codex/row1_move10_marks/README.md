# SSR-E03av · Move 10 material transport

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance on `ec51610caf74`. The bounded dispatch was
gpt-6.2-sol/ultra. Exact serving telemetry was unavailable. The input is the
oriented smooth regular three-sphere between the saddles of the fixed signed
K13n3162 #75 row-1 disk and gluing, with ordered link
$(I_0,I_1,m,\gamma_u)$. All coordinates are exact fractions in the directed
edges of the signed planar chart. Positive and negative superscripts on disk
punctures indicate their transverse intersection signs.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE10_20261130.md)
· [Signed disk and closure](../../../../examples/K13n3162/friend_75/README.md)

## Mandatory first move

The interior III on cyclic face `0.1 43.3 62.2` removes the $43^+$ and
$62^-$ upper-circle visits from sides 1 and 3 respectively. Both belong to
the pure-over column. The side lengths fall from $(3,1,5)$ to $(2,1,4)$.
Side 1 retains the $3^+$ trefoil visit with the pure strand over. Side 3
retains the $59^-,60^+$ visits with the pure strand over and $20^+$ with the
pure strand under. Side 2 is still the single edge `13.0 → 4.1` carrying
$R_+$ at $2/3$. The marked interior is empty, and the 21 rows, both full
closed attaching intervals and both pure-foot coordinate profiles agree
with the restart. The first receipt uses the frozen B material and signed
charts, before importing the new producing word. [First replay](first.json)

For comparison, the separately reconstructed move-9 endpoint A has side
lengths $(4,1,6)$ and the same $R_+$ position. The only difference among
the 21 rows at the two restarts is the $1^-$ location, $2/3$ from
`39.1 → 25.1` at A and $2/3$ from `25.3 → 35.0` at B. These directions
agree in both slot conventions. A is a static comparison.
[Move-9 mark receipts](../row1_move9_corner_marks/)

## Six operations reaching pure move 10

All five preparatory diagrams match the saved move-9 projection and both
arrows on 60 pure darts in each convention. The literal closing III gives
the same comparison with stage 1 move index 9. The restart and first two
moves have 58 crossings. The birth takes the third level to 60, the
crossing count at the pure endpoint. The table gives the only changes
to the point rows.

| Operation | Side lengths for move 10 | Changed material |
| --- | --- | --- |
| 1. III on 43, 62, 0 | $(2,1,4)$ | All 21 rows agree with B |
| 2. III on 3, 59, 0 | $(1,1,3)$ | $6^+$ moves from raw `37.2 → 59.2` (normalized `37.2 → 59.0`) to `37.2 → 3.0` at $1/2$ |
| 3. Inverse II with $m$ over $I_0$ | $(1,1,3)$ | $3^+$ moves from `13.2 → 29.1` at $1/2$ to `64.2 → 29.1` at $1/3$ |
| 4. III on 13, 63, 20 | $(1,2,2)$ | $R_+$ moves to `63.0 → 4.1` at $2/3$ |
| 5. III on 63, 13, 60 | $(1,1,1)$ | $R_+$ returns to `13.0 → 4.1` at $2/3$ |
| 6. Pure III on 4, 13, 0 | Executed | Central matching takes $R_+$ to `4.3 → 13.2` at $2/3$ |

The birth cuts on the unmarked trefoil edge from `20.3` are $1/2,3/4$.
The ordered pure edge from `29.1` carries $3^+$ at $1/2$, so its cuts are
$3/4,7/8$. The carried coordinate of $3^+$ is $2/3$ in the new forward
subedge and $1/3$ in the displayed reverse direction. The $1^-$ row stays
at its own B coordinate throughout.

The unperformed next step is the saved RI at pure `7.1`. Its raw boundary
follows `0.1 → 60.3`, `60.1 → 20.2`, `20.0 → 0.2`. In normalized
slots the first two edges are `0.1 → 60.1`, `60.3 → 20.2`. The two
trefoil visits are positive, with the pure strand over at 60 and under at
20. The enclosed bigon at 20 and 60 fails the opposite-sign deletion
test. The RI support has empty marked boundary and interior.
[Production word](../row1_move10_faces/word.json)
· [Marked replay](receipt.json)

## Disk, attaching intervals and closure

All 12 ports, seven signed transverse intersections and two feet
round-trip in both slot conventions. For III, the maps match exterior
segments by boundary germ and central segments by the oriented strand.
For inverse II, affine subdivision gives a single increasing map on
each strand, shared by its marked points and intervals. The round trip
also checks the entire piecewise affine pure coordinate and the images
of both complete closed attachment intervals. The ambient extension of
each local link isotopy carries the smooth spanning disk of $I_1$.
It meets $(I_0,m,\gamma_u)$ in $(4,2,1)$ points with signed sums
$(0,0,-1)$. There are 19 distinct sites, with coincident pairs
$(R_-,2^-)$ and $(P_-,5^-)$.
[Exact receipt](receipt.json)

The feet are at $1/2$ in the pure printed directions `0.1 → 12.0` and
`3.3 → 16.0`. Each closed attaching interval is the inherited
$[5/12,7/12]$ representative in its pure coordinate. In every full chart
the first maps to $[5/12,7/12]$ on `27.1 → 19.0` and the second to
$[1/6,1/2]$ on `23.1 → 51.0`, with both directions identical in raw and
normalized slots. These intervals avoid disk punctures. Their width is
the inherited coordinate choice around the literal feet of the lower
band `0a05_0_1`. It has one positive half-twist, stored face path
10, 9, 6, stored feet `1.1, 2.2` and interior-side darts `1.1, 0.3`.
[Dunfield–Gong v1, §2.2 and Fig. 7](https://arxiv.org/pdf/2512.21825v1#page=16)

The 17 saved signed interstage moves and the 40-dart signed endpoint map
were replayed against the reference charts. The two reference intervals
recover the literal band-top feet, with the second foot on the central
subedge `4.1 → 16.0` at level 12 and `16.2 → 4.3` at level 13.
Both bands, the $+3$ Seifert coefficient on $m$, zero framings on both
saddles, and cap closure order $(U_1,U_2,U_0)$ remain part of the
specified movie.
[Pure foot replay](../row1_move5_feet/receipt.json)
· [Stage 1](../row1_movie/stage_1.json) · [Stage 2](../row1_movie/stage_2.json)

In the printed direction of unsurgered $I_0$, the open interval from
foot 1 to foot 2 carries $(2^-,3^+)$ and the return carries $(4^+,1^-)$.
Each has two punctures and signed sum zero. These are arcs of $I_0$
between the attachments. Below the lower band, the two strip sides
participate in the surgery, and $\gamma_\ell$ is the separate zero-framed
saddle circle. Its reference disk meets the cap branches on
`10.1 → 0.1` and `10.2 → 2.0`, with signs $(+1,-1,0)$ in
$(U_0,U_1,U_2)$. The common placement of both strip sides and the lower
saddle circle relative to the carried disk is open. A cancellation
would require its own before-and-after replay with the two surviving
dots and framed attaching circles and the closing handle.
[Lower saddle model](../row1_belts/README.md)
· [Nash–Stipsicz, §2 and Fig. 2](https://arxiv.org/pdf/1103.5571#page=3)

## Reproduction

Run from this directory with Python 3 and the standard library.

~~~
python3 -B replay.py | cmp - first.json
python3 -B replay.py ../row1_move10_faces/word.json | cmp - receipt.json
~~~
