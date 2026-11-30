# Independent signed replay of saved move 14

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance for SSR-E03bg on request baseline `4fd38228698d`. Dispatch specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable. The input is the oriented smooth regular three-sphere for the signed row-1 K13n3162 disk and #75 gluing, with component order $(I_0,I_1,m,\gamma_u)$ and the 71-crossing move-13 descendant of B. The Spherogram replay starts from the normalized move-13 receipt and reuses its fixed slot, arrow and rational material conventions. The raw and material readers share the frozen start, convention, and selected move word. [Request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE14_20261130.md) · [Signed case](../../../../examples/K13n3162/friend_75/README.md) · [Normalized move-13 input](../row1_move13_check/receipt.json)

## First splice

The interior mixed II at raw `53.2 54.3`, normalized `53.0 54.1`, deletes crossings $53^-,54^+$. The two directed splices below follow the recorded signed darts. Each incoming piece has coordinate $t$ increasing from its first dart to its mate, and the map on piece $i$ is $s=(i+t)/3$ for $i=0,1,2$. The inverse is $t=3s-i$ on the corresponding closed third.

| Branch and signed arrow | Three raw directed pieces before deletion | Joined raw edge |
| --- | --- | --- |
| $I_0$, $-1$, over at both | `28.2 → 54.1`, `54.3 → 53.3`, `53.1 → 25.1` | `28.2 → 25.1` |
| $m$, $+3$, under at both | `70.0 → 53.0`, `53.2 → 54.0`, `54.2 → 51.1` | `70.0 → 51.1` |

The reverse birth has raw over port `25.1` and under port `51.1`, inserts labels 53 and 54 in order, and requires zero raw slot rotations. Rebuilding from the 69-crossing chart recovers all 284 signed darts and the four ordered arrows. The saved rim shortens from $(4,8)$ to $(2,8)$, and its interior and whole-subedge exterior face counts change from $(6,12)$ to $(5,10)$. The six edited subedges carry no named site or protected interval. The collar retains $H_+$ at $1/2$ on `12.1 → 48.3`, $R_+$ at $4/5$ on `65.3 → 67.1`, $1^-$ at $2/3$ on `29.2 → 35.0` and $3^+$ at $1/3$ on `64.2 → 36.0`. Foot 1 stays at $1/2$ on `27.1 → 19.0` with interval $[5/12,7/12]$. Foot 2 stays at $4/9$ on `36.2 → 4.3` with interval $[7/18,1/2]$ and $L_-$ at its upper endpoint. The first snapshot was written before inspecting any move-14 producer chart. [First independent receipt](first.json)

## Selected word

The signed replay agrees with the raw producer on the full chart, faces, heights, directed strands, and Reidemeister inverses at all 13 levels. The material replay agrees on all 21 named rows, both closed intervals in both joint slot conventions, and the ordered unsurgered puncture pairs $(2^-,3^+)$ and $(4^+,1^-)$. All point and interval coordinates are preserved throughout the selected word. All three birth supports take cuts at $1/2,3/4$ in their specified directions, clear of the named sites and closed intervals. The pure checks cover 56 darts and both arrows at stage 1 index 12 and 48 darts and both arrows at index 13 after the literal pure II. [Raw word](../row1_move14_faces/word.json) · [Material](../row1_move14_marks/receipt.json) · [Signed receipt](receipt.json)

The only eligible nonbirth operation after the first splice is the interior mixed III at `25.0 28.2 77.1`, with the trefoil above both pure branches. It removes rim visits $28^-,77^-$ and leaves $(1,7)$. The three remaining short faces in the prescribed neighborhood are same-sign bigons at $(2,22)$, $(44,71)$ and $(74,75)$. This exhausts birth-free extensions from the first splice under the requested locality. In column order $(A_0,A_1,B_0,B_1)$ the postsplice parities are $(1,1,0,0)$ for $m$ and $(0,1,0,1)$ for $\gamma_u$. The word realizes the corresponding corner event parities via trefoil above both at step 2, between at 4 and 7, and below both at 5 and 8, then upper circle between at 10 and below both at 11. The checker computes those types from the local normalized heights and verifies the toggle on every retained level. [Four-column parity derivation](../../../notes/codex/SSR_E03_MOVE14_CORNER_HEIGHTS_20261130.md) · [Replay and parity rows](receipt.json)

The pure deletion at joint `1.1 25.0` removes $1^+,25^-$. It joins `71.0 → 44.3` on $I_1$ under both crossings and `83.3 → 84.3` on $I_0$ over both. The inverse uses raw `84.3` over `44.3`, reinserts labels 25 then 1 and rotates each two slots. It recovers all 300 signed joint darts and all four arrows. The endpoint has 73 crossings, 292 darts and 75 faces. [Pure deletion and inverse](receipt.json)

## Next support and closure

The next saved support is a height-legal pure III with raw and normalized corners `6.2 33.2 11.3` and side lengths $(1,1,1)$. The paired $R_-$ and $2^-$ share the midpoint of `6.2 → 11.0`. On `33.2 → 6.3` the order is $4^+$ at $1/3$, then $L_+$ at $1/2$. These are the only named rows on the nine local subedges. The first closed foot interval is on the broader exterior collar and both intervals are clear of the nine local subedges. The next triangle was inspected in place. [Contact audit](receipt.json)

The pure reference replay checks bands `23160407_2_1` and `0a05_0_1` with their positive half-twists, all 17 saved interstage moves, the signed endpoint map with arrow factors $(+1,-1)$, and the nine closure moves with caps $U_1,U_2,U_0$. The right trefoil remains at framing $+3$ and both saddle framings remain zero. The move-9 A chart and markings retain their separate records. Common placement of the framed lower strip, its two attached sides and the lower saddle circle with the disk remains open, as does closed recognition. [Band convention, Dunfield–Gong §2.2](https://arxiv.org/pdf/2512.21825v1#page=16) · [Ribbon-disk exterior, Nash–Stipsicz §2 and proof of Lemma 2.1](https://arxiv.org/pdf/1103.5571#page=3) · [Pure stage 1](../row1_movie/stage_1.json) · [Pure stage 2](../row1_movie/stage_2.json) · [A chart](../row1_move9_corner_search/arm_a.json) · [A material](../row1_move9_corner_marks/arm_a.json)

## Reproduction

Run from this directory with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1.

```sh
python -B replay.py --first-only | cmp - first.json
python -B replay.py | cmp - receipt.json
```

The full replay checks the frozen first snapshot before opening the producer word. Its material comparison digest hashes the UTF-8 JSON array containing the material word SHA and level rows, with sorted keys and compact separators. This allows the material receipt to reference the signed receipt without circular file hashes. [Replay source](replay.py)
