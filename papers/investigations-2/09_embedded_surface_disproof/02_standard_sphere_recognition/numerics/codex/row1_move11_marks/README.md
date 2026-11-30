# SSR-E03ay · Move 11 material replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance from request baseline `06ad1b07554f`. The requested
dispatch was gpt-6.2-sol/ultra. Exact serving telemetry was unavailable.
The input is the fixed signed K13n3162 #75 row-1 gluing, in the smooth oriented
regular three-sphere between saddles, with ordered link
$(I_0,I_1,m,\gamma_u)$. The full chart and material data start at the
60-crossing move-10 endpoint descending from B.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE11_20261130.md)
· [Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md)
· [Restart receipt](../row1_move10_marks/receipt.json)

## Two forward operations

The mixed III on raw `0.1 20.0 60.2` (normalized `0.1 20.0 60.0`)
exposes the one-sided face at `0.1`. It retains 60 crossings and the saved
move-10 projection on all 60 pure darts and both arrows. The pure RI then
deletes the negative self-crossing of $I_1$ at raw and normalized crossing
0, corresponding to stage crossing 7. The 59-crossing chart matches
stage 1 move index 10 on all 56 surviving pure darts and both arrows.
The self-writhes go from $(2,-1,3,0)$ to $(2,0,3,0)$, with pairwise linking
unchanged. The trefoil and upper saddle continue with coefficients $+3,0$.
The separate lower-saddle reference has framing zero.
[Independent material receipt](receipt.json)
· [Production word](../row1_move11_faces/word.json)

The III carries the central subedges by oriented-strand matching and the
exterior subedges by boundary germ, affinely in both directions. The raw
old rim maps as follows.

| Old rim edge | After III | Target interval on the joined raw edge `60.1 → 20.2` |
| --- | --- | --- |
| `0.1 → 60.3` | `60.1 → 0.3` | $[0,1/3]$ |
| `60.1 → 20.2` | `0.1 → 0.2` | $[1/3,2/3]$ |
| `20.0 → 0.2` | `0.0 → 20.2` | $[2/3,1]$ |

The old edge between two exterior germs becomes the monogon edge. In the
printed $I_1$ direction the RI traverses
`20.2 → 0.0`, `0.2 → 0.1`, `0.3 → 60.1` and joins
`20.2 → 60.1` (normalized `20.2 → 60.3`). The maps to successive
thirds are increasing, with reverse coordinates related by $t\mapsto1-t$.
Both outside stems and the central edge are free of all named points and
of both attaching intervals, checked edge by edge before and after the
III. The inverse III restores the full input chart and the inverse RI
restores the three-subedge path with its original signed arms.
[Directed maps and inverses](replay.py)

All 21 named rows have the same coordinates at all three levels in both
slot conventions. The forward and inverse maps preserve cyclic orders,
19 distinct sites, both coincidences $(R_-,2^-)$ and $(P_-,5^-)$, and all
seven intersection signs. Ambient extension carries the smooth spanning
disk of $I_1$ with $(4,2,1)$ intersections and signed sums $(0,0,-1)$
against $(I_0,m,\gamma_u)$. Puncture $1^-$ stays at $2/3$ from
`25.3 → 35.0`, and $R_+$ stays at $2/3$ from `4.3 → 13.2`.
The static move-9 A comparison retains its own signed chart and material,
including $1^-$ at $2/3$ from `39.1 → 25.1`.
[Exact material receipt](receipt.json)

## Attaching intervals and closure

The complete closed intervals round-trip with the two pure-coordinate
profiles. Both feet are at pure coordinate $1/2$ from their printed
directions. The representative interval about each is $[5/12,7/12]$ in
that coordinate.

| Foot | Pure directed edge | Full directed edge | Foot coordinate there | Full closed interval |
| --- | --- | --- | --- | --- |
| 1 | `0.1 → 12.0` | `27.1 → 19.0` | $1/2$ | $[5/12,7/12]$ |
| 2 | `3.3 → 16.0` | `23.1 → 51.0` | $1/3$ | $[1/6,1/2]$ |

The second edge is the middle subedge of a pure-edge profile with successive
lengths $1/3,1/2,1/6$. The 17 signed pure moves and 40-dart signed endpoint
map recover the stored band-top feet. The inverse-III-13 choice for foot 2
uses the central printed subedge `4.1 → 16.0` at pure level 12 and
`16.2 → 4.3` at level 13. The 17-move reference check is separate from
the two new forward operations on the marked chart.
[Pure foot replay](../row1_move5_feet/receipt.json)
· [Stage 1](../row1_movie/stage_1.json)

Both framed bands are the saved `23160407_2_1` and `0a05_0_1`, each with
one positive half-twist and the recorded zero-framed saddle circle.
The stored lower band has dual face path $10,9,6$, feet `1.1, 2.2`,
and interior-side darts `1.1, 0.3`. The cap closure order
$(U_1,U_2,U_0)$ is checked against the nine-move saved unlinking of the
second band's output. Both complete stage records were regenerated
byte-for-byte by their archived replay with SnapPy 3.1.1 and Spherogram
2.4.1. The band encoding uses the dual paths, crossing heights and twist
data of Dunfield–Gong §2.2. The saddle-circle model uses the ribbon-disk
complement construction of Nash–Stipsicz, Lemma 2.1 and Figure 2.
[Stage 2](../row1_movie/stage_2.json)
· [Saddle references](../row1_belts/receipt.json)
· [Dunfield–Gong](https://arxiv.org/pdf/2512.21825v1#page=16)
· [Nash–Stipsicz](https://arxiv.org/pdf/1103.5571#page=3)

On the unsurgered $I_0$, the printed-direction open arcs from foot 1 to
foot 2 and back contain $(2^-,3^+)$ and $(4^+,1^-)$ respectively. Each
pair has algebraic count zero. Placement of the framed lower strip with
its two sides and attaching intervals, the lower saddle circle, and the
carried disk in a common diagram remains open. A cancellation would
require a separate replay with the surviving framed attaching circles
and dots and the closing handle.
[Lower saddle model](../row1_belts/README.md)

## Next support at the 59-crossing endpoint

Saved interstage move 12 has pure face `1.1 4.0 3.1`, lifting to
`25.1 4.0 29.1` in both slot conventions with side lengths $(5,3,3)$.
Puncture $3^+$ lies on side 3 at $2/3$ from `29.1 → 64.2$, equivalently
$1/3$ from `64.2 → 29.1`. Puncture $6^+$ is interior at $1/2$ from
`37.2 → 3.0`. The side-adjacent exterior faces also contain $1^-$
and $R_+$. Both closed attaching intervals are clear of this support
and its one-face exterior collar.

The legal literal local III faces are interior raw `29.1 58.2 64.1`
(normalized `29.1 58.0 64.1`) and exterior `4.1 20.0 63.3` in
both conventions. The interior face is incident to $3^+$. The packet
ends at the 59-crossing endpoint before another move.
[Static face inspection](receipt.json)

## Reproduction

Run the exact material replay from this directory with Python 3.10 or later.
It uses the standard library and compares all full raw and normalized
darts, arrows, mark rows, foot profiles, intervals and next supports
against the producing word.

```sh
python3 -B replay.py ../row1_move11_faces/word.json | cmp - receipt.json
```

Run the separate archived band and cap replay from `../row1_movie/`
with the package versions above.

```sh
python -B replay.py --stage 1 --receipt stage_1.json | cmp - stage_1.json
python -B replay.py --stage 2 --receipt stage_2.json | cmp - stage_2.json
```
