# Independent replay of the selected Move 16 preparation

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance for the fixed E packet SSR-E03bp at baseline `455500f61110`. The requested gpt-6.2-sol/ultra dispatch is recorded. Exact serving telemetry was unavailable. The input is the oriented regular three-sphere of the smooth K13n3162 row-1 ribbon disk and signed #75 gluing, with ordered oriented components `I0, I1, m, gamma_u`. The independent replay read the selected operation list and hashed move-15 sources before opening the producer's return. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_PREFIX_REPLAY_20261130.md) · [Signed #75 dossier](../../../../examples/K13n3162/friend_75/README.md) · [First mixed III](../row1_move16_interior_check/README.md)

## Signed chart and inverse

The selected prefix contains 12 operations, nine mixed IIIs and three mixed II births. It takes the 73-crossing B chart to 79 crossings. Each birth is on two distinct empty edges, with one pure strand and one spectator strand. Its two cuts are $1/2$ and $3/4$, measured from each directed port. The next III uses a new crossing and one of the saved pure corners. The six fixed exterior germs pair the first and last subedges of each of the three III branches. The central subedges pair in the same direction. Each matched edge carries the same directed affine parameter $t$, read as $1-t$ from the mate. [Branch correspondences, cut paths and signed charts](receipt.json)

The replay applies all 12 literal inverses in reverse order and recovers every preceding signed chart, with all four ordered component arrows, crossing signs and directed material. At each of the 13 forward levels and each restored level, the projection retains all 48 pure darts and both ordered arrows at stage-1 index 14. Index 15 supplies the saved support `10.3 2.2 4.1`. The literal pure move remains pending. [Pure movie](../row1_movie/stage_1.json) · [Independent receipt](receipt.json)

## Foot transfer and terminal faces

Operation 3, the III at raw `4.1 85.0 70.2`, takes foot 2 from `36.2→4.3` to `36.2→70.3`. It preserves the center $4/9$, the closed interval $[7/18,1/2]$ and its upper endpoint port $L_-$. The recipient remains the first subedge of the printed pure edge `16.2→4.3`. Foot 1 stays at $1/2$ in $[5/12,7/12]$ on `27.1→19.0`. Both pure centers and intervals remain $1/2$ and $[5/12,7/12]$. The 21 names retain their cyclic orders and both coincidences. The disk counts on $(I_0,m,\gamma_u)$ are $(4,2,1)$, with signed sums $(0,0,-1)$. The unsurgered open arcs retain $(2^-,3^+)$ and $(4^+,1^-)$. [Material at every level](receipt.json)

| Prefix level | Joint crossings | Saved rim lengths | Interior faces | Whole-edge exterior faces |
| --- | --- | --- | --- | --- |
| Entrance | 73 | $(9,6,6)$ | 10 | 18 |
| First mixed III | 73 | $(9,5,5)$ | 9 | 16 |
| Terminal | 79 | $(9,1,1)$ | 5 | 10 |

The terminal rim and interior contain no named material. The terminal collar contains $L_-$, $6^+$ and foot 2 with its full interval. The neighborhood's two short faces are the interior bigon `43.3 72.1` and the exterior bigon `20.2 60.0` in raw slots. The latter uses `60.2` in normalized slots. The two corners in each bigon are positive, and each of its sides changes height. The terminal inventory contains no eligible mixed III or II deletion, including on the marked exterior faces. The producer comparison checks the support and inverse of each operation, the 316 joint signed darts and four arrows in both terminal charts, the 48 pure darts and both arrows, and all material on each terminal face. [Independent inventory](receipt.json) · [Producer comparison](comparison.json)

The source lineage retains both bands, all 17 saved interstage moves, the signed endpoint map, the caps in order $U_1,U_2,U_0$, the right trefoil at $+3$, both zero-framed saddles and the closing 4-handle. The separate A chart and its own material enter as inherited evidence. Joint placement of both framed strip sides and the lower attaching circle with the carried disk remains open. [Stage 2](../row1_movie/stage_2.json) · [A chart](../row1_move9_corner_search/arm_a.json) · [A material](../row1_move9_corner_marks/arm_a.json)

## Reproduction

With Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1, run from this directory.

```sh
python -B replay.py | cmp - receipt.json
python -B replay.py --compare | cmp - comparison.json
```
