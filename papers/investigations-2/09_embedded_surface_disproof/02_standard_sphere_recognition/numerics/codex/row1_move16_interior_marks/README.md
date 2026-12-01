# SSR-E03bn · Material at the first mixed triangle of move 16

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex from frozen input `455500f61110`. The bounded assignment specified `gpt-6.2-sol/ultra`. Exact serving telemetry is unavailable. The calculation uses the oriented smooth regular three-sphere of the K13n3162 row-1 ribbon disk and signed #75 gluing. The arrows are ordered $I_0,I_1,m,\gamma_u$. The gluing inherits the archived ordinary-precision identification of drilled exteriors. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_INTERIOR_20261130.md) · [Signed #75 dossier](../../../../examples/K13n3162/friend_75/README.md)

## Forward and inverse transport

The signed mixed III at `6.2 15.2 18.3` has crossing signs $+,+,-$. Its bottom and middle branches are on $I_0$, and its top branch is on $m$. The six fixed exterior germs determine the correspondence of first, central and last subedges in printed component direction. On each pair keep the same rational coordinate $t$. Reading from the mate uses $1-t$. The inverse at `6.0 15.0 18.1` sends every dart, arrow and material coordinate back to its entrance value. The 73-crossing chart projects to all 48 signed darts and both pure arrows at stage-1 index 14 throughout. [Replay receipt](receipt.json)

| Entrance edge | Exit edge | Material in printed direction |
| --- | --- | --- |
| `11.2 → 6.0` | `11.2 → 18.0` | $R_-=2^-$ at $1/2$ |
| `6.1 → 33.0` | `15.2 → 33.0` | $4^+$ at $1/3$, followed by $L_+$ at $1/2$ |

The two occupied subedges are exterior subedges of the mixed triangle. The four names in the table are the only ones that change directed edges. The other coincidence is $P_-=5^-$, giving 19 sites from 21 names. The receipt records both directed readings of every site, all cyclic orders and both signed projections. The disk bounded by $I_1$, continuing to $U_2$, has unsigned counts $(4,2,1)$ and algebraic counts $(0,0,-1)$ on $(I_0,m,\gamma_u)$. The two unsurgered open arcs in printed direction carry $(2^-,3^+)$ from foot 1 to foot 2 and $(4^+,1^-)$ on the return. [Material and signed orders](receipt.json)

| Foot | Joint edge in both conventions | Closed joint interval and center | Pure edge |
| --- | --- | --- | --- |
| 1 | `27.1 → 19.0` | $[5/12,7/12]$, center $1/2$ | `0.1 → 12.0` |
| 2 | `36.2 → 4.3` | $[7/18,1/2]$, center $4/9$ | `16.2 → 4.3` |

Both closed feet avoid all nine incident subedges in both directions. Each has pure interval $[5/12,7/12]$ and pure center $1/2$. The sole named endpoint contact is $L_-$ at the upper endpoint of foot 2, with coordinates $1/2$ jointly and $7/12$ in the pure chart. Common placement of both framed strip sides and $\gamma_\ell$ against the carried disk remains open. [Inherited pure foot coordinates](../row1_move5_feet/receipt.json) · [Closed intervals and endpoint contacts](receipt.json)

## Rim, interior and exterior collar

The rim here belongs to the next saved pure III `10.3 2.2 4.1`. The exterior collar consists of faces sharing a whole rim subedge. Both conventions give the following inventory.

| Level | Rim side lengths | Interior faces | Exterior collar faces | Collar material |
| --- | --- | --- | --- | --- |
| Entrance | $(9,6,6)$ | 10 | 18 | $H_+,L_-,L_+,R_-=2^-,T_-,4^+,6^+$, all of foot 2 |
| Exit | $(9,5,5)$ | 9 | 16 | $H_+,L_-,T_-,6^+$, all of foot 2 |

At both levels the rim and interior contain no named sites or closed feet. Foot 1 lies outside the collar. All four moved names leave the collar. Its face `4.2 36.2 58.2 78.3` in the raw chart still contains the complete second foot and its $L_-$ endpoint. At the exit the sole eligible mixed III in the reinspected interior or collar is the new interior triangle `5.2 6.2 49.1`, normalized as `5.2 6.2 49.3`. The actual inverse lies outside that neighborhood. The four mixed bigons have equal positive signs at both levels. Saved move 16 and the new triangle await a further packet. [Face and edge incidences](receipt.json)

## Inherited closure and comparison

The receipt keeps both bands `23160407_2_1` and `0a05_0_1`, each with one positive half-twist, all 17 saved interstage moves, and the signed 40-dart endpoint map with multipliers $(+1,-1)$. The three cap closures at stage-2 steps 5, 8 and 9 are $(U_1,U_2,U_0)$. The right trefoil has framing $+3$, and both saddle circles have framing zero. The closed diagram retains its single closing 4-handle. The move-9 A word and material retain their own identities and puncture-1 coordinate. [First-stage movie](../row1_movie/stage_1.json) · [Cap movie](../row1_movie/stage_2.json) · [Move-9 A word](../row1_move9_corner_search/arm_a.json) · [Move-9 A material](../row1_move9_corner_marks/arm_a.json)

The replay generated both charts from the inherited move-15 inputs before reading the new producer and checker. At both levels the three returns agree on all 292 joint darts, all four component arrows, 75 face cycles and both 48-dart pure projections. They also agree on the nine local directed subedges in each direction, six exterior germs, all named rows, both closed intervals and both saved-rim divisions of the faces. The signed checker agrees on the separate peripheral inventories for the mixed triangle and its inverse. [Producer](../row1_move16_interior_faces/word.json) · [Signed checker](../row1_move16_interior_check/receipt.json) · [Comparison](comparison.json)

Python 3.10.0 with the standard library reproduces the receipts from this directory.

```sh
python3 -B replay.py | cmp - receipt.json
python3 -B replay.py --compare ../row1_move16_interior_faces/word.json ../row1_move16_interior_check/receipt.json | cmp - comparison.json
```
